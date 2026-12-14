#!/usr/bin/env python3
"""The level editor - everything about a stage except the objects (tiles, blocks, chunks, the layout, collision, palettes, rings).

    python tools/level_editor.py                  opens your web browser on the editor (Ctrl+C or its "Close" button stops it)
    python tools/level_editor.py --no-browser     only prints the address, you open it yourself

What it is (the page has the details, this file is only the small server behind it):
  * the same four-step picture SonLVL shows:  tiles (8x8, 4 bits per pixel, you draw them)  ->  blocks (16x16: four tiles with their
    flips, palette line and priority)  ->  chunks (128x128: 8x8 blocks with flips and "solid" bits)  ->  the layout (a grid of chunks),
  * four layers of layout: the foreground and the background, and the two extra ones the game has - FGF (in front of the foreground)
    and BGB (behind the background) - with their per-level settings (scroll speed, drift, repeat, opacity, on / off),
  * collision: which collision shape each block has (path 1 and path 2), and the shapes themselves (the 16 heights, the 16 widths and
    the angle of every shape) - the three files in data/collision/ that the game reads,
  * the palettes: any number of lines of 16 colours, any RGB colour (or only the Mega Drive's 512 when you want files SonLVL can read),
  * the rings (their positions; Rings.bin),
  * NO objects - that is what your other editor is for.

NO LIMITS: the game and this editor are not bound to the Mega Drive's numbers.  As long as what you build still fits an ordinary Mega
Drive file, it is saved as one (data_custom/avz/Tiles.bin ... the SAME names and formats as in data/, which SonLVL and the ROM project
read).  The moment something does not fit - more than 2047 tiles, 1024 blocks, 2000 chunks, more than 4 palette lines or a colour the
console cannot show, more than 256 collision shapes, a layout taller than 32 rows, an FGF or BGB layer ... - THAT file is saved as a
".wide" file next to its normal name (data_custom/avz/Tiles.bin.wide: engine/wide.py describes the format).  The game reads both kinds;
SonLVL and the ROM project only read the ordinary ones.  The Save window tells you which files became wide and why.

Your edits are saved into data_custom/.  The game reads data_custom/ first (engine/level.py), and nothing in data/ is ever changed.
The page shows which files are "yours".

Why a browser?  The same reason as for the sprite importer: it needs nothing but Python (the drawing happens in the browser, this
program only reads and writes files), and it works the same on Windows, macOS and Linux.  The server only listens on 127.0.0.1 (this
computer), every request needs the secret token that is part of the address it prints, and it can only write inside data_custom/.
"""
import argparse
import base64
import binascii
import json
import os
import re
import secrets
import struct
import sys
import threading
import traceback
import webbrowser
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
from urllib.parse import parse_qs, unquote, urlparse

HERE = os.path.dirname(os.path.abspath(__file__))
PROJECT_ROOT = os.path.dirname(HERE)
sys.path.insert(0, PROJECT_ROOT)

from engine import kosinski, layers, wide  # noqa: E402
from engine import level as lvl  # noqa: E402

PAGE_DIR = os.path.join(HERE, "level_editor")               # index.html, style.css and the .js files
DATA_DIR = "data"
CUSTOM_DIR = "data_custom"
MAX_BODY = 64 * 1024 * 1024
PART_RE = re.compile(r"^[A-Za-z0-9_][A-Za-z0-9_.-]{0,80}$")
CONTENT_TYPES = {".html": "text/html; charset=utf-8", ".js": "text/javascript; charset=utf-8", ".css": "text/css; charset=utf-8",
                 ".json": "application/json", ".svg": "image/svg+xml"}
COLLISION_PATHS = ("collision/Collision array 1.bin", "collision/Collision array 2.bin", "collision/Curve and resistance mapping.bin")
KINDS = ("tiles", "blocks", "chunks", "layout", "colind", "palette")      # the kinds of file a level section lists
FILE_KINDS = KINDS + ("rings",)                                            # (rings are optional: a level without a rings file has none to edit)
LAYER_SETTINGS = "layers.json"                                             # in data_custom/: the settings of the extra layers and the white shape of each level (engine/layers.py)

CUSTOM_README = """This folder holds the files the level editor (python tools/level_editor.py) saved.

The names and formats are the same as in data/ - data_custom/avz/Tiles.bin (KosinskiM compressed) is the edited copy of
data/avz/Tiles.bin, and so on.  The game reads this folder FIRST (engine/level.py).  The files have to fit together (every chunk
number in the layout has to exist, ...): if they do not, the game ignores this folder and says why when it starts.

  * To go back to the original of ONE file, delete it here (or use "Go back to the originals" in the editor).
  * To use your edits in the ROM project / SonLVL, copy the files over the ones with the same name in your project
    (data_custom/collision/* are the three shared collision files: ColArray, ColArray2 and ColCurveMap).
  * A file whose name ends in ".wide" (Tiles.bin.wide ...) holds something a Mega Drive file cannot: more than 2047 tiles, 1024
    blocks or 2000 chunks, more than 4 palette lines or colours the console cannot show, more than 256 collision shapes, a layout
    taller than 32 rows or with the FGF / BGB layers.  The game reads those; SonLVL and the ROM project do not.  (engine/wide.py)
  * layers.json holds the settings of the layers of each level: FGF and BGB (on / off, scroll speed, drift, repeat, opacity, scroll bands) and the
    white shape that objects behind the foreground or the FGF make (on / off, strength).
  * "<name>.previous" is the copy that was here before the last save.
"""


class Rejected(Exception):
    """A request the server will not carry out (the message goes back to the page)."""


def b64(raw):
    return base64.b64encode(raw).decode("ascii")


def unb64(text, what):
    if not isinstance(text, str):
        raise Rejected("%s: no data" % what)
    try:
        return base64.b64decode(text, validate=True)
    except (binascii.Error, ValueError):
        raise Rejected("%s is not valid base64" % what)


def is_int(v):
    return isinstance(v, int) and not isinstance(v, bool)


# ------------------------------------------------------------------------------------------
# reading S3KLVL.ini (the list of levels of a zone, as SonLVL knows them)
# ------------------------------------------------------------------------------------------
def parse_ini(text):
    """[(section name, {key: value})] in file order.  (configparser would refuse the duplicate-looking names and the lines
    before the first section, so this is a few lines of its own.)"""
    sections = []
    current = None
    for line in text.splitlines():
        line = line.strip()
        if not line or line.startswith((";", "#")):
            continue
        if line.startswith("[") and line.endswith("]"):
            current = (line[1:-1].strip(), {})
            sections.append(current)
        elif "=" in line and current is not None:
            key, value = line.split("=", 1)
            current[1][key.strip().lower()] = value.strip()
    return sections


def split_palette_field(value):
    """'PaletteNight.bin:0:0:64' -> ('PaletteNight.bin', warning or None).  Only whole-palette files are supported."""
    parts = value.split(":")
    name = parts[0]
    if len(parts) >= 4 and parts[1:4] != ["0", "0", "64"]:
        return name, "its palette line in S3KLVL.ini loads only a part of the file (%s) - the editor shows the whole file" % value
    return name, None


# ------------------------------------------------------------------------------------------
# one zone = a folder of data/ with an S3KLVL.ini
# ------------------------------------------------------------------------------------------
class Project:
    def __init__(self, root):
        self.root = os.path.abspath(root)
        self.data = os.path.join(self.root, DATA_DIR)
        self.custom = os.path.join(self.root, CUSTOM_DIR)

    # ---- files: the edited copy first, like the game ------------------------------------
    def original_path(self, path):
        return os.path.join(self.data, *path.split("/"))

    def custom_path(self, path):
        return os.path.join(self.custom, *path.split("/"))

    def safe_custom_path(self, path):
        """Where `path` ("avz/Tiles.bin") goes inside data_custom/ - or Rejected when it would land anywhere else (a "..", a
        drive, a backslash, an absolute path).  The pages only ever send names from the zone's own list; this is the second lock."""
        if (not isinstance(path, str) or not path or "\\" in path or "\0" in path or path.startswith("/") or ":" in path.split("/")[0]
                or any(part in ("", ".", "..") for part in path.split("/"))):
            raise Rejected("this file may not be saved: %r" % (path,))
        dest = os.path.abspath(self.custom_path(path))
        try:
            inside = os.path.commonpath([self.custom, dest]) == self.custom and dest != self.custom
        except ValueError:                                  # (another drive)
            inside = False
        if not inside:
            raise Rejected("this file may not be saved: %r" % (path,))
        return dest

    def read_original(self, path):
        """The ordinary file `path` of data/ (for the files that have no wide version: the art of the animated tiles ...)."""
        with open(self.original_path(path), "rb") as fh:
            return fh.read()

    def read_custom(self, path):
        full = self.custom_path(path)
        if os.path.isfile(full):
            with open(full, "rb") as fh:
                return fh.read()
        return None

    def find_original(self, path):
        """(bytes, is_wide) of a level file of data/ - the wide version when there is one, like the game - or None."""
        return lvl.find_file(self.data, path)

    def find_custom(self, path):
        """(bytes, is_wide) of your edited copy in data_custom/, or None."""
        return lvl.find_file(self.custom, path)

    # ---- zones -------------------------------------------------------------------------
    def zone_table(self):
        """[(key, name)] of the ZONES table of levels.py, zone 0 first ([] when levels.py has none)."""
        import levels
        return [(z["key"], z["name"]) for z in getattr(levels, "ZONES", [])]

    def zone_names(self):
        """The zones the page can open: the folders of data/ that have an S3KLVL.ini, in the order of the ZONES table of levels.py (zone 0 first, so the
        page opens Arid Valley); a folder the table does not know comes after those, by name."""
        if not os.path.isdir(self.data):
            return []
        have = {n for n in os.listdir(self.data) if os.path.isfile(os.path.join(self.data, n, "S3KLVL.ini"))}
        ordered = [key for key, _name in self.zone_table() if key in have]
        return ordered + sorted(have - set(ordered))

    def zone_list(self):
        """What the page's zone box shows: [{"key": folder name, "number": the zone number in levels.py or None, "name": the zone's name}] in the order of zone_names()."""
        table = {key: (number, name) for number, (key, name) in enumerate(self.zone_table())}
        return [{"key": key, "number": table[key][0] if key in table else None, "name": table[key][1] if key in table else key} for key in self.zone_names()]

    def zone(self, name):
        if name not in self.zone_names():
            raise Rejected("there is no zone %r with an S3KLVL.ini in data/" % (name,))
        return Zone(self, name)

    def registry(self):
        """levels.py: which levels the game itself can play (tiles/layout paths, the animated tiles, the camera limits)."""
        import levels
        return levels.LEVELS

    # ---- writing -----------------------------------------------------------------------
    def write_custom(self, files):
        """files = {path: bytes}.  Two steps, so a full disk or a crash leaves the old files alone: every new file is written
        next to its place first, then they are moved in.  The file that was there is kept as <name>.previous.

        A level file exists in two forms: the ordinary one (Tiles.bin) and the wide one (Tiles.bin.wide).  When one is written, the
        other one of the same name is moved aside (as <name>.previous) - otherwise an old copy could come back to life."""
        temps = []
        try:
            for path, raw in files.items():
                dest = self.safe_custom_path(path)
                os.makedirs(os.path.dirname(dest), exist_ok=True)
                temp = os.path.join(os.path.dirname(dest), "." + os.path.basename(dest) + ".tmp")
                with open(temp, "wb") as fh:
                    fh.write(raw)
                temps.append((temp, dest))
        except BaseException:
            for temp, _ in temps:
                if os.path.exists(temp):
                    os.remove(temp)
            raise
        readme = os.path.join(self.custom, "README.txt")
        if not os.path.exists(readme):
            with open(readme, "w", encoding="utf-8") as fh:
                fh.write(CUSTOM_README)
        for temp, dest in temps:
            if os.path.isfile(dest):
                os.replace(dest, dest + ".previous")
            os.replace(temp, dest)
            twin = dest[:-len(wide.WIDE_SUFFIX)] if dest.endswith(wide.WIDE_SUFFIX) else dest + wide.WIDE_SUFFIX
            if os.path.isfile(twin):
                os.replace(twin, twin + ".previous")

    def custom_layer_keys(self):
        """The level keys data_custom/layers.json has settings for (an empty set when there is no usable file)."""
        mine = self.read_custom(LAYER_SETTINGS)
        if not mine:
            return set()
        try:
            parsed = json.loads(mine.decode("utf-8"))
        except ValueError:
            return set()
        return set(parsed) if isinstance(parsed, dict) else set()

    def revert(self, paths):
        """Delete the edited copies (the ordinary one, the wide one, and their .previous), so the game's own files are used again."""
        known = {LAYER_SETTINGS}
        for name in self.zone_names():
            known |= self.zone(name).all_paths()
        if not isinstance(paths, list) or not paths:
            raise Rejected("nothing to go back to")
        removed = []
        for path in paths:
            if not isinstance(path, str) or path not in known:
                raise Rejected("this file may not be reverted: %r" % (path,))
        for path in paths:
            gone = False
            for name in (path, path + wide.WIDE_SUFFIX):
                for full in (self.safe_custom_path(name), self.safe_custom_path(name) + ".previous"):
                    if os.path.isfile(full):
                        os.remove(full)
                        gone = gone or not full.endswith(".previous")
            if gone:
                removed.append(CUSTOM_DIR + "/" + path)
        return removed


class Zone:
    def __init__(self, project, name):
        self.project = project
        self.name = name
        with open(os.path.join(project.data, name, "S3KLVL.ini"), encoding="utf-8", errors="replace") as fh:
            sections = parse_ini(fh.read())
        self.warnings = []
        registry = project.registry()
        self.levels = []
        for index, (title, kv) in enumerate(sections):
            files = {}
            for kind in KINDS:
                if kv.get(kind):
                    value, why = split_palette_field(kv[kind]) if kind == "palette" else (kv[kind], None)
                    files[kind] = name + "/" + value
                    if why:
                        self.warnings.append("%s: %s" % (title, why))
            missing = [k for k in KINDS if k not in files]
            if missing or not all(project.find_original(p) is not None for p in files.values()):
                self.warnings.append("%s was left out: %s" % (title, "it does not list " + ", ".join(missing) if missing else
                                                              "a file it lists is missing in data/%s" % name))
                continue
            if kv.get("rings") and project.find_original(name + "/" + kv["rings"]) is not None:
                files["rings"] = name + "/" + kv["rings"]                  # (optional: a level without a rings file has none to edit)
            entry = dict(key="%s:%d" % (name, index), name=title, **files)
            for game_key, spec in registry.items():            # is this one of the levels the game can play?
                # (several entries of levels.py can use the same files - the test zones reuse Arid Valley's: the FIRST one in the table wins)
                if "game_key" not in entry and all(spec.get(k) == files[k] for k in KINDS):
                    entry["game_key"] = game_key
                    entry["limits_px"] = list(spec.get("level_size", ()))
                    entry["start"] = list(spec.get("start", ()))
                    if spec.get("night_palette"):
                        entry["night_palette"] = spec["night_palette"]
            self.levels.append(entry)
        self.registry = registry

    # ---- which files belong to the zone --------------------------------------------------
    def paths(self, kind):
        found = []
        for e in self.levels:
            if e.get(kind) and e[kind] not in found:
                found.append(e[kind])
        if kind == "palette":                                   # also the palettes only the game knows (PaletteNightBoss.bin ...)
            for spec in self.registry.values():
                extra = spec.get("night_palette")
                if extra and extra.startswith(self.name + "/") and extra not in found and self.project.find_original(extra) is not None:
                    found.append(extra)
            folder = os.path.join(self.project.data, self.name)
            for n in sorted(os.listdir(folder)):
                path = self.name + "/" + n
                if n.startswith("Palette") and n.endswith(".bin") and path not in found and os.path.getsize(os.path.join(folder, n)) == 128:
                    found.append(path)
        return found

    def all_paths(self):
        out = set(COLLISION_PATHS)
        for kind in FILE_KINDS:
            out |= set(self.paths(kind))
        return out

    # ---- reading a file the way the editor shows it ---------------------------------------
    @staticmethod
    def decode(kind, raw, is_wide):
        """The data of one file (engine/level.py decode_file; rings: the list of (x, y)).  Raises when the file is no good."""
        parse_file(kind, raw, is_wide)
        if kind == "rings":
            return lvl.read_rings(raw)
        data = lvl.decode_file(kind, raw, is_wide)
        if kind == "blocks" and any(w > wide.MAX_WORD for block in data for w in block):
            raise ValueError("a tile word has more than the 53 bits the editor page can hold (engine/wide.py)")
        return data

    def read(self, kind, path, note):
        """(data, source, is_wide) for one resource: the edited copy when there is a usable one, else the original."""
        mine = self.project.find_custom(path)
        if mine is not None:
            try:
                return self.decode(kind, *mine), "custom", mine[1]
            except Exception as exc:
                note.append("%s%s could not be read (%s) - the original is shown, and saving replaces your broken copy"
                            % (CUSTOM_DIR + "/", path, exc))
        raw, is_wide = self.project.find_original(path)
        return self.decode(kind, raw, is_wide), "original", is_wide

    def read_collision(self, note):
        """(heights, widths, angles, source, is_wide) - the three collision files.  Your edited copies are used when they fit together
        (16 + 16 + 1 bytes per shape), else the originals."""
        def decode(found, kind):
            raw, is_wide = found
            return wide.read_bytes(raw, kind) if is_wide else raw
        originals = [self.project.find_original(p) for p in COLLISION_PATHS]
        if any(o is None for o in originals):
            raise FileNotFoundError("the collision files are missing in data/collision")
        mine = [self.project.find_custom(p) for p in COLLISION_PATHS]
        if any(m is not None for m in mine):
            try:
                use = [m if m is not None else o for m, o in zip(mine, originals)]
                trio = [decode(f, kind) for f, kind in zip(use, ("heights", "widths", "angles"))]
                problems = lvl.check_collision(*trio)
                if problems:
                    raise ValueError(problems[0])
                return trio[0], trio[1], trio[2], "custom", any(f[1] for f in use)
            except Exception as exc:
                note.append("%s/collision could not be used (%s) - the original collision files are shown, and saving replaces your broken copies"
                            % (CUSTOM_DIR, exc))
        trio = [decode(f, kind) for f, kind in zip(originals, ("heights", "widths", "angles"))]
        return trio[0], trio[1], trio[2], "original", any(f[1] for f in originals)

    def describe(self):
        """Everything the page needs to open the zone."""
        note = list(self.warnings)
        resources = {kind: {} for kind in ("tiles", "blocks", "chunks", "colind", "palette", "layout", "rings")}
        for kind in resources:
            for path in self.paths(kind):
                data, source, is_wide = self.read(kind, path, note)
                entry = {"source": source, "wide": is_wide}
                if kind == "tiles":
                    entry["data"] = b64(b"".join(data))
                elif kind == "blocks":
                    entry["data"] = words_to_wire("Q", [w for block in data for w in block])
                elif kind == "chunks":
                    entry["data"] = words_to_wire("I", [w for chunk in data for w in chunk])
                elif kind == "colind":
                    entry["data"] = words_to_wire("I", list(data))
                elif kind == "palette":
                    entry["data"] = b64(bytes(c for rgb in data for c in rgb))
                elif kind == "rings":
                    entry["data"] = words_to_wire("H", [v for xy in data for v in xy])
                else:
                    entry["layers"] = {name: (grid_to_wire(rows) if rows is not None else None) for name, rows in data.items()}
                resources[kind][path] = entry
        heights, widths, angles, source, is_wide = self.read_collision(note)
        resources["collision"] = {"source": source, "wide": is_wide, "paths": list(COLLISION_PATHS),
                                  "heights": b64(heights), "widths": b64(widths), "angles": b64(angles)}
        animated = {}
        for spec in self.registry.values():
            if spec.get("animated_tiles") and spec["tiles"] in resources["tiles"]:
                animated[spec["tiles"]] = [animated_to_wire(self.project, a) for a in spec["animated_tiles"]]
        levels = []
        for e in self.levels:
            e = dict(e)
            e["problems"] = self.problems_of(e, {})
            if e.get("game_key"):                               # the FGF / BGB settings of a level the game plays
                e["layer_settings"], found = layers.load_settings(self.registry[e["game_key"]], e["game_key"], self.project.custom)
                e["layers_custom"] = e["game_key"] in self.project.custom_layer_keys()      # (does data_custom/layers.json have an entry for it?)
                note += found
            levels.append(e)
        return {"zone": self.name, "custom_dir": self.project.custom, "levels": levels, "resources": resources,
                "animated": animated, "warnings": note,
                # what an ordinary (Mega Drive) file holds - more than that is saved as a .wide file
                "limits": {"tiles": lvl.MAX_TILES, "blocks": lvl.MAX_BLOCKS, "chunks": lvl.MAX_CHUNKS, "layout_rows": lvl.MAX_LAYOUT_ROWS,
                           "palette_lines": wide.CLASSIC_PALETTE_LINES, "shapes": wide.CLASSIC_SHAPES},
                # where the editor and the game stop (sanity, not format)
                "max": {"items": wide.SANITY_MAX_ITEMS, "palette_lines": wide.SANITY_MAX_PALETTE_LINES, "layer_axis": wide.MAX_LAYER_AXIS,
                        "fg_axis": wide.MAX_FG_AXIS, "ring_x": lvl.RING_MAX_X, "ring_y": lvl.RING_MAX_Y}}

    # ---- does a level's set of files fit together? ----------------------------------------
    def problems_of(self, entry, replaced):
        """engine/level.py check_level_data for one level of the zone, with `replaced` ({path: (bytes, is_wide)}) used instead of what
        is on disk.  Returns the list of problems."""
        def found(path):
            if path in replaced:
                return replaced[path]
            return self.project.find_custom(path) or self.project.find_original(path)

        def data(kind, key=None):
            raw, is_wide = found(entry[kind])
            return lvl.decode_file(key or kind, raw, is_wide)
        try:
            layout = data("layout")
            collision = []
            for path, kind in zip(COLLISION_PATHS, ("heights", "widths", "angles")):
                raw, is_wide = replaced.get(path) or self.project.find_custom(path) or self.project.find_original(path)
                collision.append(wide.read_bytes(raw, kind) if is_wide else raw)
            raw, is_wide = found(entry["palette"])
            palette = (entry["palette"], data("palette") if is_wide else raw)
            return lvl.check_level_data(data("tiles"), data("blocks"), data("chunks"), layout["fg"], layout["bg"], data("colind"), [palette],
                                        collision, layout["fgf"], layout["bgb"])
        except Exception as exc:
            return ["a file could not be read (%s: %s)" % (type(exc).__name__, exc)]


# ------------------------------------------------------------------------------------------
# the wire format: what the page and this server send each other.  Everything is in the no-limit form (engine/wide.py), whichever
# kind of file it came from, so the page has only one thing to understand:
#     tiles    64 bytes per tile (a colour number 0-15 per pixel)
#     blocks   8 bytes per tile word (u64, big endian), 4 words per block
#     chunks   4 bytes per block word (u32), 64 per chunk
#     layout   layers {fg, bg, fgf, bgb}: each {w, h, data: u32 per chunk number} or null (fgf and bgb are optional)
#     colind   u32 per entry (2 per block: path 1, path 2)
#     palette  3 bytes (r, g, b) per colour, 16 colours per line
#     rings    u16 x, u16 y per ring
#     collision  heights, widths and angles as plain bytes (16 + 16 + 1 per shape)
# ------------------------------------------------------------------------------------------
def words_to_wire(fmt, values):
    """numbers -> base64 of big endian words (fmt: 'H', 'I' or 'Q')."""
    return b64(struct.pack(">%d%s" % (len(values), fmt), *values))


def words_from_wire(text, fmt, what):
    raw = unb64(text, what)
    size = struct.calcsize(">" + fmt)
    if len(raw) % size:
        raise Rejected("%s: the data is not a whole number of %d-byte words" % (what, size))
    return struct.unpack(">%d%s" % (len(raw) // size, fmt), raw)


def grid_to_wire(grid):
    return {"w": len(grid[0]), "h": len(grid), "data": words_to_wire("I", [c for row in grid for c in row])}


def grid_from_wire(obj, what, axis_limit=wide.MAX_LAYER_AXIS):
    if not isinstance(obj, dict) or not (is_int(obj.get("w")) and is_int(obj.get("h"))):
        raise Rejected("%s: the size is missing" % what)
    w, h = obj["w"], obj["h"]
    if not (1 <= w <= axis_limit and 1 <= h <= axis_limit):
        raise Rejected("%s: %d x %d chunks is out of range (1 - %d in each direction)" % (what, w, h, axis_limit))
    words = words_from_wire(obj.get("data"), "I", what)
    if len(words) != w * h:
        raise Rejected("%s: the data does not fit its size" % what)
    return [list(words[y * w:(y + 1) * w]) for y in range(h)]


def animated_to_wire(project, spec):
    art = lvl.decode_tiles(project.read_original(spec["art"]))
    pictures = [art[off:off + spec["tiles"]] for off in spec["offsets"]]
    return {"first_tile": spec["first_tile"], "tiles": spec["tiles"], "duration": spec["duration"],
            "pictures": [b64(b"".join(p)) for p in pictures]}


def parse_file(kind, raw, is_wide=False):
    """Does this file make sense for its kind?  (raises when not)  A wide file is checked by its own reader."""
    if is_wide:
        return
    if kind == "tiles":
        if len(kosinski.decompress_moduled(raw)) % 32:
            raise ValueError("not a whole number of tiles")
    elif kind == "blocks":
        if not raw or len(raw) % 8:
            raise ValueError("a block is 8 bytes")
    elif kind == "chunks":
        if not raw or len(raw) % 128:
            raise ValueError("a chunk is 128 bytes")
    elif kind == "layout":
        lvl.write_layout(*lvl.read_layout(raw))
    elif kind == "palette":
        if len(raw) != 128:
            raise ValueError("a palette is 128 bytes")
    elif kind == "colind":
        if len(raw) % 2:
            raise ValueError("the collision index has 2 bytes per block")
    elif kind == "rings":
        problem = lvl.why_rings_unusable(raw)
        if problem:
            raise ValueError(problem)


# ------------------------------------------------------------------------------------------
# saving
# ------------------------------------------------------------------------------------------
class Plan:
    """What a save request turns into: the bytes to write, and what the checker needs to look at."""

    def __init__(self):
        self.files = {}               # path to write (with .wide when it is a wide file) -> bytes
        self.replaced = {}            # the ordinary path -> (bytes, is_wide): what problems_of looks at
        self.wide = {}                # the ordinary path -> why it had to be a wide file (the page tells you)
        self.settings = {}            # game level key -> the FGF / BGB settings to keep

    def add(self, path, raw, is_wide=False, reasons=()):
        self.files[path + (wide.WIDE_SUFFIX if is_wide else "")] = raw
        self.replaced[path] = (raw, is_wide)
        if is_wide:
            self.wide[path] = list(reasons)


def build_files(zone, resources, layer_settings=None):
    """The Plan for a save request.  Every number is range checked.  A file is written as an ordinary Mega Drive file when what is in
    it still fits one, and as a wide file (engine/wide.py) when it does not."""
    plan = Plan()
    if layer_settings is not None:
        plan.settings = check_layer_settings(zone, layer_settings)
    if not resources and not plan.settings:
        raise Rejected("nothing to save")
    if resources is not None and not isinstance(resources, dict):
        raise Rejected("nothing to save")
    for kind, items in (resources or {}).items():
        if kind == "collision":
            if not isinstance(items, dict):
                raise Rejected("bad request")
            build_collision(zone, items, plan)
            continue
        if kind not in FILE_KINDS or not isinstance(items, dict):
            raise Rejected("unknown kind of file: %r" % (kind,))
        allowed = zone.paths(kind)
        for path, obj in items.items():
            if path not in allowed or not isinstance(obj, dict):
                raise Rejected("this file may not be saved: %r" % (path,))
            build_one(kind, path, obj, plan)
    if not plan.files and not plan.settings:
        raise Rejected("nothing to save")
    return plan


def check_count(what, count):
    if not 1 <= count <= wide.SANITY_MAX_ITEMS:
        raise Rejected("%s: %d is not between 1 and %d" % (what, count, wide.SANITY_MAX_ITEMS))


def build_one(kind, path, obj, plan):
    what = path.split("/")[-1]
    if kind == "tiles":
        px = unb64(obj.get("data"), what)
        if not px or len(px) % 64 or max(px) > 15:
            raise Rejected("%s: tiles are 64 pixels with colour numbers 0-15" % what)
        tiles = [px[i:i + 64] for i in range(0, len(px), 64)]
        check_count(what + " tiles", len(tiles))
        reasons = wide.tiles_reasons(tiles)
        if reasons:
            plan.add(path, wide.write_tiles(tiles), True, reasons)
        else:
            try:
                plan.add(path, kosinski.compress_moduled(lvl.encode_tiles(tiles)))
            except kosinski.KosError as exc:
                raise Rejected("%s: %s" % (what, exc))
    elif kind == "blocks":
        flat = words_from_wire(obj.get("data"), "Q", what)
        if not flat or len(flat) % 4:
            raise Rejected("%s: a block is 4 tile words" % what)
        if max(flat) > wide.MAX_WORD:
            raise Rejected("%s: a tile word has to be between 0 and %d (the editor page cannot count higher)" % (what, wide.MAX_WORD))
        blocks = [tuple(flat[i:i + 4]) for i in range(0, len(flat), 4)]
        check_count(what + " blocks", len(blocks))
        reasons = wide.blocks_reasons(blocks)
        plan.add(path, wide.write_blocks(blocks) if reasons else lvl.write_blocks(blocks), bool(reasons), reasons)
    elif kind == "chunks":
        flat = words_from_wire(obj.get("data"), "I", what)
        if not flat or len(flat) % 64:
            raise Rejected("%s: a chunk is 64 block words" % what)
        chunks = [tuple(flat[i:i + 64]) for i in range(0, len(flat), 64)]
        check_count(what + " chunks", len(chunks))
        reasons = wide.chunks_reasons(chunks)
        plan.add(path, wide.write_chunks(chunks) if reasons else lvl.write_chunks(chunks), bool(reasons), reasons)
    elif kind == "colind":
        entries = list(words_from_wire(obj.get("data"), "I", what))
        if not entries or len(entries) % 2:
            raise Rejected("%s: the collision index has 2 entries per block" % what)
        reasons = wide.colind_reasons(entries)
        plan.add(path, wide.write_colind(entries) if reasons else bytes(entries), bool(reasons), reasons)
    elif kind == "palette":
        raw = unb64(obj.get("data"), what)
        if not raw or len(raw) % 48:
            raise Rejected("%s: a palette is whole lines of 16 colours (3 bytes each)" % what)
        colours = [tuple(raw[i:i + 3]) for i in range(0, len(raw), 3)]
        if len(colours) // 16 > wide.SANITY_MAX_PALETTE_LINES:
            raise Rejected("%s: %d palette lines is too many (at most %d)" % (what, len(colours) // 16, wide.SANITY_MAX_PALETTE_LINES))
        reasons = wide.palette_reasons(colours)
        if reasons:
            plan.add(path, wide.write_palette(colours), True, reasons)
        else:
            plan.add(path, lvl.write_palette([wide.genesis_word(c) for c in colours]))
    elif kind == "layout":
        layers_in = obj.get("layers")
        if not isinstance(layers_in, dict) or set(layers_in) - set(wide.LAYER_NAMES):
            raise Rejected("%s: the layout needs its layers (%s)" % (what, ", ".join(wide.LAYER_NAMES)))
        rows = {}
        for name in wide.LAYER_NAMES:
            if layers_in.get(name) is None:
                if name in ("fg", "bg"):
                    raise Rejected("%s: the %s layer is missing" % (what, name))
                rows[name] = None
            else:
                rows[name] = grid_from_wire(layers_in[name], "%s %s layer" % (what, name), wide.MAX_FG_AXIS if name == "fg" else wide.MAX_LAYER_AXIS)
        reasons = wide.layout_reasons(rows)
        if reasons:
            plan.add(path, wide.write_layout(rows), True, reasons)
        else:
            try:
                plan.add(path, lvl.write_layout(rows["fg"], rows["bg"]))
            except ValueError as exc:
                raise Rejected("%s: %s" % (what, exc))
    elif kind == "rings":
        flat = words_from_wire(obj.get("data"), "H", what)
        if len(flat) % 2:
            raise Rejected("%s: a ring is an x and a y" % what)
        pairs = [(flat[i], flat[i + 1]) for i in range(0, len(flat), 2)]
        if len(pairs) > wide.SANITY_MAX_ITEMS:
            raise Rejected("%s: %d rings is too many (at most %d)" % (what, len(pairs), wide.SANITY_MAX_ITEMS))
        try:
            plan.add(path, lvl.write_rings(pairs))
        except ValueError as exc:
            raise Rejected("%s: %s" % (what, exc))


def build_collision(zone, items, plan):
    """The three collision files are saved together (they have to agree on the number of shapes)."""
    note = []
    heights, widths, angles, _source, _wide = zone.read_collision(note)
    raws = {"heights": heights, "widths": widths, "angles": angles}
    for key in raws:
        if key in items:
            raws[key] = unb64(items[key], "collision " + key)
    problems = lvl.check_collision(raws["heights"], raws["widths"], raws["angles"])
    if problems:
        raise Rejected(problems[0])
    reasons = wide.collision_reasons(raws["heights"], raws["widths"], raws["angles"])
    for key, path in zip(("heights", "widths", "angles"), COLLISION_PATHS):
        plan.add(path, wide.write_bytes(key, raws[key]) if reasons else bytes(raws[key]), bool(reasons), reasons)


def check_layer_settings(zone, given):
    """{game level key: {"fgf": {...}, "bgb": {...}, "fg": {...}}} from the page -> the same with every setting filled in, checked the way the game
    checks them (engine/layers.py: scroll bands, the white shape ...).  Rejected with the first problem."""
    if not isinstance(given, dict):
        raise Rejected("the layer settings have to be {level: {fgf: {...}, bgb: {...}}}")
    out = {}
    for key, raw in given.items():
        if key not in zone.registry:
            raise Rejected("the game has no level called %r (levels.py)" % (key,))
        settings, problems = layers.clean_level(raw, "the settings of %s" % key)
        if problems:
            raise Rejected(problems[0])
        out[key] = settings
    return out


def settings_file(project, new):
    """The bytes of data_custom/layers.json: what is there now, with the settings of the levels in `new` replaced."""
    now = {}
    mine = project.read_custom(LAYER_SETTINGS)
    if mine:
        try:
            parsed = json.loads(mine.decode("utf-8"))
            now = parsed if isinstance(parsed, dict) else {}
        except ValueError:
            now = {}
    now.update(new)
    return (json.dumps(now, indent=2, sort_keys=True) + "\n").encode("utf-8")


def save(project, payload, dry_run=False):
    """payload = {zone, resources: {kind: {path: {...}}}, layer_settings: {level: {...}}} -> {"saved": [files], "wide": {path: [why]}}.
    The whole set is checked first: a save that would make a level of the zone WORSE (a chunk number that does not exist, ...) is
    refused and nothing is written.  (Problems the original files already had do not stop a save.)

    With `dry_run` everything is checked and worked out - which files would be written, which of them would have to be .wide files
    and why - but nothing is written (the Save window asks this before you press Save)."""
    if not isinstance(payload, dict):
        raise Rejected("bad request")
    zone = project.zone(payload.get("zone"))
    plan = build_files(zone, payload.get("resources"), payload.get("layer_settings"))
    for entry in zone.levels:
        before = set(zone.problems_of(entry, {}))
        after = [p for p in zone.problems_of(entry, plan.replaced) if p not in before]
        if after:
            raise Rejected("not saved - %s would not work: %s" % (entry["name"], "; ".join(after[:3])))
    files = dict(plan.files)
    if plan.settings:
        files[LAYER_SETTINGS] = settings_file(project, plan.settings)
    if not dry_run:
        project.write_custom(files)
    result = {"saved": [CUSTOM_DIR + "/" + p for p in sorted(files)], "wide": plan.wide}
    if dry_run:
        result["dry_run"] = True
    return result


# ------------------------------------------------------------------------------------------
# the server
# ------------------------------------------------------------------------------------------
class EditorServer(ThreadingHTTPServer):
    daemon_threads = True

    def __init__(self, project, port=0, token=None, verbose=False):
        ThreadingHTTPServer.__init__(self, ("127.0.0.1", port), Handler)
        self.project = project
        self.token = token or secrets.token_urlsafe(16)
        self.verbose = verbose

    @property
    def url(self):
        return "http://127.0.0.1:%d/?t=%s" % (self.server_address[1], self.token)

    def handle_error(self, request, client_address):
        """A page that was closed while the editor was still answering it is nothing to report (the default prints a long traceback)."""
        if isinstance(sys.exc_info()[1], (BrokenPipeError, ConnectionResetError, ConnectionAbortedError)):
            return
        super().handle_error(request, client_address)


class Handler(BaseHTTPRequestHandler):
    server_version = "LevelEditor"

    def log_message(self, fmt, *args):
        if self.server.verbose:
            sys.stderr.write("[level editor] " + fmt % args + "\n")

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

    def unexpected(self, exc):
        if self.server.verbose:
            traceback.print_exc()
        self.error(500, "the editor could not do that (%s: %s)" % (type(exc).__name__, exc))

    # same rules as the sprite importer: only this computer's own address, and a token for everything that reads or writes files
    def allowed(self, query, post=False):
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

    def do_GET(self):
        url = urlparse(self.path)
        path = unquote(url.path)
        query = parse_qs(url.query)
        if path.startswith("/api/"):
            if not self.allowed(query):
                return
            project = self.server.project
            try:
                if path == "/api/info":
                    return self.send_json({"root": project.root, "custom_dir": project.custom, "zones": project.zone_names(), "zone_list": project.zone_list()})
                if path == "/api/zone":
                    return self.send_json(project.zone((query.get("zone") or [""])[0]).describe())
            except Rejected as exc:
                return self.error(400, str(exc))
            except OSError as exc:
                return self.error(500, "a file could not be read: %s" % exc)
            except Exception as exc:                      # (a bug: the page should hear about it, not see a closed connection)
                return self.unexpected(exc)
            return self.error(404, "not found")
        if not self.allowed(None):                        # the page itself is not secret, only the files and the writing are
            return
        name = "index.html" if path == "/" else path.lstrip("/")
        ext = os.path.splitext(name)[1]
        if not PART_RE.match(name) or ext not in CONTENT_TYPES:
            return self.error(404, "not found")
        full = os.path.join(PAGE_DIR, name)
        if not os.path.isfile(full):
            return self.error(404, "not found")
        with open(full, "rb") as fh:
            self.send_bytes(200, fh.read(), CONTENT_TYPES[ext])

    def drain(self):
        """Read and throw away what the page sent (a connection closed with unread data is RESET, and the page would report
        'network error' instead of showing our message)."""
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
                return self.send_json(save(project, payload))
            if url.path == "/api/check":                  # the same as saving, without writing anything
                return self.send_json(save(project, payload, dry_run=True))
            if url.path == "/api/revert":
                if not isinstance(payload, dict):
                    raise Rejected("bad request")
                return self.send_json({"removed": project.revert(payload.get("paths"))})
            if url.path == "/api/quit":
                self.send_json({"ok": True})
                threading.Thread(target=self.server.shutdown, daemon=True).start()
                return
        except Rejected as exc:
            return self.error(400, str(exc))
        except OSError as exc:
            return self.error(500, "the file could not be written: %s" % exc)
        except Exception as exc:
            return self.unexpected(exc)
        self.error(404, "not found")


def make_server(root=PROJECT_ROOT, port=0, token=None, verbose=False):
    """A server for the project folder `root` (not started yet).  The tests use this."""
    return EditorServer(Project(root), port=port, token=token, verbose=verbose)


def main():
    parser = argparse.ArgumentParser(description="The level editor: tiles, blocks, chunks, layout, collision and palettes (opens in your web browser).")
    parser.add_argument("--no-browser", action="store_true", help="only print the address, do not open the browser")
    parser.add_argument("--port", type=int, default=0, help="a fixed port (default: any free one)")
    parser.add_argument("--root", default=PROJECT_ROOT, help="the game folder (default: the one this file is in)")
    parser.add_argument("--verbose", action="store_true", help="print every request")
    args = parser.parse_args()
    root = os.path.abspath(args.root)
    if not os.path.isdir(os.path.join(root, DATA_DIR)):
        sys.exit("There is no data folder in %s - run this from the game's folder:  python tools/level_editor.py" % root)
    if not os.path.isdir(PAGE_DIR):
        sys.exit("The page is missing (%s) - the tools folder is incomplete." % PAGE_DIR)
    try:
        server = make_server(root, args.port, verbose=args.verbose)
    except OSError as exc:
        sys.exit("The editor could not start on port %s (%s).  Start it without --port and it picks a free one." % (args.port, exc.strerror or exc))
    if not server.project.zone_names():
        sys.exit("No level found: data/<zone>/S3KLVL.ini is missing.")
    try:                                    # (Ctrl+C counts from the moment the server exists - also while the lines below are printed)
        print("Level editor is running.  Open this address if the browser does not open by itself:\n\n    %s\n" % server.url, flush=True)
        print("Your edited level files are saved in %s (nothing in data/ is changed)." % server.project.custom, flush=True)
        print("Press Ctrl+C here, or use the Close button on the page, to stop it.", flush=True)
        if not args.no_browser:
            threading.Timer(0.4, webbrowser.open, args=(server.url,)).start()
        server.serve_forever()
    except KeyboardInterrupt:
        pass
    finally:
        server.server_close()
        print("Closed.", flush=True)


if __name__ == "__main__":
    main()
