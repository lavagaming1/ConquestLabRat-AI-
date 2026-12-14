"""Drives the importer's PAGE in a real browser and checks what it writes.       python tests/importer_browser_checks.py [filter]

It starts the importer (tools/sprite_importer.py) on a throw-away copy of the game's art, opens the page in Chromium, clicks through
the same steps a person would (open a picture, cut it, name frames, put origins, build an animation, save ...) and then looks at the
FILES that came out: the pixels, the frame table, and whether the game's own loader (engine/assets.py) can use them.

Needs Playwright with its browser (pip install playwright, then: playwright install chromium) and Pillow.  Without them it says
SKIPPED - the importer itself needs neither.  Set IMPORTER_SHOTS=some/folder to also get a screenshot of every step.
"""
import base64
import json
import os
import shutil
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

try:
    from playwright.sync_api import sync_playwright
    from PIL import Image, ImageDraw
except ImportError as exc:
    print("SKIPPED  %s - the page was not tested in a browser (the importer itself does not need it)." % exc)
    sys.exit(0)

import fake_pygame as fp  # noqa: E402
sys.modules["pygame"] = fp
import sprite_importer as si  # noqa: E402
from engine.assets import Assets  # noqa: E402
from engine.sprites import Animator  # noqa: E402

SHOTS = os.environ.get("IMPORTER_SHOTS")
MAGENTA = (255, 0, 255)


# ------------------------------------------------------------------------------------------
# a throw-away importer + pictures to open
# ------------------------------------------------------------------------------------------
class Env:
    """A copy of the game's art (assets/objects and assets/sonic), a server for it, some test pictures, and a browser page."""

    def __init__(self, browser):
        self.tmp = tempfile.mkdtemp(prefix="importer_browser_")
        for folder in ("objects", "sonic"):
            shutil.copytree(os.path.join(ROOT, "assets", folder), os.path.join(self.tmp, "assets", folder))
        self.pictures = os.path.join(self.tmp, "pictures")
        os.makedirs(self.pictures)
        self.server = si.make_server(self.tmp, token="testtoken")
        self.thread = threading.Thread(target=self.server.serve_forever, daemon=True)
        self.thread.start()
        self.logs = []
        self.page = browser.new_page(viewport={"width": 1280, "height": 900}, accept_downloads=False)
        self.page.on("console", lambda m: self.logs.append(m.type + ": " + m.text) if m.type in ("error", "warning") else None)
        self.page.on("pageerror", lambda e: self.logs.append("PAGEERROR: " + str(e)))
        self.page.on("dialog", lambda d: d.accept())
        self.shot_count = 0

    def open(self):
        self.page.goto(self.server.url)
        self.page.wait_for_selector("#steps button")
        # the page's state, for wait_for_function: (Playwright does NOT wait for a predicate that returns a Promise - it returns at once -
        # so the predicates below must be plain functions, and need the store on the window)
        self.page.evaluate("async () => { window.__store = await import('/store.js'); }")
        return self.page

    def close(self):
        if sys.exc_info()[1] is not None:                       # the check is failing: say what the page was showing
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
            self.page.screenshot(path=os.path.join(SHOTS, "%s_%02d.png" % (label, self.shot_count)), full_page=True)

    def custom(self, *parts):
        return os.path.join(self.tmp, "assets_custom", *parts)

    # ---- test pictures ----
    def grid_sheet(self):
        """8 cells of 32 x 32 on a magenta background: a blue robot whose legs swing (cell i has its own look)."""
        path = os.path.join(self.pictures, "grid_sheet.png")
        im = Image.new("RGB", (128, 64), MAGENTA)
        d = ImageDraw.Draw(im)
        for i in range(8):
            cx, cy = (i % 4) * 32, (i // 4) * 32
            d.rectangle([cx + 8, cy + 6, cx + 23, cy + 20], fill=(40, 90, 220))
            d.rectangle([cx + 11, cy + 2, cx + 20, cy + 7], fill=(250, 210, 150))
            swing = (i % 4) * 2 - 3
            d.rectangle([cx + 9 + swing, cy + 21, cx + 13 + swing, cy + 29], fill=(30, 30, 80))
            d.rectangle([cx + 18 - swing, cy + 21, cx + 22 - swing, cy + 29], fill=(30, 30, 80))
        im.save(path)
        return path, im

    def irregular_sheet(self):
        path = os.path.join(self.pictures, "irregular.png")
        im = Image.new("RGBA", (200, 90), (0, 0, 0, 0))
        d = ImageDraw.Draw(im)
        d.ellipse([4, 10, 40, 46], fill=(220, 60, 60, 255))
        d.rectangle([60, 30, 100, 80], fill=(60, 180, 90, 255))
        d.polygon([(130, 10), (190, 50), (130, 85)], fill=(240, 200, 40, 255))
        im.save(path)
        return path, im

    def single(self, name, size, color):
        path = os.path.join(self.pictures, name)
        im = Image.new("RGBA", size, (0, 0, 0, 0))
        ImageDraw.Draw(im).rectangle([1, 1, size[0] - 2, size[1] - 2], fill=color + (255,))
        im.save(path)
        return path, im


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
def js(page, body):
    """Runs `body` (an async function body) in the page; `s` is the page's state object."""
    return page.evaluate("async () => { const { state: s } = await import('/store.js'); " + body + " }")


def open_pictures(page, *paths):
    """Open picture files on the Pictures tab (the way the Open button does) and wait until the page has them."""
    before = js(page, "return s.sources.length;")
    goto_tab(page, 1)
    page.set_input_files("#view-pictures input[type=file]", list(paths))
    page.wait_for_function("(n) => window.__store.state.sources.length >= n", arg=before + len(paths) if len(paths) > 1 else before + 1)


def wait_pieces(page, count):
    page.wait_for_function("(n) => document.querySelectorAll('#view-pictures .strip .cell').length === n", arg=count, timeout=8000)


def button(page, name):
    return page.get_by_role("button", name=name, exact=True)


def goto_tab(page, number):
    page.locator("#steps button").nth(number - 1).click()


def wait_saved(page):
    """The green 'Saved' heading of the Save tab (not just any text with that word: the Animations tab says 'The file is saved as ...')."""
    page.wait_for_selector("#view-save h2.good")


def pixels_of(path):
    return Image.open(path).convert("RGBA")


def same_pixels(a, b, tolerance=0):
    """Two RGBA images look the same: equal alpha, and equal colours wherever something is visible."""
    if a.size != b.size:
        return False
    pa, pb = a.load(), b.load()
    for y in range(a.height):
        for x in range(a.width):
            p, q = pa[x, y], pb[x, y]
            if p[3] != q[3]:
                return False
            if p[3] and max(abs(p[i] - q[i]) for i in range(3)) > tolerance:
                return False
    return True


def frame_crop(atlas, f):
    return atlas.crop((f["x"], f["y"], f["x"] + f["w"], f["y"] + f["h"]))


def no_errors(env):
    assert not env.logs, "the page logged errors:\n" + "\n".join(env.logs)


# ------------------------------------------------------------------------------------------
# the checks
# ------------------------------------------------------------------------------------------
def check_new_sheet_from_a_grid(browser):
    env = Env(browser)
    try:
        page = env.open()
        path, source = env.grid_sheet()
        open_pictures(page, path)
        # a small picture starts as "whole picture"; ask for a grid of 32 x 32
        button(page, "Grid").click()
        page.fill("input[name=cellW]", "32")
        page.fill("input[name=cellH]", "32")
        wait_pieces(page, 8)
        env.shot("grid")
        page.fill("#sheet-name", "bot")
        button(page, "Add 8 pieces as new frames").click()
        page.wait_for_selector("#view-frames .cell")
        assert js(page, "return s.frames.map(f => f.name + ':' + f.picture.width + 'x' + f.picture.height + '@' + f.ox + ',' + f.oy);") == \
            ["bot_%d:32x32@16,16" % i for i in range(8)]
        # all 8 are selected: "bottom middle" for all of them at once
        page.get_by_title("Bottom middle (the feet)").click()
        assert js(page, "return s.frames.map(f => f.ox + ',' + f.oy).join(' ');") == " ".join(["16,32"] * 8)
        # rename one frame, then click the picture to move the origin of the one shown
        page.locator("#view-frames .cell").nth(0).click()
        page.fill("input[name=frame-name]", "idle")
        page.locator("input[name=frame-name]").press("Enter")
        assert js(page, "return s.frames[0].name;") == "idle"
        zoom = page.evaluate("() => { const c = document.querySelector('.editor .stack canvas'); return c.getBoundingClientRect().width / 32; }")
        box = page.evaluate("() => { const c = document.querySelector('.editor .stack canvas').getBoundingClientRect(); return [c.left, c.top]; }")
        page.mouse.click(box[0] + 10 * zoom, box[1] + 25 * zoom)
        assert js(page, "return s.frames[0].ox + ',' + s.frames[0].oy;") == "10,25", "a click puts the origin on the nearest pixel corner"
        assert js(page, "return s.frames[1].ox + ',' + s.frames[1].oy;") == "16,32", "a click moves only the frame that is shown"
        page.fill("input[name=ox]", "16")
        page.fill("input[name=oy]", "32")
        env.shot("frames")
        # an animation with all the frames
        goto_tab(page, 3)
        button(page, "Make the first animation").click()
        page.fill("input[name=anim-name]", "walk")
        page.locator("input[name=anim-name]").press("Enter")
        button(page, "Clear").click()
        button(page, "Add all frames in order").click()
        page.fill("input[name=ticks]", "5")
        env.shot("anims")
        assert js(page, "return s.anims.list[0].steps.map(x => x.frame).join(',') + ' ' + s.anims.list[0].ticks;") == \
            "idle,bot_1,bot_2,bot_3,bot_4,bot_5,bot_6,bot_7 5", "renaming a frame also renames it in the animations"
        # save
        goto_tab(page, 4)
        env.shot("save")
        page.locator("#do-save").click()
        wait_saved(page)
        no_errors(env)

        doc = json.load(open(env.custom("objects", "bot.json")))
        assert doc["image"] == "bot.png" and "night_image" not in doc and len(doc["frames"]) == 8
        atlas = pixels_of(env.custom("objects", "bot.png"))
        for i in range(8):
            name = "idle" if i == 0 else "bot_%d" % i
            f = doc["frames"][name]
            assert (f["w"], f["h"]) == (32, 32) and (f["ox"], f["oy"]) == (16, 32), (name, f)
            cell = source.crop(((i % 4) * 32, (i // 4) * 32, (i % 4) * 32 + 32, (i // 4) * 32 + 32)).convert("RGBA")
            want = Image.new("RGBA", (32, 32))
            for y in range(32):
                for x in range(32):
                    r, g, b, _ = cell.getpixel((x, y))
                    want.putpixel((x, y), (0, 0, 0, 0) if (r, g, b) == MAGENTA else (r, g, b, 255))
            assert same_pixels(frame_crop(atlas, f), want), "frame %s is not the cell of the sheet" % name
        anims = json.load(open(env.custom("objects", "bot_anims.json")))
        assert anims["walk"]["ticks"] == 5 and anims["walk"]["frames"][0] == "idle" and len(anims["walk"]["frames"]) == 8

        # the game's own loader opens it and draws the same pixels
        game = Assets(os.path.join(env.tmp, "assets"))
        sheet = game.sheet("objects/bot")
        assert not game.problems and sheet.names() == sorted(doc["frames"])
        surf, ox, oy = sheet.get("bot_3")
        assert (surf.get_width(), surf.get_height(), ox, oy) == (32, 32, 16, 32)
        player = Animator(game.animations("objects/bot_anims"), "walk")
        player.step()
        assert player.frame == "idle"
    finally:
        env.close()
    print("OK  new sheet: open a picture, grid-cut it, rename, put origins (click + presets), animate, save -> the pixels, the frame "
          "table and the animation file are right and the game's loader uses them")


def check_find_sprites_skip_resize_and_file_names(browser):
    env = Env(browser)
    try:
        page = env.open()
        path, _ = env.irregular_sheet()
        open_pictures(page, path)
        wait_pieces(page, 3)                                   # (200 x 90 is bigger than 128: it starts in "find sprites")
        assert js(page, "return s.pieces.map(p => p.picture.width + 'x' + p.picture.height).join(' ');") == "37x37 41x51 61x76", "found in reading order, tight"
        page.locator("#view-pictures .strip .cell").nth(1).click()          # skip the green one
        page.wait_for_function("() => document.querySelectorAll('#view-pictures .strip .cell.skipped').length === 1")
        page.fill("input[name=scale]", "50")
        page.wait_for_function("() => document.querySelector('#view-pictures .strip .cell .label').textContent.includes('19×19')")
        button(page, "Add 2 pieces as new frames").click()
        page.wait_for_selector("#view-frames .cell")
        assert js(page, "return s.frames.map(f => f.picture.width + 'x' + f.picture.height + '@' + f.ox + ',' + f.oy).join(' ');") == "19x19@9,9 31x38@15,19", "resized to 50 %, centred origins"
        # separate files: one frame per file, named after the file
        goto_tab(page, 1)
        page.locator("#view-pictures button[title^='Close this picture']").first.click()      # (the frames already made stay)
        assert js(page, "return s.sources.length + ' ' + s.frames.length;") == "0 2"
        env.single("walk_0.png", (20, 28), (200, 60, 60))
        env.single("walk_1.png", (24, 28), (60, 200, 60))
        open_pictures(page, os.path.join(env.pictures, "walk_0.png"), os.path.join(env.pictures, "walk_1.png"))
        wait_pieces(page, 2)
        page.select_option("select[name=naming]", "file")
        page.fill("input[name=scale]", "100")
        page.wait_for_function("() => document.querySelector('#view-pictures .strip .cell .label').textContent.includes('20×28')")
        button(page, "Add 2 pieces as new frames").click()
        page.wait_for_selector("#view-frames .cell")
        assert js(page, "return s.frames.map(f => f.name).join(' ');") == "frame_0 frame_1 walk_0 walk_1", "numbered names for the first two, file names for the single pictures"
        no_errors(env)
    finally:
        env.close()
    print("OK  'find sprites' finds the 3 shapes in reading order, a piece can be skipped, resizing works, and single files become frames named after the file")


def check_background_colour_removal(browser):
    env = Env(browser)
    try:
        page = env.open()
        # a 160 x 80 sheet on magenta, with a sprite that has a magenta hole in it
        path = os.path.join(env.pictures, "holey.png")
        im = Image.new("RGB", (160, 80), MAGENTA)
        d = ImageDraw.Draw(im)
        d.rectangle([20, 20, 59, 59], fill=(0, 120, 200))
        d.rectangle([32, 32, 47, 47], fill=MAGENTA)               # the hole
        d.rectangle([100, 20, 139, 59], fill=(200, 120, 0))
        im.save(path)
        open_pictures(page, path)
        wait_pieces(page, 2)
        assert js(page, "return s.sources[0].bg.on + ' ' + s.sources[0].bg.rgb.join(',');") == "true 255,0,255", "an opaque picture: the corner colour is the background"
        assert js(page, "const p = s.sources[0].clean; return p.data[(40 * p.width + 40) * 4 + 3];") == 0, "the hole is see-through when removing everywhere"
        page.get_by_label("Only the outside").check()
        page.wait_for_function("() => { const p = window.__store.state.sources[0].clean; return p.data[(40 * p.width + 40) * 4 + 3] === 255; }")
        # the eyedropper
        button(page, "Pick from the picture").click()
        canvas = page.locator("#view-pictures .viewer canvas")
        box = canvas.bounding_box()
        page.mouse.click(box["x"] + box["width"] * 40 / 160, box["y"] + box["height"] * 40 / 80)      # the hole (magenta)
        assert js(page, "return s.sources[0].bg.rgb.join(',');") == "255,0,255"
        button(page, "Pick from the picture").click()
        page.mouse.click(box["x"] + box["width"] * 25 / 160, box["y"] + box["height"] * 25 / 80)      # the blue body
        assert js(page, "return s.sources[0].bg.rgb.join(',');") == "0,120,200"
        page.wait_for_function("() => document.querySelectorAll('#view-pictures .strip .cell').length === 1", timeout=5000)
        no_errors(env)
    finally:
        env.close()
    print("OK  a solid background colour is removed (everywhere, or only the outside) and the eyedropper picks colours from the picture")


def check_redraw_a_game_sheet(browser):
    env = Env(browser)
    try:
        page = env.open()
        original_json = json.load(open(os.path.join(env.tmp, "assets", "objects", "miner.json")))
        original = pixels_of(os.path.join(env.tmp, "assets", "objects", "miner.png"))
        original_night = pixels_of(os.path.join(env.tmp, "assets", "objects", "miner.night.png"))
        original_cave = pixels_of(os.path.join(env.tmp, "assets", "objects", "miner.cave.png"))          # (stage 13: the cave's colours)
        page.select_option("#start", "sheet:objects/miner:original")
        page.wait_for_selector("#view-frames .cell")
        assert js(page, "return s.frames.length + ' ' + s.frames.every(f => f.fixed) + ' ' + s.name;") == "34 true miner"
        assert page.locator("input[name=frame-name]").is_disabled(), "the names of the game's own frames are locked"
        # a replacement picture: 40 x 40, solid blue-green
        path, _ = env.single("new_miner.png", (40, 40), (0, 200, 180))
        open_pictures(page, path)
        goto_tab(page, 2)
        page.locator("#view-frames .cell").nth(3).click()              # miner_3
        assert js(page, "return s.frames[3].name;") == "miner_3"
        old = js(page, "const f = s.frames[3]; return [f.ox, f.oy, f.picture.width, f.picture.height];")
        page.locator("#view-frames .strip .cell").first.click()
        wanted = [round(old[0] / old[2] * 40), round(old[1] / old[3] * 40)]
        assert js(page, "return [s.frames[3].ox, s.frames[3].oy, s.frames[3].picture.width, s.frames[3].mine];") == wanted + [40, True], "the origin keeps its relative place"
        assert js(page, "return s.selected.length + ':' + s.frames.findIndex(f => f.id === s.activeId);") == "1:4", "the next frame is selected, ready for the next piece"
        env.shot("replace")
        # ... and put the game's picture of frame 7 "back" after changing it
        page.locator("#view-frames .cell").nth(7).click()
        assert page.get_by_role("button", name="Put the game's picture back").is_disabled()
        goto_tab(page, 4)
        assert "1 re-drawn" in page.locator("#view-save table").inner_text()
        page.locator("#do-save").click()
        wait_saved(page)
        no_errors(env)

        doc = json.load(open(env.custom("objects", "miner.json")))
        assert sorted(doc["frames"]) == sorted(original_json["frames"]), "the same 34 frame names"
        assert doc["night_image"] == "miner.night.png" and doc["cave_image"] == "miner.cave.png"
        atlas, night = pixels_of(env.custom("objects", "miner.png")), pixels_of(env.custom("objects", "miner.night.png"))
        cave = pixels_of(env.custom("objects", "miner.cave.png"))
        assert atlas.size == night.size == cave.size
        for name, f in doc["frames"].items():
            o = original_json["frames"][name]
            if name == "miner_3":
                assert (f["w"], f["h"], f["ox"], f["oy"]) == (40, 40, wanted[0], wanted[1])
                assert frame_crop(atlas, f).getpixel((20, 20)) == (0, 200, 180, 255) and frame_crop(atlas, f).getpixel((0, 0))[3] == 0
                assert same_pixels(frame_crop(night, f), frame_crop(atlas, f)), "'same as day' by default"
                assert same_pixels(frame_crop(cave, f), frame_crop(atlas, f)), "a picture you bring in has no cave colours: it is drawn as it is"
            else:
                assert (f["w"], f["h"], f["ox"], f["oy"]) == (o["w"], o["h"], o["ox"], o["oy"]), name
                assert same_pixels(frame_crop(atlas, f), frame_crop(original, o)), "frame %s must keep the game's pixels" % name
                assert same_pixels(frame_crop(night, f), frame_crop(original_night, o)), "frame %s must keep the game's night pixels" % name
                assert same_pixels(frame_crop(cave, f), frame_crop(original_cave, o)), "frame %s must keep the game's cave pixels" % name
        # the game uses it, the original file is untouched
        game = Assets(os.path.join(env.tmp, "assets"))
        assert game.sheet("objects/miner").has("miner_3") and game.sheet("objects/miner").size_of("miner_3") == (40, 40)
        assert game.custom_used == ["objects/miner"] and not game.problems
        assert json.load(open(os.path.join(env.tmp, "assets", "objects", "miner.json"))) == original_json
        # the animation file was not touched, so the game's own one is used
        assert not os.path.exists(env.custom("objects", "miner_anims.json"))
        # "go back to the game's own"
        page.get_by_role("button", name="Go back to the game's own").click()
        page.wait_for_function("() => !document.querySelector('#view-save table') || !document.body.innerText.includes('Your sheets in assets_custom')", timeout=8000)
        assert not os.path.exists(env.custom("objects", "miner.json")) and not os.path.exists(env.custom("objects", "miner.png"))
        assert not os.path.exists(env.custom("objects", "miner.night.png")) and not os.path.exists(env.custom("objects", "miner.cave.png")), "all of YOUR files go"
        assert not Assets(os.path.join(env.tmp, "assets")).custom_used
    finally:
        env.close()
    print("OK  re-drawing a game sheet: one frame replaced (origin kept in proportion), the other 33 keep the game's exact pixels and night and cave pictures, "
          "names/origins stay, the game loads it, the original is untouched, and 'go back' removes it again")


def check_night_option_and_fill_in_order(browser):
    env = Env(browser)
    try:
        page = env.open()
        page.select_option("#start", "sheet:objects/miner:original")
        page.wait_for_selector("#view-frames .cell")
        n = js(page, "return s.frames.length;")
        # 8 pieces cut from a grid picture, filled in order from the first frame
        path, _ = env.grid_sheet()
        open_pictures(page, path)
        button(page, "Grid").click()
        page.fill("input[name=cellW]", "32")
        page.fill("input[name=cellH]", "32")
        wait_pieces(page, 8)
        goto_tab(page, 2)
        page.locator("#view-frames .cell").nth(0).click()
        button(page, "Fill in order, starting at the selected frame").click()
        assert js(page, "return s.frames.filter(f => f.mine).length;") == min(8, n)
        goto_tab(page, 4)
        page.get_by_label("Darker, at").check()
        page.locator("#view-save input[type=range]").fill("50")
        page.locator("#do-save").click()
        wait_saved(page)
        no_errors(env)
        doc = json.load(open(env.custom("objects", "miner.json")))
        day, night = pixels_of(env.custom("objects", "miner.png")), pixels_of(env.custom("objects", "miner.night.png"))
        first = sorted(doc["frames"], key=lambda k: [int(t) if t.isdigit() else t for t in __import__("re").split(r"(\d+)", k)])[0]
        d, nn = frame_crop(day, doc["frames"][first]), frame_crop(night, doc["frames"][first])
        body = d.getpixel((16, 12))
        assert body[3] == 255 and nn.getpixel((16, 12))[:3] == tuple(int(v * 0.5) for v in body[:3]), (body, nn.getpixel((16, 12)))
    finally:
        env.close()
    print("OK  'fill in order' re-draws consecutive frames, and the 'darker at night' option writes a night picture at the chosen brightness")


def check_palette_variants_and_shared_animation_file(browser):
    """spring has frames up_0 / up_0@1 (palette line 1) and its animation file also plays spring_h's frames: both used to block saving."""
    env = Env(browser)
    try:
        page = env.open()
        page.select_option("#start", "sheet:objects/spring:original")
        page.wait_for_selector("#view-frames .cell")
        assert js(page, "return s.frames.map(f => f.name).join(' ');") == "up_0 up_0@1 up_1 up_1@1 up_2 up_2@1 up_3 up_3@1"
        goto_tab(page, 4)
        assert page.locator("#do-save").is_enabled(), "nothing is wrong with the game's own sheet:\n" + page.locator("#view-save").inner_text()
        # the Frames tab explains the variant and offers to copy a new picture into it
        goto_tab(page, 2)
        page.locator("#view-frames .cell").nth(0).click()
        assert "up_0@1" in page.locator("#view-frames .note").inner_text()
        use = page.get_by_role("button", name="Use this picture for it too")
        assert use.is_disabled(), "nothing to copy before the frame has a new picture"
        path, _ = env.single("new_spring.png", (24, 20), (230, 120, 20))
        open_pictures(page, path)
        goto_tab(page, 2)
        page.locator("#view-frames .cell").nth(0).click()
        page.locator("#view-frames .strip .cell").first.click()                  # the piece goes into up_0
        assert js(page, "return s.frames.filter(f => f.mine).map(f => f.name).join(' ');") == "up_0"
        assert js(page, "return s.frames[s.frames.findIndex(f => f.id === s.activeId)].name;") == "up_1", "the next frame is up_1: the variant follows its frame"
        page.locator("#view-frames .cell").nth(0).click()
        use.click()
        assert js(page, "return s.frames.filter(f => f.mine).map(f => f.name + ':' + f.picture.width + 'x' + f.picture.height + '@' + f.ox + ',' + f.oy).join(' ');") == \
            "up_0:24x20@%s up_0@1:24x20@%s" % (("12,10",) * 2)
        # the Animations tab: horiz_idle plays frames of spring_h - shown as such, not as an error
        goto_tab(page, 3)
        page.get_by_role("button", name="horiz_idle").click()
        text = page.locator("#view-anims").inner_text()
        assert "other sheet" in text and "another sheet (horiz_0" in text
        page.fill("input[name=ticks]", "9")
        assert js(page, "const { problems } = await import('/store.js'); return problems().length;") == 0
        goto_tab(page, 4)
        page.locator("#do-save").click()
        wait_saved(page)
        no_errors(env)

        doc = json.load(open(env.custom("objects", "spring.json")))
        assert sorted(doc["frames"]) == sorted(json.load(open(os.path.join(env.tmp, "assets", "objects", "spring.json")))["frames"])
        assert doc["cave_image"] == "spring.cave.png" and os.path.exists(env.custom("objects", "spring.cave.png")), "the cave picture is saved with the sheet"
        cave_atlas, day_atlas = pixels_of(env.custom("objects", "spring.cave.png")), pixels_of(env.custom("objects", "spring.png"))
        for name in ("up_0", "up_0@1"):
            assert same_pixels(frame_crop(cave_atlas, doc["frames"][name]), frame_crop(day_atlas, doc["frames"][name])), "%s: a picture you brought in is drawn as it is in the cave" % name
        saved = json.load(open(env.custom("objects", "spring_anims.json")))
        original = json.load(open(os.path.join(env.tmp, "assets", "objects", "spring_anims.json")))
        assert saved["horiz_idle"]["ticks"] == 9 and saved["horiz_idle"]["frames"] == original["horiz_idle"]["frames"], "the frames of the other sheet stay"
        assert saved["up_bounce"] == original["up_bounce"] and saved["up_idle"] == original["up_idle"]
        game = Assets(os.path.join(env.tmp, "assets"))
        sheet = game.sheet("objects/spring")
        surf, ox, oy = sheet.get("up_0@1")
        assert (surf.get_width(), surf.get_height(), ox, oy) == (24, 20, 12, 10) and not game.problems
        anim = Animator(game.animations("objects/spring_anims"), "horiz_idle")
        anim.step()
        assert anim.frame == "horiz_0"
    finally:
        env.close()
    print("OK  palette variants (up_0 / up_0@1) and a shared animation file (spring_anims.json plays spring_h's frames) no longer block saving; "
          "the variant can be filled from its frame, and the other sheet's frames survive the save")


def check_every_game_sheet_survives_a_round_trip(browser):
    """Open each sheet the game has, change nothing, save: the saved copy has to be the same art - pixels, night pictures, origins, the
    extra keys of Sonic's sheets - and the game's loader has to accept all of them.  (This is how the '@1' frame names were found.)"""
    import numpy as np
    env = Env(browser)
    try:
        page = env.open()
        keys = js(page, "return s.info.sheets.map(x => x.key);")
        assert len(keys) >= 26, keys
        worst = 0

        def crop(im, f):
            return np.array(im.crop((f["x"], f["y"], f["x"] + f["w"], f["y"] + f["h"])).convert("RGBA")).astype(int)

        def compare(key, label, a, b):
            nonlocal worst
            assert a.shape == b.shape, (key, label)
            assert (a[..., 3] == b[..., 3]).all(), "%s %s: the see-through pixels moved" % (key, label)
            seen = a[..., 3] > 0
            diff = np.abs(a[..., :3] - b[..., :3])[seen]
            top = int(diff.max()) if diff.size else 0
            worst = max(worst, top)
            assert top == 0, "%s %s: colours changed by up to %d" % (key, label, top)

        for key in keys:
            folder, name = key.split("/")
            page.select_option("#start", "sheet:%s:original" % key)
            page.wait_for_function("(k) => { const s = window.__store.state; return !!s.existing && s.existing.key === k && s.frames.length > 0 && s.step === 'frames'; }", arg=key)
            goto_tab(page, 4)
            assert page.locator("#do-save").is_enabled(), "%s cannot be saved:\n%s" % (key, page.locator("#view-save").inner_text()[:600])
            page.locator("#do-save").click()
            page.wait_for_function("(k) => { const s = window.__store.state; return !!s.lastSave && s.lastSave.key === k; }", arg=key, timeout=20000)
            no_errors(env)
            old_doc = json.load(open(os.path.join(env.tmp, "assets", folder, name + ".json")))
            new_doc = json.load(open(env.custom(folder, name + ".json")))
            plain = lambda d: {k: v for k, v in d.items() if k not in ("image", "night_image", "cave_image", "frames")}  # noqa: E731
            assert plain(new_doc) == plain(old_doc), "%s: the other keys of the sheet must be written back unchanged" % key
            assert set(new_doc["frames"]) == set(old_doc["frames"]), key
            assert ("night_image" in new_doc) == ("night_image" in old_doc), key
            assert ("cave_image" in new_doc) == ("cave_image" in old_doc), key
            old_day = Image.open(os.path.join(env.tmp, "assets", folder, old_doc["image"]))
            new_day = Image.open(env.custom(folder, new_doc["image"]))
            old_night = Image.open(os.path.join(env.tmp, "assets", folder, old_doc["night_image"])) if "night_image" in old_doc else None
            new_night = Image.open(env.custom(folder, new_doc["night_image"])) if "night_image" in new_doc else None
            old_cave = Image.open(os.path.join(env.tmp, "assets", folder, old_doc["cave_image"])) if "cave_image" in old_doc else None
            new_cave = Image.open(env.custom(folder, new_doc["cave_image"])) if "cave_image" in new_doc else None
            for frame, o in old_doc["frames"].items():
                f = new_doc["frames"][frame]
                assert (f["w"], f["h"], f["ox"], f["oy"]) == (o["w"], o["h"], o["ox"], o["oy"]), (key, frame)
                compare(key, frame, crop(old_day, o), crop(new_day, f))
                if old_night is not None:
                    compare(key, frame + " (night)", crop(old_night, o), crop(new_night, f))
                if old_cave is not None:
                    compare(key, frame + " (cave)", crop(old_cave, o), crop(new_cave, f))
            assert not os.path.exists(env.custom(folder, name + "_anims.json")), "%s: the animations were not touched, so no animation file is written" % key
        game = Assets(os.path.join(env.tmp, "assets"))
        for key in keys:
            names = json.load(open(os.path.join(env.tmp, "assets", *key.split("/")) + ".json"))["frames"]
            assert game.sheet(key).names() == sorted(names), key
        assert not game.problems and sorted(game.custom_used) == sorted(keys), (game.problems, game.custom_used)
    finally:
        env.close()
    print("OK  all %d of the game's own sheets open and save again without changing a pixel, an origin, a night picture, a cave picture or any other key, "
          "and the game's loader takes every one of the copies (largest colour change: %d)" % (len(keys), worst))


def check_soft_edges_stay_within_one_level(browser):
    """The browser keeps see-through pictures 'premultiplied', which is not exact for pixels that are only partly see-through.  What does
    that cost?  Random colours with random see-through-ness go in, a frame comes out: compared as they would look on the screen."""
    import numpy as np
    env = Env(browser)
    try:
        page = env.open()
        rng = np.random.default_rng(7)
        pixels = rng.integers(0, 256, size=(40, 48, 4), dtype=np.uint8)
        pixels[..., 3] = rng.integers(1, 255, size=(40, 48))                     # every pixel partly see-through
        pixels[:6, :, 3] = 255                                                   # ... some of them not at all,
        pixels[6:12, :, 3] = 0                                                   # ... and some completely
        path = os.path.join(env.pictures, "soft.png")
        Image.fromarray(pixels, "RGBA").save(path)
        open_pictures(page, path)
        page.wait_for_function("() => window.__store.state.pieces.length === 1")
        page.fill("#sheet-name", "soft")
        page.get_by_role("button", name="Add 1 piece as new frames").click()
        goto_tab(page, 4)
        page.locator("#do-save").click()
        wait_saved(page)
        doc = json.load(open(env.custom("objects", "soft.json")))
        f = doc["frames"]["soft_0"]
        got = np.array(frame_crop(pixels_of(env.custom("objects", "soft.png")), f)).astype(int)
        want = pixels.astype(int)

        def on_black(a):                                                         # what is drawn on a black screen: colour x alpha
            return np.rint(a[..., :3] * a[..., 3:4] / 255.0)

        assert (got[..., 3] == want[..., 3]).all(), "the see-through-ness itself is exact"
        assert (got[want[..., 3] == 255][:, :3] == want[want[..., 3] == 255][:, :3]).all(), "fully solid pixels are exact"
        worst = int(np.abs(on_black(got) - on_black(want)).max())
        assert worst <= 1, "partly see-through pixels differ by %d levels on screen" % worst
    finally:
        env.close()
    print("OK  partly see-through pixels: the see-through-ness is exact, solid pixels are exact, and what a see-through pixel looks like on the screen "
          "is the same (largest difference: %d of 255)" % worst)


def check_demo_picture_dropping_and_odd_files(browser):
    """The 'Try with a demo picture' button, files dropped on the page, and files that are no pictures / damaged pictures."""
    env = Env(browser)
    try:
        page = env.open()
        button(page, "Try with a demo picture").click()
        page.wait_for_function("() => window.__store.state.sources.length === 1 && window.__store.state.pieces.length === 3")
        assert js(page, "return s.sources[0].name;") == "demo_walker.png"
        # a file dropped on the page (the page shows its 'drop here' cover while a file is dragged over it)
        path, _ = env.single("dropped.png", (20, 20), (10, 200, 10))
        b64 = base64.b64encode(open(path, "rb").read()).decode()
        page.evaluate("""(b64) => {
            const dt = new DataTransfer();
            dt.items.add(new File([Uint8Array.from(atob(b64), (c) => c.charCodeAt(0))], 'dropped.png', { type: 'image/png' }));
            window.dispatchEvent(new DragEvent('dragenter', { dataTransfer: dt, bubbles: true, cancelable: true }));
            window.__coverShown = !document.getElementById('drop').hidden;
            window.dispatchEvent(new DragEvent('drop', { dataTransfer: dt, bubbles: true, cancelable: true }));
        }""", b64)
        page.wait_for_function("() => window.__store.state.sources.length === 2")
        assert page.evaluate("() => window.__coverShown") is True and page.locator("#drop").is_hidden()
        assert js(page, "return s.sources.map(x => x.name).join(' ') + ' ' + s.step;") == "demo_walker.png dropped.png pictures"
        # something that is no picture, and a damaged picture: told so, nothing added, nothing breaks
        text = os.path.join(env.pictures, "notes.txt")
        open(text, "w").write("not a picture")
        broken = os.path.join(env.pictures, "broken.png")
        open(broken, "wb").write(b"\x89PNG\r\n\x1a\n" + os.urandom(200))
        page.set_input_files("#view-pictures input[type=file]", [text])
        page.wait_for_selector("#toasts >> text=not a picture file")
        page.set_input_files("#view-pictures input[type=file]", [broken])
        page.wait_for_selector("#toasts >> text=Could not open broken.png")
        assert js(page, "return s.sources.length;") == 2
        # a sheet with the frames of an animated GIF: its first picture is used
        gif = os.path.join(env.pictures, "anim.gif")
        frames = [Image.new("RGB", (40, 40), c) for c in ((250, 0, 0), (0, 250, 0), (0, 0, 250))]
        frames[0].save(gif, save_all=True, append_images=frames[1:], duration=100, loop=0)
        open_pictures(page, gif)
        assert js(page, "const r = s.sources[s.sources.length - 1].raw; return r.width + 'x' + r.height + ' ' + r.data[0] + ',' + r.data[1] + ',' + r.data[2];") == "40x40 250,0,0"
        # a JPEG: it works, and the page says why a PNG is better
        jpg = os.path.join(env.pictures, "sheet.jpg")
        im = Image.new("RGB", (160, 80), (255, 255, 255))
        ImageDraw.Draw(im).ellipse([20, 20, 60, 60], fill=(200, 30, 30))
        ImageDraw.Draw(im).rectangle([100, 20, 140, 60], fill=(30, 30, 200))
        im.save(jpg, quality=90)
        open_pictures(page, jpg)
        assert "JPEG pictures have blurry edges" in page.locator("#view-pictures").inner_text()
        assert js(page, "const r = s.sources[s.sources.length - 1].rects; return r.length >= 2 && r.length <= 12;"), "the two shapes are found (a few specks of noise are possible)"
        no_errors(env)
    finally:
        env.close()
    print("OK  the demo picture, files dropped on the page, a text file, a damaged PNG, an animated GIF (first picture) and a JPEG are all handled")


def check_a_big_sheet_is_not_a_problem(browser):
    """A 4096 x 2048 sheet with 240 sprites: opening, finding the sprites and saving take seconds, not minutes."""
    import numpy as np
    env = Env(browser)
    try:
        page = env.open()
        rng = np.random.default_rng(3)
        im = Image.new("RGBA", (4096, 2048), (0, 0, 0, 0))
        d = ImageDraw.Draw(im)
        count = 0
        for row in range(12):
            for col in range(20):
                x, y = col * 200 + 20, row * 165 + 15
                d.ellipse([x, y, x + int(rng.integers(60, 150)), y + int(rng.integers(60, 130))], fill=(int(rng.integers(50, 255)), int(rng.integers(50, 255)), int(rng.integers(50, 255)), 255))
                count += 1
        path = os.path.join(env.pictures, "huge.png")
        im.save(path)
        start = time.time()
        open_pictures(page, path)
        page.wait_for_function("(n) => window.__store.state.pieces.length === n", arg=count, timeout=90000)
        found = time.time() - start
        page.fill("#sheet-name", "huge")
        page.fill("input[name=scale]", "25")
        page.wait_for_function("() => window.__store.state.pieces[0].picture.width < 60", timeout=60000)
        button(page, "Add %d pieces as new frames" % count).click()
        goto_tab(page, 4)
        t0 = time.time()
        page.locator("#do-save").click()
        page.wait_for_selector("#view-save h2.good", timeout=90000)
        saved = time.time() - t0
        doc = json.load(open(env.custom("objects", "huge.json")))
        assert len(doc["frames"]) == count
        print("   (opened and cut in %.1f s, saved %d frames in %.1f s)" % (found, count, saved))
        assert found < 60 and saved < 60
        no_errors(env)
    finally:
        env.close()
    print("OK  a 4096 x 2048 sheet with %d sprites opens, is cut, resized and saved in seconds" % count)


def check_bad_names_and_guards(browser):
    env = Env(browser)
    try:
        page = env.open()
        path, _ = env.grid_sheet()
        open_pictures(page, path)
        button(page, "Add 1 piece as new frames").click()           # (small picture: the whole thing is one piece)
        page.wait_for_selector("#view-frames .cell")
        goto_tab(page, 4)
        assert page.locator("#do-save").is_disabled(), "no sheet name yet"
        page.fill("#sheet-name", "miner")
        assert page.locator("#do-save").is_disabled() and "already has a sheet called objects/miner" in page.locator("#view-save").inner_text()
        page.fill("#sheet-name", "my sheet!")
        assert page.locator("#do-save").is_disabled()
        page.fill("#sheet-name", "fine_name")
        assert page.locator("#do-save").is_enabled()
        # the page remembers there are unsaved changes
        assert js(page, "return s.dirty;") is True
        # a locked name cannot be edited, an animation cannot use a missing frame
        goto_tab(page, 3)
        button(page, "Make the first animation").click()
        js(page, "s.anims.list[0].steps.push({frame: 'ghost_frame', count: 1, ticks: null}); const { changed } = await import('/store.js'); changed('anims');")
        goto_tab(page, 4)
        assert "ghost_frame" in page.locator("#view-save").inner_text() and page.locator("#do-save").is_disabled()
        no_errors(env)
    finally:
        env.close()
    print("OK  the page refuses (and explains) names of the game's sheets, bad names and animations that use missing frames")


def check_wrong_token_and_closing(browser):
    env = Env(browser)
    try:
        page = env.page
        page.goto("http://127.0.0.1:%d/?t=wrong" % env.server.server_address[1])
        page.wait_for_selector("text=The importer is not running")
        assert "older run" in page.locator("main").inner_text() or "no" in page.locator("main").inner_text().lower()
        env.logs.clear()                                                   # (the 403 is logged by the browser: expected here)
        page.goto(env.server.url)
        page.wait_for_selector("#steps button")
        page.get_by_role("button", name="Close importer").click()
        page.wait_for_selector("text=The importer has stopped")
        env.thread.join(5)
        assert not env.thread.is_alive(), "the server stops when the page's Close button is used"
    finally:
        env.page.close()
        env.server.server_close()
        shutil.rmtree(env.tmp, ignore_errors=True)
    print("OK  a page with the wrong token is told so, and the Close button stops the importer")


def check_animation_preview_runs(browser):
    env = Env(browser)
    try:
        page = env.open()
        page.select_option("#start", "sheet:objects/miner:original")
        page.wait_for_selector("#view-frames .cell")
        goto_tab(page, 3)
        page.wait_for_selector("#view-anims .stage canvas")
        seen = set()
        for _ in range(40):
            page.wait_for_timeout(100)
            seen.add(page.locator("#view-anims .row .mono").first.inner_text())
        assert len(seen) >= 2, "the preview should be cycling through frames, saw %r" % seen
        env.shot("preview")
        # editing the speed does not lose the focus / rebuild the page under the cursor
        page.fill("input[name=ticks]", "7")
        assert js(page, "return s.anims.list[0].ticks;") == 7 and page.evaluate("() => document.activeElement && document.activeElement.name") == "ticks"
        # saving the changed animation writes an animation file that keeps every other animation
        goto_tab(page, 4)
        page.locator("#do-save").click()
        wait_saved(page)
        saved = json.load(open(env.custom("objects", "miner_anims.json")))
        original = json.load(open(os.path.join(env.tmp, "assets", "objects", "miner_anims.json")))
        assert set(saved) == set(original) and saved["walk"]["ticks"] == 7 and saved["wheel"] == original["wheel"] and saved["dynamite"] == original["dynamite"], "other animations unchanged"
        no_errors(env)
    finally:
        env.close()
    print("OK  the animation preview cycles, editing a number keeps the keyboard focus, and saving keeps the other animations exactly as they were")


def check_the_games_picture_put_back_brings_its_cave_picture_back(browser):
    """Stage 13: a frame you replace loses its cave picture (the old one belongs to the old drawing); 'Put the game's picture back' gives it back,
    and a sheet where everything was put back is again exactly the game's: day, night and cave pictures."""
    env = Env(browser)
    try:
        page = env.open()
        original_json = json.load(open(os.path.join(env.tmp, "assets", "objects", "miner.json")))
        page.select_option("#start", "sheet:objects/miner:original")
        page.wait_for_selector("#view-frames .cell")
        path, _ = env.single("new_miner.png", (40, 40), (0, 200, 180))
        open_pictures(page, path)
        goto_tab(page, 2)
        page.locator("#view-frames .cell").nth(3).click()
        page.locator("#view-frames .strip .cell").first.click()
        assert js(page, "const f = s.frames[3]; return [f.mine, f.cave === null, f.night === null, f.orig.cave !== null];") == [True, True, True, True], \
            "a replaced frame has no night and no cave picture of its own any more"
        page.locator("#view-frames .cell").nth(3).click()
        page.get_by_role("button", name="Put the game's picture back").click()
        assert js(page, "const f = s.frames[3]; return [f.mine, f.cave !== null && f.cave === f.orig.cave, f.night !== null && f.night === f.orig.night];") == [False, True, True], \
            "the game's pictures are back, the night one and the cave one"
        goto_tab(page, 4)
        page.locator("#do-save").click()
        wait_saved(page)
        no_errors(env)
        doc = json.load(open(env.custom("objects", "miner.json")))
        assert doc["cave_image"] == "miner.cave.png" and doc["night_image"] == "miner.night.png"
        for label, saved, old in (("day", "miner.png", "miner.png"), ("night", "miner.night.png", "miner.night.png"), ("cave", "miner.cave.png", "miner.cave.png")):
            atlas, game_atlas = pixels_of(env.custom("objects", saved)), pixels_of(os.path.join(env.tmp, "assets", "objects", old))
            for name, f in doc["frames"].items():
                assert same_pixels(frame_crop(atlas, f), frame_crop(game_atlas, original_json["frames"][name])), (label, name)
    finally:
        env.close()
    print("OK  a replaced frame loses its night and cave pictures, 'Put the game's picture back' brings both back, and the saved sheet is the game's again (34 frames, day, night and cave)")


def check_a_sheet_with_no_cave_pictures_is_saved_without_one_and_the_old_file_goes(browser):
    """Stage 13: when no frame has a cave picture any more the saved json does not name one and the stale <name>.cave.png is removed (the game
    would refuse a json that names a picture that is not there)."""
    env = Env(browser)
    try:
        page = env.open()
        page.select_option("#start", "sheet:objects/miner:original")
        page.wait_for_selector("#view-frames .cell")
        goto_tab(page, 4)
        page.locator("#do-save").click()
        wait_saved(page)
        assert os.path.exists(env.custom("objects", "miner.cave.png")) and "cave_image" in json.load(open(env.custom("objects", "miner.json")))
        # your own version, opened again; every frame loses its cave picture (all of them were re-drawn), and it is saved again
        page.select_option("#start", "sheet:objects/miner:custom")
        # (a save already makes the sheet "yours", so `existing.from` says 'custom' before it is opened again: the page is done when it has reset lastSave)
        page.wait_for_function("() => { const s = window.__store.state; return s.lastSave === null && !!s.existing && s.existing.from === 'custom' && s.frames.length > 0; }")
        assert js(page, "return s.frames.every(f => f.cave !== null);") is True, "your saved copy keeps the cave pictures when it is opened again"
        js(page, "s.frames.forEach((f) => { f.cave = null; }); window.__lastSave = s.lastSave;")
        goto_tab(page, 4)
        page.locator("#do-save").click()
        page.wait_for_function("() => window.__store.state.lastSave && window.__store.state.lastSave !== window.__lastSave", timeout=20000)
        no_errors(env)
        assert "cave_image" not in json.load(open(env.custom("objects", "miner.json"))), "no frame has a cave picture: the json does not name one"
        assert not os.path.exists(env.custom("objects", "miner.cave.png")), "the stale picture was removed"
        assert os.path.exists(env.custom("objects", "miner.night.png"))
        game = Assets(os.path.join(env.tmp, "assets"))
        assert game.sheet("objects/miner").has("miner_3") and game.custom_used == ["objects/miner"] and not game.problems, game.problems
    finally:
        env.close()
    print("OK  a sheet with no cave picture left is saved without \"cave_image\", the stale .cave.png is removed and the game opens it (it would refuse a json that names a missing picture)")


# ------------------------------------------------------------------------------------------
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
