"""Checks of the scroll bands of FGF and BGB (engine/layers.py `bands`, `band_spans`; game/render.py; engine/graphics.py `draw_layer`).

    python tests/band_checks.py              (runs every check)
    python tests/band_checks.py random       (only the checks whose name contains "random")

A layer with bands is cut into horizontal strips from the top; every strip moves sideways with a speed of its own (the way the background
scrolls in strips).  The checks compare the pictures of the real renderer, whole 400 x 224 pictures pixel by pixel, with tests/layer_model.py,
which builds the same pictures line by line from the rule in the documentation - it shares no drawing code with the game.
"""
import copy
import json
import os
import random
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import layer_model as lm  # noqa: E402
from layer_model import np  # noqa: E402  (numpy)

import fake_pygame as fp  # noqa: E402
from engine import layers  # noqa: E402

# chunks of Arid Valley that have only low-priority tiles and look different from each other
GRID = [[1, 2, 3, 4, 5, 6], [7, 8, 9, 10, 11, 12], [13, 14, 15, 16, 17, 18]]       # 768 x 384 pixels
WIDTH, HEIGHT = 768, 384


def plain_picture(st, name):
    """What the screen must show with only layer `name` on it: its picture over the backdrop colour."""
    return lm.over(st.blank(), st.layer_view(name))


def same(got, want, what, tolerance=0):
    count, biggest = lm.differences(got, want)
    if count and biggest > tolerance:
        ys, xs = np.nonzero(np.abs(got[..., :3].astype(np.int32) - want[..., :3].astype(np.int32)).max(axis=2) > tolerance)
        raise AssertionError("%s: %d pixels differ, the first at x=%d y=%d: game %s, model %s"
                             % (what, count, xs[0], ys[0], tuple(got[ys[0], xs[0], :3]), tuple(want[ys[0], xs[0], :3])))


# ------------------------------------------------------------------------------------------
# the numbers: band_spans
# ------------------------------------------------------------------------------------------
def check_band_spans_hand_worked_examples():
    print("== band_spans: examples worked out by hand")
    spans = layers.band_spans
    assert spans([{"height": 64, "scroll_x": 0.5}, {"height": 32}], 200, 1.0, 0.0, 100, 0) == [(0, 64, 50), (64, 96, 100), (96, 200, 100)]
    assert spans([], 200, 1.0, 0.0, 100, 0) == [(0, 200, 100)], "no bands: one span with the layer's own speed"
    assert spans([{"height": 300}], 200, 1.0, 0.0, 10, 0) == [(0, 200, 10)], "a band that sticks out is cut off, nothing is left below it"
    assert spans([{"height": 100}, {"height": 100}], 200, 1.0, 0.0, 10, 0) == [(0, 100, 10), (100, 200, 10)], "bands that fill the layer leave nothing"
    assert spans([{"height": 100}, {"height": 100}, {"height": 50}], 200, 1.0, 0.0, 10, 0) == [(0, 100, 10), (100, 200, 10)], "bands past the end are dropped"
    assert spans([{"height": 10, "auto_x": 0.5}], 20, 0.0, 0.0, 999, 7) == [(0, 10, 3), (10, 20, 0)], "drift: floor(0.5 * 7) = 3; the rest stands still"
    assert spans([{"height": 5, "scroll_x": -0.5}], 10, 1.0, 0.0, 3, 0) == [(0, 5, -2), (5, 10, 3)], "floor(-1.5) = -2"
    assert spans([{"height": 5}], 10, 0.25, 1.0, 40, 3) == [(0, 5, 13), (5, 10, 13)], "a band without speeds of its own moves like the layer"
    assert spans([{"height": 5, "scroll_x": 0}], 10, 1.0, 2.0, 40, 3) == [(0, 5, 6), (5, 10, 46)], "scroll_x 0 but the layer's drift stays (auto_x is its own setting)"
    assert spans([{"height": 5, "scroll_x": 0, "auto_x": 0}], 10, 1.0, 2.0, 40, 3) == [(0, 5, 0), (5, 10, 46)], "scroll_x 0 and auto_x 0: it stands still"
    assert spans([{"height": 1}] * 4, 4, 1.0, 0.0, 9, 0) == [(0, 1, 9), (1, 2, 9), (2, 3, 9), (3, 4, 9)], "one-line bands"
    # a band edge in the middle of a line cannot happen: the spans are whole lines and touch each other
    got = spans([{"height": 7, "scroll_x": 0.3}, {"height": 9, "scroll_x": 0.6}, {"height": 3}], 40, 1.0, 0.0, 77, 0)
    assert [(a, b) for a, b, _ in got] == [(0, 7), (7, 16), (16, 19), (19, 40)] and [o for _, _, o in got] == [23, 46, 77, 77], got


def check_spans_cover_every_line_once():
    print("== band_spans: always every line of the layer exactly once, in order, for 500 random band lists")
    rng = random.Random(7)
    for _ in range(500):
        height = rng.randint(1, 600)
        bands = [{"height": rng.randint(1, 200)} for _ in range(rng.randint(0, 8))]
        spans = layers.band_spans(bands, height, rng.choice((0, 0.5, 1, -1)), rng.choice((0, 0.5)), rng.randint(0, 5000), rng.randint(0, 999))
        assert spans[0][0] == 0 and spans[-1][1] == height, (bands, height, spans)
        assert all(spans[i][1] == spans[i + 1][0] for i in range(len(spans) - 1)), (bands, height, spans)
        assert all(top < bottom for top, bottom, _ in spans), (bands, height, spans)


# ------------------------------------------------------------------------------------------
# the pictures
# ------------------------------------------------------------------------------------------
def band_scene(st, name="fgf", **settings):
    st.set_layer(name, GRID, enabled=True, **settings)
    if name == "bgb":
        st.rend.show_bg = False


def check_bands_match_the_model_random():
    print("== FGF and BGB with random bands, cameras, speeds and repeat settings: 120 pictures against the model")
    rng = random.Random(2024)
    speeds = (-1.5, -0.5, 0, 0.25, 0.5, 1, 1.5, 2)
    drifts = (0, 0, 0.25, -0.5, 1.0)
    for number in range(120):
        name = rng.choice(("fgf", "bgb"))
        bands = []
        for _ in range(rng.randint(1, 7)):
            band = {"height": rng.choice((1, 2, 5, 17, 31, 64, 100, 127, 128, 129, 200, rng.randint(1, 400)))}
            if rng.random() < 0.8:
                band["scroll_x"] = rng.choice(speeds)
            if rng.random() < 0.4:
                band["auto_x"] = rng.choice(drifts)
            bands.append(band)
        cam = (rng.randint(0, 900), rng.randint(0, 600))
        ticks = rng.randint(0, 2000)
        with lm.Stage(cam=cam, ticks=ticks) as st:
            settings = dict(scroll_x=rng.choice(speeds), scroll_y=rng.choice(speeds), auto_x=rng.choice(drifts), auto_y=rng.choice(drifts),
                            repeat_x=rng.random() < 0.5, repeat_y=rng.random() < 0.5, bands=bands)
            band_scene(st, name, **settings)
            got = st.draw()
            want = plain_picture(st, name)
            if (got[..., :3] == st.blank()).all():
                continue                                    # (a camera that looks at nothing: legal, but it proves nothing; counted below)
            same(got, want, "picture %d: %s cam=%s ticks=%d %r" % (number, name, cam, ticks, settings))
            seen = getattr(check_bands_match_the_model_random, "seen", 0)
            check_bands_match_the_model_random.seen = seen + 1
    seen = check_bands_match_the_model_random.seen
    assert seen >= 70, "most of the random cameras have to see something (%d of 120 did)" % seen
    print("  %d of the 120 pictures showed part of the layer, all identical to the model" % seen)


def check_bands_edge_cases_against_the_model():
    print("== bands whose edges meet chunk borders and the edges of the screen")
    cases = [
        [{"height": 1, "scroll_x": 0.5}, {"height": 127, "scroll_x": 2}, {"height": 1, "scroll_x": 0}, {"height": 129, "scroll_x": -1}],
        [{"height": 128, "scroll_x": 0.5}, {"height": 128, "scroll_x": 1.5}, {"height": 128}],
        [{"height": 224, "scroll_x": 0.5}],
        [{"height": 223, "scroll_x": 0.5}, {"height": 1, "scroll_x": 2}],
        [{"height": 1, "scroll_x": 2}] * 6,
        [{"height": 10000, "scroll_x": 0.5}],
        [{"height": 383, "scroll_x": 2}, {"height": 1, "scroll_x": 0}],
    ]
    for bands in cases:
        for cam in ((0, 0), (37, 91), (300, 130), (500, 200)):
            for repeat in ((False, False), (True, False), (False, True), (True, True)):
                with lm.Stage(cam=cam, ticks=11) as st:
                    band_scene(st, "fgf", bands=bands, repeat_x=repeat[0], repeat_y=repeat[1])
                    same(st.draw(), plain_picture(st, "fgf"), "bands=%r cam=%s repeat=%s" % (bands, cam, repeat))
    print("  %d band lists x 4 cameras x 4 repeat settings" % len(cases))


def check_one_band_at_the_layers_own_speed_is_no_bands():
    print("== bands that move at the layer's own speed give exactly the picture of a layer without bands")
    rng = random.Random(5)
    for _ in range(40):
        cam, ticks = (rng.randint(0, 800), rng.randint(0, 500)), rng.randint(0, 300)
        speed = dict(scroll_x=rng.choice((0.25, 0.5, 1.0, 2.0, -1.0)), auto_x=rng.choice((0, 0.5, -0.25)), scroll_y=rng.choice((0.5, 1.0)),
                     repeat_x=rng.random() < 0.5, repeat_y=rng.random() < 0.5)
        with lm.Stage(cam=cam, ticks=ticks) as st:
            band_scene(st, "fgf", **speed)
            plain = st.draw()
            heights = [rng.randint(1, 250) for _ in range(rng.randint(1, 4))]
            st.set_layer("fgf", bands=[{"height": h} for h in heights])
            assert np.array_equal(st.draw(), plain), "bands without speeds of their own (%r) change the picture (%r)" % (heights, speed)
            st.set_layer("fgf", bands=[{"height": h, "scroll_x": speed["scroll_x"], "auto_x": speed["auto_x"]} for h in heights])
            assert np.array_equal(st.draw(), plain), "bands that repeat the layer's speed (%r) change the picture (%r)" % (heights, speed)
            st.set_layer("fgf", bands=[])
            assert np.array_equal(st.draw(), plain)


def check_a_band_that_does_not_scroll_stands_still():
    print("== a band with scroll_x = 0 and auto_x = 0 stays put on the screen when the camera moves; the rest of the layer moves")
    pictures = []
    for cam_x in (0, 13, 40, 99):
        with lm.Stage(cam=(cam_x, 0), ticks=50) as st:
            band_scene(st, "fgf", scroll_x=1.0, auto_x=0.0, bands=[{"height": 60, "scroll_x": 1.0}, {"height": 40, "scroll_x": 0, "auto_x": 0}, {"height": 50, "scroll_x": 0.5}])
            pictures.append(st.draw())
    still = [p[60:100] for p in pictures]
    assert all(np.array_equal(still[0], p) for p in still), "lines 60-99 are the same at every camera position"
    assert not np.array_equal(pictures[0][0:60], pictures[1][0:60]) and not np.array_equal(pictures[0][100:150], pictures[1][100:150])
    # ... and a band with a drift moves by itself while the camera stands still
    moved = []
    for ticks in (0, 8, 16):
        with lm.Stage(cam=(0, 0), ticks=ticks) as st:
            band_scene(st, "fgf", scroll_x=1.0, bands=[{"height": 100, "scroll_x": 0, "auto_x": 0.5}])
            moved.append(st.draw())
    assert not np.array_equal(moved[0][0:100], moved[1][0:100]) and np.array_equal(moved[0][100:], moved[1][100:]), "the drifting band moves, the layer below it does not"


def check_bands_and_repeat_y():
    print("== with repeat_y the whole cut picture repeats up and down, bands included; without it nothing is drawn below the layer")
    with lm.Stage(cam=(100, 0)) as st:
        band_scene(st, "fgf", scroll_x=1.0, scroll_y=1.0, repeat_y=False, bands=[{"height": 100, "scroll_x": 0.5}, {"height": 100, "scroll_x": 2}])
        for cam_y in (0, 200, 384 - 100, 384, 1000):
            st.cam = (100, cam_y)
            got = st.draw()
            same(got, plain_picture(st, "fgf"), "no repeat, camera y %d" % cam_y)
            if cam_y >= HEIGHT:
                assert (got[..., :3] == st.blank()).all(), "below the end of the layer there is nothing"
        st.set_layer("fgf", repeat_y=True)
        pictures = {}
        for cam_y in (0, 384, 768, 100, 484, -384):
            st.cam = (100, cam_y)
            pictures[cam_y] = st.draw()
            same(pictures[cam_y], plain_picture(st, "fgf"), "repeat_y, camera y %d" % cam_y)
        assert np.array_equal(pictures[0], pictures[384]) and np.array_equal(pictures[0], pictures[768]) and np.array_equal(pictures[100], pictures[484]), \
            "the layer repeats every %d lines, and so do its bands" % HEIGHT


def check_silhouettes_follow_the_bands():
    print("== the white figure of an object behind FGF follows the shifted strips (the cover is the banded picture)")
    sys.path.insert(0, HERE)
    import silhouette_checks as sc
    with lm.Stage(cam=(60, 20), ticks=9) as st:
        st.set_layer("fgf", [[8, 9, 3, 0, 8, 9], [10, 0, 7, 8, 0, 3]], enabled=True, scroll_x=1.0, scroll_y=1.0,
                     bands=[{"height": 50, "scroll_x": 0.25}, {"height": 40, "scroll_x": 2}, {"height": 60, "scroll_x": 0, "auto_x": 0.5}])
        items = [sc.prop(st, "blob", 100 + 60, 40 + 20), sc.prop(st, "arrow", 200 + 60, 90 + 20, high=True), sc.prop(st, "blob", 300 + 60, 130 + 20)]
        pics = sc.rings(st, [(150 + 60, 70 + 20), (260 + 60, 160 + 20)])
        got = st.draw()
        sc.same(got, sc.expected(st, items, pics), "banded FGF with objects behind it")
        st.silhouette("fgf", silhouette=False)
        off = st.draw()
        changed = (got[..., :3] != off[..., :3]).any(axis=2)
        assert changed.sum() > 100, "the objects have to be behind the layer (%d pixels changed)" % changed.sum()
        cover = st.layer_view("fgf")[..., 3] > 0
        assert not (changed & ~cover).any(), "white only where the banded layer has a pixel"


def check_bands_with_a_see_through_layer():
    print("== bands and opacity together")
    for opacity in (255, 128, 40):
        with lm.Stage(cam=(33, 10), ticks=5) as st:
            band_scene(st, "fgf", opacity=opacity, bands=[{"height": 70, "scroll_x": 0.5}, {"height": 90, "scroll_x": 1.7}])
            got = st.draw()
            layer = st.layer_view("fgf")
            layer[..., 3] = (layer[..., 3].astype(np.int32) * opacity // 255).astype(np.uint8)
            same(got, lm.over(st.blank(), layer), "opacity %d" % opacity, tolerance=2)


def check_bgb_bands_sit_behind_the_background():
    print("== a BGB with bands is behind the background: it only shows where the background has no pixel")
    with lm.Stage(cam=(80, 40), ticks=3) as st:
        band_scene(st, "bgb", scroll_x=0.5, scroll_y=0.5, bands=[{"height": 60, "scroll_x": 0.1}, {"height": 60, "scroll_x": 0.9}])
        same(st.draw(), plain_picture(st, "bgb"), "BGB alone")
        st.rend.show_bgb = False
        assert (st.draw()[..., :3] == st.blank()).all(), "key 6 hides it"
        st.rend.show_bgb = True
        st.rend.show_bg = True                  # the real background in front of it
        got = st.draw()
        bgb_pixels = lm.over(st.blank(), st.layer_view("bgb"))
        differs = (got[..., :3] != bgb_pixels).any(axis=2)
        assert differs.sum() > 0, "the background covers part of it"
        assert (got[..., :3] == bgb_pixels).any(axis=2).sum() > 0, "and part of the BGB shows"


# ------------------------------------------------------------------------------------------
# GfxCache.draw_layer(top, bottom): one strip of the picture
# ------------------------------------------------------------------------------------------
def check_draw_layer_draws_only_the_strip():
    print("== draw_layer(top, bottom): only these lines of the target are touched")
    with lm.Stage() as st:
        gfx = st.rend.gfx
        rows = GRID
        full = fp.Surface((lm.W, lm.H), fp.SRCALPHA)
        count_full = gfx.draw_layer(full, rows, 30, 20)
        full = lm.array(full)
        assert full[..., 3].any()
        for top, bottom in ((0, 224), (10, 20), (0, 1), (223, 224), (50, 51), (100, 224), (0, 100), (-30, 40), (200, 400), (127, 129)):
            target = fp.Surface((lm.W, lm.H), fp.SRCALPHA)
            target.fill((1, 2, 3, 255))                          # what must stay where it is
            count = gfx.draw_layer(target, rows, 30, 20, False, False, top, bottom)
            got = lm.array(target)
            lo, hi = max(top, 0), min(bottom, lm.H)
            want = np.empty_like(got)
            want[...] = (1, 2, 3, 255)
            part = full[lo:hi]
            solid = part[..., 3:4] > 0
            want[lo:hi] = np.where(solid, part, want[lo:hi])
            assert np.array_equal(got, want), "strip %d-%d: lines outside it were touched, or the strip is wrong" % (top, bottom)
            assert count > 0 and count <= count_full
            assert getattr(target, "clip", None) is None, "the clip rectangle is taken off again (strip %d-%d)" % (top, bottom)
        for top, bottom in ((5, 5), (9, 3), (224, 300), (-20, 0)):
            target = fp.Surface((lm.W, lm.H), fp.SRCALPHA)
            assert gfx.draw_layer(target, rows, 30, 20, False, False, top, bottom) == 0 and not lm.array(target)[..., 3].any(), (top, bottom)
        assert gfx.draw_layer(fp.Surface((lm.W, lm.H), fp.SRCALPHA), rows, 30, 20, False, False, 0, None) == count_full, "bottom=None is the whole target"


def check_draw_layer_strip_only_touches_the_chunks_it_needs():
    print("== a thin strip draws only the chunks that reach it (not the whole screen's worth)")
    with lm.Stage() as st:
        gfx = st.rend.gfx
        whole = gfx.draw_layer(fp.Surface((lm.W, lm.H), fp.SRCALPHA), GRID, 0, 0)
        strip = gfx.draw_layer(fp.Surface((lm.W, lm.H), fp.SRCALPHA), GRID, 0, 0, False, False, 10, 12)
        assert whole == 8 and strip == 4, "4 chunks fit across the screen: 2 rows for the whole picture, 1 for a strip inside the first row (%d, %d)" % (whole, strip)
        for top, bottom, rows in ((200, 202, 1), (130, 140, 1), (100, 200, 2), (127, 129, 2), (128, 129, 1), (0, 128, 1), (0, 129, 2), (215, 224, 1)):
            got = gfx.draw_layer(fp.Surface((lm.W, lm.H), fp.SRCALPHA), GRID, 0, 0, False, False, top, bottom)
            assert got == 4 * rows, "strip %d-%d touches %d chunk row(s) = %d pictures, not %d" % (top, bottom, rows, 4 * rows, got)


def check_the_clip_is_taken_off_even_when_drawing_fails():
    print("== the strip's clip rectangle comes off again even if the drawing raises")
    with lm.Stage() as st:
        gfx = st.rend.gfx

        class Target(fp.Surface):
            def blits(self, seq, doreturn=True):
                raise RuntimeError("boom")
        target = Target((lm.W, lm.H), fp.SRCALPHA)
        try:
            gfx.draw_layer(target, GRID, 0, 0, False, False, 10, 20)
            raise AssertionError("the error should come through")
        except RuntimeError:
            pass
        assert getattr(target, "clip", None) is None


# ------------------------------------------------------------------------------------------
# the settings: validation, defaults, files
# ------------------------------------------------------------------------------------------
def check_bands_setting_is_checked():
    print("== the bands setting: what is accepted and what is refused (with a message that says what is wrong)")
    good = [{"height": 64}, {"height": 1, "scroll_x": 0.5}, {"height": 131072, "scroll_x": -64, "auto_x": 64}, {"height": 5, "scroll_x": 0, "auto_x": -0.25}]
    got, problems = layers.clean_level({"fgf": {"bands": good}, "bgb": {"bands": good[:2]}}, "test")
    assert not problems and got["fgf"]["bands"] == [dict(b, **{k: float(b[k]) for k in ("scroll_x", "auto_x") if k in b}) for b in good], (got, problems)
    assert all(isinstance(band[k], float) for band in got["fgf"]["bands"] for k in ("scroll_x", "auto_x") if k in band), "speeds are kept as floats, whatever the caller wrote"
    assert all(isinstance(band["height"], int) for band in got["fgf"]["bands"])
    assert got["bgb"]["bands"] == [{"height": 64}, {"height": 1, "scroll_x": 0.5}]
    bad = [
        ("a dict instead of a list", {"height": 64}), ("a string", "64"), ("a number", 5), ("None inside", [None]), ("a band that is a list", [[64]]),
        ("no height", [{"scroll_x": 1}]), ("height 0", [{"height": 0}]), ("height -5", [{"height": -5}]), ("height 1.5", [{"height": 1.5}]),
        ("height True", [{"height": True}]), ("height as text", [{"height": "64"}]), ("height too big", [{"height": 131073}]), ("height None", [{"height": None}]),
        ("scroll too big", [{"height": 5, "scroll_x": 64.5}]), ("scroll NaN", [{"height": 5, "scroll_x": float("nan")}]), ("scroll inf", [{"height": 5, "scroll_x": float("inf")}]),
        ("scroll text", [{"height": 5, "scroll_x": "1"}]), ("scroll True", [{"height": 5, "scroll_x": True}]), ("auto too small", [{"height": 5, "auto_x": -65}]),
        ("a typo in a key", [{"height": 5, "scrol_x": 1}]), ("a vertical setting", [{"height": 5, "scroll_y": 1}]), ("too many bands", [{"height": 1}] * 257),
        ("one good, one bad", [{"height": 5}, {"height": 0}]),
    ]
    for label, value in bad:
        got, problems = layers.clean_level({"fgf": {"bands": value, "scroll_x": 0.75}}, "test")
        assert len(problems) == 1, (label, problems)
        assert got["fgf"]["bands"] == [], "%s: the list is refused as a whole" % label
        assert got["fgf"]["scroll_x"] == 0.75, "%s: the other settings of the layer are kept" % label
        assert "bands" in problems[0] and "test" in problems[0], problems[0]
    assert layers.clean_level({"fgf": {"bands": [{"height": 1}] * 256}}, "t")[1] == [], "256 bands are the most"
    got, problems = layers.clean_level({"fg": {"bands": [{"height": 5}]}}, "test")
    assert len(problems) == 1 and "fg" in problems[0], "the foreground cannot have bands (its collision must stay where the picture is)"


def check_bands_are_never_shared():
    print("== the settings never share the bands list with the defaults or with the caller")
    a = layers.fresh("fgf")
    a["bands"].append({"height": 5})
    assert layers.fresh("fgf")["bands"] == [] and layers.DEFAULTS["fgf"]["bands"] == [] and layers.DEFAULTS["bgb"]["bands"] == []
    given = {"fgf": {"bands": [{"height": 9, "scroll_x": 0.5}]}}
    snapshot = copy.deepcopy(given)
    got, _ = layers.clean_level(given, "t")
    got["fgf"]["bands"][0]["height"] = 77
    got["fgf"]["bands"].append({"height": 1})
    assert given == snapshot, "the caller's data is not changed"
    base = {name: layers.fresh(name) for name in layers.LAYER_NAMES}
    merged, _ = layers.merge(base, given, "t")
    merged["fgf"]["bands"][0]["height"] = 5
    assert given == snapshot and base["fgf"]["bands"] == []
    kept, _ = layers.merge(base, {"fgf": {"scroll_x": 0.5}}, "t")                  # (no bands in `extra`: the base's list is copied, not shared)
    kept["fgf"]["bands"].append({"height": 3})
    assert base["fgf"]["bands"] == [] and layers.DEFAULTS["fgf"]["bands"] == []
    base["bgb"]["bands"].append({"height": 2})
    again, _ = layers.merge(base, None, "t")
    again["bgb"]["bands"].append({"height": 9})
    assert base["bgb"]["bands"] == [{"height": 2}], "merge(base, None) copies the base too"


def check_bands_come_from_levels_py_and_layers_json():
    print("== bands from levels.py and from data_custom/layers.json (the editor's file); a bad band costs only itself")
    root = tempfile.mkdtemp(prefix="bands_")
    spec = {"layers": {"fgf": {"enabled": True, "bands": [{"height": 32, "scroll_x": 0.5}]}, "bgb": {"bands": [{"height": 0}]}}}
    got, problems = layers.load_settings(spec, None, root)
    assert got["fgf"]["bands"] == [{"height": 32, "scroll_x": 0.5}] and got["fgf"]["enabled"] is True
    assert got["bgb"]["bands"] == [] and len(problems) == 1 and "levels.py" in problems[0], problems
    with open(os.path.join(root, "layers.json"), "w") as fh:
        json.dump({"avz1": {"fgf": {"bands": [{"height": 8}, {"height": 16, "auto_x": 1}]}, "bgb": {"bands": [{"height": 4}]}}}, fh)
    got, problems = layers.load_settings(spec, "avz1", root)
    assert got["fgf"]["bands"] == [{"height": 8}, {"height": 16, "auto_x": 1.0}], "layers.json wins over levels.py"
    assert got["bgb"]["bands"] == [{"height": 4}] and len(problems) == 1, problems
    with open(os.path.join(root, "layers.json"), "w") as fh:
        json.dump({"avz1": {"fgf": {"bands": "oops", "scroll_x": 0.5}}}, fh)
    got, problems = layers.load_settings(spec, "avz1", root)
    assert got["fgf"]["bands"] == [{"height": 32, "scroll_x": 0.5}] and got["fgf"]["scroll_x"] == 0.5, "a bad list in the file keeps the list of levels.py, and the good settings still apply"
    assert any("layers.json" in p for p in problems)


def check_the_shipped_level_has_no_bands():
    print("== the level as shipped has no bands (its pictures are what they were)")
    with lm.Stage() as st:
        pass
    got, _ = layers.load_settings({}, None, None)
    assert got["fgf"]["bands"] == [] and got["bgb"]["bands"] == []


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
