#!/usr/bin/env python3
"""The sprite importer - helps you bring your own pictures into the game.

    python tools/sprite_importer.py                  opens your web browser on the importer (Ctrl+C or its "Close" button stops it)
    python tools/sprite_importer.py --no-browser     only prints the address, you open it yourself

What it does (the page has the details, this file is only the small server behind it):
  * you open a sprite sheet (or a pile of separate PNG files), it cuts the pictures out (grid, auto-detect, whole picture),
  * you name the frames, put each frame's ORIGIN (the point that sits on the object's x / y) where you want it, and build
    animations - with a preview that runs at the game's own 60 ticks a second,
  * or you pick one of the GAME'S OWN sheets (the Angry Miner, Sonic ...) and replace its pictures, keeping every frame name,
    so the object and its animations work without touching any code,
  * "Save" writes the sheet (.png + .json, and the animations) into assets_custom/ - the game uses that folder before assets/,
    and the exporter never touches it.  Nothing in assets/ is ever changed.

Why a browser?  It needs nothing but Python (the picture work happens in the browser, this program only reads and writes files),
and it works the same on Windows, macOS and Linux.  The server only listens on 127.0.0.1 (this computer), every request needs
the secret token that is part of the address it prints, and it can only write inside assets_custom/.
"""
import argparse
import base64
import binascii
import json
import os
import re
import secrets
import sys
import threading
import webbrowser
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, unquote, urlparse

HERE = os.path.dirname(os.path.abspath(__file__))
PAGE_DIR = os.path.join(HERE, "sprite_importer")            # index.html, style.css and the .js files
PROJECT_ROOT = os.path.dirname(HERE)

MAX_BODY = 64 * 1024 * 1024                                 # the biggest request it accepts (one atlas, a few MB, is normal)
MAX_FRAMES = 20000
PNG_SIGNATURE = b"\x89PNG\r\n\x1a\n"
NAME_RE = re.compile(r"^[A-Za-z0-9_]{1,48}$")               # a sheet name
FRAME_RE = re.compile(r"^[A-Za-z0-9_]{1,60}(@[0-9]{1,3})?$")  # a frame name ("@1" at the end = the same frame in palette line 1: the game's own sheets have those; no '*': "name*3" means three copies)
ANIM_RE = re.compile(r"^[A-Za-z0-9_]{1,64}$")               # an animation name
DIR_RE = re.compile(r"^[a-z0-9_]{1,32}$")                   # a folder below assets/ ("objects", "sonic")
PART_RE = re.compile(r"^[A-Za-z0-9_][A-Za-z0-9_.-]{0,80}$")  # one piece of a path: no slash, never starts with a dot
STEP_RE = re.compile(r"^(.*)\*(\d+)$")                      # an animation step "name*3" = three copies (the same rule as engine/sprites.py)
CONTENT_TYPES = {".html": "text/html; charset=utf-8", ".js": "text/javascript; charset=utf-8", ".css": "text/css; charset=utf-8",
                 ".json": "application/json", ".png": "image/png", ".svg": "image/svg+xml"}


class Rejected(Exception):
    """A request the server will not carry out (the message goes back to the page)."""


# ------------------------------------------------------------------------------------------
# the project folder: what can be listed, read and written
# ------------------------------------------------------------------------------------------
def read_json(path):
    try:
        with open(path, encoding="utf-8") as fh:
            return json.load(fh)
    except (OSError, ValueError):
        return None


def png_size(raw):
    """(width, height) of a PNG, read from its header - or None when `raw` is not a PNG."""
    if len(raw) < 33 or raw[:8] != PNG_SIGNATURE or raw[12:16] != b"IHDR":
        return None
    return int.from_bytes(raw[16:20], "big"), int.from_bytes(raw[20:24], "big")


def anim_frame_names(doc):
    """Every frame name the steps of an animation file show (a file that is not a proper animation file shows none)."""
    names = set()
    if isinstance(doc, dict):
        for key, a in doc.items():
            if key.startswith("_") or not isinstance(a, dict) or not isinstance(a.get("frames"), list):
                continue
            for item in a["frames"]:
                if isinstance(item, dict):
                    frame = item.get("frame")
                elif isinstance(item, str):
                    m = STEP_RE.match(item)
                    frame = m.group(1) if m else item
                else:
                    continue
                if isinstance(frame, str):
                    names.add(frame)
    return names


def is_int(v):
    """A whole number (JSON has no separate type for them: 4.0 and "4" are NOT whole numbers here - pygame would choke on them)."""
    return isinstance(v, int) and not isinstance(v, bool)


class Project:
    def __init__(self, root):
        self.root = os.path.abspath(root)
        self.assets = os.path.join(self.root, "assets")
        self.custom = os.path.join(self.root, "assets_custom")

    # ---- reading ---------------------------------------------------------------------------
    def sheets(self):
        """Every sheet the game could load: [{key, dir, name, frames, night, cave, original, custom, anims_original, anims_custom}].  A sheet that exists in both
        folders is listed once - the custom one is the one the game uses."""
        found = {}
        for label, base in (("original", self.assets), ("custom", self.custom)):
            if not os.path.isdir(base):
                continue
            for folder in sorted(os.listdir(base)):
                path = os.path.join(base, folder)
                if not DIR_RE.match(folder) or not os.path.isdir(path):
                    continue
                for file_name in sorted(os.listdir(path)):
                    stem, ext = os.path.splitext(file_name)
                    if ext != ".json" or not NAME_RE.match(stem):
                        continue
                    doc = read_json(os.path.join(path, file_name))
                    if not (isinstance(doc, dict) and isinstance(doc.get("frames"), dict) and isinstance(doc.get("image"), str)):
                        continue                          # (an animation file, not a sheet)
                    key = folder + "/" + stem
                    info = found.setdefault(key, {"key": key, "dir": folder, "name": stem, "original": False, "custom": False})
                    info[label] = True
                    info["frames"] = len(doc["frames"])
                    info["night"] = bool(doc.get("night_image"))
                    info["cave"] = bool(doc.get("cave_image"))
        for info in found.values():                       # does the sheet have an animation file (so the page does not ask for one that is not there)
            info["anims_original"] = os.path.isfile(os.path.join(self.assets, info["dir"], info["name"] + "_anims.json"))
            info["anims_custom"] = os.path.isfile(os.path.join(self.custom, info["dir"], info["name"] + "_anims.json"))
        return sorted(found.values(), key=lambda s: s["key"])

    def anim_files(self):
        """The animation files that exist, as "folder/name" (objects/miner for miner_anims.json) - some are shared by several sheets
        (shield_anims.json), so a NEW sheet may not take such a name."""
        found = set()
        for base in (self.assets, self.custom):
            if not os.path.isdir(base):
                continue
            for folder in os.listdir(base):
                path = os.path.join(base, folder)
                if DIR_RE.match(folder) and os.path.isdir(path):
                    for file_name in os.listdir(path):
                        if file_name.endswith("_anims.json") and NAME_RE.match(file_name[:-len("_anims.json")]):
                            found.add(folder + "/" + file_name[:-len("_anims.json")])
        return sorted(found)

    def game_file(self, root_name, folder, file_name):
        """The path of one picture / json below assets/ or assets_custom/ - or None.  Exactly <folder>/<file>, nothing else."""
        base = {"assets": self.assets, "assets_custom": self.custom}.get(root_name)
        if base is None or not DIR_RE.match(folder) or not PART_RE.match(file_name):
            return None
        if os.path.splitext(file_name)[1] not in (".png", ".json"):
            return None
        path = os.path.join(base, folder, file_name)
        return path if os.path.isfile(path) else None

    # ---- writing ---------------------------------------------------------------------------
    def check_folder(self, folder):
        if not (isinstance(folder, str) and DIR_RE.match(folder) and os.path.isdir(os.path.join(self.assets, folder))):
            raise Rejected("there is no folder %r below assets/" % (folder,))

    def check_sheet_doc(self, name, doc, pngs):
        """The same rules the game applies when it opens a sheet (engine/assets.py check_sheet), so a bad save is refused here
        instead of being found in the middle of a level."""
        if not isinstance(doc, dict) or not isinstance(doc.get("frames"), dict) or not doc["frames"]:
            raise Rejected("the sheet has no frames")
        if len(doc["frames"]) > MAX_FRAMES:
            raise Rejected("too many frames")
        if doc.get("image") != name + ".png" or name + ".png" not in pngs:
            raise Rejected("the sheet's \"image\" must be %s.png and that picture must be part of the save" % name)
        size = png_size(pngs[name + ".png"])
        night = doc.get("night_image")
        if night is not None:
            if night != name + ".night.png" or name + ".night.png" not in pngs:
                raise Rejected("\"night_image\" must be %s.night.png and that picture must be part of the save" % name)
            if png_size(pngs[name + ".night.png"]) != size:
                raise Rejected("the night picture must be exactly as big as the day picture")
        elif name + ".night.png" in pngs:
            raise Rejected("a night picture was sent but the sheet does not list it")
        cave = doc.get("cave_image")                      # (stage 13: the cave's colours - the same rules as for the night picture)
        if cave is not None:
            if cave != name + ".cave.png" or name + ".cave.png" not in pngs:
                raise Rejected("\"cave_image\" must be %s.cave.png and that picture must be part of the save" % name)
            if png_size(pngs[name + ".cave.png"]) != size:
                raise Rejected("the cave picture must be exactly as big as the day picture")
        elif name + ".cave.png" in pngs:
            raise Rejected("a cave picture was sent but the sheet does not list it")
        for frame, f in doc["frames"].items():
            if not FRAME_RE.match(frame):
                raise Rejected("frame name %r: use letters, digits and _ only (and \"@1\" at the end)" % frame)
            if not isinstance(f, dict) or not all(is_int(f.get(k)) for k in ("x", "y", "w", "h", "ox", "oy")):
                raise Rejected("frame %r needs whole numbers for x, y, w, h, ox and oy" % frame)
            if f["w"] < 1 or f["h"] < 1 or f["x"] < 0 or f["y"] < 0 or f["x"] + f["w"] > size[0] or f["y"] + f["h"] > size[1]:
                raise Rejected("frame %r lies outside the picture (%d x %d)" % (frame, size[0], size[1]))
            if abs(f["ox"]) > 100000 or abs(f["oy"]) > 100000:
                raise Rejected("frame %r: the origin is absurdly far away" % frame)

    def check_anims_doc(self, doc, frames=None, foreign=()):
        """The rules engine/sprites.py Animation relies on.  `frames` (a set of names) = the sheet the animations belong to, when it
        is known: an animation that shows a frame the sheet does not have would crash the object the first time it is drawn.
        `foreign` = names of frames of OTHER sheets that the file already showed before (spring_anims.json also plays spring_h's
        frames): they may stay."""
        if not isinstance(doc, dict):
            raise Rejected("the animation file must be a JSON object")
        names = [k for k in doc if not k.startswith("_")]
        for key in names:
            if not ANIM_RE.match(key):
                raise Rejected("animation name %r: use letters, digits and _ only" % key)
            a = doc[key]
            if not isinstance(a, dict) or not isinstance(a.get("frames"), list) or not a["frames"]:
                raise Rejected("animation %r needs a list of frames" % key)
            if "ticks" in a and not (is_int(a["ticks"]) and a["ticks"] >= 1):
                raise Rejected("animation %r: ticks must be a whole number, 1 or more" % key)
            if a.get("loop", "repeat") not in ("repeat", "hold"):
                raise Rejected("animation %r: loop must be \"repeat\" or \"hold\"" % key)
            if a.get("then") is not None and (a["then"] not in names or a["then"] == key):
                raise Rejected("animation %r continues with %r, which is not another animation of the file" % (key, a["then"]))
            if "speed_driven" in a and not isinstance(a["speed_driven"], bool):
                raise Rejected("animation %r: speed_driven must be true or false" % key)
            steps = 0
            for item in a["frames"]:
                if isinstance(item, dict):                                    # {"frame": name, "ticks": n}
                    frame, count, ticks = item.get("frame"), 1, item.get("ticks", 1)
                    if not (is_int(ticks) and ticks >= 1):
                        raise Rejected("animation %r: ticks must be a whole number, 1 or more" % key)
                elif isinstance(item, str):                                   # "name" or "name*3"
                    m = STEP_RE.match(item)
                    frame, count = (m.group(1), int(m.group(2))) if m else (item, 1)
                else:
                    raise Rejected("animation %r: every frame is a name" % key)
                if not (isinstance(frame, str) and FRAME_RE.match(frame)):
                    raise Rejected("animation %r: %r is not a frame name" % (key, frame))
                if frames is not None and frame not in frames and frame not in foreign:
                    raise Rejected("animation %r shows the frame %r, which the sheet does not have" % (key, frame))
                if not 1 <= count <= 10000:
                    raise Rejected("animation %r: %r repeats a frame %d times" % (key, item, count))
                steps += count
            loop_from = a.get("loop_from", 0)
            if not (is_int(loop_from) and 0 <= loop_from < steps):
                raise Rejected("animation %r: loop_from has to be the number of one of its frames (0 - %d)" % (key, steps - 1))

    def save(self, payload):
        """payload = {dir, name, files: {file name: base64 PNG / JSON text}, remove: [file names]} -> the list of files written.
        Everything is checked first; the pictures are written before the json, so an interrupted save never leaves a sheet that
        points at a picture that is not there."""
        if not isinstance(payload, dict):
            raise Rejected("bad request")
        folder, name = payload.get("dir"), payload.get("name")
        self.check_folder(folder)
        if not (isinstance(name, str) and NAME_RE.match(name)):
            raise Rejected("the sheet name must be 1-48 letters, digits or _")
        files = payload.get("files")
        if not isinstance(files, dict) or not files:
            raise Rejected("nothing to save")
        if os.path.isfile(os.path.join(self.assets, folder, name + "_anims.json")) and not os.path.isfile(os.path.join(self.assets, folder, name + ".json")):
            raise Rejected("the game's %s_anims.json belongs to other sheets: pick another name" % name)
        allowed = {name + ".png", name + ".night.png", name + ".cave.png", name + ".json", name + "_anims.json"}
        pngs, docs = {}, {}
        for file_name, content in files.items():
            if file_name not in allowed or not isinstance(content, str):
                raise Rejected("this file may not be saved: %r" % (file_name,))
            if file_name.endswith(".png"):
                try:
                    raw = base64.b64decode(content, validate=True)
                except (binascii.Error, ValueError):
                    raise Rejected("%s is not valid base64" % file_name)
                if png_size(raw) is None:
                    raise Rejected("%s is not a PNG picture" % file_name)
                pngs[file_name] = raw
            else:
                try:
                    docs[file_name] = json.loads(content)
                except ValueError as exc:
                    raise Rejected("%s is not valid JSON: %s" % (file_name, exc))
        if name + ".json" in docs:
            self.check_sheet_doc(name, docs[name + ".json"], pngs)
        elif pngs:
            raise Rejected("a picture was sent without its %s.json" % name)
        if name + "_anims.json" in docs:
            if name + ".json" in docs:
                frames = set(docs[name + ".json"]["frames"])
            else:                                         # only the animations are saved: the sheet they belong to is already there
                current = (read_json(os.path.join(self.custom, folder, name + ".json"))
                           or read_json(os.path.join(self.assets, folder, name + ".json")))
                frames = set(current["frames"]) if isinstance(current, dict) and isinstance(current.get("frames"), dict) else None
            before = (read_json(os.path.join(self.custom, folder, name + "_anims.json"))
                      or read_json(os.path.join(self.assets, folder, name + "_anims.json")))
            self.check_anims_doc(docs[name + "_anims.json"], frames, anim_frame_names(before))
        remove = payload.get("remove") or []
        if not isinstance(remove, list) or any(r not in allowed for r in remove):
            raise Rejected("this file may not be removed")

        target = os.path.join(self.custom, folder)
        os.makedirs(target, exist_ok=True)
        written = []
        for file_name in sorted(pngs) + sorted(docs, key=lambda n: (n.endswith("_anims.json"), n)):
            raw = pngs.get(file_name)
            if raw is None:
                raw = (json.dumps(docs[file_name], indent=1) + "\n").encode("utf-8")
            temp = os.path.join(target, "." + file_name + ".tmp")
            try:
                with open(temp, "wb") as fh:
                    fh.write(raw)
                os.replace(temp, os.path.join(target, file_name))
            except OSError:
                if os.path.exists(temp):                  # (a full disk must not leave half a file lying around)
                    os.remove(temp)
                raise
            written.append("assets_custom/%s/%s" % (folder, file_name))
        stale = [n for n in (name + ".night.png", name + ".cave.png") if name + ".json" in docs and n not in pngs]      # (a picture the new json does not list)
        for file_name in remove + stale:
            path = os.path.join(target, file_name)
            if os.path.isfile(path):
                os.remove(path)
        return written

    def revert(self, folder, name):
        """Delete YOUR copy of a sheet (and its animation file), so the game's own one is used again.  Only assets_custom/."""
        self.check_folder(folder)
        if not (isinstance(name, str) and NAME_RE.match(name)):
            raise Rejected("bad sheet name")
        removed = []
        for file_name in (name + ".json", name + ".png", name + ".night.png", name + ".cave.png", name + "_anims.json"):
            path = os.path.join(self.custom, folder, file_name)
            if os.path.isfile(path):
                os.remove(path)
                removed.append("assets_custom/%s/%s" % (folder, file_name))
        return removed


# ------------------------------------------------------------------------------------------
# the server
# ------------------------------------------------------------------------------------------
class ImporterServer(ThreadingHTTPServer):
    daemon_threads = True

    def __init__(self, project, port=0, token=None, verbose=False):
        ThreadingHTTPServer.__init__(self, ("127.0.0.1", port), Handler)
        self.project = project
        self.token = token or secrets.token_urlsafe(16)
        self.verbose = verbose

    @property
    def url(self):
        return "http://127.0.0.1:%d/?t=%s" % (self.server_address[1], self.token)


class Handler(BaseHTTPRequestHandler):
    server_version = "SpriteImporter"

    def log_message(self, fmt, *args):
        if self.server.verbose:
            sys.stderr.write("[importer] " + fmt % args + "\n")

    # ---- answers ---------------------------------------------------------------------------
    def send_bytes(self, status, body, content_type):
        self.send_response(status)
        self.send_header("Content-Type", content_type)
        self.send_header("Content-Length", str(len(body)))
        self.send_header("Cache-Control", "no-store")
        self.send_header("X-Content-Type-Options", "nosniff")
        self.send_header("Cross-Origin-Resource-Policy", "same-origin")
        self.end_headers()
        self.wfile.write(body)

    def send_json(self, obj, status=200):
        self.send_bytes(status, json.dumps(obj).encode("utf-8"), "application/json")

    def error(self, status, message):
        self.send_json({"error": message}, status)

    # ---- who is asking ---------------------------------------------------------------------
    def allowed(self, query, post=False):
        """Only this computer's own address (a web page on another site cannot talk to the importer), and - for the
        parts that read or write files - only whoever has the token from the printed address."""
        port = self.server.server_address[1]
        own = ("127.0.0.1:%d" % port, "localhost:%d" % port)
        if (self.headers.get("Host") or "").lower() not in own:
            self.error(403, "wrong Host header")
            return False
        origin = self.headers.get("Origin")
        if post and origin is not None and origin.lower() not in ("http://" + o for o in own):
            self.error(403, "wrong Origin header")
            return False
        if query is not None:
            given = (query.get("t") or [""])[0]
            if not secrets.compare_digest(given.encode("utf-8"), self.server.token.encode("utf-8")):
                self.error(403, "missing or wrong token")
                return False
        return True

    # ---- GET -------------------------------------------------------------------------------
    def do_GET(self):
        url = urlparse(self.path)
        path = unquote(url.path)
        query = parse_qs(url.query)
        if path in ("/api/info", ) or path.startswith("/game/"):
            if not self.allowed(query):
                return
            if path == "/api/info":
                p = self.server.project
                return self.send_json({"root": p.root, "custom_dir": p.custom, "sheets": p.sheets(), "anim_files": p.anim_files()})
            parts = path.split("/")                       # ['', 'game', 'assets', 'objects', 'miner.png']
            full = self.server.project.game_file(parts[2], parts[3], parts[4]) if len(parts) == 5 else None
            if full is None:
                return self.error(404, "no such file")
            with open(full, "rb") as fh:
                return self.send_bytes(200, fh.read(), CONTENT_TYPES[os.path.splitext(full)[1]])
        if not self.allowed(None):                        # the page itself is not secret, only the files and the writing are
            return
        name = "index.html" if path == "/" else path.lstrip("/")
        ext = os.path.splitext(name)[1]
        if not PART_RE.match(name) or ext not in CONTENT_TYPES or ext == ".png":
            return self.error(404, "not found")
        full = os.path.join(PAGE_DIR, name)
        if not os.path.isfile(full):
            return self.error(404, "not found")
        with open(full, "rb") as fh:
            self.send_bytes(200, fh.read(), CONTENT_TYPES[ext])

    # ---- POST ------------------------------------------------------------------------------
    def drain(self):
        """Read and throw away what the page sent.  A connection that is closed while data is still unread is RESET, and the page would
        then report 'network error' instead of showing our message (a stale tab with an old token, for instance)."""
        try:
            left = min(int(self.headers.get("Content-Length") or "0"), 8 * 1024 * 1024)
        except ValueError:
            return
        while left > 0:
            chunk = self.rfile.read(min(left, 65536))
            if not chunk:
                break
            left -= len(chunk)

    def do_POST(self):
        url = urlparse(self.path)
        if not self.allowed(parse_qs(url.query), post=True):
            return self.drain()
        try:
            length = int(self.headers.get("Content-Length") or "-1")
        except ValueError:
            length = -1
        if length < 0:
            return self.error(411, "Content-Length is needed")
        if length > MAX_BODY:
            self.close_connection = True
            return self.error(413, "that is too much data for one save")
        raw = self.rfile.read(length)
        try:
            payload = json.loads(raw.decode("utf-8")) if raw else {}
        except ValueError:
            return self.error(400, "the request is not valid JSON")
        project = self.server.project
        try:
            if url.path == "/api/save":
                written = project.save(payload)
                return self.send_json({"saved": written})
            if url.path == "/api/revert":
                if not isinstance(payload, dict):
                    raise Rejected("bad request")
                return self.send_json({"removed": project.revert(payload.get("dir"), payload.get("name"))})
            if url.path == "/api/quit":
                self.send_json({"ok": True})
                threading.Thread(target=self.server.shutdown, daemon=True).start()
                return
        except Rejected as exc:
            return self.error(400, str(exc))
        except OSError as exc:
            return self.error(500, "the file could not be written: %s" % exc)
        self.error(404, "not found")


def make_server(root=PROJECT_ROOT, port=0, token=None, verbose=False):
    """A server for the project folder `root` (not started yet).  The tests use this."""
    return ImporterServer(Project(root), port=port, token=token, verbose=verbose)


def main():
    parser = argparse.ArgumentParser(description="Helps you bring your own pictures into the game (opens in your web browser).")
    parser.add_argument("--no-browser", action="store_true", help="only print the address, do not open the browser")
    parser.add_argument("--port", type=int, default=0, help="a fixed port (default: any free one)")
    parser.add_argument("--root", default=PROJECT_ROOT, help="the game folder (default: the one this file is in)")
    parser.add_argument("--verbose", action="store_true", help="print every request")
    args = parser.parse_args()
    if not os.path.isdir(os.path.join(os.path.abspath(args.root), "assets")):
        sys.exit("There is no assets folder in %s - run this from the game's folder:  python tools/sprite_importer.py" % args.root)
    if not os.path.isdir(PAGE_DIR):
        sys.exit("The page is missing (%s) - the tools folder is incomplete." % PAGE_DIR)
    server = make_server(args.root, args.port, verbose=args.verbose)
    print("Sprite importer is running.  Open this address if the browser does not open by itself:\n\n    %s\n" % server.url, flush=True)
    print("Your pictures are saved in %s (nothing in assets/ is changed)." % server.project.custom, flush=True)
    print("Press Ctrl+C here, or use the Close button on the page, to stop it.", flush=True)
    if not args.no_browser:
        threading.Timer(0.4, webbrowser.open, args=(server.url,)).start()
    try:
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
        print("Closed.", flush=True)


if __name__ == "__main__":
    main()
