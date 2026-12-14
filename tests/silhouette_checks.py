"""Checks of the silhouette trick (game/render.py `_silhouette`, engine/sprites.py mask mode, engine/layers.py settings).

    python tests/silhouette_checks.py              (runs every check)
    python tests/silhouette_checks.py fgf          (only the checks whose name contains "fgf")

The trick: an object that is BEHIND a layer - the foreground's high-priority tiles (a sand fall) or the FGF layer - shows up on that layer
as a plain white shape, the way the Shadow Sonic object did on the Mega Drive.

Every check builds a picture with the real renderer on a `Stage` (tests/layer_model.py: the real world with nothing else on the screen)
and compares the WHOLE 400 x 224 picture, pixel by pixel, with the model's `expected()` below.  The model works out the white from the
pixels of the test sprites (numpy arrays this file made itself) and from the level's tile words - it does not use the mask mode, the
cover pictures or any blend flag of the game.  Pictures with soft edges (partial alpha) are compared with a tolerance of 2 colour levels,
the rounding of two different ways to blend.
"""
import collections
import json
import os
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import layer_model as lm  # noqa: E402
from layer_model import np  # noqa: E402  (numpy)
from PIL import Image  # noqa: E402

import fake_pygame as fp  # noqa: E402
from engine import sprites  # noqa: E402

FG_CHUNK, TALL_CHUNK, SMALL_CHUNK = 261, 88, 161          # chunks of Arid Valley: 261 has many partly see-through high-priority tiles
LOW_CHUNK = 8                                              # ... and chunk 8 has only low-priority tiles (72 of its 256 tiles have pixels)
FOLDER = tempfile.mkdtemp(prefix="silhouette_checks_")
Item = collections.namedtuple("Item", "shown high silhouette")      # a sprite on the screen: its pixels (224 x 400 x 4), in front of the tiles?, opts in?


# ------------------------------------------------------------------------------------------
# the test sprites: made from numpy arrays, so that every pixel is known
# ------------------------------------------------------------------------------------------
def blob(night=False):
    """24 x 20: an ellipse of red, blue and one yellow stripe, with a hole (night: a different hole, darker colours)."""
    a = np.zeros((20, 24, 4), np.uint8)
    for y in range(20):
        for x in range(24):
            dx, dy = (x - 11.5) / 11.5, (y - 9.5) / 9.5
            hole = (3 <= x <= 20 and 8 <= y <= 10) if night else (9 <= x <= 13 and 7 <= y <= 11)
            if dx * dx + dy * dy <= 1.0 and not hole:
                colour = (220, 40, 40) if x < 12 else (40, 60, 220)
                if y == 3:
                    colour = (250, 230, 0)
                if night:
                    colour = tuple(c // 2 for c in colour)
                a[y, x] = colour + (255,)
    return a


def soft():
    """16 x 16: green, the alpha grows from 0 on the left to 255 on the right (soft edges: partly see-through pixels)."""
    a = np.zeros((16, 16, 4), np.uint8)
    for x in range(16):
        a[:, x] = (30, 200, 60, x * 17)
    return a


def arrow():
    """14 x 10: an L - a bar along the top and a bar down the left side - that looks different when it is mirrored or flipped."""
    a = np.zeros((10, 14, 4), np.uint8)
    a[0:4, :] = (240, 140, 0, 255)
    a[:, 0:4] = (150, 0, 200, 255)
    return a


PICTURES = {"blob": (blob(), 12, 10), "soft": (soft(), 8, 8), "arrow": (arrow(), 3, 5)}
NIGHT = {"blob": blob(night=True), "soft": soft(), "arrow": arrow()}


def make_sheet():
    """The sheet of the test sprites, on disk like a real one (a day picture and a night picture), loaded by the real SpriteSheet."""
    frames, x = {}, 0
    for name, (picture, ox, oy) in PICTURES.items():
        frames[name] = {"x": x, "y": 0, "w": picture.shape[1], "h": picture.shape[0], "ox": ox, "oy": oy}
        x += picture.shape[1] + 2
    for suffix, source in (("", {k: v[0] for k, v in PICTURES.items()}), (".night", NIGHT)):
        atlas = np.zeros((24, x, 4), np.uint8)
        for name, picture in source.items():
            f = frames[name]
            atlas[0:f["h"], f["x"]:f["x"] + f["w"]] = picture
        Image.fromarray(atlas, "RGBA").save(os.path.join(FOLDER, "props%s.png" % suffix))
    path = os.path.join(FOLDER, "props.json")
    with open(path, "w") as fh:
        json.dump({"image": "props.png", "night_image": "props.night.png", "frames": frames}, fh)
    return sprites.SpriteSheet(path)


SHEET = make_sheet()


def ring_picture(frame):
    """A frame of the real ring sheet, read straight from its PNG: (array, ox, oy)."""
    base = os.path.join(HERE, "..", "assets", "objects")
    with open(os.path.join(base, "rings.json")) as fh:
        info = json.load(fh)["frames"][frame]
    atlas = np.array(Image.open(os.path.join(base, "rings.png")).convert("RGBA"))
    return atlas[info["y"]:info["y"] + info["h"], info["x"]:info["x"] + info["w"]], info["ox"], info["oy"]


# ------------------------------------------------------------------------------------------
# putting things on the stage, and the model of what the picture must be
# ------------------------------------------------------------------------------------------
def shown(st, name, x, y, flip=0, night=False):
    """The pixels of test sprite `name` on the screen when its object stands at world (x, y): the picture, mirrored around the origin when flipped."""
    picture, ox, oy = PICTURES[name]
    if night:
        picture = NIGHT[name]
    if flip & 1:
        picture, ox = picture[:, ::-1], picture.shape[1] - ox
    if flip & 2:
        picture, oy = picture[::-1], picture.shape[0] - oy
    return lm.place(picture, x - ox - st.cam[0], y - oy - st.cam[1])


def prop(st, name, x, y, high=False, flip=0, silhouette=True):
    st.add_prop(SHEET, name, x, y, high, flip, silhouette)
    return Item(shown(st, name, x, y, flip), high, silhouette)


def rings(st, positions):
    """Rings in the level at these world positions: returns their pixels on the screen (frame ring_0, the one a fresh level shows)."""
    st.set_rings(positions)
    st.w.rings.anim_frame = 0
    picture, ox, oy = ring_picture("ring_0")
    return [lm.place(picture, x - ox - st.cam[0], y - oy - st.cam[1]) for x, y in positions]


def scale_alpha(picture, opacity):
    out = picture.copy()
    out[..., 3] = (picture[..., 3].astype(np.int32) * opacity // 255).astype(np.uint8)
    return out


def strength(settings):
    """How solid the white is: the silhouette's opacity times the layer's own (the rule of engine/layers.py)."""
    return (settings["silhouette_opacity"] * settings.get("opacity", 255) + 127) // 255


def white_part(base, shape_alphas, cover, power):
    """`base` with white mixed in where a shape (the union of these alpha planes) lies over `cover` (a True / False plane), `power` solid."""
    shape = lm.union(np.zeros((lm.H, lm.W), np.uint8), *shape_alphas)
    amount = (shape * cover.astype(np.int32) * power + 127) // 255
    return lm.white_over(base, amount)


def expected(st, items=(), ring_pictures=(), silhouettes=True):
    """The picture the game must make, worked out from the documented draw order (game/render.py) and the data - no drawing code of the game.

    items: the sprites, back to front (Item: pixels, in front of the high-priority tiles?, takes part in the trick?).  `silhouettes` False
    is the switch of the debug screen (key 8)."""
    s = st.level.layer_settings
    cam_x, cam_y = st.cam
    fg_low = lm.window(st.model.plane(st.level.fg, False), cam_x, cam_y)
    fg_high = lm.window(st.model.plane(st.level.fg, True), cam_x, cam_y)
    fgf = st.layer_view("fgf")
    fgf_seen = scale_alpha(fgf, s["fgf"]["opacity"])                     # (a layer with an opacity below 255 is see-through)
    over_objects = s["fgf"]["over_objects"]
    behind, front = [i for i in items if not i.high], [i for i in items if i.high]
    img = lm.over(st.blank(), fg_low)
    if not over_objects:
        img = lm.over(img, fgf_seen)
    for item in behind:
        img = lm.over(img, item.shown)
    for picture in ring_pictures:
        img = lm.over(img, picture)
    img = lm.over(img, fg_high)
    if silhouettes and s["fg"]["silhouette"]:        # the objects that were drawn before the high-priority tiles show up on them
        img = white_part(img, [i.shown[..., 3] for i in behind if i.silhouette] + [p[..., 3] for p in ring_pictures],
                         fg_high[..., 3] > 0, strength(s["fg"]))
    for item in front:
        img = lm.over(img, item.shown)
    if over_objects:
        img = lm.over(img, fgf_seen)
        if silhouettes and s["fgf"]["silhouette"]:   # everything is behind FGF, whether it is a high-priority object or not
            img = white_part(img, [i.shown[..., 3] for i in items if i.silhouette] + [p[..., 3] for p in ring_pictures],
                             fgf[..., 3] > 0, strength(s["fgf"]))
    return img


def same(got, want, what, tolerance=0):
    count, biggest = lm.differences(got, want)
    if count == 0 or biggest <= tolerance:
        return count
    ys, xs = np.nonzero(np.abs(got[..., :3].astype(np.int32) - want[..., :3].astype(np.int32)).max(axis=2) > tolerance)
    raise AssertionError("%s: %d pixels differ (by up to %d), the first at x=%d y=%d: game %s, model %s"
                         % (what, count, biggest, xs[0], ys[0], tuple(got[ys[0], xs[0], :3]), tuple(want[ys[0], xs[0], :3])))


def white_pixels(picture):
    return (picture[..., :3] == 255).all(axis=2)


def layout_scene(st):
    """Foreground chunks with high-priority tiles at the top of the screen: 261 (x 128-255) has them in its lower half, 88 and 161 beside it."""
    st.put_fg(0, 0, SMALL_CHUNK)
    st.put_fg(1, 0, FG_CHUNK)
    st.put_fg(2, 0, TALL_CHUNK)


# ------------------------------------------------------------------------------------------
# the checks
# ------------------------------------------------------------------------------------------
def check_an_object_behind_the_high_tiles_shows_up_white():
    print("== an object behind high-priority foreground tiles is drawn white on them (and only where the tiles are)")
    with lm.Stage() as st:
        layout_scene(st)
        items = [prop(st, "blob", 150, 100), prop(st, "arrow", 218, 112), prop(st, "blob", 270, 112)]
        on = st.draw()
        want = expected(st, items)
        same(on, want, "with the trick")
        st.silhouette("fg", silhouette=False)
        off = st.draw()
        same(off, expected(st, items), "without the trick")
        changed = (on[..., :3] != off[..., :3]).any(axis=2)
        hidden = np.zeros(changed.shape, bool)
        for item in items:
            hidden |= item.shown[..., 3] > 0
        print("  %d pixels turned white; the objects cover %d pixels of the picture" % (changed.sum(), hidden.sum()))
        assert changed.sum() > 50, "the scene has to hide something behind the tiles, or it proves nothing"
        assert white_pixels(on)[changed].all(), "every pixel the trick changes is pure white"
        assert not (changed & ~hidden).any(), "white only where an object is"
        high_tiles = lm.window(st.model.plane(st.level.fg, True), 0, 0)[..., 3] > 0
        assert not (changed & ~high_tiles).any(), "white only on pixels of high-priority tiles"
        assert white_pixels(on)[hidden & high_tiles].all(), "every pixel that is both an object and a tile is white"
        assert (hidden & ~high_tiles).sum() > 0, "...and part of the objects is NOT behind a tile: it must look as before"
        assert np.array_equal(on[~(hidden & high_tiles)], off[~(hidden & high_tiles)]), "every other pixel of the picture is as before"


def check_off_means_hidden_and_free():
    print("== switched off: the object is simply hidden, and nothing extra is drawn or even looked at")
    calls = []
    real = sprites.set_mask_mode
    sprites.set_mask_mode = lambda on: (calls.append(on), real(on))[1]
    try:
        with lm.Stage() as st:
            layout_scene(st)
            items = [prop(st, "blob", 150, 100)]
            st.silhouette("fg", silhouette=False)
            same(st.draw(), expected(st, items), "silhouette False")
            assert calls == [], "the setting is off: no object may be drawn a second time (%r)" % (calls,)
            st.silhouette("fg", silhouette=True, silhouette_opacity=0)
            same(st.draw(), expected(st, items), "silhouette_opacity 0")
            assert calls == [], "opacity 0 is the same as off: %r" % (calls,)
            st.silhouette("fg", silhouette_opacity=255)
            st.rend.show_silhouette = False
            same(st.draw(), expected(st, items, silhouettes=False), "debug switch (key 8) off")
            assert calls == [], "the debug switch is off: %r" % (calls,)
            st.rend.show_silhouette = True
            st.draw()
            assert calls == [True, False], "on: the objects are drawn once more in mask mode, and the mode is turned off again: %r" % (calls,)
    finally:
        sprites.set_mask_mode = real
    print("  off / opacity 0 / key 8: no second drawing; on: exactly one")


def check_nothing_to_cover_costs_nothing():
    print("== no high-priority tile in sight (and no FGF): the objects are not drawn a second time")
    calls = []
    real = sprites.set_mask_mode
    sprites.set_mask_mode = lambda on: (calls.append(on), real(on))[1]
    try:
        with lm.Stage() as st:
            st.put_fg(0, 0, LOW_CHUNK)
            st.put_fg(5, 5, FG_CHUNK)                 # (a chunk with high tiles, but far off the screen)
            items = [prop(st, "blob", 40, 40)]
            same(st.draw(), expected(st, items), "plain picture")
            assert calls == [], "nothing is covered: no mask drawing (%r)" % (calls,)
            st.set_layer("fgf", [[LOW_CHUNK]], enabled=False)
            st.draw()
            assert calls == [], "FGF is off: %r" % (calls,)
            st.set_layer("fgf", [[LOW_CHUNK]], enabled=True)
            st.cam = (900, 900)                       # ... FGF is on but the screen is outside its picture
            st.draw()
            assert calls == [], "FGF is on but nothing of it is on the screen: %r" % (calls,)
            st.cam = (0, 0)
            same(st.draw(), expected(st, items), "FGF in sight")
            assert calls == [True, False], "FGF is in sight now: one mask pass for FGF (none for FG): %r" % (calls,)
    finally:
        sprites.set_mask_mode = real


def check_a_high_priority_object_is_in_front_of_the_tiles():
    print("== a high-priority object is in front of the high-priority tiles: no white from them (the dying Sonic)")
    with lm.Stage() as st:
        layout_scene(st)
        items = [prop(st, "blob", 150, 100), prop(st, "arrow", 160, 106, high=True), prop(st, "blob", 270, 112, high=True),
                 prop(st, "soft", 200, 112, high=True)]          # (soft edges: a white shape drawn under them would show through)
        got = st.draw()
        same(got, expected(st, items), "low and high objects together", tolerance=2)
        st.silhouette("fg", silhouette=False)
        off = st.draw()
        changed = (got[..., :3] != off[..., :3]).any(axis=2)
        for number in (1, 2, 3):
            assert not (changed & (items[number].shown[..., 3] > 0)).any(), "no white on the pixels of high-priority object %d: it is drawn after the white" % number
        high_tiles = lm.window(st.model.plane(st.level.fg, True), 0, 0)[..., 3] > 0
        assert (items[3].shown[..., 3] > 0)[high_tiles].sum() > 10, "the soft object has to be over some high-priority tiles"
        assert changed.sum() > 0


def check_an_object_without_art_adds_nothing():
    print("== an object that has no art (it shows a magenta debug box) adds nothing to the white figures")
    from game.objbase import GameObject
    with lm.Stage() as st:
        layout_scene(st)
        box = GameObject(st.w, 190, 108)
        box.width = box.height = 12
        st.w.objects.add(box)
        st.props.append(box)
        on = st.draw()
        st.silhouette("fg", silhouette=False)
        off = st.draw()
        assert np.array_equal(on, off), "the magenta box is not part of the shape of an object: nothing is added"
        outline = np.zeros((lm.H, lm.W), bool)
        outline[96, 178:202] = outline[119, 178:202] = True
        outline[96:120, 178] = outline[96:120, 201] = True
        high_tiles = lm.window(st.model.plane(st.level.fg, True), 0, 0)[..., 3] > 0
        assert (outline & high_tiles).sum() > 3, "part of the box is behind the tiles - the check needs that"
        magenta = (off[..., 0] == 255) & (off[..., 1] == 0) & (off[..., 2] == 255)
        assert 0 < magenta.sum() < outline.sum(), "the box is drawn in the normal way, but the tiles hide a part of it"


def check_flips_and_turns_follow_the_picture():
    print("== mirrored, flipped and turned objects: the white shape is the shape that is on the screen")
    cases = [(0, 0.0, False), (1, 0.0, False), (2, 0.0, False), (3, 0.0, False),
             (0, 90.0, False), (1, 37.0, False), (2, 200.0, False), (0, 45.0, True), (3, 10.0, True)]
    for flip, angle, smooth in cases:
        with lm.Stage() as st:
            layout_scene(st)
            st.add_prop(SHEET, "arrow", 190, 108, False, flip, True, angle, (2, 1), smooth)
            on = st.draw()
            st.silhouette("fg", silhouette=False)
            off = st.draw()
            # what the turned picture looks like where it is: the object drawn alone, on a see-through screen
            alone = fp.Surface((lm.W, lm.H), fp.SRCALPHA)
            SHEET.draw(alone, "arrow", 190 - st.cam[0], 108 - st.cam[1], bool(flip & 1), bool(flip & 2), angle, (2, 1), smooth)
            alpha = lm.array(alone)[..., 3]
            high = lm.window(st.model.plane(st.level.fg, True), 0, 0)[..., 3] > 0
            want = lm.white_over(off, np.where(high, alpha, 0))
            same(on, want, "flip %d angle %s smooth %s" % (flip, angle, smooth), tolerance=2 if smooth else 0)
            assert ((alpha > 0) & high).sum() > 0, "the case has to put some of the object behind a tile (flip %d angle %s)" % (flip, angle)
    print("  %d combinations of flip, angle, pivot and smoothing" % len(cases))


def check_rings_behind_the_tiles_too():
    print("== rings behind high-priority tiles show up white as well")
    with lm.Stage() as st:
        layout_scene(st)
        pics = rings(st, [(150, 100), (196, 112), (205, 120), (280, 100)])
        items = [prop(st, "blob", 230, 104)]
        got = st.draw()
        same(got, expected(st, items, pics), "rings and an object")
        st.rend.show_rings = False
        same(st.draw(), expected(st, items), "rings switched off in the debug screen")
        st.rend.show_rings = True
        st.rend.show_objects = False
        same(st.draw(), expected(st, [], pics), "objects switched off: the rings still show up")


def check_an_object_can_opt_out():
    print("== an object with silhouette = False is hidden like before, the others still show up white")
    with lm.Stage() as st:
        layout_scene(st)
        items = [prop(st, "blob", 150, 100, silhouette=False), prop(st, "arrow", 190, 108), prop(st, "blob", 270, 112, silhouette=False)]
        got = st.draw()
        same(got, expected(st, items), "one opts in, two opt out")
        st.silhouette("fg", silhouette=False)
        off = st.draw()
        changed = (got[..., :3] != off[..., :3]).any(axis=2)
        assert changed.sum() > 0 and not (changed & ((items[0].shown[..., 3] > 0) | (items[2].shown[..., 3] > 0))).any()


def check_overlapping_objects():
    print("== objects drawn over each other: the white shape is the union of their shapes")
    with lm.Stage() as st:
        layout_scene(st)
        items = [prop(st, "blob", 160, 104), prop(st, "arrow", 168, 108), prop(st, "soft", 176, 108)]
        same(st.draw(), expected(st, items), "three objects over each other", tolerance=2)


def check_soft_edges():
    print("== a picture with soft edges (partly see-through pixels) gets a soft white shape")
    with lm.Stage() as st:
        layout_scene(st)
        items = [prop(st, "soft", 196, 112), prop(st, "soft", 240, 104, flip=1)]
        got = st.draw()
        same(got, expected(st, items), "soft pictures", tolerance=2)
        st.silhouette("fg", silhouette=False)
        off = st.draw()
        high = lm.window(st.model.plane(st.level.fg, True), 0, 0)[..., 3] > 0
        partly = high & (items[0].shown[..., 3] > 0) & (items[0].shown[..., 3] < 255)
        assert partly.sum() > 10, "the check needs partly see-through pixels on the tiles (%d)" % partly.sum()
        changed = (got[..., :3] != off[..., :3]).any(axis=2)
        assert (changed & partly).sum() > 5 and not (white_pixels(got) & partly & ~white_pixels(off) & (items[0].shown[..., 3] < 200)).any(), \
            "partly see-through pixels get a partly white mix, not pure white"


def check_the_opacity_settings():
    print("== silhouette_opacity: how solid the white is; a see-through layer prints a see-through white")
    with lm.Stage() as st:
        layout_scene(st)
        items = [prop(st, "blob", 150, 100), prop(st, "arrow", 218, 112)]
        for value in (1, 64, 128, 200, 254, 255):
            st.silhouette("fg", silhouette_opacity=value)
            same(st.draw(), expected(st, items), "FG silhouette_opacity %d" % value, tolerance=2)
        st.silhouette("fg", silhouette_opacity=255)
        st.set_layer("fgf", [[FG_CHUNK, TALL_CHUNK, SMALL_CHUNK]], enabled=True, scroll_x=1.0, scroll_y=1.0)
        for layer_opacity, value in ((255, 255), (255, 100), (128, 255), (128, 128), (60, 200), (1, 255)):
            st.silhouette("fgf", opacity=layer_opacity, silhouette_opacity=value)
            same(st.draw(), expected(st, items), "FGF opacity %d silhouette_opacity %d" % (layer_opacity, value), tolerance=3)
        st.silhouette("fgf", opacity=0, silhouette_opacity=255)
        same(st.draw(), expected(st, items), "an invisible FGF prints nothing", tolerance=2)


def check_fgf_covers_everything_behind_it():
    print("== FGF over the objects: every object (also the high-priority ones) shows up white where FGF has a pixel")
    with lm.Stage() as st:
        layout_scene(st)
        st.set_layer("fgf", [[SMALL_CHUNK, FG_CHUNK, TALL_CHUNK, 0], [FG_CHUNK, 0, 0, SMALL_CHUNK]], enabled=True, scroll_x=1.0, scroll_y=1.0)
        items = [prop(st, "blob", 40, 110), prop(st, "arrow", 150, 100, high=True), prop(st, "blob", 300, 60), prop(st, "arrow", 60, 150, high=True)]
        pics = rings(st, [(30, 125), (180, 90)])
        got = st.draw()
        same(got, expected(st, items, pics), "FGF over objects")
        st.silhouette("fgf", silhouette=False)
        off = st.draw()
        same(off, expected(st, items, pics), "FGF over objects, trick off for FGF")
        changed = (got[..., :3] != off[..., :3]).any(axis=2)
        cover = st.layer_view("fgf")[..., 3] > 0
        assert changed.sum() > 100 and not (changed & ~cover).any(), "white only where FGF has pixels"
        assert white_pixels(got)[changed].all()
        high_item = items[1].shown[..., 3] > 0
        assert (changed & high_item).any(), "the high-priority object is behind FGF too: it turns white there"
        st.silhouette("fgf", silhouette=True)
        st.silhouette("fg", silhouette=False)
        same(st.draw(), expected(st, items, pics), "FG trick off, FGF trick on")
        st.silhouette("fg", silhouette=True)
        st.rend.show_fgf = False                       # (key 7 of the debug screen hides the layer, and its white figures with it)
        got = st.draw()
        st.silhouette("fgf", enabled=False)
        want = expected(st, items, pics)
        st.silhouette("fgf", enabled=True)
        same(got, want, "FGF hidden with key 7")
        st.rend.show_fgf = True


def check_fgf_behind_the_objects_does_nothing():
    print("== FGF behind the objects (over_objects False): the objects are in front of it, so there is nothing to show")
    calls = []
    real = sprites.set_mask_mode
    sprites.set_mask_mode = lambda on: (calls.append(on), real(on))[1]
    try:
        with lm.Stage() as st:
            st.put_fg(0, 0, LOW_CHUNK)
            st.set_layer("fgf", [[LOW_CHUNK, FG_CHUNK, TALL_CHUNK]], enabled=True, over_objects=False)
            items = [prop(st, "blob", 40, 100), prop(st, "arrow", 190, 108, high=True), prop(st, "blob", 150, 100)]
            same(st.draw(), expected(st, items), "FGF behind objects")
            assert calls == [], "FGF is behind the objects and the foreground has no high tile in sight: no mask drawing (%r)" % (calls,)
            st.put_fg(1, 0, FG_CHUNK)                 # a foreground with high tiles on the screen: its own trick still works
            same(st.draw(), expected(st, items), "FGF behind objects, foreground with high tiles")
            assert calls == [True, False], "only the foreground's pass: %r" % (calls,)
    finally:
        sprites.set_mask_mode = real


def check_both_layers_together():
    print("== a high-priority tile AND FGF over the same object: the white of the tile is covered by FGF, which prints its own")
    with lm.Stage() as st:
        layout_scene(st)
        st.set_layer("fgf", [[0, FG_CHUNK, 0]], enabled=True, scroll_x=1.0, scroll_y=1.0, opacity=255)
        st.silhouette("fgf", silhouette_opacity=120)
        items = [prop(st, "blob", 150, 100), prop(st, "blob", 250, 80)]
        same(st.draw(), expected(st, items), "both layers", tolerance=2)
        st.silhouette("fg", silhouette_opacity=90)
        same(st.draw(), expected(st, items), "both layers, different opacities", tolerance=2)


def check_the_sheet_picture_follows_the_theme():
    print("== at night the white shape is the shape of the NIGHT picture")
    with lm.Stage() as st:
        assert st.level.night_palette is not None, "the level has a night palette"
        layout_scene(st)
        st.add_prop(SHEET, "blob", 150, 100)
        night_item = Item(shown(st, "blob", 150, 100, night=True), False, True)
        day_item = Item(shown(st, "blob", 150, 100), False, True)
        assert not np.array_equal(day_item.shown[..., 3], night_item.shown[..., 3]), "the two pictures have different shapes"
        st.w.night = True
        try:
            got = st.draw()
            assert sprites.THEME == "night"
            st.model = lm.LayerModel(st.level, st.ticks, st.level.night_palette)       # (the tiles have their night colours too)
            same(got, expected(st, [night_item]), "night picture")
        finally:
            st.w.night = False
            st.model = lm.LayerModel(st.level, st.ticks)
        same(st.draw(), expected(st, [day_item]), "and back to day")
        assert sprites.THEME == "day"


def check_the_real_sand_fall():
    print("== the real animated sand fall of Arid Valley (chunks 81, 82, 84), at several moments of its animation")
    seen = []
    for ticks in (0, 4, 9, 37, 100):
        with lm.Stage(ticks=ticks) as st:
            for column, chunk in enumerate((81, 82, 84)):
                st.put_fg(column, 0, chunk)
            items = [prop(st, "blob", 50, 60), prop(st, "arrow", 190, 100), prop(st, "blob", 330, 90)]
            got = st.draw()
            same(got, expected(st, items), "sand fall at tick %d" % ticks)
            st.silhouette("fg", silhouette=False)
            off = st.draw()
            assert ((got[..., :3] != off[..., :3]).any(axis=2)).sum() > 30, "tick %d: the sand has to hide something" % ticks
            seen.append(off[..., :3].tobytes())
    assert len(set(seen)) > 1, "the sand really moves between these moments (otherwise this check proves little)"
    print("  5 moments, %d different pictures of the sand: the white shape is right in each" % len(set(seen)))


def check_a_crash_inside_an_object_does_not_leave_the_mask_on():
    print("== if an object's draw() crashes in the middle of the trick, the game does not stay in mask mode")
    from game.objbase import GameObject
    with lm.Stage() as st:
        layout_scene(st)
        prop(st, "blob", 150, 100)

        class Bomb(GameObject):
            def draw(self, surface, cam_x, cam_y):
                if sprites.MASK_MODE:
                    raise RuntimeError("boom")
        bomb = Bomb(st.w, 160, 100)
        st.w.objects.add(bomb)
        st.props.append(bomb)
        try:
            st.draw()
            raise AssertionError("the crash should have come through")
        except RuntimeError:
            pass
        assert sprites.MASK_MODE is False, "mask mode must be turned off even when an object crashes"


def check_the_white_picture_is_the_alpha_of_the_picture():
    print("== get_white(): the same pixels as the picture, every colour white - for all sheets, all frames, all flips")
    import glob
    sheets = 0
    for path in sorted(glob.glob(os.path.join(HERE, "..", "assets", "objects", "*.json")) + glob.glob(os.path.join(HERE, "..", "assets", "sonic", "*.json"))):
        try:
            with open(path) as fh:
                doc = json.load(fh)
            if "frames" not in doc or "image" not in doc:
                continue
        except ValueError:
            continue
        sheet = sprites.SpriteSheet(path)
        sheets += 1
        for theme in ("day", "night"):
            sprites.set_theme(theme)
            for name in sheet.names():
                for fx in (False, True):
                    for fy in (False, True):
                        picture, ox, oy = sheet.get(name, fx, fy)
                        white, wx, wy = sheet.get_white(name, fx, fy)
                        a, b = lm.array(picture), lm.array(white)
                        assert (wx, wy) == (ox, oy) and a.shape == b.shape, (path, name)
                        assert np.array_equal(a[..., 3], b[..., 3]), "%s %s: the white picture has another shape" % (os.path.basename(path), name)
                        assert (b[a[..., 3] > 0][:, :3] == 255).all(), "%s %s: not all white" % (os.path.basename(path), name)
    sprites.set_theme("day")
    print("  %d sheets" % sheets)


def check_the_mask_draws_with_the_rotation_cache_apart():
    print("== a turned object draws the same shape in mask mode as normally, and the two pictures never get mixed in the cache")
    sprites.set_theme("day")
    for smooth in (False, True):
        normal, white = fp.Surface((60, 60), fp.SRCALPHA), fp.Surface((60, 60), fp.SRCALPHA)
        SHEET.draw(normal, "arrow", 30, 30, False, False, 33.0, (0, 0), smooth)
        sprites.set_mask_mode(True)
        try:
            SHEET.draw(white, "arrow", 30, 30, False, False, 33.0, (0, 0), smooth)
        finally:
            sprites.set_mask_mode(False)
        again = fp.Surface((60, 60), fp.SRCALPHA)
        SHEET.draw(again, "arrow", 30, 30, False, False, 33.0, (0, 0), smooth)
        a, b, c = lm.array(normal), lm.array(white), lm.array(again)
        assert np.array_equal(a[..., 3], b[..., 3]) and (b[b[..., 3] > 0][:, :3] == 255).all()
        assert np.array_equal(a, c), "drawing white must not change what a normal draw makes afterwards (smooth=%s)" % smooth
        assert not (a[a[..., 3] > 0][:, :3] == 255).all(), "the normal picture is not white"


def check_layer_settings_for_the_trick():
    print("== the silhouette settings: defaults, checking, per layer")
    from engine import layers
    s = layers.fresh("fgf")
    assert s["silhouette"] is True and s["silhouette_opacity"] == 255
    assert layers.fresh("fg") == {"silhouette": True, "silhouette_opacity": 255}
    got, problems = layers.clean_level({"fg": {"silhouette": False, "silhouette_opacity": 100}, "fgf": {"silhouette_opacity": 0}}, "test")
    assert not problems and got["fg"] == {"silhouette": False, "silhouette_opacity": 100} and got["fgf"]["silhouette_opacity"] == 0
    for bad in ({"fg": {"silhouette": 1}}, {"fg": {"silhouette_opacity": 256}}, {"fg": {"silhouette_opacity": -1}}, {"fg": {"silhouette_opacity": 12.5}},
                {"fg": {"silhouette_opacity": True}}, {"fg": {"enabled": True}}, {"fg": {"scroll_x": 1}}, {"fgf": {"silhouette": "yes"}}, {"bgb": {"silhouette": True}}):
        got, problems = layers.clean_level(bad, "test")
        assert len(problems) == 1, (bad, problems)
        assert got["fg"] == {"silhouette": True, "silhouette_opacity": 255} and got["fgf"]["silhouette"] is True, "a bad value keeps the default: %r" % (bad,)
    # BGB is behind everything: it has no such setting
    assert "silhouette" not in layers.fresh("bgb")


def check_default_settings_of_the_real_level_are_on():
    print("== the shipped level has the trick on for FG and for FGF unless you switch it off")
    with lm.Stage() as st:
        s = st.level.layer_settings
        assert s["fg"]["silhouette"] is True and s["fgf"]["silhouette"] is True


if __name__ == "__main__":
    import traceback
    only = sys.argv[1] if len(sys.argv) > 1 else ""
    failed, count = [], 0
    for name, fn in sorted(globals().items(), key=lambda kv: kv[1].__code__.co_firstlineno if callable(kv[1]) and hasattr(kv[1], "__code__") else 0):
        if name.startswith("check_") and only in name:
            count += 1
            try:
                fn()
            except Exception:
                traceback.print_exc()
                failed.append(name)
    print("\n%d checks run, %d failed%s" % (count, len(failed), (": " + ", ".join(failed)) if failed else ""))
    sys.exit(1 if failed else 0)
