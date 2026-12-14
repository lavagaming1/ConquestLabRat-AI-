"""Checks for assets_custom/ and for the server of the sprite importer.       python tests/importer_checks.py [filter]

Needs Pillow (to make test pictures).  No pygame, no browser: the stand-in from fake_pygame.py draws the sheets, and the server
is talked to with plain HTTP.  The page itself (what you click on) is checked by tests/importer_browser_checks.py.
"""
import base64
import http.client
import io
import json
import os
import shutil
import sys
import tempfile
import threading
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "tools"))

import fake_pygame as fp  # noqa: E402
sys.modules["pygame"] = fp

from PIL import Image  # noqa: E402

import sprite_importer as si  # noqa: E402
from engine.assets import Assets, PlaceholderSheet  # noqa: E402
from engine.sprites import Animator  # noqa: E402


# ------------------------------------------------------------------------------------------
# helpers
# ------------------------------------------------------------------------------------------
def make_sheet(folder, name, frames, size=(32, 16), color=(255, 0, 0, 255), night=None, image="%s.png", extra=None, write_png=True, cave=None):
    """Writes <name>.json (and <name>.png, and <name>.night.png when `night` is a colour, and <name>.cave.png when `cave` is) into `folder`.
    frames: {frame name: (x, y, w, h, ox, oy)}."""
    os.makedirs(folder, exist_ok=True)
    png = image % name
    doc = {"image": png, "frames": {n: dict(zip(("x", "y", "w", "h", "ox", "oy"), v)) for n, v in frames.items()}}
    if write_png:
        Image.new("RGBA", size, color).save(os.path.join(folder, png))
    if night is not None:
        Image.new("RGBA", size, night).save(os.path.join(folder, name + ".night.png"))
        doc["night_image"] = name + ".night.png"
    if cave is not None:
        Image.new("RGBA", size, cave).save(os.path.join(folder, name + ".cave.png"))
        doc["cave_image"] = name + ".cave.png"
    if extra:
        doc.update(extra)
    with open(os.path.join(folder, name + ".json"), "w") as fh:
        json.dump(doc, fh)


def pixel(surface, x, y):
    """RGBA of one pixel of a (stand-in) surface."""
    return tuple(surface.im.getpixel((x, y)))


class Project:
    """A throw-away copy of the folder layout: <tmp>/assets/objects and <tmp>/assets_custom/objects."""

    def __enter__(self):
        self.tmp = tempfile.mkdtemp(prefix="importer_test_")
        self.assets_dir = os.path.join(self.tmp, "assets")
        self.custom_dir = os.path.join(self.tmp, "assets_custom")
        os.makedirs(os.path.join(self.assets_dir, "objects"))
        return self

    def __exit__(self, *exc):
        shutil.rmtree(self.tmp, ignore_errors=True)

    def original(self, name, *a, **k):
        make_sheet(os.path.join(self.assets_dir, "objects"), name, *a, **k)

    def mine(self, name, *a, **k):
        make_sheet(os.path.join(self.custom_dir, "objects"), name, *a, **k)


# ------------------------------------------------------------------------------------------
# assets_custom/
# ------------------------------------------------------------------------------------------
def check_custom_folder_name():
    assert Assets("x/assets").custom == os.path.normpath("x/assets") + "_custom"
    assert Assets("x/assets/").custom == os.path.normpath("x/assets") + "_custom"
    assert Assets("x/assets", custom="elsewhere").custom == "elsewhere"
    print("OK  the custom folder sits next to assets/ (assets -> assets_custom), unless told otherwise")


def check_custom_sheet_wins():
    with Project() as p:
        p.original("foo", {"a": (0, 0, 4, 4, 2, 2), "b": (4, 0, 4, 4, 2, 2)}, color=(255, 0, 0, 255))
        p.mine("foo", {"a": (0, 0, 6, 6, 3, 5), "c": (6, 0, 6, 6, 0, 0)}, size=(12, 6), color=(0, 0, 255, 255))
        a = Assets(p.assets_dir)
        sheet = a.sheet("objects/foo")
        assert sheet.names() == ["a", "c"], sheet.names()
        surf, ox, oy = sheet.get("a")
        assert (surf.get_width(), surf.get_height(), ox, oy) == (6, 6, 3, 5)
        assert pixel(surf, 1, 1) == (0, 0, 255, 255), "the frame must come from the custom picture"
        assert a.custom_used == ["objects/foo"] and not a.problems and not a.missing
        # an unrelated sheet is still the game's own
        p.original("bar", {"x": (0, 0, 4, 4, 0, 0)})
        assert Assets(p.assets_dir).sheet("objects/bar").names() == ["x"]
    print("OK  a sheet in assets_custom/ is used instead of the one with the same name in assets/")


def check_custom_only_sheet_and_preload():
    with Project() as p:
        p.original("foo", {"a": (0, 0, 4, 4, 0, 0)})
        p.mine("brandnew", {"hop_0": (0, 0, 8, 8, 4, 8)}, night=(0, 0, 90, 255), cave=(0, 90, 0, 255))
        a = Assets(p.assets_dir)
        a.preload()
        assert set(a._sheets) == {"objects/foo", "objects/brandnew"}, set(a._sheets)
        s = a.sheet("objects/brandnew")
        assert s.has("hop_0") and not getattr(s, "placeholder", False)
        assert s._night_image is not None, "preload also reads the night picture"
        assert s._cave_image is not None and pixel(s._cave_image, 0, 0) == (0, 90, 0, 255), "... and the cave picture (stage 13)"
        assert a.custom_used == ["objects/brandnew"]
    print("OK  a sheet that only exists in assets_custom/ is found, and preload() reads it (day, night and cave picture)")


def check_custom_animations():
    with Project() as p:
        p.original("foo", {"a": (0, 0, 4, 4, 0, 0)})
        for root, spin in ((p.assets_dir, "orig"), (p.custom_dir, "mine")):
            os.makedirs(os.path.join(root, "objects"), exist_ok=True)
            with open(os.path.join(root, "objects", "foo_anims.json"), "w") as fh:
                json.dump({"_about": "x", "spin": {"ticks": 2, "frames": [spin + "_0", spin + "_1"]}}, fh)
        a = Assets(p.assets_dir)
        anim = Animator(a.animations("objects/foo_anims"), "spin")
        anim.step()
        assert anim.frame == "mine_0", anim.frame
        assert a.custom_used == ["objects/foo_anims"]
    print("OK  an animation file in assets_custom/ is used instead of the game's own")


def check_broken_custom_files_fall_back():
    cases = {
        "no picture":            dict(write_png=False),
        "frame outside":         dict(frames={"a": (0, 0, 40, 4, 0, 0)}),
        "frame without origin":  dict(frames={"a": (0, 0, 4, 4, 0, 0)}, broken_json="nooxoy"),
        "zero size":             dict(frames={"a": (0, 0, 0, 4, 0, 0)}),
        "size with a fraction":  dict(frames={"a": (0, 0, 4.0, 4, 0, 0)}),
        "origin as text":        dict(frames={"a": (0, 0, 4, 4, "2", 0)}),
        "no frames":             dict(frames={}),
        "missing night picture": dict(frames={"a": (0, 0, 4, 4, 0, 0)}, night=(0, 0, 0, 255), delete_night=True, says="its night picture foo.night.png is missing"),
        "wrong night size":      dict(frames={"a": (0, 0, 4, 4, 0, 0)}, night=(0, 0, 0, 255), night_size=(8, 8), says="its night picture has to be exactly as big as the day picture"),
        "missing cave picture":  dict(frames={"a": (0, 0, 4, 4, 0, 0)}, cave=(0, 0, 0, 255), delete_cave=True, says="its cave picture foo.cave.png is missing"),
        "wrong cave size":       dict(frames={"a": (0, 0, 4, 4, 0, 0)}, cave=(0, 0, 0, 255), cave_size=(8, 8), says="its cave picture has to be exactly as big as the day picture"),
        "not json":              dict(garbage=True),
    }
    for label, opt in cases.items():
        with Project() as p:
            p.original("foo", {"orig_a": (0, 0, 4, 4, 0, 0)}, color=(255, 0, 0, 255))
            folder = os.path.join(p.custom_dir, "objects")
            if opt.get("garbage"):
                os.makedirs(folder)
                open(os.path.join(folder, "foo.json"), "w").write("{ this is not json")
            else:
                make_sheet(folder, "foo", opt.get("frames", {"a": (0, 0, 4, 4, 0, 0)}), night=opt.get("night"), cave=opt.get("cave"),
                           write_png=opt.get("write_png", True))
                if opt.get("broken_json"):
                    doc = json.load(open(os.path.join(folder, "foo.json")))
                    del doc["frames"]["a"]["ox"]
                    json.dump(doc, open(os.path.join(folder, "foo.json"), "w"))
                if opt.get("delete_night"):
                    os.remove(os.path.join(folder, "foo.night.png"))
                if opt.get("night_size"):
                    Image.new("RGBA", opt["night_size"], (0, 0, 0, 255)).save(os.path.join(folder, "foo.night.png"))
                if opt.get("delete_cave"):
                    os.remove(os.path.join(folder, "foo.cave.png"))
                if opt.get("cave_size"):
                    Image.new("RGBA", opt["cave_size"], (0, 0, 0, 255)).save(os.path.join(folder, "foo.cave.png"))
            a = Assets(p.assets_dir)
            sheet = a.sheet("objects/foo")
            assert sheet.names() == ["orig_a"], (label, sheet.names())
            assert len(a.problems) == 1 and "foo" in a.problems[0], (label, a.problems)
            assert not opt.get("says") or opt["says"] in a.problems[0], (label, "the message has to say what is wrong", a.problems)
            assert not a.custom_used, label
    # ... and when there is no original to fall back to, the placeholder (a magenta box) appears instead of a crash
    with Project() as p:
        make_sheet(os.path.join(p.custom_dir, "objects"), "lonely", {"a": (0, 0, 4, 4, 0, 0)}, write_png=False)
        a = Assets(p.assets_dir)
        assert isinstance(a.sheet("objects/lonely"), PlaceholderSheet) and a.missing == ["objects/lonely"] and len(a.problems) == 1
    # a broken animation file
    with Project() as p:
        p.original("foo", {"a": (0, 0, 4, 4, 0, 0)})
        os.makedirs(os.path.join(p.custom_dir, "objects"))
        open(os.path.join(p.custom_dir, "objects", "foo_anims.json"), "w").write("[1, 2")
        with open(os.path.join(p.assets_dir, "objects", "foo_anims.json"), "w") as fh:
            json.dump({"spin": {"ticks": 2, "frames": ["a"]}}, fh)
        a = Assets(p.assets_dir)
        assert "spin" in a.animations("objects/foo_anims") and len(a.problems) == 1
    print("OK  a broken custom sheet or animation file (%d kinds) never stops the game: the original is used and the reason is "
          "listed in Assets.problems" % len(cases))


def check_no_custom_folder_changes_nothing():
    real = Assets(os.path.join(ROOT, "assets"), custom=os.path.join(ROOT, "no_such_folder"))
    real.preload()
    assert not real.custom_used and not real.problems and not real.missing
    sheet, anims = real.sonic()
    assert sheet.has("main_00") and "walk" in anims
    print("OK  without a custom folder the game's own sheets load exactly as before (%d sheets, Sonic's included)" % len(real._sheets))


# ------------------------------------------------------------------------------------------
# the importer's server (tools/sprite_importer.py)
# ------------------------------------------------------------------------------------------
def png_b64(size=(8, 8), color=(255, 0, 0, 255)):
    buf = io.BytesIO()
    Image.new("RGBA", size, color).save(buf, "PNG")
    return base64.b64encode(buf.getvalue()).decode("ascii")


def sheet_doc(name, frames=None, night=False, cave=False, **extra):
    doc = {"image": name + ".png", "frames": frames or {"a": {"x": 0, "y": 0, "w": 4, "h": 4, "ox": 2, "oy": 2}}}
    if night:
        doc["night_image"] = name + ".night.png"
    if cave:
        doc["cave_image"] = name + ".cave.png"
    doc.update(extra)
    return doc


def save_payload(name="newsheet", folder="objects", doc=None, size=(8, 8), night=None, anims=None, cave=None, **extra):
    files = {name + ".png": png_b64(size, (255, 0, 0, 255)), name + ".json": json.dumps(doc or sheet_doc(name, night=bool(night), cave=bool(cave)))}
    if night:
        files[name + ".night.png"] = png_b64(night, (0, 0, 255, 255))
    if cave:
        files[name + ".cave.png"] = png_b64(cave, (0, 255, 0, 255))
    if anims is not None:
        files[name + "_anims.json"] = json.dumps(anims)
    payload = {"dir": folder, "name": name, "files": files}
    payload.update(extra)
    return payload


class Running:
    """A server for a throw-away project folder, answering on a free port in a thread."""

    def __init__(self, project):
        self.project = project
        self.server = si.make_server(project.tmp)
        self.thread = threading.Thread(target=self.server.serve_forever, daemon=True)

    def __enter__(self):
        self.thread.start()
        return self

    def __exit__(self, *exc):
        if self.thread.is_alive():
            self.server.shutdown()
        self.server.server_close()
        self.thread.join(5)

    @property
    def port(self):
        return self.server.server_address[1]

    def request(self, method, path, body=None, token=True, host=None, headers=None, content_length=None):
        conn = http.client.HTTPConnection("127.0.0.1", self.port, timeout=15)
        url = path + (("&" if "?" in path else "?") + "t=" + self.server.token if token else "")
        hdrs = {"Host": host or "127.0.0.1:%d" % self.port}
        hdrs.update(headers or {})
        data = json.dumps(body).encode("utf-8") if isinstance(body, (dict, list)) else body
        if content_length is not None:
            hdrs["Content-Length"] = str(content_length)
        conn.request(method, url, body=data, headers=hdrs)
        resp = conn.getresponse()
        raw = resp.read()
        conn.close()
        return resp.status, raw

    def json(self, *a, **k):
        status, raw = self.request(*a, **k)
        return status, json.loads(raw.decode("utf-8"))


def custom_files(p):
    found = []
    for base, _, names in os.walk(p.custom_dir):
        found += [os.path.relpath(os.path.join(base, n), p.custom_dir).replace(os.sep, "/") for n in names]
    return sorted(found)


def check_server_lists_sheets_and_wants_the_token():
    with Project() as p:
        p.original("foo", {"a": (0, 0, 4, 4, 0, 0), "b": (4, 0, 4, 4, 0, 0)}, night=(0, 0, 50, 255))
        p.original("bar", {"x": (0, 0, 4, 4, 0, 0)}, cave=(0, 50, 0, 255))
        with open(os.path.join(p.assets_dir, "objects", "bar_anims.json"), "w") as fh:
            json.dump({"spin": {"ticks": 2, "frames": ["x"]}}, fh)                  # an animation file is not a sheet
        p.mine("foo", {"only": (0, 0, 4, 4, 0, 0)})
        p.mine("brandnew", {"n0": (0, 0, 4, 4, 0, 0), "n1": (4, 0, 4, 4, 0, 0), "n2": (8, 0, 4, 4, 0, 0)}, size=(16, 4))
        with Running(p) as s:
            status, info = s.json("GET", "/api/info")
            assert status == 200 and info["root"] == p.tmp
            rows = {r["key"]: r for r in info["sheets"]}
            assert list(rows) == ["objects/bar", "objects/brandnew", "objects/foo"], list(rows)
            assert rows["objects/foo"] == {"key": "objects/foo", "dir": "objects", "name": "foo", "original": True, "custom": True,
                                           "frames": 1, "night": False, "cave": False, "anims_original": False, "anims_custom": False}, rows["objects/foo"]   # the custom one is the one in use
            assert rows["objects/bar"]["anims_original"] is True and rows["objects/bar"]["anims_custom"] is False
            assert rows["objects/bar"]["cave"] is True and rows["objects/bar"]["night"] is False, "the list says which sheets have a cave picture"
            assert rows["objects/brandnew"]["original"] is False and rows["objects/brandnew"]["frames"] == 3
            assert rows["objects/bar"]["custom"] is False and rows["objects/bar"]["frames"] == 1
            for kwargs in (dict(token=False), dict(host="evil.example:%d" % s.port), dict(host="127.0.0.1:1")):
                status, _ = s.request("GET", "/api/info", **kwargs)
                assert status == 403, kwargs
            status, _ = s.request("GET", "/api/info?t=wrong", token=False)
            assert status == 403
    print("OK  /api/info lists every sheet once (the custom copy wins), skips animation files; no token / wrong token / wrong Host = 403")


def check_server_game_files_are_read_only_and_fenced_in():
    with Project() as p:
        p.original("foo", {"a": (0, 0, 4, 4, 0, 0)})
        p.mine("foo", {"a": (0, 0, 4, 4, 0, 0)}, color=(0, 0, 255, 255))
        secret = os.path.join(p.tmp, "secret.png")
        Image.new("RGBA", (2, 2)).save(secret)
        with Running(p) as s:
            status, raw = s.request("GET", "/game/assets/objects/foo.png")
            assert status == 200 and raw[:8] == si.PNG_SIGNATURE
            assert raw == open(os.path.join(p.assets_dir, "objects", "foo.png"), "rb").read()
            status, raw = s.request("GET", "/game/assets_custom/objects/foo.json")
            assert status == 200 and json.loads(raw)["frames"]["a"]["w"] == 4
            for bad in ("/game/assets/objects/nope.png", "/game/assets/../secret.png", "/game/assets/objects/../../secret.png",
                        "/game/assets/%2e%2e/secret.png", "/game/assets/objects/..%2f..%2fsecret.png", "/game/other/objects/foo.png",
                        "/game/assets/objects/foo.py", "/game/assets/objects/.foo.png", "/game/assets/objects%5c..%5cfoo.png",
                        "/game/assets/objects", "/game/", "/game/assets/objects/foo.png/extra"):
                status, _ = s.request("GET", bad)
                assert status == 404, (bad, status)
            status, _ = s.request("GET", "/game/assets/objects/foo.png", token=False)
            assert status == 403
    print("OK  /game/ only hands out .png / .json files of exactly <folder>/<file> below assets/ and assets_custom/ (12 bad paths refused)")


def check_server_saves_a_sheet_the_game_can_load():
    with Project() as p:
        p.original("other", {"a": (0, 0, 4, 4, 0, 0)})
        doc = sheet_doc("newsheet", {"hop_0": {"x": 0, "y": 0, "w": 4, "h": 4, "ox": 2, "oy": 4}, "hop_1": {"x": 4, "y": 0, "w": 4, "h": 8, "ox": 2, "oy": 8}},
                        night=True, cave=True, legacy="kept")
        anims = {"_about": "made by the importer", "hop": {"ticks": 3, "frames": ["hop_0", "hop_1"], "then": "rest"},
                 "rest": {"ticks": 8, "frames": ["hop_0"], "loop": "hold"}}
        with Running(p) as s:
            status, out = s.json("POST", "/api/save", save_payload("newsheet", doc=doc, size=(8, 8), night=(8, 8), cave=(8, 8), anims=anims))
            assert status == 200, out
            assert out["saved"] == ["assets_custom/objects/newsheet.cave.png", "assets_custom/objects/newsheet.night.png", "assets_custom/objects/newsheet.png",
                                    "assets_custom/objects/newsheet.json", "assets_custom/objects/newsheet_anims.json"], out
            assert custom_files(p) == ["objects/newsheet.cave.png", "objects/newsheet.json", "objects/newsheet.night.png", "objects/newsheet.png", "objects/newsheet_anims.json"]
            # no half-written temp files are left behind
            assert not [n for n in os.listdir(os.path.join(p.custom_dir, "objects")) if n.endswith(".tmp")]
            status, info = s.json("GET", "/api/info")
            row = [r for r in info["sheets"] if r["key"] == "objects/newsheet"][0]
            assert row["custom"] and not row["original"] and row["frames"] == 2 and row["night"] and row["cave"]
        a = Assets(p.assets_dir)
        sheet = a.sheet("objects/newsheet")
        surf, ox, oy = sheet.get("hop_1")
        assert (surf.get_width(), surf.get_height(), ox, oy) == (4, 8, 2, 8) and pixel(surf, 0, 0) == (255, 0, 0, 255)
        assert sheet.names() == ["hop_0", "hop_1"] and not a.problems
        assert sheet.cave_path and pixel(sheet._atlas("cave"), 0, 0) == (0, 255, 0, 255), "the game reads the cave picture that was saved"
        anim = Animator(a.animations("objects/newsheet_anims"), "hop")
        anim.step()
        assert anim.frame == "hop_0"
        saved_doc = json.load(open(os.path.join(p.custom_dir, "objects", "newsheet.json")))
        assert saved_doc["legacy"] == "kept", "extra keys of a sheet survive"
    print("OK  /api/save writes the pictures first and the json last, and the game's own loader opens what it wrote (day, night and cave picture, animations)")


def check_server_rejects_bad_saves_and_writes_nothing():
    good = lambda **k: save_payload("newsheet", **k)  # noqa: E731
    bad_doc = lambda **frame: sheet_doc("newsheet", {"a": dict({"x": 0, "y": 0, "w": 4, "h": 4, "ox": 0, "oy": 0}, **frame)})  # noqa: E731
    cases = []

    def add(label, payload):
        cases.append((label, payload))

    add("folder that does not exist", good(folder="nofolder"))
    add("folder with ..", good(folder=".."))
    add("folder with slash", good(folder="objects/x"))
    for nm in ("a b", "../x", "", "x" * 60, "na.me", "naïve"):
        add("sheet name %r" % nm, dict(good(), name=nm))
    p0 = good()
    add("file name not allowed", dict(p0, files=dict(p0["files"], **{"evil.png": png_b64()})))
    add("file name with path", dict(p0, files={"../newsheet.json": p0["files"]["newsheet.json"]}))
    add("python file", dict(p0, files=dict(p0["files"], **{"newsheet.py": "print(1)"})))
    add("bad base64", dict(p0, files=dict(p0["files"], **{"newsheet.png": "!!!not base64!!!"})))
    add("not a PNG", dict(p0, files=dict(p0["files"], **{"newsheet.png": base64.b64encode(b"GIF89a....").decode()})))
    add("json that is not json", dict(p0, files=dict(p0["files"], **{"newsheet.json": "{ no"})))
    add("picture without json", dict(p0, files={"newsheet.png": p0["files"]["newsheet.png"]}))
    add("json without picture", dict(p0, files={"newsheet.json": p0["files"]["newsheet.json"]}))
    add("no frames", good(doc=dict(sheet_doc("newsheet"), frames={})))
    add("image points elsewhere", good(doc=dict(sheet_doc("newsheet"), image="other.png")))
    add("frame outside the picture", good(doc=bad_doc(w=9)))
    add("frame x negative", good(doc=bad_doc(x=-1)))
    add("frame without ox", good(doc=sheet_doc("newsheet", {"a": {"x": 0, "y": 0, "w": 4, "h": 4, "oy": 0}})))
    add("frame size 0", good(doc=bad_doc(h=0)))
    add("frame size text", good(doc=bad_doc(w="4")))
    add("frame size with a fraction", good(doc=bad_doc(w=4.0)))
    add("frame size NaN", good(doc=bad_doc(w=float("nan"))))
    add("origin absurd", good(doc=bad_doc(ox=10 ** 9)))
    add("frame name with *", good(doc=sheet_doc("newsheet", {"a*3": {"x": 0, "y": 0, "w": 4, "h": 4, "ox": 0, "oy": 0}})))
    add("night listed but not sent", good(doc=sheet_doc("newsheet", night=True)))
    add("night sent but not listed", good(doc=sheet_doc("newsheet"), night=(8, 8)))
    add("night size differs", good(doc=sheet_doc("newsheet", night=True), night=(16, 16)))
    add("cave listed but not sent", good(doc=sheet_doc("newsheet", cave=True)))
    add("cave sent but not listed", good(doc=sheet_doc("newsheet"), cave=(8, 8)))
    add("cave size differs", good(doc=sheet_doc("newsheet", cave=True), cave=(16, 16)))
    add("cave_image points elsewhere", good(doc=dict(sheet_doc("newsheet", cave=True), cave_image="other.cave.png"), cave=(8, 8)))
    ok_anim = {"hop": {"ticks": 3, "frames": ["a"]}}
    add("animation then: unknown", good(anims={"hop": dict(ok_anim["hop"], then="nowhere")}))
    add("animation ticks 0", good(anims={"hop": {"ticks": 0, "frames": ["a"]}}))
    add("animation loop bad", good(anims={"hop": {"ticks": 3, "frames": ["a"], "loop": "pingpong"}}))
    add("animation no frames", good(anims={"hop": {"ticks": 3, "frames": []}}))
    add("animation name bad", good(anims={"ho p": {"ticks": 3, "frames": ["a"]}}))
    add("animation shows an unknown frame", good(anims={"hop": {"ticks": 3, "frames": ["a", "zzz"]}}))
    add("animation unknown frame with *", good(anims={"hop": {"ticks": 3, "frames": ["zzz*4"]}}))
    add("animation frame as dict, unknown", good(anims={"hop": {"ticks": 3, "frames": [{"frame": "zzz", "ticks": 2}]}}))
    add("animation frame as dict, bad ticks", good(anims={"hop": {"ticks": 3, "frames": [{"frame": "a", "ticks": 0}]}}))
    add("animation continues with itself", good(anims={"hop": {"ticks": 3, "frames": ["a"], "then": "hop"}}))
    add("animation loop_from too big", good(anims={"hop": {"ticks": 3, "frames": ["a", "a"], "loop_from": 2}}))
    add("animation speed_driven text", good(anims={"hop": {"ticks": 3, "frames": ["a"], "speed_driven": "yes"}}))
    add("animation list", good(anims=[1]))
    add("animation frame is a number", good(anims={"hop": {"ticks": 3, "frames": [7]}}))
    add("remove something else", dict(good(), remove=["../x.json"]))
    add("payload is a list", [1, 2])
    add("nothing to save", {"dir": "objects", "name": "newsheet", "files": {}})
    with Project() as p:
        p.original("other", {"a": (0, 0, 4, 4, 0, 0)})
        with Running(p) as s:
            for label, payload in cases:
                status, out = s.json("POST", "/api/save", payload)
                assert status == 400 and "error" in out, (label, status, out)
                assert not os.path.exists(p.custom_dir) or custom_files(p) == [], (label, custom_files(p))
            status, out = s.json("POST", "/api/save", None, content_length=0)
            assert status == 400
            status, _ = s.request("POST", "/api/save", b"{ not json")
            assert status == 400
            status, _ = s.request("POST", "/api/save", body=b"", content_length=si.MAX_BODY + 1)
            assert status == 413
            status, _ = s.request("POST", "/api/save", save_payload(), token=False)
            assert status == 403
            status, _ = s.request("POST", "/api/save", save_payload(), headers={"Origin": "http://evil.example"})
            assert status == 403
            assert not os.path.exists(p.custom_dir) or custom_files(p) == []
            # ... and the same payload that was fine all along really does save
            status, out = s.json("POST", "/api/save", save_payload())
            assert status == 200 and custom_files(p) == ["objects/newsheet.json", "objects/newsheet.png"], out
    print("OK  %d kinds of bad save are refused with a message and nothing is written; no token / wrong Origin / too big = refused" % (len(cases) + 5))


def check_server_palette_variants_and_shared_animation_files():
    """The game's own sheets have frames like up_0@1 (the same frame in palette line 1), and spring_anims.json also plays the frames of
    spring_h.  Saving such a sheet has to work - without letting typos through."""
    with Project() as p:
        p.original("spring", {"up_0": (0, 0, 4, 4, 2, 4), "up_0@1": (4, 0, 4, 4, 2, 4)})
        p.original("spring_h", {"horiz_0": (0, 0, 4, 4, 2, 4), "horiz_0@1": (4, 0, 4, 4, 2, 4)})
        shared = {"_about": "both springs", "up_idle": {"frames": ["up_0"]}, "up_weak": {"ticks": 2, "frames": ["up_0@1*3"]},
                  "horiz_idle": {"frames": ["horiz_0", {"frame": "horiz_0@1", "ticks": 5}]}}
        with open(os.path.join(p.assets_dir, "objects", "spring_anims.json"), "w") as fh:
            json.dump(shared, fh)
        with open(os.path.join(p.assets_dir, "objects", "shield_anims.json"), "w") as fh:        # an animation file with no sheet of its own name
            json.dump({"idle": {"frames": ["s_0"]}}, fh)
        variants = {"up_0": {"x": 0, "y": 0, "w": 4, "h": 4, "ox": 2, "oy": 4}, "up_0@1": {"x": 4, "y": 0, "w": 4, "h": 4, "ox": 2, "oy": 4}}
        with Running(p) as s:
            status, info = s.json("GET", "/api/info")
            assert info["anim_files"] == ["objects/shield", "objects/spring"], info["anim_files"]
            # names with @1 are fine ...
            status, out = s.json("POST", "/api/save", save_payload("spring", doc=sheet_doc("spring", variants), size=(8, 4)))
            assert status == 200, out
            for bad in ("up_0@", "@1", "up@x", "up_0@1@2", "up_0@1234", "up 0@1", "up_0@-1"):
                bad_frames = {bad: dict(variants["up_0"])}
                status, out = s.json("POST", "/api/save", save_payload("spring", doc=sheet_doc("spring", bad_frames), size=(8, 4)))
                assert status == 400, (bad, out)
            # ... and the animation file that also plays spring_h's frames can be saved again, as long as it only shows what it showed
            touched = json.loads(json.dumps(shared))
            touched["up_idle"]["ticks"] = 9
            touched["horiz_idle"]["frames"] = ["horiz_0@1", "horiz_0"]                          # (reordered)
            status, out = s.json("POST", "/api/save", save_payload("spring", doc=sheet_doc("spring", variants), size=(8, 4), anims=touched))
            assert status == 200, out
            status, out = s.json("POST", "/api/save", save_payload("spring", doc=sheet_doc("spring", variants), size=(8, 4),
                                                                   anims=dict(touched, new={"frames": ["horiz_9"]})))
            assert status == 400 and "horiz_9" in out["error"], out                              # a frame nobody had before: a typo
            status, out = s.json("POST", "/api/save", save_payload("spring", doc=sheet_doc("spring", variants), size=(8, 4),
                                                                   anims=dict(touched, new={"frames": ["up_7"]})))
            assert status == 400 and "up_7" in out["error"], out
            # a NEW sheet may not take the name of an animation file that other sheets share
            status, out = s.json("POST", "/api/save", save_payload("shield"))
            assert status == 400 and "belongs to other sheets" in out["error"], out
            status, out = s.json("POST", "/api/save", save_payload("shield2"))
            assert status == 200, out
        a = Assets(p.assets_dir)
        sheet = a.sheet("objects/spring")
        assert sheet.names() == ["up_0", "up_0@1"] and not a.problems
        anim = Animator(a.animations("objects/spring_anims"), "up_weak")
        anim.step()
        assert anim.frame == "up_0@1"
    print("OK  frame names like up_0@1 save fine (other odd names do not), a shared animation file (spring_anims.json) can be saved without losing "
          "the frames of the other sheet, new typos are caught, and a new sheet cannot take a shared animation file's name")


def check_server_save_twice_and_revert():
    with Project() as p:
        p.original("foo", {"a": (0, 0, 4, 4, 0, 0)})
        p.original("newsheet", {"zzz": (0, 0, 4, 4, 0, 0)})                       # the game's own sheet of that name
        with Running(p) as s:
            assert s.json("POST", "/api/save", save_payload("newsheet", night=(8, 8), cave=(8, 8), anims={"hop": {"ticks": 2, "frames": ["a"]}}))[0] == 200
            assert custom_files(p) == ["objects/newsheet.cave.png", "objects/newsheet.json", "objects/newsheet.night.png", "objects/newsheet.png", "objects/newsheet_anims.json"]
            # saving again without a night or a cave picture removes the old ones (the json would not list them any more)
            assert s.json("POST", "/api/save", save_payload("newsheet", remove=["newsheet_anims.json"]))[0] == 200
            assert custom_files(p) == ["objects/newsheet.json", "objects/newsheet.png"], custom_files(p)
            assert s.json("POST", "/api/save", save_payload("newsheet", night=(8, 8), cave=(8, 8)))[0] == 200            # (night and cave picture again)
            status, out = s.json("POST", "/api/revert", {"dir": "objects", "name": "newsheet"})
            assert status == 200 and out["removed"] == ["assets_custom/objects/newsheet.json", "assets_custom/objects/newsheet.png",
                                                      "assets_custom/objects/newsheet.night.png", "assets_custom/objects/newsheet.cave.png"], out
            assert custom_files(p) == []
            assert os.path.exists(os.path.join(p.assets_dir, "objects", "newsheet.json")), "the game's own sheet is never touched"
            assert s.json("POST", "/api/revert", {"dir": "objects", "name": "newsheet"}) == (200, {"removed": []})
            for bad in ({"dir": "objects", "name": "../foo"}, {"dir": "..", "name": "foo"}, {"dir": "objects"}, {}):
                assert s.json("POST", "/api/revert", bad)[0] == 400, bad
            assert Assets(p.assets_dir).sheet("objects/newsheet").names() == ["zzz"], "after the revert the game's own sheet is used again"
    print("OK  saving again replaces the files (a stale night or cave picture goes), revert removes only YOUR files (all of them) and the game's own sheet is used again")


def check_server_quit():
    with Project() as p:
        with Running(p) as s:
            assert s.json("POST", "/api/quit", {}) == (200, {"ok": True})
            s.thread.join(5)
            assert not s.thread.is_alive(), "the server should have stopped"
    print("OK  /api/quit (the page's Close button) stops the server")


def check_command_line_start():
    """`python tools/sprite_importer.py` itself (the other checks start the server from Python): it says where it is, serves the page, and
    stops - printing 'Closed.' - when the page's Close button (/api/quit) is used.  And it refuses a folder that is not the game."""
    import subprocess
    with Project() as p:
        script = os.path.join(ROOT, "tools", "sprite_importer.py")
        p.original("foo", {"a": (0, 0, 4, 4, 0, 0)})
        proc = subprocess.Popen([sys.executable, "-I", script, "--no-browser", "--root", p.tmp], stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True, cwd=tempfile.gettempdir())
        timer = threading.Timer(30, proc.kill)
        timer.start()
        try:
            lines = []
            while True:
                line = proc.stdout.readline()
                assert line, "the importer ended before it printed its address:\n" + "".join(lines)
                lines.append(line)
                if "http://127.0.0.1:" in line:
                    url = line.strip()
                    break
            base, token = url.split("/?t=")
            conn = http.client.HTTPConnection(base.split("//")[1], timeout=10)
            conn.request("GET", "/?t=" + token)
            page = conn.getresponse()
            assert page.status == 200 and b"Sprite importer" in page.read()
            conn.request("GET", "/api/info?t=" + token)
            info = json.loads(conn.getresponse().read())
            assert [r["key"] for r in info["sheets"]] == ["objects/foo"] and info["custom_dir"] == p.custom_dir
            conn.request("POST", "/api/quit?t=" + token, body=b"{}", headers={"Content-Type": "application/json"})
            assert json.loads(conn.getresponse().read()) == {"ok": True}
            conn.close()
            rest = proc.stdout.read()
            proc.wait(timeout=10)
            assert proc.returncode == 0 and "Closed." in rest, (proc.returncode, rest)
        finally:
            timer.cancel()
            if proc.poll() is None:
                proc.kill()
            proc.stdout.close()
        not_a_game = tempfile.mkdtemp(prefix="importer_notagame_")
        try:
            out = subprocess.run([sys.executable, "-I", script, "--no-browser", "--root", not_a_game], capture_output=True, text=True, timeout=30)
            assert out.returncode != 0 and "no assets folder" in (out.stderr + out.stdout), (out.returncode, out.stderr)
        finally:
            shutil.rmtree(not_a_game, ignore_errors=True)
    print("OK  `python tools/sprite_importer.py` prints its address, serves the page, stops on /api/quit with 'Closed.', and refuses a folder without assets/")


def check_server_page_files():
    with Project() as p:
        with Running(p) as s:
            status, raw = s.request("GET", "/", token=False)
            assert status == 200 and b"Sprite importer" in raw, status
            for name in ("style.css", "main.js"):
                status, raw = s.request("GET", "/" + name, token=False)
                assert status == 200 and len(raw) > 100, (name, status)
            for bad in ("/../sprite_importer.py", "/%2e%2e/sprite_importer.py", "/nope.js", "/.hidden.js", "/sub/dir.js"):
                assert s.request("GET", bad, token=False)[0] == 404, bad
            assert s.request("GET", "/", token=False, host="evil.example")[0] == 403
    print("OK  the page, its stylesheet and script are served (and nothing outside the page folder is)")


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
