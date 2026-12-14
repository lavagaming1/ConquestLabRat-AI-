"""Runs tests/leveledit_js_checks.mjs (the level editor page's own JavaScript: data model, drawing, undo / redo, edit operations,
collision shapes, picture import) and compares it with the game's Python code.        python tests/leveledit_js_checks.py

What is compared
  * every chunk of every art set of the hack is drawn by the page's renderer and by the game's own code (tools/render_level_png.py,
    engine/level.py): the pictures must be identical, pixel for pixel,
  * the page reads what the editor server sends (tools/level_editor.py) the way Python reads the files,
  * the page's problem finder says what engine/level.py check_level_data says,
  * a level edited with the page's own functions (new tile, block, chunk, layout cells, collision shape, palette colour ...) is sent
    through the real server save, loaded by the game's Level class, and drawn again by the game: the same picture the page drew,
  * the same for a WIDE level (more than 2047 tiles, 1024 blocks, 2000 chunks, palette lines, FGF and BGB, rings, layer settings ...):
    the page reads a wide level the way the game does, its words are the game's words, its "this needs a .wide file, because ..." is the
    server's, and what it saves is what the game loads.
Needs Node.js (only for this test - the editor itself needs nothing but Python and a web browser) and Pillow.
"""
import hashlib
import json
import os
import random
import shutil
import struct
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "tools"))

try:
    from PIL import Image  # noqa: F401
except ImportError:
    print("SKIPPED  Pillow is not installed - the page's drawing was not compared with the game's.")
    sys.exit(0)

import level_editor as le  # noqa: E402
import levels  # noqa: E402
import render_level_png  # noqa: E402
import wide_checks as wc  # noqa: E402     (its inflate() makes the "wide" level: every number moved far beyond the Mega Drive's)
from engine import kosinski, layers, wide  # noqa: E402
from engine import level as lvl  # noqa: E402
from engine.level import (Level, check_level_data, decode_tiles, read_blocks, read_chunks, read_layout,  # noqa: E402
                          read_rings)


def sha1(raw):
    return hashlib.sha1(raw).hexdigest()


def fresh_project(tmp, name):
    """A copy of data/ (and nothing else): a project folder the editor server can save into."""
    root = os.path.join(tmp, name)
    shutil.copytree(os.path.join(ROOT, "data"), os.path.join(root, "data"))
    return root


class Box:
    """Just enough of wide_checks.Scratch for wc.write_level_wide(): a project folder whose data_custom/ the wide files go into."""

    def __init__(self, root):
        self.custom = os.path.join(root, "data_custom")

    def put(self, name, raw):
        full = os.path.join(self.custom, *name.split("/"))
        os.makedirs(os.path.dirname(full), exist_ok=True)
        with open(full, "wb") as fh:
            fh.write(raw)


def files_under(folder):
    found = []
    for here, _dirs, names in os.walk(folder):
        found += [os.path.relpath(os.path.join(here, n), folder).replace(os.sep, "/") for n in names]
    return sorted(found)


def spec_of(entry):
    return dict(levels.LEVELS["avz1"], tiles=entry["tiles"], blocks=entry["blocks"], chunks=entry["chunks"],
                layout=entry["layout"], palette=entry["palette"], colind=entry["colind"])


def shape_bitmaps(heights, widths, shape):
    def hs(i):
        return heights[shape * 16 + i] - 256 if heights[shape * 16 + i] > 127 else heights[shape * 16 + i]

    def ws(i):
        return widths[shape * 16 + i] - 256 if widths[shape * 16 + i] > 127 else widths[shape * 16 + i]
    a = [[0] * 16 for _ in range(16)]
    for x in range(16):
        h = hs(x)
        for y in range(16):
            if (h > 0 and y >= 16 - h) or (h < 0 and y < -h):
                a[y][x] = 1
    b = [[0] * 16 for _ in range(16)]
    for y in range(16):
        w = ws(y)
        for x in range(16):
            if (w > 0 and x >= 16 - w) or (w < 0 and x < -w):
                b[y][x] = 1
    return a, b


def u32_of(rows):
    """Layout rows -> the bytes the page makes of the same grid (32 bit big endian numbers, row by row)."""
    return b"".join(struct.pack(">%dI" % len(r), *r) for r in rows)


# ------------------------------------------------------------------------------------------
# the numbers the page's wide code has to agree with (all worked out by engine/wide.py)
# ------------------------------------------------------------------------------------------
def word_cases():
    """Random tile words and chunk cells, up to the biggest ones there are: [number, line, flip x, flip y, priority, word] and
    [block, flip x, flip y, solid bits, word]."""
    rnd = random.Random(2026)
    tiles, cells = [], []
    for _ in range(3600):
        number = rnd.choice([rnd.randrange(2048), rnd.randrange(1 << 31), (1 << 31) - 1, 0, 2047, 2048, rnd.randrange(1 << 20)])
        line = rnd.choice([rnd.randrange(4), rnd.randrange(1 << 19), (1 << 19) - 1, 0, 3, 4, rnd.randrange(300)])
        fx, fy, pr = rnd.randrange(2), rnd.randrange(2), rnd.randrange(2)
        tiles.append([number, line, fx, fy, pr, wide.make_tile_word(number, line, fx, fy, pr)])
        block = rnd.choice([rnd.randrange(1024), rnd.randrange(1 << 26), (1 << 26) - 1, 1023, 1024, 0])
        cells.append([block, fx, fy, rnd.randrange(16), None])
        cells[-1][4] = wide.make_cell(*cells[-1][:4])
    biggest = [(1 << 31) - 1, (1 << 19) - 1, 1, 1, 1, wide.MAX_WORD]
    assert wide.make_tile_word(*biggest[:5]) == wide.MAX_WORD == (1 << 53) - 1
    tiles.append(biggest)
    cells.append([(1 << 26) - 1, 1, 1, 15, (1 << 32) - 1])
    assert wide.make_cell(*cells[-1][:4]) == (1 << 32) - 1
    return tiles, cells


def band_cases():
    """Lists of scroll bands, good and bad, with what the game's own check (engine/layers.py clean_bands) says: the page has to say the same."""
    good_one = {"height": 64, "scroll_x": 0.5}
    raws = [
        [], [{"height": 1}], [good_one], [{"height": 131072, "scroll_x": -64, "auto_x": 64}], [{"height": 5, "scroll_x": 0, "auto_x": -0.25}],
        [{"height": 64}] * 256, [{"height": 64}] * 257, [{"height": 10, "scroll_x": 2}, {"height": 20}, {"height": 30, "auto_x": 1}],
        {"height": 64}, "64", 5, None, [None], [[64]], [{}], [{"scroll_x": 1}], [{"height": 0}], [{"height": -5}], [{"height": 1.5}], [{"height": True}],
        [{"height": "64"}], [{"height": 131073}], [{"height": None}], [{"height": 5, "scroll_x": 64.5}], [{"height": 5, "scroll_x": -65}],
        [{"height": 5, "scroll_x": "1"}], [{"height": 5, "scroll_x": True}], [{"height": 5, "scroll_x": None}], [{"height": 5, "auto_x": -65}],
        [{"height": 5, "scrol_x": 1}], [{"height": 5, "scroll_y": 1}], [good_one, {"height": 0}], [{"height": 5}, None], [{"height": 5, "scroll_x": 1}, "x"],
    ]
    out = []
    for raw in raws:
        clean, why = layers.clean_bands(raw, "bands")
        out.append({"raw": raw, "ok": why is None, "clean": clean})
    assert any(c["ok"] for c in out) and any(not c["ok"] for c in out)
    return out


def layout_case(sizes, fgf=False, big_chunk=0):
    fgw, fgh, bgw, bgh = sizes
    rows = {"fg": [[0] * fgw for _ in range(fgh)], "bg": [[0] * bgw for _ in range(bgh)], "fgf": [[0, 0], [0, 0]] if fgf else None, "bgb": None}
    if big_chunk:
        rows["fg"][0][0] = big_chunk
    reasons = wide.layout_reasons(rows)
    if not fgf and not big_chunk:
        # the two Python rules (the writer of the ordinary file and wide.layout_reasons) must agree on what an ordinary file can hold
        try:
            lvl.write_layout(rows["fg"], rows["bg"])
            fits = True
        except ValueError:
            fits = False
        assert fits == (not reasons), (sizes, fits, reasons)
    return {"kind": "layout", "sizes": list(sizes), "fgf": fgf, "big_chunk": big_chunk, "reasons": reasons}


def wide_cases():
    """What engine/wide.py's *_reasons say about files on both sides of every border - the page's wideReasons say the same, in the same words."""
    cases = []
    for n in (1, 2, 721, 1024, 1279, 1280, 1281, 2046, 2047, 2048, 2049, 5000):
        cases.append({"kind": "tiles", "count": n, "reasons": wide.tiles_reasons([bytes(64)] * n)})
    for n in (1, 386, 1024, 1025):
        for word in (None, (2047, 3), (2047, 4), (2048, 0)):
            blocks = [(0, 0, 0, 0)] * n
            if word:
                blocks[0] = (0, 0, 0, wide.make_tile_word(word[0], word[1]))
            cases.append({"kind": "blocks", "count": n, "word": word, "reasons": wide.blocks_reasons(blocks)})
    for n in (1, 314, 2000, 2001):
        for word in (None, (1023,), (1024,)):
            chunks = [(0,) * 64] * n
            if word:
                chunks[0] = (0, 0, 0, 0, 0, wide.make_cell(word[0])) + (0,) * 58
            cases.append({"kind": "chunks", "count": n, "word": word, "reasons": wide.chunks_reasons(chunks)})
    for lines in (1, 3, 4, 5, 10, 304, 4096):
        for flat in ([], [36, 73, 109], [0, 0, 1], [255, 255, 254], [182, 146, 219, 0, 0, 37]):
            colours = [[0, 0, 0] for _ in range(lines * 16)]
            for i, v in enumerate(flat):
                colours[i // 3][i % 3] = v
            cases.append({"kind": "palette", "lines": lines, "colours": flat, "reasons": wide.palette_reasons([tuple(c) for c in colours])})
    for count, at, shape in ((1, 0, 0), (1, 1, 255), (1, 1, 256), (3, 4, 1000), (50, 99, 65535), (50, 0, (1 << 32) - 1), (50, 7, 0)):
        entries = [0] * (count * 2)
        entries[at] = shape
        cases.append({"kind": "colind", "count": count, "at": at, "shape": shape, "reasons": wide.colind_reasons(entries)})
    for shapes in (1, 255, 256, 257, 700, 4096):
        cases.append({"kind": "collision", "shapes": shapes, "reasons": wide.collision_reasons(bytes(shapes * 16), bytes(shapes * 16), bytes(shapes))})
    for sizes in ((156, 24, 100, 10), (1, 1, 1, 1), (3000, 1, 3000, 1), (1021, 32, 1, 1), (1022, 32, 1, 1), (1089, 30, 1, 1), (1090, 30, 1, 1),
                  (1, 1, 1021, 32), (1, 1, 1022, 32), (1, 1, 1100, 32), (500, 32, 500, 32), (2000, 1, 1, 1), (32760, 1, 1, 1), (32761, 1, 1, 1),
                  (4096, 2, 4096, 2), (10, 33, 5, 5), (10, 32, 5, 33), (10, 76, 5, 5), (65535, 1, 1, 1), (65536, 1, 1, 1)):
        cases.append(layout_case(sizes))
    cases.append(layout_case((10, 10, 5, 5), fgf=True))
    for big in (0, 65535, 65536, (1 << 32) - 1):
        cases.append(layout_case((10, 10, 5, 5), big_chunk=big))
    return cases


def wide_level_data():
    """Arid Valley with every number moved far beyond the Mega Drive's (tests/wide_checks.py inflate) and an FGF and a BGB layer."""
    classic = wc.classic_data()
    d = wc.inflate(classic, seed=7)
    n = len(classic["chunks"])
    d["layout"]["fgf"] = [[wc.chunk_map((x * 5 + y * 11 + 3) % n) for x in range(7)] for y in range(5)]
    d["layout"]["bgb"] = [[wc.chunk_map((x * 13 + y * 7 + 1) % n) for x in range(6)] for y in range(4)]
    return classic, d


def wide_expectations(classic, d):
    """What the page has to find in the wide zone (the files wc.write_level_wide puts into data_custom/)."""
    lay = d["layout"]
    return {
        "tiles": len(d["tiles"]), "blocks": len(d["blocks"]), "chunks": len(d["chunks"]), "palette_lines": len(d["palette"]) // 16,
        "shapes": len(d["angles"]),
        "layout": [len(lay["fg"][0]), len(lay["fg"]), len(lay["bg"][0]), len(lay["bg"]), len(lay["fgf"][0]), len(lay["fgf"]),
                   len(lay["bgb"][0]), len(lay["bgb"])],
        "fgf_sha1": sha1(u32_of(lay["fgf"])), "bgb_sha1": sha1(u32_of(lay["bgb"])),
        "blocks_sha1": sha1(b"".join(struct.pack(">Q", w) for b in d["blocks"] for w in b)),
        "chunks_sha1": sha1(b"".join(struct.pack(">I", w) for c in d["chunks"] for w in c)),
        # chunk c of the ordinary level is chunk chunk_map[c] of the wide one: the same picture
        "chunk_map": [wc.chunk_map(c) for c in range(len(classic["chunks"]))],
    }


def expected_numbers(zone_json, data, custom_root, classic, wide_data):
    """Everything the Node checks compare against, worked out with the game's own code."""
    exp = {"levels": [], "art_sets": [], "problem_cases": [], "angle_flips": []}
    seen = {}
    collision_raw = [open(os.path.join(data, p), "rb").read() for p in le.COLLISION_PATHS]
    parsed = {}
    for i, entry in enumerate(zone_json["levels"]):
        def raw(kind):
            return open(os.path.join(data, entry[kind]), "rb").read()
        tiles = decode_tiles(kosinski.decompress_moduled(raw("tiles")))
        blocks, chunks = read_blocks(raw("blocks")), read_chunks(raw("chunks"))
        fg, bg = read_layout(raw("layout"))
        colours = lvl.decode_file("palette", raw("palette"), False)
        parsed[i] = (tiles, blocks, chunks, fg, bg)
        rings = None
        if entry.get("rings"):
            pairs = read_rings(open(os.path.join(data, entry["rings"]), "rb").read())
            rings = {"count": len(pairs), "sha1": sha1(struct.pack(">%dH" % (len(pairs) * 2), *[v for xy in pairs for v in xy]))}
        exp["levels"].append({
            "name": entry["name"], "tiles": len(tiles), "blocks": len(blocks), "chunks": len(chunks),
            "layout": [len(fg[0]), len(fg), len(bg[0]), len(bg)],
            "fg_sha1": sha1(u32_of(fg)), "bg_sha1": sha1(u32_of(bg)),
            "palette_head": [list(c) for c in colours[:8]],
            "rings": rings,
        })
        key = (entry["tiles"], entry["blocks"], entry["chunks"], entry["palette"])
        if key not in seen:
            seen[key] = i
            lv = Level(data, spec_of(entry))
            cache = {}
            digests = []
            for c in range(len(chunks)):                                   # (the chunks the FILE holds: the game pads a layout that names more, the editor shows the file)
                digests.append(sha1(render_level_png.chunk_image(lv, c, cache).tobytes()))
            exp["art_sets"].append({"level": i, "digests": digests})
    assert exp["levels"][0]["rings"] is not None and exp["levels"][0]["rings"]["count"] > 100, "Act 1 has rings to edit"
    # what the game does with every chunk cell on each path, read the way engine/collision.py does (find_floor / find_wall):
    # block 0 never has collision; the cell's solid bit must be set (bit 12 / 13 = path 1 top / sides, bit 14 / 15 = path 2);
    # and the block's shape (the collision index, 2 bytes per block) must not be 0 (and not an empty shape).
    # '.' nothing   't' top only   's' sides + bottom only   'a' all around   'o' the block has a shape but the cell switches it off
    heights, widths = collision_raw[0], collision_raw[1]

    def empty_shape(shape):
        return not any(heights[shape * 16:shape * 16 + 16]) and not any(widths[shape * 16:shape * 16 + 16])
    exp["collision_kinds"] = []
    done = set()
    for i, entry in enumerate(zone_json["levels"]):
        key = (entry["blocks"], entry["chunks"], entry["colind"])
        if key in done:
            continue
        done.add(key)
        colind = open(os.path.join(data, entry["colind"]), "rb").read()
        kinds = []
        for path in (0, 1):                                    # the game's numbering: 0 = primary (path 1), 1 = secondary (path 2)
            top_bit, sides_bit = (0xC, 0xD) if path == 0 else (0xE, 0xF)
            for chunk in parsed[i][2]:
                for word in chunk:
                    block = word & 0x3FF
                    at = block * 2 + path
                    shape = colind[at] if at < len(colind) else 0
                    top, sides = (word >> top_bit) & 1, (word >> sides_bit) & 1
                    if block == 0 or shape == 0 or empty_shape(shape):
                        kinds.append(".")
                    elif top and sides:
                        kinds.append("a")
                    elif top:
                        kinds.append("t")
                    elif sides:
                        kinds.append("s")
                    else:
                        kinds.append("o")
        text = "".join(kinds)
        exp["collision_kinds"].append({"level": i, "sha1": sha1(text.encode()), "counts": {k: text.count(k) for k in ".tsao"}, "head": text[:64]})
    # which tiles / blocks / chunks nothing points at (by direct use, over every level that shares the files)
    used_tiles, used_blocks, used_chunks = {}, {}, {}
    pairs = set()
    for i, entry in enumerate(zone_json["levels"]):
        tiles, blocks, chunks, fg, bg = parsed[i]
        ut = used_tiles.setdefault(entry["tiles"], set())
        ub = used_blocks.setdefault(entry["blocks"], set())
        uc = used_chunks.setdefault(entry["chunks"], set())
        if (entry["tiles"], entry["blocks"]) not in pairs:
            pairs.add((entry["tiles"], entry["blocks"]))
            ut.update(w & 0x7FF for b in blocks for w in b)
        if (entry["blocks"], entry["chunks"]) not in pairs:
            pairs.add((entry["blocks"], entry["chunks"]))
            ub.update(w & 0x3FF for c in chunks for w in c)
        if (entry["chunks"], entry["layout"]) not in pairs:
            pairs.add((entry["chunks"], entry["layout"]))
            uc.update(c for row in fg + bg for c in row)
    e0 = zone_json["levels"][0]
    exp["levels"][0]["unused_tiles"] = len([t for t in range(len(parsed[0][0])) if t not in used_tiles[e0["tiles"]]])
    exp["levels"][0]["unused_blocks"] = len([b for b in range(len(parsed[0][1])) if b not in used_blocks[e0["blocks"]]])
    exp["levels"][0]["unused_chunks"] = len([c for c in range(len(parsed[0][2])) if c not in used_chunks[e0["chunks"]]])
    # collision files
    exp["collision"] = {"heights_sha1": sha1(collision_raw[0]), "widths_sha1": sha1(collision_raw[1]), "angles_sha1": sha1(collision_raw[2])}
    exp["disagreeing_shapes"] = [s for s in range(256) if shape_bitmaps(collision_raw[0], collision_raw[1], s)[0] != shape_bitmaps(collision_raw[0], collision_raw[1], s)[1]]
    # the angle of a block that is flipped (engine/collision.py _floor_block): x flip  ang = -ang,   y flip  ang = -(ang + $40) - $40
    exp["angle_flips"] = [[a, (-a) & 0xFF, (-(a + 0x40) - 0x40) & 0xFF] for a in range(256)]
    # what check_level_data says about one wrong number at a time (the same changes the Node side makes)
    tiles, blocks, chunks, fg, bg = parsed[0]
    ci = open(os.path.join(data, zone_json["levels"][0]["colind"]), "rb").read()
    pal = [(zone_json["levels"][0]["palette"], open(os.path.join(data, zone_json["levels"][0]["palette"]), "rb").read())]

    def problems(tiles=tiles, blocks=blocks, chunks=chunks, fg=fg, bg=bg, ci=ci):
        return check_level_data(tiles, blocks, chunks, fg, bg, ci, pal, collision_raw)
    b2 = list(blocks)
    b2[5] = (b2[5][0], len(tiles) + 3, b2[5][2], b2[5][3])
    c2 = list(chunks)
    c2[9] = tuple(c2[9][:17]) + (len(blocks) + 1,) + tuple(c2[9][18:])
    fg2 = [list(r) for r in fg]
    fg2[0][10] = len(chunks) + 5                               # (index 10 of the flat array = row 0, column 10: the foreground is 156 wide)
    bg2 = [list(r) for r in bg]
    bg2[0][3] = len(chunks)
    exp["problem_cases"] = [
        {"name": "tile", "want": problems(blocks=b2)},
        {"name": "block", "want": problems(chunks=c2)},
        {"name": "chunk", "want": problems(fg=fg2)},
        {"name": "bgchunk", "want": problems(bg=bg2)},
        {"name": "colind", "want": problems(ci=ci[:10])},
    ]
    assert all(len(case["want"]) == 1 for case in exp["problem_cases"]), exp["problem_cases"]
    # the wide words and the places where a file stops fitting an ordinary one
    exp["tile_words"], exp["cell_words"] = word_cases()
    exp["wide_cases"] = wide_cases()
    assert any(c["reasons"] for c in exp["wide_cases"]) and any(not c["reasons"] for c in exp["wide_cases"])
    # the numbers of the game the page copies
    exp["layer_defaults"] = layers.DEFAULTS
    exp["band_limits"] = {"max": layers.MAX_BANDS, "max_height": layers.BAND_MAX_HEIGHT, "keys": list(layers.BAND_KEYS)}
    exp["band_cases"] = band_cases()
    exp["setting_number_limit"] = layers.NUMBER_LIMIT
    exp["layer_names"] = list(wide.LAYER_NAMES)
    exp["genesis_levels"] = sorted(wide._GENESIS_LEVELS)
    exp["layer_settings"] = layers.load_settings(levels.LEVELS["avz1"], "avz1", custom_root)[0]
    exp["wide_level"] = wide_expectations(classic, wide_data)
    return exp


# ------------------------------------------------------------------------------------------
# what the game does with the edited levels
# ------------------------------------------------------------------------------------------
def verify_saved_level(tmp, edited, expected):
    """The page's edited level goes through the real server save and into the game."""
    root = fresh_project(tmp, "saved")
    proj = le.Project(root)
    result = le.save(proj, edited["payload"])
    saved = set(result["saved"])
    want = {"data_custom/avz/Tiles.bin", "data_custom/avz/Blocks.unc", "data_custom/avz/Chunks.unc", "data_custom/avz/Layout.bin",
            "data_custom/avz/IndexesSKAct1.bin", "data_custom/avz/Palette.bin", "data_custom/collision/Collision array 1.bin",
            "data_custom/collision/Collision array 2.bin", "data_custom/collision/Curve and resistance mapping.bin"}
    assert saved == want, sorted(saved ^ want)
    assert result["wide"] == {}, "this edit stays inside what ordinary files can hold, so no wide file is made: %s" % result["wide"]
    data = os.path.join(root, "data")
    custom = os.path.join(root, "data_custom")
    original = Level(data, levels.LEVELS["avz1"])
    lv = Level(data, levels.LEVELS["avz1"], custom_root=custom)
    assert not lv.problems, lv.problems
    assert len(lv.custom_used) == 9, lv.custom_used
    tile, block, chunk = edited["tile"], edited["block"], edited["chunk"]
    assert len(lv.tiles) == len(original.tiles) + 1 and len(lv.blocks) == len(original.blocks) + 1 and len(lv.chunks) == len(original.chunks) + 1
    assert lv.tiles[tile] == bytes((5 if i % 8 == i >> 3 else 0) for i in range(64))
    assert lv.blocks[block][0] == (1 << 13) | tile and lv.blocks[block][3] == (1 << 15) | (3 << 13) | (1 << 12) | (1 << 11) | tile
    assert lv.col_index[block * 2] == 2 and lv.col_index[block * 2 + 1] == 5
    assert lv.chunks[chunk][5] == (5 << 12) | (0 << 11) | (1 << 10) | block, hex(lv.chunks[chunk][5])
    assert lv.fg[0][0] == chunk and lv.bg[1][1] == chunk and len(lv.bg[0]) == len(original.bg[0]) + 1
    assert lv.tiles[100][2 * 8 + 2] == 11
    assert lv.palette[20] == (255, 109, 36), lv.palette[20]
    assert lv.col_heights[247 * 16 + 5] == 6 and lv.col_widths[247 * 16 + 15] == 16 and lv.angles[247] == 0xE0
    # the editor's picture of the new chunk is the game's picture of it
    cache = {}
    assert sha1(render_level_png.chunk_image(lv, chunk, cache).tobytes()) == edited["digest"], "the game draws the new chunk differently"
    for c, digest in zip((3, 20, 100), edited["edited_digests"]):
        assert sha1(render_level_png.chunk_image(lv, c, cache).tobytes()) == digest, "chunk %d" % c
    # the other levels of the zone still work (they share the art)
    zone = proj.zone("avz")
    for entry in zone.levels:
        assert entry["key"] in ("avz:3", "avz:4", "avz:5") or not zone.problems_of(entry, {}), (entry["name"], zone.problems_of(entry, {}))
    # data/ itself was never touched
    for name in os.listdir(os.path.join(ROOT, "data", "avz")):
        assert open(os.path.join(ROOT, "data", "avz", name), "rb").read() == open(os.path.join(data, "avz", name), "rb").read(), name
    return len(saved)


def verify_wide_edit(tmp, edited, classic):
    """The page's WIDE edit goes through the real server: the dry run says what the page says and writes nothing, the real save writes
    ordinary and .wide files, and the game loads them and draws the same picture."""
    root = fresh_project(tmp, "wide_saved")
    proj = le.Project(root)
    custom = os.path.join(root, "data_custom")
    # (a new block grows the collision index of EVERY level that shares the block file: so more than one colind file changes)
    assert set(edited["changed"]) == {"blocks", "chunks", "collision", "colind", "layout", "palette", "rings", "settings", "tiles"}, edited["changed"]
    # --- the dry run (the Save window asks this before it saves): the same answer as the page, and nothing is written
    dry = le.save(proj, edited["payload"], dry_run=True)
    assert dry["dry_run"] is True
    assert files_under(custom) == [], "a dry run must not write anything: %s" % files_under(custom)
    server = {}
    for path, why in dry["wide"].items():
        if path in le.COLLISION_PATHS:                          # (the three collision files are saved together: one reason for all of them)
            assert why == dry["wide"][le.COLLISION_PATHS[0]], path
            server["collision"] = why
        else:
            server[path] = why
    assert server == edited["reasons"], "the page and the server disagree about which files need .wide:\n  server %s\n  page   %s" % (server, edited["reasons"])
    zone = proj.zone("avz")
    kind_of = {path: kind for kind in ("tiles", "blocks", "chunks", "layout", "palette", "colind") for path in zone.paths(kind)}
    assert {kind_of.get(path, path) for path in server} == {"tiles", "blocks", "chunks", "layout", "palette", "colind", "collision"} and all(server.values()), \
        server                                                  # every kind of file has to be wide for this edit, and every one says why
    assert [p for p in dry["saved"] if p.endswith(".wide")] and "data_custom/layers.json" in dry["saved"], dry["saved"]
    rings_path = [p for p in dry["saved"] if "Rings" in p]
    assert len(rings_path) == 1 and not rings_path[0].endswith(".wide"), "the rings stay an ordinary file: %s" % dry["saved"]
    # --- the real save
    result = le.save(proj, edited["payload"])
    assert result["saved"] == dry["saved"] and result["wide"] == dry["wide"] and "dry_run" not in result
    # (tiles blocks chunks layout palette + 3 collision + the collision index files that need it: the other act's index only got more blocks
    # with shape 0, which an ordinary file holds fine)
    wide_colinds = [p for p in server if kind_of.get(p) == "colind"]
    assert len(wide_colinds) >= 1 and len(wide_colinds) < len(zone.paths("colind")), (wide_colinds, zone.paths("colind"))
    assert sorted(p for p in result["saved"] if p.endswith(".wide")) == sorted(
        "data_custom/" + p + ".wide" for p in [*(p for p in server if p != "collision"), *le.COLLISION_PATHS]), result["saved"]
    data = os.path.join(root, "data")
    lv = Level(data, levels.LEVELS["avz1"], custom_root=custom, key="avz1")
    assert not lv.problems, lv.problems
    assert len(lv.custom_used) == 5 + 1 + 3 + 1, lv.custom_used     # this level's wide files (tiles blocks chunks layout palette colind + 3 collision) and the rings
    n = edited["counts"]
    assert (len(lv.tiles), len(lv.blocks), len(lv.chunks), len(lv.palette) // 16, len(lv.angles)) == \
        (n["tiles"], n["blocks"], n["chunks"], n["lines"], n["shapes"]), "the game loads a different number of things than the page made"
    assert n["tiles"] > 2047 and n["blocks"] > 1024 and n["chunks"] > 2000 and n["lines"] == 10 and n["shapes"] == 356
    lay = edited["layout"]
    assert (len(lv.fg[0]), len(lv.fg), len(lv.fgf[0]), len(lv.fgf), len(lv.bgb[0]), len(lv.bgb)) == \
        (lay["fgW"], lay["fgH"], lay["fgfW"], lay["fgfH"], lay["bgbW"], lay["bgbH"])
    assert lay["fgH"] == len(classic["layout"]["fg"]) + 40 > 32
    tile, block, chunk, shape = edited["tile"], edited["block"], edited["chunk"], edited["shape"]
    last = edited["lastTile"]
    assert bytes(lv.tiles[tile]) == bytes((6 if i % 8 == i >> 3 else 0) for i in range(64))
    assert lv.blocks[block] == (wide.make_tile_word(last - 699, 7, 0, 0, 1), wide.make_tile_word(tile, 9, 1, 0),
                                wide.make_tile_word(last, 5, 0, 1), wide.make_tile_word(tile, 8, 1, 1)), lv.blocks[block]
    for i in range(64):
        assert lv.chunks[chunk][i] == wide.make_cell(block - (i % 5), i & 1, (i >> 1) & 1, i % 16), i
    assert lv.col_index[block * 2] == shape and lv.col_index[block * 2 + 1] == 5
    assert lv.col_heights[shape * 16 + 5] == 6 and lv.col_widths[shape * 16 + 15] == 16 and lv.angles[shape] == 0xE0
    assert lv.palette[7 * 16 + 5] == (201, 17, 99) and lv.palette[9 * 16 + 3] == (10, 250, 40)
    assert edited["firstNewLine"] == 4
    line2 = list(lv.palette[2 * 16:3 * 16])
    for new in range(4, 10):                                     # the six new lines were copies of line 2 ... before two colours were changed
        want = list(line2)
        if new == 7:
            want[5] = (201, 17, 99)
        if new == 9:
            want[3] = (10, 250, 40)
        assert lv.palette[new * 16:(new + 1) * 16] == want, new
    assert lv.fg[0][0] == chunk and lv.bg[1][1] == chunk and lv.fgf[2][1] == chunk and lv.bgb[0][3] == chunk
    assert lv.fgf[0][0] == 0 and lv.bgb[1][1] == 1, "new cells of a new layer have the chunk it was added with"
    # the rings: the page's list, sorted by x like the game's ring manager wants it
    flat = edited["rings"]
    pairs = [(flat[i], flat[i + 1]) for i in range(0, len(flat), 2)]
    assert read_rings(lv.rings_raw) == sorted(pairs, key=lambda r: r[0]), "the rings"
    assert (1234, 567) in pairs and len(pairs) == expected_ring_count(classic)
    # the layer settings reached data_custom/layers.json and the game reads them
    with open(os.path.join(custom, "layers.json"), encoding="utf-8") as fh:
        assert list(json.load(fh)) == ["avz1"]
    for name in ("fgf", "bgb"):
        for key, value in edited["settings"][name].items():
            assert lv.layer_settings[name][key] == value, (name, key, lv.layer_settings[name][key], value)
    assert lv.layer_settings["fgf"]["enabled"] and lv.layer_settings["fgf"]["scroll_x"] == 1.5 and lv.layer_settings["fgf"]["opacity"] == 128
    assert lv.layer_settings["bgb"]["enabled"] and lv.layer_settings["bgb"]["repeat_x"]
    # the page's picture of the new chunk (and three old ones) is the game's picture
    cache = {}
    assert sha1(render_level_png.chunk_image(lv, chunk, cache).tobytes()) == edited["digest"], "the game draws the new wide chunk differently"
    for c, digest in zip((3, 20, 100), edited["old_digests"]):
        assert sha1(render_level_png.chunk_image(lv, c, cache).tobytes()) == digest, "chunk %d" % c
    # the editor can open what it saved, and the other levels of the zone still work
    again = proj.zone("avz").describe()
    for kind in ("tiles", "blocks", "chunks", "layout", "palette", "colind"):
        entry = again["resources"][kind][levels.LEVELS["avz1"][kind]]
        assert entry["wide"] and entry["source"] == "custom", (kind, entry["wide"], entry["source"])
    assert again["resources"]["collision"]["wide"]
    assert again["levels"][0]["layers_custom"] and again["levels"][0]["layer_settings"]["fgf"]["scroll_x"] == 1.5
    zone = proj.zone("avz")
    for entry in zone.levels:
        assert entry["key"] in ("avz:3", "avz:4", "avz:5") or not zone.problems_of(entry, {}), (entry["name"], zone.problems_of(entry, {}))
    # data/ itself was never touched
    for name in os.listdir(os.path.join(ROOT, "data", "avz")):
        assert open(os.path.join(ROOT, "data", "avz", name), "rb").read() == open(os.path.join(data, "avz", name), "rb").read(), name
    return len(result["saved"])


def expected_ring_count(classic):
    """The page added one ring and took one away: the same number of rings as Act 1's Rings.bin has."""
    spec = levels.LEVELS["avz1"]
    return len(read_rings(open(os.path.join(ROOT, "data", spec["rings"]), "rb").read()))


def main():
    node = shutil.which("node")
    if node is None:
        print("SKIPPED  Node.js is not installed, so the editor page's JavaScript was not checked (the editor itself does not need Node).")
        return 0
    with tempfile.TemporaryDirectory() as tmp:
        root = fresh_project(tmp, "clean")
        zone_json = le.Project(root).zone("avz").describe()
        classic, wide_data = wide_level_data()
        wide_root = fresh_project(tmp, "wide")
        wc.write_level_wide(Box(wide_root), wide_data)
        wide_zone_json = le.Project(wide_root).zone("avz").describe()
        names = ("zone.json", "expected.json", "edited.json", "wide_zone.json", "wide_edited.json")
        zone_file, expected_file, out_file, wide_zone_file, wide_out_file = (os.path.join(tmp, n) for n in names)
        for path, obj in ((zone_file, zone_json), (wide_zone_file, wide_zone_json)):
            with open(path, "w") as fh:
                json.dump(obj, fh)
        expected = expected_numbers(zone_json, os.path.join(root, "data"), os.path.join(root, "data_custom"), classic, wide_data)
        with open(expected_file, "w") as fh:
            json.dump(expected, fh)
        done = subprocess.run([node, os.path.join(HERE, "leveledit_js_checks.mjs"), zone_file, expected_file, out_file, wide_zone_file, wide_out_file],
                              capture_output=True, text=True)
        sys.stdout.write(done.stdout)
        sys.stderr.write(done.stderr)
        if done.returncode != 0:
            print("FAIL the JavaScript checks")
            return 1
        with open(out_file) as fh:
            edited = json.load(fh)
        with open(wide_out_file) as fh:
            wide_edited = json.load(fh)
        files = verify_saved_level(tmp, edited, expected)
        wide_files = verify_wide_edit(tmp, wide_edited, classic)
    print("OK  a level edited with the page's own functions was saved by the real server (%d files), loaded by the game's Level and drawn "
          "again by the game: the page's picture of the new chunk is the game's picture" % files)
    print("OK  a WIDE level edited with the page's own functions (%d tiles, %d blocks, %d chunks, %d palette lines, %d shapes, FGF + BGB, rings, "
          "layer settings): the page and the server agree on which files need .wide and why, a dry run writes nothing, the real save "
          "wrote %d files, and the game loads them and draws the same picture"
          % (wide_edited["counts"]["tiles"], wide_edited["counts"]["blocks"], wide_edited["counts"]["chunks"], wide_edited["counts"]["lines"],
             wide_edited["counts"]["shapes"], wide_files))
    return 0


if __name__ == "__main__":
    sys.exit(main())
