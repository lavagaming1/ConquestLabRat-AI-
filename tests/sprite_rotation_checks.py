"""Checks for turning a sprite with an angle (engine/sprites.py SpriteSheet.draw, game/objbase.py GameObject.rotation).

    python tests/sprite_rotation_checks.py

No window and no pygame: tests/fake_pygame.py stands in for it (Pillow does the turning there).  The code under test is the geometry -
where the turned picture is put so that the turn happens around the object's origin (or the pivot), in the right direction - so the
answers are checked against Pillow turning a whole canvas around a point, which is a different way of getting the same picture.
"""
import json
import math
import os
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import fake_pygame as fp  # noqa: E402

sys.modules["pygame"] = fp
from PIL import Image  # noqa: E402

from engine import sprites  # noqa: E402
from game.objbase import GameObject  # noqa: E402

RED, BLUE, GREEN = (255, 0, 0, 255), (0, 0, 255, 255), (0, 200, 0, 255)
YELLOW = (255, 255, 0, 255)
ORIGIN = (40, 40)                        # where the object is on the 80 x 80 target


def make_sheet(folder, width=21, height=13, origin=(10, 6), night=False, fill=False):
    """A sheet with one frame, "arrow": 3 x 3 markers 7 pixels right of the origin (red), 5 above it (blue) and 4 left of it (green).
    With `fill` the whole frame is opaque (a pattern of three greys), so that whole pictures can be compared."""
    def picture(red):
        im = Image.new("RGBA", (width + 8, height + 6), (0, 0, 0, 0))
        ox, oy = origin
        if fill:
            for y in range(height):
                for x in range(width):
                    g = 60 + 50 * ((x // 2 + y // 3) % 3)
                    im.putpixel((4 + x, 3 + y), (g, g, g, 255))

        def block(cx, cy, colour):
            for dy in (-1, 0, 1):
                for dx in (-1, 0, 1):
                    im.putpixel((4 + ox + cx + dx, 3 + oy + cy + dy), colour)
        block(7, 0, red)
        block(0, -5, BLUE)
        block(-4, 0, GREEN)
        return im

    picture(RED).save(os.path.join(folder, "sheet.png"))
    doc = {"image": "sheet.png", "frames": {"arrow": {"x": 4, "y": 3, "w": width, "h": height, "ox": origin[0], "oy": origin[1]}}}
    if night:
        picture(YELLOW).save(os.path.join(folder, "sheet.night.png"))
        doc["night_image"] = "sheet.night.png"
    path = os.path.join(folder, "sheet.json")
    with open(path, "w") as fh:
        json.dump(doc, fh)
    return sprites.SpriteSheet(path)


def target():
    return fp.Surface((80, 80), fp.SRCALPHA)


def centre_of(surface, colour):
    """The middle of the pixels of one colour on a target, or None."""
    xs, ys = [], []
    px = surface.im.load()
    for y in range(surface.im.height):
        for x in range(surface.im.width):
            if px[x, y] == colour:
                xs.append(x + 0.5)
                ys.append(y + 0.5)
    if not xs:
        return None
    return sum(xs) / len(xs), sum(ys) / len(ys)


def turn(dx, dy, degrees):
    """(dx, dy) turned clockwise on a screen (y points down)."""
    a = math.radians(degrees)
    return dx * math.cos(a) - dy * math.sin(a), dx * math.sin(a) + dy * math.cos(a)


def near(a, b, tolerance):
    return a is not None and abs(a[0] - b[0]) <= tolerance and abs(a[1] - b[1]) <= tolerance


def oracle(sheet, degrees, flip_x=False, flip_y=False, pivot=(0, 0)):
    """The same picture by another road: draw the sprite unturned on a canvas, then let Pillow turn the whole canvas clockwise around
    the pivot point (Pillow's angle is counter-clockwise)."""
    canvas = target()
    sheet.draw(canvas, "arrow", ORIGIN[0], ORIGIN[1], flip_x, flip_y)
    centre = (ORIGIN[0] + pivot[0], ORIGIN[1] + pivot[1])
    out = canvas.im.rotate(-degrees, resample=Image.NEAREST, center=centre)
    return fp.Surface((80, 80), image=out)


def silhouette_difference(a, b):
    """(pixels that are visible in only one of the two pictures, pixels visible in either)"""
    pa, pb = a.im.load(), b.im.load()
    only_one = either = 0
    for y in range(80):
        for x in range(80):
            va, vb = pa[x, y][3] > 0, pb[x, y][3] > 0
            only_one += va != vb
            either += va or vb
    return only_one, either


# ------------------------------------------------------------------------------------------------------------------------------
def check_markers_follow_the_angle():
    print("== the markers go where a clockwise turn around the origin puts them (every 7 degrees, both signs, and angles past 360)")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        checked = 0
        for degrees in list(range(0, 360, 7)) + [-90, -45, 360, 450, 725, -400, 1080 + 33]:
            t = target()
            sheet.draw(t, "arrow", ORIGIN[0], ORIGIN[1], rotation=degrees)
            for colour, (dx, dy) in ((RED, (7, 0)), (BLUE, (0, -5)), (GREEN, (-4, 0))):
                rx, ry = turn(dx + 0.5, dy + 0.5, degrees)          # (the picture is turned around the origin POINT: the corner of the origin pixel)
                expected = (ORIGIN[0] + rx, ORIGIN[1] + ry)
                found = centre_of(t, colour)
                assert near(found, expected, 1.0), "angle %s: the %s marker is at %s, expected %s" % (degrees, colour[:3], found, expected)
                checked += 1
        print("   %d marker positions" % checked)


def check_clockwise_not_counter_clockwise():
    print("== the direction: +90 puts what was on the right BELOW the origin, -90 puts it above (clockwise, like a picture on screen)")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        t = target()
        sheet.draw(t, "arrow", 40, 40, rotation=90)
        x, y = centre_of(t, RED)                                  # (the middle of the marker is (7.5, 0.5) from the origin point)
        assert (x, y) == (39.5, 47.5), (x, y)
        t = target()
        sheet.draw(t, "arrow", 40, 40, rotation=-90)
        x, y = centre_of(t, RED)
        assert (x, y) == (40.5, 32.5), (x, y)
        t = target()
        sheet.draw(t, "arrow", 40, 40, rotation=180)
        x, y = centre_of(t, RED)
        assert (x, y) == (32.5, 39.5), (x, y)
        print("   ok")


def check_against_pillow_turning_a_canvas():
    print("== the whole picture equals Pillow turning a canvas around the origin (exactly for quarter turns, within a rounding of the position otherwise)")
    worst = 0.0
    with tempfile.TemporaryDirectory() as folder:
        for width, height, origin in ((21, 13, (10, 6)), (20, 12, (10, 6)), (21, 13, (3, 9)), (16, 16, (8, 8)), (24, 10, (12, 5))):
            sheet = make_sheet(folder, width, height, origin, fill=True)
            for flip_x in (False, True):
                for flip_y in (False, True):
                    for degrees in (90, 180, 270, 30, 45, 77, 123, 200, 301, 359):
                        t = target()
                        sheet.draw(t, "arrow", ORIGIN[0], ORIGIN[1], flip_x, flip_y, degrees)
                        want = oracle(sheet, degrees, flip_x, flip_y)
                        if degrees % 90 == 0:
                            assert t.im.tobytes() == want.im.tobytes(), "%dx%d origin %s flips %s/%s angle %d: a quarter turn must be exact" % (
                                width, height, origin, flip_x, flip_y, degrees)
                            continue
                        only_one, either = silhouette_difference(t, want)
                        worst = max(worst, only_one / either)
                        # (the picture is put at a whole pixel, so its outline may be one pixel off here and there)
                        assert only_one <= 0.2 * either, "%dx%d origin %s flips %s/%s angle %d: %d of %d pixels are in only one picture" % (
                            width, height, origin, flip_x, flip_y, degrees, only_one, either)
    print("   5 frame shapes x 4 flip combinations x 10 angles; the worst outline difference was %.1f %% of the picture" % (worst * 100))


def check_the_pivot_stays_put():
    print("== pivot=(dx, dy): that point of the picture does not move while it turns; the rest turns around it")
    # the middle of each marker, as a vector from the origin POINT (the corner of the origin pixel): a 3 x 3 marker at pixel offset
    # (7, 0) has its middle at (7.5, 0.5); mirrored it is at (-7.5, 0.5)
    plain = ((RED, (7.5, 0.5)), (BLUE, (0.5, -4.5)), (GREEN, (-3.5, 0.5)))
    mirrored = ((RED, (-7.5, 0.5)), (BLUE, (-0.5, -4.5)), (GREEN, (3.5, 0.5)))
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        for pivot in ((7, 0), (0, -5), (-4, 0), (3, 3)):
            for degrees in (15, 90, 137, 180, 250):
                for flip, markers in ((False, plain), (True, mirrored)):
                    t = target()
                    sheet.draw(t, "arrow", ORIGIN[0], ORIGIN[1], flip_x=flip, rotation=degrees, pivot=pivot)
                    for colour, (vx, vy) in markers:
                        rx, ry = turn(vx - pivot[0], vy - pivot[1], degrees)
                        expected = (ORIGIN[0] + pivot[0] + rx, ORIGIN[1] + pivot[1] + ry)
                        found = centre_of(t, colour)
                        assert near(found, expected, 1.0), "flip %s pivot %s angle %d: %s marker at %s, expected %s" % (
                            flip, pivot, degrees, colour[:3], found, expected)
        print("   ok")


def check_no_turn_is_the_old_picture():
    print("== angle 0, 360, -720 and anything that rounds to a full turn draw exactly what the old draw() drew")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        plain = target()
        sheet.draw(plain, "arrow", 33, 41, True, False)
        for degrees in (0, 0.0, 360, -720, 0.3, 359.7, 1e-9, 720.2):
            t = target()
            sheet.draw(t, "arrow", 33, 41, True, False, degrees)
            assert t.im.tobytes() == plain.im.tobytes(), degrees
        # the old call (no angle at all) still works the same
        t = target()
        sheet.draw(t, "arrow", 33, 41, True, False)
        assert t.im.tobytes() == plain.im.tobytes()
        assert not sheet._turned, "nothing was turned, so nothing is remembered"
        print("   ok")


def check_odd_angles_do_not_crash():
    print("== nan, infinity, huge and negative angles, a missing frame: nothing crashes")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        plain = target()
        sheet.draw(plain, "arrow", 40, 40)
        for degrees in (float("nan"), float("inf"), float("-inf")):
            t = target()
            sheet.draw(t, "arrow", 40, 40, rotation=degrees)
            assert t.im.tobytes() == plain.im.tobytes(), "a broken number draws the picture unturned (%r)" % degrees
        t = target()
        sheet.draw(t, "arrow", 40, 40, rotation=1e12 + 33)
        t2 = target()
        sheet.draw(t2, "arrow", 40, 40, rotation=33)
        assert centre_of(t, RED) is not None
        t = target()
        sheet.draw(t, "no such frame", 40, 40, rotation=45)                  # (a missing frame is ignored, as before)
        assert t.im.tobytes() == target().im.tobytes()
        t = target()
        sheet.draw(t, "arrow", -500, 900, rotation=45)                        # far off the screen: nothing, no crash
        print("   ok")


def check_the_turned_pictures_are_remembered():
    print("== a turned picture is made once; angles that round to the same step share it; the memory is emptied at its limit")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        for _ in range(5):
            sheet.draw(target(), "arrow", 40, 40, rotation=30)
        assert len(sheet._turned) == 1
        sheet.draw(target(), "arrow", 40, 40, rotation=30.2)
        sheet.draw(target(), "arrow", 40, 40, rotation=29.6)
        assert len(sheet._turned) == 1, "30.2 and 29.6 both round to 30"
        sheet.draw(target(), "arrow", 40, 40, rotation=31)
        sheet.draw(target(), "arrow", 40, 40, rotation=30, smooth=True)
        sheet.draw(target(), "arrow", 40, 40, flip_x=True, rotation=30)
        assert len(sheet._turned) == 4, "another angle, smooth or not, and flipped or not are different pictures: %d" % len(sheet._turned)
        old = sprites.MAX_TURNED
        try:
            sprites.MAX_TURNED = 3
            for degrees in range(1, 40):
                t = target()
                sheet.draw(t, "arrow", 40, 40, rotation=degrees)
                assert len(sheet._turned) <= 3
                rx, ry = turn(7, 0, degrees)
                assert near(centre_of(t, RED), (40 + rx + 0.5, 40 + ry + 0.5), 1.0), degrees
        finally:
            sprites.MAX_TURNED = old
        print("   ok")


def check_the_step_can_be_coarser():
    print("== sprites.ROTATION_STEP: with 15 degrees 20 and 22 are the same picture (15 and 30 are different)")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        old = sprites.ROTATION_STEP
        try:
            sprites.ROTATION_STEP = 15.0
            a, b, c = target(), target(), target()
            sheet.draw(a, "arrow", 40, 40, rotation=20)
            sheet.draw(b, "arrow", 40, 40, rotation=22)
            sheet.draw(c, "arrow", 40, 40, rotation=31)
            assert a.im.tobytes() == b.im.tobytes() and a.im.tobytes() != c.im.tobytes()
            assert len(sheet._turned) == 2
        finally:
            sprites.ROTATION_STEP = old
        print("   ok")


def check_smooth_turns_around_the_same_point():
    print("== smooth=True (rotozoom) turns around the same point as the hard-pixel turn")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        for degrees in (20, 60, 100, 200, 333):
            hard, soft = target(), target()
            sheet.draw(hard, "arrow", 40, 40, rotation=degrees)
            sheet.draw(soft, "arrow", 40, 40, rotation=degrees, smooth=True)
            # (smoothing blends colours at the edges, but the pure middle of a marker keeps its colour)
            h, s = centre_of(hard, RED), centre_of(soft, RED)
            assert h is not None and s is not None and near(h, s, 1.0), (degrees, h, s)
        print("   ok")


def check_day_and_night_pictures_turn_too():
    print("== a sheet with a night picture: the day picture turns by day, the night picture by night")
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder, night=True)
        try:
            sprites.set_theme("day")
            day = target()
            sheet.draw(day, "arrow", 40, 40, rotation=50)
            sprites.set_theme("night")
            night = target()
            sheet.draw(night, "arrow", 40, 40, rotation=50)
        finally:
            sprites.set_theme("day")
        assert centre_of(day, RED) and not centre_of(day, YELLOW)
        assert centre_of(night, YELLOW) and not centre_of(night, RED)
        assert near(centre_of(day, RED), centre_of(night, YELLOW), 0.01), "the same place, only the colour changed"
        assert len(sheet._turned) == 2
        print("   ok")


def check_the_object_property():
    print("== GameObject.rotation: 0 by default, drawn turned when set, pivot and smooth are passed on, a copy of the object keeps them")
    import copy
    with tempfile.TemporaryDirectory() as folder:
        sheet = make_sheet(folder)
        obj = GameObject(None, 100, 70)
        assert obj.rotation == 0 and obj.rotation_pivot == (0, 0) and obj.rotation_smooth is False
        obj.sheet, obj.frame = sheet, "arrow"
        t = target()
        obj.draw(t, 60, 30)                                                  # (screen position 40, 40)
        plain = target()
        sheet.draw(plain, "arrow", 40, 40)
        assert t.im.tobytes() == plain.im.tobytes()
        obj.rotation = 90
        t = target()
        obj.draw(t, 60, 30)
        assert centre_of(t, RED) == (39.5, 47.5), centre_of(t, RED)
        obj.rotation_pivot = (7, 0)
        t = target()
        obj.draw(t, 60, 30)
        assert centre_of(t, RED) == (46.5, 40.5), "the red marker sits on the pivot, so it hardly moves: %s" % (centre_of(t, RED),)
        obj.rotation_smooth = True
        t = target()
        obj.draw(t, 60, 30)
        assert near(centre_of(t, RED), (46.5, 40.5), 1.0)
        obj.render_flags = 1                                                 # mirrored: the picture is flipped first, then turned
        obj.rotation_pivot = (0, 0)
        obj.rotation_smooth = False
        t = target()
        obj.draw(t, 60, 30)
        assert centre_of(t, RED) == (39.5, 32.5), centre_of(t, RED)       # (mirrored: (-7.5, 0.5) turned 90 degrees clockwise)
        twin = copy.deepcopy(obj)
        assert (twin.rotation, twin.rotation_pivot, twin.rotation_smooth) == (90, (0, 0), False)
        twin.rotation = 5
        assert obj.rotation == 90
        # an object with nothing to draw (or invisible) is still fine with an angle
        obj.sheet = None
        obj.rotation = 33
        obj.draw(target(), 0, 0)
        print("   ok")


if __name__ == "__main__":
    import traceback
    only = sys.argv[1] if len(sys.argv) > 1 else ""
    failed, count = [], 0
    for name, fn in sorted(globals().items()):
        if name.startswith("check_") and only in name:
            count += 1
            try:
                fn()
            except Exception:
                traceback.print_exc()
                failed.append(name)
    print("\n%d checks run, %d failed%s" % (count, len(failed), (": " + ", ".join(failed)) if failed else ""))
    sys.exit(1 if failed else 0)
