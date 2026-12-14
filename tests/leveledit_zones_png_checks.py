"""The level editor's ZONE BOX and the PNG EXPORT of a layer, driven in a real browser.       python tests/leveledit_zones_png_checks.py [filter]

The zone box: 24 zones listed in the order of levels.py, each one opens with ITS files, you cannot leave a zone that has unsaved edits, and a save goes
into the open zone only.

The PNG export (the "Save as PNG" button of the Level layout screen): the page offers a file, and the file is compared with a picture made by the GAME'S
side - tools/render_level_png.py's chunk pictures (the game's own tile, block and chunk code) put together with numpy - not with the page's code.  The
file is read with zlib only, one chunk row at a time, so even a picture of 300 million pixels can be checked.

Needs Playwright with its browser, Pillow and numpy.  Without them it says SKIPPED - the editor itself needs none of them.
"""
import hashlib
import os
import shutil
import struct
import sys
import tempfile
import traceback
import zlib

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "tools"))

try:
    import numpy as np
    from PIL import Image
except ImportError as exc:
    print("SKIPPED  %s - the zone box and the PNG export were not tested in a browser (the editor itself does not need it)." % exc)
    sys.exit(0)

import leveledit_browser_checks as lb  # noqa: E402     (Env, Browser ... it says SKIPPED itself when Playwright is missing)
import levels  # noqa: E402
import render_level_png as rp  # noqa: E402
from engine.level import Level, read_rings  # noqa: E402

PNG_SIGNATURE = b"\x89PNG\r\n\x1a\n"
DATA = os.path.join(ROOT, "data")


# ------------------------------------------------------------------------------------------
# the game's side: pictures of layers, and a PNG reader that needs nothing but zlib
# ------------------------------------------------------------------------------------------
def game_level(key="avz1"):
    return Level(DATA, levels.LEVELS[key])


def with_animation_picture(level, picture):
    """The level's tiles with the animated ones (the sand) replaced by picture `picture` of their animation - what the page shows by default."""
    script = level.tile_scripts[0]
    tiles = list(level.tiles)
    for i, tile in enumerate(script.pictures[picture]):
        tiles[script.first_tile + i] = tile
    level.tiles = tiles
    return level


def picture_of(level, grid, transparent):
    """The picture of a layer (a list of rows of chunk numbers) as a numpy array, drawn by the game's own chunk pictures.  A chunk number the level does
    not have stays empty."""
    h, w = len(grid), len(grid[0])
    out = np.zeros((h * 128, w * 128, 4), np.uint8)
    cache = {}
    for y, row in enumerate(grid):
        for x, n in enumerate(row):
            if n < len(level.chunks):
                out[y * 128:(y + 1) * 128, x * 128:(x + 1) * 128] = np.asarray(rp.chunk_image(level, n, cache))
    if transparent:
        return out
    rgb = out[..., :3].copy()
    rgb[out[..., 3] == 0] = level.palette[0]
    return rgb


def png_scanlines(path):
    """Reads a PNG with zlib only.  The first thing it yields is (width, height, colour type); then every scanline (without its filter byte, which has to be 0).
    Every chunk's CRC is checked, and the end of the file."""
    with open(path, "rb") as fh:
        assert fh.read(8) == PNG_SIGNATURE, "not a PNG"

        def read_chunk():
            length, kind = struct.unpack(">I4s", fh.read(8))
            data = fh.read(length)
            (crc,) = struct.unpack(">I", fh.read(4))
            assert zlib.crc32(kind + data) & 0xFFFFFFFF == crc, "the CRC of a %s chunk" % kind
            return kind, data
        kind, data = read_chunk()
        assert kind == b"IHDR"
        width, height, depth, colour, method, filtering, interlace = struct.unpack(">IIBBBBB", data)
        assert (depth, method, filtering, interlace) == (8, 0, 0, 0) and colour in (2, 6), (depth, colour, method, filtering, interlace)
        yield width, height, colour
        row_length = 1 + width * (4 if colour == 6 else 3)
        inflater = zlib.decompressobj()

        def pieces():                                  # what the IDAT chunks unpack to, piece by piece (a piece can hold many rows, or half of one)
            while True:
                kind, data = read_chunk()
                if kind == b"IEND":
                    break
                assert kind == b"IDAT", kind
                yield inflater.decompress(data)
            yield inflater.flush()
            assert inflater.eof, "the zlib stream is complete"
        pending, pos, rows = b"", 0, 0
        for piece in pieces():
            pending = pending[pos:] + piece
            pos = 0
            while len(pending) - pos >= row_length:
                assert pending[pos] == 0, "filter byte of row %d" % rows
                yield pending[pos + 1:pos + row_length]
                pos += row_length
                rows += 1
        assert len(pending) == pos and rows == height, "the stream ends after the last row: %d rows of %d, %d bytes left" % (rows, height, len(pending) - pos)
        assert fh.read() == b"", "nothing after IEND"


def compare_png_with(path, level, grid, transparent):
    """The file at `path` is the picture of `grid` - compared one row of chunks at a time."""
    h, w = len(grid), len(grid[0])
    bpp = 4 if transparent else 3
    cache, pictures = {}, {}

    def pixels(n):
        if n not in pictures:
            rgba = np.zeros((128, 128, 4), np.uint8) if n >= len(level.chunks) else np.asarray(rp.chunk_image(level, n, cache)).copy()
            if transparent:
                pictures[n] = rgba
            else:
                rgb = rgba[..., :3].copy()
                rgb[rgba[..., 3] == 0] = level.palette[0]
                pictures[n] = rgb
        return pictures[n]
    stream = png_scanlines(path)
    assert next(stream) == (w * 128, h * 128, 6 if transparent else 2)
    for cy in range(h):
        want = np.concatenate([pixels(n) for n in grid[cy]], axis=1).reshape(128, w * 128 * bpp)
        got = np.empty((128, w * 128 * bpp), np.uint8)
        for line in range(128):
            got[line] = np.frombuffer(next(stream), np.uint8)
        assert np.array_equal(got, want), "the picture differs in the row of chunks %d (y = %d ...)" % (cy, cy * 128)
    assert next(stream, None) is None
    return w * 128, h * 128


# ------------------------------------------------------------------------------------------
# page helpers
# ------------------------------------------------------------------------------------------
def export(env, folder, expect=None):
    """Clicks "Save as PNG", waits for the download, saves it into `folder`.  Returns (the name the browser was offered, the path).
    Every message the page shows meanwhile is kept in the page's `window.__toastLog` (see `toasts_shown`): the page takes a message away after 4 seconds,
    and comparing a picture of 61 million pixels takes longer than that on a slow computer."""
    page = env.page
    page.evaluate("""() => {
        window.__toastLog = [];
        if (window.__toastWatcher) window.__toastWatcher.disconnect();
        window.__toastWatcher = new MutationObserver((records) => {
            for (const r of records) for (const n of r.addedNodes) window.__toastLog.push(n.textContent);
        });
        window.__toastWatcher.observe(document.getElementById('toasts'), { childList: true });
    }""")
    with page.expect_download(timeout=600000) as info:
        page.click("#png-export")
    download = info.value
    path = os.path.join(folder, download.suggested_filename)
    download.save_as(path)
    if expect is not None:
        assert download.suggested_filename == expect, download.suggested_filename
    return download.suggested_filename, path


def toasts_shown(env):
    """Every message the page showed since the last `export` started (they are gone from the screen after 4 seconds)."""
    return env.page.evaluate("window.__toastLog")


def open_zone(env, key):
    page = env.page
    page.select_option("#zone-select", key)
    page.wait_for_function("(k) => window.__editor.app.ws.zone === k && window.__editor.app.gfx", arg=key)


def tree_digest(folder):
    """{relative path: sha1} of every file under `folder`."""
    out = {}
    for here, _dirs, names in os.walk(folder):
        for name in names:
            full = os.path.join(here, name)
            with open(full, "rb") as fh:
                out[os.path.relpath(full, folder)] = hashlib.sha1(fh.read()).hexdigest()
    return out


# ------------------------------------------------------------------------------------------
# the zone box
# ------------------------------------------------------------------------------------------
def check_the_zone_box_lists_the_24_zones_and_opens_each_one(browser):
    env = lb.Env(browser)
    try:
        page = env.open()
        options = page.evaluate("() => Array.from(document.querySelectorAll('#zone-select option')).map((o) => [o.value, o.text, o.selected])")
        assert [o[0] for o in options] == [z["key"] for z in levels.ZONES], "the order of levels.py"
        assert [o[2] for o in options] == [True] + [False] * 23, "the page opens zone 0"
        assert options[0][1] == "$00 avz - Arid Valley Zone" and options[10][1] == "$0A golf - Test Zone Golf" and options[23][1] == "$17 tango - Test Zone Tango", [o[1] for o in options]
        assert page.locator("#zone-select").is_enabled()
        # decimal numbers when the page is set to decimal
        page.select_option("#hex-select", "dec")
        assert page.evaluate("() => Array.from(document.querySelectorAll('#zone-select option')).map((o) => o.text)")[10] == "10 golf - Test Zone Golf"
        page.select_option("#hex-select", "hex")
        # every zone opens with ITS files: the game's own reading of the same level agrees with what the page holds
        for number, zone in enumerate(levels.ZONES):
            open_zone(env, zone["key"])
            got = lb.ev(page, "return [app.ws.zone, lv.gameKey, lv.layout.fgW, lv.layout.fgH, M.count.tiles(lv.tiles), M.count.chunks(lv.chunks), lv.rings ? M.count.rings(lv.rings) : -1, "
                              "document.querySelector('#zone-select').value, document.querySelector('#level-select').options.length];")
            game = Level(os.path.join(env.tmp, "data"), levels.LEVELS[zone["key"] + "1"])
            assert got[0] == zone["key"] and got[1] == zone["key"] + "1" and got[7] == zone["key"], got
            assert got[2:4] == [len(game.fg[0]), len(game.fg)], (zone["key"], got, len(game.fg[0]), len(game.fg))
            assert (got[4], got[5], got[6]) == (len(game.tiles), len(game.chunks), len(read_rings(game.rings_raw))), (zone["key"], "tiles, chunks and rings: page vs game", got)
            assert got[8] == (6 if zone["key"] == "avz" else 1), "the levels of the zone's S3KLVL.ini: Arid Valley has six sections, every other zone one: %s" % (got,)
            assert page.locator("#layer-w").input_value() == str(len(game.fg[0])) and page.locator("#layer-h").input_value() == str(len(game.fg))
        lb.no_errors(env)
    finally:
        env.close()
    print("OK  zone box: 24 zones in the order of levels.py with their numbers (hex or decimal); every one opens with its own layout, art and rings, the same as the game reads them")


def check_a_zone_with_unsaved_edits_cannot_be_left(browser):
    env = lb.Env(browser)
    try:
        page = env.open()
        open_zone(env, "alpha")
        lb.ev(page, "const ops = await import('/ops.js'); app.history.run('paint', (tx) => ops.setLayoutCell(tx, lv.layout, 'fg', 3, 0, 1));")
        assert lb.ev(page, "return app.ws.changed().length;") == 1
        page.select_option("#zone-select", "bravo")
        page.wait_for_timeout(300)
        assert lb.ev(page, "return app.ws.zone;") == "alpha" and page.locator("#zone-select").input_value() == "alpha", "still in alpha, and the box says so"
        assert "not saved" in page.locator("#toasts").inner_text() and "1 file" in page.locator("#toasts").inner_text()
        assert lb.ev(page, "return app.history.canUndo && lv.layout.fg[3];") == 1, "the edit is still there"
        page.locator("body").click(position={"x": 5, "y": 400})
        page.keyboard.press("Control+z")
        assert lb.ev(page, "return app.ws.changed().length;") == 0
        open_zone(env, "bravo")
        assert lb.ev(page, "return [app.ws.zone, lv.layout.fg[3]];") == ["bravo", 0], "bravo has its own layout: nothing of alpha's edit is in it"
        lb.no_errors(env)
    finally:
        env.close()
    print("OK  zone box: with an unsaved edit the page stays in the zone and says why; after the undo another zone opens, and shows its own layout")


def check_a_save_goes_into_the_open_zone_only(browser):
    env = lb.Env(browser)
    try:
        page = env.open()
        before = tree_digest(os.path.join(env.tmp, "data"))
        open_zone(env, "alpha")
        lb.ev(page, "const ops = await import('/ops.js'); app.history.run('paint', (tx) => { ops.setLayoutCell(tx, lv.layout, 'fg', 0, 0, 5); ops.setLayoutCell(tx, lv.layout, 'fg', 1, 0, 77); });")
        lb.save_everything(env)
        assert lb.saved_files(env) == ["alpha/Layout.bin"], lb.saved_files(env)
        alpha_saved = tree_digest(env.custom())
        root, custom = os.path.join(env.tmp, "data"), env.custom()

        def game(key):
            return Level(root, levels.LEVELS[key], custom_root=custom, key=key)
        assert game("alpha1").fg[0][:3] == [5, 77, 0] and game("alpha1").custom_used == ["data_custom/alpha/Layout.bin"]
        for other in ("bravo1", "sandbox1", "avz1", "scroll1", "tango1"):
            assert game(other).custom_used == [] and game(other).fg[0][:2] == levels_fg(other)[:2], other
        # the next zone: its own edit, its own file; alpha's file does not move
        open_zone(env, "bravo")
        assert lb.ev(page, "return lv.layout.fg[0];") == 0
        lb.ev(page, "const ops = await import('/ops.js'); app.history.run('paint', (tx) => ops.setLayoutCell(tx, lv.layout, 'fg', 0, 0, 7));")
        lb.save_everything(env)
        assert lb.saved_files(env) == ["alpha/Layout.bin", "bravo/Layout.bin"], lb.saved_files(env)
        assert tree_digest(env.custom())["alpha/Layout.bin".replace("/", os.sep)] == alpha_saved["alpha/Layout.bin".replace("/", os.sep)], "alpha's saved file was not touched by saving bravo"
        assert game("bravo1").fg[0][0] == 7 and game("alpha1").fg[0][:2] == [5, 77]
        # back in alpha the page reads alpha's SAVED copy
        open_zone(env, "alpha")
        assert lb.ev(page, "return [lv.layout.fg[0], lv.layout.fg[1], app.ws.changed().length];") == [5, 77, 0]
        assert tree_digest(os.path.join(env.tmp, "data")) == before, "nothing in data/ was changed"
        lb.no_errors(env)
    finally:
        env.close()
    print("OK  zone box: a save writes data_custom/<zone>/ of the open zone only (alpha, then bravo), the game reads each, the other zones stay as they were, data/ is untouched")


def levels_fg(key):
    return game_level(key).fg[0]


# ------------------------------------------------------------------------------------------
# the PNG export
# ------------------------------------------------------------------------------------------
def check_png_of_the_foreground_matches_the_games_own_picture(browser):
    env = lb.Env(browser)
    folder = tempfile.mkdtemp(prefix="png_export_")
    try:
        page = env.open()
        assert page.locator("#png-export").inner_text() == "Save the foreground layer as PNG"
        assert "19968 x 3072 pixels" in page.locator("#view-layout").inner_text()
        # 1. the placeholder art (what Tiles.bin holds), the backdrop colour where nothing is drawn: opened by Pillow, a real PNG decoder, too
        page.select_option("#anim-select", "-1")
        name, path = export(env, folder, expect="avz1_foreground.png")
        level = game_level("avz1")
        assert compare_png_with(path, level, level.fg, False) == (19968, 3072)
        with Image.open(path) as img:
            assert img.size == (19968, 3072) and img.mode == "RGB"
            assert np.array_equal(np.asarray(img), np.asarray(rp.render(level, "fg", 1).convert("RGB"))), "Pillow's decoding is the render_level_png picture"
        assert "avz1_foreground.png: 19968 x 3072 pixels" in page.locator("#png-status").inner_text()
        assert any("was saved as avz1_foreground.png" in text for text in toasts_shown(env)), toasts_shown(env)
        # 2. see-through: an alpha channel, nothing drawn where the palette colour is 0
        page.check("#png-see")
        name, path = export(env, folder)
        assert compare_png_with(path, level, level.fg, True) == (19968, 3072)
        with Image.open(path) as img:
            assert img.mode == "RGBA"
            alpha = np.asarray(img)[..., 3]
            assert 0.5 < (alpha == 0).mean() < 0.9 and (alpha == 255).any() and set(np.unique(alpha)) == {0, 255}
        # 3. the animated tiles show the picture chosen at the top of the page (the default is picture 1)
        page.uncheck("#png-see")
        page.select_option("#anim-select", "0")
        name, path = export(env, folder)
        animated = with_animation_picture(game_level("avz1"), 0)
        compare_png_with(path, animated, animated.fg, False)
        try:
            compare_png_with(path, level, level.fg, False)
            raise AssertionError("the sand of picture 1 differs from the placeholder art, so the files differ")
        except AssertionError as exc:
            assert "differs in the row of chunks" in str(exc), exc
        # 4. a flat zone: its own layout
        open_zone(env, "alpha")
        page.select_option("#anim-select", "-1")
        assert "8192 x 1024 pixels" in page.locator("#view-layout").inner_text()
        name, path = export(env, folder, expect="alpha1_foreground.png")
        flat = game_level("alpha1")
        assert compare_png_with(path, flat, flat.fg, False) == (8192, 1024)
        lb.no_errors(env)
    finally:
        env.close()
        shutil.rmtree(folder, ignore_errors=True)
    print("OK  PNG export: Arid Valley's whole foreground (19968 x 3072) is the game's picture pixel for pixel - opaque (Pillow opens it too), see-through, with the animated sand picture; a flat zone exports its own layout")


def check_png_shows_what_is_in_the_editor_not_what_was_saved(browser):
    env = lb.Env(browser)
    folder = tempfile.mkdtemp(prefix="png_export_")
    try:
        page = env.open()
        page.select_option("#anim-select", "-1")
        level = game_level("avz1")
        missing = len(level.chunks) + 40
        # unsaved edits: a chunk replaced, and a chunk number the level does not have (left empty)
        lb.ev(page, "const ops = await import('/ops.js'); app.history.run('edit', (tx) => { ops.setLayoutCell(tx, lv.layout, 'fg', 5, 5, 77); ops.setLayoutCell(tx, lv.layout, 'fg', 6, 5, %d); });" % missing)
        grid = [list(row) for row in level.fg]
        grid[5][5], grid[5][6] = 77, missing
        _name, path = export(env, folder)
        compare_png_with(path, level, grid, False)
        try:
            compare_png_with(path, level, level.fg, False)
            raise AssertionError("the unsaved edit must be in the picture")
        except AssertionError as exc:
            assert "differs in the row of chunks 5" in str(exc), exc
        assert lb.saved_files(env) == [], "exporting a picture saves no level file"
        # the background layer: its own button, its own file name
        page.get_by_role("button", name="Background", exact=True).click()
        assert page.locator("#png-export").inner_text() == "Save the background layer as PNG"
        name, path = export(env, folder, expect="avz1_background.png")
        compare_png_with(path, level, level.bg, False)
        # a layer the level does not have has no picture to save; one that was added does
        page.get_by_role("button", name="FGF (in front) - none", exact=True).click()
        assert not page.locator("#png-export").is_visible(), "no FGF layer: no button"
        lb.ev(page, "const ops = await import('/ops.js'); app.history.run('add', (tx) => { ops.addLayer(tx, lv.layout, 'fgf', 20, 4, 0); for (let i = 0; i < 20; i++) ops.setLayoutCell(tx, lv.layout, 'fgf', i, i % 4, (i * 11) % 300 + 1); });")
        page.wait_for_selector("#png-export", state="visible")
        assert page.locator("#png-export").inner_text() == "Save the FGF layer as PNG"
        name, path = export(env, folder, expect="avz1_fgf.png")
        compare_png_with(path, level, [[(x * 11) % 300 + 1 if x % 4 == y else 0 for x in range(20)] for y in range(4)], False)
        lb.no_errors(env)
    finally:
        env.close()
        shutil.rmtree(folder, ignore_errors=True)
    print("OK  PNG export: it is the picture in the editor (an unsaved edit is in it, a chunk the level does not have is left empty), saves no level file, and works for the background and an added FGF layer too")


def check_png_of_a_layer_wider_than_a_canvas_and_bigger_than_its_area(browser):
    env = lb.Env(browser)
    folder = tempfile.mkdtemp(prefix="png_export_")
    try:
        page = env.open()
        page.select_option("#anim-select", "-1")
        level = game_level("avz1")
        n = len(level.chunks)
        columns, rows = 256, 72                      # 32768 x 9216 = 302 million pixels: a canvas stops at 32767 across and at 268 million in all
        lb.ev(page, "const ops = await import('/ops.js'); const n = lv.chunks.w.length / 64;"
                    "app.history.run('big', (tx) => { ops.resizeLayer(tx, lv.layout, 'fg', %d, %d, 0, 0);"
                    " for (let y = 0; y < %d; y++) for (let x = 0; x < %d; x++) ops.setLayoutCell(tx, lv.layout, 'fg', x, y, (x * 7 + y * 13) %% n); });" % (columns, rows, rows, columns))
        name, path = export(env, folder)
        grid = [[(x * 7 + y * 13) % n for x in range(columns)] for y in range(rows)]
        assert compare_png_with(path, level, grid, False) == (32768, 9216)
        assert "32768 x 9216 pixels" in page.locator("#png-status").inner_text()
        lb.no_errors(env)
    finally:
        env.close()
        shutil.rmtree(folder, ignore_errors=True)
    print("OK  PNG export: a foreground of 256 x 72 chunks (32768 x 9216 = 302 million pixels - more than a browser canvas can hold) comes out as a valid PNG, equal to the game's picture in every row of chunks")


def main():
    pattern = sys.argv[1] if len(sys.argv) > 1 else ""
    checks = [(n, f) for n, f in sorted(globals().items(), key=lambda kv: getattr(kv[1], "__code__", None) and kv[1].__code__.co_firstlineno or 0)
              if n.startswith("check_") and pattern in n]
    failed = 0
    with lb.Browser() as b:
        for name, func in checks:
            try:
                func(b.browser)
            except Exception:
                failed += 1
                print("FAIL %s" % name)
                traceback.print_exc()
    print("\n%d checks run, %d failed" % (len(checks), failed))
    sys.exit(1 if failed else 0)


if __name__ == "__main__":
    main()
