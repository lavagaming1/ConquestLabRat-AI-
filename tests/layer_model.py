"""An independent model of what the extra layers (FGF, BGB) and the silhouette trick must look like on the screen.

Used by tests/silhouette_checks.py and tests/band_checks.py.  It never calls the renderer's drawing code: it builds the picture of a layer
with numpy from the level's tile words and the palette (the data the game reads, nothing else), works out where a test sprite of known
pixels lands on the screen, and puts everything together in the order documented at the top of game/render.py.  The checks then compare
whole 400 x 224 pictures, pixel for pixel - the game and this model share no drawing code, so when they agree both are very likely right.

    Stage     the real world and renderer with everything out of the way (no objects, no rings, no background, a blank foreground),
              so a check can put exactly the chunks and sprites it wants on the screen and nothing else
    LayerModel  the pictures of chunks and whole layers, built from tile words
    window / banded_window   which part of a layer is on the screen (with wrap-around, with scroll bands)
    over / white_over        putting a picture over another one / mixing white into one
"""
import copy
import math
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import fake_pygame as fp  # noqa: E402

sys.modules["pygame"] = fp
import numpy as np  # noqa: E402

import object_checks as oc  # noqa: E402
from engine import tileanim  # noqa: E402
from engine.level import tile_pixels  # noqa: E402
from engine.wide import tile_number  # noqa: E402

W, H = 400, 224
EMPTY_CHUNK = 0                          # a chunk with no pixel at all (checked by Stage)


def array(surface):
    """A picture of the (stand-in) pygame as a numpy array of shape (height, width, 4)."""
    return np.array(surface.im)


# ------------------------------------------------------------------------------------------
# the pictures of chunks and layers
# ------------------------------------------------------------------------------------------
class LayerModel:
    """Pictures of chunks and layers for one level, one palette and one moment of the tile animation."""

    def __init__(self, level, ticks=0, colours=None):
        self.level = level
        self.colours = list(level.palette if colours is None else colours)
        scripts = level.tile_scripts
        self.animated = tileanim.tiles_at(scripts, ticks) if scripts else {}
        self._chunks = {}

    def chunk(self, chunk_id, priority=None):
        """A chunk as a (128, 128, 4) array.  `priority` True = only its high-priority tiles, False = only the others, None = all."""
        key = (chunk_id, priority)
        picture = self._chunks.get(key)
        if picture is None:
            picture = np.zeros((128, 128, 4), np.uint8)
            tiles = self.level.tiles
            for i, word in enumerate(self.level.tile_words_of_chunk(chunk_id)):
                if priority is not None and bool(word & 0x8000) != priority:
                    continue
                word &= ~0x8000                                      # (the priority bit does not change a picture)
                number = tile_number(word)
                pixels = self.animated.get(number)
                if pixels is None:
                    pixels = tiles[number] if number < len(tiles) else bytes(64)
                x0, y0 = (i & 15) * 8, (i >> 4) * 8
                for j, index in enumerate(tile_pixels(pixels, word)):
                    if index:
                        r, g, b = self.colours[index]
                        picture[y0 + (j >> 3), x0 + (j & 7)] = (r, g, b, 255)
            self._chunks[key] = picture
        return picture

    def plane(self, rows, priority=None):
        """A whole layout (rows of chunk numbers) as one picture."""
        out = np.zeros((len(rows) * 128, len(rows[0]) * 128, 4), np.uint8)
        for cy, row in enumerate(rows):
            for cx, chunk_id in enumerate(row):
                out[cy * 128:(cy + 1) * 128, cx * 128:(cx + 1) * 128] = self.chunk(chunk_id, priority)
        return out


def window(plane, x, y, wrap_x=False, wrap_y=False, width=W, height=H):
    """The `width` x `height` part of `plane` whose top left corner is pixel (x, y) of it.  What is outside the plane is see-through - or,
    on a side where the layer repeats, the picture from the other side."""
    plane_h, plane_w = plane.shape[:2]
    ys, xs = np.arange(y, y + height), np.arange(x, x + width)
    ok_y, ok_x = np.ones(height, bool), np.ones(width, bool)
    if wrap_y:
        ys = ys % plane_h
    else:
        ok_y, ys = (ys >= 0) & (ys < plane_h), np.clip(ys, 0, plane_h - 1)
    if wrap_x:
        xs = xs % plane_w
    else:
        ok_x, xs = (xs >= 0) & (xs < plane_w), np.clip(xs, 0, plane_w - 1)
    out = plane[np.ix_(ys, xs)].copy()
    out[~ok_y, :, :] = 0
    out[:, ~ok_x, :] = 0
    return out


def offset(scroll, auto, camera, ticks):
    """Where a layer's picture starts: the camera times the scroll factor plus the drift, rounded down (the rule of the documentation)."""
    return int(math.floor(camera * scroll + auto * ticks))


def banded_window(plane, layer, cam_x, off_y, ticks, width=W, height=H):
    """What a layer with scroll bands looks like, worked out one screen line at a time from the documented rule: the bands go one under
    the other from the top of the layer, below the last one the layer's own speed goes on; with repeat_y the whole cut picture repeats.
    `layer` is the layer's settings dict (scroll_x, auto_x, bands, repeat_x, repeat_y)."""
    plane_h = plane.shape[0]
    out = np.zeros((height, width, 4), np.uint8)
    for screen_y in range(height):
        line = off_y + screen_y
        if layer["repeat_y"]:
            line %= plane_h
        elif not 0 <= line < plane_h:
            continue
        scroll, auto, top = layer["scroll_x"], layer["auto_x"], 0
        for band in layer["bands"]:
            if top <= line < top + band["height"]:
                scroll, auto = band.get("scroll_x", scroll), band.get("auto_x", auto)
                break
            top += band["height"]
        out[screen_y] = window(plane[line:line + 1], offset(scroll, auto, cam_x, ticks), 0, layer["repeat_x"], False, width, 1)[0]
    return out


# ------------------------------------------------------------------------------------------
# putting pictures together (the arithmetic of a normal alpha blit, rounded to the nearest number)
# ------------------------------------------------------------------------------------------
def over(base, top):
    """`top` (h, w, 4) laid over `base` (h, w, 3 or 4: only the colours are used): the new (h, w, 3) picture."""
    a = top[..., 3:4].astype(np.int32)
    return ((top[..., :3].astype(np.int32) * a + base[..., :3].astype(np.int32) * (255 - a) + 127) // 255).astype(np.uint8)


def white_over(base, amount):
    """White mixed into `base` (h, w, 3): `amount` (h, w) says how much, 0 = nothing ... 255 = pure white."""
    a = amount[..., None].astype(np.int32)
    return ((255 * a + base[..., :3].astype(np.int32) * (255 - a) + 127) // 255).astype(np.uint8)


def union(*alphas):
    """The alpha of several shapes drawn one over the other: 1 - (1 - a)(1 - b) ..."""
    out = np.zeros(alphas[0].shape, np.int32)
    for alpha in alphas:
        out = 255 - ((255 - out) * (255 - alpha.astype(np.int32)) + 127) // 255
    return out


def place(picture, left, top, width=W, height=H):
    """A see-through `width` x `height` picture with `picture` (h, w, 4) put at (left, top) - what is outside is cut off."""
    out = np.zeros((height, width, 4), np.uint8)
    h, w = picture.shape[:2]
    x0, y0, x1, y1 = max(left, 0), max(top, 0), min(left + w, width), min(top + h, height)
    if x1 > x0 and y1 > y0:
        out[y0:y1, x0:x1] = picture[y0 - top:y1 - top, x0 - left:x1 - left]
    return out


def differences(got, want):
    """How many pixels differ, and the biggest difference of a colour channel, between two (h, w, 3 or 4) pictures."""
    delta = np.abs(got[..., :3].astype(np.int32) - want[..., :3].astype(np.int32))
    return int((delta.max(axis=2) > 0).sum()), int(delta.max())


# ------------------------------------------------------------------------------------------
# the real game, with everything out of the way
# ------------------------------------------------------------------------------------------
class Stage:
    """The real World and Renderer of the game with nothing else on the screen: no objects (Sonic and the rest are hidden), no rings,
    no background, no HUD, and a foreground made only of empty chunks.  A check puts what it wants on the screen -

        with Stage(cam=(0, 0)) as st:
            st.put_fg(1, 0, 261)                 # chunk 261 at column 1, row 0 of the foreground
            st.set_layer("fgf", [[88]], enabled=True)
            prop = st.add_prop(sheet, "blob", 100, 80)
            frame = st.draw()                    # the real renderer: (224, 400, 4) numpy array

    and everything is put back when the `with` block ends."""

    def __init__(self, cam=(0, 0), ticks=0):
        self.cam, self.ticks = cam, ticks

    def __enter__(self):
        self.w = w = oc.scene(0x100, 0x100)
        self.rend = oc.GAME.renderer
        self.level = lv = w.level
        self._saved = {
            "fg": [row[:] for row in lv.fg],
            "fgf": copy.deepcopy(lv.fgf), "bgb": copy.deepcopy(lv.bgb),
            "settings": copy.deepcopy(lv.layer_settings),
            "rings": (w.rings.x, w.rings.y, w.rings.state, w.rings.timer, w.rings.frame),
            "flags": {k: v for k, v in vars(self.rend).items() if k.startswith("show_")},
            "visible": [(o, o.visible) for o in w.objects.all()],
        }
        assert all(lv.tiles[tile_number(word)] == bytes(64) for word in lv.tile_words_of_chunk(EMPTY_CHUNK)), "chunk %d is not empty" % EMPTY_CHUNK
        for row in lv.fg:
            row[:] = [EMPTY_CHUNK] * len(row)
        for o in w.objects.all():
            o.visible = False
        w.rings.x, w.rings.y, w.rings.state, w.rings.timer, w.rings.frame = [], [], [], [], []
        for name in ("show_bg", "show_hud", "show_bgb", "show_fgf", "show_fg", "show_objects", "show_rings", "show_silhouette"):
            setattr(self.rend, name, name not in ("show_bg", "show_hud"))
        w.camera.x, w.camera.y = self.cam
        w.anim_ticks = self.ticks
        w.darken = 0
        w.notice_time = 0
        self.props = []
        self.model = LayerModel(lv, self.ticks)
        return self

    def __exit__(self, *exc):
        lv, w = self.level, self.w
        for prop in self.props:
            if prop.alive:
                prop.delete()
        for row, saved in zip(lv.fg, self._saved["fg"]):
            row[:] = saved
        lv.fgf, lv.bgb = self._saved["fgf"], self._saved["bgb"]
        lv.layer_settings.clear()
        lv.layer_settings.update(self._saved["settings"])
        w.rings.x, w.rings.y, w.rings.state, w.rings.timer, w.rings.frame = self._saved["rings"]
        for name, value in self._saved["flags"].items():
            setattr(self.rend, name, value)
        for o, visible in self._saved["visible"]:
            o.visible = visible
        return False

    # ---- building the picture ----------------------------------------------------------------
    def put_fg(self, column, row, chunk_id):
        self.level.fg[row][column] = chunk_id

    def set_layer(self, name, rows=None, **settings):
        """Give FGF or BGB a layout (rows of chunk numbers; None keeps what it has) and change settings (enabled=True, scroll_x=0.5 ...)."""
        if rows is not None:
            setattr(self.level, name, [list(row) for row in rows])
        self.level.layer_settings[name].update(settings)
        return self.level.layer_settings[name]

    def silhouette(self, name, **settings):
        """Change the silhouette settings of "fg" or "fgf"."""
        self.level.layer_settings[name].update(settings)

    def add_prop(self, sheet, frame, x, y, high=False, flip=0, silhouette=True, rotation=0.0, pivot=(0, 0), smooth=False):
        """A plain object that only draws `frame` of `sheet` at world position (x, y).  Props are drawn in the order they were added
        (the first one furthest back)."""
        from game.objbase import GameObject
        prop = GameObject(self.w, x, y, 0, flip)
        prop.sheet, prop.frame = sheet, frame
        prop.high_priority = high
        prop.silhouette = silhouette
        prop.rotation, prop.rotation_pivot, prop.rotation_smooth = rotation, pivot, smooth
        prop.priority = 0x400 - 0x10 * len(self.props)               # a lower number is in front: later props are in front of earlier ones
        self.w.objects.add(prop)
        self.props.append(prop)
        return prop

    def set_rings(self, positions):
        w = self.w
        w.rings.x = [x for x, y in positions]
        w.rings.y = [y for x, y in positions]
        w.rings.state = [0] * len(positions)
        w.rings.timer = [0] * len(positions)
        w.rings.frame = [0] * len(positions)

    def layer_view(self, name):
        """The picture of FGF or BGB on the screen, built by the model from the documented rules (scroll factors, drift, repeat, bands):
        a (224, 400, 4) array.  Without a layout, or switched off, the layer has no picture (a see-through screen)."""
        settings, rows = self.level.layer_settings[name], getattr(self.level, name)
        if rows is None or not settings["enabled"]:
            return np.zeros((H, W, 4), np.uint8)
        plane = self.model.plane(rows)
        cam_x, cam_y = self.cam
        off_y = offset(settings["scroll_y"], settings["auto_y"], cam_y, self.ticks)
        if settings["bands"]:
            return banded_window(plane, settings, cam_x, off_y, self.ticks)
        off_x = offset(settings["scroll_x"], settings["auto_x"], cam_x, self.ticks)
        return window(plane, off_x, off_y, settings["repeat_x"], settings["repeat_y"])

    def draw(self):
        """One frame of the real renderer, as a (224, 400, 4) array (a copy: later frames do not change it)."""
        self.w.camera.x, self.w.camera.y = self.cam
        self.w.anim_ticks = self.ticks
        return array(self.rend.draw(self.w)).copy()

    @property
    def backdrop(self):
        return np.array(self.rend.palette.backdrop[:3], np.uint8)

    def blank(self):
        """The picture of nothing at all: the backdrop colour everywhere."""
        out = np.zeros((H, W, 3), np.uint8)
        out[...] = self.backdrop
        return out
