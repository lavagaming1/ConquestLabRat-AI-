"""Checks for the Python side of the level editor (tools/level_editor.py, the file writers in engine/level.py, the KosinskiM
compressor, and the game reading data_custom/).       python tests/leveledit_checks.py [filter]

No browser and no pygame window: the stand-in from fake_pygame.py is enough to import the game's modules, and the server is talked
to with plain HTTP.  The page itself (what you click on) is checked by tests/leveledit_browser_checks.py and tests/leveledit_js_checks.py.
"""
import base64
import hashlib
import http.client
import json
import os
import random
import re
import shutil
import signal
import socket
import struct
import subprocess
import sys
import tempfile
import threading
import time
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "tools"))
sys.path.insert(0, os.path.join(HERE, "reference"))

import fake_pygame as fp  # noqa: E402
sys.modules["pygame"] = fp

import kosinski_asm_model as asm_model  # noqa: E402
import level_editor as le  # noqa: E402
import levels  # noqa: E402
from engine import kosinski  # noqa: E402
from engine import level as lvl  # noqa: E402
from engine import wide  # noqa: E402
from engine.level import Level  # noqa: E402

PAGE_DIR = os.path.join(ROOT, "tools", "level_editor")


# ------------------------------------------------------------------------------------------
# helpers
# ------------------------------------------------------------------------------------------
def read(path):
    with open(os.path.join(ROOT, "data", *path.split("/")), "rb") as fh:
        return fh.read()


def tree_hash(folder):
    """One fingerprint of every file below `folder` (names and bytes)."""
    h = hashlib.sha1()
    for base, dirs, names in os.walk(folder):
        dirs.sort()
        for name in sorted(names):
            full = os.path.join(base, name)
            h.update(os.path.relpath(full, folder).encode())
            with open(full, "rb") as fh:
                h.update(fh.read())
    return h.hexdigest()


def b64(raw):
    return base64.b64encode(raw).decode("ascii")


class Sandbox:
    """A throw-away copy of data/ (and an empty data_custom/ next to it) - nothing here ever touches the real folders."""

    def __init__(self, token="secret"):
        self.tmp = tempfile.mkdtemp(prefix="leveledit_py_")
        shutil.copytree(os.path.join(ROOT, "data"), os.path.join(self.tmp, "data"))
        self.token = token
        self.server = None

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        if self.server is not None:
            self.server.shutdown()
            self.server.server_close()
        shutil.rmtree(self.tmp, ignore_errors=True)

    @property
    def data(self):
        return os.path.join(self.tmp, "data")

    @property
    def custom(self):
        return os.path.join(self.tmp, "data_custom")

    def project(self):
        return le.Project(self.tmp)

    def zone(self):
        return self.project().zone("avz")

    def level(self, key="avz1"):
        return Level(self.data, levels.LEVELS[key], custom_root=self.custom)

    def put(self, path, raw):
        """Puts a file into data_custom/ the way the editor would."""
        full = os.path.join(self.custom, *path.split("/"))
        os.makedirs(os.path.dirname(full), exist_ok=True)
        with open(full, "wb") as fh:
            fh.write(raw)

    def serve(self):
        self.server = le.make_server(self.tmp, token=self.token)
        threading.Thread(target=self.server.serve_forever, daemon=True).start()
        return self

    @property
    def port(self):
        return self.server.server_address[1]

    def request(self, method, path, body=None, token=True, host=None, origin=None, headers=None):
        """-> (status, headers, body bytes).  `token` False leaves the token out of the address, `host` / `origin` set those headers."""
        conn = http.client.HTTPConnection("127.0.0.1", self.port, timeout=15)
        h = dict(headers or {})
        if host is not None:
            h["Host"] = host
        if origin is not None:
            h["Origin"] = origin
        if isinstance(body, (dict, list)):
            body = json.dumps(body).encode("utf-8")
            h.setdefault("Content-Type", "application/json")
        if token and path.startswith("/api/"):
            path += ("&" if "?" in path else "?") + "t=" + (self.token if token is True else token)
        conn.request(method, path, body=body, headers=h)
        response = conn.getresponse()
        data = response.read()
        out = (response.status, {k.lower(): v for k, v in response.getheaders()}, data)
        conn.close()
        return out

    def json(self, *args, **kw):
        status, headers, data = self.request(*args, **kw)
        return status, json.loads(data.decode("utf-8")) if data else None


def payload_for(zone, changes):
    """A save request made from the zone's own description: `changes` = {kind: {path: function(entry) that edits the wire entry}}"""
    desc = zone.describe()
    resources = {}
    for kind, items in changes.items():
        if kind == "collision":
            resources["collision"] = {k: desc["resources"]["collision"][k] for k in ("heights", "widths", "angles")}
            items(resources["collision"])
            continue
        resources[kind] = {}
        for path, edit in items.items():
            entry = {k: v for k, v in desc["resources"][kind][path].items() if k != "source"}
            edit(entry)
            resources[kind][path] = entry
    return {"zone": zone.name, "resources": resources}


def flip_byte(entry, index=0, xor=0x01):
    raw = bytearray(base64.b64decode(entry["data"]))
    raw[index] ^= xor
    entry["data"] = b64(bytes(raw))


def set_colour(entry, index, rgb):
    """Gives colour `index` of a palette entry (the page's form: 3 bytes r, g, b per colour) a new value."""
    raw = bytearray(base64.b64decode(entry["data"]))
    raw[3 * index:3 * index + 3] = bytes(rgb)
    entry["data"] = b64(bytes(raw))


# ------------------------------------------------------------------------------------------
# the KosinskiM compressor (engine/kosinski.py) - the editor saves Tiles.bin with it
# ------------------------------------------------------------------------------------------
def sample_blobs():
    rnd = random.Random(1234)
    yield "empty", b""
    yield "one byte", b"\x07"
    yield "two bytes", b"\x07\x07"
    yield "zeros", bytes(5000)
    yield "all ones", b"\xff" * 4097
    yield "ramp", bytes(i & 255 for i in range(3000))
    yield "a pattern of 3", b"abc" * 1000
    yield "random bytes", bytes(rnd.randrange(256) for _ in range(4000))
    yield "mostly zeros", bytes(rnd.choice([0] * 20 + [rnd.randrange(256)]) for _ in range(6000))
    yield "a copy from 8000 bytes back", bytes(rnd.randrange(256) for _ in range(300)) + bytes(8000) + bytes(rnd.randrange(256) for _ in range(300))
    block = bytes(rnd.randrange(256) for _ in range(256))
    yield "a copy from exactly 8192 bytes back", block + bytes(rnd.randrange(256) for _ in range(8192 - 256)) + block
    yield "runs of 256 and 257", b"\x55" * 256 + b"\x66" + b"\x55" * 257 + b"\x66" * 300
    for n in range(0, 48):
        yield "tiny %d" % n, bytes(rnd.choice([1, 2, 3]) for _ in range(n))
    for i in range(150):                                       # many small random ones with a few symbols and runs
        symbols = rnd.randrange(1, 9)
        data = bytearray()
        while len(data) < rnd.randrange(0, 3000):
            data += bytes([rnd.randrange(symbols)]) * rnd.choice([1, 1, 1, 2, 3, 7, 40])
        yield "random structure %d" % i, bytes(data)


def check_kosinski_compressor():
    count = 0
    for name, data in sample_blobs():
        packed = kosinski.compress(data)
        assert kosinski.decompress(packed)[0] == data, name
        out, end = asm_model.kos_dec(packed)
        assert out == data, "the model of the asm decoder reads %s differently" % name
        assert end == len(packed), "%s: the stream is %d bytes but the decoder stops after %d" % (name, len(packed), end)
        count += 1
    # a whole file: modules of $1000 bytes, each on a 16-byte boundary (counted from the first module)
    rnd = random.Random(99)
    for size in (0, 1, 0xFFF, 0x1000, 0x1001, 0x1FFF, 0x2000, 0x2001, 0x4321, 0x7FFF, 0x8000 + 32, 0x9FFF, 0xA001, 0xFFFF):
        data = bytes(rnd.choice([0, 0, 0, 1, 2, rnd.randrange(256)]) for _ in range(size))
        packed = kosinski.compress_moduled(data)
        assert packed[:2] == size.to_bytes(2, "big"), size
        assert kosinski.decompress_moduled(packed) == data, size
        assert asm_model.kosm_dec(packed) == data, "the asm decoder model reads a %d byte file differently" % size
        count += 1
    for bad, why in ((0xA000, "1280 tiles is read as 1024"), (0x10000, "more than 65535 bytes")):
        try:
            kosinski.compress_moduled(bytes(bad))
        except kosinski.KosError:
            continue
        raise AssertionError("%s should be refused" % why)
    # the hack's own files: our compressor writes something the game (and the asm model) reads back, and not much bigger
    zone = le.Project(ROOT).zone("avz")
    for path in zone.paths("tiles"):
        original = read(path)
        tiles = kosinski.decompress_moduled(original)
        assert asm_model.kosm_dec(original) == tiles, path
        again = kosinski.compress_moduled(tiles)
        assert asm_model.kosm_dec(again) == tiles and kosinski.decompress_moduled(again) == tiles, path
        assert len(again) <= len(original) * 1.05, "%s: %d bytes against %d in the original" % (path, len(again), len(original))
    print("OK  KosinskiM compressor: %d round trips (empty, tiny, runs, far copies, module borders, 64 KB), every one read back by the engine's decoder AND by an independent model of the asm decoder; the hack's own files compress as small as the original tool does" % count)


# ------------------------------------------------------------------------------------------
# the writers in engine/level.py are the inverse of the readers
# ------------------------------------------------------------------------------------------
def check_writers_undo_the_readers():
    zone = le.Project(ROOT).zone("avz")
    n = 0
    for path in zone.paths("blocks"):
        raw = read(path)
        assert lvl.write_blocks(lvl.read_blocks(raw)) == raw, path
        n += 1
    for path in zone.paths("chunks"):
        raw = read(path)
        assert lvl.write_chunks(lvl.read_chunks(raw)) == raw, path
        n += 1
    for path in zone.paths("layout"):
        raw = read(path)
        fg, bg = lvl.read_layout(raw)
        assert lvl.write_layout(fg, bg) == raw, "%s: the layout file is not written back byte for byte" % path
        n += 1
    for path in zone.paths("tiles"):
        tiles = lvl.decode_tiles(kosinski.decompress_moduled(read(path)))
        assert lvl.decode_tiles(lvl.encode_tiles(tiles)) == tiles, path
        n += 1
    for path in zone.paths("palette"):
        raw = read(path)
        words = struct.unpack(">64H", raw)
        assert lvl.write_palette(words) == raw
        # the colours: 3 bits per channel -> 0, 36, 73, 109, 146, 182, 219, 255 (computed here from the numbers, not with the game's helper)
        want = [tuple((((w >> s) & 7) * 510 + 7) // 14 for s in (1, 5, 9)) for w in words]
        assert lvl.read_palette(raw) == want, path
        n += 1
    # a tile is 64 pixels of 0-15
    for bad in (bytes(63), bytes(65), bytes([16] + [0] * 63)):
        try:
            lvl.encode_tiles([bad])
        except ValueError:
            continue
        raise AssertionError("a bad tile was accepted: %r" % bad[:3])
    # layouts: the rules of the file format
    row = lambda w, v=0: [v] * w
    for grid_fg, grid_bg, why in (([row(3)] * 33, [row(3)], "33 rows"), ([], [row(3)], "no rows"), ([row(3), row(2)], [row(3)], "uneven rows"),
                                  ([row(3)], [[]], "an empty row"), ([row(1022)] * 32, [row(1)], "the file is over 64 KB")):
        try:
            lvl.write_layout(grid_fg, grid_bg)
        except ValueError:
            continue
        raise AssertionError("write_layout accepted: " + why)
    big = ([[(x + y) & 0xFF for x in range(1021)] for y in range(32)], [[5]])           # (the biggest foreground that still fits: its row offsets are 16 bit)
    packed = lvl.write_layout(*big)
    assert len(packed) < 0x10000 and lvl.read_layout(packed) == big
    small = ([[1, 2, 3], [4, 5, 6]], [[7, 8], [9, 10], [11, 12]])
    assert lvl.read_layout(lvl.write_layout(*small)) == small
    print("OK  writers: %d of the hack's own files are written back byte for byte (or, for the compressed tiles, to the same tiles), palette colours match the formula, the layout file refuses what its format cannot hold (33 rows, uneven rows, over 64 KB) and takes the biggest that fits" % n)


# ------------------------------------------------------------------------------------------
# check_level_data: what would break a level
# ------------------------------------------------------------------------------------------
def level_parts(sb=None, key="avz1"):
    lv = Level(os.path.join(ROOT, "data"), levels.LEVELS[key])
    return dict(tiles=list(lv.tiles), blocks=list(lv.blocks), chunks=list(lv.chunks), fg=[list(r) for r in lv.fg], bg=[list(r) for r in lv.bg],
                col_index=bytes(lv.col_index), palettes=[("Palette.bin", read(levels.LEVELS[key]["palette"]))],
                collision=(bytes(lv.col_heights), bytes(lv.col_widths), bytes(lv.angles)))


def used_blocks_of(parts):
    """The numbers of the blocks the foreground and background of `parts` (level_parts) really draw."""
    chunks = {c for grid in (parts["fg"], parts["bg"]) for row in grid for c in row}
    return {wide.block_number(w) for c in chunks for w in parts["chunks"][c]}


def check_the_level_validator():
    good = level_parts()
    assert lvl.check_level_data(**good) == [], "the hack's own first level has no problems"

    def problems(**changes):
        return lvl.check_level_data(**dict(good, **changes))

    tiles = len(good["tiles"])
    blocks = [tuple(b) for b in good["blocks"]]
    blocks[3] = (tiles, 0, 0, 0)                                   # the first tile number that does not exist
    assert any("block 3 uses tile %d" % tiles in p for p in problems(blocks=blocks)), problems(blocks=blocks)
    blocks[3] = (tiles - 1, 0, 0, 0xE000 | (tiles - 1))             # the last real tile, with flips / line / priority bits around it: fine
    assert problems(blocks=blocks) == []
    chunks = [tuple(c) for c in good["chunks"]]
    chunks[2] = (len(good["blocks"]),) + chunks[2][1:]
    assert any("chunk 2 uses block %d" % len(good["blocks"]) in p for p in problems(chunks=chunks)), problems(chunks=chunks)
    chunks[2] = (0xFC00 | (len(good["blocks"]) - 1),) + chunks[2][1:]  # solidity / flip bits are not part of the block number
    assert problems(chunks=chunks) == []
    fg = [list(r) for r in good["fg"]]
    fg[1][1] = len(good["chunks"])
    assert any("foreground layer uses chunk %d" % len(good["chunks"]) in p for p in problems(fg=fg))
    bg = [list(r) for r in good["bg"]]
    bg[0][0] = 60000
    assert any("background layer uses chunk" in p for p in problems(bg=bg))
    assert any("empty or its rows" in p for p in problems(fg=[]))
    assert any("empty or its rows" in p for p in problems(bg=[[1, 2], [3]]))
    # The Mega Drive's limits are not limits any more (such a level is saved as .wide files): what is checked is sense, and a sanity cap
    assert problems(fg=[[0]] * 33) == [], "33 rows of chunks"
    assert problems(fg=[[0] * 3] * 256) == [] and any("at most 256" in p for p in problems(fg=[[0]] * 257)) and any("at most 256" in p for p in problems(fg=[[0] * 257]))
    assert problems(bg=[[0]] * 1024) == [] and any("at most 1024" in p for p in problems(bg=[[0]] * 1025))
    assert problems(fgf=[[0, 0]]) == [] and problems(bgb=[[0, 0], [0, 0]]) == [], "the two extra layers are optional, and checked like the others"
    assert any("FGF layer uses chunk %d" % len(good["chunks"]) in p for p in problems(fgf=[[len(good["chunks"])]]))
    assert any("BGB layer is empty or its rows" in p for p in problems(bgb=[[1, 2], [3]]))
    assert any("at most 1024" in p for p in problems(bgb=[[0]] * 1025))
    assert problems(tiles=[bytes(64)] * 2048) == [] and problems(tiles=[bytes(64)] * 4000) == [], "more tiles than a tile number of 11 bits"
    assert any("no tiles" in p for p in problems(tiles=[]))
    assert problems(blocks=[(0, 0, 0, 0)] * 1025, col_index=bytes(2 * 1025)) == [], "more blocks than a block number of 10 bits"
    assert problems(chunks=[(0,) * 64] * 2001) == [], "more chunks than SonLVL's 2000"
    for what, too_many in (("tiles", [bytes(64)] * (wide.SANITY_MAX_ITEMS + 1)), ("blocks", [(0, 0, 0, 0)] * (wide.SANITY_MAX_ITEMS + 1)),
                           ("chunks", [(0,) * 64] * (wide.SANITY_MAX_ITEMS + 1))):
        found = problems(**{what: too_many})
        assert len(found) == 1 and "%d %s" % (wide.SANITY_MAX_ITEMS + 1, what) in found[0] and "where the game and the editor stop" in found[0], found
    assert any("collision index" in p for p in problems(col_index=good["col_index"][:-2 * 400]))
    assert problems(col_index=good["col_index"] + bytes(100)) == [], "a collision index with more entries than blocks is fine (the hack's own is longer)"
    # any number of collision shapes, as long as the index points at one that is there
    shapes = (bytes(16 * 300), bytes(16 * 300), bytes(300))
    wide_index = [0, 299] * len(good["blocks"])
    assert problems(collision=shapes, col_index=wide_index) == [], "300 shapes, an index entry of 299"
    assert any("shape 299 but there are only 256" in p for p in problems(col_index=wide_index)), "the ordinary 256 shapes are too few for it"
    assert any("collision heights has 100 bytes but 300 collision shapes need 4800" in p for p in problems(collision=(bytes(100), shapes[1], shapes[2])))
    assert any("at least one collision shape" in p for p in problems(collision=(b"", b"", b"")))
    # palettes: 128 bytes (a Palette.bin) or any whole number of lines of colours
    assert any("100 bytes" in p for p in problems(palettes=[("Palette.bin", bytes(100))]))
    assert any("20 colours - a palette is whole lines of 16" in p for p in problems(palettes=[("p", [(0, 0, 0)] * 20)]))
    assert any("4097 palette lines" in p for p in problems(palettes=[("p", [(0, 0, 0)] * (16 * 4097))]))
    # a palette line is only looked at for blocks the level really DRAWS (levels share block files but have a palette of their own)
    drawn = used_blocks_of(good)
    some_drawn = min(drawn)
    some_unused = next(i for i in range(len(good["blocks"]) - 1, -1, -1) if i not in drawn)

    def with_line(block_index, line):
        out = [tuple(b) for b in good["blocks"]]
        out[block_index] = (wide.make_tile_word(0, line),) + out[block_index][1:]
        return out
    four, six = [("p", [(0, 0, 0)] * 64)], [("p", [(0, 0, 0)] * 96)]
    found = problems(blocks=with_line(some_drawn, 5), palettes=four)
    assert any("block %d uses palette line 5 but the palette has only 4 lines" % some_drawn in p for p in found), found
    assert problems(blocks=with_line(some_drawn, 5), palettes=six) == [], "line 5 is there in a palette of 6 lines"
    assert problems(blocks=with_line(some_unused, 5), palettes=four) == [], "a block that no layer draws may use any line"
    assert problems(blocks=with_line(some_drawn, 3)) == [], "the hack's own palette has lines 0-3"
    # the Act 2 levels of the hack already have a problem in their original files (a layout that points at chunk 303 of 250): it is reported, not hidden
    act2 = Level(os.path.join(ROOT, "data"), levels.LEVELS["avz1"])      # (the game only plays Act 1 so far - the zone's own reader finds the others)
    zone = le.Project(ROOT).zone("avz")
    reported = {e["name"]: zone.problems_of(e, {}) for e in zone.levels}
    assert reported["Arid Valley Zone Act 2"] and "chunk 303" in reported["Arid Valley Zone Act 2"][0] and not reported["Arid Valley Zone Act 1"]
    print("OK  check_level_data: every kind of broken file is named (missing tile / block / chunk, empty or uneven layers, short collision index, wrong palette or collision size, an index past the last shape); the Mega Drive limits are no problem (33 rows, 2048 tiles, 1025 blocks, 2001 chunks, 300 shapes, FGF / BGB) but the sanity caps are; a palette line is only checked for blocks that are drawn; flip, solidity and priority bits are not mistaken for numbers; the hack's own Act 2 problem is reported")


# ------------------------------------------------------------------------------------------
# the game reads data_custom/ first (engine/level.py)
# ------------------------------------------------------------------------------------------
def check_the_game_reads_data_custom():
    with Sandbox() as sb:
        spec = levels.LEVELS["avz1"]
        base = sb.level()
        assert base.custom_used == [] and base.problems == []
        original_tiles, original_palette = list(base.tiles), list(base.palette)
        # one edited file: only that one changes
        words = list(struct.unpack(">64H", read(spec["palette"])))
        words[3] = 0x0E00
        sb.put(spec["palette"], lvl.write_palette(words))
        lv = sb.level()
        assert lv.custom_used == ["data_custom/" + spec["palette"]] and lv.problems == []
        assert lv.palette[3] == (0, 0, 255) and lv.palette[4:] == original_palette[4:] and lv.tiles == original_tiles
        # an edited tile file (compressed like the original)
        edited = [bytes(t) for t in original_tiles]
        edited[5] = bytes([1] * 64)
        sb.put(spec["tiles"], kosinski.compress_moduled(lvl.encode_tiles(edited)))
        lv = sb.level()
        assert lv.tiles[5] == bytes([1] * 64) and lv.tiles[6] == original_tiles[6] and len(lv.custom_used) == 2 and lv.problems == []
        # a set of files that does not fit together is NOT used (not even the files that are fine): the game starts with the originals and says why
        chunks = [tuple(c) for c in base.chunks]
        chunks[2] = (len(base.blocks),) + chunks[2][1:]                    # block number that does not exist (yet)
        sb.put(spec["chunks"], lvl.write_chunks(chunks))
        lv = sb.level()
        assert lv.custom_used == [] and lv.tiles == original_tiles and lv.palette == original_palette, "all or nothing"
        assert len(lv.problems) == 1 and "data_custom/ was not used" in lv.problems[0] and "chunk 2 uses block %d" % len(base.blocks) in lv.problems[0], lv.problems
        assert lv.chunks == base.chunks, "the original chunks are what the game uses then"
        # ... until the files that go with it are there too (then they fit together)
        sb.put(spec["blocks"], lvl.write_blocks([tuple(b) for b in base.blocks] + [(0, 0, 0, 0)]))
        lv = sb.level()
        assert lv.problems == [] and len(lv.custom_used) == 4 and len(lv.blocks) == len(base.blocks) + 1 and lv.chunks[2][0] == len(base.blocks), (lv.problems, lv.custom_used)
        # a broken file of the wrong size
        sb.put(spec["palette"], bytes(100))
        lv = sb.level()
        assert lv.custom_used == [] and any("128 bytes" in p or "100 bytes" in p for p in lv.problems), lv.problems
        # garbage instead of a KosinskiM file: no crash, the same message
        sb.put(spec["palette"], read(spec["palette"]))
        sb.put(spec["tiles"], b"this is not a tile file at all")
        lv = sb.level()
        assert lv.custom_used == [] and len(lv.problems) == 1 and lv.tiles == original_tiles, lv.problems
        # a file that belongs to another level of the zone does nothing for this one
        shutil.rmtree(sb.custom)
        sb.put("avz/PaletteAct2.bin", bytes(128))
        sb.put("avz/Act 2 Layout.bin", b"garbage")
        lv = sb.level()
        assert lv.custom_used == [] and lv.problems == []
        # both forms of one file side by side (copied there by hand - the editor never leaves both): the .wide one is the one that is used
        shutil.rmtree(sb.custom)
        sb.put(spec["palette"], lvl.write_palette(words))                                      # colour 3 = pure blue
        sb.put(spec["palette"] + wide.WIDE_SUFFIX, wide.write_palette([(10, 20, 30)] * 64))     # every colour (10, 20, 30)
        lv = sb.level()
        assert lv.palette[3] == (10, 20, 30) and lv.custom_used == ["data_custom/" + spec["palette"] + wide.WIDE_SUFFIX] and lv.problems == [], (lv.palette[3], lv.custom_used, lv.problems)
        os.remove(os.path.join(sb.custom, *(spec["palette"] + wide.WIDE_SUFFIX).split("/")))
        assert sb.level().palette[3] == (0, 0, 255), "without the wide file the ordinary one is used"
        shutil.rmtree(sb.custom)
        # collision files are shared by every level
        heights = bytearray(read(spec["colarr1"]))
        heights[16 * 7] = 5
        sb.put(spec["colarr1"], bytes(heights))
        lv = sb.level()
        assert lv.custom_used == ["data_custom/" + spec["colarr1"]] and lv.col_heights[16 * 7] == 5 and lv.problems == []
    print("OK  the game reads data_custom/ first: one edited file changes only itself, files that do not fit together are all ignored (with the reason in `problems`), broken or garbage files do not crash it, files of other levels are left alone, collision files work")


# ------------------------------------------------------------------------------------------
# saving and going back
# ------------------------------------------------------------------------------------------
def check_saving_and_reverting():
    with Sandbox() as sb:
        before = tree_hash(sb.data)
        project = sb.project()
        zone = project.zone("avz")
        spec = levels.LEVELS["avz1"]
        paths = zone.paths("tiles")
        # --- the first save: the same names as in data/, the right formats, the README
        change_tile = lambda e: flip_byte(e, 5 * 64 + 9, 3)                    # tile 5, pixel 9: 0 -> 3 (or whatever xor 3 gives)
        change_palette = lambda e: set_colour(e, 3, (0, 0, 255))              # colour 3 = pure blue = the Mega Drive word $0E00
        result = le.save(project, payload_for(zone, {"tiles": {spec["tiles"]: change_tile}, "palette": {spec["palette"]: change_palette}}))
        assert result == {"saved": ["data_custom/" + spec["palette"], "data_custom/" + spec["tiles"]], "wide": {}}, result
        assert os.path.isfile(os.path.join(sb.custom, "README.txt")) and tree_hash(sb.data) == before, "data/ is never touched"
        lv = sb.level()
        original = Level(sb.data, spec)
        assert lv.tiles[5][9] == original.tiles[5][9] ^ 3 and lv.tiles[5][:9] == original.tiles[5][:9] and lv.tiles[6] == original.tiles[6]
        assert kosinski.decompress_moduled(open(os.path.join(sb.custom, "avz", "Tiles.bin"), "rb").read())[:32] == lvl.encode_tiles(original.tiles[:1]), "(a real KosinskiM file)"
        words = list(struct.unpack(">64H", read(spec["palette"])))
        words[3] = 0x0E00
        assert open(os.path.join(sb.custom, "avz", "Palette.bin"), "rb").read() == lvl.write_palette(words), "an ordinary Palette.bin: the colours fit the Mega Drive"
        assert lv.palette[3] == (0, 0, 255) and not os.path.exists(os.path.join(sb.custom, "avz", "Palette.bin.wide"))
        assert not os.path.exists(os.path.join(sb.custom, "avz", "Tiles.bin.previous")), "nothing was there before"
        first_tiles = open(os.path.join(sb.custom, "avz", "Tiles.bin"), "rb").read()
        # --- the second save keeps the copy that was there as <name>.previous
        le.save(project, payload_for(zone, {"tiles": {spec["tiles"]: lambda e: flip_byte(e, 5 * 64 + 10, 1)}}))
        assert open(os.path.join(sb.custom, "avz", "Tiles.bin.previous"), "rb").read() == first_tiles
        assert not os.path.exists(os.path.join(sb.custom, "avz", "Palette.bin.previous")), "only the files that were saved again get a .previous"
        assert not [n for n in os.listdir(os.path.join(sb.custom, "avz")) if n.startswith(".")], "no temporary files are left behind"
        # --- all or nothing: one bad item stops the whole save
        snapshot = tree_hash(sb.custom)
        refused = 0
        # what the refusal has to say - a bad save that is refused by some OTHER check than the one it is meant for proves nothing
        # (an earlier version of this list refused the layer settings of a level that does not exist only because its palette was too short)
        because = {"layout data of the wrong size": "whole number of 4-byte words", "a palette of 100 bytes": "whole lines of 16 colours",
                   "a pixel of colour 16": "colour numbers 0-15", "a tile of 65 pixels": "tiles are 64 pixels",
                   "a tile word above 2^53 (the page cannot count that high)": "between 0 and 9007199254740991", "a block of 6 tile words": "a block is 4 tile words",
                   "a chunk of 63 block words": "a chunk is 64 block words", "4097 palette lines": "too many",
                   "a palette that is not whole lines of 16 colours": "whole lines of 16 colours",
                   "a foreground of 257 rows": "out of range", "a BGB layer of 1025 columns": "out of range",
                   "a layout without its foreground": "fg layer is missing", "a layer that does not exist": "needs its layers",
                   "half a ring": "an x and a y", "a ring at x = 40000": "out of range",
                   "an odd number of collision index entries": "2 entries per block",
                   "layer settings of a level that does not exist": "no level called", "layer settings that are not a dictionary": "have to be {level",
                   "collision heights of the wrong size": "16 for each", "bad base64": "not valid base64", "an unknown kind": "unknown kind",
                   "nothing": "nothing to save", "an unknown zone": "no zone", "a path out of the zone": "may not be saved",
                   "a file that is not a palette of the zone": "may not be saved", "a list": "bad request"}
        bad_layout = lambda e: e["layers"].update(fg={"w": 2, "h": 2, "data": b64(bytes(7))})
        for payload, why in ((payload_for(zone, {"palette": {spec["palette"]: change_palette}, "layout": {spec["layout"]: bad_layout}}), "layout data of the wrong size"),
                             (payload_for(zone, {"palette": {spec["palette"]: lambda e: e.update(data=b64(bytes(100)))}}), "a palette of 100 bytes"),
                             (payload_for(zone, {"tiles": {spec["tiles"]: lambda e: e.update(data=b64(bytes([16] * 64)))}}), "a pixel of colour 16"),
                             (payload_for(zone, {"tiles": {spec["tiles"]: lambda e: e.update(data=b64(bytes(65)))}}), "a tile of 65 pixels"),
                             (payload_for(zone, {"blocks": {spec["blocks"]: lambda e: e.update(data=le.words_to_wire("Q", [1 << 60] * 4))}}), "a tile word above 2^53 (the page cannot count that high)"),
                             (payload_for(zone, {"blocks": {spec["blocks"]: lambda e: e.update(data=le.words_to_wire("Q", [1] * 6))}}), "a block of 6 tile words"),
                             (payload_for(zone, {"chunks": {spec["chunks"]: lambda e: e.update(data=le.words_to_wire("I", [0] * 63))}}), "a chunk of 63 block words"),
                             (payload_for(zone, {"palette": {spec["palette"]: lambda e: e.update(data=b64(bytes(48 * 4097)))}}), "4097 palette lines"),
                             (payload_for(zone, {"palette": {spec["palette"]: lambda e: e.update(data=b64(bytes(60)))}}), "a palette that is not whole lines of 16 colours"),
                             (payload_for(zone, {"layout": {spec["layout"]: lambda e: e["layers"].update(fg={"w": 1, "h": 257, "data": le.words_to_wire("I", [0] * 257)})}}), "a foreground of 257 rows"),
                             (payload_for(zone, {"layout": {spec["layout"]: lambda e: e["layers"].update(bgb={"w": 1025, "h": 1, "data": le.words_to_wire("I", [0] * 1025)})}}), "a BGB layer of 1025 columns"),
                             (payload_for(zone, {"layout": {spec["layout"]: lambda e: e["layers"].pop("fg")}}), "a layout without its foreground"),
                             (payload_for(zone, {"layout": {spec["layout"]: lambda e: e["layers"].update(sky={"w": 1, "h": 1, "data": le.words_to_wire("I", [0])})}}), "a layer that does not exist"),
                             (payload_for(zone, {"rings": {spec["rings"]: lambda e: e.update(data=le.words_to_wire("H", [1, 2, 3]))}}), "half a ring"),
                             (payload_for(zone, {"rings": {spec["rings"]: lambda e: e.update(data=le.words_to_wire("H", [40000, 5]))}}), "a ring at x = 40000"),
                             (payload_for(zone, {"colind": {spec["colind"]: lambda e: e.update(data=le.words_to_wire("I", [1, 2, 3]))}}), "an odd number of collision index entries"),
                             ({"zone": "avz", "resources": None, "layer_settings": {"nowhere": {}}}, "layer settings of a level that does not exist"),
                             ({"zone": "avz", "resources": None, "layer_settings": [1]}, "layer settings that are not a dictionary"),
                             (payload_for(zone, {"collision": lambda c: c.update(heights=b64(bytes(100)))}), "collision heights of the wrong size"),
                             ({"zone": "avz", "resources": {"palette": {"avz/Palette.bin": {"data": "!!not base64!!"}}}}, "bad base64"),
                             ({"zone": "avz", "resources": {"bogus": {}}}, "an unknown kind"),
                             ({"zone": "avz", "resources": {}}, "nothing"),
                             ({"zone": "nowhere", "resources": {"palette": {}}}, "an unknown zone"),
                             ({"zone": "avz", "resources": {"palette": {"avz/../../evil.bin": {"data": b64(bytes(128))}}}}, "a path out of the zone"),
                             ({"zone": "avz", "resources": {"palette": {"avz/Objects.bin": {"data": b64(bytes(128))}}}}, "a file that is not a palette of the zone"),
                             (["not", "a", "dict"], "a list"), ):
            try:
                le.save(project, payload)
            except le.Rejected as exc:
                refused += 1
                assert because[why] in str(exc), "refused (%s), but for another reason: %s" % (why, exc)
            else:
                raise AssertionError("this save should have been refused: " + why)
            assert tree_hash(sb.custom) == snapshot, "refused (%s), and still nothing was written" % why
        # a save that would make a level worse is refused: the layout points at a chunk that is not there any more
        shrink = lambda e: e.update(data=b64(base64.b64decode(e["data"])[:256 * 10]))                # (10 chunks of 64 cells of 4 bytes)
        try:
            le.save(project, payload_for(zone, {"chunks": {spec["chunks"]: shrink}}))
        except le.Rejected as exc:
            assert "would not work" in str(exc) and "chunk" in str(exc), str(exc)
        else:
            raise AssertionError("fewer chunks than the layout uses must be refused")
        assert tree_hash(sb.custom) == snapshot
        # ... but a problem the ORIGINAL files already have does not stop other saves (the Act 2 levels of the hack)
        le.save(project, payload_for(zone, {"palette": {"avz/PaletteAct2.bin": change_palette}}))
        assert os.path.isfile(os.path.join(sb.custom, "avz", "PaletteAct2.bin"))
        # --- the layout survives a trip through the server unchanged
        le.save(project, payload_for(zone, {"layout": {spec["layout"]: lambda e: None}}))
        assert open(os.path.join(sb.custom, "avz", "Layout.bin"), "rb").read() == read(spec["layout"])
        # --- write_custom itself refuses to leave data_custom/
        for evil in ("../escape.bin", "avz/../../escape.bin", "/tmp/escape.bin"):
            try:
                project.write_custom({evil: b"x"})
            except le.Rejected:
                pass
            else:
                raise AssertionError("%r was written" % evil)
        assert not os.path.exists(os.path.join(sb.tmp, "escape.bin")) and not os.path.exists("/tmp/escape.bin")
        # --- going back: only known files, asked for by name; a bad name in the list stops everything
        have = sorted(os.listdir(os.path.join(sb.custom, "avz")))
        try:
            project.revert([spec["palette"], "../data/avz/Objects.bin"])
        except le.Rejected:
            pass
        else:
            raise AssertionError("a path that is not a level file was accepted")
        assert sorted(os.listdir(os.path.join(sb.custom, "avz"))) == have, "nothing was deleted by the refused request"
        for evil in ([], None, "avz/Palette.bin", [5], [[1]], [{"a": 1}], [None], ["avz/Objects.bin"]):
            try:
                project.revert(evil)
            except le.Rejected:
                continue
            raise AssertionError("revert accepted %r" % (evil,))
        removed = project.revert([spec["tiles"], spec["palette"]])
        assert sorted(removed) == sorted("data_custom/" + p for p in (spec["tiles"], spec["palette"])), removed
        assert not [n for n in os.listdir(os.path.join(sb.custom, "avz")) if n.startswith(("Tiles.bin", "Palette.bin"))], "the .previous copies go too"
        assert os.path.isfile(os.path.join(sb.custom, "avz", "Layout.bin")) and os.path.isfile(os.path.join(sb.custom, "avz", "PaletteAct2.bin")), "the others stay"
        assert tree_hash(sb.data) == before
        # --- collision files: three shared files, any of them alone
        heights = bytearray(read("collision/Collision array 1.bin"))
        heights[0] = 9
        le.save(project, payload_for(zone, {"collision": lambda c: c.update(heights=b64(bytes(heights)))}))
        assert open(os.path.join(sb.custom, "collision", "Collision array 1.bin"), "rb").read() == bytes(heights)
        assert not os.path.exists(os.path.join(sb.custom, "collision", "Collision array 2.bin")) or open(os.path.join(sb.custom, "collision", "Collision array 2.bin"), "rb").read() == read("collision/Collision array 2.bin")
    print("OK  save / revert: the right names and formats, the README, .previous copies, no temporary files, all-or-nothing on %d kinds of bad request, a save that would break a level is refused (a problem the original already had is not), the layout round-trips, nothing can be written or deleted outside the level files, data/ never changes" % refused)


# ------------------------------------------------------------------------------------------
# .wide files: what does not fit a Mega Drive file is saved in the PC game's format, and the ordinary file comes back when it fits
# ------------------------------------------------------------------------------------------
def check_wide_files_through_the_server():
    with Sandbox() as sb:
        project = sb.project()
        spec = levels.LEVELS["avz1"]
        original = Level(sb.data, spec)

        def custom_files():
            return sorted(os.path.relpath(os.path.join(b, n), sb.custom).replace(os.sep, "/") for b, _, names in os.walk(sb.custom) for n in names if n != "README.txt")

        def game(**kw):
            return Level(sb.data, spec, custom_root=sb.custom, key="avz1", **kw)

        # --- a palette with a colour the Mega Drive cannot show: the dry run says so and writes nothing, the save writes Palette.bin.wide
        odd = lambda e: set_colour(e, 5, (10, 20, 30))
        payload = payload_for(sb.zone(), {"palette": {spec["palette"]: odd}})
        dry = le.save(project, payload, dry_run=True)
        assert dry["dry_run"] is True and dry["saved"] == ["data_custom/" + spec["palette"] + ".wide"], dry
        assert list(dry["wide"]) == [spec["palette"]] and "8 levels per colour channel" in dry["wide"][spec["palette"]][0], dry
        assert not os.path.exists(sb.custom), "a dry run writes nothing"
        result = le.save(project, payload)
        assert result["saved"] == dry["saved"] and result["wide"] == dry["wide"] and "dry_run" not in result
        assert custom_files() == [spec["palette"] + ".wide"] and open(os.path.join(sb.custom, *(spec["palette"] + ".wide").split("/")), "rb").read(4) == b"WIDE"
        lv = game()
        assert lv.problems == [] and lv.palette[5] == (10, 20, 30) and lv.custom_used == ["data_custom/" + spec["palette"] + ".wide"], (lv.problems, lv.custom_used)
        entry = sb.zone().describe()["resources"]["palette"][spec["palette"]]
        assert entry["source"] == "custom" and entry["wide"] is True and base64.b64decode(entry["data"])[15:18] == bytes((10, 20, 30))
        # --- the colour fits the Mega Drive again: the ordinary Palette.bin is written, and the wide file is put aside (it cannot come back to life)
        fits = lambda e: set_colour(e, 5, (73, 36, 0))
        result = le.save(project, payload_for(sb.zone(), {"palette": {spec["palette"]: fits}}))
        assert result == {"saved": ["data_custom/" + spec["palette"]], "wide": {}}, result
        assert custom_files() == sorted([spec["palette"], spec["palette"] + ".wide.previous"]), custom_files()
        lv = game()
        assert lv.palette[5] == (73, 36, 0) and lv.custom_used == ["data_custom/" + spec["palette"]]
        # --- a layout with 33 rows, an FGF and a BGB layer, and the settings of the two layers (layers.json)
        def taller(e):
            fg = le.grid_from_wire(e["layers"]["fg"], "fg")
            fg += [[0] * len(fg[0]) for _ in range(33 - len(fg))]
            e["layers"]["fg"] = le.grid_to_wire(fg)
            e["layers"]["fgf"] = le.grid_to_wire([[0, 5, 0], [0, 0, 6]])
            e["layers"]["bgb"] = le.grid_to_wire([[7] * 4] * 3)
        payload = payload_for(sb.zone(), {"layout": {spec["layout"]: taller}})
        payload["layer_settings"] = {"avz1": {"fgf": {"enabled": True, "scroll_x": 0.75, "opacity": 100, "over_objects": False}, "bgb": {"enabled": True, "auto_x": 0.25}}}
        dry = le.save(project, payload, dry_run=True)
        assert dry["saved"] == ["data_custom/" + spec["layout"] + ".wide", "data_custom/layers.json"], dry
        assert len(dry["wide"][spec["layout"]]) == 2 and any("33 rows" in r for r in dry["wide"][spec["layout"]]) and any("FGF or BGB" in r for r in dry["wide"][spec["layout"]])
        assert "layers.json" not in dry["wide"], "the settings file is plain text, never .wide"
        le.save(project, payload)
        assert spec["layout"] + ".wide" in custom_files() and "layers.json" in custom_files()
        lv = game()
        assert lv.problems == [] and len(lv.fg) == 33 and lv.fg[:len(original.fg)] == original.fg, lv.problems
        assert lv.fgf == [[0, 5, 0], [0, 0, 6]] and lv.bgb == [[7] * 4] * 3
        assert (lv.layer_settings["fgf"]["enabled"], lv.layer_settings["fgf"]["scroll_x"], lv.layer_settings["fgf"]["opacity"], lv.layer_settings["fgf"]["over_objects"]) == (True, 0.75, 100, False)
        assert (lv.layer_settings["bgb"]["enabled"], lv.layer_settings["bgb"]["auto_x"], lv.layer_settings["bgb"]["scroll_x"]) == (True, 0.25, 0.5)
        written = json.load(open(os.path.join(sb.custom, "layers.json")))
        assert list(written) == ["avz1"] and written["avz1"]["fgf"]["scroll_x"] == 0.75 and set(written["avz1"]["fgf"]) == set(layers_keys("fgf")), written
        desc_entry = next(e for e in sb.zone().describe()["levels"] if e.get("game_key") == "avz1")
        assert desc_entry["layers_custom"] is True and desc_entry["layer_settings"]["fgf"]["opacity"] == 100
        # saving the settings of the level again replaces them; a key that is not a setting is refused, nothing is written then
        payload = {"zone": "avz", "resources": None, "layer_settings": {"avz1": {"fgf": {"enabled": False}}}}
        le.save(project, payload)
        assert game().layer_settings["fgf"]["enabled"] is False
        # the settings of a level this save does not mention are kept (a level the game does not have yet may have some in the file) ...
        mine = os.path.join(sb.custom, "layers.json")
        data = json.load(open(mine))
        data["avz2"] = {"fgf": {"enabled": True, "opacity": 90}}
        open(mine, "w").write(json.dumps(data))
        le.save(project, {"zone": "avz", "resources": None, "layer_settings": {"avz1": {"fgf": {"enabled": True, "opacity": 40}}}})
        data = json.load(open(mine))
        assert data["avz2"] == {"fgf": {"enabled": True, "opacity": 90}}, "the other level's settings were lost: %r" % (data,)
        assert data["avz1"]["fgf"]["enabled"] is True and data["avz1"]["fgf"]["opacity"] == 40, data
        # ... and a file that is not JSON at all is replaced, not a reason to fail
        open(mine, "w").write("{this is not json")
        le.save(project, {"zone": "avz", "resources": None, "layer_settings": {"avz1": {"fgf": {"enabled": False}}}})
        assert list(json.load(open(mine))) == ["avz1"] and game().layer_settings["fgf"]["enabled"] is False
        snapshot = tree_hash(sb.custom)
        for wrong in ({"avz1": {"fgf": {"speed": 3}}}, {"avz1": {"fgf": {"opacity": 300}}}, {"avz1": {"sky": {}}}, {"avz1": {"bgb": {"scroll_x": 1000}}}, {"avz1": {"fgf": {"enabled": 1}}}):
            try:
                le.save(project, {"zone": "avz", "resources": None, "layer_settings": wrong})
            except le.Rejected:
                pass
            else:
                raise AssertionError("these settings should have been refused: %r" % (wrong,))
            assert tree_hash(sb.custom) == snapshot
        # --- more than 2047 tiles (a tile number has 11 bits in the ordinary file): Tiles.bin.wide
        def more_tiles(e):
            e["data"] = b64(base64.b64decode(e["data"]) + bytes(64 * 2100))
        result = le.save(project, payload_for(sb.zone(), {"tiles": {spec["tiles"]: more_tiles}}))
        assert result["saved"] == ["data_custom/" + spec["tiles"] + ".wide"] and "tiles" in result["wide"][spec["tiles"]][0], result
        lv = game()
        assert lv.problems == [] and len(lv.tiles) == len(original.tiles) + 2100 and lv.tiles[:len(original.tiles)] == original.tiles
        # --- more than 256 collision shapes: all three collision files become .wide files (the game reads the heights, widths and angles together)
        heights, widths, angles = (bytes(original.col_heights), bytes(original.col_widths), bytes(original.angles))
        def more_shapes(c):
            c["heights"], c["widths"], c["angles"] = b64(heights + bytes(16 * 44)), b64(widths + bytes(16 * 44)), b64(angles + bytes(44))
        result = le.save(project, payload_for(sb.zone(), {"collision": more_shapes}))
        assert result["saved"] == sorted("data_custom/" + p + ".wide" for p in le.COLLISION_PATHS) and sorted(result["wide"]) == sorted(le.COLLISION_PATHS), result
        lv = game()
        assert lv.problems == [] and len(lv.angles) == 300 and len(lv.col_heights) == 300 * 16 and lv.col_heights[:len(heights)] == heights
        d = sb.zone().describe()["resources"]["collision"]
        assert d["source"] == "custom" and d["wide"] is True and len(base64.b64decode(d["angles"])) == 300
        # --- rings: any number, saved in the ordinary Rings.bin (sorted by x, the dummy first, the end marker last)
        rings = [((i * 37) % 30000, (i * 11) % 3000) for i in range(5000)]
        flat = [v for xy in rings for v in xy]
        result = le.save(project, payload_for(sb.zone(), {"rings": {spec["rings"]: lambda e: e.update(data=le.words_to_wire("H", flat))}}))
        assert result == {"saved": ["data_custom/" + spec["rings"]], "wide": {}}, result
        raw = open(os.path.join(sb.custom, *spec["rings"].split("/")), "rb").read()
        assert len(raw) == 4 * 5002 and raw[:4] == bytes(4) and raw[-4:] == b"\xff\xff\xff\xff"
        assert sorted(lvl.read_rings(raw)) == sorted(rings) and [r[0] for r in lvl.read_rings(raw)] == sorted(r[0] for r in rings)
        assert sorted(lvl.read_rings(game().rings_raw)) == sorted(rings), "the game uses the saved rings"
        # --- going back removes the ordinary file, the wide one and the .previous copies; layers.json goes back too
        everything = [spec["tiles"], spec["layout"], spec["palette"], spec["rings"]] + list(le.COLLISION_PATHS) + ["layers.json"]
        removed = project.revert(everything)
        assert custom_files() == [], custom_files()
        assert sorted(removed) == sorted("data_custom/" + p for p in everything), removed
        lv = game()
        assert lv.custom_used == [] and lv.problems == [] and lv.fgf is None and lv.layer_settings["fgf"]["enabled"] is False
    print("OK  .wide files through the server: a colour / layout / tile / collision count the Mega Drive cannot hold gives a .wide file (with the reasons, nothing written by a dry run), the game loads it, the ordinary file returns when it fits again, FGF / BGB settings are validated and saved in layers.json, 5000 rings, and going back removes every form of the files")


def layers_keys(name):
    from engine import layers
    return layers.DEFAULTS[name].keys()


def check_scroll_bands_and_white_shapes_through_the_server():
    """Scroll bands (FGF, BGB) and the white shape (foreground, FGF) go through the same door as the other layer settings: they are checked the way the
    game checks them, written to layers.json (with every key), loaded by the game and described to the page; old files without them still load."""
    from engine import layers
    with Sandbox() as sb:
        project = sb.project()
        spec = levels.LEVELS["avz1"]
        mine = os.path.join(sb.custom, "layers.json")

        def game():
            return Level(sb.data, spec, custom_root=sb.custom, key="avz1")

        def save(settings):
            return le.save(project, {"zone": "avz", "resources": None, "layer_settings": {"avz1": settings}})

        # --- everything at once: two bands on the FGF (one with both numbers, one standing still), one on the BGB, the white shape of the foreground and FGF
        fgf_bands = [{"height": 96, "scroll_x": 0.5, "auto_x": -0.25}, {"height": 160, "scroll_x": 0}]
        result = save({"fgf": {"enabled": True, "bands": fgf_bands, "silhouette": False, "silhouette_opacity": 100},
                       "bgb": {"enabled": True, "bands": [{"height": 256, "scroll_x": -0.5}]},
                       "fg": {"silhouette": True, "silhouette_opacity": 200}})
        assert result["saved"] == ["data_custom/layers.json"] and result["wide"] == {}, result
        written = json.load(open(mine))
        assert list(written) == ["avz1"] and sorted(written["avz1"]) == ["bgb", "fg", "fgf"], written
        assert set(written["avz1"]["fgf"]) == set(layers_keys("fgf")) and set(written["avz1"]["bgb"]) == set(layers_keys("bgb")) and set(written["avz1"]["fg"]) == {"silhouette", "silhouette_opacity"}
        assert written["avz1"]["fgf"]["bands"] == [{"height": 96, "scroll_x": 0.5, "auto_x": -0.25}, {"height": 160, "scroll_x": 0.0}], "(numbers are saved as numbers: 0 stays 0)"
        assert written["avz1"]["bgb"]["bands"] == [{"height": 256, "scroll_x": -0.5}] and "silhouette" not in written["avz1"]["bgb"], "the BGB has no white shape"
        assert written["avz1"]["fg"] == {"silhouette": True, "silhouette_opacity": 200}
        lv = game()
        assert lv.problems == [], lv.problems
        assert lv.layer_settings["fgf"]["bands"] == [{"height": 96, "scroll_x": 0.5, "auto_x": -0.25}, {"height": 160, "scroll_x": 0.0}]
        assert (lv.layer_settings["fgf"]["silhouette"], lv.layer_settings["fgf"]["silhouette_opacity"]) == (False, 100)
        assert lv.layer_settings["bgb"]["bands"] == [{"height": 256, "scroll_x": -0.5}] and lv.layer_settings["fg"] == {"silhouette": True, "silhouette_opacity": 200}
        entry = next(e for e in sb.zone().describe()["levels"] if e.get("game_key") == "avz1")
        assert entry["layers_custom"] is True and entry["layer_settings"] == lv.layer_settings, "the page is told what the game loads"
        json.dumps(entry["layer_settings"])
        # the list the game holds is its own: changing it does not change the next level that is loaded (or the defaults)
        lv.layer_settings["fgf"]["bands"].append({"height": 1})
        assert game().layer_settings["fgf"]["bands"] == fgf_bands[:1] + [{"height": 160, "scroll_x": 0.0}] and layers.DEFAULTS["fgf"]["bands"] == []

        # --- the settings of a layer that are left out come back as the defaults (a page that only knows some settings cannot break the others)
        save({"fg": {"silhouette": False}})
        written = json.load(open(mine))["avz1"]
        assert written["fg"] == {"silhouette": False, "silhouette_opacity": 255} and written["fgf"]["bands"] == [] and written["bgb"]["bands"] == []
        assert game().layer_settings["fg"]["silhouette"] is False

        # --- a file from before (no bands, no white shape, no foreground) still loads, with the defaults for what it does not say
        old = {"avz1": {"fgf": {"enabled": True, "scroll_x": 0.75, "opacity": 100, "over_objects": False}, "bgb": {"enabled": True, "auto_x": 0.25}}}
        open(mine, "w").write(json.dumps(old))
        lv = game()
        assert lv.problems == [] and lv.layer_settings["fgf"]["bands"] == [] and lv.layer_settings["bgb"]["bands"] == []
        assert lv.layer_settings["fg"] == {"silhouette": True, "silhouette_opacity": 255} and lv.layer_settings["fgf"]["silhouette"] is True and lv.layer_settings["fgf"]["silhouette_opacity"] == 255
        assert (lv.layer_settings["fgf"]["scroll_x"], lv.layer_settings["fgf"]["opacity"], lv.layer_settings["bgb"]["auto_x"]) == (0.75, 100, 0.25)

        # --- wrong settings are refused with the first problem named, and nothing is written (the file stays as it was)
        before = tree_hash(sb.custom)
        wrong = [
            ({"fgf": {"bands": "stripes"}}, "bands"),
            ({"fgf": {"bands": {"height": 8}}}, "bands"),
            ({"fgf": {"bands": [[8]]}}, "bands"),
            ({"fgf": {"bands": [{}]}}, "height"),
            ({"fgf": {"bands": [{"height": 0}]}}, "height"),
            ({"fgf": {"bands": [{"height": -4}]}}, "height"),
            ({"fgf": {"bands": [{"height": 1.5}]}}, "height"),
            ({"fgf": {"bands": [{"height": 64.0}]}}, "height"),
            ({"fgf": {"bands": [{"height": True}]}}, "height"),
            ({"fgf": {"bands": [{"height": "64"}]}}, "height"),
            ({"fgf": {"bands": [{"height": 131073}]}}, "height"),
            ({"fgf": {"bands": [{"height": 8, "speed": 3}]}}, "speed"),
            ({"fgf": {"bands": [{"height": 8, "scroll_x": 65}]}}, "scroll_x"),
            ({"fgf": {"bands": [{"height": 8, "scroll_x": -64.5}]}}, "scroll_x"),
            ({"bgb": {"bands": [{"height": 8, "auto_x": 100}]}}, "auto_x"),
            ({"bgb": {"bands": [{"height": 8, "auto_x": float("nan")}]}}, "auto_x"),
            ({"bgb": {"bands": [{"height": 8, "auto_x": float("inf")}]}}, "auto_x"),
            ({"bgb": {"bands": [{"height": 8, "scroll_x": True}]}}, "scroll_x"),
            ({"bgb": {"bands": [{"height": 8, "scroll_x": "1"}]}}, "scroll_x"),
            ({"bgb": {"bands": [{"height": 8}] * 257}}, "257"),
            ({"bgb": {"bands": [{"height": 8}, {"height": 0}]}}, "bands[1]"),
            ({"fg": {"enabled": True}}, "enabled"),
            ({"fg": {"scroll_x": 1}}, "scroll_x"),
            ({"fg": {"bands": []}}, "bands"),
            ({"fg": {"silhouette_opacity": 256}}, "silhouette_opacity"),
            ({"fg": {"silhouette_opacity": -1}}, "silhouette_opacity"),
            ({"fg": {"silhouette_opacity": 1.5}}, "silhouette_opacity"),
            ({"fg": {"silhouette": "yes"}}, "silhouette"),
            ({"fg": {"silhouette": 1}}, "silhouette"),
            ({"fgf": {"silhouette_opacity": 300}}, "silhouette_opacity"),
            ({"bgb": {"silhouette": True}}, "silhouette"),
            ({"bgb": {"silhouette_opacity": 255}}, "silhouette_opacity"),
        ]
        for settings, word in wrong:
            try:
                save(settings)
            except le.Rejected as why:
                assert word in str(why), "the message for %r should say %r: %s" % (settings, word, why)
            else:
                raise AssertionError("these settings should have been refused: %r" % (settings,))
            assert tree_hash(sb.custom) == before, "a refused save writes nothing: %r" % (settings,)
        # exactly 256 bands and the biggest band are fine
        save({"bgb": {"bands": [{"height": 131072}] + [{"height": 1}] * 255}})
        assert len(game().layer_settings["bgb"]["bands"]) == 256 and game().layer_settings["bgb"]["bands"][0]["height"] == 131072
        save({"fgf": {"bands": [{"height": 8, "scroll_x": 64, "auto_x": -64}]}})
        assert game().layer_settings["fgf"]["bands"] == [{"height": 8, "scroll_x": 64.0, "auto_x": -64.0}]
        # a save through the dry run (the Save window's question) checks the same things and writes nothing
        before = tree_hash(sb.custom)
        try:
            le.save(project, {"zone": "avz", "resources": None, "layer_settings": {"avz1": {"fgf": {"bands": [{"height": 0}]}}}}, dry_run=True)
        except le.Rejected:
            pass
        else:
            raise AssertionError("the dry run has to refuse the same settings")
        dry = le.save(project, {"zone": "avz", "resources": None, "layer_settings": {"avz1": {"fgf": {"bands": [{"height": 9}]}}}}, dry_run=True)
        assert dry["saved"] == ["data_custom/layers.json"] and tree_hash(sb.custom) == before
    print("OK  scroll bands and white shapes through the server: saved with every key in layers.json, loaded by the game and described to the page, old files get the defaults, %d kinds of wrong settings refused with the problem named and nothing written" % len(wrong))


# ------------------------------------------------------------------------------------------
# what the page is told about the zone
# ------------------------------------------------------------------------------------------
def check_the_zone_description():
    with Sandbox() as sb:
        zone = sb.zone()
        desc = zone.describe()
        json.dumps(desc)                                                        # everything can be sent as JSON
        spec = levels.LEVELS["avz1"]
        game = Level(sb.data, spec)
        entry = next(e for e in desc["levels"] if e.get("game_key") == "avz1")
        assert entry["limits_px"] == [0, 0x6000, 0, 0x1200] and entry["start"] == [0x2A8, 0xCC] and entry["night_palette"] == spec["night_palette"]
        assert [e["name"] for e in desc["levels"]].count("Arid Valley Zone Act 1") == 1
        marked = sorted(e["game_key"] for e in desc["levels"] if e.get("game_key"))
        assert marked == ["avz1", "avz1s2"], "only the levels the game can play are marked: act 1 and (since stage 13) its cave, section 2 - not act 2: %s" % marked
        cave = next(e for e in desc["levels"] if e.get("game_key") == "avz1s2")
        assert cave["name"] == "Arid Valley Zone Act 1 Section2" and cave["layout"] == "avz/LayoutSec2.bin" and cave["rings"] == "avz/RingsSec1.bin" and cave["palette"] == "avz/PaletteNight.bin"
        assert cave["start"] == [0x2A0, 0xEC] and cave["limits_px"] == [0, 0x6000, 0, 0x1200], "the cave's start and limits come from the game's own entry"
        res = desc["resources"]
        # the wire format is the same whatever the file was: 64 bytes per tile, u64 per tile word, u32 per block word / index entry / chunk number,
        # 3 bytes per colour, u16 per ring coordinate (see the comment above words_to_wire in tools/level_editor.py)
        u = lambda fmt, values: struct.pack(">%d%s" % (len(values), fmt), *values)
        assert base64.b64decode(res["tiles"][spec["tiles"]]["data"]) == b"".join(game.tiles)
        assert base64.b64decode(res["blocks"][spec["blocks"]]["data"]) == u("Q", [w for b in game.blocks for w in b])
        assert base64.b64decode(res["chunks"][spec["chunks"]]["data"]) == u("I", [w for c in game.chunks for w in c])
        assert base64.b64decode(res["colind"][spec["colind"]]["data"]) == u("I", list(read(spec["colind"])))
        assert base64.b64decode(res["palette"][spec["palette"]]["data"]) == bytes(c for rgb in game.palette for c in rgb)
        assert base64.b64decode(res["palette"][spec["palette"]]["data"]) == bytes(c for rgb in lvl.read_palette(read(spec["palette"])) for c in rgb)
        assert spec["night_palette"] in res["palette"], "the palette only the game knows is listed too"
        layers = res["layout"][spec["layout"]]["layers"]
        assert set(layers) == {"fg", "bg", "fgf", "bgb"} and layers["fgf"] is None and layers["bgb"] is None, "the extra layers are there to be added"
        assert le.grid_from_wire(layers["fg"], "fg") == game.fg and le.grid_from_wire(layers["bg"], "bg") == game.bg
        assert base64.b64decode(res["rings"][spec["rings"]]["data"]) == u("H", [v for xy in lvl.read_rings(read(spec["rings"])) for v in xy])
        col = res["collision"]
        assert [base64.b64decode(col[k]) for k in ("heights", "widths", "angles")] == [read(p) for p in le.COLLISION_PATHS]
        assert all(r["source"] == "original" and r["wide"] is False for kind in ("tiles", "blocks", "chunks", "colind", "palette", "layout", "rings") for r in res[kind].values())
        assert col["source"] == "original" and col["wide"] is False
        script = game.tile_scripts[0]
        anim = desc["animated"][spec["tiles"]][0]
        assert (anim["first_tile"], anim["tiles"], anim["duration"]) == (script.first_tile, len(script.pictures[0]), script.duration)
        assert [base64.b64decode(p) for p in anim["pictures"]] == [b"".join(p) for p in script.pictures]
        assert desc["limits"] == {"tiles": 2047, "blocks": 1024, "chunks": 2000, "layout_rows": 32, "palette_lines": 4, "shapes": 256}, "what an ordinary file holds"
        assert desc["max"] == {"items": 1 << 20, "palette_lines": 4096, "layer_axis": 1024, "fg_axis": 256, "ring_x": 0x7FFF, "ring_y": 0x7FFF}, "where the editor stops"
        assert entry["layer_settings"]["fgf"]["enabled"] is False and entry["layer_settings"]["bgb"]["scroll_x"] == 0.5 and entry["layers_custom"] is False, "the defaults of the two extra layers: off"
        problems = {e["name"]: e["problems"] for e in desc["levels"]}
        assert problems["Arid Valley Zone Act 1"] == [] and any("chunk 303" in p for p in problems["Arid Valley Zone Act 2"])
        # your edited files are shown instead of the originals ...
        words = list(struct.unpack(">64H", read(spec["palette"])))
        words[1] = 0x0222
        sb.put(spec["palette"], lvl.write_palette(words))
        sb.put("collision/Collision array 1.bin", bytes(4096))
        desc = sb.zone().describe()
        assert desc["resources"]["palette"][spec["palette"]]["source"] == "custom" and desc["resources"]["palette"]["avz/PaletteNight.bin"]["source"] == "original"
        assert base64.b64decode(desc["resources"]["palette"][spec["palette"]]["data"])[3:6] == bytes((36, 36, 36)), "colour 1 = $0222 = (36, 36, 36)"
        assert desc["resources"]["collision"]["source"] == "custom" and base64.b64decode(desc["resources"]["collision"]["heights"]) == bytes(4096)
        assert desc["warnings"] == []
        # ... unless they are broken: then the original is shown, with a note saying why (and saving replaces the broken copy)
        sb.put(spec["tiles"], b"garbage")
        sb.put("collision/Collision array 2.bin", bytes(10))
        desc = sb.zone().describe()
        assert desc["resources"]["tiles"][spec["tiles"]]["source"] == "original" and base64.b64decode(desc["resources"]["tiles"][spec["tiles"]]["data"]) == b"".join(game.tiles)
        assert any("Tiles.bin could not be read" in w for w in desc["warnings"]), desc["warnings"]
        assert base64.b64decode(desc["resources"]["collision"]["widths"]) == read(le.COLLISION_PATHS[1]), "a collision file of the wrong size is not used"
    print("OK  the zone description: every file, level, limit and animated tile the page needs matches what the game itself loads; edited files are shown in place of the originals, broken ones are replaced by the originals with a note")


# ------------------------------------------------------------------------------------------
# the server: who may talk to it, and what it will do
# ------------------------------------------------------------------------------------------
def check_the_server_is_locked_down():
    with Sandbox(token="s3cret-token").serve() as sb:
        assert sb.server.server_address[0] == "127.0.0.1", "only this computer can reach it"
        assert sb.server.url == "http://127.0.0.1:%d/?t=s3cret-token" % sb.port
        # the token: everything that reads or writes level files needs it
        assert sb.request("GET", "/api/info", token=False)[0] == 403
        assert sb.request("GET", "/api/info", token="wrong")[0] == 403
        assert sb.request("GET", "/api/info", token="s3cret-token%20")[0] == 403, "a token that only starts like the real one"
        assert sb.request("GET", "/api/info", token="s3cret-toke")[0] == 403
        assert sb.request("GET", "/api/info", token="")[0] == 403
        status, info = sb.json("GET", "/api/info")
        assert status == 200 and info["zones"] == [z["key"] for z in levels.ZONES] and info["zones"][0] == "avz" and info["custom_dir"] == sb.custom, "the zones of the table, zone 0 first"
        assert [z["key"] for z in info["zone_list"]] == info["zones"] and info["zone_list"][0] == {"key": "avz", "number": 0, "name": "Arid Valley Zone"}
        assert [z["number"] for z in info["zone_list"]] == list(range(len(levels.ZONES))) and info["zone_list"][-1]["number"] == len(levels.ZONES) - 1
        assert sb.json("GET", "/api/zone?zone=avz")[0] == 200
        assert sb.request("GET", "/api/zone?zone=avz", token=False)[0] == 403
        for zone in ("../..", "", "nope", "avz/../avz"):
            status, body = sb.json("GET", "/api/zone?zone=" + zone)
            assert status == 400 and "no zone" in body["error"], (zone, status, body)
        assert sb.request("POST", "/api/save", {"zone": "avz", "resources": {}}, token=False)[0] == 403
        assert sb.request("POST", "/api/check", {"zone": "avz", "resources": {}}, token=False)[0] == 403, "the dry run needs the token too"
        assert sb.request("POST", "/api/revert", {"paths": []}, token="x")[0] == 403
        assert sb.request("POST", "/api/quit", {}, token=False)[0] == 403 and sb.request("GET", "/api/info")[0] == 200, "no token, no quitting"
        # a wrong token with a big body still gets an answer (the server reads the body first, or the page would see a reset connection)
        status, headers, data = sb.request("POST", "/api/save", {"zone": "avz", "pad": "x" * 6000000}, token="wrong")
        assert status == 403 and b"token" in data, "(a 6 MB request: the answer still has to arrive)"
        # the Host header: only this computer's own address (this stops web pages on other sites from talking to it through DNS tricks)
        port = sb.port
        for host, ok in (("127.0.0.1:%d" % port, True), ("localhost:%d" % port, True), ("LOCALHOST:%d" % port, True), ("evil.example", False),
                         ("127.0.0.1", False), ("127.0.0.1:%d" % (port + 1), False), ("evil.example:%d" % port, False), ("", False)):
            assert (sb.request("GET", "/api/info", host=host)[0] == 200) == ok, ("api", host)
            assert (sb.request("GET", "/", host=host)[0] == 200) == ok, ("page", host)
        # the Origin header on writes: a page from another site is refused even when it somehow knew the token
        assert sb.request("POST", "/api/revert", {"paths": []}, origin="http://evil.example")[0] == 403
        assert sb.request("POST", "/api/revert", {"paths": []}, origin="http://127.0.0.1:%d" % port)[0] == 400, "its own origin is let in (and then the empty request is turned down)"
        assert sb.request("POST", "/api/revert", {"paths": []}, origin="http://localhost:%d" % port)[0] == 400
        assert sb.request("POST", "/api/revert", {"paths": []}, origin="null")[0] == 403
        assert sb.request("POST", "/api/revert", {"paths": []}, origin="https://127.0.0.1:%d" % port)[0] == 403
        assert sb.request("POST", "/api/revert", {"paths": []})[0] == 400, "no Origin header (a script, not a web page) is fine"
        # what the page is served from: only the page's own files
        listing = sorted(n for n in os.listdir(PAGE_DIR) if os.path.splitext(n)[1] in le.CONTENT_TYPES)
        assert "index.html" in listing and "main.js" in listing and "style.css" in listing
        for name in listing:
            status, headers, data = sb.request("GET", "/" + name)
            assert status == 200 and data == open(os.path.join(PAGE_DIR, name), "rb").read(), name
            assert headers["content-type"].split(";")[0] == le.CONTENT_TYPES[os.path.splitext(name)[1]].split(";")[0], (name, headers["content-type"])
            assert headers["cache-control"] == "no-store" and headers["x-content-type-options"] == "nosniff" and headers["cross-origin-resource-policy"] == "same-origin"
        assert sb.request("GET", "/index.html")[0] == 200 and sb.request("GET", "/")[2] == sb.request("GET", "/index.html")[2]
        assert os.path.isfile(os.path.join(ROOT, "tools", "sprite_importer", "index.html")), "(the traversal checks below aim at a real file next to the page folder)"
        for bad in ("/../sprite_importer/index.html", "/%2e%2e/sprite_importer/index.html", "/..%2Fsprite_importer%2Findex.html", "/./index.html/../../sprite_importer/index.html",
                    "/../level_editor.py", "/%2e%2e/level_editor.py", "/..%2flevel_editor.py", "/.hidden.js", "/sub/dir.js", "/nope.js", "/main.py", "/level_editor.py",
                    "/%00main.js", "/main.js%00.py", "/%20main.js", "/main.js%20", "//etc/passwd", "/%5c..%5cmain.js", "/api", "/api/", "/static/../main.js"):
            status = sb.request("GET", bad)[0]
            assert status in (404, 403), (bad, status)
        assert sb.request("GET", "/api/nope")[0] == 404
        assert sb.request("POST", "/api/nope", {})[0] == 404
        for method in ("PUT", "DELETE", "PATCH"):
            assert sb.request(method, "/api/save", {})[0] in (501, 405), method
        # POST: the body has to be there, small enough and JSON
        assert sb.request("POST", "/api/save", b"this is not json")[0] == 400
        assert sb.request("POST", "/api/save", [1, 2, 3])[0] == 400, "JSON, but not a request"
        assert sb.request("POST", "/api/revert", [1, 2, 3])[0] == 400
        conn = http.client.HTTPConnection("127.0.0.1", port, timeout=10)
        conn.putrequest("POST", "/api/save?t=s3cret-token")
        conn.endheaders()
        assert conn.getresponse().status == 411, "no Content-Length"
        conn.close()
        conn = http.client.HTTPConnection("127.0.0.1", port, timeout=10)
        conn.putrequest("POST", "/api/save?t=s3cret-token")
        conn.putheader("Content-Length", str(le.MAX_BODY + 1))
        conn.endheaders()
        assert conn.getresponse().status == 413, "a body bigger than the limit is refused before it is read"
        conn.close()
        # nothing above wrote anything
        assert not os.path.exists(sb.custom)
        # a real save through HTTP, then going back through HTTP
        zone = sb.zone()
        spec = levels.LEVELS["avz1"]
        payload = payload_for(zone, {"palette": {spec["palette"]: lambda e: set_colour(e, 1, (255, 0, 0))}})          # colour 1 = pure red = $000E
        status, reply = sb.json("POST", "/api/check", payload)                          # the dry run: says what a save would do, writes nothing
        assert status == 200 and reply == {"saved": ["data_custom/" + spec["palette"]], "wide": {}, "dry_run": True}, (status, reply)
        assert not os.path.exists(sb.custom), "a dry run writes nothing (not even the folder)"
        status, reply = sb.json("POST", "/api/check", {"zone": "avz", "resources": {"palette": {spec["palette"]: {"data": b64(bytes(100))}}}})
        assert status == 400 and "palette" in reply["error"], (status, reply)
        status, reply = sb.json("POST", "/api/save", payload)
        assert status == 200 and reply == {"saved": ["data_custom/" + spec["palette"]], "wide": {}}, (status, reply)
        assert open(os.path.join(sb.custom, "avz", "Palette.bin"), "rb").read()[2:4] == b"\x00\x0e"
        status, reply = sb.json("POST", "/api/revert", {"paths": [spec["palette"]]})
        assert status == 200 and reply == {"removed": ["data_custom/" + spec["palette"]]}
        assert not os.path.exists(os.path.join(sb.custom, "avz", "Palette.bin"))
        status, reply = sb.json("POST", "/api/revert", {"paths": ["avz/Objects.bin"]})
        assert status == 400 and "may not be reverted" in reply["error"]
        # a bug inside the editor is reported to the page as a message, not as a closed connection
        real_save = le.save
        le.save = lambda project, payload: 1 / 0
        try:
            status, reply = sb.json("POST", "/api/save", {"zone": "avz", "resources": {}})
        finally:
            le.save = real_save
        assert status == 500 and "could not do that" in reply["error"] and "ZeroDivisionError" in reply["error"], (status, reply)
        assert sb.json("POST", "/api/revert", {"paths": [[1]]})[0] == 400, "a list inside the list of paths is just a bad request"
        # the Close button
        status, reply = sb.json("POST", "/api/quit", {})
        assert status == 200 and reply == {"ok": True}
        for _ in range(100):
            try:
                sb.request("GET", "/api/info")
            except OSError:
                break
            threading.Event().wait(0.05)
        sb.server.server_close()
        sb.server = None
    print("OK  the server: only 127.0.0.1, token needed for everything that reads or writes (also with a big body), Host and Origin checks, only the page's own files are served (traversal, hidden files, other extensions, NUL bytes all 404), bad bodies are 400 / 411 / 413, a dry run (/api/check) writes nothing and answers like a save, save and revert work over HTTP, Close stops it")


# ------------------------------------------------------------------------------------------
# the real command: python tools/level_editor.py
# ------------------------------------------------------------------------------------------
def start_command(*args, cwd=None):
    """Starts `python tools/level_editor.py --no-browser ...` as its own process; returns (process, address or None, the lines it printed)."""
    proc = subprocess.Popen([sys.executable, os.path.join(ROOT, "tools", "level_editor.py"), "--no-browser", *args], cwd=cwd, stdout=subprocess.PIPE,
                            stderr=subprocess.STDOUT, text=True)
    lines, address = [], None
    deadline = time.time() + 20
    while time.time() < deadline:
        line = proc.stdout.readline()
        if not line:
            break
        lines.append(line.rstrip("\n"))
        match = re.search(r"http://127\.0\.0\.1:\d+/\?t=[\w-]+", line)
        if match:
            address = match.group(0)
        if "Press Ctrl+C" in line:                          # (the last line it prints at the start)
            break
    return proc, address, lines


def finish(proc, timeout=60):             # (it ends as soon as the editor stops; a long wait only helps a slow or busy computer)
    try:
        out = proc.communicate(timeout=timeout)[0]
    except subprocess.TimeoutExpired:
        proc.kill()
        raise AssertionError("the editor did not stop")
    return out


def check_the_real_command():
    with Sandbox() as sb:
        before = tree_hash(sb.data)
        elsewhere = tempfile.mkdtemp(prefix="leveledit_cwd_")                     # (started from another folder: it must not depend on where it is started)
        try:
            # the Close button: GET the page and the zone, then POST /api/quit - the process ends by itself
            proc, address, lines = start_command("--root", sb.tmp, cwd=elsewhere)
            assert address, "no address was printed: %r" % lines
            port = int(re.search(r":(\d+)/", address).group(1))
            token = address.split("t=")[1]
            conn = http.client.HTTPConnection("127.0.0.1", port, timeout=10)
            conn.request("GET", "/")
            response = conn.getresponse()
            page = response.read()
            assert response.status == 200 and b"Level editor" in page
            conn.request("GET", "/api/zone?zone=avz&t=" + token)
            response = conn.getresponse()
            zone = json.loads(response.read().decode())
            assert response.status == 200 and zone["zone"] == "avz" and len(zone["levels"]) == 6
            conn.close()
            conn = http.client.HTTPConnection("127.0.0.1", port, timeout=10)
            conn.request("POST", "/api/quit?t=" + token, body=b"{}", headers={"Content-Type": "application/json"})
            assert conn.getresponse().status == 200
            conn.close()
            out = finish(proc)
            assert proc.returncode == 0, (proc.returncode, out)
            said = "\n".join(lines) + "\n" + out
            assert "Closed." in said and "nothing in data/ is changed" in said and "Close button" in said, said
            # Ctrl+C in the terminal
            if os.name == "posix":
                proc, address, lines = start_command("--root", sb.tmp, cwd=elsewhere)
                assert address
                proc.send_signal(signal.SIGINT)
                out = finish(proc)
                assert proc.returncode == 0 and "Closed." in out, (proc.returncode, out)
            # a fixed port; the same port twice is explained instead of a traceback
            probe = socket.socket()
            probe.bind(("127.0.0.1", 0))
            port = probe.getsockname()[1]
            probe.close()
            proc, address, lines = start_command("--root", sb.tmp, "--port", str(port), cwd=elsewhere)
            assert address and (":%d/" % port) in address, (port, address, lines)
            second, second_address, second_lines = start_command("--root", sb.tmp, "--port", str(port), cwd=elsewhere)
            out = "\n".join(second_lines) + "\n" + finish(second)                  # (what it printed before we stopped reading, plus the rest)
            assert second_address is None and second.returncode not in (0, None) and "could not start on port %d" % port in out and "Traceback" not in out, (second.returncode, out)
            proc.send_signal(signal.SIGINT if os.name == "posix" else signal.SIGTERM)
            finish(proc)
            # a folder that is not a game folder
            empty = os.path.join(elsewhere, "empty")
            os.makedirs(empty)
            proc, address, lines = start_command("--root", empty, cwd=elsewhere)
            out = finish(proc)
            assert address is None and proc.returncode not in (0, None) and "no data folder" in (out + "\n".join(lines)), (proc.returncode, lines, out)
            # a data folder without any level
            os.makedirs(os.path.join(empty, "data", "nothing"))
            proc, address, lines = start_command("--root", empty, cwd=elsewhere)
            out = finish(proc)
            assert address is None and proc.returncode not in (0, None) and "No level found" in (out + "\n".join(lines)), (proc.returncode, lines, out)
        finally:
            shutil.rmtree(elsewhere, ignore_errors=True)
        assert tree_hash(sb.data) == before and not os.path.exists(sb.custom), "starting and stopping the editor changes nothing"
    print("OK  the real command `python tools/level_editor.py`: prints its address, serves the page and the zone from any folder, stops by itself when Close is used and on Ctrl+C, explains a busy port and a folder that is not a game folder, and changes nothing by itself")


# ------------------------------------------------------------------------------------------
# the page's script files: every import points at something that exists
# ------------------------------------------------------------------------------------------
def check_the_page_files_fit_together():
    sources = {n: open(os.path.join(PAGE_DIR, n), encoding="utf-8").read() for n in os.listdir(PAGE_DIR) if n.endswith(".js")}
    exported = {}
    for name, text in sources.items():
        names = set(re.findall(r"^export\s+(?:async\s+)?(?:function\*?|const|let|var|class)\s+([A-Za-z_$][\w$]*)", text, re.M))
        for group in re.findall(r"^export\s*\{([^}]*)\}", text, re.M):
            for part in group.split(","):
                part = part.strip()
                if part:
                    names.add(part.split(" as ")[-1].strip())
        if re.search(r"^export\s+default", text, re.M):
            names.add("default")
        exported[name] = names
    problems = []
    for name, text in sources.items():
        for match in re.finditer(r"^import\s+(.*?)\s+from\s+'(\./[^']+)';", text, re.M | re.S):
            what, target = match.group(1), os.path.basename(match.group(2))
            if target not in sources:
                problems.append("%s imports %s, which is not there" % (name, target))
                continue
            if what.startswith("* as "):
                space = what[5:].strip()
                body = re.sub(r"from\s+'[^']*'", "", text)                  # (the file name in the import line is no use of the namespace)
                for used in set(re.findall(r"\b%s\.([A-Za-z_$][\w$]*)" % re.escape(space), body)):
                    if used not in exported[target]:
                        problems.append("%s uses %s.%s but %s does not export it" % (name, space, used, target))
            else:
                for part in what.strip("{} \n").split(","):
                    part = part.strip()
                    if part and part.split(" as ")[0].strip() not in exported[target]:
                        problems.append("%s imports %s from %s, which does not export it" % (name, part, target))
        for match in re.finditer(r"import\('(\./[^']+)'\)", text):
            if os.path.basename(match.group(1)) not in sources:
                problems.append("%s imports %s, which is not there" % (name, match.group(1)))
    html = open(os.path.join(PAGE_DIR, "index.html"), encoding="utf-8").read()
    for ref in re.findall(r'(?:src|href)="([^"#]+)"', html):
        if not os.path.isfile(os.path.join(PAGE_DIR, ref)):
            problems.append("index.html refers to %s, which is not there" % ref)
    ids = set(re.findall(r'\bid="([^"]+)"', html))
    for name, text in sources.items():                                    # (getElementById in main.js: every id of the page shell has to exist)
        for ref in re.findall(r"\$\('([^']+)'\)", text):
            if name == "main.js" and ref not in ids:
                problems.append("main.js looks for #%s, which index.html does not have" % ref)
    assert not problems, "\n".join(problems)
    print("OK  the page's %d script files fit together: every import exists, every ops.something / model.something the screens call is exported, index.html and main.js agree on the ids" % len(sources))


# ------------------------------------------------------------------------------------------
# runner
# ------------------------------------------------------------------------------------------
def main():
    pattern = sys.argv[1] if len(sys.argv) > 1 else ""
    checks = [(n, f) for n, f in sorted(globals().items()) if n.startswith("check_") and pattern in n]
    failed = 0
    for name, func in checks:
        try:
            func()
        except Exception:
            failed += 1
            print("FAIL %s" % name)
            traceback.print_exc()
    print("\n%d checks run, %d failed" % (len(checks), failed))
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
