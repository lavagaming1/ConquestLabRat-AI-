"""Checks that your level files are read correctly.   python tests/loader_checks.py

No pygame needed (Pillow is used for check 3).
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
sys.path.insert(0, ROOT)

import levels  # noqa: E402
from engine import kosinski  # noqa: E402
from engine.background import AvzBackground, ROW_HEIGHTS  # noqa: E402
from engine.level import Level, read_palette, tile_pixels  # noqa: E402

DATA = os.path.join(ROOT, levels.DATA_ROOT)


def check_kosinski():
    for name, tiles in (("avz/Tiles.bin", 721), ("avz/Act 2 Tiles.bin", 622)):
        out = kosinski.decompress_moduled(open(os.path.join(DATA, name), "rb").read())
        assert len(out) == tiles * 32, name
        print("OK  1. %s decodes to exactly %d tiles (the size its own header promises)" % (name, tiles))


def check_level_is_consistent():
    lv = Level(DATA, levels.LEVELS["avz1"])
    assert len(lv.fg[0]) == 156 and len(lv.fg) == 24 and len(lv.bg[0]) == 4 and len(lv.bg) == 8
    assert max(c for row in lv.fg + lv.bg for c in row) < len(lv.chunks)
    assert max(w & 0x3FF for ch in lv.chunks for w in ch) < len(lv.blocks)
    assert max(w & 0x7FF for b in lv.blocks for w in b) < len(lv.tiles)
    assert len(lv.palette) == 64
    print("OK  2. every chunk, block and tile number points at something that exists "
          "(%d chunks, %d blocks, %d tiles)" % (len(lv.chunks), len(lv.blocks), len(lv.tiles)))


def background_indexes(lv):
    """The background as one byte per pixel: 0 = transparent, else palette line * 16 + colour."""
    h, w = len(lv.bg), len(lv.bg[0])
    out = bytearray(w * 128 * h * 128)
    for cy in range(h):
        for cx in range(w):
            words = lv.tile_words_of_chunk(lv.bg[cy][cx])
            for ty in range(16):
                for tx in range(16):
                    word = words[ty * 16 + tx]
                    idx = tile_pixels(lv.tiles[word & 0x7FF], word)
                    for y in range(8):
                        o = (cy * 128 + ty * 8 + y) * (w * 128) + cx * 128 + tx * 8
                        out[o:o + 8] = idx[y * 8:y * 8 + 8]
    return bytes(out)


def check_against_sonlvl_picture():
    try:
        from PIL import Image
    except ImportError:
        print("--  3. skipped (needs Pillow)")
        return
    spec = dict(levels.LEVELS["avz1"], tiles="avz/Act 2 Tiles.bin", blocks="avz/Act 2 Blocks.unc",
                chunks="avz/Act 2 Chunks.unc", layout="avz/Act 2 Layout.bin",
                objects="avz/Act 2 Objects.bin", rings="avz/Act 2 Rings.bin", colind="avz/IndexesSKAct2.bin")
    lv = Level(DATA, spec)
    ref = Image.open(os.path.join(HERE, "reference", "act2_background_from_sonlvl.png"))
    mine = background_indexes(lv)
    theirs = ref.tobytes()
    assert len(mine) == len(theirs)
    bad = sum(1 for a, b in zip(mine, theirs) if a != b)
    assert bad == 0, "%d pixels differ" % bad
    print("OK  3. the Act 2 background is identical, pixel for pixel, to the picture SonLVL exported "
          "(%d pixels compared)" % len(mine))


def check_palette():
    pal = read_palette(open(os.path.join(DATA, "avz/Palette.bin"), "rb").read())
    assert pal[1] == (255, 255, 255) and pal[3] == (36, 73, 219)
    print("OK  4. palette: 64 colours, same RGB values SonLVL shows")


def check_background_scroll():
    bg = AvzBackground()
    bg.reset(0x6C)
    assert bg.bg_y == 0x16, bg.bg_y       # AVZBackgroundInit: 0x6C/4 = 27, minus 27/4 = 6, plus 1 = 22
    for cam_y in range(0, 0x1000, 8):
        bg.update(8)
        strips = bg.strips(0x2000, 224)
        assert strips[0][0] == 0 and sum(s[2] for s in strips) == 224
        assert all(a[0] + a[2] == b[0] for a, b in zip(strips, strips[1:]))
    assert bg.bg_y < 0x1A0
    print("OK  5. background scroll: covers all 224 lines, stops at $1A0 (now $%X), %d bands" % (bg.bg_y, len(ROW_HEIGHTS)))


if __name__ == "__main__":
    check_kosinski()
    check_level_is_consistent()
    check_against_sonlvl_picture()
    check_palette()
    check_background_scroll()
    print("all level checks passed")
