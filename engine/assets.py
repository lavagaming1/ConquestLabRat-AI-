"""Finds and loads the art: one place that knows where the PNG sheets live.

    assets = Assets("assets")
    sheet, anims = assets.sonic()         # Sonic's sheet + his animations
    ring_sheet  = assets.sheet("objects/rings")

A sheet is `<name>.png` + `<name>.json` (see engine/sprites.py).  If a sheet does not exist yet the game does NOT
crash: you get a `PlaceholderSheet`, which draws every frame as a small magenta box.  That way every object can be
written and tested before its art is exported, and a missing PNG is easy to spot on screen.

Your own art: `assets_custom/`
    A second folder next to assets/.  A sheet or animation file that exists there is used INSTEAD of the one with the same
    name in assets/ - and a name that assets/ does not have at all is simply added.  tools/sprite_importer.py writes there,
    and tools/export_objects.py never touches it, so re-exporting the game's own art cannot overwrite your pictures.
    A custom file that cannot be used (a PNG is missing, a frame lies outside its picture ...) does not stop the game: the
    original is used instead and the reason is added to `Assets.problems` (main.py prints it).
"""
import os

from engine.sprites import SpriteSheet, load_animations


class PlaceholderSheet:
    """Stands in for a sheet that has not been exported.  Same methods as SpriteSheet."""
    placeholder = True

    def __init__(self, name, size=16):
        self.name = name
        self.size = size
        self.frames = {}

    def __deepcopy__(self, memo):
        return self

    def has(self, frame):
        return True

    def names(self):
        return []

    def size_of(self, frame):
        return self.size, self.size

    def draw(self, target, frame, x, y, flip_x=False, flip_y=False):
        import pygame
        h = self.size // 2
        pygame.draw.rect(target, (255, 0, 255), (int(x) - h, int(y) - h, self.size, self.size), 1)


def _whole_number(v):
    return isinstance(v, int) and not isinstance(v, bool)          # (4.0 or "4" would only fail later, inside pygame)


def check_sheet(sheet):
    """Why a sheet of YOURS cannot be drawn, or None when it is fine.  (A broken one would crash the game in the middle of a level,
    the first time the bad frame is drawn - so it is looked at once, when the sheet is opened.)"""
    if not sheet.frames:
        return "it has no frames"
    width, height = sheet.image.get_size()
    for name, f in sheet.frames.items():
        if not isinstance(f, dict) or not all(_whole_number(f.get(k)) for k in ("x", "y", "w", "h", "ox", "oy")):
            return "frame %r needs whole numbers for x, y, w, h, ox and oy" % name
        x, y, w, h = f["x"], f["y"], f["w"], f["h"]
        if w < 1 or h < 1 or x < 0 or y < 0 or x + w > width or y + h > height:
            return "frame %r lies outside the picture (%d x %d pixels)" % (name, width, height)
    if sheet.night_path:
        if not os.path.exists(sheet.night_path):
            return "its night picture %s is missing" % os.path.basename(sheet.night_path)
        if sheet._atlas("night").get_size() != (width, height):
            return "its night picture has to be exactly as big as the day picture (%d x %d)" % (width, height)
    if sheet.cave_path:
        if not os.path.exists(sheet.cave_path):
            return "its cave picture %s is missing" % os.path.basename(sheet.cave_path)
        if sheet._atlas("cave").get_size() != (width, height):
            return "its cave picture has to be exactly as big as the day picture (%d x %d)" % (width, height)
    return None


class Assets:
    def __init__(self, root, custom=None):
        self.root = root
        self.custom = custom if custom is not None else os.path.normpath(root) + "_custom"    # assets_custom/, see above
        self._sheets = {}
        self._anims = {}
        self.missing = []            # names of sheets that fell back to a placeholder (the debug screen lists them)
        self.custom_used = []        # names of the sheets / animation files that were taken from the custom folder
        self.problems = []           # custom files that could not be used, and why (the original was used instead)

    def __deepcopy__(self, memo):
        return self

    def path(self, *parts):
        return os.path.join(self.root, *parts)

    def sheet(self, name):
        """`name` is a path below assets/ without the extension, e.g. "objects/rings"."""
        hit = self._sheets.get(name)
        if hit is None:
            hit = self._sheets[name] = self._open_sheet(name)
        return hit

    def _open_sheet(self, name):
        mine = os.path.join(self.custom, name + ".json")
        if os.path.exists(mine):
            try:
                sheet = SpriteSheet(mine)
                why = check_sheet(sheet)
                if why is None:
                    self.custom_used.append(name)
                    return sheet
            except Exception as exc:                  # a broken file of yours must never stop the game
                why = "%s: %s" % (type(exc).__name__, exc)
            self.problems.append("assets_custom/%s.json was not used (the game's own sheet is used instead): %s" % (name, why))
        json_path = self.path(name + ".json")
        if os.path.exists(json_path):
            return SpriteSheet(json_path)
        self.missing.append(name)
        return PlaceholderSheet(name)

    def preload(self):
        """Read every sheet of assets/objects now - the day picture and the night one - so that nothing has to be loaded from
        disk in the middle of the level: when an enemy first comes on screen, or when the Sonic 4 boss event turns the world
        to night.  (A sheet is a .json with a .png of the same name; the *_anims.json files are animations, not sheets.)
        Sheets that only exist in assets_custom/objects are read too."""
        names = set()
        for folder in (self.path("objects"), os.path.join(self.custom, "objects")):
            if os.path.isdir(folder):
                for file_name in os.listdir(folder):
                    base, ext = os.path.splitext(file_name)
                    if ext == ".json" and os.path.exists(os.path.join(folder, base + ".png")):
                        names.add(base)
        for base in sorted(names):
            sheet = self.sheet("objects/" + base)
            if getattr(sheet, "night_path", None):
                sheet._atlas("night")
            if getattr(sheet, "cave_path", None):
                sheet._atlas("cave")

    def animations(self, name):
        """`name` like "objects/spring_anims": a JSON file in the format of assets/sonic/anims.json."""
        hit = self._anims.get(name)
        if hit is None:
            mine = os.path.join(self.custom, name + ".json")
            if os.path.exists(mine):
                try:
                    hit = load_animations(mine)
                    self.custom_used.append(name)
                except Exception as exc:              # (same rule as for sheets: fall back to the game's own file)
                    self.problems.append("assets_custom/%s.json was not used (the game's own file is used instead): %s: %s"
                                         % (name, type(exc).__name__, exc))
            if hit is None:
                hit = load_animations(self.path(name + ".json"))
            self._anims[name] = hit
        return hit

    def sonic(self):
        return self.sheet("sonic/sonic"), self.animations("sonic/anims")
