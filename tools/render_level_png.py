"""Draws a whole act into one PNG, so you can check the level data with your own eyes.

    python tools/render_level_png.py                # writes level_avz1.png (the foreground)
    python tools/render_level_png.py bg             # writes level_avz1_bg.png (the background)
    python tools/render_level_png.py fg 2           # half size (the full level is 19968 px wide)

Needs Pillow (pip install Pillow).  This tool is only for checking - the game itself does
not use it.
"""
import os
import sys

from PIL import Image

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
from engine.level import Level, tile_pixels  # noqa: E402
from engine.wide import tile_number  # noqa: E402
import levels  # noqa: E402


def chunk_image(level, chunk_id, cache):
    """One 128x128 RGBA picture of a chunk (transparent where the palette index is 0)."""
    if chunk_id in cache:
        return cache[chunk_id]
    rgba = bytearray(128 * 128 * 4)
    words = level.tile_words_of_chunk(chunk_id)
    pal = level.palette
    for ty in range(16):
        for tx in range(16):
            word = words[ty * 16 + tx]
            number = tile_number(word)                      # (a "wide" level has more than 2047 tiles)
            tile = level.tiles[number] if number < len(level.tiles) else bytes(64)
            idx = tile_pixels(tile, word)
            for y in range(8):
                row = (ty * 8 + y) * 128 + tx * 8
                for x in range(8):
                    i = idx[y * 8 + x]
                    o = (row + x) * 4
                    if i:
                        r, g, b = pal[i] if i < len(pal) else (255, 0, 255)       # a colour the palette does not have: magenta
                        rgba[o] = r
                        rgba[o + 1] = g
                        rgba[o + 2] = b
                        rgba[o + 3] = 255
    img = Image.frombytes("RGBA", (128, 128), bytes(rgba))
    cache[chunk_id] = img
    return img


def render(level, layer, scale=1):
    grid = level.fg if layer == "fg" else level.bg
    h, w = len(grid), len(grid[0])
    backdrop = level.palette[0]
    big = Image.new("RGBA", (w * 128, h * 128), backdrop + (255,))
    cache = {}
    for y, row in enumerate(grid):
        for x, cid in enumerate(row):
            big.alpha_composite(chunk_image(level, cid, cache), (x * 128, y * 128))
    if scale > 1:
        big = big.resize((big.width // scale, big.height // scale), Image.LANCZOS)
    return big.convert("RGB")


if __name__ == "__main__":
    layer = sys.argv[1] if len(sys.argv) > 1 else "fg"
    scale = int(sys.argv[2]) if len(sys.argv) > 2 else 1
    os.chdir(os.path.join(HERE, ".."))
    lv = Level(levels.DATA_ROOT, levels.LEVELS["avz1"])
    out = "level_avz1%s.png" % ("" if layer == "fg" else "_" + layer)
    render(lv, layer, scale).save(out)
    print("wrote", out)
