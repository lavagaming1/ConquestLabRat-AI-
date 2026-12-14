"""Checks for the "no limits" level data: the wide files (engine/wide.py), the loader (engine/level.py), the picture cache
(engine/graphics.py), collision with huge numbers, and the two extra layers FGF / BGB (engine/layers.py, game/render.py).

    python tests/wide_checks.py [filter]

The main idea is the "renumbering test": Arid Valley is taken apart and put back together with EVERY number moved far beyond what the
Mega Drive files can hold - tiles above 2047, blocks above 1023, chunks above 2000, palette lines above 3, collision shapes above 255,
a foreground with 72 rows, a palette of 10 lines - with thousands of random junk items in the gaps.  A game that handles big numbers
correctly cannot tell the difference: every chunk picture has to be pixel for pixel the same, and Sonic has to run, jump and roll
through it exactly as before (the 15,000 frame trace of tests/physics_trace.py).
"""
import json
import math
import os
import random
import shutil
import struct
import subprocess
import sys
import tempfile
import traceback
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

import fake_pygame as fp  # noqa: E402
sys.modules["pygame"] = fp

import levels  # noqa: E402
import physics_trace  # noqa: E402
from engine import kosinski, layers, wide  # noqa: E402
from engine import level as lvl  # noqa: E402
from engine.graphics import GfxCache, Palette  # noqa: E402
from engine.level import Level  # noqa: E402

SPEC = levels.LEVELS["avz1"]
DATA = os.path.join(ROOT, "data")


# ------------------------------------------------------------------------------------------
# helpers
# ------------------------------------------------------------------------------------------
class Scratch:
    """A throw-away copy of the whole project (code, data, assets) in a temp folder - the checks put their files into its data_custom/."""

    def __init__(self):
        self.root = tempfile.mkdtemp(prefix="wide_checks_")
        shutil.copytree(ROOT, os.path.join(self.root, "game_copy"), ignore=shutil.ignore_patterns("__pycache__", "*.pyc", ".git", "data_custom"))
        self.root = os.path.join(self.root, "game_copy")

    def __enter__(self):
        return self

    def __exit__(self, *exc):
        shutil.rmtree(os.path.dirname(self.root), ignore_errors=True)

    @property
    def data(self):
        return os.path.join(self.root, "data")

    @property
    def custom(self):
        return os.path.join(self.root, "data_custom")

    def put(self, name, raw):
        full = os.path.join(self.custom, *name.split("/"))
        os.makedirs(os.path.dirname(full), exist_ok=True)
        with open(full, "wb") as fh:
            fh.write(raw)

    def level(self, key="avz1", spec=None):
        return Level(self.data, spec or levels.LEVELS[key], custom_root=self.custom, key=key)


def original_level():
    return Level(DATA, SPEC, key="avz1")


def classic_data():
    """The decoded files of Arid Valley (engine/level.py decode_file) - what a loader hands the rest of the game."""
    return {k: lvl.decode_file(k, *lvl.find_file(DATA, SPEC[k])) for k in lvl.EDITABLE_KEYS if SPEC.get(k)}


def random_tile(rnd):
    return bytes(rnd.choice([0, 0, 1, 2, 3, 5, 8, 15, rnd.randrange(16)]) for _ in range(64))


def write_level_wide(sb, d, spec=SPEC):
    """Writes the decoded data `d` (as classic_data() returns it, or inflate()) into sb.custom as wide files."""
    sb.put(spec["tiles"] + ".wide", wide.write_tiles(d["tiles"]))
    sb.put(spec["blocks"] + ".wide", wide.write_blocks(d["blocks"]))
    sb.put(spec["chunks"] + ".wide", wide.write_chunks(d["chunks"]))
    sb.put(spec["layout"] + ".wide", wide.write_layout(d["layout"]))
    sb.put(spec["palette"] + ".wide", wide.write_palette(d["palette"]))
    if spec.get("night_palette"):
        sb.put(spec["night_palette"] + ".wide", wide.write_palette(d["night_palette"]))
    sb.put(spec["colind"] + ".wide", wide.write_colind(list(d["colind"])))
    sb.put(spec["colarr1"] + ".wide", wide.write_bytes("heights", d["colarr1"]))
    sb.put(spec["colarr2"] + ".wide", wide.write_bytes("widths", d["colarr2"]))
    sb.put(spec["angles"] + ".wide", wide.write_bytes("angles", d["angles"]))


# ------------------------------------------------------------------------------------------
# the renumbering: every number moves far above what the Mega Drive files can hold
# ------------------------------------------------------------------------------------------
KEEP_TILES, PAD_TILES = 0x40, 3000           # tiles below 0x40 stay (the animated sand is tile $2F..$3A); 3000 junk tiles are put after them
KEEP_BLOCKS, PAD_BLOCKS = 4, 2500
KEEP_CHUNKS, PAD_CHUNKS = 2, 4000
KEEP_SHAPES, PAD_SHAPES = 8, 700
PAD_LINES = 300                              # palette line 0 stays (colour 0 of it is the backdrop), 300 junk lines, then the lines 1-3 of the hack (lines 301-303: far beyond a byte of indices)
EXTRA_ROWS = 40                              # empty rows under the foreground: 36 + 40 = 76 rows (the file format holds 32)


def tile_map(n):
    return n if n < KEEP_TILES else n + PAD_TILES


def block_map(n):
    return n if n < KEEP_BLOCKS else n + PAD_BLOCKS


def chunk_map(n):
    return n if n < KEEP_CHUNKS else n + PAD_CHUNKS


def shape_map(n):
    return n if n < KEEP_SHAPES else n + PAD_SHAPES


def line_map(n):
    return 0 if n == 0 else n + PAD_LINES


def inflate(d, seed=7):
    """The same level with every number moved (see above).  `d` is classic_data(); returns the same kind of dict."""
    rnd = random.Random(seed)
    out = {}
    # tiles
    junk_tiles = [random_tile(rnd) for _ in range(PAD_TILES)]
    out["tiles"] = list(d["tiles"][:KEEP_TILES]) + junk_tiles + list(d["tiles"][KEEP_TILES:])
    # palette: line 0, junk lines, lines 1-3 (every colour of the hack is a Mega Drive colour; the junk ones are any RGB)
    def palette(colours):
        junk = [(rnd.randrange(256), rnd.randrange(256), rnd.randrange(256)) for _ in range(PAD_LINES * 16)]
        return list(colours[:16]) + junk + list(colours[16:])
    out["palette"] = palette(d["palette"])
    out["night_palette"] = palette(d["night_palette"])
    # blocks
    def move_block(block):
        return tuple(wide.make_tile_word(tile_map(wide.tile_number(w)), line_map(wide.tile_line(w)), (w >> 11) & 1, (w >> 12) & 1, (w >> 15) & 1) for w in block)
    blocks = [move_block(b) for b in d["blocks"][:KEEP_BLOCKS]]
    for _ in range(PAD_BLOCKS):
        blocks.append(tuple(wide.make_tile_word(rnd.randrange(len(out["tiles"])), rnd.randrange(PAD_LINES + 4), rnd.randrange(2), rnd.randrange(2), rnd.randrange(2))
                            for _ in range(4)))
    blocks += [move_block(b) for b in d["blocks"][KEEP_BLOCKS:]]
    out["blocks"] = blocks
    # chunks
    def move_chunk(chunk):
        return tuple(wide.make_cell(block_map(wide.block_number(w)), (w >> 10) & 1, (w >> 11) & 1, (w >> 12) & 15) for w in chunk)
    chunks = [move_chunk(c) for c in d["chunks"][:KEEP_CHUNKS]]
    for _ in range(PAD_CHUNKS):
        chunks.append(tuple(wide.make_cell(rnd.randrange(len(blocks)), rnd.randrange(2), rnd.randrange(2), rnd.randrange(16)) for _ in range(64)))
    chunks += [move_chunk(c) for c in d["chunks"][KEEP_CHUNKS:]]
    out["chunks"] = chunks
    # layout
    fg = [[chunk_map(c) for c in row] for row in d["layout"]["fg"]] + [[0] * len(d["layout"]["fg"][0]) for _ in range(EXTRA_ROWS)]
    bg = [[chunk_map(c) for c in row] for row in d["layout"]["bg"]]
    out["layout"] = {"fg": fg, "bg": bg, "fgf": None, "bgb": None}
    # collision: shapes move, the index follows
    old_index = list(d["colind"])
    index = []
    for b in range(len(blocks)):
        original = None
        if b < KEEP_BLOCKS:
            original = b
        elif b >= KEEP_BLOCKS + PAD_BLOCKS:
            original = b - PAD_BLOCKS
        if original is not None and original * 2 + 1 < len(old_index):
            index += [shape_map(old_index[original * 2]), shape_map(old_index[original * 2 + 1])]
        else:
            index += [rnd.randrange(len(d["angles"]) + PAD_SHAPES), rnd.randrange(len(d["angles"]) + PAD_SHAPES)]
    out["colind"] = index
    shapes = len(d["angles"])
    heights, widths, angles = bytearray(), bytearray(), bytearray()
    def junk_shape():
        heights.extend(rnd.randrange(256) for _ in range(16))
        widths.extend(rnd.randrange(256) for _ in range(16))
        angles.append(rnd.randrange(256))
    def copy_shape(s):
        heights.extend(d["colarr1"][s * 16:s * 16 + 16])
        widths.extend(d["colarr2"][s * 16:s * 16 + 16])
        angles.append(d["angles"][s])
    for s in range(KEEP_SHAPES):
        copy_shape(s)
    for _ in range(PAD_SHAPES):
        junk_shape()
    for s in range(KEEP_SHAPES, shapes):
        copy_shape(s)
    out["colarr1"], out["colarr2"], out["angles"] = bytes(heights), bytes(widths), bytes(angles)
    return out


def check_inflated_data_is_beyond_the_old_limits():
    d = inflate(classic_data())
    assert len(d["tiles"]) > lvl.MAX_TILES and len(d["blocks"]) > lvl.MAX_BLOCKS and len(d["chunks"]) > lvl.MAX_CHUNKS
    assert len(d["palette"]) // 16 > 4 and len(d["angles"]) > 256 and len(d["layout"]["fg"]) > lvl.MAX_LAYOUT_ROWS
    assert max(w for b in d["blocks"] for w in b) > 0xFFFF and max(w for c in d["chunks"] for w in c) > 0xFFFF
    assert max(max(r) for r in d["layout"]["fg"]) > 0xFFFF - 1 or max(max(r) for r in d["layout"]["fg"]) > 2000
    print("OK  the renumbered Arid Valley really is beyond every Mega Drive limit: %d tiles, %d blocks, %d chunks, %d palette lines, %d collision shapes, %d foreground rows"
          % (len(d["tiles"]), len(d["blocks"]), len(d["chunks"]), len(d["palette"]) // 16, len(d["angles"]), len(d["layout"]["fg"])))


# ------------------------------------------------------------------------------------------
# the container and the words
# ------------------------------------------------------------------------------------------
def check_the_words():
    rnd = random.Random(5)
    for _ in range(3000):
        number = rnd.choice([rnd.randrange(2048), rnd.randrange(1 << 31), (1 << 31) - 1, 0, 2047, 2048])
        line = rnd.choice([rnd.randrange(4), rnd.randrange(1 << 19), (1 << 19) - 1, 0, 3, 4])
        fx, fy, pr = rnd.randrange(2), rnd.randrange(2), rnd.randrange(2)
        word = wide.make_tile_word(number, line, fx, fy, pr)
        assert wide.tile_number(word) == number and wide.tile_line(word) == line, (number, line, hex(word))
        assert (word >> 11) & 1 == fx and (word >> 12) & 1 == fy and (word >> 15) & 1 == pr and word <= wide.MAX_WORD
        if number < 2048 and line < 4:
            assert word == (pr << 15) | (line << 13) | (fy << 12) | (fx << 11) | number, "a word of the Mega Drive format IS the old word"
        block = rnd.choice([rnd.randrange(1024), rnd.randrange(1 << 26), (1 << 26) - 1])
        solid = rnd.randrange(16)
        cell = wide.make_cell(block, fx, fy, solid)
        assert wide.block_number(cell) == block and (cell >> 10) & 1 == fx and (cell >> 11) & 1 == fy and (cell >> 12) & 15 == solid and cell < (1 << 32)
        if block < 1024:
            assert cell == (solid << 12) | (fy << 11) | (fx << 10) | block
    # flips and priority never leak into the numbers (the physics code XORs those bits)
    word = wide.make_tile_word(5000, 9, 1, 1, 1)
    assert wide.tile_number(word ^ 0x800 ^ 0x1000 ^ 0x8000) == 5000 and wide.tile_line(word ^ 0x800) == 9
    print("OK  the words: 3000 random tile words and block words (numbers up to 2^31 and 2^26, palette lines up to 2^19) come apart again into the same numbers, and a word that fits the Mega Drive format IS the old word")


def check_the_wide_container():
    d = classic_data()
    rnd = random.Random(11)
    # every kind, written and read back
    big_tiles = [random_tile(rnd) for _ in range(5000)]
    assert wide.read_tiles(wide.write_tiles(big_tiles)) == big_tiles
    blocks = [tuple(wide.make_tile_word(rnd.randrange(1 << 31), rnd.randrange(1 << 19), rnd.randrange(2), rnd.randrange(2), rnd.randrange(2)) for _ in range(4)) for _ in range(300)]
    assert wide.read_blocks(wide.write_blocks(blocks)) == blocks
    chunks = [tuple(rnd.randrange(1 << 32) for _ in range(64)) for _ in range(50)]
    assert wide.read_chunks(wide.write_chunks(chunks)) == chunks
    rows = {"fg": [[rnd.randrange(1 << 32) for _ in range(7)] for _ in range(70)], "bg": [[1, 2], [3, 4]],
            "fgf": [[5] * 3], "bgb": [[6, 7, 8, 9]]}
    assert wide.read_layout(wide.write_layout(rows)) == rows
    rows2 = {"fg": [[1]], "bg": [[2]]}
    assert wide.read_layout(wide.write_layout(rows2)) == {"fg": [[1]], "bg": [[2]], "fgf": None, "bgb": None}
    colours = [(rnd.randrange(256), rnd.randrange(256), rnd.randrange(256)) for _ in range(16 * 37)]
    assert wide.read_palette(wide.write_palette(colours)) == colours
    entries = [rnd.randrange(1 << 32) for _ in range(1000)]
    assert wide.read_colind(wide.write_colind(entries)) == entries
    for kind in ("heights", "widths", "angles"):
        blob = bytes(rnd.randrange(256) for _ in range(16 * 900))
        assert wide.read_bytes(wide.write_bytes(kind, blob), kind) == blob
    # what is NOT accepted
    refused = 0
    good = wide.write_tiles(big_tiles[:3])
    for raw, why in ((b"", "nothing"), (b"WID", "cut short"), (b"NOPE" + good[4:], "no WIDE at the start"), (good[:4] + b"\x00\x09" + good[6:], "version 9"),
                     (good[:6] + bytes([wide.KINDS["blocks"]]) + good[7:], "a blocks file read as tiles"), (good[:10], "cut inside the zlib data"),
                     (good[:-3] + b"\xff\xff\xff", "damaged zlib data")):
        try:
            wide.read_tiles(raw)
        except ValueError as exc:
            assert str(exc), why
            refused += 1
        else:
            raise AssertionError("a wide file that is %s was accepted" % why)
    inside = wide.pack("tiles", struct.pack(">I", 5) + bytes(64))            # says 5 tiles, holds 1
    try:
        wide.read_tiles(inside)
    except ValueError as exc:
        assert "damaged" in str(exc)
        refused += 1
    else:
        raise AssertionError("a count that does not match the data was accepted")
    for raw, word, why in ((wide.pack("tiles", struct.pack(">I", 1) + bytes(64) + b"\x00"), "damaged", "one byte too many"),
                           (wide.pack("tiles", struct.pack(">I", 1) + bytes([16]) + bytes(63)), "above 15", "a pixel of colour 16 inside a wide tiles file")):
        try:
            wide.read_tiles(raw)
        except ValueError as exc:
            assert word in str(exc), (why, str(exc))
            refused += 1
        else:
            raise AssertionError("a wide tiles file with %s was accepted" % why)
    for bad_call, why in ((lambda: wide.write_tiles([bytes(63)]), "a tile of 63 pixels"), (lambda: wide.write_tiles([bytes([16] * 64)]), "a pixel of colour 16"),
                          (lambda: wide.write_blocks([(1, 2, 3)]), "a block of 3 words"), (lambda: wide.write_blocks([(1, 2, 3, 1 << 53)]), "a word beyond 2^53"),
                          (lambda: wide.write_chunks([(1,) * 63]), "a chunk of 63 cells"), (lambda: wide.write_chunks([(1 << 32,) * 64]), "a cell beyond 32 bits"),
                          (lambda: wide.write_layout({"fg": [[1]]}), "no background"), (lambda: wide.write_layout({"fg": [[1]], "bg": [[1], []]}), "uneven rows"),
                          (lambda: wide.write_layout({"fg": [[1]], "bg": [[1]], "xyz": [[1]]}), "an unknown layer"),
                          (lambda: wide.write_palette([(0, 0, 0)] * 15), "a palette of 15 colours"), (lambda: wide.write_palette([(0, 0, 256)] * 16), "a channel of 256"),
                          (lambda: wide.write_colind([1 << 32]), "a shape number beyond 32 bits"), (lambda: wide.write_colind([-1]), "a negative shape number")):
        try:
            bad_call()
        except (ValueError, TypeError):
            refused += 1
            continue
        raise AssertionError("this was accepted: " + why)
    # a wide file is much smaller than its raw size when it is regular (zlib), and the container is plain big endian
    assert len(wide.write_chunks([tuple([5] * 64)] * 2000)) < 4000
    assert wide.write_tiles([bytes(64)])[:7] == b"WIDE\x00\x01\x01"
    print("OK  the .wide container: every kind of data round-trips (5000 tiles, 31-bit tile numbers, 70 x 7 layouts with FGF and BGB, 37 palette lines of any colour, 32-bit collision indexes ...), and %d kinds of damaged or wrong file are refused with a sentence instead of a crash" % refused)


# ------------------------------------------------------------------------------------------
# the loader
# ------------------------------------------------------------------------------------------
def same_level(a, b, what):
    for attr in ("tiles", "blocks", "chunks", "fg", "bg", "fgf", "bgb", "palette", "night_palette", "angles", "col_heights", "col_widths"):
        assert getattr(a, attr) == getattr(b, attr), "%s: %s differs" % (what, attr)
    assert list(a.col_index) == list(b.col_index), "%s: col_index differs" % what


def check_wide_files_load_like_the_ordinary_ones():
    with Scratch() as sb:
        d = classic_data()
        base = sb.level()
        assert base.custom_used == [] and base.problems == [] and base.fgf is None and base.bgb is None
        write_level_wide(sb, d)
        lv = sb.level()
        assert lv.problems == [] and len(lv.custom_used) == 10 and all(f.endswith(".wide") for f in lv.custom_used), (lv.problems, lv.custom_used)
        same_level(lv, original_level(), "the same level as .wide files")
        # one file at a time: any mix of ordinary and wide files works
        shutil.rmtree(sb.custom)
        sb.put(SPEC["palette"] + ".wide", wide.write_palette(d["palette"]))
        sb.put(SPEC["blocks"] + ".wide", wide.write_blocks(d["blocks"]))
        lv = sb.level()
        assert lv.problems == [] and sorted(lv.custom_used) == ["data_custom/" + SPEC["blocks"] + ".wide", "data_custom/" + SPEC["palette"] + ".wide"]
        same_level(lv, original_level(), "a mix of wide and ordinary")
        # the order: custom wide > custom ordinary > data wide > data ordinary
        shutil.rmtree(sb.custom)
        edited_words = [(0, 0, 0)] + list(d["palette"][1:])
        edited_words[3] = (1, 2, 3)
        sb.put(SPEC["palette"], lvl.write_palette([wide.genesis_word((255, 255, 255))] * 64))                  # custom, ordinary: all white
        assert sb.level().palette == [(255, 255, 255)] * 64
        sb.put(SPEC["palette"] + ".wide", wide.write_palette(edited_words))                                    # custom, wide: wins over the custom ordinary one
        assert sb.level().palette == edited_words
        os.remove(os.path.join(sb.custom, *SPEC["palette"].split("/")))
        os.remove(os.path.join(sb.custom, *(SPEC["palette"] + ".wide").split("/")))
        data_wide = os.path.join(sb.data, *(SPEC["palette"] + ".wide").split("/"))                              # data/, wide: wins over data/ ordinary
        with open(data_wide, "wb") as fh:
            fh.write(wide.write_palette([(9, 9, 9)] * 16 + list(d["palette"][16:])))
        lv = sb.level()
        assert lv.palette[:16] == [(9, 9, 9)] * 16 and lv.custom_used == []
        sb.put(SPEC["palette"], lvl.write_palette([wide.genesis_word((255, 255, 255))] * 64))                  # custom ordinary beats data wide
        assert sb.level().palette == [(255, 255, 255)] * 64
        os.remove(data_wide)
        # a broken wide file: the whole set is ignored, with the reason
        shutil.rmtree(sb.custom)
        sb.put(SPEC["tiles"] + ".wide", wide.write_tiles(d["tiles"])[:-9])
        lv = sb.level()
        assert lv.custom_used == [] and len(lv.problems) == 1 and "data_custom/ was not used" in lv.problems[0] and "Tiles.bin.wide" in lv.problems[0], lv.problems
        same_level(lv, original_level(), "after a broken wide file")
        sb.put(SPEC["tiles"] + ".wide", b"WIDE" + bytes(200))
        lv = sb.level()
        assert lv.custom_used == [] and len(lv.problems) == 1
        # wide files that point at things that do not exist are refused just like ordinary ones
        shutil.rmtree(sb.custom)
        chunks = [tuple(c) for c in d["chunks"]]
        chunks[3] = (wide.make_cell(len(d["blocks"]) + 5000),) + chunks[3][1:]
        sb.put(SPEC["chunks"] + ".wide", wide.write_chunks(chunks))
        lv = sb.level()
        assert lv.custom_used == [] and "chunk 3 uses block %d" % (len(d["blocks"]) + 5000) in lv.problems[0], lv.problems
        blocks = [tuple(b) for b in d["blocks"]]
        blocks[2] = (wide.make_tile_word(1, 50),) + blocks[2][1:]                    # palette line 50 of a 4 line palette
        shutil.rmtree(sb.custom)
        sb.put(SPEC["blocks"] + ".wide", wide.write_blocks(blocks))
        lv = sb.level()
        assert lv.custom_used == [] and "palette line 50" in lv.problems[0] and "only 4 lines" in lv.problems[0], lv.problems
        shutil.rmtree(sb.custom)
        index = list(d["colind"])
        index[10] = 300                                                              # a collision shape that does not exist (256 shapes)
        sb.put(SPEC["colind"] + ".wide", wide.write_colind(index))
        lv = sb.level()
        assert lv.custom_used == [] and "shape 300" in lv.problems[0], lv.problems
        shutil.rmtree(sb.custom)
        sb.put(SPEC["colarr1"] + ".wide", wide.write_bytes("heights", d["colarr1"][:-16]))                # 255 shapes of heights, 256 of widths
        lv = sb.level()
        assert lv.custom_used == [] and "collision heights" in lv.problems[0], lv.problems
        # a night palette with FEWER lines than the day palette: the lines it does not have keep their day colours
        shutil.rmtree(sb.custom)
        day = [(i, i, i) for i in range(16 * 6)]
        sb.put(SPEC["palette"] + ".wide", wide.write_palette(day))
        lv = sb.level()
        assert lv.problems == [] and len(lv.palette) == 96 and lv.night_palette == list(d["night_palette"]) + day[64:], "(only a night palette of 4 lines: the day colours of lines 4 and 5 stay)"
        # a palette shorter than the lines the tiles use
        shutil.rmtree(sb.custom)
        sb.put(SPEC["palette"] + ".wide", wide.write_palette(d["palette"][:32]))
        lv = sb.level()
        assert lv.custom_used == [] and "palette line" in lv.problems[0], lv.problems
    print("OK  the loader: the whole level as .wide files is the same level, ordinary and wide files mix freely, the order is data_custom wide > data_custom ordinary > data wide > data ordinary, damaged or inconsistent wide files (cut short, a missing block, palette line, collision shape or collision shapes of the wrong count) are refused with the reason")


# ------------------------------------------------------------------------------------------
# the renumbering test
# ------------------------------------------------------------------------------------------
def pixels_of(surface):
    return surface.im.tobytes() if surface is not None else None


def check_renumbered_pictures_are_pixel_identical():
    d = classic_data()
    inflated = inflate(d)
    with Scratch() as sb:
        write_level_wide(sb, inflated)
        big = sb.level()
        assert big.problems == [] and len(big.custom_used) == 10, big.problems
        small = original_level()
        small_gfx, big_gfx = GfxCache(small, Palette(small.palette)), GfxCache(big, Palette(big.palette))
        small_gfx.refresh()
        big_gfx.refresh()
        for c in range(len(small.chunks)):
            a, b = small_gfx.chunk(c), big_gfx.chunk(chunk_map(c))
            assert pixels_of(a[0]) == pixels_of(b[0]) and pixels_of(a[1]) == pixels_of(b[1]), "chunk %d looks different after renumbering" % c
        # the night palette (the Sonic 4 boss turns the level into this) - 10 lines now, the same colours on the lines the level uses
        small_night, big_night = GfxCache(small, Palette(small.night_palette)), GfxCache(big, Palette(big.night_palette))
        small_night.refresh()
        big_night.refresh()
        for c in range(0, len(small.chunks), 7):
            assert pixels_of(small_night.chunk(c)[0]) == pixels_of(big_night.chunk(chunk_map(c))[0]), "chunk %d at night" % c
        # the junk is real data too: a junk chunk with tiles of palette lines 1-6 draws without trouble (and in colours of those lines)
        junk = big_gfx.chunk(KEEP_CHUNKS + 5)
        assert pixels_of(junk[0]) != pixels_of(big_gfx.chunk(0)[0])
        # collision: for every block of the hack, the probe answers are the same at the same place
        from engine.collision import Collision
        a, b = Collision(small), Collision(big)
        probes = 0
        for y in range(0, small.height, 7):
            for x in range(0, small.width, 29):
                for bit, path, flip in ((0xC, 0, 0), (0xD, 0, 0x800), (0xE, 1, 0), (0xF, 1, 0x800)):
                    delta = 0x10 if not flip else -0x10
                    assert a.find_floor(x, y, bit, path, flip, delta) == b.find_floor(x, y, bit, path, flip, delta), (x, y, bit)
                    assert a.find_wall(x, y, bit, path, 0x400 if flip else 0, delta) == b.find_wall(x, y, bit, path, 0x400 if flip else 0, delta), (x, y, bit)
                    probes += 2
    print("OK  renumbered Arid Valley: all %d chunk pictures (day and night palette) are pixel for pixel the same although every tile, block, chunk and palette line has a number the Mega Drive files cannot hold, and %d floor and wall probes answer the same" % (len(small.chunks), probes))


def check_renumbered_game_plays_identically():
    """15,000 frames of Sonic running, jumping, rolling and spindashing through the renumbered level - against the same run on the ordinary files."""
    def run(scratch):
        """The trace of the game in `scratch` (a process of its own: a game module cannot be imported twice from two places)."""
        out = os.path.join(os.path.dirname(scratch.root), "trace.json")
        done = subprocess.run([sys.executable, os.path.join(HERE, "physics_trace.py"), scratch.root, out, "quick"], capture_output=True, text=True, timeout=900)
        assert done.returncode == 0, done.stdout + done.stderr
        with open(out) as fh:
            return json.load(fh)
    with Scratch() as sb:
        write_level_wide(sb, inflate(classic_data()))
        trace_big = run(sb)
    with Scratch() as sb:
        trace_small = run(sb)
    problem = physics_trace.compare(trace_small, trace_big)
    assert problem is None, problem
    frames = sum(len(s["rows"]) for s in trace_small["segments"])
    # (the trace recorded the pictures too: a fingerprint every 30th frame)
    print("OK  Sonic plays the renumbered level exactly like the ordinary one: %d frames in %d places, every physics number and the picture fingerprints equal" % (frames, len(trace_small["segments"])))


# ------------------------------------------------------------------------------------------
# the two extra layers: FGF (in front of the foreground) and BGB (behind the background)
# ------------------------------------------------------------------------------------------
RED, GREEN, BLUE, WHITE = (255, 0, 0, 255), (0, 255, 0, 255), (0, 0, 255, 255), (255, 255, 255, 255)
COLOUR_NAMES = {RED: "red", GREEN: "green", BLUE: "blue", WHITE: "white", None: "the backdrop colour"}


def layers_data(bg=None, fgf=None, bgb=None):
    """Arid Valley plus five new flat chunks - red, green, blue, white (palette line 4, colours 1-4) and an empty one (colour 0 =
    see-through) - and a layout with the two extra layers.   Default pictures:
        FGF = [red, green, blue]  (one row, 384 x 128 pixels)      BGB = [red, green, blue]     BG = 8 rows of [empty, white]
    Returns (data, numbers) where numbers = dict(red=chunk number, green=..., blue=..., white=..., empty=...)."""
    d = classic_data()
    t0, b0, c0 = len(d["tiles"]), len(d["blocks"]), len(d["chunks"])
    out = dict(d)
    flat = (1, 2, 3, 4, 0)                                               # the colour of each new tile
    out["tiles"] = list(d["tiles"]) + [bytes([i] * 64) for i in flat]
    out["palette"] = list(d["palette"]) + [(0, 0, 0), RED[:3], GREEN[:3], BLUE[:3], WHITE[:3]] + [(0, 0, 0)] * 11
    out["night_palette"] = list(d["night_palette"])
    out["blocks"] = list(d["blocks"]) + [tuple(wide.make_tile_word(t0 + i, 4) for _ in range(4)) for i in range(5)]
    out["chunks"] = list(d["chunks"]) + [tuple(wide.make_cell(b0 + i) for _ in range(64)) for i in range(5)]
    out["colind"] = list(d["colind"][:2 * b0]) + [0] * 10
    n = dict(red=c0, green=c0 + 1, blue=c0 + 2, white=c0 + 3, empty=c0 + 4)
    out["layout"] = {"fg": d["layout"]["fg"],
                     "bg": bg if bg is not None else [[n["empty"], n["white"]] for _ in range(8)],
                     "fgf": fgf if fgf is not None else [[n["red"], n["green"], n["blue"]]],
                     "bgb": bgb if bgb is not None else [[n["red"], n["green"], n["blue"]]]}
    return out, n


def set_layer(level, name, **settings):
    level.layer_settings[name].update(settings)


def game_for(level, **shown):
    """A renderer and a world for `level` with everything switched off except what `shown` switches on (show_bg=True ...)."""
    from engine.assets import Assets
    from game.render import Renderer
    from game.world import World
    assets = Assets(os.path.join(ROOT, "assets"))
    assets.preload()
    renderer = Renderer(level, assets)
    world = World(level, assets)
    for name in ("show_bg", "show_fg", "show_objects", "show_rings", "show_hud"):
        setattr(renderer, name, shown.get(name, False))
    return renderer, world


def frame(renderer, world, camera=(0, 0), ticks=0):
    world.camera.x, world.camera.y = camera
    world.anim_ticks = ticks
    return renderer.draw(world)


def expect(renderer, world, wanted, x, y, camera=(0, 0), ticks=0, why=""):
    got = frame(renderer, world, camera, ticks).im.getpixel((x, y))
    shown = lambda c: COLOUR_NAMES.get(tuple(c), tuple(c)) if c is not None else "the backdrop colour"
    if wanted is None:
        wanted = tuple(renderer.palette.backdrop) + (255,)
    assert tuple(got) == tuple(wanted), "%s - screen (%d, %d), camera %s, tick %d: the picture has %s, it should have %s" % (
        why, x, y, camera, ticks, shown(got), shown(wanted))


def layer_model(colours, s, camera, ticks, sx, sy):
    """What a layer of flat 128 x 128 chunks must show at screen pixel (sx, sy), written from the rules (not copied from the
    engine): colours = rows of colours, s = the layer's settings.  None = nothing of the layer there."""
    off_x = math.floor(camera[0] * s["scroll_x"] + s["auto_x"] * ticks)
    off_y = math.floor(camera[1] * s["scroll_y"] + s["auto_y"] * ticks)
    lx, ly = sx + off_x, sy + off_y
    width, height = 128 * len(colours[0]), 128 * len(colours)
    if s["repeat_x"]:
        lx %= width
    elif not 0 <= lx < width:
        return None
    if s["repeat_y"]:
        ly %= height
    elif not 0 <= ly < height:
        return None
    return colours[ly // 128][lx // 128]


def check_fgf_moves_and_repeats_as_the_settings_say():
    with Scratch() as sb:
        data, n = layers_data()
        write_level_wide(sb, data)
        level = sb.level()
        assert level.problems == [], level.problems
        assert level.fgf is not None and len(level.fgf) == 1 and len(level.fgf[0]) == 3
        renderer, world = game_for(level)
        at = lambda wanted, x, y, camera=(0, 0), ticks=0, why="": expect(renderer, world, wanted, x, y, camera, ticks, why)
        # off unless a level switches it on - even when the layout has a picture for it
        assert level.layer_settings["fgf"]["enabled"] is False and level.layer_settings["bgb"]["enabled"] is False
        at(None, 10, 10, why="FGF is off by default")
        set_layer(level, "fgf", enabled=True)
        # a 384 x 128 picture that moves with the camera: red | green | blue, then nothing (it does not repeat)
        for x, wanted in ((10, RED), (127, RED), (128, GREEN), (255, GREEN), (256, BLUE), (383, BLUE), (384, None), (399, None)):
            at(wanted, x, 10, why="the picture at the camera's start")
        at(None, 10, 128, why="the layer is 128 lines high")
        at(RED, 10, 127, why="its last line")
        at(RED, 10, 10, (50, 20), why="scroll 1: camera (50, 20) moves the layer left 50 and up 20 (layer x 60, y 30)")
        at(GREEN, 100, 10, (50, 20), why="screen x 100 is layer x 150")
        at(RED, 10, 100, (50, 20), why="screen line 100 is layer line 120")
        at(None, 10, 110, (50, 20), why="screen line 110 is layer line 130: below the layer")
        # the speeds: 0.5 = half as fast as the camera, 0 = stays on the screen, 2 = twice as fast, negative = the other way
        set_layer(level, "fgf", scroll_x=0.5)
        at(RED, 10, 10, (200, 0), why="scroll 0.5: camera 200 -> the layer moved 100 (layer x 110)")
        at(GREEN, 10, 10, (300, 0), why="camera 300 -> moved 150 (layer x 160)")
        at(RED, 10, 10, (201, 0), why="a half pixel never shows: the layer moves in whole pixels (floor)")
        set_layer(level, "fgf", scroll_x=1.0)
        at(GREEN, 10, 10, (200, 0), why="scroll 1: layer x 210")
        set_layer(level, "fgf", scroll_x=0.0)
        at(RED, 10, 10, (5000, 0), why="scroll 0: the layer does not move at all")
        at(GREEN, 140, 10, (5000, 0), why="scroll 0")
        set_layer(level, "fgf", scroll_x=2.0)
        at(RED, 10, 10, (0, 0), why="scroll 2")
        at(GREEN, 10, 10, (60, 0), why="scroll 2: camera 60 -> moved 120 (layer x 130)")
        at(BLUE, 10, 10, (130, 0), why="camera 130 -> moved 260 (layer x 270)")
        set_layer(level, "fgf", scroll_x=-1.0)
        at(RED, 130, 10, (100, 0), why="scroll -1: camera 100 -> the layer moved the other way, -100 (layer x 30)")
        at(None, 10, 10, (100, 0), why="layer x -90: left of the picture")
        at(GREEN, 130, 10, (-100, 0), why="camera -100 -> layer x 230")
        set_layer(level, "fgf", scroll_x=1.0, scroll_y=0.5)
        at(RED, 10, 10, (0, 200), why="y scroll 0.5: camera y 200 -> moved 100 (layer line 110)")
        at(None, 10, 10, (0, 260), why="camera y 260 -> moved 130: below the layer")
        at(RED, 10, 10, (0, 100), why="camera y 100 -> moved 50")
        set_layer(level, "fgf", scroll_y=1.0)
        # drifting by itself: pixels per frame x frames (world.anim_ticks, which the debug rewind takes back)
        set_layer(level, "fgf", auto_x=2.0)
        at(RED, 10, 10, ticks=0, why="auto_x 2.0 at frame 0")
        at(GREEN, 10, 10, ticks=60, why="2 pixels x 60 frames = 120 (layer x 130)")
        at(GREEN, 10, 10, (100, 0), 60, why="the camera and the drift add up: 100 + 120 (layer x 230)")
        at(BLUE, 10, 10, (150, 0), 60, why="150 + 120 (layer x 280)")
        set_layer(level, "fgf", auto_x=0.5)
        at(RED, 117, 10, ticks=20, why="auto_x 0.5 x 20 frames = 10: screen x 117 is layer x 127")
        at(GREEN, 118, 10, ticks=20, why="layer x 128")
        at(RED, 117, 10, ticks=21, why="10.5 -> 10 (whole pixels)")
        at(GREEN, 117, 10, ticks=22, why="11")
        set_layer(level, "fgf", auto_x=0.0, auto_y=1.0)
        at(RED, 10, 10, ticks=100, why="auto_y 1.0 x 100 frames (layer line 110)")
        at(None, 10, 10, ticks=120, why="layer line 130: below the layer")
        set_layer(level, "fgf", auto_y=0.0)
        # repeating
        at(None, 10, 10, (400, 0), why="without repeat the layer ends")
        set_layer(level, "fgf", repeat_x=True)
        at(RED, 10, 10, (400, 0), why="repeat_x: layer x 410 mod 384 = 26")
        at(BLUE, 10, 10, (-100, 0), why="repeat_x: left of the start it repeats too (-90 mod 384 = 294)")
        at(None, 10, 200, why="repeat_x does not repeat up and down")
        set_layer(level, "fgf", repeat_y=True)
        at(RED, 10, 200, why="repeat_y: screen line 200 is layer line 72")
        at(RED, 10, 10, (0, 128 * 1000), why="a long way down")
        at(RED, 10, 10, (0, -50), why="above the start: -40 mod 128 = 88")
        set_layer(level, "fgf", repeat_x=False, repeat_y=False)
        at(None, 10, 10, (0, -50), why="without repeat_y nothing above the layer")
        # opacity: 255 solid, 0 invisible, in between mixes with what is behind
        set_layer(level, "fgf", opacity=128)
        got = frame(renderer, world).im.getpixel((10, 10))
        backdrop = tuple(renderer.palette.backdrop)
        want = tuple((c * 128 + b * 127) // 255 for c, b in zip(RED[:3], backdrop))
        assert all(abs(a - b) <= 2 for a, b in zip(got[:3], want)), "opacity 128 should mix red and %s into about %s, got %s" % (backdrop, want, got)
        assert frame(renderer, world).im.getpixel((390, 10))[:3] == backdrop, "opacity only changes the layer's own pixels"
        set_layer(level, "fgf", opacity=0)
        at(None, 10, 10, why="opacity 0: invisible")
        set_layer(level, "fgf", opacity=255)
        # the debug key hides a layer for a moment, nothing else changes
        renderer.show_fgf = False
        at(None, 10, 10, why="debug key 7 hides FGF")
        renderer.show_fgf = True
        at(RED, 10, 10, why="and shows it again")
        set_layer(level, "fgf", enabled=False)
        at(None, 10, 10, why="enabled False")
    print("OK  FGF: off by default, the picture sits where the camera x the scroll factor puts it (0.5 / 1 / 2 / 0 / -1, whole pixels), drifts by itself with the frame counter, repeats sideways and up and down, fades with its opacity, the debug key hides it")


def check_the_extra_layers_match_a_model_for_random_settings():
    """200 random frames: random camera, frame counter and settings for both layers and a sample of 60 screen pixels each, compared
    with what the rules in engine/layers.py say (layer_model above): FGF over a background, BGB behind it."""
    rng = random.Random(2025)
    with Scratch() as sb:
        data, n = layers_data()
        e, w = n["empty"], n["white"]
        pattern = [[e, w, e], [w, e, w], [e, e, e]]
        data["layout"]["bg"] = [pattern[i % 3] for i in range(8)]              # 8 rows (1024 lines), like the original background
        data["layout"]["fgf"] = [[n["red"], e, n["blue"]], [e, n["green"], e]]
        data["layout"]["bgb"] = [[n["green"], n["blue"]], [n["red"], w], [n["blue"], n["green"]]]
        write_level_wide(sb, data)
        level = sb.level()
        renderer, world = game_for(level, show_bg=True)
        colour = {n["red"]: RED, n["green"]: GREEN, n["blue"]: BLUE, n["white"]: WHITE, e: None}
        fgf = [[colour[c] for c in row] for row in level.fgf]
        bgb = [[colour[c] for c in row] for row in level.bgb]
        bg = [[colour[c] for c in row] for row in level.bg]
        backdrop = tuple(renderer.palette.backdrop) + (255,)
        speeds = (0.0, 0.25, 0.5, 1.0, 1.5, 2.0, -0.5, -1.0, 3.0)
        drifts = (0.0, 0.0, 0.25, 0.5, 1.0, -1.0, 2.5)
        checked = 0
        for trial in range(200):
            for name in ("fgf", "bgb"):
                settings = dict(enabled=rng.random() < 0.85, scroll_x=rng.choice(speeds), scroll_y=rng.choice(speeds),
                                auto_x=rng.choice(drifts), auto_y=rng.choice(drifts), repeat_x=rng.random() < 0.5, repeat_y=rng.random() < 0.5)
                if name == "fgf":
                    settings["over_objects"] = rng.random() < 0.5          # (no foreground or objects are drawn: the picture is the same)
                set_layer(level, name, **settings)
            camera = (rng.randrange(-300, 2500), rng.randrange(-200, 1500))
            ticks = rng.randrange(0, 5000)
            renderer.show_bgb, renderer.show_fgf = rng.random() < 0.9, rng.random() < 0.9
            image = frame(renderer, world, camera, ticks).im
            strips = world.background.strips(camera[0], 224)
            for _ in range(60):
                sx, sy = rng.randrange(400), rng.randrange(224)
                # the background: repeated sideways, and every band of lines has its own sideways offset
                want = None
                for screen_y, plane_y, height, x_off in strips:
                    if screen_y <= sy < screen_y + height:
                        py = plane_y + (sy - screen_y)
                        assert py < 128 * len(bg), "the test background is meant to be taller than the screen"
                        want = bg[py // 128][((sx + x_off) % (128 * len(bg[0]))) // 128]
                        break
                if want is None and renderer.show_bgb and level.layer_settings["bgb"]["enabled"]:
                    want = layer_model(bgb, level.layer_settings["bgb"], camera, ticks, sx, sy)
                if renderer.show_fgf and level.layer_settings["fgf"]["enabled"]:
                    front = layer_model(fgf, level.layer_settings["fgf"], camera, ticks, sx, sy)
                    want = front if front is not None else want
                want = backdrop if want is None else want
                got = tuple(image.getpixel((sx, sy)))
                assert got == want, ("trial %d, camera %s, tick %d, screen (%d, %d): the picture has %s, the rules say %s\nFGF %s\nBGB %s"
                                     % (trial, camera, ticks, sx, sy, COLOUR_NAMES.get(got, got), COLOUR_NAMES.get(want, want),
                                        level.layer_settings["fgf"], level.layer_settings["bgb"]))
                checked += 1
        assert checked == 200 * 60
    print("OK  FGF and BGB: %d random pixels of 200 random frames (random camera, frame counter, speeds, drift, repeat, on/off, debug keys) agree with the rules" % checked)


def check_bgb_is_behind_the_background_and_fgf_in_front_of_it():
    with Scratch() as sb:
        data, n = layers_data()                                                  # BG = 8 rows of [empty, white], BGB = red | green | blue
        write_level_wide(sb, data)
        level = sb.level()
        renderer, world = game_for(level, show_bg=True)
        backdrop = tuple(renderer.palette.backdrop) + (255,)
        # the background alone: white where it is solid, the backdrop colour where the picture is see-through
        image = frame(renderer, world).im
        strips = world.background.strips(0, 224)
        solid = see_through = 0
        for sy in range(0, 224, 3):
            x_off = [s[3] for s in strips if s[0] <= sy < s[0] + s[2]][0]
            for sx in range(0, 400, 5):
                bg_solid = ((sx + x_off) % 256) >= 128
                assert tuple(image.getpixel((sx, sy))) == (WHITE if bg_solid else backdrop), "the background alone, screen (%d, %d)" % (sx, sy)
                solid += bg_solid
                see_through += not bg_solid
        assert solid > 100 and see_through > 100, "both the solid and the see-through part of the background must have been looked at"
        # BGB behind it: repeating both ways with scroll 0 so it covers the whole screen, red | green | blue every 384 pixels
        set_layer(level, "bgb", enabled=True, scroll_x=0.0, scroll_y=0.0, repeat_x=True, repeat_y=True)
        image = frame(renderer, world).im
        for sy in range(0, 224, 3):
            x_off = [s[3] for s in strips if s[0] <= sy < s[0] + s[2]][0]
            for sx in range(0, 400, 5):
                bg_solid = ((sx + x_off) % 256) >= 128
                want = WHITE if bg_solid else layer_model([[RED, GREEN, BLUE]], level.layer_settings["bgb"], (0, 0), 0, sx, sy)
                assert tuple(image.getpixel((sx, sy))) == want, "screen (%d, %d): BGB shows through the see-through part of the background only" % (sx, sy)
        # the debug key (6) takes BGB away again
        renderer.show_bgb = False
        image = frame(renderer, world).im
        assert all(tuple(image.getpixel((sx, 100))) in (WHITE, backdrop) for sx in range(0, 400, 3)), "without BGB only the background and the backdrop colour are left"
        renderer.show_bgb = True
        # FGF in front of the background (and of BGB) wherever it has something, and nothing where it has nothing
        before = frame(renderer, world).im.copy()
        set_layer(level, "fgf", enabled=True, scroll_x=0.0, scroll_y=0.0)
        after = frame(renderer, world).im
        for sy in range(224):
            for sx in range(0, 400, 3):
                if sy < 128 and sx < 384:
                    want = (RED, GREEN, BLUE)[sx // 128]
                else:
                    want = tuple(before.getpixel((sx, sy)))
                assert tuple(after.getpixel((sx, sy))) == want, "FGF over everything, and no change outside its 384 x 128 pixels: screen (%d, %d)" % (sx, sy)
    print("OK  BGB shows through the see-through part of the background and is hidden by its solid part, FGF is drawn over both")


def check_fgf_is_in_front_of_the_objects_and_behind_the_hud():
    with Scratch() as sb:
        data, n = layers_data()
        write_level_wide(sb, data)
        level = sb.level()
        renderer, world = game_for(level, show_objects=True)
        world.camera.x = world.camera.y = 0
        sonic = world.sonic
        sonic.x, sonic.y = 60, 60
        flat = frame(renderer, world).im.copy()
        backdrop = tuple(renderer.palette.backdrop) + (255,)
        spots = [(x, y) for x in range(30, 100) for y in range(30, 100) if tuple(flat.getpixel((x, y))) != backdrop]
        assert spots, "Sonic is not drawn at all"
        x, y = spots[len(spots) // 2]
        mine = tuple(flat.getpixel((x, y)))
        set_layer(level, "fgf", enabled=True)
        assert tuple(frame(renderer, world).im.getpixel((x, y))) == WHITE, "FGF over the objects, with the white-shape trick on (the default since stage 9): Sonic behind it shows up on it as a white shape"
        set_layer(level, "fgf", silhouette=False)
        assert tuple(frame(renderer, world).im.getpixel((x, y))) == RED, "FGF over the objects (the default): Sonic is under the red layer"
        set_layer(level, "fgf", over_objects=False)
        assert tuple(frame(renderer, world).im.getpixel((x, y))) == mine, "over_objects False: FGF is in front of the foreground only, Sonic is in front of FGF"
        assert tuple(frame(renderer, world).im.getpixel((10, 10))) == RED, "and the layer is still there where Sonic is not"
        set_layer(level, "fgf", over_objects=True)
        # the HUD is the last thing drawn: its text is in front of the layer
        renderer.show_hud = True
        image = frame(renderer, world).im
        assert any(tuple(image.getpixel((px, py)))[:3] == (255, 238, 0) for px in range(16, 60) for py in range(8, 18)), "the HUD text is in front of FGF"
        assert tuple(image.getpixel((200, 100))) == GREEN, "FGF is drawn everywhere else"
    print("OK  FGF draws over Sonic and the objects, but under the HUD; with over_objects=False it sits between the foreground and the objects")


def check_the_extra_layers_draw_priority_tiles_flipped_tiles_and_far_palette_lines():
    """A layer is made of chunks like the foreground: high priority tiles, flipped tiles and the colours of a palette line far above
    the old four (line 40 here) have to come out right in it."""
    with Scratch() as sb:
        data, n = layers_data()
        t0, b0, c0 = len(data["tiles"]), len(data["blocks"]), len(data["chunks"])
        half, flat = bytes(([1] * 4 + [0] * 4) * 8), bytes([1] * 64)           # half: colour 1 on the left, see-through on the right
        far_line = 40
        palette = list(data["palette"])
        palette += [(0, 0, 0)] * (far_line * 16 - len(palette)) + [(0, 0, 0), (10, 200, 30)] + [(0, 0, 0)] * 14
        data["palette"] = palette
        data["tiles"] = list(data["tiles"]) + [half, flat]
        data["blocks"] = list(data["blocks"]) + [
            tuple(wide.make_tile_word(t0 + 1, 4, priority=1) for _ in range(4)),     # all high priority red
            tuple(wide.make_tile_word(t0, 4, flip_x=1) for _ in range(4)),           # the see-through half on the left after the flip
            tuple(wide.make_tile_word(t0 + 1, far_line) for _ in range(4))]          # (10, 200, 30) from palette line 40
        data["chunks"] = list(data["chunks"]) + [tuple(wide.make_cell(b0 + i) for _ in range(64)) for i in range(3)]
        data["colind"] = list(data["colind"]) + [0] * 6
        data["layout"]["fgf"] = [[c0, c0 + 1, c0 + 2]]
        write_level_wide(sb, data)
        level = sb.level()
        assert level.problems == [], level.problems
        assert len(level.palette) >= (far_line + 1) * 16, "the palette has %d colours" % len(level.palette)
        renderer, world = game_for(level)
        set_layer(level, "fgf", enabled=True)
        image = frame(renderer, world).im
        backdrop = tuple(renderer.palette.backdrop) + (255,)
        for x, y in ((0, 0), (5, 77), (63, 127), (127, 3), (100, 100)):
            assert tuple(image.getpixel((x, y))) == RED, "high priority tiles of a layer are drawn: (%d, %d)" % (x, y)
        for y in (0, 9, 50, 127):
            for x in range(128, 256):
                want = RED if (x - 128) % 8 >= 4 else backdrop
                assert tuple(image.getpixel((x, y))) == want, "flipped tile: (%d, %d)" % (x, y)
        for x, y in ((256, 0), (300, 64), (383, 127)):
            assert tuple(image.getpixel((x, y))) == (10, 200, 30, 255), "colours from palette line 40: (%d, %d) is %s" % (x, y, tuple(image.getpixel((x, y))))
    print("OK  a layer draws high priority tiles, flipped tiles and the colours of palette line 40 like the foreground does")


# ------------------------------------------------------------------------------------------
# where the settings of the extra layers come from
# ------------------------------------------------------------------------------------------
def check_layer_settings_come_from_the_defaults_levels_py_and_layers_json():
    with Scratch() as sb:
        # 1. nothing set: both layers off, with the defaults
        level = sb.level()
        assert level.problems == [] and level.fgf is None and level.bgb is None
        s = level.layer_settings
        assert set(s) == {"fgf", "bgb", "fg"}, "(fg = the foreground: it only has the two settings of the white-shape trick)"
        assert s["fg"] == {"silhouette": True, "silhouette_opacity": 255} and s["fgf"]["silhouette"] is True and s["fgf"]["silhouette_opacity"] == 255 and "silhouette" not in s["bgb"]
        assert s["fgf"]["enabled"] is False and s["bgb"]["enabled"] is False
        assert (s["fgf"]["scroll_x"], s["fgf"]["scroll_y"]) == (1.0, 1.0) and (s["bgb"]["scroll_x"], s["bgb"]["scroll_y"]) == (0.5, 0.5)
        assert s["fgf"]["over_objects"] is True and "over_objects" not in s["bgb"]
        for v in (s["fgf"], s["bgb"]):
            assert (v["auto_x"], v["auto_y"], v["repeat_x"], v["repeat_y"], v["opacity"]) == (0.0, 0.0, False, False, 255), v
        # 2. levels.py: layers=dict(...)
        spec = dict(SPEC, layers=dict(fgf=dict(enabled=True, opacity=100, scroll_x=0.25), bgb=dict(enabled=True)))
        level = sb.level(spec=spec)
        assert level.problems == [], level.problems
        fgf, bgb = level.layer_settings["fgf"], level.layer_settings["bgb"]
        assert fgf["enabled"] and fgf["opacity"] == 100 and fgf["scroll_x"] == 0.25 and fgf["scroll_y"] == 1.0
        assert bgb["enabled"] and bgb["scroll_x"] == 0.5 and bgb["opacity"] == 255
        assert "layers" not in SPEC, "the real levels.py is untouched by the test"
        # 3. data_custom/layers.json is put on top of levels.py (what the editor's Layout screen saves), kept per level name
        sb.put("layers.json", json.dumps({"avz1": {"fgf": {"opacity": 50, "auto_x": -1.5, "repeat_x": True}, "bgb": {"enabled": False}},
                                          "other": {"fgf": {"enabled": True, "scroll_x": 3}}}).encode())
        level = sb.level(spec=spec)
        assert level.problems == [], level.problems
        fgf, bgb = level.layer_settings["fgf"], level.layer_settings["bgb"]
        assert fgf["enabled"] is True and fgf["scroll_x"] == 0.25, "what layers.json does not mention comes from levels.py"
        assert fgf["opacity"] == 50 and fgf["auto_x"] == -1.5 and fgf["repeat_x"] is True, "layers.json wins over levels.py"
        assert bgb["enabled"] is False, "layers.json can switch a layer off that levels.py switched on"
        other = sb.level(key="other", spec=SPEC)
        assert other.layer_settings["fgf"]["enabled"] is True and other.layer_settings["fgf"]["scroll_x"] == 3.0 and other.layer_settings["bgb"]["enabled"] is False
        nameless = Level(sb.data, SPEC, custom_root=sb.custom)
        assert nameless.layer_settings["fgf"]["enabled"] is False and nameless.problems == [], "a level without a name has no entry in the file"
        assert Level(sb.data, SPEC, custom_root=None, key="avz1").layer_settings["fgf"]["enabled"] is False, "no data_custom folder, no file"
        # 4. wrong values: each one is reported and ignored on its own - the good ones next to them still count
        sb.put("layers.json", json.dumps({"avz1": {"fgf": {"scroll_x": "fast", "scroll_y": 1e9, "opacity": 300, "enabled": 1, "repeat_x": "yes",
                                                           "wobble": 3, "auto_x": 2.0, "auto_y": True}, "sky": {"enabled": True}, "bgb": 7}}).encode())
        level = sb.level(spec=SPEC)
        fgf = level.layer_settings["fgf"]
        assert fgf["auto_x"] == 2.0, "the one good value of that dict still applies"
        assert (fgf["scroll_x"], fgf["scroll_y"], fgf["opacity"], fgf["enabled"], fgf["repeat_x"], fgf["auto_y"]) == (1.0, 1.0, 255, False, False, 0.0)
        text = "\n".join(level.problems)
        for word in ("scroll_x", "scroll_y", "opacity", "enabled", "repeat_x", "wobble", "auto_y", "sky", "bgb"):
            assert word in text, "the problem list should mention %r:\n%s" % (word, text)
        assert len(level.problems) == 9, level.problems
        sb.put("layers.json", b'{"avz1": {"fgf": {"scroll_x": NaN, "auto_x": Infinity}}}')
        level = sb.level(spec=SPEC)
        assert level.layer_settings["fgf"]["scroll_x"] == 1.0 and level.layer_settings["fgf"]["auto_x"] == 0.0 and len(level.problems) == 2, level.problems
        # 4b. the borders: speeds of exactly -64 and 64 and opacity 0 and 255 are fine; a hair beyond (or 256, or -1) is not
        sb.put("layers.json", json.dumps({"avz1": {"fgf": {"scroll_x": 64, "scroll_y": -64, "auto_x": 64.0, "auto_y": -64.0, "opacity": 255}, "bgb": {"opacity": 0}}}).encode())
        level = sb.level(spec=SPEC)
        assert level.problems == [], level.problems
        fgf, bgb = level.layer_settings["fgf"], level.layer_settings["bgb"]
        assert (fgf["scroll_x"], fgf["scroll_y"], fgf["auto_x"], fgf["auto_y"], fgf["opacity"], bgb["opacity"]) == (64.0, -64.0, 64.0, -64.0, 255, 0), (fgf, bgb)
        sb.put("layers.json", json.dumps({"avz1": {"fgf": {"scroll_x": 64.001, "scroll_y": -64.001, "opacity": 256}, "bgb": {"opacity": -1}}}).encode())
        level = sb.level(spec=SPEC)
        assert len(level.problems) == 4, level.problems
        assert (level.layer_settings["fgf"]["scroll_x"], level.layer_settings["fgf"]["scroll_y"], level.layer_settings["fgf"]["opacity"], level.layer_settings["bgb"]["opacity"]) == (1.0, 1.0, 255, 255)
        # 5. a file that is not JSON, or not the right shape: a note, levels.py stays in force, the level still loads
        for raw, word in ((b"{ nope", "could not be read"), (b"[1, 2]", "has to hold"), (b"", "could not be read"), (b"\xff\xfe", "could not be read")):
            sb.put("layers.json", raw)
            level = sb.level(spec=spec)
            assert level.layer_settings["fgf"]["enabled"] is True and level.layer_settings["fgf"]["opacity"] == 100, "levels.py still counts"
            assert any(word in p for p in level.problems), (raw, level.problems)
        # 6. a wrong layers= in levels.py
        os.remove(os.path.join(sb.custom, "layers.json"))
        for bad, word in ((5, "has to be a dict"), (dict(nope=dict(enabled=True)), "no layer called"), (dict(fgf=5), "has to be a dict"),
                          (dict(fgf=dict(enabled="yes")), "True or False"), (dict(bgb=dict(over_objects=True)), "no setting called")):
            level = sb.level(spec=dict(SPEC, layers=bad))
            assert any(word in p for p in level.problems), (bad, level.problems)
            assert level.layer_settings["fgf"]["enabled"] is False
    print("OK  the layer settings: defaults, levels.py layers=dict(...), data_custom/layers.json per level name on top; every wrong value is reported and ignored on its own, a broken file never stops the level")


def solid_chunks(level, how_many):
    """The numbers of the first `how_many` chunks that have at least one opaque pixel."""
    gfx = GfxCache(level, Palette(level.palette))
    gfx.refresh()
    found = []
    for number in range(len(level.chunks)):
        low, high = gfx.chunk(number)
        if low.im.getchannel("A").getbbox() is not None or (high is not None and high.im.getchannel("A").getbbox() is not None):
            found.append(number)
            if len(found) == how_many:
                break
    return found


def check_a_layer_that_is_off_or_has_no_picture_changes_nothing():
    cams = [((0, 0), 0), ((0x2A8 - 200, 0x0CC - 100), 0), ((3000, 600), 17), ((9000, 1000), 300), ((300, 40), 5000), ((20000, 300), 123)]
    everything = dict(show_bg=True, show_fg=True, show_objects=True, show_rings=True, show_hud=True)

    def pictures(level):
        renderer, world = game_for(level, **everything)
        return [frame(renderer, world, cam, ticks).im.tobytes() for cam, ticks in cams]

    with Scratch() as sb:
        original = original_level()
        want = pictures(original)
        assert len(set(want)) == len(want), "the six test pictures are all different"
        a, b, c, e = solid_chunks(original, 4)
        # (a) the settings say "on" but the level has no picture for the layers
        level = sb.level(spec=dict(SPEC, layers=dict(fgf=dict(enabled=True), bgb=dict(enabled=True))))
        assert level.fgf is None and level.bgb is None and level.layer_settings["fgf"]["enabled"]
        assert pictures(level) == want, "switched on without a picture: nothing is drawn"
        # (b) the pictures are there (a wide layout with FGF and BGB made of the level's own chunks) but the settings leave them off
        d = classic_data()
        d["layout"] = dict(d["layout"], fgf=[[a, b, c]], bgb=[[e, a], [b, c]])
        write_level_wide(sb, d)
        level = sb.level()
        assert level.fgf == [[a, b, c]] and level.bgb == [[e, a], [b, c]]
        assert pictures(level) == want, "the layout holds both layers, the settings leave them off: the same picture as before"
        # (c) switched on, the same level looks different (so (b) was not an accident of the test)
        level = sb.level(spec=dict(SPEC, layers=dict(fgf=dict(enabled=True))))
        assert pictures(level)[0] != want[0], "FGF over the top left corner"
        # BGB is only seen through see-through pixels of the background.  Arid Valley's own background has none in these six pictures,
        # so switching BGB on changes nothing there ...
        level = sb.level(spec=dict(SPEC, layers=dict(bgb=dict(enabled=True, scroll_x=0.0, scroll_y=0.0, repeat_x=True, repeat_y=True))))
        assert pictures(level) == want, "BGB behind a background without holes is invisible"
        # ... and a copy of the level with a hole in the sky shows it
        data, n = layers_data()
        bg = [list(row) for row in classic_data()["layout"]["bg"]]
        for row in (1, 2):
            bg[row] = [n["empty"]] * len(bg[row])
        data["layout"]["bg"] = bg
        write_level_wide(sb, data)
        bgb_on = dict(SPEC, layers=dict(bgb=dict(enabled=True, scroll_x=0.0, scroll_y=0.0, repeat_x=True, repeat_y=True)))
        for spec, wanted in ((SPEC, None), (bgb_on, RED)):                          # (only the background is drawn: the foreground may cover the hole)
            level = sb.level(spec=spec)
            renderer, world = game_for(level, show_bg=True)
            wanted = wanted or tuple(renderer.palette.backdrop) + (255,)
            got = tuple(frame(renderer, world, (0, 0)).im.getpixel((10, 150)))
            assert got == wanted, "with a hole in the background BGB shows through: %s instead of %s" % (got, wanted)
    print("OK  a layer that is switched off, or that has no picture in the layout, changes nothing: six whole pictures (background, foreground, objects, rings, HUD) are byte for byte the same as without the layers")


# ------------------------------------------------------------------------------------------
# very big backgrounds
# ------------------------------------------------------------------------------------------
def check_a_big_background_is_drawn_chunk_by_chunk_into_the_same_picture():
    cases = [((0, 0), 0, (0, 0)), ((300, 90), 55, (3 << 16, 1 << 16)), ((2500, 600), 900, (50 << 16, 7 << 16)),
             ((9000, 1100), 4000, (900 << 16, 133 << 16)), ((77, 513), 123, (12345, 54321)), ((24000, 4000), 777, (0xFFFF << 16, 5))]

    def pictures(renderer, world):
        out = []
        for cam, ticks, (c1, c2) in cases:
            world.background.cloud1, world.background.cloud2 = c1, c2
            out.append(frame(renderer, world, cam, ticks).im.tobytes())
        return out

    with Scratch() as sb:
        level = sb.level()
        renderer, world = game_for(level, show_bg=True, show_fg=True)
        assert renderer.gfx.bg_fits_one_picture() and len(level.bg) * len(level.bg[0]) * 128 * 128 == 512 * 1024
        one_picture = pictures(renderer, world)
        assert renderer.gfx._bg_plane is not None, "the normal background is painted as one picture"
        renderer.gfx.BG_PLANE_MAX_PIXELS = 1                       # (an attribute of this one object hides the class's number)
        renderer.gfx._bg_plane = None
        assert not renderer.gfx.bg_fits_one_picture()
        by_chunks = pictures(renderer, world)
        assert renderer.gfx._bg_plane is None, "the chunk by chunk way never makes the one big picture"
        assert by_chunks == one_picture, "chunk by chunk: exactly the same pictures as the one big background picture"
        assert len(set(one_picture)) == len(cases)
    # the sand animation (tiles 2F-3A) in a background: both ways follow it, and they agree
    with Scratch() as sb:
        data, n = layers_data()
        t0, b0, c0 = len(data["tiles"]), len(data["blocks"]), len(data["chunks"])
        data["blocks"] = list(data["blocks"]) + [(wide.make_tile_word(0x2F, 0), wide.make_tile_word(0x30, 0), wide.make_tile_word(0x31, 0), wide.make_tile_word(0x32, 0))]
        data["chunks"] = list(data["chunks"]) + [tuple(wide.make_cell(b0) for _ in range(64))]
        data["colind"] = list(data["colind"]) + [0, 0]
        data["layout"]["bg"] = [[c0, n["white"], c0, n["empty"]] for _ in range(8)]
        write_level_wide(sb, data)
        level = sb.level()
        renderer, world = game_for(level, show_bg=True)
        assert renderer.gfx.bg_fits_one_picture()
        seen = {}
        for ticks in (0, 4, 8, 12, 16, 100):
            seen[ticks] = frame(renderer, world, (0, 0), ticks).im.tobytes()
        assert renderer.gfx._anim_in_bg, "the sand chunk is in the background"
        assert len(set(seen.values())) >= 3, "the sand pictures change with the frame counter"
        renderer.gfx.BG_PLANE_MAX_PIXELS = 1
        for ticks, picture in seen.items():
            assert frame(renderer, world, (0, 0), ticks).im.tobytes() == picture, "chunk by chunk follows the sand animation like the one picture does (frame %d)" % ticks
        for ticks in (16, 0, 8):                                                   # and going back in time works (the debug rewind)
            assert frame(renderer, world, (0, 0), ticks).im.tobytes() == seen[ticks]
    print("OK  a background too big for one picture is drawn chunk by chunk and comes out byte for byte the same as the one-picture way (6 camera positions, drifting clouds, the sand animation going forwards and backwards)")


def check_a_100_by_100_chunk_background_works():
    rng = random.Random(77)
    with Scratch() as sb:
        data, n = layers_data()
        e, w, r = n["empty"], n["white"], n["red"]
        pattern = (e, w, r)
        data["layout"]["bg"] = [[pattern[(row * 5 + col * 2 + (row >> 3)) % 3] for col in range(100)] for row in range(100)]
        write_level_wide(sb, data)
        level = sb.level()
        assert level.problems == [] and len(level.bg) == 100 and len(level.bg[0]) == 100
        renderer, world = game_for(level, show_bg=True)
        assert not renderer.gfx.bg_fits_one_picture(), "12800 x 12800 pixels are 164 million pixels: far more than one picture holds"
        colour = {e: None, w: WHITE, r: RED}
        backdrop = tuple(renderer.palette.backdrop) + (255,)
        seen = set()
        for trial in range(25):
            camera = (rng.randrange(0, 20000), rng.randrange(0, 1200))
            world.background.cloud1, world.background.cloud2 = rng.randrange(1 << 24), rng.randrange(1 << 24)
            image = frame(renderer, world, camera, rng.randrange(1000)).im
            strips = world.background.strips(camera[0], 224)
            for _ in range(80):
                sx, sy = rng.randrange(400), rng.randrange(224)
                for screen_y, plane_y, height, x_off in strips:
                    if screen_y <= sy < screen_y + height:
                        py = plane_y + (sy - screen_y)
                        want = colour[level.bg[py // 128][((sx + x_off) % 12800) // 128]] or backdrop
                        break
                got = tuple(image.getpixel((sx, sy)))
                assert got == want, "trial %d camera %s screen (%d, %d): %s, should be %s" % (trial, camera, sx, sy, got, want)
                seen.add(want)
        assert seen == {WHITE, RED, backdrop}, "the sample saw all three kinds of chunk"
        assert renderer.gfx._bg_plane is None
    print("OK  a 100 x 100 chunk background (12800 x 12800 pixels) plays: 2000 sampled pixels of 25 pictures agree with the layout")


# ------------------------------------------------------------------------------------------
# rings
# ------------------------------------------------------------------------------------------
def check_rings_can_be_edited_and_there_is_no_limit_on_how_many():
    rng = random.Random(4)
    raw = open(os.path.join(DATA, SPEC["rings"]), "rb").read()
    rings = lvl.read_rings(raw)
    assert len(rings) == 272 and lvl.write_rings(rings) == raw, "the original Rings.bin: 272 rings, and reading then writing gives the same bytes"
    assert lvl.why_rings_unusable(raw) is None
    # writing sorts by x and keeps the order of rings with the same x
    shuffled = [(5, 9), (3, 1), (5, 2), (0, 7), (3, 0), (32767, 32767)]
    assert lvl.read_rings(lvl.write_rings(shuffled)) == [(0, 7), (3, 1), (3, 0), (5, 9), (5, 2), (32767, 32767)]
    assert lvl.write_rings([]) == bytes(4) + b"\xff\xff\xff\xff" + b"" or lvl.write_rings([])[:4] == bytes(4)
    assert lvl.read_rings(lvl.write_rings([])) == [] and lvl.why_rings_unusable(lvl.write_rings([])) is None, "a level without rings is fine"
    for bad in ([(0x8000, 0)], [(0, 0x8000)], [(-1, 5)], [(5, -1)], [(70000, 3)]):
        try:
            lvl.write_rings(bad)
        except ValueError as exc:
            assert "out of range" in str(exc)
        else:
            raise AssertionError("a ring at %s must be refused" % (bad,))
    for _ in range(60):
        many = [(rng.randrange(0x8000), rng.randrange(0x8000)) for _ in range(rng.choice([0, 1, 2, 50, 500, 5000]))]
        data = lvl.write_rings(many)
        assert lvl.why_rings_unusable(data) is None and lvl.read_rings(data) == sorted(many, key=lambda r: r[0])
        assert lvl.write_rings(lvl.read_rings(data)) == data
    big = [(rng.randrange(0x8000), rng.randrange(0x8000)) for _ in range(250000)]
    assert len(lvl.read_rings(lvl.write_rings(big))) == 250000, "a quarter of a million rings go through the file format"
    # a file that cannot be used says why
    good = lvl.write_rings([(10, 10), (20, 20), (30, 30)])
    cases = [(b"", "bytes"), (good[:-2], "bytes"), (good + b"\0", "bytes"), (good[:-4], "marker"), (good[:4] + good[8:12][::-1] + good[4:8] + good[12:], "sorted"),
             (good[:8] + struct.pack(">HH", 0x9000, 5) + good[8:], "end marker")]
    for broken, word in cases:
        why = lvl.why_rings_unusable(broken)
        assert why and word in why, (broken, why)

    with Scratch() as sb:
        # the loader: a usable data_custom/avz/Rings.bin replaces the original, an unusable one is refused with the reason
        mine = lvl.write_rings([(100, 200), (300, 220), (5000, 800)])
        sb.put(SPEC["rings"], mine)
        level = sb.level()
        assert level.rings_raw == mine and "data_custom/" + SPEC["rings"] in level.custom_used and level.problems == []
        for broken, word in cases:
            sb.put(SPEC["rings"], broken)
            level = sb.level()
            assert level.rings_raw == raw and any("Rings.bin was not used" in p and word in p for p in level.problems), (broken, level.problems)
            assert "data_custom/" + SPEC["rings"] not in level.custom_used
        # the game: any number of rings, collected where they are, drawn where they are
        count = 30000
        many = [(16 + i, 100 + (i * 37) % 3000) for i in range(count)]
        sb.put(SPEC["rings"], lvl.write_rings(many))
        level = sb.level()
        assert level.problems == [] and len(lvl.read_rings(level.rings_raw)) == count
        renderer, world = game_for(level, show_rings=True)
        rings = world.rings
        assert len(rings.x) == count and rings.perfect_left == count and rings.x == sorted(rings.x)
        target = 25000
        world.sonic.x, world.sonic.y = rings.x[target], rings.y[target]
        rings.test_collisions(world.sonic)
        assert rings.state[target] == 1 and rings.count >= 1 and rings.perfect_left < count, "the ring number 25000 of 30000 is collected"
        far = [i for i in range(count) if rings.state[i] == 0 and abs(rings.x[i] - rings.x[target]) > 400]
        assert far and all(rings.state[i] == 0 for i in far[::500]), "only rings next to Sonic were taken"
        cam_x, cam_y = rings.x[target] - 200, rings.y[target] - 100
        seen = [(x, y) for x, y, _frame in rings.visible(cam_x, cam_y, 400, 224)]
        brute = [(x, y) for (x, y) in many if cam_x - 16 <= x <= cam_x + 400 + 16 and cam_y - 16 <= y < cam_y + 224 + 16]
        assert sorted(seen) == sorted(brute) and len(seen) > 20, "the rings that are drawn are the rings in the window (%d of them)" % len(seen)
        frame(renderer, world, (cam_x, cam_y))                                  # (the picture is drawn without trouble)
    print("OK  rings: the original file round-trips byte for byte, writing sorts by x, a usable data_custom Rings.bin is used and 6 kinds of unusable one are refused with the reason, 30000 rings play (collected and drawn), 250000 go through the file format")


# ------------------------------------------------------------------------------------------
# check_level_data
# ------------------------------------------------------------------------------------------
def check_the_level_data_check_names_every_kind_of_fault_and_has_no_upper_limit():
    flat = bytes(64)
    chunk = (0,) * 64
    good = dict(tiles=[flat], blocks=[(0, 0, 0, 0)], chunks=[chunk], fg=[[0]], bg=[[0]], col_index=[0, 0])
    check = lambda **changes: lvl.check_level_data(**dict(good, **changes))
    has = lambda found, *words: found and all(any(w in line for line in found) for w in words)
    assert check() == []
    assert has(check(tiles=[]), "no tiles") and has(check(blocks=[]), "no blocks") and has(check(chunks=[]), "no chunks")
    assert has(check(blocks=[(wide.make_tile_word(5), 0, 0, 0)]), "block 0 uses tile 5", "only 1 tiles")
    assert has(check(blocks=[(wide.make_tile_word(1 << 20), 0, 0, 0)]), "tile 1048576")
    assert has(check(chunks=[(0,) * 63 + (wide.make_cell(3),)]), "chunk 0 uses block 3")
    assert has(check(chunks=[(0,) * 63 + (wide.make_cell(5 << 10),)]), "block 5120")
    assert has(check(fg=[[2]]), "foreground layer uses chunk 2") and has(check(bg=[[0, 0], [0]]), "background", "equally long")
    assert has(check(fg=[]), "foreground layer is empty") and has(check(bg=[[]]), "background layer is empty")
    assert has(check(fgf=[[7]]), "FGF layer uses chunk 7") and has(check(bgb=[[0], [9]]), "BGB layer uses chunk 9")
    assert check(fgf=None, bgb=None) == [] and check(fgf=[[0, 0]], bgb=[[0]]) == [], "the extra layers are optional and need not match the other layers' size"
    assert has(check(fg=[[0] * 257]), "foreground", "257 x 1", "at most 256") and has(check(fg=[[0]] * 257), "at most 256")
    assert check(fg=[[0] * 256] * 256) == [], "the foreground may be 256 x 256 chunks (32768 pixels: the 16 bit limit of the game)"
    assert check(bg=[[0] * 1024] * 3, fgf=[[0] * 1024], bgb=[[0]] * 1024) == [], "the other layers may be 1024 chunks wide or high"
    assert has(check(bg=[[0] * 1025]), "background", "at most 1024") and has(check(fgf=[[0]] * 1025), "FGF", "at most 1024")
    assert check(col_index=[0, 0, 0]) == [], "more index entries than blocks is fine (the hack's own index is longer than its block file)"
    assert has(check(col_index=[0]), "collision index has 0 entries but there are 1 blocks")
    # the palettes: a plain one is 128 bytes, a wide one is whole lines of 16 colours - and the tiles' lines are looked up in the first one
    line3 = (wide.make_tile_word(0, 3), 0, 0, 0)
    assert check(blocks=[line3], palettes=[("Palette.bin", bytes(128))]) == []
    assert has(check(palettes=[("Palette.bin", bytes(100))]), "Palette.bin has 100 bytes", "128 bytes")
    assert has(check(blocks=[(wide.make_tile_word(0, 4), 0, 0, 0)], palettes=[("Palette.bin", bytes(128))]), "palette line 4", "only 4 lines")
    assert has(check(blocks=[line3], palettes=[("p", [(0, 0, 0)] * 32)]), "palette line 3", "only 2 lines")
    assert check(blocks=[(wide.make_tile_word(0, 99), 0, 0, 0)], palettes=[("p", [(0, 0, 0)] * (100 * 16)), ("night", [(1, 2, 3)] * 16)]) == [], "100 lines: fine; the night palette may be shorter"
    # a palette line only matters for a block the level really DRAWS: levels share block files but have a palette of their own
    # (block 1 uses line 9 for another level's sake; no chunk of this level has it - until a layer reaches a chunk that does)
    hidden = [(wide.make_tile_word(0), 0, 0, 0), (wide.make_tile_word(0, 9), 0, 0, 0)]
    four = [("Palette.bin", bytes(128))]
    index = [0] * 4                                                  # (two blocks: four index entries)
    assert check(blocks=hidden, col_index=index, palettes=four) == [], "block 1 is not drawn: its palette line is another level's business"
    both = [chunk, (wide.make_cell(1),) + (0,) * 63]                 # chunk 1 draws block 1
    assert check(blocks=hidden, chunks=both, col_index=index, palettes=four) == [], "chunk 1 exists but no layer uses it"
    for layers in (dict(fg=[[1]]), dict(bg=[[1]]), dict(fgf=[[1]]), dict(bgb=[[1]])):
        found = check(blocks=hidden, chunks=both, col_index=index, palettes=four, **layers)
        assert has(found, "block 1 uses palette line 9", "only 4 lines"), (layers, found)
    assert check(blocks=hidden, chunks=both, col_index=index, palettes=[("p", [(0, 0, 0)] * (10 * 16))], fg=[[1]]) == [], "with 10 lines the same block is fine"
    assert has(check(palettes=[("p", [(0, 0, 0)] * 17)]), "p has 17 colours", "whole lines of 16") and has(check(palettes=[("p", [])]), "0 colours")
    assert has(check(palettes=[("p", [(0, 0, 0)] * 16 * 4097)]), "4097 palette lines", "4096")
    assert check(palettes=[("p", [(0, 0, 0)] * 16 * 4096)]) == []
    # collision
    shapes = 3
    sized = lambda n: (bytes(16 * n), bytes(16 * n), bytes(n))
    assert check(collision=sized(shapes), col_index=[0, 2]) == []
    assert has(check(collision=sized(shapes), col_index=[0, 3]), "shape 3", "only 3 collision shapes")
    assert has(check(collision=(bytes(16), bytes(32), bytes(1))), "collision widths has 32 bytes", "1 collision shapes need 16")
    assert has(check(collision=(bytes(48), bytes(48), bytes(1))), "collision heights has 48 bytes")
    assert has(check(collision=(b"", b"", b"")), "no bytes")
    assert check(collision=sized(5000), col_index=[4999, 0]) == [], "5000 collision shapes are fine"
    # a lot of faults is reported with at most five lines, not a thousand
    found = check(blocks=[(wide.make_tile_word(9), 0, 0, 0)] * 1000, chunks=[(wide.make_cell(50),) * 64] * 1000)
    assert 1 <= len(found) <= 6, len(found)
    # and no upper limit: more of everything than a Mega Drive file can hold, all consistent
    tiles = [flat] * 5000
    blocks = [(wide.make_tile_word(4999, 39), 0, 0, 0)] * 3000
    chunks = [(wide.make_cell(2999),) * 64] * 4500
    layer = [[4499] * 100] * 100
    assert lvl.check_level_data(tiles, blocks, chunks, layer, layer, [4999] * 6000, palettes=[("p", [(0, 0, 0)] * (40 * 16))], collision=sized(5000), fgf=layer, bgb=layer) == []
    assert lvl.MAX_TILES == 2047 and lvl.MAX_BLOCKS == 1024 and lvl.MAX_CHUNKS == 2000, "the old limits stay as the names of what an ordinary file holds"
    print("OK  check_level_data: every kind of fault is named in plain words (missing tile / block / chunk / palette line / collision shape, ragged or empty layers, wrong palette or collision sizes), a palette line only counts for blocks that a layer draws, and 5000 tiles, 3000 blocks, 4500 chunks, 100 x 100 layers, 40 palette lines, 5000 shapes are fine")


# ------------------------------------------------------------------------------------------
# the animated sand
# ------------------------------------------------------------------------------------------
def check_the_chunks_with_animated_tiles_are_found_in_every_kind_of_level():
    d = classic_data()
    for label, data in (("ordinary", d), ("renumbered", inflate(d, seed=3))):
        with Scratch() as sb:
            write_level_wide(sb, data)
            level = sb.level()
            gfx = GfxCache(level, Palette(level.palette))
            assert gfx._anim_numbers, "Arid Valley has animated tiles (the sand)"
            gfx.set_animation(8)
            want = {cid for cid in range(len(level.chunks)) if any(wide.tile_number(w) in gfx._anim_numbers for w in level.tile_words_of_chunk(cid))}
            assert gfx._anim_chunks == want, (label, len(gfx._anim_chunks), len(want))
            assert gfx._anim_in_bg == any(c in want for row in level.bg for c in row)
            assert len(want) >= 3, "the test needs some sand chunks"
            if label == "ordinary":
                assert len(want) < 60, "Arid Valley has only a few sand chunks (%d)" % len(want)
    print("OK  the chunks that hold animated sand tiles are found the same way as looking at every tile of every chunk, in the ordinary and in the renumbered level")


def check_the_png_tool_reads_wide_levels():
    sys.path.insert(0, os.path.join(ROOT, "tools"))
    import render_level_png
    from PIL import ImageChops
    d = classic_data()
    with Scratch() as sb:
        write_level_wide(sb, inflate(d, seed=11))
        renumbered = sb.level()
    plain = render_level_png.render(original_level(), "bg")
    moved = render_level_png.render(renumbered, "bg")
    assert plain.size == moved.size == (512, 1024) and ImageChops.difference(plain, moved).getbbox() is None, "the same background picture"
    print("OK  tools/render_level_png.py draws the renumbered level (tile numbers above 2047, palette line 300+) exactly like the ordinary one")


# ------------------------------------------------------------------------------------------
CHECKS = [v for k, v in sorted(globals().items(), key=lambda kv: list(globals()).index(kv[0])) if k.startswith("check_") and callable(v)]


def main():
    wanted = sys.argv[1:]
    failed = 0
    for check in CHECKS:
        if wanted and not any(w in check.__name__ for w in wanted):
            continue
        try:
            check()
        except Exception:
            failed += 1
            print("FAILED  %s" % check.__name__)
            traceback.print_exc()
    if failed:
        print("%d check(s) FAILED" % failed)
        sys.exit(1)
    print("all wide-level checks passed")


if __name__ == "__main__":
    main()
