"""FGF and BGB - two extra layers next to the foreground (FG) and the background (BG) - and what the layers do to the objects behind them.

    BGB  "background back"   drawn BEHIND the background: it shows through every transparent pixel (colour 0) of the BG
    FGF  "foreground front"  drawn IN FRONT of the foreground

The draw order of the game is now (game/render.py):

    backdrop colour -> BGB -> BG -> FG (the low priority tiles) -> [FGF when over_objects is False] -> objects and rings
        -> FG (the high priority tiles) -> the high priority objects -> [FGF when over_objects is True, the default] -> HUD

Both layers are made of chunks, like the FG and the BG, and are edited in the level editor (the Layout screen has four layers now).
They are optional: a level without a picture for a layer, or with the layer switched off, is drawn exactly as before.

The settings (per level, because a level key like "avz1" is what they hang on)
------------------------------------------------------------------------------
    enabled        True / False   switch the layer on for this level
    scroll_x/_y    how far the layer moves when the camera moves: 1.0 = like the foreground, 0.5 = half as fast (it is farther
                   away), 0 = it stays on the screen, 2.0 = faster than the foreground (it is closer), negative = the other way
    auto_x/_y      pixels it drifts by itself every frame (0.5 = one pixel every two frames) - clouds, fog, rain ...
    repeat_x/_y    repeat the layer sideways / up and down, so a small picture covers a whole level
    opacity        0 (invisible) - 255 (solid): FGF as a fog over the level, for example
    over_objects   FGF only: True = drawn over Sonic and the objects (the default), False = drawn right over the foreground but
                   BEHIND the objects
    bands          FGF and BGB: scroll bands - [{"height": 64, "scroll_x": 0.5, "auto_x": 0.25}, ...] cuts the layer into horizontal
                   strips that each move at a speed of their own (a band can stand still, drift by itself, or even move the other way).
                   Leave it out (or []) and the layer moves as one picture.  See the Bands section below.
    silhouette         FG and FGF: True (the default) = an object that is BEHIND the layer shows up on it as a white shape - the trick the
                       Shadow Sonic object did on the Mega Drive (Sonic behind a sand fall).  False = it is simply hidden.
    silhouette_opacity how solid that white shape is, 0 - 255 (255 = pure white).  A layer that is see-through itself (FGF with an
                       `opacity` below 255) prints a see-through shape: the two numbers multiply (128 and 128 give about 64)

    "fg" is the foreground itself: it only has the two silhouette settings (what is "behind" the foreground is anything drawn before
    its high priority tiles: Sonic in front of a sand fall tile, rings, badniks ...).  An object can opt out with `silhouette = False`
    (a class variable of the object, see game/objbase.py).

Bands
-----
A band is a strip of the layer, `height` pixels tall (in the layer's own picture), counted from the top of the layer.  The bands go one
under the other in the order of the list; below the last band the layer goes on with the layer's own `scroll_x` / `auto_x` (so a list
with only the bands you care about is enough).  Every band has its own `scroll_x`, `auto_x` (the same meaning as above; a band that leaves
one out uses the layer's) - `scroll_x = 0` and `auto_x = 0` make it stand still on the screen.  The vertical movement (`scroll_y`,
`auto_y`) belongs to the whole layer.

Where the settings come from, later ones win:
    1. the defaults below
    2. `layers=dict(fgf=dict(enabled=True, ...), bgb=dict(...), fg=dict(silhouette=False))` in the level's entry in levels.py
    3. data_custom/layers.json  -  {"avz1": {"fgf": {...}, "bgb": {...}}}  - what the level editor's Layout screen saves

The picture of each layer is in the layout file (the layout has four layers: fg, bg, fgf and bgb - see engine/wide.py).
"""
import copy
import json
import math
import os

LAYER_NAMES = ("fgf", "bgb", "fg")
SETTINGS_FILE = "layers.json"                  # in data_custom/

_COMMON = {"enabled": False, "scroll_x": 1.0, "scroll_y": 1.0, "auto_x": 0.0, "auto_y": 0.0,
           "repeat_x": False, "repeat_y": False, "opacity": 255, "bands": []}
DEFAULTS = {
    "fgf": dict(_COMMON, over_objects=True, silhouette=True, silhouette_opacity=255),
    "bgb": dict(_COMMON, scroll_x=0.5, scroll_y=0.5),
    "fg": {"silhouette": True, "silhouette_opacity": 255},          # the foreground has nothing to scroll or switch: only what it does to objects behind it
}
FLAGS = ("enabled", "repeat_x", "repeat_y", "over_objects", "silhouette")
NUMBERS = ("scroll_x", "scroll_y", "auto_x", "auto_y")
OPACITIES = ("opacity", "silhouette_opacity")
NUMBER_LIMIT = 64.0                            # scroll and auto speeds are kept between -64 and 64
OPACITY_RANGE = (0, 255)
MAX_BANDS = 256                                # a layer can be cut into this many bands
BAND_MAX_HEIGHT = 1 << 17                      # a band is at most 131072 pixels tall (a layer is at most 1024 chunks = 131072 pixels tall)
BAND_KEYS = ("height", "scroll_x", "auto_x")


def fresh(name):
    """A new copy of the default settings of a layer (the `bands` list is copied too, so nobody can change the defaults)."""
    return copy.deepcopy(DEFAULTS[name])


def clean_band(raw, label):
    """One band from untrusted data: ({"height": .., ["scroll_x": ..], ["auto_x": ..]}, None) or (None, why not)."""
    if not isinstance(raw, dict):
        return None, "%s has to be a dict like dict(height=64, scroll_x=0.5)" % label
    for key in raw:
        if key not in BAND_KEYS:
            return None, "%s has no setting called %r (a band has %s)" % (label, key, ", ".join(BAND_KEYS))
    height = raw.get("height")
    if not (isinstance(height, int) and not isinstance(height, bool) and 1 <= height <= BAND_MAX_HEIGHT):
        return None, "%s.height has to be a whole number of pixels from 1 to %d, not %r" % (label, BAND_MAX_HEIGHT, height)
    band = {"height": height}
    for key in ("scroll_x", "auto_x"):
        if key in raw:
            value = raw[key]
            if isinstance(value, (int, float)) and not isinstance(value, bool) and math.isfinite(value) and abs(value) <= NUMBER_LIMIT:
                band[key] = float(value)
            else:
                return None, "%s.%s has to be a number between -%d and %d, not %r" % (label, key, NUMBER_LIMIT, NUMBER_LIMIT, value)
    return band, None


def clean_bands(raw, label):
    """The `bands` setting from untrusted data: (list of bands, None) or (None, why not).  All or nothing: one bad band rejects the list."""
    if not isinstance(raw, list):
        return None, "%s has to be a list like [dict(height=64, scroll_x=0.5), ...]" % label
    if len(raw) > MAX_BANDS:
        return None, "%s has %d bands - %d is the most" % (label, len(raw), MAX_BANDS)
    out = []
    for number, item in enumerate(raw):
        band, why = clean_band(item, "%s[%d]" % (label, number))
        if why:
            return None, why
        out.append(band)
    return out, None


def clean_layer(name, raw, where="the settings"):
    """The settings of ONE layer ("fgf", "bgb" or "fg") from untrusted data (levels.py, JSON, the editor): returns (settings, problems).

    Every value that is missing keeps its default; every value that is not usable keeps its default too and adds a line to the
    problems.  A key nobody knows is reported (usually a typo)."""
    settings = fresh(name)
    problems = []
    if raw is None:
        return settings, problems
    if not isinstance(raw, dict):
        return settings, ["%s: %s has to be a dict like dict(enabled=True, scroll_x=0.5)" % (where, name)]
    for key, value in raw.items():
        if key not in settings:
            problems.append("%s: %s has no setting called %r (the settings are %s)" % (where, name, key, ", ".join(settings)))
        elif key in FLAGS:
            if isinstance(value, bool):
                settings[key] = value
            else:
                problems.append("%s: %s.%s has to be True or False, not %r" % (where, name, key, value))
        elif key in NUMBERS:
            if isinstance(value, (int, float)) and not isinstance(value, bool) and math.isfinite(value) and abs(value) <= NUMBER_LIMIT:
                settings[key] = float(value)
            else:
                problems.append("%s: %s.%s has to be a number between -%d and %d, not %r" % (where, name, key, NUMBER_LIMIT, NUMBER_LIMIT, value))
        elif key in OPACITIES:
            if isinstance(value, int) and not isinstance(value, bool) and OPACITY_RANGE[0] <= value <= OPACITY_RANGE[1]:
                settings[key] = value
            else:
                problems.append("%s: %s.%s has to be a whole number from 0 to 255, not %r" % (where, name, key, value))
        elif key == "bands":
            bands, why = clean_bands(value, "%s: %s.bands" % (where, name))
            if why:
                problems.append(why)
            else:
                settings[key] = bands
    return settings, problems


def merge(base, extra, where):
    """`base` (the settings so far: every layer, every key) with the settings in `extra` put on top.  Returns (settings, problems).

    Every value is checked on its own and only one that passes replaces the earlier value, so one typo never costs you the other
    settings."""
    out = {name: copy.deepcopy(base[name]) for name in LAYER_NAMES}
    problems = []
    if extra is None:
        return out, problems
    if not isinstance(extra, dict):
        return out, ["%s has to be a dict like dict(fgf=dict(...), bgb=dict(...), fg=dict(...))" % where]
    for name, given in extra.items():
        if name not in LAYER_NAMES:
            problems.append("%s: there is no layer called %r (the layers are %s)" % (where, name, ", ".join(LAYER_NAMES)))
        elif given is None:
            continue
        elif not isinstance(given, dict):
            problems.append("%s: %s has to be a dict like dict(enabled=True, scroll_x=0.5)" % (where, name))
        else:
            for key, value in given.items():
                checked, found = clean_layer(name, {key: value}, where)
                problems += found
                if not found:
                    out[name][key] = checked[key]
    return out, problems


def clean_level(raw, where="the settings"):
    """The settings of every layer of one level from untrusted data (the editor sends these): (settings with every key, problems)."""
    return merge({name: fresh(name) for name in LAYER_NAMES}, raw, where)


def load_settings(spec, key, custom_root):
    """The settings of the layers of a level.  `spec` is its entry in levels.py, `key` its name there ("avz1"; None = no
    file lookup), `custom_root` the data_custom/ folder.  Returns (settings, problems): problems is a list of lines for the
    player ("data_custom/layers.json: ...") - a setting that cannot be used is ignored, never a crash."""
    settings = {name: fresh(name) for name in LAYER_NAMES}
    problems = []
    settings, more = merge(settings, spec.get("layers"), "levels.py")
    problems += more
    if custom_root and key:
        path = os.path.join(custom_root, SETTINGS_FILE)
        if os.path.isfile(path):
            try:
                with open(path, "r", encoding="utf-8") as fh:
                    everything = json.load(fh)
            except (OSError, ValueError) as exc:
                problems.append("data_custom/%s could not be read (%s) - the layer settings of levels.py are used" % (SETTINGS_FILE, exc))
                everything = {}
            if not isinstance(everything, dict):
                problems.append("data_custom/%s has to hold {\"level name\": {...}}" % SETTINGS_FILE)
                everything = {}
            settings, more = merge(settings, everything.get(key), "data_custom/%s (%s)" % (SETTINGS_FILE, key))
            problems += more
    return settings, problems


def offset(setting_scroll, setting_auto, camera, ticks):
    """Where the layer's picture starts, in pixels: the camera times the scroll factor plus the drift.  (floor, so a layer that
    moves slower than the camera never jitters on negative numbers)"""
    return int(math.floor(camera * setting_scroll + setting_auto * ticks))


def band_spans(bands, layer_height, scroll_x, auto_x, camera_x, ticks):
    """Cuts a layer that is `layer_height` pixels tall into its bands: [(top line, bottom line, x offset)], in layer lines, in order,
    together covering the layer from line 0 to `layer_height`.

    The bands follow each other from the top of the layer; each moves with the `scroll_x` / `auto_x` of its own (or the layer's, when
    it has none); a band that would stick out below the layer is cut off; what is left below the last band moves like the layer."""
    spans, line = [], 0
    for band in bands:
        if line >= layer_height:
            break
        bottom = min(line + band["height"], layer_height)
        spans.append((line, bottom, offset(band.get("scroll_x", scroll_x), band.get("auto_x", auto_x), camera_x, ticks)))
        line = bottom
    if line < layer_height:
        spans.append((line, layer_height, offset(scroll_x, auto_x, camera_x, ticks)))
    return spans
