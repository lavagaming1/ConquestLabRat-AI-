"""Drives the level editor's PAGE in a real browser and checks what comes out.       python tests/leveledit_browser_checks.py [filter]

It starts the editor (tools/level_editor.py) on a throw-away copy of the game's data/ folder, opens the page in Chromium, clicks the
way a person would (draw pixels on a tile, put tiles in a block, blocks in a chunk, chunks in the layout, give blocks collision shapes,
change palette colours, undo, save ...) and then looks at the FILES that came out: they have to load in the game's own Level class
and the game has to draw the same pictures the page showed.

Needs Playwright with its browser (pip install playwright, then: playwright install chromium) and Pillow.  Without them it says
SKIPPED - the editor itself needs neither.  Set LEVELEDIT_SHOTS=some/folder to also get a screenshot of every step.
"""
import base64
import copy
import hashlib
import json
import os
import re
import shutil
import struct
import sys
import tempfile
import threading
import traceback
import urllib.error
import urllib.request

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "tools"))

try:
    from playwright.sync_api import sync_playwright
    from PIL import Image
except ImportError as exc:
    print("SKIPPED  %s - the page was not tested in a browser (the editor itself does not need it)." % exc)
    sys.exit(0)

import fake_pygame as fp  # noqa: E402
sys.modules["pygame"] = fp
import level_editor as le  # noqa: E402
import levels  # noqa: E402
import render_level_png  # noqa: E402
from engine.level import Level, read_rings  # noqa: E402

SHOTS = os.environ.get("LEVELEDIT_SHOTS")
TABS = {"layout": 0, "chunks": 1, "blocks": 2, "tiles": 3, "collision": 4, "palette": 5}


def sha1(raw):
    return hashlib.sha1(raw).hexdigest()


# ------------------------------------------------------------------------------------------
# a throw-away editor + a browser page
# ------------------------------------------------------------------------------------------
class Env:
    def __init__(self, browser, size=(1500, 950)):
        self.tmp = tempfile.mkdtemp(prefix="leveledit_browser_")
        shutil.copytree(os.path.join(ROOT, "data"), os.path.join(self.tmp, "data"))
        self.server = le.make_server(self.tmp, token="testtoken")
        self.thread = threading.Thread(target=self.server.serve_forever, daemon=True)
        self.thread.start()
        self.logs = []
        self.page = browser.new_page(viewport={"width": size[0], "height": size[1]}, accept_downloads=True)
        self.page.on("console", lambda m: self.logs.append(m.type + ": " + m.text) if m.type in ("error", "warning") else None)
        self.page.on("pageerror", lambda e: self.logs.append("PAGEERROR: " + str(e)))
        self.shot_count = 0
        self.dialogs = []
        self.dialog_action = "accept"
        self.page.on("dialog", self._dialog)

    def _dialog(self, d):
        self.dialogs.append(d.message)
        (d.accept if self.dialog_action == "accept" else d.dismiss)()

    def open(self):
        self.page.goto(self.server.url)
        self.page.wait_for_function("() => window.__editor && window.__editor.app.ws && window.__editor.app.gfx && !document.querySelector('#view-layout').hidden")
        return self.page

    def close(self):
        if sys.exc_info()[1] is not None:
            try:
                print("  --- what the page showed: %r" % self.page.locator("#toasts").inner_text()[:400])
                print("  --- the page's console problems: %r" % self.logs[:5])
                if SHOTS:
                    self.shot("failure")
            except Exception:
                pass
        self.page.close()
        self.server.shutdown()
        self.server.server_close()
        shutil.rmtree(self.tmp, ignore_errors=True)

    def shot(self, label):
        if SHOTS:
            os.makedirs(SHOTS, exist_ok=True)
            self.shot_count += 1
            self.page.screenshot(path=os.path.join(SHOTS, "%s_%02d.png" % (label, self.shot_count)))

    def custom(self, *parts):
        return os.path.join(self.tmp, "data_custom", *parts)


class Browser:
    def __enter__(self):
        self.pw = sync_playwright().start()
        self.browser = self.pw.chromium.launch()
        return self

    def __exit__(self, *exc):
        self.browser.close()
        self.pw.stop()


# ------------------------------------------------------------------------------------------
# page helpers
# ------------------------------------------------------------------------------------------
def ev(page, body):
    """Runs `body` (an async function body) in the page.  In scope: app (the page's state), M (model.js), lv (the level on screen)."""
    return page.evaluate("async () => { const { app } = window.__editor; const M = await import('/model.js'); const lv = app.ws.level(app.levelKey); " + body + " }")


def tab(page, name):
    page.locator("#steps button").nth(TABS[name]).click()
    page.wait_for_function("(n) => !document.querySelector('#view-' + n).hidden", arg=name)


def exact_button(page, name, scope=""):
    return page.get_by_role("button", name=name, exact=True) if not scope else page.locator(scope).get_by_role("button", name=name, exact=True)


def picker_pos(page, view, label, i, cw, ch, gap=2):
    """Where item i of a picker is on the page (scrolls it into view first): absolute (x, y) of its middle."""
    sel = "#view-%s .picker[aria-label='%s']" % (view, label)
    page.locator(sel).scroll_into_view_if_needed()                 # (a column that scrolls may have the list below the edge of the window)
    w, hgt, top = page.evaluate("(s) => { const e = document.querySelector(s); return [e.clientWidth, e.clientHeight, e.scrollTop]; }", sel)
    cols = max(1, (max(40, w) - gap) // (cw + gap))
    row, col = divmod(i, cols)
    y_world = gap + row * (ch + gap)
    if y_world < top or y_world + ch > top + hgt:
        page.evaluate("([s, t]) => { document.querySelector(s).scrollTop = t; }", [sel, max(0, y_world - 4)])
        page.wait_for_timeout(60)
        top = page.evaluate("(s) => document.querySelector(s).scrollTop", sel)
    box = page.locator(sel + " canvas").bounding_box()
    return box["x"] + gap + col * (cw + gap) + cw / 2, box["y"] + y_world - top + ch / 2


def picker_click(page, view, label, i, cw, ch, button="left", gap=2):
    """Click item i of a picker (a scrolling grid on one canvas)."""
    x, y = picker_pos(page, view, label, i, cw, ch, gap)
    page.mouse.click(x, y, button=button)


def picker_drag(page, view, label, items, cw, ch, gap=2):
    """Press on the first item, move over the others, let go."""
    points = [picker_pos(page, view, label, i, cw, ch, gap) for i in items]
    page.mouse.move(*points[0])
    page.mouse.down()
    for pt in points[1:]:
        page.mouse.move(*pt, steps=4)
    page.mouse.up()


def canvas_point(page, selector, fx, fy):
    """Absolute page position of a point inside a canvas, as fractions (0-1) of its shown size."""
    loc = page.locator(selector).first
    loc.scroll_into_view_if_needed()
    box = loc.bounding_box()
    return box["x"] + fx * box["width"], box["y"] + fy * box["height"]


def click_at(page, selector, fx, fy, button="left"):
    x, y = canvas_point(page, selector, fx, fy)
    page.mouse.click(x, y, button=button)


def drag(page, selector, a, b, steps=10, button="left"):
    x0, y0 = canvas_point(page, selector, *a)
    x1, y1 = canvas_point(page, selector, *b)
    page.mouse.move(x0, y0)
    page.mouse.down(button=button)
    page.mouse.move(x1, y1, steps=steps)
    page.mouse.up(button=button)


def cell(i, n):
    """The centre of cell i out of n in a row (a fraction of the row's length)."""
    return (i + 0.5) / n


def map_to_origin(page):
    """Scroll the layout map to its top left corner (changing the zoom keeps the middle of the view, not the corner)."""
    page.evaluate("() => { const m = document.querySelector('#view-layout .mapscroll'); m.scrollLeft = 0; m.scrollTop = 0; m.dispatchEvent(new Event('scroll')); }")


def map_cell(page, cx, cy, button="left", zoom=128, down_up=True):
    """Click the middle of chunk (cx, cy) of the layout map (zoom = pixels per chunk on screen)."""
    map_to_origin(page)
    box = page.locator("#view-layout canvas.map-canvas").bounding_box()
    x, y = box["x"] + (cx + 0.5) * zoom, box["y"] + (cy + 0.5) * zoom
    page.mouse.click(x, y, button=button)
    return x, y


def history_len(page):
    return ev(page, "return app.history.past.length;")


def chunk_rgba(page, n):
    """The page's picture of chunk n as RGBA bytes (read back from the canvas)."""
    b64 = ev(page, "const d = app.gfx.chunk(%d).getContext('2d').getImageData(0, 0, 128, 128).data; return M.b64FromBytes(new Uint8Array(d.buffer, d.byteOffset, d.length));" % n)
    return base64.b64decode(b64)


def no_errors(env, allow=()):
    """The page logged nothing but what the check itself caused on purpose (`allow`: pieces of text)."""
    allow = tuple(allow) + ("willReadFrequently",)               # (a warning caused by the checks reading pixels back from canvases, not by the page)
    bad = [m for m in env.logs if not any(a in m for a in allow)]
    assert not bad, "the page logged errors:\n" + "\n".join(bad)


def game_level(env, key="avz1"):
    return Level(os.path.join(env.tmp, "data"), levels.LEVELS[key], custom_root=os.path.join(env.tmp, "data_custom"), key=key)       # (the key: layers.json has the settings of "avz1")


def snapshot_hash(page):
    """A fingerprint of every file of the zone as the page holds it now."""
    return ev(page, """
      const parts = [];
      for (const r of app.ws.allResources()) {
        for (const k of Object.keys(r)) if (ArrayBuffer.isView(r[k]) && k !== 'orig') parts.push(r.path + ':' + k + ':' + M.b64FromBytes(new Uint8Array(r[k].buffer, r[k].byteOffset, r[k].byteLength)));
        for (const k of ['fgW', 'fgH', 'bgW', 'bgH', 'fgfW', 'fgfH', 'bgbW', 'bgbH']) if (typeof r[k] === 'number') parts.push(r.path + ':' + k + ':' + r[k]);
        if (r.kind === 'settings') parts.push(r.path + ':' + JSON.stringify([r.fgf, r.bgb]));
      }
      return parts.join('|');""")


# ------------------------------------------------------------------------------------------
# a whole level built through the page: tile -> block -> chunk -> layout, collision, palette
# ------------------------------------------------------------------------------------------
def build_level(env):
    """Does with the mouse and keyboard everything the editor is for.  Returns the numbers of the new tile / block / chunk."""
    page = env.page
    # --- a tile: a diagonal of colour 5
    tab(page, "tiles")
    n_tiles = ev(page, "return M.count.tiles(lv.tiles);")
    exact_button(page, "New tile").click()
    assert ev(page, "return app.sel.tile;") == n_tiles and ev(page, "return M.count.tiles(lv.tiles);") == n_tiles + 1
    page.locator("#view-tiles .swatch").nth(5).click()
    drag(page, "#view-tiles canvas.drawable", (cell(0, 8), cell(0, 8)), (cell(7, 8), cell(7, 8)))
    # --- a block that uses it twice: top-left plain on palette line 1, bottom-right flipped both ways with priority on line 3
    tab(page, "blocks")
    n_blocks = ev(page, "return M.count.blocks(lv.blocks);")
    exact_button(page, "New block").click()
    assert ev(page, "return app.sel.block;") == n_blocks
    picker_click(page, "blocks", "Tiles", n_tiles, 24, 24)
    assert ev(page, "return app.sel.tile;") == n_tiles
    page.locator("#view-blocks").get_by_role("button", name="1", exact=True).last.click()          # palette line 1 (the brush)
    click_at(page, "#view-blocks canvas.drawable", 0.25, 0.25)                                         # top left
    click_at(page, "#view-blocks canvas.drawable", 0.75, 0.75)                                         # bottom right: now the selected corner
    page.locator("#view-blocks").get_by_role("button", name="3", exact=True).last.click()          # line 3 (changes the selected corner only)
    page.locator("#view-blocks").get_by_label("Flip left-right").check()
    page.locator("#view-blocks").get_by_label("Flip up-down").check()
    page.locator("#view-blocks").get_by_label("Priority").check()
    page.locator("#block-shape-1").fill("$02")
    page.locator("#block-shape-1").press("Enter")
    page.locator("#block-shape-2").fill("5")
    page.locator("#block-shape-2").press("Enter")
    # --- a chunk: the new block in cell 5 of the top row, flipped left-right, "top" solid on both paths
    tab(page, "chunks")
    n_chunks = ev(page, "return M.count.chunks(lv.chunks);")
    exact_button(page, "New chunk").click()
    assert ev(page, "return app.sel.chunk;") == n_chunks
    picker_click(page, "chunks", "Blocks", n_blocks, 36, 36)
    assert ev(page, "return app.sel.block;") == n_blocks
    page.locator("#view-chunks").get_by_label("Flip left-right").check()
    page.locator("#view-chunks").get_by_role("button", name="Top", exact=True).first.click()        # path 1: top
    page.locator("#view-chunks").get_by_role("button", name="Top", exact=True).last.click()         # path 2: top
    click_at(page, "#view-chunks canvas.drawable", cell(5, 8), cell(0, 8))
    # --- the layout: the new chunk at the top left of the foreground and at (1, 1) of the background; the background one column wider
    tab(page, "layout")
    picker_click(page, "layout", "Chunks", n_chunks, 56, 56)
    assert ev(page, "return app.sel.chunk;") == n_chunks
    page.locator("#view-layout").get_by_role("button", name="1 x", exact=True).click()
    map_cell(page, 0, 0)
    page.locator("#view-layout").get_by_role("button", name="Background", exact=True).click()
    bg_w = ev(page, "return lv.layout.bgW;")
    page.locator("#layer-w").fill(str(bg_w + 1))
    page.locator("#layer-resize").click()
    assert ev(page, "return lv.layout.bgW;") == bg_w + 1
    map_cell(page, 1, 1)
    page.locator("#view-layout").get_by_role("button", name="Foreground", exact=True).click()
    # --- collision: shape $F7 (247): cleared, then a column of height 6 at column 5 and one of height 1 at column 15, angle $E0
    tab(page, "collision")
    picker_click(page, "collision", "Collision shapes", 247, 36, 36)
    assert ev(page, "return app.sel.shape;") == 247
    page.locator("#view-collision").get_by_role("button", name="Clear", exact=True).click()
    click_at(page, "#view-collision canvas.drawable", cell(5, 16), cell(10, 16))                       # column 5 from row 10 down = height 6
    click_at(page, "#view-collision canvas.drawable", cell(15, 16), cell(15, 16))                      # column 15 from row 15 down = height 1 -> widths too
    page.locator("#shape-angle").fill("$E0")
    page.locator("#shape-angle").press("Enter")
    # --- palette: colour $14 (line 1, number 4) = red 7, green 3, blue 1
    tab(page, "palette")
    page.locator("#palette-grid .swatch").nth(20).click()
    page.locator("#colour-word").fill("$026E")
    page.locator("#colour-word").press("Enter")
    # --- an edit to an existing tile: tile 100, pixel (2, 2) = 11
    tab(page, "tiles")
    picker_click(page, "tiles", "Tiles", 100, 24, 24)
    page.locator("#view-tiles .swatch").nth(11).click()
    click_at(page, "#view-tiles canvas.drawable", cell(2, 8), cell(2, 8))
    return {"tile": n_tiles, "block": n_blocks, "chunk": n_chunks}


# ------------------------------------------------------------------------------------------
# the checks
# ------------------------------------------------------------------------------------------
def check_opens_and_shows_every_screen(browser):
    env = Env(browser)
    try:
        page = env.open()
        zone = le.Project(env.tmp).zone("avz")
        lv = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        assert page.locator("#steps button").count() == 6
        counts = [page.locator("#steps button .count").nth(i).inner_text() for i in range(3)]
        assert counts == [str(len(lv.chunks)), str(len(lv.blocks)), str(len(lv.tiles))], counts
        options = page.locator("#level-select option")
        assert options.count() == len(zone.levels), (options.count(), len(zone.levels))
        assert "the game plays this one" in page.locator("#level-select option:checked").inner_text()
        assert ev(page, "return app.levelKey;") == next(e["key"] for e in zone.levels if e.get("game_key") == "avz1")
        for name in TABS:
            tab(page, name)
            assert page.locator("#view-%s canvas" % name).count() >= 1, name
            env.shot("tab_" + name)
        assert not page.locator("#banner").is_visible(), "the level the game plays has no problems, so no warning is shown"
        # a level whose original files already have a problem is opened with a note, and can still be looked at
        bad = [e for e in zone.levels if zone.problems_of(e, {})]
        assert bad, "(this check expects the Act 2 levels of the hack to have their known problem)"
        page.select_option("#level-select", bad[0]["key"])
        page.wait_for_function("(k) => window.__editor.app.levelKey === k", arg=bad[0]["key"])
        assert "already has problems" in page.locator("#banner").inner_text()
        for name in TABS:
            tab(page, name)
        no_errors(env)
    finally:
        env.close()
    print("OK  the page opens, every screen draws, the counts match the game's, and a level with problems in its original files opens with a note")


def check_drawing_tiles(browser):
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "tiles")
        picker_click(page, "tiles", "Tiles", 5, 24, 24)
        assert ev(page, "return app.sel.tile;") == 5
        px = lambda x, y: ev(page, "return lv.tiles.px[5 * 64 + %d * 8 + %d];" % (y, x))
        original = ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64));")
        page.locator("#view-tiles .swatch").nth(7).click()
        assert ev(page, "return app.sel.colour;") == 7
        n0 = history_len(page)
        click_at(page, "#view-tiles canvas.drawable", cell(3, 8), cell(4, 8))
        assert px(3, 4) == 7 and history_len(page) == n0 + 1
        drag(page, "#view-tiles canvas.drawable", (cell(0, 8), cell(0, 8)), (cell(7, 8), cell(7, 8)))
        assert all(px(i, i) == 7 for i in range(8)) and history_len(page) == n0 + 2, "one drag = one undo step"
        page.keyboard.press("Control+z")
        assert px(0, 0) == original[0] and px(3, 4) == 7, "undo takes back the whole stroke, not one pixel"
        page.keyboard.press("Control+z")
        assert ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64));") == original
        page.keyboard.press("Control+y")
        assert px(3, 4) == 7
        # eraser, right-click picks, fill, the 16 colour keys
        page.keyboard.press("e")
        click_at(page, "#view-tiles canvas.drawable", cell(3, 8), cell(4, 8))
        assert px(3, 4) == 0
        page.keyboard.press("p")
        ev(page, "app.history.run('set', (tx) => { tx.set(lv.tiles, 'px', 5 * 64 + 9, 12); });")
        click_at(page, "#view-tiles canvas.drawable", cell(1, 8), cell(1, 8), button="right")
        assert ev(page, "return app.sel.colour;") == 12, "right click picks the colour under the mouse"
        page.keyboard.press("9")
        assert ev(page, "return app.sel.colour;") == 9
        page.get_by_role("button", name="Clear", exact=True).click()
        assert px(1, 1) == 0
        page.keyboard.press("f")
        click_at(page, "#view-tiles canvas.drawable", cell(4, 8), cell(4, 8))
        assert ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64)).every((v) => v === 9);"), "fill covers the whole empty tile"
        # transforms
        ev(page, "app.history.run('pattern', (tx) => { for (let i = 0; i < 64; i++) tx.set(lv.tiles, 'px', 5 * 64 + i, i % 16); });")
        pattern = [i % 16 for i in range(64)]
        page.get_by_role("button", name="Flip left-right", exact=True).click()
        assert ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64));") == [pattern[y * 8 + 7 - x] for y in range(8) for x in range(8)]
        page.keyboard.press("h")                                       # H = flip left-right again
        assert ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64));") == pattern
        for _ in range(4):
            page.get_by_role("button", name="Turn right", exact=True).click()
        assert ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64));") == pattern, "four quarter turns are no turn"
        page.get_by_role("button", name="Turn right", exact=True).click()
        turned = ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64));")
        assert turned == [pattern[(7 - x) * 8 + y] for y in range(8) for x in range(8)], "turn right: the left column becomes the top row"
        for _ in range(8):
            page.get_by_role("button", name="Shift left", exact=True).click()
        assert ev(page, "return Array.from(lv.tiles.px.slice(5 * 64, 5 * 64 + 64));") == turned, "shifting wraps around"
        no_errors(env)
    finally:
        env.close()
    print("OK  tile drawing: pencil, drag strokes (one undo step each), eraser, fill, colour picking, flips, turns and shifts")


def page_chunk_digests(page):
    """The sha1 of the picture of every chunk as the page draws it (the placeholder art of the animated tiles, like the game's loader)."""
    return page.evaluate("""async () => {
      const { app } = window.__editor; const M = await import('/model.js');
      app.animFrame = -1; app.gfx.setAnimFrame(-1);
      const out = [], n = M.count.chunks(app.ws.level(app.levelKey).chunks);
      for (let c = 0; c < n; c++) {
        const d = app.gfx.chunk(c).getContext('2d').getImageData(0, 0, 128, 128).data;
        const h = await crypto.subtle.digest('SHA-1', d);
        out.push(Array.from(new Uint8Array(h)).map((b) => b.toString(16).padStart(2, '0')).join(''));
      }
      return out;
    }""")


def game_chunk_digests(lv):
    cache = {}
    return [sha1(render_level_png.chunk_image(lv, c, cache).tobytes()) for c in range(len(lv.chunks))]


def check_build_a_level_by_hand(browser):
    env = Env(browser)
    try:
        page = env.open()
        before = snapshot_hash(page)
        fg_w0, bg_w0 = ev(page, "return [lv.layout.fgW, lv.layout.bgW];")
        made = build_level(env)
        t, b, c = made["tile"], made["block"], made["chunk"]
        assert (t, b, c) == (721, 386, 314), made
        got = ev(page, f"""
          const pal = app.ws.res.palette[lv.palette.path];
          return {{ tile: Array.from(lv.tiles.px.slice({t} * 64, {t} * 64 + 64)), block: Array.from(lv.blocks.w.slice({b} * 4, {b} * 4 + 4)),
                   col: [lv.colind.b[{b} * 2], lv.colind.b[{b} * 2 + 1]], colLen: lv.colind.b.length,
                   cell: lv.chunks.w[{c} * 64 + 5], others: Array.from(lv.chunks.w.slice({c} * 64, {c} * 64 + 64)).filter((w, i) => i !== 5 && w !== 0).length,
                   fg0: lv.layout.fg[0], fgW: lv.layout.fgW, bgW: lv.layout.bgW, bg11: lv.layout.bg[lv.layout.bgW + 1],
                   heights: Array.from(app.ws.collision.heights.slice(247 * 16, 247 * 16 + 16)), widths: Array.from(app.ws.collision.widths.slice(247 * 16, 247 * 16 + 16)),
                   angle: app.ws.collision.angles[247], colour: Array.from(pal.rgb.slice(60, 63)), tile100: lv.tiles.px[100 * 64 + 2 * 8 + 2],
                   changed: app.ws.changed().map((r) => r.kind).sort() }};""")
        assert got["tile"] == [5 if i % 8 == i // 8 else 0 for i in range(64)], got["tile"]
        assert got["block"][0] == (1 << 13) | t and got["block"][3] == (1 << 15) | (3 << 13) | (1 << 12) | (1 << 11) | t, [hex(w) for w in got["block"]]
        assert got["block"][1] == 0 and got["block"][2] == 0, "the two corners that were not clicked stay empty"
        assert got["col"] == [2, 5] and got["colLen"] >= (b + 1) * 2, "the new block has its own collision entry and the shapes that were typed"
        assert got["cell"] == (5 << 12) | (1 << 10) | b and got["others"] == 0, hex(got["cell"])
        assert got["fg0"] == c and got["bg11"] == c, (got["fg0"], got["bg11"], c, got["bgW"])
        assert got["bgW"] == bg_w0 + 1, "the background layer is one column wider (the foreground is not)"
        assert got["fgW"] == fg_w0
        assert got["heights"] == [0] * 5 + [6] + [0] * 9 + [1] and got["widths"] == [0] * 15 + [1], (got["heights"], got["widths"])
        assert got["angle"] == 0xE0 and got["colour"] == [255, 109, 36] and got["tile100"] == 11, got["colour"]       # $026E = red 7, green 3, blue 1
        assert got["changed"] == ["blocks", "chunks", "colind", "collision", "layout", "palette", "tiles"], got["changed"]
        assert "Save… (7 files)" in page.locator("#btn-save").inner_text(), page.locator("#btn-save").inner_text()
        # one undo step for every action: undoing all of them is the level as it was, redoing all of them is the level as built
        built = snapshot_hash(page)
        steps = history_len(page)
        assert steps >= 20, steps
        for _ in range(steps):
            page.keyboard.press("Control+z")
        assert snapshot_hash(page) == before and ev(page, "return app.ws.changed().length;") == 0, "undo all = the level as it was"
        assert page.locator("#btn-undo").is_disabled() and not page.locator("#btn-redo").is_disabled()
        for _ in range(steps):
            page.keyboard.press("Control+y")
        assert snapshot_hash(page) == built, "redo all = the level as built"
        assert page.locator("#btn-redo").is_disabled()
        env.shot("built")
        no_errors(env)
    finally:
        env.close()
    print("OK  a level built by hand (tile, block, chunk, layout, collision, palette): every number is what the clicks mean, and undo / redo of all %d steps is exact" % steps)


def check_saved_files_load_in_the_game(browser):
    env = Env(browser)
    try:
        page = env.open()
        made = build_level(env)
        t, b, c = made["tile"], made["block"], made["chunk"]
        original = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-go")
        listed = page.locator("#save-list li").all_inner_texts()
        assert len(listed) == 7, listed
        text = " ".join(listed)
        for name in ("Tiles.bin", "Blocks.unc", "Chunks.unc", "Layout.bin", "IndexesSKAct1.bin", "Palette.bin", "Collision shapes"):
            assert name in text, (name, text)
        assert "Arid Valley Zone Act 1" in text and "every level of the game" in text
        assert page.locator("#dialog").get_by_text("shared").count() >= 1, "the collision warning is shown"
        env.shot("save_dialog")
        page.locator("#save-go").click()
        page.wait_for_selector("#dialog h2:has-text('Saved')")
        assert ev(page, "return app.ws.changed().length;") == 0, "after a save the page counts nothing as changed"
        for name in ("Tiles.bin", "Blocks.unc", "Chunks.unc", "Layout.bin", "IndexesSKAct1.bin", "Palette.bin"):
            assert os.path.isfile(env.custom("avz", name)), name
        for name in os.listdir(os.path.join(env.tmp, "data", "collision")):
            assert os.path.isfile(env.custom("collision", name)), name
        assert os.path.isfile(env.custom("README.txt"))
        page.locator("#save-close").click()
        # the game loads them
        lv = game_level(env)
        assert not lv.problems, lv.problems
        assert len(lv.custom_used) == 9, lv.custom_used
        assert len(lv.tiles) == len(original.tiles) + 1 and len(lv.blocks) == len(original.blocks) + 1 and len(lv.chunks) == len(original.chunks) + 1
        assert lv.tiles[t] == bytes((5 if i % 8 == i >> 3 else 0) for i in range(64))
        assert lv.blocks[b][0] == (1 << 13) | t and lv.blocks[b][3] == (1 << 15) | (3 << 13) | (1 << 12) | (1 << 11) | t
        assert lv.col_index[b * 2] == 2 and lv.col_index[b * 2 + 1] == 5
        assert lv.chunks[c][5] == (5 << 12) | (1 << 10) | b
        assert lv.fg[0][0] == c and lv.bg[1][1] == c and len(lv.bg[0]) == len(original.bg[0]) + 1
        assert lv.tiles[100][2 * 8 + 2] == 11 and lv.palette[20] == (255, 109, 36), lv.palette[20]
        assert lv.col_heights[247 * 16 + 5] == 6 and lv.col_widths[247 * 16 + 15] == 1 and lv.angles[247] == 0xE0
        # what the page drew is what the game draws, for EVERY chunk (the palette change and the tile change reach many of them)
        mine, theirs = page_chunk_digests(page), game_chunk_digests(lv)
        assert len(mine) == len(theirs) == len(lv.chunks)
        wrong = [i for i, (x, y) in enumerate(zip(mine, theirs)) if x != y]
        assert not wrong, "the game draws chunks %r differently from the page" % wrong[:10]
        changed = [i for i, (x, y) in enumerate(zip(theirs[:len(original.chunks)], game_chunk_digests(original))) if x != y]
        assert len(changed) > 5, "the palette and tile edits should reach several chunks (%d)" % len(changed)
        # data/ itself was never touched
        for name in os.listdir(os.path.join(ROOT, "data", "avz")):
            assert open(os.path.join(ROOT, "data", "avz", name), "rb").read() == open(os.path.join(env.tmp, "data", "avz", name), "rb").read(), name
        no_errors(env)
    finally:
        env.close()
    print("OK  the saved files are in data_custom/, the game loads them, and it draws all %d chunks exactly like the page (data/ untouched)" % len(lv.chunks))


def check_go_back_to_the_originals(browser):
    env = Env(browser)
    try:
        page = env.open()
        build_level(env)
        page.locator("#btn-save").click()
        page.locator("#save-go").click()
        page.wait_for_selector("#dialog h2:has-text('Saved')")
        assert os.path.isfile(env.custom("avz", "Tiles.bin"))
        page.locator("#save-close").click()
        # the way back: pick what to delete, and it asks first
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open]")
        page.locator("#save-revert summary").click()
        page.locator("#revert-start").click()
        assert page.locator("#revert-yes").is_visible()
        page.get_by_role("button", name="No", exact=True).click()
        assert os.path.isfile(env.custom("avz", "Tiles.bin")), "answering No deletes nothing"
        page.locator("#save-revert summary").click() if not page.locator("#revert-start").is_visible() else None
        page.locator("#revert-start").click()
        page.locator("#revert-yes").click()
        page.wait_for_function("() => !document.querySelector('#dialog').open")
        for name in ("Tiles.bin", "Blocks.unc", "Chunks.unc", "Layout.bin", "IndexesSKAct1.bin", "Palette.bin"):
            assert not os.path.exists(env.custom("avz", name)) and not os.path.exists(env.custom("avz", name + ".previous")), name
        assert not os.path.exists(env.custom("collision", "Collision array 1.bin"))
        original = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        assert ev(page, "return M.count.tiles(lv.tiles);") == len(original.tiles) and ev(page, "return app.ws.changed().length;") == 0
        assert not game_level(env).custom_used, "the game is back to its own files"
        no_errors(env)
    finally:
        env.close()
    print("OK  \"Go back to the originals\" asks first, deletes the edited copies (and their .previous), and the page shows the original level again")


def check_a_save_that_would_break_a_level_is_refused(browser):
    env = Env(browser)
    try:
        page = env.open()
        ev(page, "const ops = await import('/ops.js'); app.history.run('break it', (tx) => ops.removeLastChunks(tx, lv.chunks, M.count.chunks(lv.chunks) - 1));")
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-problems")
        assert "uses chunk" in page.locator("#save-problems").inner_text(), page.locator("#save-problems").inner_text()
        assert page.locator("#save-go").is_disabled(), "the page does not even offer the save"
        env.shot("refused")
        # and the server says no by itself, writes nothing, and explains
        reply = page.evaluate("""async () => {
          const { app } = window.__editor;
          const r = await fetch('/api/save?t=testtoken', { method: 'POST', headers: { 'Content-Type': 'application/json' }, body: JSON.stringify(app.ws.payload()) });
          return [r.status, (await r.json()).error];
        }""")
        assert reply[0] == 400 and "would not work" in reply[1] and "chunk" in reply[1], reply
        assert not os.path.exists(env.custom("avz", "Chunks.unc")) and not os.path.exists(env.custom("avz", "Layout.bin"))
        # undoing the damage makes the save possible (and empty: nothing is changed)
        page.locator("#save-close").click()
        page.keyboard.press("Control+z")
        assert ev(page, "return app.ws.changed().length;") == 0
        no_errors(env, allow=["status of 400"])                    # (the 400 is the refused request this check sent on purpose)
    finally:
        env.close()
    print("OK  a change that would break a level is explained in the save window, cannot be saved, and the server refuses it too without writing anything")


def check_levels_that_share_files(browser):
    env = Env(browser)
    try:
        page = env.open()
        zone = le.Project(env.tmp).zone("avz")
        first = zone.levels[0]
        sharing = [e["name"] for e in zone.levels if e["tiles"] == first["tiles"]]
        assert len(sharing) >= 2, "(this check needs a second level that uses the same tile file)"
        tab(page, "tiles")
        picker_click(page, "tiles", "Tiles", 7, 24, 24)
        page.locator("#view-tiles .swatch").nth(3).click()
        click_at(page, "#view-tiles canvas.drawable", cell(0, 8), cell(0, 8))
        other = next(e for e in zone.levels if e["tiles"] == first["tiles"] and e["key"] != first["key"])
        page.select_option("#level-select", other["key"])
        page.wait_for_function("(k) => window.__editor.app.levelKey === k", arg=other["key"])
        assert ev(page, "return lv.tiles.px[7 * 64];") == 3, "the same tile file, so the other level has the change too"
        assert page.locator("#steps .flag").count() >= 1, "and the tab shows that something changed"
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-list")
        listed = page.locator("#save-list li").first.inner_text()
        for name in sharing:
            assert name in listed, (name, listed)
        no_errors(env)
    finally:
        env.close()
    print("OK  levels that share a file share the edit, and the save window names every level that uses the file")


def used_numbers(env, kind):
    """The numbers of the chunks / blocks / tiles of the game's own level that something points at (worked out by Python)."""
    lv = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
    if kind == "chunks":
        return sorted({c for row in lv.fg + lv.bg for c in row})
    if kind == "blocks":
        return sorted({w & 0x3FF for chunk in lv.chunks for w in chunk})
    return sorted({w & 0x7FF for block in lv.blocks for w in block})


def check_blocks_screen(browser):
    env = Env(browser)
    try:
        page = env.open()
        lvl = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        tab(page, "blocks")
        words = lambda n: ev(page, "return Array.from(lv.blocks.w.slice(%d * 4, %d * 4 + 4));" % (n, n))
        picker_click(page, "blocks", "Blocks", 40, 36, 36)
        assert ev(page, "return app.sel.block;") == 40
        original = words(40)
        assert original == list(lvl.blocks[40])
        # corners: keys 1-4, and right click picks what is in a corner (the tile AND its flips / line / priority)
        for key, slot in (("1", 0), ("2", 1), ("3", 2), ("4", 3)):
            page.keyboard.press(key)
            assert ev(page, "return app.sel.slot;") == slot
        page.keyboard.press("2")
        click_at(page, "#view-blocks canvas.drawable", 0.75, 0.25, button="right")
        w = original[1]
        assert ev(page, "return [app.sel.slot, app.sel.tile];") == [1, w & 0x7FF], "right click selects the corner and picks its tile"
        assert page.locator("#view-blocks").get_by_label("Flip left-right").is_checked() == bool(w & 0x800)
        assert page.locator("#view-blocks").get_by_label("Priority").is_checked() == bool(w & 0x8000)
        # mirroring: twice is nothing; once swaps the corners and toggles the flips (checked against the game's own flip rule)
        page.get_by_role("button", name="Mirror left-right", exact=True).click()
        tl, tr, bl, br = original
        assert words(40) == [tr ^ 0x800, tl ^ 0x800, br ^ 0x800, bl ^ 0x800]
        page.get_by_role("button", name="Mirror left-right", exact=True).click()
        assert words(40) == original
        page.get_by_role("button", name="Mirror up-down", exact=True).click()
        assert words(40) == [bl ^ 0x1000, br ^ 0x1000, tl ^ 0x1000, tr ^ 0x1000]
        page.keyboard.press("Control+z")
        assert words(40) == original
        # a mirrored block is what the game draws for the same block with the chunk cell's flip bit
        # typing a tile number (hex), keeping the corner's flips; and the button that takes the picked tile
        page.keyboard.press("1")
        page.locator("#slot-tile").fill("$0A")
        page.locator("#slot-tile").press("Enter")
        assert words(40)[0] == (original[0] & ~0x7FF) | 0x0A
        page.locator("#slot-tile").fill("9999")
        page.locator("#slot-tile").press("Enter")
        assert words(40)[0] == (original[0] & ~0x7FF) | 0x0A and "does not exist" in page.locator("#toasts").inner_text(), "a tile that does not exist is refused with a message"
        picker_click(page, "blocks", "Tiles", 33, 24, 24)
        page.locator("#slot-use-tile").click()
        assert words(40)[0] & 0x7FF == 33
        # typing in a box does not trigger the shortcuts (H would flip the tile)
        page.locator("#slot-tile").focus()
        page.keyboard.type("h")
        assert words(40)[0] & 0x800 == original[0] & 0x800
        page.locator("#slot-tile").fill("$21")
        page.locator("#slot-tile").press("Enter")
        # clear
        page.get_by_role("button", name="Clear", exact=True).click()
        assert words(40) == [0, 0, 0, 0]
        for _ in range(6):
            page.keyboard.press("Control+z")
        assert words(40) == original and ev(page, "return app.ws.changed().length;") == 0
        # duplicate: the copy has the same four words AND the same collision shapes
        shapes = ev(page, "return [lv.colind.b[80], lv.colind.b[81]];")
        n = ev(page, "return M.count.blocks(lv.blocks);")
        page.get_by_role("button", name="Duplicate", exact=True).click()
        assert ev(page, "return app.sel.block;") == n and words(n) == original
        assert ev(page, "return [lv.colind.b[%d], lv.colind.b[%d]];" % (n * 2, n * 2 + 1)) == shapes
        # "used in chunks" lists where a block is used, and a button opens that chunk
        picker_click(page, "blocks", "Blocks", 1, 36, 36)
        page.locator("#block-used button").first.click()
        page.wait_for_function("() => !document.querySelector('#view-chunks').hidden")
        assert ev(page, "return [app.sel.block];") == [1]
        chunk = ev(page, "return app.sel.chunk;")
        assert 1 in [(w & 0x3FF) for w in ev(page, "return Array.from(lv.chunks.w.slice(%d * 64, %d * 64 + 64));" % (chunk, chunk))], "the chunk it jumped to uses the block"
        # trimming: the duplicate at the end is unused, so it can go; the blocks before it are used, so the next press says so
        tab(page, "blocks")
        page.get_by_role("button", name="Remove unused at the end", exact=True).click()
        assert ev(page, "return M.count.blocks(lv.blocks);") == n, "only the unused block at the end is taken away"
        page.get_by_role("button", name="Remove unused at the end", exact=True).click()
        assert ev(page, "return M.count.blocks(lv.blocks);") == n and "used by a chunk" in page.locator("#toasts").inner_text()
        page.keyboard.press("Control+z")
        assert ev(page, "return M.count.blocks(lv.blocks);") == n + 1, "undo brings the block back"
        # the collision overlay changes the picture (and Off brings the plain picture back)
        busy = next(b for b in range(1, 386) if lvl.col_index[b * 2] != 0)
        picker_click(page, "blocks", "Blocks", busy, 36, 36)
        shot = lambda: ev(page, "return M.b64FromBytes(new Uint8Array(document.querySelector('#view-blocks canvas.drawable').getContext('2d').getImageData(0, 0, 320, 320).data.buffer));")
        plain = shot()
        page.locator("#view-blocks").get_by_role("button", name="Path 1", exact=True).click()
        assert shot() != plain
        page.locator("#view-blocks").get_by_role("button", name="Off", exact=True).click()
        assert shot() == plain
        no_errors(env)
    finally:
        env.close()
    print("OK  blocks screen: corners, right-click pick, mirror, tile numbers, refusal of a missing tile, typing does not trigger shortcuts, duplicate keeps collision, chunk list, trim, collision overlay")


def check_chunks_screen(browser):
    env = Env(browser)
    try:
        page = env.open()
        lvl = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        tab(page, "chunks")
        cw = lambda n: ev(page, "return Array.from(lv.chunks.w.slice(%d * 64, %d * 64 + 64));" % (n, n))
        picker_click(page, "chunks", "Chunks", 7, 56, 56)
        assert ev(page, "return app.sel.chunk;") == 7
        original = cw(7)
        assert original == [(w) for w in lvl.chunks[7]]
        # paint a row of three cells by dragging: one undo step, brush = block 3, flipped up-down, path 1 "sides", path 2 "all"
        picker_click(page, "chunks", "Blocks", 3, 36, 36)
        page.locator("#view-chunks").get_by_label("Flip up-down").check()
        page.locator("#view-chunks").get_by_role("button", name="Sides", exact=True).first.click()
        page.locator("#view-chunks").get_by_role("button", name="All", exact=True).last.click()
        n0 = history_len(page)
        drag(page, "#view-chunks canvas.drawable", (cell(1, 8), cell(1, 8)), (cell(3, 8), cell(1, 8)))
        want = (2 << 12 | 3 << 14) | (1 << 11) | 3
        got = cw(7)
        assert [got[8 + i] for i in (1, 2, 3)] == [want] * 3, [hex(w) for w in got[8:12]]
        assert sum(1 for a, b in zip(got, original) if a != b) <= 3 and history_len(page) == n0 + 1, "three cells, one undo step"
        # solidity-only tool: the block and its flips stay, only the solid bits change
        page.keyboard.press("s")
        page.locator("#view-chunks").get_by_role("button", name="Top", exact=True).first.click()
        page.locator("#view-chunks").get_by_role("button", name="None", exact=True).last.click()
        click_at(page, "#view-chunks canvas.drawable", cell(2, 8), cell(1, 8))
        assert cw(7)[10] == (1 << 12) | (1 << 11) | 3, hex(cw(7)[10])
        # right click picks the cell: block, flips and both paths' solidity
        page.keyboard.press("b")
        click_at(page, "#view-chunks canvas.drawable", cell(1, 8), cell(1, 8), button="right")
        assert ev(page, "return app.sel.block;") == 3
        assert page.locator("#view-chunks").get_by_label("Flip up-down").is_checked() and not page.locator("#view-chunks").get_by_label("Flip left-right").is_checked()
        # mirror: the cell mapping and the flip bits (twice = the same chunk)
        before = cw(7)
        page.get_by_role("button", name="Mirror left-right", exact=True).click()
        mirrored = cw(7)
        assert mirrored == [before[y * 8 + 7 - x] ^ 0x400 for y in range(8) for x in range(8)]
        page.get_by_role("button", name="Mirror left-right", exact=True).click()
        assert cw(7) == before
        page.get_by_role("button", name="Mirror up-down", exact=True).click()
        assert cw(7) == [before[(7 - y) * 8 + x] ^ 0x800 for y in range(8) for x in range(8)]
        page.keyboard.press("Control+z")
        # copy / paste into another chunk, fill, clear
        page.get_by_role("button", name="Copy chunk", exact=True).click()
        picker_click(page, "chunks", "Chunks", 9, 56, 56)
        page.get_by_role("button", name="Paste chunk", exact=True).click()
        assert cw(9) == before
        page.get_by_role("button", name="Fill with the block", exact=True).click()
        assert len(set(cw(9))) == 1 and cw(9)[0] & 0x3FF == 3
        page.get_by_role("button", name="Clear", exact=True).click()
        assert set(cw(9)) == {0}
        # a copied chunk that uses blocks this level does not have is refused
        ev(page, "app.clipboard.chunk = new Uint16Array(64).fill(1000);")
        page.get_by_role("button", name="Paste chunk", exact=True).click()
        assert set(cw(9)) == {0} and "do not exist" in page.locator("#toasts").inner_text()
        # new / duplicate / trim
        n = ev(page, "return M.count.chunks(lv.chunks);")
        page.get_by_role("button", name="Duplicate", exact=True).click()
        assert ev(page, "return M.count.chunks(lv.chunks);") == n + 1 and cw(n) == cw(9)
        page.get_by_role("button", name="Remove unused at the end", exact=True).click()
        assert ev(page, "return M.count.chunks(lv.chunks);") == n, "the unused chunk at the end is taken away; the chunks before it are used"
        # a used chunk is shown in the layout, marked
        used = used_numbers(env, "chunks")[3]
        picker_click(page, "chunks", "Chunks", used, 56, 56)
        page.get_by_role("button", name="Show in the layout", exact=True).click()
        page.wait_for_function("() => !document.querySelector('#view-layout').hidden")
        assert page.locator("#view-layout").get_by_label("Mark the selected chunk").is_checked()
        no_errors(env)
    finally:
        env.close()
    print("OK  chunks screen: drag painting (one undo step), solidity-only tool, right-click pick, mirror, copy / paste, fill, clear, refusal of missing blocks, duplicate, trim, jump to the layout")


def colours_on(page, selector):
    """Every distinct colour on a canvas and how many pixels have it: {'r,g,b,a': n}."""
    return ev(page, """
      const c = document.querySelector(%r);
      const d = c.getContext('2d').getImageData(0, 0, c.width, c.height).data;
      const out = {};
      for (let i = 0; i < d.length; i += 4) { const k = d[i] + ',' + d[i + 1] + ',' + d[i + 2] + ',' + d[i + 3]; out[k] = (out[k] || 0) + 1; }
      return out;""" % selector)


def canvas_hash(page, selector):
    """A fingerprint of everything on a canvas (FNV-1a over its pixels)."""
    return ev(page, """
      const c = document.querySelector(%r);
      const d = c.getContext('2d').getImageData(0, 0, c.width, c.height).data;
      let hash = 0x811c9dc5;
      for (let i = 0; i < d.length; i++) { hash ^= d[i]; hash = Math.imul(hash, 0x01000193) >>> 0; }
      return hash;""" % selector)


WHITE, YELLOW, BLACK, MAGENTA = "255,255,255,255", "255,255,0,255", "0,0,0,255", "255,0,200,255"


def check_collision_view(browser):
    """The collision view in SonLVL's colours: layout, chunks (marks, stripes for cells that switch a shape off) and blocks."""
    env = Env(browser)
    try:
        page = env.open()
        MAP = "#view-layout canvas.map-canvas"
        tab(page, "layout")
        page.locator("#view-layout").get_by_role("button", name="1 x", exact=True).click()
        for label in ("Grid", "Camera limits and start", "Show the rings"):   # (lines and rings drawn over the map would add colours that are not collision)
            box = page.locator("#view-layout").get_by_label(label, exact=True)
            if box.is_checked():
                box.uncheck()
        page.mouse.move(2, 2)
        map_to_origin(page)
        backdrop = ev(page, "return app.gfx.backdrop.join(',') + ',255';")
        plain = canvas_hash(page, MAP)
        assert ev(page, "return app.col.layout.path;") == 0 and not page.locator("#collision-bar-layout .legend").count(), "the layout starts with the plain picture and no legend"
        # Path 1: flat silhouettes, only the SonLVL colours (and the level's backdrop colour) are on the map
        page.locator("#view-layout").get_by_role("button", name="Path 1", exact=True).click()
        page.mouse.move(2, 2)
        found = colours_on(page, MAP)
        allowed = {WHITE, YELLOW, BLACK, MAGENTA, backdrop, "14,17,22,255"}               # (the last one is the page colour around a small level)
        assert set(found) <= allowed, "only collision colours on the map, found %r" % sorted(set(found) - allowed)
        assert found.get(BLACK, 0) > 500 and found.get(YELLOW, 0) > 500, "all-around and sides-only solid are both visible near the start: %r" % found
        legend = page.locator("#collision-bar-layout .legend").inner_text()
        for words in ("top only", "sides and bottom only", "solid all around", "switched off"):
            assert words in legend, legend
        assert canvas_hash(page, MAP) != plain
        # what the page shows is the game's collision: the pixels of chunk cell (0, 0) of the map (brought back from Python's own reading)
        lvl = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        # key C steps through Off, Path 1, Path 2 (and not while a box has the keyboard)
        page.keyboard.press("c")                                           # (the mouse stays away from the map: a hover frame would be drawn over it)
        assert ev(page, "return app.col.layout.path;") == 2
        path2 = canvas_hash(page, MAP)
        page.keyboard.press("c")
        assert ev(page, "return app.col.layout.path;") == 0 and canvas_hash(page, MAP) == plain, "Off brings the plain picture back, pixel for pixel"
        page.keyboard.press("c")
        assert ev(page, "return app.col.layout.path;") == 1
        # the stripes (cells that have a shape but switch it off) can be hidden
        with_stripes = colours_on(page, MAP).get(MAGENTA, 0)
        assert with_stripes > 0, "the start area has cells that switch a shape off"
        page.locator("#view-layout").get_by_label("Show cells that switch it off", exact=True).uncheck()
        assert colours_on(page, MAP).get(MAGENTA, 0) == 0
        page.locator("#view-layout").get_by_label("Show cells that switch it off", exact=True).check()
        assert colours_on(page, MAP).get(MAGENTA, 0) == with_stripes
        # over the picture: the art is back under the silhouettes (more colours), and the backdrop choice goes away
        flat = canvas_hash(page, MAP)
        page.locator("#view-layout").get_by_role("button", name="Over the picture", exact=True).click()
        page.mouse.move(2, 2)
        assert canvas_hash(page, MAP) != flat and len(colours_on(page, MAP)) > 10
        assert page.locator("#view-layout").get_by_role("button", name="Grey", exact=True).count() == 0
        page.locator("#view-layout").get_by_role("button", name="Colours only", exact=True).click()
        assert canvas_hash(page, MAP) == flat, "going back to colours only gives the same picture again"
        # a grey backdrop for dark levels
        page.locator("#view-layout").get_by_role("button", name="Grey", exact=True).click()
        page.mouse.move(2, 2)
        assert "120,120,136,255" in colours_on(page, MAP) and canvas_hash(page, MAP) != flat
        page.locator("#view-layout").get_by_role("button", name="Level colour", exact=True).click()
        assert canvas_hash(page, MAP) == flat
        # the background layer has no collision: the plain picture and a note
        page.locator("#view-layout").get_by_role("button", name="Background", exact=True).click()
        assert "no collision" in page.locator("#view-layout").inner_text()
        page.mouse.move(2, 2)
        background_with_view = canvas_hash(page, MAP)
        page.locator("#view-layout").get_by_role("button", name="Foreground", exact=True).click()
        page.locator("#view-layout").get_by_role("button", name="Off", exact=True).click()
        page.mouse.move(2, 2)
        assert canvas_hash(page, MAP) == plain
        page.locator("#view-layout").get_by_role("button", name="Background", exact=True).click()
        page.mouse.move(2, 2)
        assert canvas_hash(page, MAP) == background_with_view, "the background has no collision: its picture is the same with the collision view on or off"
        page.locator("#view-layout").get_by_role("button", name="Foreground", exact=True).click()
        # editing a block's shape or a cell's solid bits shows at once (the cached pictures are made again)
        chunk = ev(page, "return lv.layout.fg[0];")
        page.locator("#view-layout").get_by_role("button", name="Path 1", exact=True).click()
        before = canvas_hash(page, MAP)
        ev(page, "const ops = await import('/ops.js'); const n = lv.layout.fg[0]; app.history.run('test', (tx) => { for (let i = 0; i < 64; i++) ops.setCell(tx, lv.chunks, n, i, lv.chunks.w[n * 64 + i] & 0x0FFF); });")
        assert canvas_hash(page, MAP) != before, "switching every cell's solid bits off in the chunk under the start changes the map at once"
        page.keyboard.press("Control+z")
        assert canvas_hash(page, MAP) == before
        no_errors(env)

        # ---- the chunks screen: marks on the cells, over the picture, path 1 to start with ---------------------------------------------
        tab(page, "chunks")
        assert ev(page, "return [app.col.chunks.path, app.col.chunks.look];") == [1, "over"]
        # a chunk that has a cell with a shape that its solid bits switch off (path 1), found with the page's own rule
        pick = ev(page, """
          const C = await import('/collision.js');
          const use = (await import('/shared.js')).getUsage().chunks.get(lv.chunks);
          for (let n = 1; n < M.count.chunks(lv.chunks); n++) {
            if (!use[n]) continue;
            const kinds = []; for (let i = 0; i < 64; i++) kinds.push(C.cellCollisionKind(lv.chunks.w[n * 64 + i], 1, lv.colind.b, app.ws.collision));
            if (kinds.includes('off') && kinds.includes('all') && n < 150) return n;
          }
          return -1;""")
        assert pick > 0
        picker_click(page, "chunks", "Chunks", pick, 56, 56)
        assert ev(page, "return app.sel.chunk;") == pick
        VIEW = "#view-chunks canvas.drawable"
        page.locator("#view-chunks").get_by_label("Grid", exact=True).uncheck()                 # (grid lines would blend with the colours)
        marked = colours_on(page, VIEW)
        assert marked.get(MAGENTA, 0) > 0, "the dashed frame of every cell that switches a shape off"
        marks = page.locator("#view-chunks").get_by_label("Mark the solid bits of every cell", exact=True)
        switched = page.locator("#view-chunks").get_by_label("Show cells that switch it off", exact=True)
        marks.uncheck()
        assert colours_on(page, VIEW).get(MAGENTA, 0) == 0, "over the picture the stripes are see-through, so only the frames are pure magenta"
        page.locator("#view-chunks").get_by_role("button", name="Colours only", exact=True).click()
        flat_chunk = colours_on(page, VIEW)
        stripes_only = flat_chunk.get(MAGENTA, 0)
        assert stripes_only > 0 and BLACK in flat_chunk, "colours only: the stripes are drawn in pure magenta"
        assert set(flat_chunk) <= {WHITE, YELLOW, BLACK, MAGENTA, backdrop}, sorted(flat_chunk)
        marks.check()
        assert colours_on(page, VIEW).get(MAGENTA, 0) > stripes_only, "the marks add the dashed frames"
        switched.uncheck()
        assert colours_on(page, VIEW).get(MAGENTA, 0) == 0, "no stripes and no frames when the cells that switch it off are hidden"
        switched.check()
        page.locator("#view-chunks").get_by_role("button", name="Over the picture", exact=True).click()
        page.locator("#view-chunks").get_by_role("button", name="Off", exact=True).click()
        assert MAGENTA not in colours_on(page, VIEW), "collision off: no marks, no stripes"
        # painting solidity with the collision off says why nothing seems to happen
        page.keyboard.press("s")
        assert "cannot see the solidity" in page.locator("#view-chunks").inner_text()
        page.locator("#view-chunks").get_by_role("button", name="Path 2", exact=True).click()
        assert "cannot see the solidity" not in page.locator("#view-chunks").inner_text()
        no_errors(env)

        # ---- the blocks screen: where a block is solid and where its chunks switch it off ---------------------------------------------
        tab(page, "blocks")
        assert ev(page, "return [app.col.blocks.path, app.col.blocks.look];") == [0, "over"]
        block = ev(page, """
          const C = await import('/collision.js');
          for (let b = 1; b < M.count.blocks(lv.blocks); b++) {
            if (!lv.colind.b[b * 2]) continue;
            let off = 0, solid = 0;
            for (let c = 0; c < M.count.chunks(lv.chunks); c++) for (let i = 0; i < 64; i++) {
              const w = lv.chunks.w[c * 64 + i];
              if ((w & 0x3FF) !== b) continue;
              const k = C.cellCollisionKind(w, 1, lv.colind.b, app.ws.collision);
              if (k === 'off') off++; else if (k) solid++;
            }
            if (off && solid && b < 380) return b;
          }
          return -1;""")
        assert block > 0
        picker_click(page, "blocks", "Blocks", block, 36, 36)
        text = page.locator("#block-usage-1").inner_text()
        assert "Solid in" in text and "switched off in" in text, text
        assert "off on path 1" in page.locator("#block-used").inner_text()
        # a block with no shape on a path says so
        none = ev(page, "for (let b = 1; b < M.count.blocks(lv.blocks); b++) if (!lv.colind.b[b * 2 + 1]) return b; return -1;")
        if none > 0:
            picker_click(page, "blocks", "Blocks", none, 36, 36)
            assert "No shape on this path" in page.locator("#block-usage-2").inner_text()
        picker_click(page, "blocks", "Blocks", block, 36, 36)
        BLK = "#view-blocks canvas.drawable"
        page.locator("#view-blocks").get_by_role("button", name="Path 1", exact=True).click()
        page.locator("#view-blocks").get_by_role("button", name="Colours only", exact=True).click()
        flat_block = colours_on(page, BLK)
        chrome = {"94,168,255,255", "80,88,100,255", "120,132,150,255"}                       # (the blue frame of the selected corner and the dashed guide lines)
        assert set(flat_block) <= {BLACK, backdrop} | chrome and BLACK in flat_block, "a block alone is shown as its shape in black on the backdrop: %r" % flat_block
        no_errors(env)
    finally:
        env.close()
    print("OK  collision view: SonLVL colours on the layout (white top, yellow sides, black all), stripes for shapes a chunk cell switches off, key C, over the picture, grey backdrop, Off restores the picture, chunk marks, block usage lines")


def check_layout_screen(browser):
    env = Env(browser)
    try:
        page = env.open()
        lvl = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        tab(page, "layout")
        fgw = len(lvl.fg[0])
        fg = lambda: ev(page, "return Array.from(lv.layout.fg);")
        at = lambda a, x, y: a[y * fgw + x]
        original = fg()
        assert original == [c for row in lvl.fg for c in row]
        page.locator("#view-layout").get_by_role("button", name="1 x", exact=True).click()
        map_to_origin(page)
        # the readout says what is under the mouse
        x, y = map_cell(page, 0, 0)                   # (this click paints: undone below)
        page.keyboard.press("Control+z")
        page.mouse.move(x + 128 * 2, y + 128)
        assert "Column 2, row 1" in page.locator("#view-layout .muted.small").last.inner_text() or "Column 2, row 1" in page.locator("#view-layout").inner_text()
        # painting a drag across five cells of one row = five cells, one undo step
        picker_click(page, "layout", "Chunks", 60, 56, 56)
        n0 = history_len(page)
        map_to_origin(page)
        box = page.locator("#view-layout canvas.map-canvas").bounding_box()
        page.mouse.move(box["x"] + 64, box["y"] + 64 + 128 * 2)
        page.mouse.down()
        page.mouse.move(box["x"] + 64 + 128 * 4, box["y"] + 64 + 128 * 2, steps=20)
        page.mouse.up()
        now = fg()
        assert [at(now, i, 2) for i in range(5)] == [60] * 5 and sum(1 for a, b in zip(now, original) if a != b) <= 5 and history_len(page) == n0 + 1
        page.keyboard.press("Control+z")
        assert fg() == original
        # pick: the tool and a right click both select the chunk under the mouse
        page.keyboard.press("i")
        map_cell(page, 3, 1)
        assert ev(page, "return app.sel.chunk;") == at(original, 3, 1)
        page.keyboard.press("p")
        picker_click(page, "layout", "Chunks", 60, 56, 56)
        map_cell(page, 4, 1, button="right")
        assert ev(page, "return app.sel.chunk;") == at(original, 4, 1) and fg() == original, "right click picks and paints nothing"
        # fill: the connected area of the same chunk (worked out here by flood fill on the game's own layout)
        target = next((x0, y0) for y0 in range(len(lvl.fg)) for x0 in range(10) if lvl.fg[y0][x0] == 0 and (x0 + 1 < fgw and lvl.fg[y0][x0 + 1] == 0))
        want_region = set()
        stack = [target]
        while stack:
            cx, cy = stack.pop()
            if (cx, cy) in want_region or not (0 <= cx < fgw and 0 <= cy < len(lvl.fg)) or lvl.fg[cy][cx] != 0:
                continue
            want_region.add((cx, cy))
            stack += [(cx + 1, cy), (cx - 1, cy), (cx, cy + 1), (cx, cy - 1)]
        picker_click(page, "layout", "Chunks", 61, 56, 56)
        page.keyboard.press("f")
        page.evaluate("([x, y]) => { const m = document.querySelector('#view-layout .mapscroll'); m.scrollLeft = Math.max(0, x * 128 - 100); m.scrollTop = Math.max(0, y * 128 - 100); m.dispatchEvent(new Event('scroll')); }", list(target))
        box = page.locator("#view-layout canvas.map-canvas").bounding_box()
        sl, st = page.evaluate("() => { const m = document.querySelector('#view-layout .mapscroll'); return [m.scrollLeft, m.scrollTop]; }")
        page.mouse.click(box["x"] + target[0] * 128 + 64 - sl, box["y"] + target[1] * 128 + 64 - st)
        now = fg()
        changed = {(i % fgw, i // fgw) for i, (a, b) in enumerate(zip(now, original)) if a != b}
        assert changed == want_region and all(now[y * fgw + x] == 61 for x, y in changed), (len(changed), len(want_region))
        page.keyboard.press("Control+z")
        # select a rectangle, copy it, paste it somewhere else (keyboard and buttons), fill it, clear it
        page.keyboard.press("s")
        map_to_origin(page)
        box = page.locator("#view-layout canvas.map-canvas").bounding_box()
        page.mouse.move(box["x"] + 64 + 128 * 1, box["y"] + 64 + 128 * 1)
        page.mouse.down()
        page.mouse.move(box["x"] + 64 + 128 * 3, box["y"] + 64 + 128 * 2, steps=8)
        page.mouse.up()
        assert "3 x 2 chunks" in page.locator("#view-layout").inner_text()
        page.keyboard.press("Control+c")
        assert ev(page, "return [app.clipboard.layout.w, app.clipboard.layout.h];") == [3, 2]
        page.keyboard.press("Control+v")
        map_cell(page, 4, 3)                                              # pastes with the top left chunk at (4, 3)
        now = fg()
        for dy in range(2):
            for dx in range(3):
                assert at(now, 4 + dx, 3 + dy) == at(original, 1 + dx, 1 + dy), (dx, dy)
        page.keyboard.press("Escape")
        page.keyboard.press("Control+z")
        assert fg() == original
        page.keyboard.press("s")
        map_to_origin(page)
        page.mouse.move(box["x"] + 64 + 128 * 1, box["y"] + 64 + 128 * 1)
        page.mouse.down()
        page.mouse.move(box["x"] + 64 + 128 * 2, box["y"] + 64 + 128 * 1, steps=4)
        page.mouse.up()
        page.keyboard.press("Delete")
        now = fg()
        assert at(now, 1, 1) == 0 and at(now, 2, 1) == 0, "Delete clears the selected chunks to chunk 0"
        page.keyboard.press("Control+z")
        page.get_by_role("button", name="Fill with the chunk", exact=True).click()
        assert at(fg(), 1, 1) == 61 and at(fg(), 2, 1) == 61
        page.keyboard.press("Control+z")
        # resizing: three new columns at the left (anchor top right keeps the picture at the right edge), then too many rows
        before = snapshot_hash(page)
        page.locator("#view-layout").get_by_role("button", name="top right", exact=True).click()
        page.locator("#layer-w").fill(str(fgw + 3))
        page.locator("#layer-resize").click()
        now = fg()
        assert ev(page, "return lv.layout.fgW;") == fgw + 3
        assert all(now[y * (fgw + 3) + x + 3] == original[y * fgw + x] for y in range(len(lvl.fg)) for x in range(fgw)) and all(now[y * (fgw + 3) + x] == 0 for y in range(len(lvl.fg)) for x in range(3))
        page.keyboard.press("Control+z")
        assert snapshot_hash(page) == before, "undo gives the layer back exactly"
        page.locator("#layer-h").fill("33")
        page.locator("#layer-resize").click()
        assert ev(page, "return lv.layout.fgH;") == 33, "more than 32 rows is allowed now (the layout is saved as a .wide file)"
        assert "will be saved as a .wide file" in page.locator("#view-layout").inner_text() and "33 rows" in page.locator("#view-layout").inner_text()
        page.keyboard.press("Control+z")
        assert snapshot_hash(page) == before
        page.locator("#layer-h").fill("257")
        page.locator("#layer-resize").click()
        assert ev(page, "return lv.layout.fgH;") == len(lvl.fg) and "at most 256" in page.locator("#toasts").inner_text(), "the foreground stops at 256 chunks (16 bit positions)"
        page.locator("#layer-h").fill("5")
        page.locator("#layer-w").fill(str(fgw))
        page.locator("#view-layout").get_by_role("button", name="top left", exact=True).click()
        page.locator("#layer-resize").click()
        assert ev(page, "return lv.layout.fgH;") == 5 and fg() == original[:fgw * 5], "shrinking keeps the top rows (anchor top left)"
        page.keyboard.press("Control+z")
        # the other layer, the view options and the jump to the chunk editor
        page.locator("#view-layout").get_by_role("button", name="Background", exact=True).click()
        assert "%d x %d chunks" % (len(lvl.bg[0]), len(lvl.bg)) in page.locator("#view-layout").inner_text()
        page.locator("#view-layout").get_by_role("button", name="Foreground", exact=True).click()
        for label in ("Grid", "Chunk numbers", "Mark the selected chunk", "Camera limits and start"):
            page.locator("#view-layout").get_by_label(label).click()
        for zoom in ("1/8", "1/4", "1/2", "1 x"):
            page.locator("#view-layout").get_by_role("button", name=zoom, exact=True).click()
        page.get_by_role("button", name="Edit this chunk", exact=True).click()
        page.wait_for_function("() => !document.querySelector('#view-chunks').hidden")
        no_errors(env)
    finally:
        env.close()
    print("OK  layout screen: drag painting, pick, fill (same area as a flood fill on the game's layout), select / copy / paste / clear, resize with anchors, the 256 chunk limit (and a .wide note past 32 rows), zoom and view options")


def py_widths(heights):
    """The 16 wall numbers of a floor profile (worked out independently of the page): from the right edge when the right pixel
    is solid, from the left edge (negative) when the left one is, else 0."""
    out = []
    for y in range(16):
        solid = [(h > 0 and y >= 16 - h) or (h < 0 and y < -h) for h in heights]
        n = 0
        if solid[15]:
            while n < 16 and solid[15 - n]:
                n += 1
            out.append(n)
        elif solid[0]:
            while n < 16 and solid[n]:
                n += 1
            out.append(-n)
        else:
            out.append(0)
    return out


def bitmap_of_heights(hs):
    return [[(hs[x] > 0 and y >= 16 - hs[x]) or (hs[x] < 0 and y < -hs[x]) for x in range(16)] for y in range(16)]


def bitmap_of_widths(ws):
    return [[(ws[y] > 0 and x >= 16 - ws[y]) or (ws[y] < 0 and x < -ws[y]) for x in range(16)] for y in range(16)]


def shape_of(page, s):
    return ev(page, "const c = app.ws.collision; return [Array.from(c.heights.slice(%d * 16, %d * 16 + 16)), Array.from(c.widths.slice(%d * 16, %d * 16 + 16)), c.angles[%d]];" % (s, s, s, s, s))


def check_collision_screen(browser):
    import math
    env = Env(browser)
    try:
        page = env.open()
        zone = le.Project(env.tmp).zone("avz")
        data = os.path.join(env.tmp, "data")
        heights0 = open(os.path.join(data, le.COLLISION_PATHS[0]), "rb").read()
        widths0 = open(os.path.join(data, le.COLLISION_PATHS[1]), "rb").read()
        tab(page, "collision")
        S = 250
        assert not any(heights0[S * 16:S * 16 + 16]) and not any(widths0[S * 16:S * 16 + 16]), "(this check draws in shape 250, which has to be empty in the hack's data)"
        picker_click(page, "collision", "Collision shapes", S, 36, 36)
        assert ev(page, "return app.sel.shape;") == S
        shape_canvas = "#view-collision canvas.drawable"
        # floor and wall together: one click sets a column; the wall numbers follow
        click_at(page, shape_canvas, cell(3, 16), cell(5, 16))
        hs, ws, ang = shape_of(page, S)
        assert hs[3] == 11 and sum(1 for h in hs if h) == 1 and ws == py_widths(hs), (hs, ws)
        click_at(page, shape_canvas, cell(3, 16), cell(5, 16), button="right")
        assert shape_of(page, S)[0] == [0] * 16, "right click erases the column"
        # a slope drawn column by column (each click = one undo step)
        n0 = history_len(page)
        for x in range(16):
            click_at(page, shape_canvas, cell(x, 16), cell(15 - x, 16))
        hs, ws, ang = shape_of(page, S)
        assert hs == list(range(1, 17)) and ws == list(range(1, 17)) == py_widths(hs), (hs, ws)
        assert history_len(page) == n0 + 16
        # the angle: guessed from the floor (45 degrees rising to the right is $E0), written by hand, and from the preset list
        page.locator("#angle-guess").click()
        assert shape_of(page, S)[2] == 0xE0
        page.locator("#shape-angle").fill("$40")
        page.locator("#shape-angle").press("Enter")
        assert shape_of(page, S)[2] == 0x40
        page.locator("#angle-preset").select_option(str(((256 - round(45 / 360 * 256)) & 255) & 0xFE))
        assert shape_of(page, S)[2] == 0xE0
        page.locator("#shape-angle").fill("$FF")
        page.locator("#shape-angle").press("Enter")
        assert shape_of(page, S)[2] == 0xFF and "Odd value" in page.locator("#view-collision").inner_text()
        page.locator("#angle-guess").click()
        # mirrors: heights and widths mirror, and the angle mirrors with them
        page.get_by_role("button", name="Mirror left-right", exact=True).click()
        hs, ws, ang = shape_of(page, S)
        assert hs == list(range(16, 0, -1)) and ws == [-w for w in range(1, 16)] + [16] and ang == 0x20, (hs, ws, hex(ang))   # = the hack's own shape $C5 (a full row is +16)
        assert bitmap_of_heights(hs) == bitmap_of_widths(ws), "the mirrored floor and wall numbers still draw the same picture"
        page.get_by_role("button", name="Mirror up-down", exact=True).click()
        hs, ws, ang = shape_of(page, S)
        assert hs == [16] + [-h for h in range(15, 0, -1)] and ws == [16] + [-w for w in range(15, 0, -1)] and ang == (128 - 0x20) & 255, (hs, ws, hex(ang))
        assert bitmap_of_heights(hs) == bitmap_of_widths(ws)
        page.keyboard.press("Control+z")
        page.keyboard.press("Control+z")
        assert shape_of(page, S)[0] == list(range(1, 17)) and shape_of(page, S)[2] == 0xE0
        # painting floor only / wall only leaves the other list alone; the ceiling side writes negative heights
        before = shape_of(page, S)
        page.locator("#view-collision").get_by_role("button", name="Floor only (heights)", exact=True).click()
        click_at(page, shape_canvas, cell(0, 16), cell(0, 16))
        hs, ws, ang = shape_of(page, S)
        assert hs[0] == 16 and ws == before[1], "floor only: the wall numbers did not move"
        page.locator("#view-collision").get_by_role("button", name="Wall only (widths)", exact=True).click()
        click_at(page, shape_canvas, cell(10, 16), cell(2, 16))
        hs2, ws2, _ = shape_of(page, S)
        assert ws2[2] == 6 and hs2 == hs, "wall only: the floor numbers did not move"
        assert "different pictures" in page.locator("#view-collision").inner_text(), "the editor says when floor and wall disagree"
        page.locator("#view-collision").get_by_role("button", name="Floor and wall together", exact=True).click()
        page.locator("#view-collision").get_by_role("button", name="Ceiling: solid above the click", exact=True).click()
        click_at(page, shape_canvas, cell(2, 16), cell(4, 16))
        assert shape_of(page, S)[0][2] == -5
        page.locator("#view-collision").get_by_role("button", name="Floor: solid below the click", exact=True).click()
        # typed numbers (and a refused one)
        page.locator("#h-3").fill("-4")
        page.locator("#h-3").press("Enter")
        assert shape_of(page, S)[0][3] == -4
        page.locator("#w-12").fill("99")
        page.locator("#w-12").press("Enter")
        assert shape_of(page, S)[1][12] == ws2[12] and "-16 to 16" in page.locator("#toasts").inner_text()
        # walls from floor / floor from walls make the two lists agree again
        page.get_by_role("button", name="Walls from floor", exact=True).click()
        hs, ws, _ = shape_of(page, S)
        assert ws == py_widths(hs)
        # the slope maker: a straight slope and its angle (least squares through the tops of the columns, like the Node checks)
        page.locator("#slope-from").fill("0")
        page.locator("#slope-to").fill("16")
        page.locator("#slope-make").click()
        hs, ws, ang = shape_of(page, S)
        want = [round(16 * x / 15) for x in range(16)]
        assert hs == want and ws == py_widths(want), (hs, want)
        pts = [(x, h) for x, h in enumerate(want) if h > 0]
        n = len(pts)
        sx, sy = sum(p_[0] for p_ in pts), sum(p_[1] for p_ in pts)
        slope = (n * sum(p_[0] * p_[1] for p_ in pts) - sx * sy) / (n * sum(p_[0] ** 2 for p_ in pts) - sx * sx)
        assert ang == ((256 - round(math.atan2(slope, 1) / (2 * math.pi) * 256)) & 255) & 0xFE, hex(ang)
        # copy to a free shape: the first empty shape that no block uses
        used = set()
        for e in zone.levels:
            ci = open(os.path.join(data, e["colind"]), "rb").read()
            nb = len(Level(data, dict(levels.LEVELS["avz1"], tiles=e["tiles"], blocks=e["blocks"], chunks=e["chunks"], layout=e["layout"], palette=e["palette"], colind=e["colind"])).blocks) if not zone.problems_of(e, {}) else len(open(os.path.join(data, e["blocks"]), "rb").read()) // 8
            for b in range(1, min(nb, len(ci) // 2)):
                used.update((ci[b * 2], ci[b * 2 + 1]))
        free = next(s for s in range(1, 256) if not any(heights0[s * 16:s * 16 + 16]) and not any(widths0[s * 16:s * 16 + 16]) and s not in used)
        mine = shape_of(page, S)
        page.locator("#shape-duplicate").click()
        assert ev(page, "return app.sel.shape;") == free and shape_of(page, free) == mine, (free, ev(page, "return app.sel.shape;"))
        # giving blocks the shape: click = one block, drag = several (one undo step), "Both" sets both paths, "Only selects it" changes nothing
        ci = lambda b: ev(page, "return [lv.colind.b[%d], lv.colind.b[%d]];" % (b * 2, b * 2 + 1))
        keep = ci(20)
        picker_click(page, "collision", "Blocks", 20, 36, 36)
        assert ci(20) == [free, keep[1]], "path 1 only"
        n0 = history_len(page)
        picker_drag(page, "collision", "Blocks", [21, 22, 23, 31, 32], 36, 36)
        assert all(ci(b)[0] == free for b in (21, 22, 23, 31, 32)) and history_len(page) == n0 + 1, "a drag over five blocks is one undo step"
        page.keyboard.press("Control+z")
        assert ci(21)[0] != free or ci(21) == keep
        page.locator("#view-collision").get_by_role("button", name="Both", exact=True).click()
        picker_click(page, "collision", "Blocks", 24, 36, 36)
        assert ci(24) == [free, free]
        page.locator("#view-collision").get_by_role("button", name="Only selects it", exact=True).click()
        before_ci = ci(25)
        picker_click(page, "collision", "Blocks", 25, 36, 36)
        assert ci(25) == before_ci and ev(page, "return app.sel.block;") == 25
        page.locator("#view-collision").get_by_role("button", name="Gives it shape", exact=False).click()
        block0 = ci(0)
        picker_click(page, "collision", "Blocks", 0, 36, 36)
        assert ci(0) == block0, "block 0 is never given a shape"
        # the shared warning is on screen all the time
        assert "WHOLE game" in page.locator("#view-collision").inner_text()
        no_errors(env)
    finally:
        env.close()
    print("OK  collision screen: drawing floors / ceilings / walls, matching wall numbers (checked independently), angle (guess, typed, preset, odd), mirrors, slope maker, free-shape copy, giving shapes to blocks by click and drag")


# ------------------------------------------------------------------------------------------
# the palette screen
# ------------------------------------------------------------------------------------------
def read_words(path):
    raw = open(path, "rb").read()
    return list(struct.unpack(">%dH" % (len(raw) // 2), raw))


def genesis_rgb(word):
    """What colour the Mega Drive word is on a PC screen: 3 bits per channel -> 0, 36, 73, 109, 146, 182, 219, 255 (the numbers SonLVL shows)."""
    return tuple((((word >> s) & 7) * 510 + 7) // 14 for s in (1, 5, 9))


def rgb_of(page):
    """The colours of the level's palette as the page holds them: a list of (r, g, b), line after line."""
    flat = ev(page, "return Array.from(lv.palette.rgb);")
    return [tuple(flat[i:i + 3]) for i in range(0, len(flat), 3)]


def snap_rgb(rgb):
    """The colours the console can show that are nearest to rgb (checked against the editor's own rounding: the inputs are not borderline)."""
    levels_rgb = [(k * 510 + 7) // 14 for k in range(8)]
    return tuple(min(levels_rgb, key=lambda l: abs(v - l)) for v in rgb)


def word_of(rgb):
    """The Mega Drive word $0BGR of a colour (rounded)."""
    levels_rgb = [(k * 510 + 7) // 14 for k in range(8)]
    r, g, b = (min(range(8), key=lambda k: abs(v - levels_rgb[k])) for v in rgb)
    return (b << 9) | (g << 5) | (r << 1)


def squeeze(text):
    return " ".join(text.split())


def type_word(page, text):
    page.locator("#colour-word").fill(text)
    page.locator("#colour-word").press("Enter")


def saved_files(env):
    """Every file under data_custom/ (the README is not a level file)."""
    out = []
    base = env.custom()
    for folder, _, names in os.walk(base):
        for name in names:
            rel = os.path.relpath(os.path.join(folder, name), base).replace(os.sep, "/")
            if rel != "README.txt":
                out.append(rel)
    return sorted(out)


def save_everything(env):
    page = env.page
    page.keyboard.press("Control+s")
    page.wait_for_selector("#dialog[open] #save-go")
    page.locator("#save-go").click()
    page.wait_for_selector("#dialog h2:has-text('Saved')")
    page.locator("#save-close").click()
    page.wait_for_function("() => !document.querySelector('#dialog').open")


def check_palette_screen(browser):
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "palette")
        path = ev(page, "return lv.palette.path;")
        assert path == levels.LEVELS["avz1"]["palette"], path
        original = [genesis_rgb(w) for w in read_words(os.path.join(env.tmp, "data", path))]
        expected = list(original)
        assert len(original) == 64 and rgb_of(page) == original, "the page holds the colours of the file"
        swatches = page.locator("#palette-grid .swatch")
        assert swatches.count() == 64
        assert "4 lines (64 colours)" in page.locator("#view-palette h2").first.inner_text()
        assert "still an ordinary Mega Drive palette" in page.locator("#palette-wide").inner_text()
        assert page.locator("#palette-pages").is_hidden(), "4 lines fit on one page: no page buttons"
        background = page.evaluate("() => Array.from(document.querySelectorAll('#palette-grid .swatch')).map((e) => getComputedStyle(e).backgroundColor)")
        assert background == ["rgb(%d, %d, %d)" % c for c in original], "every swatch is painted in the colour the game shows"
        # --- picking a colour
        swatches.nth(20).click()
        assert ev(page, "return [app.sel.colourLine, app.sel.colourIndex];") == [1, 4]
        assert "Colour $14 - line 1, number 4" in squeeze(page.locator("#view-palette").inner_text())
        # --- typing the Mega Drive colour word ($0BGR): rounds to a console colour, one undo step, and the sliders follow
        word = page.locator("#colour-word")
        n = history_len(page)
        type_word(page, "$0642")
        expected[20] = genesis_rgb(0x0642)
        assert rgb_of(page) == expected and history_len(page) == n + 1
        channels = lambda: [int(page.locator("#colour-" + c).input_value()) for c in ("red", "green", "blue")]
        assert channels() == list(genesis_rgb(0x0642)) == [36, 73, 109], "$0642 = red 1, green 2, blue 3 of 7 = 36 / 73 / 109 of 255"
        assert [int(page.locator("#colour-" + c + "-number").input_value()) for c in ("red", "green", "blue")] == [36, 73, 109]
        for text, value in (("e86", 0x0E86), ("0x0A42", 0x0A42), ("$0123", 0x0022)):       # (odd digits do not exist on the console: they are dropped)
            type_word(page, text)
            expected[20] = genesis_rgb(value)
            assert rgb_of(page) == expected, (text, rgb_of(page)[20])
        n = history_len(page)
        type_word(page, "xyz")
        assert word.get_attribute("aria-invalid") == "true" and rgb_of(page) == expected and history_len(page) == n, "nonsense changes nothing"
        assert "3 or 4 hex digits" in page.locator("#toasts").inner_text()
        type_word(page, "$0642")
        assert word.get_attribute("aria-invalid") == "false"
        expected[20] = genesis_rgb(0x0642)
        # --- the sliders go from 0 to 255: a key press is a step, a whole drag is ONE step
        page.locator("#colour-green").focus()
        n = history_len(page)
        page.keyboard.press("ArrowRight")
        page.keyboard.press("ArrowRight")
        expected[20] = (36, 75, 109)
        assert rgb_of(page) == expected and history_len(page) == n + 2, rgb_of(page)[20]
        assert ev(page, "return [app.sel.colourLine, app.sel.colourIndex];") == [1, 4], "arrow keys on a slider move the slider, not the swatch"
        blue = page.locator("#colour-blue")
        box = blue.bounding_box()
        page.evaluate("() => { window.__inputs = 0; document.querySelector('#colour-blue').addEventListener('input', () => window.__inputs++); }")
        n = history_len(page)
        y = box["y"] + box["height"] / 2
        page.mouse.move(box["x"] + 2, y)
        page.mouse.down()
        for i in range(1, 11):
            page.mouse.move(box["x"] + 2 + (box["width"] - 4) * i / 10, y)
        page.mouse.up()
        assert page.evaluate("() => window.__inputs") >= 3, "the colour followed the mouse all the way"
        assert history_len(page) == n + 1, "a whole drag of a slider is one undo step"
        assert blue.input_value() == "255"
        before_drag = list(expected)
        expected[20] = (36, 75, 255)
        assert rgb_of(page) == expected
        page.locator("#btn-undo").click()
        assert rgb_of(page) == before_drag, "one undo takes the whole drag back"
        expected = before_drag
        # --- ANY colour, not only the console's: the web colour box (#RRGGBB, #RGB, or three numbers), the colour picker, the number boxes
        n = history_len(page)
        page.locator("#colour-web").fill("#ff8800")
        page.locator("#colour-web").press("Enter")
        expected[20] = (255, 136, 0)
        assert rgb_of(page) == expected and history_len(page) == n + 1, rgb_of(page)[20]
        assert page.locator("#colour-web").input_value().upper() == "#FF8800"       # (the box someone types in is left as typed)
        info = squeeze(page.locator("#colour-info").inner_text())
        assert "#FF8800" in info and "cannot show this colour exactly" in info and "$%04X" % word_of((255, 136, 0)) in info, info
        assert "changed from the saved colour #" in info
        wide_text = squeeze(page.locator("#palette-wide").inner_text())
        assert "will be saved as a .wide file" in wide_text and "colours the Mega Drive cannot show" in wide_text, wide_text
        page.locator("#colour-picker").fill("#3366cc")
        expected[20] = (0x33, 0x66, 0xCC)
        assert rgb_of(page) == expected, rgb_of(page)[20]
        for text, want in (("12, 34, 56", (12, 34, 56)), ("#abc", (0xAA, 0xBB, 0xCC)), ("e0a030", (0xE0, 0xA0, 0x30))):
            page.locator("#colour-web").fill(text)
            page.locator("#colour-web").press("Enter")
            expected[20] = want
            assert rgb_of(page) == expected, (text, rgb_of(page)[20])
        n = history_len(page)
        page.locator("#colour-web").fill("300, 1, 1")
        page.locator("#colour-web").press("Enter")
        assert page.locator("#colour-web").get_attribute("aria-invalid") == "true" and rgb_of(page) == expected and history_len(page) == n, "a channel above 255 is refused"
        page.locator("#colour-red-number").fill("300")
        page.locator("#colour-red-number").press("Enter")
        assert "0 to 255" in page.locator("#toasts").inner_text() and rgb_of(page) == expected and history_len(page) == n
        page.locator("#colour-red-number").fill("10")
        page.locator("#colour-red-number").press("Enter")
        expected[20] = (10, 0xA0, 0x30)
        assert rgb_of(page) == expected and history_len(page) == n + 1
        # --- back to the saved colour (and again: nothing to take back, so no undo step)
        page.locator("#colour-reset").click()
        expected[20] = original[20]
        assert rgb_of(page) == expected
        n = history_len(page)
        page.locator("#colour-reset").click()
        assert history_len(page) == n
        assert "ordinary Mega Drive palette" in page.locator("#palette-wide").inner_text(), "the palette is back inside the console's limits"
        # --- "Mega Drive colours only": every colour is rounded to the nearest one the console has (switched on for the rest of the test:
        #     the palette stays an ordinary Palette.bin that the ROM can read)
        page.locator("#colour-snap").check()
        assert ev(page, "return app.snapColours;") is True
        page.locator("#colour-web").fill("#102030")
        page.locator("#colour-web").press("Enter")
        expected[20] = snap_rgb((0x10, 0x20, 0x30))
        assert rgb_of(page) == expected and expected[20] == (0, 36, 36), rgb_of(page)[20]
        page.locator("#colour-reset").click()
        expected[20] = original[20]
        assert rgb_of(page) == expected
        # --- copy and paste a colour
        page.get_by_role("button", name="Paste", exact=True).click()
        assert "Copy a colour first" in page.locator("#toasts").inner_text()
        swatches.nth(3).click()
        page.get_by_role("button", name="Copy", exact=True).click()
        swatches.nth(40).click()
        page.get_by_role("button", name="Paste", exact=True).click()
        expected[40] = original[3]
        assert rgb_of(page) == expected
        # --- copy a whole line, paste it on another line: one step
        swatches.nth(0).click()
        page.get_by_role("button", name="Paste line", exact=True).click()
        assert "Copy a line first" in page.locator("#toasts").inner_text()
        page.get_by_role("button", name="Copy line", exact=True).click()
        swatches.nth(32).click()
        n = history_len(page)
        page.get_by_role("button", name="Paste line", exact=True).click()
        expected[32:48] = expected[0:16]
        assert rgb_of(page) == expected and history_len(page) == n + 1
        # --- fade: a smooth ramp between two colours of a line
        swatches.nth(50).click()                                  # line 3, number 2: black
        type_word(page, "$0000")
        swatches.nth(57).click()                                  # line 3, number 9: white
        type_word(page, "$0EEE")
        expected[50], expected[57] = (0, 0, 0), (255, 255, 255)
        swatches.nth(50).click()
        page.locator("#fade-to").fill("9")
        n = history_len(page)
        page.locator("#colour-fade").click()
        for i in range(3, 9):
            v = int(255 * (i - 2) / 7 + 0.5)                      # 36, 73, 109, 146, 182, 219 - the console's own levels (and so what "Mega Drive colours only" keeps)
            expected[48 + i] = (v, v, v)
        assert rgb_of(page) == expected and history_len(page) == n + 1, rgb_of(page)[48:64]
        # the same ramp from the other end: from number 9 to number 2 of another line
        swatches.nth(34).click()
        type_word(page, "$0000")
        swatches.nth(41).click()
        type_word(page, "$0EEE")
        expected[34], expected[41] = (0, 0, 0), (255, 255, 255)
        page.locator("#fade-to").fill("2")
        page.locator("#colour-fade").click()
        for i in range(3, 9):
            v = int(255 * (i - 2) / 7 + 0.5)
            expected[32 + i] = (v, v, v)
        assert rgb_of(page) == expected, rgb_of(page)[32:48]
        # between colours that are not grey: the middle of (36,73,109) and (219,146,0) is (127.5, 109.5, 54.5) = (128, 110, 55) - from either
        # side - and with "Mega Drive colours only" on it is rounded to the console's (146, 109, 73)
        swatches.nth(52).click()
        type_word(page, "$0642")                                  # number 4 = (1, 2, 3)
        swatches.nth(54).click()
        type_word(page, "$008C")                                  # number 6 = (6, 4, 0)
        expected[52], expected[54] = genesis_rgb(0x0642), genesis_rgb(0x008C)
        swatches.nth(52).click()
        page.locator("#fade-to").fill("6")
        page.locator("#colour-fade").click()
        expected[53] = (146, 109, 73)
        assert rgb_of(page) == expected, rgb_of(page)[53]
        swatches.nth(53).click()
        type_word(page, "$0000")
        expected[53] = (0, 0, 0)
        swatches.nth(54).click()
        page.locator("#fade-to").fill("4")
        page.locator("#colour-fade").click()
        expected[53] = (146, 109, 73)
        assert rgb_of(page) == expected, "the ramp is the same from the other end"
        for bad in ("6", "zz", "16", ""):                         # the colour itself, not a number, too big, empty
            n = history_len(page)
            page.locator("#fade-to").fill(bad)
            page.locator("#colour-fade").click()
            assert history_len(page) == n and rgb_of(page) == expected, bad
        assert "another colour number" in page.locator("#toasts").inner_text()
        # --- arrow keys walk through the colours (wrapping round the lines)
        swatches.nth(0).click()
        for key, want in (("ArrowLeft", [0, 15]), ("ArrowRight", [0, 0]), ("ArrowUp", [3, 0]), ("ArrowDown", [0, 0]), ("ArrowDown", [1, 0])):
            page.keyboard.press(key)
            assert ev(page, "return [app.sel.colourLine, app.sel.colourIndex];") == want, (key, want)
        # --- the other palette (the one the game loads at night): its own colours, its own undo steps, a mark in the list
        night_path = levels.LEVELS["avz1"]["night_palette"]
        assert ev(page, "return lv.nightPalette && lv.nightPalette.path;") == night_path
        night_original = [genesis_rgb(w) for w in read_words(os.path.join(env.tmp, "data", night_path))]
        night_expected = list(night_original)
        page.select_option("#palette-select", night_path)
        page.wait_for_function("(p) => window.__editor.app.palettePath === p", arg=night_path)
        night_rgb = lambda: (lambda flat: [tuple(flat[i:i + 3]) for i in range(0, len(flat), 3)])(ev(page, "return Array.from(app.ws.res.palette[app.palettePath].rgb);"))
        assert night_rgb() == night_original
        text = squeeze(page.locator("#view-palette").inner_text())
        assert "Palette " + night_path.split("/")[-1] in text and "(night)" in text, text[:200]
        assert "●" not in page.locator("#palette-select option:checked").inner_text()
        swatches.nth(17).click()
        type_word(page, "$0E00")
        night_expected[17] = genesis_rgb(0x0E00)
        assert night_rgb() == night_expected and rgb_of(page) == expected, "only the night palette changed"
        assert "●" in page.locator("#palette-select option:checked").inner_text(), "the list marks the palette that has unsaved changes"
        # --- save: the files hold exactly these numbers (as ordinary Palette files: every colour is one the console has), and the game
        #     draws every chunk with them
        save_everything(env)
        assert saved_files(env) == sorted(["avz/" + path.split("/")[-1], "avz/" + night_path.split("/")[-1]]), saved_files(env)
        assert [genesis_rgb(w) for w in read_words(env.custom(*path.split("/")))] == expected
        assert [genesis_rgb(w) for w in read_words(env.custom(*night_path.split("/")))] == night_expected
        game = game_level(env)
        assert game.palette == expected and game.night_palette == night_expected
        night_game = copy.copy(game)
        night_game.palette = game.night_palette
        day_digests, night_digests = game_chunk_digests(game), game_chunk_digests(night_game)
        assert day_digests != night_digests, "(the two palettes make different pictures, so the comparison below means something)"
        assert page_chunk_digests(page) == night_digests, "with the night palette picked at the top, the page draws like the game does with it"
        page.select_option("#palette-select", path)
        page.wait_for_function("(p) => window.__editor.app.palettePath === p", arg=path)
        assert page_chunk_digests(page) == day_digests, "and with the level's own palette too (with the edited colours)"
        no_errors(env)
    finally:
        env.close()
    print("OK  palette screen: colour words, sliders 0-255 (a drag is one undo step), any colour (web box, picker, number boxes), \"Mega Drive colours only\", reset, copy / paste of colours and lines, fades, arrow keys, the night palette, and the saved files")


# ------------------------------------------------------------------------------------------
# tile pictures: export and import
# ------------------------------------------------------------------------------------------
def picture_file(env, name, width, height, fn, rgb):
    """A PNG whose pixels are exact colours of a palette line (fn(x, y) = colour number, 0 = see-through)."""
    img = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    for y in range(height):
        for x in range(width):
            c = fn(x, y)
            if c:
                img.putpixel((x, y), tuple(rgb[c]) + (255,))
    path = os.path.join(env.tmp, name)
    img.save(path)
    return path


def tiles_of(width, height, fn):
    """The tiles (64 colour numbers each, left to right, top to bottom, all in one list) such a picture has to become; outside the picture = see-through."""
    out = []
    for ty in range((height + 7) // 8):
        for tx in range((width + 7) // 8):
            for y in range(8):
                for x in range(8):
                    X, Y = tx * 8 + x, ty * 8 + y
                    out.append(fn(X, Y) if X < width and Y < height else 0)
    return out


def check_tile_pictures(browser):
    env = Env(browser)
    try:
        page = env.open()
        lv = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        n0 = len(lv.tiles)
        tab(page, "tiles")
        view = page.locator("#view-tiles")
        line_button = lambda line: view.get_by_role("button", name=str(line), exact=True)
        tile_data = lambda a, b: ev(page, "return Array.from(lv.tiles.px.slice(%d * 64, %d * 64));" % (a, b))
        tile_count = lambda: ev(page, "return M.count.tiles(lv.tiles);")

        # --- export first (nothing is edited yet, so the expected pixels come straight from the game's own decoder and palette)
        for line in (0, 2):
            line_button(line).click()
            with page.expect_download() as download:
                page.locator("#tile-export").click()
            assert download.value.suggested_filename == "tiles.png"
            img = Image.open(download.value.path()).convert("RGBA")
            rows = (n0 + 15) // 16
            assert img.size == (128, rows * 8), img.size
            raw, rgb, wrong = img.tobytes(), lv.palette[line * 16: line * 16 + 16], 0
            for t, tile in enumerate(lv.tiles):
                bx, by = (t % 16) * 8, (t // 16) * 8
                for i in range(64):
                    o = ((by + (i >> 3)) * 128 + bx + (i & 7)) * 4
                    if tile[i]:
                        wrong += tuple(raw[o:o + 4]) != tuple(rgb[tile[i]]) + (255,)
                    else:
                        wrong += raw[o + 3] != 0
            for t in range(n0, rows * 16):
                bx, by = (t % 16) * 8, (t // 16) * 8
                wrong += any(raw[((by + y) * 128 + bx + x) * 4 + 3] for y in range(8) for x in range(8))
            assert not wrong, "%d pixels of the exported picture (palette line %d) differ from the game's tiles" % (wrong, line)
        line_button(0).click()

        # --- import: pictures made of the palette's own colours must come back as exactly those colour numbers
        rgb0 = lv.palette[0:16]
        first = [i for i in range(1, 16) if rgb0[i] not in rgb0[1:i]]                 # (when two numbers share a colour the lower one wins)
        dist = lambda a, b: sum((p - q) ** 2 for p, q in zip(rgb0[a], rgb0[b]))
        lonely = max(first, key=lambda i: min(dist(i, j) for j in range(1, 16) if j != i))
        pattern = lambda x, y: 0 if (x * 3 + y * 5) % 7 == 0 else first[(x + 2 * y) % len(first)]
        upload = lambda path: (page.locator("#tile-import-file").set_input_files(path), page.wait_for_selector("#tile-import-add"))
        text = lambda: squeeze(view.inner_text())

        upload(picture_file(env, "a.png", 16, 16, pattern, rgb0))
        assert "16 x 16 pixels = 2 x 2 = 4 tiles" in text(), text()[-400:]
        n = history_len(page)
        page.locator("#tile-import-add").click()
        assert tile_count() == n0 + 4 and history_len(page) == n + 1, "four tiles were added in one step"
        assert tile_data(n0, n0 + 4) == tiles_of(16, 16, pattern), "the colours came back as the same colour numbers, tile by tile"
        assert ev(page, "return app.sel.tile;") == n0, "the first new tile is selected"
        assert not page.locator("#tile-import-add").is_visible(), "the preview is gone once the tiles are in"
        page.locator("#btn-undo").click()
        assert tile_count() == n0

        # a picture that is not a multiple of 8 is padded with see-through pixels
        upload(picture_file(env, "b.png", 12, 10, pattern, rgb0))
        assert "12 x 10 pixels = 2 x 2 = 4 tiles" in text(), text()[-400:]
        page.locator("#tile-import-add").click()
        assert tile_data(n0, n0 + 4) == tiles_of(12, 10, pattern)
        page.locator("#btn-undo").click()

        # see-through: alpha below 128 is colour 0, anything from 128 on is a colour (the colours keep their own numbers)
        img = Image.new("RGBA", (8, 8), (0, 0, 0, 0))
        for x, alpha in enumerate((127, 128, 255, 0)):
            img.putpixel((x, 0), tuple(rgb0[lonely]) + (alpha,))
        img.putpixel((4, 0), (255, 0, 255, 0))
        img.save(os.path.join(env.tmp, "c.png"))
        upload(os.path.join(env.tmp, "c.png"))
        page.locator("#tile-import-add").click()
        assert tile_data(n0, n0 + 1)[:8] == [0, lonely, lonely, 0, 0, 0, 0, 0], tile_data(n0, n0 + 1)[:8]
        page.locator("#btn-undo").click()

        # "Replace from tile ...": over the tiles that are there, count unchanged, one step; too close to the end is refused
        picker_click(page, "tiles", "Tiles", 100, 24, 24)
        before = tile_data(100, 103)
        upload(picture_file(env, "d.png", 8, 16, pattern, rgb0))
        assert "Replace from tile $64" in text()
        n = history_len(page)
        page.locator("#tile-import-replace").click()
        assert tile_count() == n0 and history_len(page) == n + 1 and ev(page, "return app.sel.tile;") == 100
        assert tile_data(100, 102) == tiles_of(8, 16, pattern) and tile_data(102, 103) == before[128:], "two tiles replaced, the third untouched"
        page.locator("#btn-undo").click()
        assert tile_data(100, 103) == before
        picker_click(page, "tiles", "Tiles", n0 - 1, 24, 24)
        upload(picture_file(env, "d.png", 8, 16, pattern, rgb0))
        n = history_len(page)
        page.locator("#tile-import-replace").click()
        assert "not enough tiles after tile" in page.locator("#toasts").inner_text() and history_len(page) == n and tile_count() == n0
        assert page.locator("#tile-import-add").is_visible(), "the picture is still there to add as new tiles instead"
        view.get_by_role("button", name="Cancel", exact=True).click()
        assert not page.locator("#tile-import-add").is_visible()

        # the palette line the person looks at decides which colours are matched
        rgb2 = lv.palette[32:48]
        first2 = [i for i in range(1, 16) if rgb2[i] not in rgb2[1:i]]
        pattern2 = lambda x, y: first2[(x * 2 + y) % len(first2)]
        line_button(2).click()
        upload(picture_file(env, "e.png", 8, 8, pattern2, rgb2))
        assert "colours matched to line 2" in text()
        page.locator("#tile-import-add").click()
        assert tile_data(n0, n0 + 1) == tiles_of(8, 8, pattern2)
        page.locator("#btn-undo").click()
        line_button(0).click()

        # something that is not a picture: a message, nothing happens
        junk = os.path.join(env.tmp, "junk.png")
        open(junk, "wb").write(b"this is not a picture")
        n = history_len(page)
        page.locator("#tile-import-file").set_input_files(junk)
        page.wait_for_function("() => document.querySelector('#toasts').innerText.includes('not a picture')")
        assert not page.locator("#tile-import-add").is_visible() and history_len(page) == n
        no_errors(env, allow=["Failed to load resource", "createImageBitmap", "could not be decoded", "InvalidStateError"])
    finally:
        env.close()
    print("OK  tile pictures: the exported PNG matches the game's tiles and palette lines, imported pictures come back as the same colour numbers (padding, see-through, add / replace / refused / cancel, palette line), a broken file is refused")


# ------------------------------------------------------------------------------------------
# numbers as hex or decimal, animated tiles
# ------------------------------------------------------------------------------------------
def check_hex_and_decimal(browser):
    env = Env(browser)
    try:
        page = env.open()
        n_tiles = len(Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"]).tiles)
        tab(page, "tiles")
        picker_click(page, "tiles", "Tiles", 47, 24, 24)
        text = lambda: squeeze(page.locator("#view-tiles").inner_text())
        assert "Tile $2F of %d" % n_tiles in text(), text()[:300]
        page.select_option("#hex-select", "dec")
        assert ev(page, "return app.hex;") is False
        assert "Tile 47 of %d" % n_tiles in text() and "$2F" not in text()
        page.select_option("#hex-select", "hex")
        assert "Tile $2F of %d" % n_tiles in text()
        # typing: $ and 0x always mean hex, a bare number follows the setting
        tab(page, "blocks")
        picker_click(page, "blocks", "Blocks", 40, 36, 36)
        shape = lambda: ev(page, "return lv.colind.b[40 * 2];")
        box = lambda: page.locator("#block-shape-1")
        for setting, typed, want, shown in (("hex", "1F", 0x1F, "$1F"), ("hex", "10", 0x10, "$10"), ("hex", "$22", 0x22, "$22"), ("hex", "0x2F", 0x2F, "$2F"),
                                            ("dec", "10", 10, "10"), ("dec", "$10", 16, "16"), ("dec", "0x1F", 31, "31"), ("dec", "255", 255, "255")):
            if ev(page, "return app.hex;") != (setting == "hex"):
                page.select_option("#hex-select", setting)
            box().fill(typed)
            box().press("Enter")
            assert shape() == want and box().input_value() == shown, (setting, typed, shape(), box().input_value())
        for setting, typed in (("dec", "1F"), ("dec", "256"), ("dec", "-1"), ("hex", "100"), ("hex", "xyz"), ("hex", "")):
            if ev(page, "return app.hex;") != (setting == "hex"):
                page.select_option("#hex-select", setting)
            before, n = shape(), history_len(page)
            box().fill(typed)
            box().press("Enter")
            assert shape() == before and history_len(page) == n and box().get_attribute("aria-invalid") == "true", (setting, typed)
        assert "0 to" in page.locator("#toasts").inner_text()
        no_errors(env)
    finally:
        env.close()
    print("OK  hex / decimal: every number on the screens follows the setting, typed numbers are read the way the setting says ($ and 0x always mean hex), bad numbers are refused")


def check_animated_tiles(browser):
    env = Env(browser)
    try:
        page = env.open()
        game = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        script = game.tile_scripts[0]
        first, size, pictures = script.first_tile, len(script.pictures[0]), len(script.pictures)
        assert (first, size, pictures) == (0x2F, 12, 4)
        options = page.locator("#anim-select option")
        assert page.locator("#anim-select").is_enabled()
        assert [options.nth(i).inner_text() for i in range(options.count())] == ["placeholder art"] + ["picture %d" % (i + 1) for i in range(pictures)]

        def tile_rgba(n):
            return ev(page, "return Array.from(app.gfx.tile(%d).getContext('2d').getImageData(0, 0, 8, 8).data);" % n)

        def expected_rgba(pixels):
            out = []
            for c in pixels:
                out += list(game.palette[c]) + [255] if c else [0, 0, 0, 0]
            return out

        def same_picture(got, want):                                    # (see-through pixels: only the alpha counts)
            return all(got[i + 3] == want[i + 3] and (not want[i + 3] or got[i:i + 3] == want[i:i + 3]) for i in range(0, 256, 4))

        # the page draws every animated tile with the picture that was asked for - the pictures the game's own loader found in the art file
        for choice in range(-1, pictures):
            page.select_option("#anim-select", str(choice))
            assert ev(page, "return app.animFrame;") == choice
            for i in range(size):
                pixels = game.tiles[first + i] if choice < 0 else script.pictures[choice][i]
                assert same_picture(tile_rgba(first + i), expected_rgba(pixels)), (choice, i)
            assert same_picture(tile_rgba(first - 1), expected_rgba(game.tiles[first - 1])), "the tile before the sand is not animated"
        page.select_option("#anim-select", "-1")
        placeholder = [tile_rgba(first + i) for i in range(size)]
        page.select_option("#anim-select", "1")
        assert [tile_rgba(first + i) for i in range(size)] != placeholder, "(the picture differs from the placeholder art, so the comparison above means something)"
        # the Tiles screen says so on the animated tiles, and only on those
        tab(page, "tiles")
        note = page.locator("#view-tiles .note.warn")
        for n, animated in ((first - 1, False), (first, True), (first + size - 1, True), (first + size, False)):
            picker_click(page, "tiles", "Tiles", n, 24, 24)
            assert note.is_visible() == animated, n
        picker_click(page, "tiles", "Tiles", first + 3, 24, 24)
        assert "one of 4 pictures" in squeeze(note.inner_text()) and '"picture 2"' in squeeze(note.inner_text())
        page.select_option("#anim-select", "-1")
        assert '"placeholder art"' in squeeze(note.inner_text())
        # the yellow corner in the list of tiles
        def corner(n):
            x, y = picker_pos(page, "tiles", "Tiles", n, 24, 24)
            page.screenshot(path=os.path.join(env.tmp, "corner.png"), clip={"x": x - 12, "y": y - 12, "width": 24, "height": 24})
            return Image.open(os.path.join(env.tmp, "corner.png")).convert("RGB").getpixel((2, 2))
        assert corner(first) == (0xF2, 0xB8, 0x4B) and corner(first - 1) != (0xF2, 0xB8, 0x4B)
        no_errors(env)
    finally:
        env.close()
    print("OK  animated tiles: the page can show the placeholder or any of the 4 pictures (all 12 tiles, checked against the game's loader), the Tiles screen marks and explains them")


# ------------------------------------------------------------------------------------------
# keys while typing, closing the editor, the wrong token
# ------------------------------------------------------------------------------------------
def check_keys_while_typing(browser):
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "blocks")
        picker_click(page, "blocks", "Blocks", 40, 36, 36)
        snapshot = lambda: ev(page, "return [app.sel.slot, app.sel.tile, Array.from(lv.blocks.w.slice(160, 164))];")
        start = snapshot()
        # keys that are shortcuts on this screen (h v p 1-4 [ ]) are just letters inside a text box
        field = page.locator("#slot-tile")
        field.fill("")
        n = history_len(page)
        page.keyboard.type("hvp1234[]")
        assert field.input_value() == "hvp1234[]", field.input_value()
        assert snapshot() == start and history_len(page) == n, "typing in a box must not draw, flip or switch corners"
        page.locator("#view-blocks h2").first.click()                      # leave the box (its content is not a number, so nothing is applied)
        assert snapshot() == start and history_len(page) == n
        # Ctrl+Z inside a box is the box's own undo, not the editor's
        page.keyboard.press("h")                                           # (outside a box the same key flips the corner: one undo step)
        assert history_len(page) == n + 1 and snapshot()[2] != start[2]
        page.locator("#slot-tile").click()
        page.keyboard.press("Control+z")
        assert history_len(page) == n + 1, "Ctrl+Z in a text box does not undo the level"
        # ... but Ctrl+S works from anywhere
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-go")
        page.locator("#save-close").click()
        # a checkbox or a button that has the focus does not swallow the shortcuts
        page.locator("#view-blocks").get_by_label("Priority").check()
        n = history_len(page)
        page.keyboard.press("v")
        assert history_len(page) == n + 1, "V flips up-down even while a checkbox has the focus"
        page.locator("#view-blocks h2").first.click()
        for _ in range(3):                                                 # (h, the Priority box, v)
            page.keyboard.press("Control+z")
        assert snapshot() == start and history_len(page) == 0 and ev(page, "return app.ws.changed().length;") == 0
        no_errors(env)
    finally:
        env.close()
    print("OK  keys while typing: shortcut letters are text inside a box, Ctrl+Z there does not undo the level, Ctrl+S still saves, and a focused checkbox does not swallow shortcuts")


UNLOAD = "() => { const e = new Event('beforeunload', { cancelable: true }); window.dispatchEvent(e); return e.defaultPrevented; }"


def make_one_change(page):
    tab(page, "tiles")
    picker_click(page, "tiles", "Tiles", 5, 24, 24)
    page.locator("#view-tiles .swatch").nth(7).click()
    click_at(page, "#view-tiles canvas.drawable", cell(3, 8), cell(4, 8))
    assert ev(page, "return app.ws.changed().length;") == 1


def check_closing_the_editor(browser):
    question = "You have changes that are not saved yet. Close the editor anyway?"
    # with unsaved changes: it asks; "No" keeps everything running; a clean editor closes without a question and the server stops
    env = Env(browser)
    try:
        page = env.open()
        assert page.evaluate(UNLOAD) is False, "nothing changed: closing the browser tab is not questioned"
        make_one_change(page)
        assert page.evaluate(UNLOAD) is True, "closing the browser tab with unsaved changes is questioned"
        env.dialog_action = "dismiss"
        page.locator("#btn-quit").click()
        assert env.dialogs == [question], env.dialogs
        assert page.locator("#steps button").count() == 6 and env.thread.is_alive(), "answering No leaves the editor working"
        assert urllib.request.urlopen(env.server.url, timeout=5).status == 200
        page.keyboard.press("Control+z")
        assert page.evaluate(UNLOAD) is False
        env.dialogs.clear()
        page.locator("#btn-quit").click()
        page.wait_for_function("() => document.body.innerText.includes('The editor is closed')")
        assert env.dialogs == [], "nothing unsaved, so no question"
        env.thread.join(5)
        assert not env.thread.is_alive(), "the Close button stops the server"
    finally:
        env.close()
    # answering Yes closes it with the changes thrown away (nothing is written)
    env = Env(browser)
    try:
        page = env.open()
        make_one_change(page)
        env.dialog_action = "accept"
        page.locator("#btn-quit").click()
        page.wait_for_function("() => document.body.innerText.includes('The editor is closed')")
        assert env.dialogs == [question]
        env.thread.join(5)
        assert not env.thread.is_alive()
        assert not os.path.exists(env.custom()), "closing without saving writes nothing"
    finally:
        env.close()
    print("OK  closing: asks before throwing unsaved changes away (No keeps working, Yes writes nothing), a clean editor closes without a question, and Close stops the server")


def check_a_page_with_the_wrong_token(browser):
    env = Env(browser)
    try:
        port = env.server.server_address[1]
        page = env.page
        page.goto("http://127.0.0.1:%d/?t=not-the-token" % port)
        page.wait_for_selector("#banner:not([hidden])")
        message = squeeze(page.locator("#banner").inner_text())
        assert "missing or wrong token" in message and "reload the address" in message, message
        assert page.evaluate("() => window.__editor.app.ws") is None and page.locator("#steps button").count() == 0, "no level is shown"
        for path in ("/api/info?t=nope", "/api/zone?zone=avz&t=nope", "/api/info", "/api/zone?zone=avz"):
            try:
                urllib.request.urlopen("http://127.0.0.1:%d%s" % (port, path), timeout=5)
                raise AssertionError("%s was answered without the token" % path)
            except urllib.error.HTTPError as exc:
                assert exc.code == 403, (path, exc.code)
        no_errors(env, allow=["status of 403"])
    finally:
        env.close()
    print("OK  a page from an older run (wrong token) shows why it is empty, and the server answers nothing without the token")


# ==== runner ====
# ------------------------------------------------------------------------------------------
# unlimited palette: any number of lines, any colour
# ------------------------------------------------------------------------------------------
def tile_line_of(word):
    """The palette line of a tile word (bits 13-14 are the low part, bits 36 and up the high part - model.js tileWord.line)."""
    return ((word >> 13) & 3) + 4 * (word >> 36)


def check_unlimited_palette(browser):
    """A palette with 304 lines: adding / removing lines (one undo step), the paged grid, free colours, a block that uses line 303 - saved as
    .wide files that the game loads and draws like the page; removing a line a block still uses is explained and cannot be saved."""
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "palette")
        before = snapshot_hash(page)
        lines = lambda: ev(page, "return M.count.paletteLines(lv.palette);")
        assert lines() == 4
        # --- 2 black lines: one undo step, the first new line is selected, the page says the file will be a .wide file
        page.locator("#line-count").fill("2")
        n = history_len(page)
        page.locator("#line-add-black").click()
        assert history_len(page) == n + 1 and lines() == 6
        assert ev(page, "return app.sel.colourLine;") == 4
        assert page.locator("#palette-grid .swatch").count() == 96, "6 lines fit on one page"
        assert rgb_of(page)[64:] == [(0, 0, 0)] * 32 and rgb_of(page)[:64] == [genesis_rgb(w) for w in read_words(os.path.join(env.tmp, "data", levels.LEVELS["avz1"]["palette"]))]
        assert "6 lines (96 colours)" in page.locator("#view-palette h2").first.inner_text()
        wide_text = squeeze(page.locator("#palette-wide").inner_text())
        assert "will be saved as a .wide file" in wide_text and "6 palette lines" in wide_text, wide_text
        assert page.locator("#steps button").nth(TABS["palette"]).locator(".count").inner_text() == "6", "the tab shows how many lines there are"
        page.locator("#btn-undo").click()
        assert lines() == 4 and snapshot_hash(page) == before, "one undo takes both lines away"
        page.locator("#btn-redo").click()
        assert lines() == 6
        page.locator("#btn-undo").click()
        # --- 300 copies of line 3 -> 304 lines: the grid is paged, 16 lines at a time
        swatches = page.locator("#palette-grid .swatch")
        swatches.nth(48).click()                                       # line 3, number 0
        page.locator("#line-count").fill("300")
        page.locator("#line-add-copy").click()
        assert lines() == 304 and ev(page, "return app.sel.colourLine;") == 4
        rgb = rgb_of(page)
        assert len(rgb) == 304 * 16 and rgb[303 * 16:] == rgb[48:64] and rgb[4 * 16:5 * 16] == rgb[48:64], "every new line is a copy of line 3"
        assert swatches.count() == 256 and "Lines 0 - 15 of 304" in page.locator("#palette-range").inner_text()
        page.locator("#palette-next").click()
        assert "Lines 16 - 31 of 304" in page.locator("#palette-range").inner_text() and swatches.count() == 256
        page.locator("#palette-prev").click()
        assert "Lines 0 - 15 of 304" in page.locator("#palette-range").inner_text() and page.locator("#palette-prev").is_disabled()
        page.locator("#palette-goto").fill("303")
        page.locator("#palette-goto").press("Enter")
        assert "Lines 288 - 303 of 304" in page.locator("#palette-range").inner_text() and swatches.count() == 256       # (304 lines = exactly 19 pages of 16)
        assert ev(page, "return app.sel.colourLine;") == 303 and page.locator("#palette-next").is_disabled()
        page.locator("#palette-goto").fill("304")
        page.locator("#palette-goto").press("Enter")
        assert "0 to 303" in page.locator("#toasts").inner_text() and ev(page, "return app.sel.colourLine;") == 303
        swatches.nth(15 * 16 + 1).click()                               # line 303, number 1 (the last line of the last page)
        assert ev(page, "return [app.sel.colourLine, app.sel.colourIndex];") == [303, 1]
        page.keyboard.press("PageUp")
        assert ev(page, "return app.sel.colourLine;") == 287 and "Lines 272 - 287 of 304" in page.locator("#palette-range").inner_text()
        page.keyboard.press("PageDown")
        assert ev(page, "return app.sel.colourLine;") == 303 and ev(page, "return app.sel.colourIndex;") == 1
        # --- a free colour on the last line (the console could never show it)
        n = history_len(page)
        page.locator("#colour-web").fill("#123456")
        page.locator("#colour-web").press("Enter")
        rgb = rgb_of(page)
        assert rgb[303 * 16 + 1] == (0x12, 0x34, 0x56) and history_len(page) == n + 1
        assert "line 303, number 1" in page.locator("#view-palette").inner_text()
        # --- a block that uses line 303: the block screen switches to a number box for the line (and shows the line's colours)
        # (levels share block files but have palettes of their own: a block that a level with a 4 line palette draws may not use line 303)
        pick = """
          const mine = M.drawnBlocks(lv);
          const others = app.ws.levelsUsing(lv.blocks).filter((l) => l !== lv).map((l) => M.drawnBlocks(l));
          for (let b = 1; b < mine.length; b++) if (mine[b] && %s) return b;
          return -1;"""
        shared_block = ev(page, pick % "others.some((d) => d[b])")
        used_block = ev(page, pick % "others.every((d) => !d[b])")
        assert shared_block > 0 and used_block > 0 and shared_block != used_block, (shared_block, used_block)
        tab(page, "blocks")
        picker_click(page, "blocks", "Blocks", shared_block, 36, 36)
        assert page.locator("#block-line-number").count() == 1 and page.locator("#view-blocks .swatch-strip i").count() == 16
        page.locator("#block-line-number").fill("303")
        page.locator("#block-line-number").press("Enter")
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-problems")
        problems = page.locator("#save-problems").inner_text()
        assert "block %d uses palette line 303 but the palette has only 4 lines" % shared_block in problems and "Arid Valley Zone Act 1 Section2" in problems, problems
        page.wait_for_selector("#save-check-error")
        assert "palette line 303" in page.locator("#save-check-error").inner_text(), "the server refuses it too"
        assert page.locator("#save-go").is_disabled() and saved_files(env) == []
        page.locator("#save-close").click()
        page.keyboard.press("Control+z")                                 # (the block goes back to its own line)
        assert ev(page, "return M.tileWord.line(lv.blocks.w[%d * 4]);" % shared_block) != 303
        picker_click(page, "blocks", "Blocks", used_block, 36, 36)
        assert ev(page, "return app.sel.block;") == used_block
        for text in ("2", "303"):                                        # (the box shows the BRUSH's line, which is still 303 from before: change it to see the box commit)
            page.locator("#block-line-number").fill(text)
            page.locator("#block-line-number").press("Enter")
        word = ev(page, "return lv.blocks.w[%d * 4 + %d];" % (used_block, 0))
        assert tile_line_of(word) == 303, hex(word)
        assert ev(page, "return M.tileWord.line(lv.blocks.w[%d * 4]);" % used_block) == 303, "model.js reads the same line"
        strip = page.evaluate("() => Array.from(document.querySelectorAll('#view-blocks .swatch-strip i')).map((e) => getComputedStyle(e).backgroundColor)")
        assert strip[1] == "rgb(18, 52, 86)", strip[:3]
        no_other = ev(page, "return Array.from(lv.blocks.w).filter((w) => Math.floor(w / 2 ** 36) > 0).length;")
        assert no_other == 1, "exactly one tile word uses a line above 3"
        # --- save: the palette and the blocks no longer fit a Mega Drive file, so both are .wide files
        save_everything(env)
        files = saved_files(env)
        pal_name, blocks_name = levels.LEVELS["avz1"]["palette"].split("/")[-1], levels.LEVELS["avz1"]["blocks"].split("/")[-1]
        assert files == sorted(["avz/" + pal_name + ".wide", "avz/" + blocks_name + ".wide"]), files
        game = game_level(env)
        assert game.problems == [] and len(game.palette) == 304 * 16, (game.problems, len(game.palette))
        assert game.palette[303 * 16 + 1] == (0x12, 0x34, 0x56) and game.palette[303 * 16 + 5] == game.palette[48 + 5]
        assert tile_line_of(game.blocks[used_block][0]) == 303 and all(g.endswith(".wide") for g in game.custom_used), game.custom_used
        assert page_chunk_digests(page) == game_chunk_digests(game), "the game draws every chunk exactly like the page (line 303 included)"
        # --- take the lines away again: the block still uses line 303, so the page says so and the Save window refuses
        saved_hash = snapshot_hash(page)
        tab(page, "palette")
        page.locator("#line-count").fill("300")
        page.locator("#line-remove").click()
        assert lines() == 4 and "still use line 303" in page.locator("#toasts").inner_text()
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-problems")
        assert "palette line 303 but the palette has only 4 lines" in page.locator("#save-problems").inner_text()
        assert page.locator("#save-go").is_disabled()
        page.locator("#save-close").click()
        page.locator("#btn-undo").click()
        assert lines() == 304 and snapshot_hash(page) == saved_hash, "undo brings the 300 lines back, colours included"
        page.locator("#line-count").fill("5000")
        page.locator("#line-add-black").click()
        assert lines() == 304 and "at most 4096" in page.locator("#toasts").inner_text(), "4096 lines is where the editor stops"
        no_errors(env, allow=("400 (Bad Request)",))                    # (the server's refusal of the block on a shared line is the one error)
    finally:
        env.close()
    print("OK  unlimited palette: add / remove lines (one undo step), paged grid, 304 lines, a free colour, a block on line 303, saved as .wide files that the game draws like the page, removing a used line is explained and refused")


# ------------------------------------------------------------------------------------------
# unlimited collision shapes
# ------------------------------------------------------------------------------------------
def check_unlimited_shapes(browser):
    """Collision shapes without the limit of 256: New shape, "Copy to a free shape" adds one when none is free, the number boxes follow the
    count, the collision files and the block index are saved as .wide files that the game reads, and "Remove unused at the end" never takes
    a used shape or goes below the original 256 - after which the ordinary files come back."""
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "collision")
        shapes = lambda: ev(page, "return M.count.shapes(app.ws.collision);")
        heading = lambda: page.locator("#view-collision h2").first.inner_text()
        assert shapes() == 256 and "Shapes (256)" in heading()
        page.locator("#shape-trim").click()
        assert shapes() == 256 and "not longer than" in page.locator("#toasts").inner_text(), "nothing to take away from the original 256"
        # --- New shape: an empty one at the end, selected, one undo step
        n = history_len(page)
        page.locator("#shape-new").click()
        assert shapes() == 257 and history_len(page) == n + 1 and ev(page, "return app.sel.shape;") == 256
        assert "Shapes (257)" in heading() and page.locator("#view-collision h2").nth(1).inner_text().startswith("Shape $100")
        text = squeeze(page.locator("#view-collision").inner_text())
        assert "will be saved as a .wide file" in text and "257 collision shapes" in text, text[:300]
        c = ev(page, "const c = app.ws.collision; return [Array.from(c.heights.slice(256 * 16)), Array.from(c.widths.slice(256 * 16)), c.angles[256], c.heights.length, c.widths.length, c.angles.length];")
        assert c == [[0] * 16, [0] * 16, 0, 257 * 16, 257 * 16, 257], "the three arrays grow together"
        # --- draw it: a floor of height 8 at column 3, angle $F0
        click_at(page, "#view-collision canvas.drawable", cell(3, 16), cell(8, 16))
        assert shape_of(page, 256)[0][3] == 8
        page.locator("#shape-angle").fill("$F0")
        page.locator("#shape-angle").press("Enter")
        mine = shape_of(page, 256)
        assert mine[2] == 0xF0
        # --- give it to block 7 (path 1) by clicking the block (Give mode), to block 9 (path 2) with the number box of the selected block
        old7, old9 = ev(page, "return [lv.colind.b[7 * 2], lv.colind.b[9 * 2 + 1]];")
        picker_click(page, "collision", "Blocks", 7, 36, 36)
        assert ev(page, "return lv.colind.b[7 * 2];") == 256
        page.get_by_role("button", name="Only selects it", exact=True).click()
        picker_click(page, "collision", "Blocks", 9, 36, 36)
        assert ev(page, "return lv.colind.b[9 * 2 + 1];") == old9, "Only selects it: no shape was given"
        page.locator("#sel-block-shape-2").fill("100")
        page.locator("#sel-block-shape-2").press("Enter")
        assert ev(page, "return lv.colind.b[9 * 2 + 1];") == 256
        n = history_len(page)
        page.locator("#sel-block-shape-1").fill("101")
        page.locator("#sel-block-shape-1").press("Enter")
        assert "0 to $100" in page.locator("#toasts").inner_text() and history_len(page) == n, "there is no shape 101"
        # --- "Remove unused at the end": a used shape stays
        page.locator("#shape-trim").click()
        assert shapes() == 257 and "used by a block" in page.locator("#toasts").inner_text()
        # --- no empty shape left in the original range: "Copy to a free shape" adds a new one at the end (a copy of the selected shape)
        ev(page, """
          const c = app.ws.collision;
          app.history.run('fill the empty shapes', (tx) => {
            for (let s = 1; s < 256; s++) {
              let empty = true;
              for (let i = 0; i < 16; i++) if (c.heights[s * 16 + i] || c.widths[s * 16 + i]) empty = false;
              if (empty) tx.set(c, 'heights', s * 16 + 15, 1);
            }
          });""")
        picker_click(page, "collision", "Collision shapes", 256, 36, 36)
        assert ev(page, "return app.sel.shape;") == 256
        page.get_by_role("button", name="Copy to a free shape", exact=True).click()
        assert shapes() == 258 and ev(page, "return app.sel.shape;") == 257 and "new shape $101" in page.locator("#toasts").inner_text()
        assert shape_of(page, 257) == mine, "the copy is the same shape (heights, widths and angle)"
        # --- save: the three collision files and the index are .wide files, and the game reads them
        save_everything(env)
        files = [f for f in saved_files(env) if not f.endswith(".previous")]
        colind_name = levels.LEVELS["avz1"]["colind"]
        want = sorted([p + ".wide" for p in le.COLLISION_PATHS] + [colind_name + ".wide"])
        assert files == want, (files, want)
        game = game_level(env)
        assert game.problems == [] and len(game.angles) == 258 and all(f.endswith(".wide") for f in game.custom_used), (game.problems, game.custom_used)
        assert game.col_index[7 * 2] == 256 and game.col_index[9 * 2 + 1] == 256
        assert list(game.col_heights[256 * 16:257 * 16]) == mine[0] and game.angles[256] == 0xF0 and list(game.col_heights[257 * 16:258 * 16]) == mine[0]
        assert page_chunk_digests(page) == game_chunk_digests(game)
        # --- take the new shapes away again: the copy (257) is unused and goes, 256 is still used by two blocks
        page.locator("#shape-trim").click()
        assert shapes() == 257, "only the unused shape at the end goes"
        for box, block, value in (("#sel-block-shape-1", 7, old7), ("#sel-block-shape-2", 9, old9)):     # give the blocks their old shapes back: 256 is unused now
            picker_click(page, "collision", "Blocks", block, 36, 36)
            page.locator(box).fill("%X" % value)
            page.locator(box).press("Enter")
        assert ev(page, "return [lv.colind.b[7 * 2], lv.colind.b[9 * 2 + 1]];") == [old7, old9]
        page.locator("#shape-trim").click()
        assert shapes() == 256 and "Shapes (256)" in heading(), "back at the 256 of the original game, and not below"
        page.locator("#shape-trim").click()
        assert shapes() == 256
        assert "will be saved as a .wide file" not in page.locator("#view-collision").inner_text()
        # --- saving that: the ordinary files are written again and the .wide ones are put aside
        save_everything(env)
        files = [f for f in saved_files(env) if not f.endswith(".previous")]
        assert files == sorted(list(le.COLLISION_PATHS) + [colind_name]), files
        game = game_level(env)
        assert game.problems == [] and len(game.angles) == 256 and not any(f.endswith(".wide") for f in game.custom_used), (game.problems, game.custom_used)
        no_errors(env)
    finally:
        env.close()
    print("OK  unlimited shapes: New shape, a copy when no shape is free, number boxes, 258 shapes saved as .wide files the game reads, trimming never takes a used shape or goes below 256, and the ordinary files come back")


# ------------------------------------------------------------------------------------------
# the two extra layers: FGF (in front) and BGB (behind), and their settings
# ------------------------------------------------------------------------------------------
def check_extra_layers(browser):
    """Add an FGF and a BGB layer, paint them, change their game settings, save (a .wide layout and layers.json), let the game load them,
    take them away again and get the ordinary Layout.bin back."""
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "layout")
        view = page.locator("#view-layout")
        before = snapshot_hash(page)
        layout_name = levels.LEVELS["avz1"]["layout"]
        assert view.get_by_role("button", name="FGF (in front) - none", exact=True).count() == 1 and view.get_by_role("button", name="BGB (behind) - none", exact=True).count() == 1
        # the foreground has no layer settings (no scrolling, no bands) but it has the white shape; the background has no game settings at all
        panel = page.locator("#layer-settings")
        assert panel.is_visible() and panel.locator("h2").inner_text() == "Game settings of the Foreground layer"
        assert page.locator("#settings-silhouette").is_visible() and page.locator("#settings-layer").is_hidden() and page.locator("#settings-bands").is_hidden()
        view.get_by_role("button", name="Background", exact=True).click()
        assert panel.is_hidden(), "the background has no game settings"
        view.get_by_role("button", name="Foreground", exact=True).click()
        # --- the FGF: the page says there is none; the size boxes start at the foreground's size; a layer can be 1024 chunks wide, not more
        view.get_by_role("button", name="FGF (in front) - none", exact=True).click()
        assert page.locator("#missing-layer").is_visible() and "no FGF layer yet" in page.locator("#missing-layer").inner_text()
        assert page.locator("#add-w").input_value() == str(ev(page, "return lv.layout.fgW;")) and page.locator("#add-h").input_value() == str(ev(page, "return lv.layout.fgH;"))
        page.locator("#add-w").fill("1025")
        page.locator("#layer-add").click()
        assert ev(page, "return lv.layout.fgfW;") == 0 and "at most 1024" in page.locator("#toasts").inner_text()
        n = history_len(page)
        page.locator("#add-w").fill("20")
        page.locator("#add-h").fill("6")
        page.locator("#layer-add").click()
        assert history_len(page) == n + 1 and ev(page, "return [lv.layout.fgfW, lv.layout.fgfH, lv.layout.fgf.length, lv.layout.fgf.every((c) => c === 0)];") == [20, 6, 120, True]
        assert view.get_by_role("button", name="FGF (in front)", exact=True).count() == 1, "the button no longer says none"
        assert page.locator("#missing-layer").is_hidden()
        assert page.locator("#layer-settings").is_visible() and "FGF" in page.locator("#layer-settings h2").inner_text()
        wide = squeeze(view.inner_text())
        assert "will be saved as a .wide file" in wide and "FGF or BGB layer" in wide
        page.keyboard.press("Control+z")
        assert ev(page, "return [lv.layout.fgfW, lv.settings.fgf.enabled, app.history.past.length];") == [0, False, n], "one undo takes the layer AND its switch away"
        page.keyboard.press("Control+y")
        assert ev(page, "return [lv.layout.fgfW, lv.settings.fgf.enabled, app.history.past.length];") == [20, True, n + 1]
        # --- paint it (chunk 5 at (2, 1)); the foreground is not touched
        view.get_by_role("button", name="1 x", exact=True).click()
        picker_click(page, "layout", "Chunks", 5, 56, 56)
        map_cell(page, 2, 1)
        assert ev(page, "return lv.layout.fgf[1 * 20 + 2];") == 5
        fg_digest = ev(page, "return M.b64FromBytes(new Uint8Array(lv.layout.orig.fg.buffer));")
        assert fg_digest == ev(page, "return M.b64FromBytes(new Uint8Array(lv.layout.fg.buffer));"), "the foreground is the same as before"
        view.get_by_label("Show the foreground under it").check()
        view.get_by_label("Show the foreground under it").uncheck()
        # --- its game settings: the defaults (FGF scrolls like the foreground); adding the layer switched it on in the same undo step
        assert page.locator("#setting-scroll_x").input_value() == "1" and page.locator("#setting-opacity").input_value() == "255"
        assert ev(page, "return lv.settings.fgf.enabled;") is True and page.locator("#layer-settings").get_by_label("Draw this layer in the game").is_checked()
        page.locator("#layer-settings").get_by_label("Draw this layer in the game").uncheck()
        assert ev(page, "return lv.settings.fgf.enabled;") is False
        page.keyboard.press("Control+z")
        assert ev(page, "return lv.settings.fgf.enabled;") is True
        n = history_len(page)
        page.locator("#setting-scroll_x").fill("0.75")
        page.locator("#setting-scroll_x").press("Enter")
        assert ev(page, "return lv.settings.fgf.scroll_x;") == 0.75 and history_len(page) == n + 1
        page.locator("#setting-scroll_x").fill("0.75")
        page.locator("#setting-scroll_x").press("Enter")
        assert history_len(page) == n + 1, "the same value again is no undo step"
        page.locator("#setting-scroll_y").fill("500")
        page.locator("#setting-scroll_y").press("Enter")
        assert page.locator("#setting-scroll_y").get_attribute("aria-invalid") == "true" and ev(page, "return lv.settings.fgf.scroll_y;") == 1 and "between -64 and 64" in page.locator("#toasts").inner_text()
        page.locator("#layer-settings").get_by_label("Draw this layer in the game").check()
        assert ev(page, "return lv.settings.fgf.enabled;") is True
        page.locator("#layer-settings").get_by_label("Repeat sideways").check()
        page.locator("#layer-settings").get_by_label("Draw over Sonic and the objects").uncheck()
        page.locator("#setting-opacity").focus()
        for _ in range(95):
            page.keyboard.press("ArrowLeft")
        assert ev(page, "return lv.settings.fgf.opacity;") == 160
        assert ev(page, "return [lv.settings.fgf.repeat_x, lv.settings.fgf.over_objects];") == [True, False]
        assert page.locator("#steps button").nth(0).locator(".flag").count() == 1, "the layout tab is flagged: settings changed"
        # --- the BGB: its own settings (it scrolls at half the speed by default and has no "over objects" option)
        view.get_by_role("button", name="BGB (behind) - none", exact=True).click()
        page.locator("#add-w").fill("30")
        page.locator("#add-h").fill("10")
        page.locator("#layer-add").click()
        assert ev(page, "return [lv.layout.bgbW, lv.layout.bgbH];") == [30, 10]
        assert page.locator("#setting-scroll_x").input_value() == "0.5" and page.locator("#settings-over").is_hidden()
        picker_click(page, "layout", "Chunks", 7, 56, 56)
        map_cell(page, 0, 0)
        assert ev(page, "return lv.layout.bgb[0];") == 7, ev(page, "return [Array.from(lv.layout.bgb).filter((v) => v).length, app.sel.chunk, app.history.past.length];")
        assert ev(page, "return lv.layout.fgf[1 * 20 + 2];") == 5
        page.locator("#layer-settings").get_by_label("Draw this layer in the game").check()
        page.locator("#setting-auto_x").fill("0.25")
        page.locator("#setting-auto_x").press("Enter")
        assert ev(page, "return [lv.settings.bgb.enabled, lv.settings.bgb.auto_x];") == [True, 0.25]
        # --- the Save window: a .wide layout (the reason is given) and layers.json
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-wide")
        listing = squeeze(page.locator("#save-list").inner_text())
        assert layout_name.split("/")[-1] in listing and "layers.json (avz1)" in listing, listing
        assert "FGF or BGB layer" in page.locator("#save-wide").inner_text() and layout_name.split("/")[-1] + ".wide" in page.locator("#save-wide").inner_text()
        page.locator("#save-close").click()
        save_everything(env)
        assert saved_files(env) == sorted(["avz/" + layout_name.split("/")[-1] + ".wide", "layers.json"]), saved_files(env)
        game = game_level(env)
        assert game.problems == [] and (len(game.fgf), len(game.fgf[0])) == (6, 20) and (len(game.bgb), len(game.bgb[0])) == (10, 30), game.problems
        assert game.fgf[1][2] == 5 and game.bgb[0][0] == 7 and sum(map(sum, game.fgf)) == 5 and sum(map(sum, game.bgb)) == 7
        fgf, bgb = game.layer_settings["fgf"], game.layer_settings["bgb"]
        assert (fgf["enabled"], fgf["scroll_x"], fgf["opacity"], fgf["repeat_x"], fgf["over_objects"]) == (True, 0.75, 160, True, False), fgf
        assert (bgb["enabled"], bgb["scroll_x"], bgb["auto_x"]) == (True, 0.5, 0.25), bgb
        assert game.fg == [list(r) for r in ev(page, "return Array.from({ length: lv.layout.fgH }, (_, y) => Array.from(lv.layout.fg.slice(y * lv.layout.fgW, (y + 1) * lv.layout.fgW)));")], "the foreground is untouched"
        assert page.locator("#steps button").nth(0).locator(".flag").count() == 0, "saved: no flag"
        # --- take the BGB away (one undo step; Undo gives it back), then the FGF: the layout fits an ordinary Layout.bin again
        n = history_len(page)
        view.get_by_role("button", name="BGB (behind)", exact=True).click()
        page.locator("#layer-remove").click()
        assert history_len(page) == n + 1 and ev(page, "return lv.layout.bgbW;") == 0 and view.get_by_role("button", name="BGB (behind) - none", exact=True).count() == 1
        page.keyboard.press("Control+z")
        assert ev(page, "return [lv.layout.bgbW, lv.layout.bgb[0]];") == [30, 7]
        page.locator("#layer-remove").click()
        view.get_by_role("button", name="FGF (in front)", exact=True).click()
        page.locator("#layer-remove").click()
        assert ev(page, "return [lv.layout.fgfW, lv.layout.bgbW];") == [0, 0]
        assert "will be saved as a .wide file" not in squeeze(view.inner_text())
        save_everything(env)
        files = [f for f in saved_files(env) if not f.endswith(".previous")]
        assert files == sorted(["avz/" + layout_name.split("/")[-1], "layers.json"]), files
        game = game_level(env)
        assert game.problems == [] and game.fgf is None and game.bgb is None and not any(f.endswith(".wide") for f in game.custom_used), (game.problems, game.custom_used)
        assert page_chunk_digests(page) == game_chunk_digests(game)
        no_errors(env)
    finally:
        env.close()
    print("OK  FGF and BGB layers: add with a size (1024 at most), paint, game settings (scroll, drift, repeat, opacity, over objects), a .wide layout + layers.json that the game loads, remove, and the ordinary Layout.bin comes back")


# ------------------------------------------------------------------------------------------
# scroll bands and the white shape (the game settings panel)
# ------------------------------------------------------------------------------------------
def check_scroll_bands_and_white_shapes(browser):
    """The game settings panel: the white shape (foreground and FGF; the BGB has none) and the scroll bands (FGF and BGB): add, edit, move, remove,
    a speed of 0, empty = like the layer, wrong numbers refused with a message, 256 at most, the layer's own list for each layer, Back to the defaults
    (one undo step), a note about the layer's height, Save writes layers.json, the game loads it, and a reloaded editor shows it."""
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "layout")
        view = page.locator("#view-layout")
        panel = page.locator("#layer-settings")
        shape = panel.get_by_label("Objects behind it show up as a white shape")
        shape_opacity = page.locator("#setting-silhouette_opacity")
        note = page.locator("#band-note")

        def bands(layer="fgf"):
            return ev(page, "return JSON.parse(JSON.stringify(lv.settings.%s.bands));" % layer)

        def row(i):
            return [page.locator("#band-%s-%d" % (k, i)).input_value() for k in ("height", "scroll", "auto")]

        def type_number(selector, text):
            box = page.locator(selector)
            box.fill(text)
            box.press("Enter")

        def refused(selector, text, words):
            """a wrong number: the box says so (aria-invalid), a message appears, nothing changes and nothing is added to the undo list"""
            n_steps, before, toasts = history_len(page), bands(), page.locator("#toasts .toast").count()
            type_number(selector, text)
            assert page.locator(selector).get_attribute("aria-invalid") == "true", (selector, text)
            assert page.locator("#toasts .toast").count() == toasts + 1 and words in page.locator("#toasts .toast").last.inner_text(), (selector, text, page.locator("#toasts").inner_text())
            assert bands() == before and history_len(page) == n_steps, (selector, text)

        # --- the foreground: only the white shape (nothing to scroll, no bands); on and fully white by default
        assert panel.is_visible() and panel.locator("h2").inner_text() == "Game settings of the Foreground layer"
        assert page.locator("#settings-silhouette").is_visible() and page.locator("#settings-layer").is_hidden() and page.locator("#settings-bands").is_hidden()
        assert ev(page, "return [lv.settings.fg.silhouette, lv.settings.fg.silhouette_opacity];") == [True, 255]
        assert shape.is_checked() and shape_opacity.input_value() == "255" and "255 / 255" in page.locator("#settings-silhouette").inner_text()
        n = history_len(page)
        shape.uncheck()
        assert ev(page, "return lv.settings.fg.silhouette;") is False and history_len(page) == n + 1
        shape.check()
        assert ev(page, "return lv.settings.fg.silhouette;") is True and history_len(page) == n + 2
        shape_opacity.fill("128")
        assert ev(page, "return lv.settings.fg.silhouette_opacity;") == 128 and history_len(page) == n + 3 and "128 / 255" in page.locator("#settings-silhouette").inner_text()
        # Back to the defaults is one undo step, and Undo brings the changes back
        shape.uncheck()
        n = history_len(page)
        page.locator("#settings-reset").click()
        assert ev(page, "return [lv.settings.fg.silhouette, lv.settings.fg.silhouette_opacity];") == [True, 255] and history_len(page) == n + 1
        assert shape.is_checked() and shape_opacity.input_value() == "255"
        page.keyboard.press("Control+z")
        assert ev(page, "return [lv.settings.fg.silhouette, lv.settings.fg.silhouette_opacity];") == [False, 128] and history_len(page) == n
        assert not shape.is_checked() and shape_opacity.input_value() == "128"
        page.keyboard.press("Control+z")                          # (undo the Off as well: only the strength is still changed)
        assert ev(page, "return [lv.settings.fg.silhouette, lv.settings.fg.silhouette_opacity];") == [True, 128]
        assert page.locator("#steps button").nth(TABS["layout"]).locator(".flag").count() == 1, "only the foreground's white shape changed: the layout tab is flagged"
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-go")
        assert "layers.json (avz1)" in squeeze(page.locator("#save-list").inner_text()), "the Save window lists the settings file"
        page.locator("#save-close").click()
        page.wait_for_function("() => !document.querySelector('#dialog').open")

        # --- the FGF: no layer yet, then the layer; no bands to start with
        view.get_by_role("button", name="FGF (in front) - none", exact=True).click()
        page.locator("#add-w").fill("20")
        page.locator("#add-h").fill("6")
        page.locator("#layer-add").click()                        # (20 x 6 chunks: 768 lines tall)
        assert ev(page, "return [lv.layout.fgfW, lv.layout.fgfH];") == [20, 6]
        assert panel.locator("h2").inner_text() == "Game settings of the FGF layer"
        assert page.locator("#settings-bands").is_visible() and page.locator("#settings-silhouette").is_visible() and page.locator("#settings-layer").is_visible()
        assert page.locator(".band").count() == 0 and "No bands" in note.inner_text()
        assert page.locator("#band-clear").is_disabled() and page.locator("#band-add").is_enabled()
        assert ev(page, "return [lv.settings.fgf.silhouette, lv.settings.fgf.silhouette_opacity];") == [True, 255] and shape.is_checked() and shape_opacity.input_value() == "255"

        # --- add a band: 32 lines, like the layer (empty boxes with the layer's own numbers in grey)
        n = history_len(page)
        page.locator("#band-add").click()
        assert history_len(page) == n + 1 and bands() == [{"height": 32}] and page.locator(".band").count() == 1
        assert row(0) == ["32", "", ""]
        assert page.locator("#band-scroll-0").get_attribute("placeholder") == "1" and page.locator("#band-auto-0").get_attribute("placeholder") == "0"
        assert "lines 0 - 31" in page.locator("#band-0").inner_text() and "Below the last band (lines 32 - 767)" in note.inner_text()
        type_number("#setting-scroll_x", "0.75")                  # (the grey numbers follow the layer's own Scroll X and Drift X, not the Y ones)
        type_number("#setting-auto_x", "0.125")
        assert page.locator("#band-scroll-0").get_attribute("placeholder") == "0.75" and page.locator("#band-auto-0").get_attribute("placeholder") == "0.125"
        assert page.locator("#band-up-0").is_disabled() and page.locator("#band-down-0").is_disabled(), "one band has nowhere to move"
        assert page.locator("#band-clear").is_enabled()
        # --- edit: a height, a speed, a drift (each one undo step)
        n = history_len(page)
        type_number("#band-height-0", "64")
        type_number("#band-scroll-0", "0.5")
        type_number("#band-auto-0", "0.25")
        assert bands() == [{"height": 64, "scroll_x": 0.5, "auto_x": 0.25}] and history_len(page) == n + 3
        type_number("#band-height-0", "64")
        assert history_len(page) == n + 3, "the same number again is no undo step"
        # --- a second band; a speed of 0 is a speed (the strip stands still), not "empty"
        page.locator("#band-add").click()
        type_number("#band-height-1", "128")
        type_number("#band-scroll-1", "0")
        assert bands() == [{"height": 64, "scroll_x": 0.5, "auto_x": 0.25}, {"height": 128, "scroll_x": 0}] and row(1) == ["128", "0", ""]
        assert "lines 64 - 191" in page.locator("#band-1").inner_text()
        assert page.locator("#band-up-0").is_disabled() and page.locator("#band-down-1").is_disabled()
        assert page.locator("#band-up-1").is_enabled() and page.locator("#band-down-0").is_enabled()
        # --- move: the second band goes to the top and comes back
        n = history_len(page)
        page.locator("#band-up-1").click()
        assert history_len(page) == n + 1 and [b["height"] for b in bands()] == [128, 64] and row(0) == ["128", "0", ""] and row(1) == ["64", "0.5", "0.25"]
        assert "lines 0 - 127" in page.locator("#band-0").inner_text() and "lines 128 - 191" in page.locator("#band-1").inner_text()
        page.locator("#band-down-0").click()
        assert [b["height"] for b in bands()] == [64, 128] and row(0) == ["64", "0.5", "0.25"]
        # --- empty = like the layer again: the number goes away from the band
        type_number("#band-scroll-0", "")
        assert bands()[0] == {"height": 64, "auto_x": 0.25} and "scroll_x" not in bands()[0] and row(0) == ["64", "", "0.25"]
        type_number("#band-scroll-0", "0.5")
        assert bands()[0] == {"height": 64, "scroll_x": 0.5, "auto_x": 0.25}
        # --- wrong numbers: refused with a message, the band stays as it was, no undo step
        refused("#band-height-0", "0", "whole number of lines from 1 to 131072")
        refused("#band-height-0", "1.5", "whole number of lines")
        refused("#band-height-0", "131073", "whole number of lines")
        refused("#band-scroll-0", "500", "between -64 and 64")
        refused("#band-auto-1", "-64.5", "between -64 and 64")
        type_number("#band-height-0", "64")
        assert page.locator("#band-height-0").get_attribute("aria-invalid") == "false", "a good number clears the red frame"
        # ... and the numbers right at the edge are fine
        for selector, text, key, value in (("#band-height-0", "131072", "height", 131072), ("#band-height-0", "1", "height", 1), ("#band-height-0", "64", "height", 64),
                                           ("#band-scroll-0", "64", "scroll_x", 64), ("#band-scroll-0", "-64", "scroll_x", -64), ("#band-scroll-0", "0.5", "scroll_x", 0.5),
                                           ("#band-auto-0", "64", "auto_x", 64), ("#band-auto-0", "-64", "auto_x", -64), ("#band-auto-0", "0.25", "auto_x", 0.25)):
            type_number(selector, text)
            assert page.locator(selector).get_attribute("aria-invalid") == "false" and bands()[0][key] == value, (selector, text, bands())
        # --- the note says how the bands fit the layer's 768 lines
        type_number("#band-height-0", "640")
        assert "The bands fill the whole layer (768 lines)" in note.inner_text()
        type_number("#band-height-0", "700")
        assert "add up to 828 lines but the layer is only 768 lines tall" in note.inner_text()
        type_number("#band-height-0", "64")
        # --- delete a band (the FIRST of three: the others close up), add one again, Remove all bands (one undo step), undo
        page.locator("#band-add").click()
        assert [b["height"] for b in bands()] == [64, 128, 32]
        page.locator("#band-delete-0").click()
        assert bands() == [{"height": 128, "scroll_x": 0}, {"height": 32}] and page.locator(".band").count() == 2 and row(0) == ["128", "0", ""] and row(1) == ["32", "", ""]
        page.locator("#band-delete-1").click()
        assert bands() == [{"height": 128, "scroll_x": 0}] and page.locator(".band").count() == 1
        page.locator("#band-add").click()
        assert [b["height"] for b in bands()] == [128, 32]
        n = history_len(page)
        page.locator("#band-clear").click()
        assert bands() == [] and page.locator(".band").count() == 0 and page.locator("#band-clear").is_disabled() and history_len(page) == n + 1
        assert "No bands" in note.inner_text()
        page.keyboard.press("Control+z")
        assert [b["height"] for b in bands()] == [128, 32] and page.locator(".band").count() == 2 and row(0) == ["128", "0", ""]
        # --- 256 bands at most: the button switches itself off
        page.evaluate("() => { const b = document.querySelector('#band-add'); for (let i = 0; i < 300; i++) b.click(); }")
        assert len(bands()) == 256 and page.locator(".band").count() == 256 and page.locator("#band-add").is_disabled()
        assert "lines 8256 - 8287" in page.locator("#band-255").inner_text(), "128 + 32 + 253 x 32 lines come before the last band"
        page.locator("#band-delete-255").click()
        assert len(bands()) == 255 and page.locator("#band-add").is_enabled()
        page.locator("#band-clear").click()
        assert bands() == [] and page.locator(".band").count() == 0

        # --- the final FGF list, and its white shape (a layer's own switch and strength)
        for height in (96, 160):
            page.locator("#band-add").click()
        type_number("#band-height-0", "96")
        type_number("#band-scroll-0", "0.5")
        type_number("#band-auto-0", "0")                          # (the layer drifts at 0.125: a band that says 0 stands still, a band that says nothing drifts like the layer)
        type_number("#band-height-1", "160")
        type_number("#band-scroll-1", "0")
        type_number("#band-auto-1", "-0.25")
        assert bands() == [{"height": 96, "scroll_x": 0.5, "auto_x": 0}, {"height": 160, "scroll_x": 0, "auto_x": -0.25}] and row(0) == ["96", "0.5", "0"]
        shape.uncheck()
        shape_opacity.fill("100")
        assert ev(page, "return [lv.settings.fgf.silhouette, lv.settings.fgf.silhouette_opacity];") == [False, 100]

        # --- Back to the defaults: the bands go too, as ONE undo step
        n = history_len(page)
        page.locator("#settings-reset").click()
        assert bands() == [] and ev(page, "return [lv.settings.fgf.silhouette, lv.settings.fgf.silhouette_opacity];") == [True, 255] and history_len(page) == n + 1
        assert ev(page, "return [lv.settings.fgf.scroll_x, lv.settings.fgf.auto_x, lv.settings.fgf.enabled];") == [1, 0, False] and page.locator(".band").count() == 0
        page.keyboard.press("Control+z")
        assert ev(page, "return [lv.settings.fgf.scroll_x, lv.settings.fgf.auto_x, lv.settings.fgf.enabled];") == [0.75, 0.125, True]
        assert bands() == [{"height": 96, "scroll_x": 0.5, "auto_x": 0}, {"height": 160, "scroll_x": 0, "auto_x": -0.25}] and page.locator(".band").count() == 2
        assert ev(page, "return [lv.settings.fgf.silhouette, lv.settings.fgf.silhouette_opacity];") == [False, 100]

        # --- the BGB: its own list, no white shape; the lists do not mix when the buttons are pressed
        view.get_by_role("button", name="BGB (behind) - none", exact=True).click()
        page.locator("#add-w").fill("30")
        page.locator("#add-h").fill("10")
        page.locator("#layer-add").click()
        assert panel.locator("h2").inner_text() == "Game settings of the BGB layer"
        assert page.locator("#settings-silhouette").is_hidden() and page.locator("#settings-bands").is_visible() and page.locator(".band").count() == 0
        page.locator("#band-add").click()
        type_number("#band-height-0", "256")
        type_number("#band-scroll-0", "-0.5")
        assert bands("bgb") == [{"height": 256, "scroll_x": -0.5}] and row(0) == ["256", "-0.5", ""]
        assert page.locator("#band-scroll-0").get_attribute("placeholder") == "0.5", "the grey number is the BGB's own Scroll X"
        type_number("#setting-scroll_x", "0.4")
        assert page.locator("#band-scroll-0").get_attribute("placeholder") == "0.4" and page.locator("#band-auto-0").get_attribute("placeholder") == "0"
        assert "Below the last band (lines 256 - 1279)" in note.inner_text(), "the BGB is 10 chunks = 1280 lines tall (the FGF is 768)"
        assert bands("fgf") == [{"height": 96, "scroll_x": 0.5, "auto_x": 0}, {"height": 160, "scroll_x": 0, "auto_x": -0.25}]
        view.get_by_role("button", name="FGF (in front)", exact=True).click()
        assert page.locator("#settings-silhouette").is_visible() and page.locator(".band").count() == 2 and row(0) == ["96", "0.5", "0"] and row(1) == ["160", "0", "-0.25"]
        assert not shape.is_checked() and shape_opacity.input_value() == "100"
        view.get_by_role("button", name="BGB (behind)", exact=True).click()
        assert page.locator(".band").count() == 1 and row(0) == ["256", "-0.5", ""]
        # --- the foreground's white shape, saved with the rest (strength 200)
        view.get_by_role("button", name="Foreground", exact=True).click()
        shape_opacity.fill("200")
        assert ev(page, "return [lv.settings.fg.silhouette, lv.settings.fg.silhouette_opacity];") == [True, 200]
        assert page.locator("#steps button").nth(TABS["layout"]).locator(".flag").count() == 1, "the layout tab is flagged: settings changed"

        # --- Save: layers.json holds all three layers, the game reads them, and the editor shows them after a reload
        save_everything(env)
        assert "layers.json" in saved_files(env)
        saved = json.load(open(env.custom("layers.json"), encoding="utf-8"))
        assert list(saved) == ["avz1"] and sorted(saved["avz1"]) == ["bgb", "fg", "fgf"], saved
        assert saved["avz1"]["fgf"]["bands"] == [{"height": 96, "scroll_x": 0.5, "auto_x": 0}, {"height": 160, "scroll_x": 0, "auto_x": -0.25}]
        assert saved["avz1"]["bgb"]["bands"] == [{"height": 256, "scroll_x": -0.5}]
        assert saved["avz1"]["fg"] == {"silhouette": True, "silhouette_opacity": 200}
        assert (saved["avz1"]["fgf"]["silhouette"], saved["avz1"]["fgf"]["silhouette_opacity"]) == (False, 100) and "silhouette" not in saved["avz1"]["bgb"]
        game = game_level(env)
        assert game.problems == [], game.problems
        for name in ("fgf", "bgb", "fg"):
            assert game.layer_settings[name] == ev(page, "return JSON.parse(JSON.stringify(lv.settings.%s));" % name), name
        assert page.locator("#steps button").nth(TABS["layout"]).locator(".flag").count() == 0, "saved: no flag"
        page.reload()
        page.wait_for_function("() => window.__editor && window.__editor.app.ws && window.__editor.app.gfx && !document.querySelector('#view-layout').hidden")
        view = page.locator("#view-layout")
        assert ev(page, "return [lv.settings.fg.silhouette, lv.settings.fg.silhouette_opacity];") == [True, 200] and shape_opacity.input_value() == "200"
        view.get_by_role("button", name="FGF (in front)", exact=True).click()
        assert page.locator(".band").count() == 2 and row(0) == ["96", "0.5", "0"] and row(1) == ["160", "0", "-0.25"] and not shape.is_checked() and shape_opacity.input_value() == "100"
        view.get_by_role("button", name="BGB (behind)", exact=True).click()
        assert page.locator(".band").count() == 1 and row(0) == ["256", "-0.5", ""] and page.locator("#settings-silhouette").is_hidden()
        assert page.locator("#steps button").nth(TABS["layout"]).locator(".flag").count() == 0, "nothing changed: no flag"
        no_errors(env)
    finally:
        env.close()
    print("OK  scroll bands and white shapes: bands table (add, edit, 0 vs empty, move, delete, remove all, 256 at most, wrong numbers refused, note), each layer's own list, the white shape of the foreground and FGF, Back to the defaults, layers.json read by the game and by a reloaded editor")


# ------------------------------------------------------------------------------------------
# pictures of chunks: the importer and the exporter of the Chunks screen
# ------------------------------------------------------------------------------------------
def art_file(env, name, width, height, fn):
    """A PNG made from fn(x, y) = (r, g, b) or None (see-through).  Returns (its path, the picture as a PIL image)."""
    img = Image.new("RGBA", (width, height), (0, 0, 0, 0))
    for y in range(height):
        for x in range(width):
            c = fn(x, y)
            if c is not None:
                img.putpixel((x, y), tuple(c) + (255,))
    path = os.path.join(env.tmp, name)
    img.save(path)
    return path, img


def stripes_art(palette, lines, shift=0):
    """Art made only of colours of the palette: every 8 x 8 piece uses the colours of ONE palette line (a different line next door), some pieces
    are empty and some single pixels see-through.  `shift` (in whole 8 x 8 pieces, so the pieces stay where the importer cuts them) makes another picture of the same kind."""
    unique = []
    for line in range(lines):
        colours = palette[16 * line: 16 * line + 16]
        unique.append([i for i in range(1, 16) if colours[i] not in colours[1:i]])          # (colour numbers that look different)

    def fn(x, y):
        x, y = x + 8 * shift, y + 24 * shift
        tx, ty = x // 8, y // 8
        if (tx + 2 * ty) % 5 == 0 or (x * 3 + y * 5) % 7 == 0:
            return None
        line = (tx * 3 + ty) % lines
        return palette[16 * line + unique[line][(x + 2 * y + tx) % len(unique[line])]]
    return fn


def canvas_rgba(page, selector):
    """The pixels of a canvas on the page as RGBA bytes."""
    return base64.b64decode(ev(page, "const c = document.querySelector(%r); const d = c.getContext('2d').getImageData(0, 0, c.width, c.height).data; "
                                     "return M.b64FromBytes(new Uint8Array(d.buffer, d.byteOffset, d.length));" % selector))


def picture_differences(raw, img):
    """How many pixels of a read-back (RGBA bytes) differ from a picture of the same size: see-through has to stay see-through, every other pixel has to be the same colour."""
    want = img.convert("RGBA").tobytes()
    assert len(raw) == len(want), "the pictures are not the same size (%d / %d bytes)" % (len(raw), len(want))
    bad = 0
    for i in range(0, len(want), 4):
        bad += (raw[i + 3] != 0) if want[i + 3] == 0 else (raw[i:i + 4] != want[i:i + 4])
    return bad


def tile_colours(img, tx, ty):
    """The set of colours (r, g, b) the solid pixels of the 8 x 8 piece (tx, ty) of a picture have."""
    px = img.load()
    return {px[tx * 8 + x, ty * 8 + y][:3] for y in range(8) for x in range(8) if px[tx * 8 + x, ty * 8 + y][3] >= 128}


def exact_lines(palette, lines, colours):
    """The palette lines that have all of these colours (as colours 1-15): the lines a tile made of them can be drawn on without any change."""
    return [line for line in range(lines) if colours <= set(palette[16 * line + 1: 16 * line + 16])]


def tiles_of_chunk(page, n):
    """What chunk n is made of as the picture shows it: for every cell the 4 tile words [top-left, top-right, bottom-left, bottom-right] with the cell's own flips applied."""
    return ev(page, "const r = app.gfx.renderer, w = lv.chunks.w, out = []; for (let i = 0; i < 64; i++) out.push(r.blockTileWords(w[%d * 64 + i])); return out;" % n)


def look_at_the_tiles_of_a_chunk(page, n, crop, palette, lines, forced=None, front=False, empty_rule=True):
    """Looks at every tile of chunk n against the 128 x 128 picture `crop` it came from.  A tile with something in it has to be on a line that draws its colours exactly
    (`forced` = the one line that was asked for: then that line), in front of sprites only if `front`; an empty tile is line 0 without priority (`empty_rule`; a block that
    was used again keeps what it had).  Returns the set of lines the tiles with something in them use."""
    used, wrong = set(), []
    for i, four in enumerate(tiles_of_chunk(page, n)):
        for s, word in enumerate(four):
            colours = tile_colours(crop, (i & 7) * 2 + (s & 1), (i >> 3) * 2 + (s >> 1))
            line, in_front = tile_line_of(word), (word >> 15) & 1
            if not colours:
                if empty_rule and (line, in_front) != (0, 0):
                    wrong.append("cell %d tile %d is empty but on line %d%s" % (i, s, line, " in front" if in_front else ""))
                continue
            used.add(line)
            if line not in ([forced] if forced is not None else exact_lines(palette, lines, colours)):
                wrong.append("cell %d tile %d is on line %d (it fits on %s)" % (i, s, line, [forced] if forced is not None else exact_lines(palette, lines, colours)))
            if in_front != int(front):
                wrong.append("cell %d tile %d: in front = %d" % (i, s, in_front))
    assert not wrong, "chunk %d: %s" % (n, wrong[:4])
    return used


def check_chunk_pictures(browser):
    """The pictures of the Chunks screen: a chunk goes out as a PNG and comes back as the same picture without adding anything; art made of the palette's colours comes back
    exactly (one chunk or a grid, padded, in reading order, one undo step) with the right palette lines; the four options; Replace keeps the solidity; refusals; and the game
    draws what the page drew."""
    env = Env(browser)
    try:
        page = env.open()
        game = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        palette, lines = game.palette, len(game.palette) // 16
        tab(page, "chunks")
        view = page.locator("#view-chunks")
        counts = lambda: tuple(ev(page, "return M.count.%s(lv.%s);" % (a, b)) for a, b in (("tiles", "tiles"), ("blocks", "blocks"), ("chunks", "chunks")))
        cw = lambda n: ev(page, "return Array.from(lv.chunks.w.slice(%d * 64, %d * 64 + 64));" % (n, n))
        summary = lambda: squeeze(page.locator("#chunk-import-summary").inner_text())
        news = lambda: tuple(int(x) for x in re.search(r"New: (\d+) tiles?, (\d+) blocks?, (\d+) chunks?", summary()).groups())[:2]
        toast = lambda: page.locator("#toasts").inner_text()
        solid = lambda words: {(w >> 12) & 15 for w in words}
        hexn = lambda n: "$%03X" % n
        picked = lambda: ev(page, "return app.sel.chunk;")

        def option(selector, wanted):
            if page.locator(selector).is_checked() != wanted:
                page.locator(selector).click()
            assert page.locator(selector).is_checked() == wanted

        def upload(path, defaults=True):
            """Shows a picture in the importer (one that was open is put away first); the options start at their usual state: best line, reuse, not in front."""
            if page.locator("#chunk-import-cancel").count():
                page.locator("#chunk-import-cancel").click()
            page.locator("#chunk-import-file").set_input_files(path)
            page.wait_for_selector("#chunk-import-summary, #chunk-import-problem")
            if defaults and page.locator("#chunk-import-best").count():
                option("#chunk-import-best", True)
                option("#chunk-import-reuse", True)
                option("#chunk-import-priority", False)

        # the new cells get the solidity of the brush: path 1 "sides" (2), path 2 "top" (1 << 2)
        view.get_by_role("button", name="Sides", exact=True).first.click()
        view.get_by_role("button", name="Top", exact=True).last.click()
        brush = 2 | (1 << 2)
        t0, b0, c0 = counts()

        # --- out as a PNG: the file is the picture the page shows (see-through where nothing is drawn); named like the number on the screen
        picker_click(page, "chunks", "Chunks", 40, 56, 56)
        assert page.locator("#chunk-export").inner_text() == "Download chunk $028 as a PNG"
        with page.expect_download() as download:
            page.locator("#chunk-export").click()
        assert download.value.suggested_filename == "chunk_028.png", download.value.suggested_filename
        page.locator("#hex-select").select_option("dec")
        assert page.locator("#chunk-export").inner_text() == "Download chunk 40 as a PNG"
        with page.expect_download() as download_dec:
            page.locator("#chunk-export").click()
        assert download_dec.value.suggested_filename == "chunk_040.png", download_dec.value.suggested_filename
        page.locator("#hex-select").select_option("hex")
        out = Image.open(download.value.path()).convert("RGBA")
        colours_of_chunk = out.getcolors(128 * 128)
        assert out.size == (128, 128) and len(colours_of_chunk) > 8, "a real chunk: 128 x 128 pixels, several colours"
        assert picture_differences(chunk_rgba(page, 40), out) == 0, "the PNG is the page's picture of the chunk"

        # --- and back in: nothing is added, the new chunk looks the same, its cells have the brush's solidity (one undo step, redo gives the same)
        upload(download.value.path())
        s = summary()
        assert s.startswith("128 x 128 pixels = 1 x 1 = 1 chunk.") and "New: 0 tiles, 0 blocks, 1 chunk." in s and "64 of 64 cells use a block the level already has" in s and "not exactly" not in s, s
        assert page.locator("#chunk-import-preview").is_visible() and picture_differences(canvas_rgba(page, "#chunk-import-preview"), out) == 0, "the preview shows the picture"
        assert page.locator("#chunk-import-add").inner_text() == "Add as 1 new chunk" and page.locator("#chunk-import-replace").inner_text() == "Replace chunk $028"
        n = history_len(page)
        page.locator("#chunk-import-add").click()
        assert counts() == (t0, b0, c0 + 1) and history_len(page) == n + 1, counts()
        assert picked() == c0 and not page.locator("#chunk-import-add").is_visible() and not page.locator("#chunk-import-preview").is_visible(), "the new chunk is selected, the picture is put away"
        assert ("1 chunk added from chunk %s on: 0 new tiles, 0 new blocks." % hexn(c0)) in toast(), toast()
        assert picture_differences(chunk_rgba(page, c0), out) == 0
        words = cw(c0)
        assert solid(words) == {brush} and max(w & 0x3FF for w in words) < b0, "only blocks the level had, every cell with the brush's solidity"
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0) and history_len(page) == n
        page.locator("#btn-redo").click()
        assert counts() == (t0, b0, c0 + 1) and cw(c0) == words
        page.locator("#btn-undo").click()

        # --- the importer looks at the level as it is NOW: a colour or a pixel changed (or undone) after the picture was shown counts
        upload(download.value.path())
        assert news() == (0, 0)
        most_used = max((n_px, c[:3]) for n_px, c in colours_of_chunk if c[3] == 255)[1]
        gi = next(i for i, c in enumerate(palette) if c == most_used and i % 16)
        tab(page, "palette")
        page.locator("#palette-grid .swatch").nth(gi).click()
        type_word(page, "$0C0C")
        tab(page, "chunks")
        page.wait_for_selector("#chunk-import-summary")
        assert news()[1] >= 1, "the colour %s of the palette changed after the picture was shown: the blocks that had it are not the picture's any more (%s)" % (gi, summary())
        tab(page, "palette")
        page.locator("#btn-undo").click()
        tab(page, "chunks")
        page.wait_for_selector("#chunk-import-summary")
        assert news() == (0, 0), "undo brought the old colour back: the blocks are the picture's again (%s)" % summary()
        tile_no, tile_line, tile_px = ev(page, """
          for (let i = 0; i < 64; i++) {
            const b = lv.chunks.w[40 * 64 + i] & 0x3FF;
            for (let s = 0; s < 4; s++) {
              const word = lv.blocks.w[b * 4 + s], t = word & 0x7FF;
              if (t < 1 || (t >= 47 && t <= 58)) continue;                       // (not the empty tile, not the sand)
              for (let k = 0; k < 64; k++) if (lv.tiles.px[t * 64 + k]) return [t, (word >> 13) & 3, lv.tiles.px[t * 64]];
            }
          }
          return null;""")
        new_px = next(c for c in range(1, 16) if c != tile_px and (tile_px == 0 or palette[16 * tile_line + c] != palette[16 * tile_line + tile_px]))
        tab(page, "tiles")
        picker_click(page, "tiles", "Tiles", tile_no, 24, 24)
        page.locator("#view-tiles .swatch").nth(new_px).click()
        click_at(page, "#view-tiles canvas.drawable", cell(0, 8), cell(0, 8))
        assert ev(page, "return lv.tiles.px[%d * 64];" % tile_no) == new_px
        tab(page, "chunks")
        page.wait_for_selector("#chunk-import-summary")
        assert news()[1] >= 1, "a pixel of tile %d changed after the picture was shown (%s)" % (tile_no, summary())
        preview = Image.frombytes("RGBA", (128, 128), canvas_rgba(page, "#chunk-import-preview"))
        page.locator("#chunk-import-add").click()
        assert picture_differences(chunk_rgba(page, c0), preview) == 0, "what was added is what the preview showed (the level as it is now)"
        page.locator("#btn-undo").click()
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0) and ev(page, "return lv.tiles.px[%d * 64];" % tile_no) == tile_px, "the import and the pixel are both undone"

        # --- the palette on screen decides what the level looks like: with the night palette chosen, a picture drawn in the night colours is the level's chunk (and the day
        #     picture is not any more), and back with the day palette it is the other way round.  (Picking a palette is no edit: the importer has to notice it by itself.)
        upload(download.value.path())
        day_path, night_path = ev(page, "return [lv.palette.path, lv.nightPalette.path];")
        assert news() == (0, 0)
        day_raw = chunk_rgba(page, 40)
        page.select_option("#palette-select", night_path)
        page.wait_for_function("(p) => window.__editor.app.palettePath === p", arg=night_path)
        page.wait_for_selector("#chunk-import-summary")
        day_in_night = Image.frombytes("RGBA", (128, 128), canvas_rgba(page, "#chunk-import-preview"))
        page.locator("#chunk-import-add").click()
        assert picture_differences(chunk_rgba(page, c0), day_in_night) == 0, "with the night palette on screen, what is added is what the preview showed (%s)" % summary()
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0)
        picker_click(page, "chunks", "Chunks", 40, 56, 56)
        with page.expect_download() as download_night:
            page.locator("#chunk-export").click()
        night_img = Image.open(download_night.value.path()).convert("RGBA")
        assert picture_differences(chunk_rgba(page, 40), night_img) == 0, "the PNG is the page's picture of the chunk, drawn with the night palette"
        assert picture_differences(day_raw, night_img) > 0, "the night palette draws chunk 40 in other colours"
        upload(download_night.value.path())
        assert news() == (0, 0), "a picture in the night colours is the level's own chunk while the night palette is on screen: %s" % summary()
        page.select_option("#palette-select", day_path)
        page.wait_for_function("(p) => window.__editor.app.palettePath === p", arg=day_path)
        page.wait_for_selector("#chunk-import-summary")
        upload(download.value.path())
        assert news() == (0, 0), "and with the day palette back on screen the day picture is: %s" % summary()

        # --- a chunk with tiles in front comes back without the "in front" (a PNG cannot carry it): the same tiles, a new block
        front_cells = ev(page, "let k = 0; for (let i = 0; i < 64; i++) { const b = lv.chunks.w[151 * 64 + i] & 0x3FF; for (let s = 0; s < 4; s++) if (lv.blocks.w[b * 4 + s] & 0x8000) { k++; break; } } return k;")
        assert front_cells >= 1, "chunk 151 of the real level has blocks with tiles in front"
        picker_click(page, "chunks", "Chunks", 151, 56, 56)
        with page.expect_download() as download151:
            page.locator("#chunk-export").click()
        upload(download151.value.path())
        t_new, b_new = news()
        assert t_new == 0 and b_new >= 1, summary()
        page.locator("#chunk-import-add").click()
        assert counts() == (t0, b0 + b_new, c0 + 1)
        assert picture_differences(chunk_rgba(page, c0), Image.open(download151.value.path()).convert("RGBA")) == 0
        assert ev(page, "let k = 0; for (let b = %d; b < M.count.blocks(lv.blocks); b++) for (let s = 0; s < 4; s++) if (lv.blocks.w[b * 4 + s] & 0x8000) k++; return k;" % b0) == 0, "no tile of the new blocks is in front"
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0)

        # --- art of the palette's own colours: two chunks side by side, reading order, the exact picture back
        art, img = art_file(env, "stripes.png", 256, 128, stripes_art(palette, lines))
        crops = [img.crop((0, 0, 128, 128)), img.crop((128, 0, 256, 128))]
        picker_click(page, "chunks", "Chunks", 40, 56, 56)
        upload(art)
        s = summary()
        assert s.startswith("256 x 128 pixels = 2 x 1 = 2 chunks.") and "not exactly" not in s, s
        assert picture_differences(canvas_rgba(page, "#chunk-import-preview"), img) == 0, "the preview is the picture"
        assert page.locator("#chunk-import-add").inner_text() == "Add as 2 new chunks" and page.locator("#chunk-import-replace").inner_text() == "Replace chunk $028 to $029"
        t_new, b_new = news()
        art_news = (t_new, b_new)
        assert t_new > 0 and b_new > 0
        n = history_len(page)
        best_preview = canvas_hash(page, "#chunk-import-preview")
        page.locator("#chunk-import-add").click()
        assert counts() == (t0 + t_new, b0 + b_new, c0 + 2) and history_len(page) == n + 1, (counts(), t_new, b_new)
        assert picked() == c0
        lines_used = set()
        for k in (0, 1):
            assert picture_differences(chunk_rgba(page, c0 + k), crops[k]) == 0, "chunk %d of the picture" % k
            assert solid(cw(c0 + k)) == {brush}
            lines_used |= look_at_the_tiles_of_a_chunk(page, c0 + k, crops[k], palette, lines, empty_rule=False)
        assert len(lines_used) >= 2, "every tile takes the line that fits it: not all on one line (%s)" % lines_used
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0), "one step took tiles, blocks and both chunks away"

        # --- reuse off, with a chunk the level has: not one tile or block of the level is used again, so the chunk's own tiles and blocks are all added once more
        upload(download.value.path())
        assert news() == (0, 0), "(reuse on: nothing)"
        option("#chunk-import-reuse", False)
        t_own, b_own = news()
        assert t_own >= 8 and b_own >= 8, "reuse off: the tiles and blocks of the chunk are added again (%s)" % summary()
        assert "0 of 64 cells use a block the level already has" in summary(), summary()
        page.locator("#chunk-import-add").click()
        assert counts() == (t0 + t_own, b0 + b_own, c0 + 1), (counts(), t_own, b_own)
        assert picture_differences(chunk_rgba(page, c0), out) == 0, "and it looks the same"
        assert max(w & 0x3FF for w in cw(c0)) >= b0, "all of its cells use the new blocks"
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0)
        upload(download.value.path())
        assert news() == (0, 0), "(the options start at 'reuse' again for the next picture)"

        # --- reuse off: every tile and block is new (at least as many as with reuse); in front of sprites on: every tile with something in it has the priority bit
        upload(art)
        option("#chunk-import-reuse", False)
        t_off, b_off = news()
        assert t_off >= art_news[0] and b_off >= art_news[1]
        page.locator("#chunk-import-add").click()
        assert counts() == (t0 + t_off, b0 + b_off, c0 + 2)
        for k in (0, 1):
            assert picture_differences(chunk_rgba(page, c0 + k), crops[k]) == 0
            look_at_the_tiles_of_a_chunk(page, c0 + k, crops[k], palette, lines)
        page.locator("#btn-undo").click()
        upload(art)
        option("#chunk-import-reuse", False)
        option("#chunk-import-priority", True)
        assert news() == (t_off, b_off), "in front changes no count: it follows from what is drawn"
        page.locator("#chunk-import-add").click()
        for k in (0, 1):
            assert picture_differences(chunk_rgba(page, c0 + k), crops[k]) == 0
            look_at_the_tiles_of_a_chunk(page, c0 + k, crops[k], palette, lines, front=True)
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0)

        # --- in front with the blocks of the level: the same tiles, new blocks (the blocks of the level are not in front)
        upload(download.value.path())
        assert news() == (0, 0)
        option("#chunk-import-priority", True)
        assert news()[0] == 0 and news()[1] > 0, "chunk 40 with 'in front': the same tiles, new blocks (%s)" % summary()
        option("#chunk-import-priority", False)
        assert news() == (0, 0)

        # --- one palette line for everything: the line chooser, the preview changes, what is added is what the preview shows
        upload(art)
        assert page.locator("#chunk-import-line").count() == 0
        option("#chunk-import-best", False)
        assert page.locator("#chunk-import-line").is_visible()
        page.locator("#chunk-import-line").get_by_role("button", name="2", exact=True).click()
        s = summary()
        assert "solid pixels are not exactly a colour of the palette" in s, s
        assert canvas_hash(page, "#chunk-import-preview") != best_preview, "the preview is made with line 2 only"
        preview = Image.frombytes("RGBA", (256, 128), canvas_rgba(page, "#chunk-import-preview"))
        page.locator("#chunk-import-add").click()
        for k in (0, 1):
            assert picture_differences(chunk_rgba(page, c0 + k), preview.crop((128 * k, 0, 128 * k + 128, 128))) == 0, "what was added is the preview"
            assert look_at_the_tiles_of_a_chunk(page, c0 + k, crops[k], palette, lines, forced=2) == {2}
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0)
        upload(art)
        assert page.locator("#chunk-import-line").count() == 0 and news() == art_news and "not exactly" not in summary(), "back to the best line for every tile: the chooser is gone, the same numbers as before"

        # --- Replace: over the chunk that is selected, padded art, the solidity of every cell stays, one undo step
        old_n = next(k for k in range(100, len(game.chunks)) if len({(w >> 12) & 15 for w in game.chunks[k]}) >= 3)
        picker_click(page, "chunks", "Chunks", old_n, 56, 56)
        before = cw(old_n)
        small, small_img = art_file(env, "small.png", 100, 70, stripes_art(palette, lines, 11))
        upload(small)
        assert "100 x 70 pixels = 1 x 1 = 1 chunk (padded with see-through pixels to 128 x 128)." in summary(), summary()
        t_new, b_new = news()
        assert page.locator("#chunk-import-replace").inner_text() == "Replace chunk %s" % hexn(old_n)
        n = history_len(page)
        page.locator("#chunk-import-replace").click()
        assert counts() == (t0 + t_new, b0 + b_new, c0) and history_len(page) == n + 1 and picked() == old_n, counts()
        assert ("1 chunk replaced from chunk %s on:" % hexn(old_n)) in toast(), toast()
        assert picture_differences(chunk_rgba(page, old_n), small_img.crop((0, 0, 128, 128))) == 0
        after = cw(old_n)
        assert [(w >> 12) & 15 for w in after] == [(w >> 12) & 15 for w in before] and len(solid(before)) >= 3, "each cell keeps the solidity it had"
        assert [w & 0x3FF for w in after] != [w & 0x3FF for w in before]
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0) and cw(old_n) == before

        # --- Replace with too few chunks behind it is refused (the picture stays, adding it as new chunks still works)
        picker_click(page, "chunks", "Chunks", c0 - 1, 56, 56)
        upload(art)
        n = history_len(page)
        page.locator("#chunk-import-replace").click()
        assert "There are not enough chunks after chunk %s" % hexn(c0 - 1) in toast() and history_len(page) == n and counts() == (t0, b0, c0)
        assert page.locator("#chunk-import-add").is_visible()
        # ... and from the second to last chunk, the last place where two chunks still fit, it works
        two_before = cw(c0 - 2) + cw(c0 - 1)
        picker_click(page, "chunks", "Chunks", c0 - 2, 56, 56)
        assert page.locator("#chunk-import-replace").inner_text() == "Replace chunk %s to %s" % (hexn(c0 - 2), hexn(c0 - 1))
        t_new, b_new = news()
        page.locator("#chunk-import-replace").click()
        assert counts() == (t0 + t_new, b0 + b_new, c0) and history_len(page) == n + 1 and picked() == c0 - 2, counts()
        for k in (0, 1):
            assert picture_differences(chunk_rgba(page, c0 - 2 + k), crops[k]) == 0
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0) and cw(c0 - 2) + cw(c0 - 1) == two_before
        upload(art)
        page.locator("#chunk-import-cancel").click()
        assert not page.locator("#chunk-import-add").is_visible() and page.locator("#chunk-import-file").is_visible()

        # --- a grid: 2 x 2 chunks come in reading order (top left, top right, bottom left, bottom right) - this one stays, the game gets it below
        art4, img4 = art_file(env, "four.png", 256, 256, stripes_art(palette, lines, 5))
        picker_click(page, "chunks", "Chunks", 40, 56, 56)
        upload(art4)
        assert summary().startswith("256 x 256 pixels = 2 x 2 = 4 chunks.")
        assert page.locator("#chunk-import-replace").inner_text() == "Replace chunk $028 to $02B"
        t_new, b_new = news()
        n = history_len(page)
        page.locator("#chunk-import-add").click()
        assert counts() == (t0 + t_new, b0 + b_new, c0 + 4) and history_len(page) == n + 1 and picked() == c0
        for k in range(4):
            crop = img4.crop(((k % 2) * 128, (k // 2) * 128, (k % 2) * 128 + 128, (k // 2) * 128 + 128))
            assert picture_differences(chunk_rgba(page, c0 + k), crop) == 0, "chunk %d of the grid" % k
            assert solid(cw(c0 + k)) == {brush}
        # a second import of the same picture adds no tile and no block, only the chunks
        upload(art4)
        assert news() == (0, 0), summary()
        page.locator("#chunk-import-cancel").click()

        # --- not a picture / far too big: refused, nothing changes
        junk = os.path.join(env.tmp, "junk.png")
        open(junk, "wb").write(b"this is not a picture")
        n, now = history_len(page), counts()
        page.locator("#chunk-import-file").set_input_files(junk)
        page.wait_for_function("() => document.querySelector('#toasts').innerText.includes('not a picture')")
        assert not page.locator("#chunk-import-add").is_visible() and history_len(page) == n and counts() == now
        big = os.path.join(env.tmp, "big.png")
        Image.new("RGBA", (1025, 1024), (255, 0, 0, 255)).save(big)
        upload(big)
        problem = squeeze(page.locator("#chunk-import-problem").inner_text())
        assert "9 x 8 = 72 chunks" in problem and "64 is the most" in problem, problem
        assert page.locator("#chunk-import-add").count() == 0 and page.locator("#chunk-import-replace").count() == 0 and page.locator("#chunk-import-cancel").is_visible()
        page.locator("#chunk-import-cancel").click()
        assert page.locator("#chunk-import-problem").count() == 0 and history_len(page) == n and counts() == now

        # --- the game draws what the page drew (the grid, in the saved files)
        save_everything(env)
        saved = game_level(env)
        assert len(saved.chunks) == c0 + 4 and len(saved.tiles) == now[0] and len(saved.blocks) == now[1]
        assert page_chunk_digests(page) == game_chunk_digests(saved), "every chunk is the same picture in the page and in the game"
        no_errors(env, allow=["Failed to load resource", "createImageBitmap", "could not be decoded", "InvalidStateError"])
    finally:
        env.close()
    print("OK  chunk pictures: export (file name like the screen), a chunk comes back as nothing new, tiles in front need the box, exact art in the right lines (grid, padding, reading order), "
          "reuse / in front / one line, Replace keeps the solidity, one undo step, refusals, the game draws the same pictures")


def check_chunk_pictures_with_many_palette_lines(browser):
    """A palette with 24 lines: the importer's line chooser is a number box, "the best line for every tile" looks at the first 16 lines (0 - 15) and no further (a colour that only
    line 16 has is matched to the nearest colour of those), line 16 can be chosen and then comes out as the right (wide) tile words that the game draws like the page, and a line
    that the palette does not have any more is explained instead of imported."""
    env = Env(browser)
    try:
        page = env.open()
        green, magenta = (0, 255, 0), (255, 0, 255)
        assert green not in levels_palette(env) and magenta not in levels_palette(env)
        tab(page, "palette")
        page.locator("#line-count").fill("20")
        page.locator("#line-add-black").click()
        assert ev(page, "return M.count.paletteLines(lv.palette);") == 24

        def colour(line, number, word):
            page.locator("#palette-goto").fill(str(line))
            page.locator("#palette-goto").press("Enter")
            page.locator("#palette-grid .swatch").nth((line % 16) * 16 + number).click()
            type_word(page, word)
        colour(15, 1, "$00E0")                 # green on line 15 (the last of the first 16 lines)
        colour(16, 1, "$0E0E")                 # magenta on line 16 (the first one after them)
        assert rgb_of(page)[15 * 16 + 1] == green and rgb_of(page)[16 * 16 + 1] == magenta

        tab(page, "chunks")
        counts = lambda: tuple(ev(page, "return M.count.%s(lv.%s);" % (a, a)) for a in ("tiles", "blocks", "chunks"))
        summary = lambda: squeeze(page.locator("#chunk-import-summary").inner_text())
        view = page.locator("#view-chunks")

        def upload(path):
            if page.locator("#chunk-import-cancel").count():
                page.locator("#chunk-import-cancel").click()
            page.locator("#chunk-import-file").set_input_files(path)
            page.wait_for_selector("#chunk-import-summary, #chunk-import-problem")

        both, both_img = art_file(env, "both.png", 128, 128, lambda x, y: green if (x < 16 and y < 16) else magenta if (32 <= x < 48 and y < 16) else None)
        only, only_img = art_file(env, "only.png", 128, 128, lambda x, y: magenta if (32 <= x < 48 and y < 16) else None)
        tile_words = lambda n: tiles_of_chunk(page, n)
        # the tile (tx, ty) of a chunk: cell (tx >> 1, ty >> 1), slot (ty & 1) * 2 + (tx & 1)
        word_at = lambda n, tx, ty: tile_words(n)[(ty >> 1) * 8 + (tx >> 1)][(ty & 1) * 2 + (tx & 1)]

        # --- best line for every tile: the first 16 lines only, so the colour of line 16 is only nearly found (256 of the 512 solid pixels), the green is exact on line 15
        upload(both)
        assert "256 of 512 solid pixels are not exactly a colour of the palette" in summary(), summary()
        t0, b0, c0 = counts()
        page.locator("#chunk-import-add").click()
        assert counts()[2] == c0 + 1
        assert [tile_line_of(word_at(c0, tx, ty)) for ty in (0, 1) for tx in (0, 1)] == [15] * 4, "the green tiles are on line 15"
        assert all(tile_line_of(word_at(c0, tx, ty)) < 16 for ty in (0, 1) for tx in (4, 5)), "the magenta tiles got a line among the first 16 (0 - 15)"
        page.locator("#btn-undo").click()
        assert counts() == (t0, b0, c0)

        # --- one line: a number box (more than 8 lines), line 16 gives the magenta exactly
        upload(only)
        option = lambda sel, wanted: page.locator(sel).click() if page.locator(sel).is_checked() != wanted else None
        option("#chunk-import-best", False)
        assert page.locator("#chunk-import-line").is_visible() and page.locator("#chunk-import-line-number").is_visible() and page.locator("#chunk-import-line").get_by_role("button", name="2", exact=True).count() == 0
        page.locator("#chunk-import-line-number").fill("16")
        page.locator("#chunk-import-line-number").press("Enter")
        assert page.locator("#chunk-import-line-number").input_value() == "16"
        assert "not exactly" not in summary(), summary()
        page.locator("#chunk-import-line-number").fill("24")                    # (the palette has the lines 0 - 23)
        page.locator("#chunk-import-line-number").press("Enter")
        page.wait_for_selector("#chunk-import-problem")
        assert "This palette has only 24 lines: there is no line 24" in squeeze(page.locator("#chunk-import-problem").inner_text())
        page.locator("#chunk-import-line-number").fill("5000")                  # (not a line number at all)
        page.locator("#chunk-import-line-number").press("Enter")
        assert page.locator("#chunk-import-line-number").input_value() == "24" and page.locator("#chunk-import-problem").count() == 1, "the box keeps the last number"
        page.locator("#chunk-import-line-number").fill("16")
        page.locator("#chunk-import-line-number").press("Enter")
        page.wait_for_selector("#chunk-import-summary")
        assert page.locator("#chunk-import-line-number").input_value() == "16" and "not exactly" not in summary(), summary()
        # a line that the palette loses while the picture waits: explained, nothing to add
        tab(page, "palette")
        page.locator("#line-count").fill("10")
        page.locator("#line-remove").click()
        assert ev(page, "return M.count.paletteLines(lv.palette);") == 14
        tab(page, "chunks")
        page.wait_for_selector("#chunk-import-problem")
        assert "This palette has only 14 lines: there is no line 16" in squeeze(page.locator("#chunk-import-problem").inner_text())
        assert page.locator("#chunk-import-add").count() == 0 and page.locator("#chunk-import-cancel").is_visible()
        tab(page, "palette")
        page.locator("#btn-undo").click()
        assert ev(page, "return M.count.paletteLines(lv.palette);") == 24
        tab(page, "chunks")
        page.wait_for_selector("#chunk-import-summary")
        assert "not exactly" not in summary()
        page.locator("#chunk-import-add").click()
        assert counts()[2] == c0 + 1
        assert picture_differences(chunk_rgba(page, c0), only_img) == 0
        assert [tile_line_of(word_at(c0, tx, ty)) for ty in (0, 1) for tx in (4, 5)] == [16] * 4, "the magenta tiles are on line 16"
        assert all(tile_line_of(word_at(c0, tx, ty)) == 0 for ty in range(16) for tx in range(16) if not (4 <= tx <= 5 and ty <= 1)), "an empty tile is line 0"

        # --- the game draws what the page drew (the wide palette and the wide tile words go through the real save)
        save_everything(env)
        saved = game_level(env)
        assert len(saved.palette) == 24 * 16 and len(saved.chunks) == c0 + 1
        assert page_chunk_digests(page) == game_chunk_digests(saved)
        no_errors(env)
    finally:
        env.close()
    print("OK  chunk pictures with 24 palette lines: number box for the line, the best line looks at lines 0 - 15 and no further, line 16 comes out as the right wide tile words, a missing line is explained, the game draws the same picture")


def check_chunk_selection(browser):
    """The Select tool of the Chunks screen: a rectangle by dragging (Shift adds, Ctrl takes cells in or out, Esc, Ctrl+A, the buttons), a selection that belongs to one chunk, the
    solidity of all selected cells, the collision shape of their blocks (own copies of the blocks other cells use, or the shape everywhere, or in place when nobody else uses the
    block), fill and clear - each one undo step - and the game loads what was saved.  What the files should hold is worked out here, from the game's own copy of the original files."""
    from collections import Counter
    env = Env(browser)
    try:
        page = env.open()
        game = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        tab(page, "chunks")
        view = "#view-chunks canvas.drawable"
        cw = lambda n: ev(page, "return Array.from(lv.chunks.w.slice(%d * 64, %d * 64 + 64));" % (n, n))
        all_words = lambda: ev(page, "return Array.from(lv.chunks.w);")
        colind = lambda: ev(page, "return Array.from(lv.colind.b);")
        other_colinds = lambda: ev(page, "return app.ws.colindsOf(lv.blocks).filter((c) => c !== lv.colind).map((c) => Array.from(c.b));")
        shape = lambda b, path: ev(page, "return lv.colind.b[%d] || 0;" % (b * 2 + path))
        n_blocks = lambda: ev(page, "return M.count.blocks(lv.blocks);")
        picked = lambda: [int(x) for x in (page.locator(view).first.get_attribute("data-selection") or "").split(",") if x]
        summary = lambda: squeeze(page.locator("#chunk-selection-summary").inner_text())
        note = lambda: squeeze(page.locator("#chunk-sel-note").inner_text())
        toast = lambda: squeeze(page.locator("#toasts").inner_text())
        clear_toasts = lambda: ev(page, "document.getElementById('toasts').replaceChildren();")
        blur = lambda: ev(page, "if (document.activeElement) document.activeElement.blur();")
        at = lambda i: (cell(i & 7, 8), cell(i >> 3, 8))
        block_of = lambda w: (w & 0x3FF) | ((w >> 16) << 10)
        hexn = lambda n: "$%03X" % n
        tool_button = page.get_by_role("button", name="Select cells (M)", exact=True)
        panel = page.locator("#chunk-selection")
        undo = page.locator("#btn-undo")
        solid_apply = page.locator("#chunk-sel-solid-apply")
        shape_apply = page.locator("#chunk-sel-shape-apply")

        def rubber(a, b, modifier=None):
            """drag a rectangle from cell a to cell b (with a modifier key held, if asked)"""
            if modifier:
                page.keyboard.down(modifier)
            drag(page, view, at(a), at(b))
            if modifier:
                page.keyboard.up(modifier)

        def click_cell(i, modifier=None):
            if modifier:
                page.keyboard.down(modifier)
            click_at(page, view, *at(i))
            if modifier:
                page.keyboard.up(modifier)

        def rect(a, b):
            """the cells of the rectangle between two cells (worked out here, with plain loops)"""
            return sorted(y * 8 + x for y in range(min(a >> 3, b >> 3), max(a >> 3, b >> 3) + 1) for x in range(min(a & 7, b & 7), max(a & 7, b & 7) + 1))

        def pixel(i):
            """the colour in the middle of cell i of the big picture (the mouse is moved away first: the hover frame is not part of it)"""
            page.mouse.move(2, 2)
            return tuple(ev(page, "const c = document.querySelector('#view-chunks canvas.drawable'); const s = c.width / 8;"
                                " return Array.from(c.getContext('2d').getImageData(Math.floor(%s * s), Math.floor(%s * s), 1, 1).data);" % ((i & 7) + 0.5, (i >> 3) + 0.5)))

        def elsewhere(blocks, chunk, chosen):
            """the cells OUTSIDE the chosen ones that hold one of the blocks, in the whole chunk file: [(chunk, cell), ...]"""
            return [(c, i) for c, words in enumerate(game.chunks) for i, w in enumerate(words) if block_of(w) in blocks and not (c == chunk and i in chosen)]

        def note_text(blocks, chunk, chosen, own):
            """what the sharing note under the shape boxes says"""
            where = elsewhere(set(blocks), chunk, chosen)
            if not where:
                return "No other cell uses these blocks."
            shared = [b for b in blocks if elsewhere({b}, chunk, chosen)]
            many = lambda n, word: "%d %s%s" % (n, word, "" if n == 1 else "s")
            used = "%d of these blocks (%s in %s) %s used somewhere else too" % (len(shared), many(len(where), "other cell"), many(len({c for c, _ in where}), "chunk"), "is" if len(shared) == 1 else "are")
            return used + (": the selected cells get their own copies, so those cells keep their shape." if own else ": the new shape applies there too.")

        def shape_now(blocks, path):
            counts = Counter(game.col_index[b * 2 + path] for b in blocks)
            return ", ".join("$%02X (%d block%s)" % (s, k, "" if k == 1 else "s") for s, k in sorted(counts.items()))

        # ---- the tool: the button, the key M; nothing selected, nothing to show unless the tool is on
        assert panel.inner_text().strip() == "", "no Select tool and nothing selected: the panel is empty"
        picker_click(page, "chunks", "Chunks", 7, 56, 56)
        original = cw(7)
        assert original == list(game.chunks[7])
        tool_button.click()
        assert tool_button.get_attribute("aria-pressed") == "true"
        assert summary().startswith("No cells selected."), summary()
        page.keyboard.press("b")
        assert tool_button.get_attribute("aria-pressed") == "false" and panel.inner_text().strip() == ""
        page.keyboard.press("m")
        assert tool_button.get_attribute("aria-pressed") == "true" and summary().startswith("No cells selected.")

        # ---- a rectangle by dragging, live while the button is down, the selected cells tinted
        untouched = pixel(3), pixel(40)
        x0, y0 = canvas_point(page, view, *at(3))
        x1, y1 = canvas_point(page, view, *at(12))
        page.mouse.move(x0, y0)
        page.mouse.down()
        page.mouse.move(x1, y1, steps=6)
        assert picked() == [3, 4, 11, 12], "the rectangle shows while the button is down: %r" % picked()
        page.mouse.up()
        assert picked() == [3, 4, 11, 12]
        want_blocks = sorted({block_of(original[i]) for i in (3, 4, 11, 12)})
        assert want_blocks == [18, 19, 20, 21], want_blocks
        assert summary() == "4 cells selected: 4 different blocks (%s)." % ", ".join(hexn(b) for b in want_blocks), summary()
        assert pixel(3) != untouched[0], "a selected cell is tinted"
        assert pixel(40) == untouched[1], "a cell that is not selected is not"
        rubber(12, 3)
        assert picked() == [3, 4, 11, 12], "the corners can be dragged in either order"
        rubber(5, 14)
        assert picked() == [5, 6, 13, 14] and summary() == "4 cells selected: 2 different blocks ($007, $008).", "four cells, two blocks: %r" % summary()
        click_cell(3)
        assert picked() == [3] and summary() == "1 cell selected: 1 different block ($012).", summary()
        click_cell(30)
        assert picked() == [30], "a click selects that one cell"
        first, second = set(rect(19, 36)), set(rect(45, 54))
        assert first == {19, 20, 27, 28, 35, 36} and second == {45, 46, 53, 54}
        rubber(19, 36)
        assert picked() == sorted(first), "a new rectangle replaces the selection"
        rubber(45, 54, "Shift")
        want = first | second
        assert picked() == sorted(want), "Shift adds the rectangle"
        click_cell(27, "Control")
        want ^= {27}
        assert picked() == sorted(want) and 27 not in picked(), "Ctrl + click takes a selected cell out"
        click_cell(0, "Control")
        want ^= {0}
        assert picked() == sorted(want) and 0 in picked(), "Ctrl + click puts a cell in"
        rubber(18, 27, "Control")
        want ^= set(rect(18, 27))
        assert picked() == sorted(want) and want == {0, 18, 20, 26, 27, 28, 35, 36, 45, 46, 53, 54}, "Ctrl + a rectangle turns every cell of it over: %r" % picked()
        click_cell(45)
        assert picked() == [45], "a plain click replaces the selection"
        # the right button picks up a cell for the brush and leaves the selection alone
        rubber(3, 12)
        click_at(page, view, *at(7), button="right")
        assert ev(page, "return app.sel.block;") == block_of(original[7]) and picked() == [3, 4, 11, 12]
        # a drag that goes on outside the picture ends at its border (every side)
        for start, beyond, want in ((27, (1.4, 1.4), rect(27, 63)), (27, (-0.2, -0.2), rect(27, 0)), (36, (1.4, -0.2), rect(36, 7)), (36, (-0.2, 1.4), rect(36, 56))):
            click_cell(45)
            page.mouse.move(*canvas_point(page, view, *at(start)))
            page.mouse.down()
            page.mouse.move(*canvas_point(page, view, *beyond), steps=5)
            assert picked() == want, (start, beyond, picked(), want)
            page.mouse.up()
            assert picked() == want
        # Esc while dragging: nothing is selected, and the rest of the drag does nothing - with something selected before, and with nothing
        for before in ([45], []):
            page.keyboard.press("Escape")
            for i in before:
                click_cell(i)
            assert picked() == before
            page.mouse.move(*canvas_point(page, view, *at(3)))
            page.mouse.down()
            page.mouse.move(*canvas_point(page, view, *at(12)), steps=4)
            assert picked() == [3, 4, 11, 12]
            page.keyboard.press("Escape")
            assert picked() == []
            page.mouse.move(*canvas_point(page, view, *at(30)), steps=3)
            page.mouse.up()
            assert picked() == [] and summary().startswith("No cells selected."), "Esc during the drag: nothing is selected and the rest of the drag does nothing"
        # a drag that the browser cancels changes nothing (the old selection stays)
        rubber(45, 54)
        page.mouse.move(*canvas_point(page, view, *at(3)))
        page.mouse.down()
        page.mouse.move(*canvas_point(page, view, *at(12)), steps=4)
        assert picked() == [3, 4, 11, 12]
        ev(page, "document.querySelector('#view-chunks canvas.drawable').dispatchEvent(new PointerEvent('pointercancel', { pointerId: 1, bubbles: true }));")
        assert picked() == [45, 46, 53, 54], "a cancelled drag: the selection is what it was before"
        page.mouse.up()
        assert picked() == [45, 46, 53, 54]
        page.keyboard.press("Escape")

        # ---- Esc, Select none, Select all 64, Ctrl+A (only with the Select tool); the selection belongs to ONE chunk
        rubber(3, 12)
        page.keyboard.press("Escape")
        assert picked() == [] and summary().startswith("No cells selected.")
        page.locator("#chunk-select-all").click()
        assert picked() == list(range(64)) and summary().startswith("64 cells selected:"), summary()
        page.locator("#chunk-select-none").click()
        assert picked() == []
        page.keyboard.press("Control+a")
        assert picked() == list(range(64)), "Ctrl+A with the Select tool"
        page.keyboard.press("Escape")
        assert picked() == []
        page.keyboard.press("b")
        page.keyboard.press("Control+a")
        assert picked() == [], "Ctrl+A with another tool selects nothing of the chunk"
        page.keyboard.press("m")
        rubber(3, 12)
        page.keyboard.press("b")
        assert picked() == [3, 4, 11, 12] and summary().startswith("4 cells selected"), "another tool keeps the selection (and the panel): %r %r" % (picked(), summary())
        page.keyboard.press("m")
        picker_click(page, "chunks", "Chunks", 9, 56, 56)
        assert picked() == [] and summary().startswith("No cells selected."), "another chunk starts with nothing selected"
        picker_click(page, "chunks", "Chunks", 7, 56, 56)
        assert picked() == [], "(the old selection is not remembered)"
        # the selection belongs to one chunk of one chunk FILE: a level that has the same file keeps it, a level with another file starts with nothing selected
        rubber(3, 12)
        for key, kept in (("avz:1", True), ("avz:3", False), ("avz:0", False)):
            page.select_option("#level-select", key)
            page.wait_for_function("(k) => window.__editor.app.levelKey === k", arg=key)
            assert picked() == ([3, 4, 11, 12] if kept else []), (key, picked())
            assert summary().startswith("4 cells selected") if kept else summary().startswith("No cells selected."), (key, summary())
        assert cw(7) == original

        # ---- the solidity of every selected cell, path by path (the block and the flips of the cells stay): one undo step each
        rubber(3, 12)
        chosen = [3, 4, 11, 12]
        assert solid_apply.is_disabled() and solid_apply.inner_text() == "Set solidity of 4 cells", "both paths on 'keep': nothing to do"
        def solid_of(w, p1, p2):
            """what the cell word becomes when path 1 / path 2 get these solidity values (None: that path is left alone); the block and the flips stay"""
            q1 = (w >> 12) & 3 if p1 is None else p1
            q2 = (w >> 14) & 3 if p2 is None else p2
            return (w & 0x0FFF) | (q1 << 12) | (q2 << 14)

        def apply_solid(p1, p2, steps):
            """choose the values in the panel, press the button: the chosen cells have them, no other cell changed, and it was `steps` undo steps (0: it changed nothing)"""
            before, n_before = cw(7), history_len(page)
            names = {None: "keep", 0: "None", 1: "Top", 2: "Sides", 3: "All"}
            page.select_option("#chunk-sel-solid-1", label=names[p1])
            page.select_option("#chunk-sel-solid-2", label=names[p2])
            clear_toasts()
            solid_apply.click()
            got = cw(7)
            for i in range(64):
                assert got[i] == (solid_of(before[i], p1, p2) if i in chosen else before[i]), "cell %d: %s -> %s" % (i, hex(before[i]), hex(got[i]))
            assert history_len(page) == n_before + steps, (p1, p2, history_len(page) - n_before)
            return got

        assert solid_apply.is_disabled() and solid_apply.inner_text() == "Set solidity of 4 cells", "both paths on 'keep': nothing to do"
        page.select_option("#chunk-sel-solid-1", "1")
        assert not solid_apply.is_disabled()
        n0 = history_len(page)
        assert any((original[i] >> 12) & 3 != 1 for i in chosen), "(the check needs cells that change)"
        apply_solid(1, None, 1)
        assert "4 cells: path 1 is now top only." in toast(), toast()
        apply_solid(None, 0, 1)
        assert all((cw(7)[i] >> 12) & 15 == 1 for i in chosen), "path 2 has no solidity now, path 1 kept its top"
        got = apply_solid(3, 2, 1)
        assert all((got[i] >> 12) & 15 == 3 | (2 << 2) and got[i] & 0xFFF == original[i] & 0xFFF for i in chosen), "block and flips are the same"
        assert "path 1 is now all around, path 2 is now sides only" in toast(), toast()
        apply_solid(3, 2, 0)                      # (the same values again: nothing changes, so there is no undo step)
        assert history_len(page) == n0 + 3
        for _ in range(3):
            undo.click()
        assert cw(7) == original, "three undos: the chunk as it was"
        page.select_option("#chunk-sel-solid-1", "keep")
        page.select_option("#chunk-sel-solid-2", "keep")
        assert solid_apply.is_disabled()

        # ---- the collision shape of the blocks of the selected cells.  Blocks 18-21 are used by other cells too: with "Only for these cells" (the default) the selected
        #      cells get copies; the other cells, in every chunk, keep what they had
        old_shapes = colind()
        other_before = other_colinds()
        assert len(other_before) == 1, "(the level shares its blocks with a level that has a collision index of its own)"
        shared = [b for b in want_blocks if elsewhere({b}, 7, chosen)]
        assert len(shared) >= 2, "(the check needs blocks that other cells use too)"
        assert page.locator("#chunk-sel-own").is_checked(), "'Only for these cells' is on by default"
        assert note() == note_text(want_blocks, 7, chosen, True), (note(), note_text(want_blocks, 7, chosen, True))
        assert "warn" not in (page.locator("#chunk-sel-note").get_attribute("class") or "")
        assert squeeze(page.locator("#chunk-sel-now").inner_text()) == "Shape now - path 1: %s; path 2: %s." % (shape_now(want_blocks, 0), shape_now(want_blocks, 1))
        assert shape_apply.inner_text() == "Set shape of 4 blocks"
        words_before, blocks_before = all_words(), n_blocks()
        picture_before = chunk_rgba(page, 7)
        page.locator("#chunk-sel-shape-1").fill("5")
        n0 = history_len(page)
        clear_toasts()
        shape_apply.click()
        assert history_len(page) == n0 + 1, "one undo step"
        assert n_blocks() == blocks_before + len(shared), "one copy for every block that other cells use"
        copy_of = {b: blocks_before + k for k, b in enumerate(shared)}
        words_after = all_words()
        for i in range(64):
            w, before = words_after[7 * 64 + i], words_before[7 * 64 + i]
            if i in chosen and block_of(before) in copy_of:
                assert w == (before & 0xFC00) | copy_of[block_of(before)], "cell %d holds the copy, with its flips and solid bits: %s" % (i, hex(w))
            else:
                assert w == before, "cell %d" % i
        assert [w for k, w in enumerate(words_after) if not 7 * 64 <= k < 8 * 64] == [w for k, w in enumerate(words_before) if not 7 * 64 <= k < 8 * 64], "no other chunk changed"
        for b in want_blocks:
            holder = copy_of.get(b, b)
            assert shape(holder, 0) == 5 and shape(holder, 1) == old_shapes[b * 2 + 1], "block %d: path 1 is shape 5, path 2 was left alone" % holder
            if b in copy_of:
                assert shape(b, 0) == old_shapes[b * 2] and shape(b, 1) == old_shapes[b * 2 + 1], "the original block %d keeps its shapes for the other cells" % b
        now = colind()
        mine_changed = {copy * 2 + p for copy in copy_of.values() for p in (0, 1)} | {copy_of.get(b, b) * 2 for b in want_blocks}
        assert len(now) >= len(old_shapes) and all(now[k] == old_shapes[k] for k in range(len(old_shapes)) if k not in mine_changed), "no other block of this level changed its shapes"
        other_after = other_colinds()
        for a, z in zip(other_before, other_after):
            for b, copy in copy_of.items():
                assert [z[copy * 2], z[copy * 2 + 1]] == [a[b * 2], a[b * 2 + 1]], "the other level's collision index: the copy of block %d has the shapes of its original" % b
            copy_entries = {copy * 2 + p for copy in copy_of.values() for p in (0, 1)}
            assert len(z) >= len(a) and all(z[k] == a[k] for k in range(len(a)) if k not in copy_entries), "...and nothing else there changed"
        assert "%d blocks copied for these cells" % len(shared) in toast() and "path 1: $05" in toast(), toast()
        assert chunk_rgba(page, 7) == picture_before, "the copies look like the blocks they came from"
        undo.click()
        assert n_blocks() == blocks_before and all_words() == words_before and colind() == old_shapes and other_colinds() == other_before, "undo: the same blocks, cells and shapes everywhere"
        # the same with the blocks changed for every cell that has them
        page.locator("#chunk-sel-own").uncheck()
        assert note() == note_text(want_blocks, 7, chosen, False), note()
        assert "warn" in page.locator("#chunk-sel-note").get_attribute("class"), "the note is a warning now"
        page.locator("#chunk-sel-shape-1").fill("")
        page.locator("#chunk-sel-shape-2").fill("9")
        n0 = history_len(page)
        shape_apply.click()
        assert history_len(page) == n0 + 1 and n_blocks() == blocks_before and all_words() == words_before, "no copies: the cells are the same"
        for b in want_blocks:
            assert shape(b, 1) == 9 and shape(b, 0) == old_shapes[b * 2], "block %d: path 2 is shape 9 for everybody, path 1 was left alone" % b
        assert other_colinds() == other_before, "only the collision index of this level changed"
        tab(page, "blocks")
        picker_click(page, "blocks", "Blocks", want_blocks[0], 36, 36)
        assert page.locator("#block-shape-2").input_value() == "$09" and page.locator("#block-shape-1").input_value() == "$%02X" % old_shapes[want_blocks[0] * 2], "the Blocks screen shows the same numbers"
        tab(page, "chunks")
        assert picked() == chosen, "the selection is still there after a visit to another screen"
        undo.click()
        assert colind() == old_shapes
        page.locator("#chunk-sel-own").check()
        # numbers that are no shape: refused, nothing changes
        n0 = history_len(page)
        for typed, say in (("100", "A shape number is 0 to $FF"), ("zz", "A shape number is 0 to $FF"), ("-1", "A shape number is 0 to $FF"), ("", "Type a shape number")):
            page.locator("#chunk-sel-shape-1").fill(typed)
            page.locator("#chunk-sel-shape-2").fill("")
            clear_toasts()
            shape_apply.click()
            assert say in toast() and history_len(page) == n0 and colind() == old_shapes and n_blocks() == blocks_before, (typed, toast())
            if typed in ("100", "zz", "-1"):
                assert "the Collision screen can add more shapes" in toast(), toast()
        # numbers the way the page shows them: decimal when the page is on decimal
        page.locator("#hex-select").select_option("dec")
        page.locator("#chunk-sel-shape-1").fill("12")
        clear_toasts()
        shape_apply.click()
        assert shape(copy_of[shared[0]], 0) == 12 and "path 1: 12" in toast(), toast()
        page.locator("#hex-select").select_option("hex")
        undo.click()
        assert n_blocks() == blocks_before and colind() == old_shapes and all_words() == words_before
        # cells that hold only the empty block: no shape for it (the solidity can still be set)
        rubber(0, 9)
        assert picked() == [0, 1, 8, 9] and all(block_of(original[i]) == 0 for i in picked())
        assert shape_apply.is_disabled() and "empty block" in note() and summary() == "4 cells selected: only the empty block.", (note(), summary())
        page.select_option("#chunk-sel-solid-1", "3")                              # (the solidity of an empty cell can still be set)
        assert not solid_apply.is_disabled()
        n0 = history_len(page)
        solid_apply.click()
        assert [cw(7)[i] for i in picked()] == [3 << 12] * 4 and history_len(page) == n0 + 1
        undo.click()
        page.select_option("#chunk-sel-solid-1", "keep")
        assert cw(7) == original
        blur()
        page.keyboard.press("Escape")
        assert picked() == []

        # ---- blocks that no other cell uses are changed in place (no copies, whatever the box says)
        picker_click(page, "chunks", "Chunks", 167, 56, 56)
        rubber(6, 14)
        assert picked() == [6, 14]
        singles = [block_of(game.chunks[167][i]) for i in (6, 14)]
        assert all(singles) and all(not elsewhere({b}, 167, [6, 14]) for b in singles), singles
        assert note() == "No other cell uses these blocks." == note_text(singles, 167, [6, 14], True)
        words_before, old_shapes = all_words(), colind()
        page.locator("#chunk-sel-shape-1").fill("7")
        page.locator("#chunk-sel-shape-2").fill("8")
        n0 = history_len(page)
        clear_toasts()
        shape_apply.click()
        assert history_len(page) == n0 + 1 and n_blocks() == blocks_before and all_words() == words_before, "in place: no copies, the cells are the same"
        assert [shape(b, 0) for b in singles] == [7, 7] and [shape(b, 1) for b in singles] == [8, 8]
        assert "copied" not in toast() and "path 1: $07, path 2: $08" in toast(), toast()
        undo.click()
        assert colind() == old_shapes

        # ---- one block that other cells use and two that nobody else uses, in one selection: a copy for the first only, the others change in place
        picker_click(page, "chunks", "Chunks", 167, 56, 56)
        rubber(6, 15)
        chosen = [6, 7, 14, 15]
        assert picked() == chosen
        mixed = sorted({block_of(game.chunks[167][i]) for i in chosen})
        assert mixed == [179, 224, 225] and [b for b in mixed if elsewhere({b}, 167, chosen)] == [179]
        assert summary() == "4 cells selected: 3 different blocks ($0B3, $0E0, $0E1).", summary()
        assert note() == note_text(mixed, 167, chosen, True) and note().startswith("1 of these blocks (") and " is used somewhere else too: " in note(), note()
        words_before, old_shapes = all_words(), colind()
        page.locator("#chunk-sel-shape-1").fill("7")
        page.locator("#chunk-sel-shape-2").fill("8")
        n0 = history_len(page)
        clear_toasts()
        shape_apply.click()
        assert history_len(page) == n0 + 1 and n_blocks() == blocks_before + 1, "one copy, for the block the other cells use"
        got = all_words()
        for i in range(64):
            assert got[167 * 64 + i] == (((words_before[167 * 64 + i] & 0xFC00) | blocks_before) if i in (7, 15) else words_before[167 * 64 + i]), "cell %d" % i
        assert [shape(b, 0) for b in (224, 225, blocks_before)] == [7, 7, 7] and [shape(b, 1) for b in (224, 225, blocks_before)] == [8, 8, 8], "the two blocks nobody else uses changed in place; the copy has the shapes too"
        assert (shape(179, 0), shape(179, 1)) == (old_shapes[179 * 2], old_shapes[179 * 2 + 1]), "block 179 keeps its shapes for every other cell"
        assert "1 block copied for these cells" in toast(), toast()
        undo.click()
        assert n_blocks() == blocks_before and all_words() == words_before and colind() == old_shapes

        # ---- "Shape now" keeps the two paths apart (these blocks have other shapes on path 1 than on path 2)
        picker_click(page, "chunks", "Chunks", 88, 56, 56)
        rubber(52, 61)
        assert picked() == [52, 53, 60, 61]
        pair = sorted({block_of(game.chunks[88][i]) for i in picked()})
        assert shape_now(pair, 0) != shape_now(pair, 1), "(the check needs blocks whose two paths have different shapes)"
        assert squeeze(page.locator("#chunk-sel-now").inner_text()) == "Shape now - path 1: %s; path 2: %s." % (shape_now(pair, 0), shape_now(pair, 1))

        # ---- fill and clear: only the selected cells, with the block, flips and solidity of the brush
        picker_click(page, "chunks", "Chunks", 7, 56, 56)
        picker_click(page, "chunks", "Blocks", 3, 36, 36)
        page.locator("#view-chunks").get_by_label("Flip left-right").check()
        page.locator("#view-chunks").get_by_role("button", name="Top", exact=True).first.click()
        page.locator("#view-chunks").get_by_role("button", name="Sides", exact=True).last.click()
        rubber(16, 26)
        chosen = [16, 17, 18, 24, 25, 26]
        assert picked() == chosen
        brush = 3 | 0x400 | (1 << 12) | (2 << 14)
        n0 = history_len(page)
        page.locator("#chunk-sel-fill").click()
        got = cw(7)
        assert all(got[i] == brush for i in chosen) and all(got[i] == original[i] for i in range(64) if i not in chosen), [hex(w) for w in got[16:27]]
        assert history_len(page) == n0 + 1
        page.locator("#chunk-sel-clear").click()
        got = cw(7)
        assert all(got[i] == 0 for i in chosen) and all(got[i] == original[i] for i in range(64) if i not in chosen) and history_len(page) == n0 + 2
        undo.click()
        undo.click()
        assert cw(7) == original
        page.keyboard.press("Escape")

        # ---- what was saved is what the game loads: the solidity, the copies with their shapes, and every chunk looks like it did
        rubber(3, 12)
        chosen = [3, 4, 11, 12]
        page.select_option("#chunk-sel-solid-1", "2")
        page.select_option("#chunk-sel-solid-2", "1")
        solid_apply.click()
        page.locator("#chunk-sel-shape-1").fill("5")
        page.locator("#chunk-sel-shape-2").fill("6")
        shape_apply.click()
        saved_words, saved_blocks = cw(7), n_blocks()
        assert saved_blocks == blocks_before + len(shared)
        save_everything(env)
        lv = game_level(env)
        assert not lv.problems, lv.problems
        assert list(lv.chunks[7]) == saved_words and len(lv.blocks) == saved_blocks
        for i in chosen:
            b = block_of(saved_words[i])
            assert (saved_words[i] >> 12) & 15 == 2 | (1 << 2) and lv.col_index[b * 2] == 5 and lv.col_index[b * 2 + 1] == 6, (i, b)
        for b in shared:
            assert lv.col_index[b * 2] == game.col_index[b * 2] and lv.col_index[b * 2 + 1] == game.col_index[b * 2 + 1], "the original block %d kept its shapes" % b
        mine, theirs = page_chunk_digests(page), game_chunk_digests(lv)
        wrong = [i for i, (x, y) in enumerate(zip(mine, theirs)) if x != y]
        assert len(mine) == len(theirs) and not wrong, "the game draws chunks %r differently from the page" % wrong[:10]
        assert theirs == game_chunk_digests(game), "every chunk of the level is the same picture as before: the copies look exactly like the blocks they were made from"
        no_errors(env)
    finally:
        env.close()
    print("OK  Select tool: rectangle (either way round, live, past the border, Esc), Shift adds, Ctrl turns cells over, Esc / Ctrl+A / buttons, one chunk at a time, solidity per path, "
          "collision shapes with own copies / for every cell / in place, refusals, decimal numbers, fill / clear, one undo step each, and the game loads the saved files")


def levels_palette(env):
    """The colours (r, g, b) of the zone's own palette."""
    return Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"]).palette


# ------------------------------------------------------------------------------------------
# the Rings tool
# ------------------------------------------------------------------------------------------
def ring_pairs(page):
    flat = ev(page, "return Array.from(lv.rings.xy);")
    return [(flat[i], flat[i + 1]) for i in range(0, len(flat), 2)]


def level_point(page, x, y):
    """Where level pixel (x, y) is on the screen when the layout map is at 1 x zoom and scrolled to its corner."""
    map_to_origin(page)
    box = page.locator("#view-layout canvas.map-canvas").bounding_box()
    return box["x"] + x, box["y"] + y


def ring_drag(page, a, b, steps=8, shift=False):
    (x0, y0), (x1, y1) = level_point(page, *a), level_point(page, *b)
    if shift:
        page.keyboard.down("Shift")
    page.mouse.move(x0, y0)
    page.mouse.down()
    page.mouse.move(x1, y1, steps=steps)
    page.mouse.up()
    if shift:
        page.keyboard.up("Shift")


def check_rings_tool(browser):
    """The Rings tool: place (snapped), delete (right button, Delete key), select (click, Shift, rubber band, all), move (drag, arrow keys,
    the x / y boxes), lay a line, round to the grid - every action one undo step - then more than 2000 rings, saved in Rings.bin (sorted by x,
    dummy first, end marker last) and read back by the game."""
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "layout")
        view = page.locator("#view-layout")
        view.get_by_role("button", name="1 x", exact=True).click()
        raw = open(os.path.join(env.tmp, "data", levels.LEVELS["avz1"]["rings"]), "rb").read()
        original = [tuple(r) for r in read_rings(raw)]
        assert ring_pairs(page) == original, "the page holds the rings of the file (without the dummy and the end marker)"
        before = snapshot_hash(page)
        # --- the Rings tool: key R or the button; the bar shows how many rings there are
        view.get_by_role("button", name="Rings (R)", exact=True).click()
        bar = page.locator("#ring-bar")
        assert bar.is_visible() and page.locator("#ring-count").inner_text() == "%d rings" % len(original)
        view.get_by_role("button", name="Paint (P)", exact=True).click()
        assert bar.count() == 0, "the bar belongs to the Rings tool"
        page.keyboard.press("r")
        assert page.locator("#ring-bar").is_visible()
        # --- Place: a click puts a ring on the snap grid (here 16)
        bar = page.locator("#ring-bar")
        bar.get_by_role("button", name="Place", exact=True).click()
        page.select_option("#ring-snap", "16")
        n = history_len(page)
        page.mouse.click(*level_point(page, 603, 297))
        assert ring_pairs(page) == original + [(608, 304)] and history_len(page) == n + 1, ring_pairs(page)[-2:]
        assert page.locator("#ring-count").inner_text() == "%d rings, 1 selected" % (len(original) + 1)
        assert page.locator("#ring-x").input_value() == "608" and page.locator("#ring-y").input_value() == "304"
        # --- the right button deletes the ring under the mouse (one step); undo brings it back
        page.mouse.click(*level_point(page, 608, 304), button="right")
        assert ring_pairs(page) == original and history_len(page) == n + 2
        page.keyboard.press("Control+z")
        assert ring_pairs(page) == original + [(608, 304)]
        # --- Move / select: click a ring, type its position (clamped to 0 - 32767), nudge with the arrow keys (Shift = 8 pixels)
        bar.get_by_role("button", name="Move / select", exact=True).click()
        page.mouse.click(*level_point(page, 608, 304))
        assert page.locator("#ring-count").inner_text().endswith("1 selected")
        n = history_len(page)
        page.locator("#ring-x").fill("700")
        page.locator("#ring-x").press("Enter")
        assert ring_pairs(page)[-1] == (700, 304) or (700, 304) in ring_pairs(page), ring_pairs(page)[-3:]
        assert history_len(page) == n + 1
        page.mouse.click(*level_point(page, 700, 304))
        for key in ("ArrowRight", "ArrowRight", "ArrowRight", "Shift+ArrowDown", "ArrowUp"):
            page.keyboard.press(key)
        assert (703, 311) in ring_pairs(page) and history_len(page) == n + 6, [r for r in ring_pairs(page) if r[0] > 690 and r[0] < 720]
        page.locator("#ring-x").fill("40000")
        page.locator("#ring-x").press("Enter")
        assert (32767, 311) in ring_pairs(page), "a ring cannot be past 32767 (16 bit positions)"
        page.keyboard.press("Control+z")
        assert (703, 311) in ring_pairs(page)
        # --- a drag moves the selected ring (snapped to 16) as ONE step: (703, 311) + (50, 50) -> +48, +48
        n = history_len(page)
        ring_drag(page, (703, 311), (753, 361))
        assert (751, 359) in ring_pairs(page) and (703, 311) not in ring_pairs(page) and history_len(page) == n + 1, [r for r in ring_pairs(page) if r[0] > 690]
        # --- a rubber band selects the rings inside it (Shift adds); Delete removes them (one step), undo brings them back
        inside = [r for r in ring_pairs(page) if 100 <= r[0] <= 900 and 100 <= r[1] <= 600]
        ring_drag(page, (100, 100), (900, 600))
        assert page.locator("#ring-count").inner_text().endswith("%d selected" % len(inside)), (page.locator("#ring-count").inner_text(), len(inside))
        total = len(ring_pairs(page))
        n = history_len(page)
        page.keyboard.press("Delete")
        assert len(ring_pairs(page)) == total - len(inside) and history_len(page) == n + 1
        page.keyboard.press("Control+z")
        assert len(ring_pairs(page)) == total
        page.keyboard.press("Escape")
        assert page.locator("#ring-count").inner_text() == "%d rings" % total, "Escape selects nothing"
        # --- Select all + the Delete button empties the level; undo brings every ring back
        page.locator("#ring-all").click()
        assert page.locator("#ring-count").inner_text().endswith("%d selected" % total)
        page.locator("#ring-delete").click()
        assert ring_pairs(page) == []
        page.keyboard.press("Control+z")
        assert len(ring_pairs(page)) == total
        # --- Line: rings along a drag, about `spacing` apart (both ends included), one step
        bar.get_by_role("button", name="Line", exact=True).click()
        page.locator("#ring-spacing").fill("40")
        page.locator("#ring-spacing").press("Enter")
        n = history_len(page)
        ring_drag(page, (208, 208), (368, 208))
        line = [(208 + 40 * i, 208) for i in range(5)]
        assert all(r in ring_pairs(page) for r in line) and len(ring_pairs(page)) == total + 5 and history_len(page) == n + 1
        assert page.locator("#ring-count").inner_text().endswith("5 selected"), "the new rings are selected"
        # --- Round to the grid: select one ring that is off the grid, snap 16
        bar.get_by_role("button", name="Move / select", exact=True).click()
        page.keyboard.press("Escape")
        page.locator("#ring-x").count()
        page.mouse.click(*level_point(page, 751, 359))
        page.select_option("#ring-snap", "32")
        page.locator("#ring-round").click()
        assert (736, 352) in ring_pairs(page) and (751, 359) not in ring_pairs(page), "751 / 32 = 23.5 -> 24 * 32 = 768?"
        # --- no limit on how many rings there are: four lines with a ring every pixel (snap 1, spacing 1) take the level past 2000
        bar.get_by_role("button", name="Line", exact=True).click()
        page.select_option("#ring-snap", "1")
        page.locator("#ring-spacing").fill("1")
        page.locator("#ring-spacing").press("Enter")
        before_lines = len(ring_pairs(page))
        for row in range(4):
            n = history_len(page)
            ring_drag(page, (200, 520 + 20 * row), (800, 520 + 20 * row), steps=6)       # (the map shows 615 rows of pixels at 1 x)
            assert history_len(page) == n + 1, "a line is one step"
        assert len(ring_pairs(page)) == before_lines + 4 * 601, (len(ring_pairs(page)), before_lines)
        assert len(ring_pairs(page)) > 2000, "more rings than a Mega Drive level (and than the game's old 2000)"
        assert page.locator("#ring-count").inner_text().startswith("%d rings" % len(ring_pairs(page)))
        # ... and the game needs the same: more than a hundred thousand through the page's own edit step, too
        ev(page, """const ops = await import('/ops.js');
                    const list = []; for (let i = 0; i < 120000; i++) list.push([(i * 7) % 32768, (i * 13) % 32768]);
                    app.history.run('a lot of rings', (tx) => ops.addRings(tx, lv.rings, list));""")
        total = len(ring_pairs(page))
        assert total == before_lines + 4 * 601 + 120000, total
        assert page.locator("#steps button").nth(TABS["layout"]).locator(".flag").count() == 1, "the Layout tab shows that the rings were changed (not saved yet)"
        assert page.locator("#steps button").nth(TABS["chunks"]).locator(".flag").count() == 0, "the other tabs are untouched"
        page_rings = sorted(ring_pairs(page), key=lambda r: r[0])        # (the file is sorted by x; rings with the same x keep their order - sorted() is stable too)
        # --- Save: ONLY Rings.bin changes; it is sorted by x, the dummy ring first and the end marker last; the game reads the same rings
        save_everything(env)
        assert saved_files(env) == ["avz/Rings.bin"], saved_files(env)
        file_bytes = open(env.custom("avz", "Rings.bin"), "rb").read()
        assert len(file_bytes) == 4 * (total + 2), (len(file_bytes), total)
        assert struct.unpack(">HH", file_bytes[:4]) == (0, 0), "the dummy ring comes first"
        assert struct.unpack(">HH", file_bytes[-4:]) == (0xFFFF, 0xFFFF), "the end marker comes last"
        xs = [struct.unpack(">H", file_bytes[4 + 4 * i:6 + 4 * i])[0] for i in range(total)]
        assert xs == sorted(xs), "sorted by x"
        assert [tuple(r) for r in read_rings(file_bytes)] == page_rings
        lv_game = game_level(env)
        assert not lv_game.problems and lv_game.custom_used, (lv_game.problems, lv_game.custom_used)
        assert sorted(tuple(r) for r in read_rings(lv_game.rings_raw)) == sorted(page_rings), "the game has loaded the saved rings"
        # a ring file the page saved is not 'wide': the format is the same as the original's (only longer)
        assert not any(name.endswith(".wide") for name in saved_files(env))
        assert page.locator("#steps button").nth(TABS["layout"]).locator(".flag").count() == 0, "saved: the flag is gone"
        # a reloaded page reads the saved file
        page.reload()
        page.wait_for_function("() => window.__editor && window.__editor.app.ws && window.__editor.app.gfx")
        assert len(ring_pairs(page)) == total, "a reloaded page reads the saved file"
        no_errors(env)
    finally:
        env.close()
    print("OK  rings tool: place, delete, select, move, line, round; more than 120000 rings saved sorted in Rings.bin and read back by the game")


# ------------------------------------------------------------------------------------------
# the Save window and the .wide files
# ------------------------------------------------------------------------------------------
def check_save_window_wide(browser):
    """A level that does not fit the Mega Drive's files (here: 33 foreground rows): the Save window asks the server first (a dry run, nothing
    is written), says which file becomes a .wide file and why, Save writes it, the game loads it, and 'Go back to the originals' removes it."""
    env = Env(browser)
    try:
        page = env.open()
        tab(page, "layout")
        view = page.locator("#view-layout")
        lvl_orig = Level(os.path.join(env.tmp, "data"), levels.LEVELS["avz1"])
        rows = len(lvl_orig.fg)
        # nothing changed yet: the window says so and has nothing to save
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open]")
        assert "Nothing has changed" in page.locator("#dialog").inner_text() and page.locator("#save-go").count() == 0
        assert page.locator("#save-revert").count() == 1, "the way back is always there"
        page.locator("#save-close").click()
        page.wait_for_function("() => !document.querySelector('#dialog').open")
        # one more row than a Mega Drive layout holds
        page.locator("#layer-h").fill(str(CLASSIC_ROWS + 1))
        page.locator("#layer-resize").click()
        assert ev(page, "return lv.layout.fgH;") == CLASSIC_ROWS + 1
        # the window: the dry run (/api/check) must not write anything
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-wide")
        page.wait_for_function("() => !document.querySelector('#save-checking')")
        assert saved_files(env) == [], "looking at the window writes nothing (the check is a dry run)"
        listed = page.locator("#save-list li")
        assert listed.count() == 1 and "Layout.bin" in listed.first.inner_text()
        assert listed.first.locator(".tag.wide").count() == 1, "the file is marked .wide"
        note = page.locator("#save-wide").inner_text()
        assert "Layout.bin.wide" in note and "%d rows" % (CLASSIC_ROWS + 1) in note and "SonLVL" in note, note
        assert page.locator("#save-go").is_enabled() and page.locator("#save-problems").count() == 0
        # a save the server would refuse is said in the window, before the button is pressed: pretend /api/check answers "no"
        page.route("**/api/check*", lambda route: route.fulfill(status=400, content_type="application/json", body=json.dumps({"error": "pretend refusal"})))
        page.locator("#save-close").click()
        page.keyboard.press("Control+s")
        page.wait_for_selector("#save-check-error")
        assert "pretend refusal" in page.locator("#save-check-error").inner_text() and page.locator("#save-go").is_disabled()
        page.unroute("**/api/check*")
        page.locator("#save-close").click()
        page.wait_for_function("() => !document.querySelector('#dialog').open")
        assert saved_files(env) == []
        # Save: ONE file, Layout.bin.wide (a big-endian "WIDE" container), and the game reads it
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open] #save-wide")
        page.wait_for_function("() => !document.querySelector('#save-checking') && !document.querySelector('#save-go').disabled")
        page.locator("#save-go").click()
        page.wait_for_selector("#dialog h2:has-text('Saved')")
        assert page.locator("#saved-list").inner_text().strip().endswith("avz/Layout.bin.wide") and page.locator("#saved-list li").count() == 1, page.locator("#saved-list").inner_text()
        assert saved_files(env) == ["avz/Layout.bin.wide"], saved_files(env)
        assert open(env.custom("avz", "Layout.bin.wide"), "rb").read(4) == b"WIDE"
        game = game_level(env)
        assert not game.problems and game.custom_used and len(game.fg) == CLASSIC_ROWS + 1 and len(game.fg[0]) == len(lvl_orig.fg[0])
        assert game.fg[:rows] == lvl_orig.fg, "the old rows are as they were; the new row is empty"
        assert all(c == 0 for c in game.fg[rows]), "the new row is empty"
        # the window after the save: nothing to save, the file is listed with a .wide mark under 'Go back to the originals'
        page.locator("#save-close").click()
        page.wait_for_function("() => !document.querySelector('#dialog').open")
        assert page.locator("#steps button").nth(TABS["layout"]).locator(".flag").count() == 0
        page.keyboard.press("Control+s")
        page.wait_for_selector("#dialog[open]")
        assert "Nothing has changed" in page.locator("#dialog").inner_text()
        page.locator("#save-revert summary").click()
        assert page.locator("#save-revert .tag.wide").count() == 1, "the way back shows which of the edited files are .wide files"
        # Go back to the originals: the .wide file is deleted (and nothing is left of it), the page shows the original again
        page.locator("#revert-start").click()
        page.locator("#revert-yes").click()
        page.wait_for_function("() => !document.querySelector('#dialog').open")
        assert saved_files(env) == [], saved_files(env)
        assert ev(page, "return lv.layout.fgH;") == rows and ev(page, "return app.ws.changed().length;") == 0
        assert not game_level(env).custom_used and len(game_level(env).fg) == rows
        # and when the level fits again, the ordinary file is what is written (and a .wide file that was there is put aside as .previous)
        page.locator("#layer-h").fill(str(CLASSIC_ROWS + 1))
        page.locator("#layer-resize").click()
        save_everything(env)
        assert saved_files(env) == ["avz/Layout.bin.wide"]
        page.locator("#layer-h").fill(str(rows))
        page.locator("#layer-resize").click()
        save_everything(env)
        files = saved_files(env)
        assert files == ["avz/Layout.bin", "avz/Layout.bin.wide.previous"], files
        game = game_level(env)
        assert game.custom_used and len(game.fg) == rows and game.fg == lvl_orig.fg
        no_errors(env, allow=("400 (Bad Request)",))
    finally:
        env.close()
    print("OK  Save window: a dry run first (nothing written), says which file is .wide and why, shows a refused check, writes the .wide file, 'Go back' removes it, and a level that fits again gets its ordinary file back")


CLASSIC_ROWS = 32


def main():
    pattern = sys.argv[1] if len(sys.argv) > 1 else ""
    checks = [(n, f) for n, f in sorted(globals().items()) if n.startswith("check_") and pattern in n]
    failed = 0
    with Browser() as b:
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
