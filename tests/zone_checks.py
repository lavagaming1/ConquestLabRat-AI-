"""Checks of the zone table (levels.py ZONES, engine/zones.py), `python main.py --zone / --act / --level / --list`, the scroll codes of a stage
(engine/background.py: the registry, the table, the three ways of changing the code) and the test zones.

    python tests/zone_checks.py             (runs every check)
    python tests/zone_checks.py regions     (only the checks whose name contains "regions")

No window is needed: pygame is replaced by tests/fake_pygame.py, like in the other checks.
"""
import contextlib
import io
import os
import random
import shutil
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(ROOT, "tools"))

import object_checks as oc  # noqa: E402,F401   (installs the fake pygame)
import fake_pygame as fp  # noqa: E402
import levels  # noqa: E402
import main  # noqa: E402
from engine import background as bg  # noqa: E402
from engine import zones  # noqa: E402
from engine.background import (AvzBackground, AvzIndoorBackground, DriftBackground, LockedBackground, ScrollCodes, make_background,  # noqa: E402
                               register_background)
from engine.level import read_layout, read_objects, read_rings, why_objects_unusable, why_rings_unusable  # noqa: E402
from game import input as pad  # noqa: E402

FLAT_KEYS = ["alpha", "bravo", "charlie", "delta", "echo", "foxtrot", "golf", "hotel", "india", "juliet",
             "kilo", "lima", "mike", "november", "oscar", "papa", "quebec", "romeo", "sierra", "tango"]          # zones 4 - 23 ($04 - $17)
FLAT_AND_SANDBOX = ["sandbox"] + FLAT_KEYS                                                                       # the zones that are a flat floor
SHIPPED = ["avz1", "avz1s2", "avz2", "scroll1", "acts1", "acts2", "sandbox1"] + [k + "1" for k in FLAT_KEYS]                      # the levels of the table, in its order


def read(path):
    with open(path, "rb") as fh:
        return fh.read()


def moved(value, old, new):
    """A copy of a levels.py entry in which every file name that starts with  old/  starts with  new/  (the folder of another zone)."""
    if isinstance(value, str):
        return new + value[len(old):] if value.startswith(old + "/") else value
    if isinstance(value, dict):
        return {k: moved(v, old, new) for k, v in value.items()}
    if isinstance(value, (list, tuple)):
        return type(value)(moved(v, old, new) for v in value)
    return value


def fresh(key):
    """A new Game (the window, the level, the world) of that level."""
    return main.Game(key)


def step(world, frames=1, held=0):
    for _ in range(frames):
        world.pad.set(held)
        world.step()


def contiguous(strips, screen_h):
    """The pieces `strips()` returns cover the screen from line 0 to screen_h, one after the other."""
    line = 0
    for screen_y, _plane_y, height, _x in strips:
        assert screen_y == line and height > 0, strips
        line += height
    return line == screen_h


# ---------------------------------------------------------------------------------------------------------------------------------------
# the table
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_avz_is_zone_0_and_the_table_is_what_the_game_reads():
    print("== levels.ZONES: the place in the list is the zone number, Arid Valley is zone 0; LEVELS (zone key + act number) is made from it")
    assert levels.ZONES[0]["key"] == "avz" and levels.ZONES[0]["name"] == "Arid Valley Zone"
    assert [z["key"] for z in levels.ZONES] == ["avz", "scroll", "acts", "sandbox"] + FLAT_KEYS and len(levels.ZONES) == 0x18, "$18 = 24 zones, $00 - $17"
    assert list(levels.LEVELS) == SHIPPED, list(levels.LEVELS)
    for number, zone in enumerate(levels.ZONES):
        for act, _entry in enumerate(zone["acts"], 1):
            spec = levels.LEVELS[zones.level_key(zone["key"], act)]
            assert (spec["zone"], spec["act"], spec["zone_key"], spec["zone_name"]) == (number, act, zone["key"], zone["name"]), spec["name"]
    assert levels.LEVELS["avz1"]["zone"] == 0 and levels.LEVELS["avz1"]["act"] == 1
    assert (levels.LEVELS["acts2"]["zone"], levels.LEVELS["acts2"]["act"]) == (2, 2)
    assert main.DEFAULT_LEVEL == "avz1" == zones.first_level(levels.ZONES), "no --zone: act 1 of zone 0"
    g = fresh("acts2")
    assert (g.world.zone, g.world.act, g.level.zone, g.level.act, g.level.key) == (2, 2, 2, 2, "acts2")
    g = main.Game()
    assert (g.world.zone, g.world.act, g.level.key, g.level.name) == (0, 0 + 1, "avz1", "Arid Valley Zone Act 1")
    # the entries are copies: a change in LEVELS does not reach the dicts the table is made of, and two zones made from one dict do not share anything
    levels.LEVELS["avz1"]["start"] = (1, 2)
    try:
        assert levels.AVZ_ACT1["start"] == (0x2A8, 0xCC) and levels.LEVELS["scroll1"]["start"] == (0x2A8, 0xCC)
    finally:
        levels.LEVELS["avz1"]["start"] = (0x2A8, 0xCC)
    assert "zone" not in levels.AVZ_ACT1 and "key" not in levels.AVZ_ACT1, "the act dicts themselves are not written to"
    print("  24 zones ($00 - $17): avz 0, scroll 1, acts 2 (two acts), sandbox 3, then 20 flat test zones;  25 levels in LEVELS;  every entry knows its zone and act;  the world says zone %d act %d" % (g.world.zone, g.world.act))


def check_a_bad_table_is_refused_with_the_reason():
    print("== zones.build_levels refuses a table that cannot work, and says which zone and what")
    act = {k: "x/%s" % k for k in zones.REQUIRED_FILES}
    good = zones.build_levels([dict(key="a", name="A", acts=[act, dict(act, name="Second")])])
    assert list(good) == ["a1", "a2"] and good["a1"]["name"] == "A Act 1" and good["a2"]["name"] == "Second", "a name is made when the act has none"
    cases = [
        ([], "at least one zone"),
        ("avz", "at least one zone"),
        ([5], "zone 0 is not a dict"),
        ([dict(name="A", acts=[act])], "no usable key"),
        ([dict(key="a b", name="A", acts=[act])], "no usable key"),
        ([dict(key="", name="A", acts=[act])], "no usable key"),
        ([dict(key="a", name="A", acts=[act]), dict(key="a", name="B", acts=[act])], "same key as zone 0"),
        ([dict(key="a", acts=[act])], "no name"),
        ([dict(key="a", name="A")], "no acts"),
        ([dict(key="a", name="A", acts=[])], "no acts"),
        ([dict(key="a", name="A", acts=["x"])], "zone 0 (a) act 1 is not a dict"),
        ([dict(key="a", name="A", acts=[{k: v for k, v in act.items() if k not in ("tiles", "rings")}])], "no tiles=, rings="),
        ([dict(key="a", name="A", acts=[dict(act, objects="")])], "no objects="),
        ([dict(key="a", name="A", acts=[act] * 11), dict(key="a1", name="B", acts=[act])], "would be called 'a11'"),
    ]
    for table, why in cases:
        try:
            zones.build_levels(table)
            raise AssertionError("must be refused: %r" % (table,))
        except ValueError as exc:
            assert str(exc).startswith("levels.py: ") and why in str(exc), (why, str(exc))
    try:
        zones.build_levels([dict(key="a b", acts=[]), dict(key="c", name="C", acts=[act])[:0] if False else dict(key="d", name="D", acts=[])])
    except ValueError as exc:
        assert "2 problems in ZONES" in str(exc) and "zone 0" in str(exc) and "zone 1 (d)" in str(exc), str(exc)
    print("  %d kinds of mistake refused, each with its reason; two mistakes are listed together" % (len(cases) + 1))


def check_finding_a_zone_and_listing_the_table():
    print("== find_zone takes a key or a number (10, $0A, 0x0A); describe lists zones with their number in decimal and hex, the acts and the scroll codes of every stage that has several")
    z = levels.ZONES
    assert [zones.find_zone(z, t) for t in ("0", "avz", "1", "scroll", "2", "acts", "3", " 3 ", "sandbox")] == [0, 0, 1, 1, 2, 2, 3, 3, 3]
    assert [zones.find_zone(z, t) for t in ("4", "9", "10", "alpha", "golf", "tango", "23")] == [4, 9, 10, 4, 10, 23, 23]
    assert [zones.find_zone(z, t) for t in ("$0A", "$0a", "0x0A", "0X0a", "$17", "0x17", "$00", "$4")] == [10, 10, 10, 10, 23, 23, 0, 4], "hex, like the asm writes it"
    assert [zones.find_zone(z, t) for t in ("24", "99", "$18", "0x18", "nope", "-1", "1.5", "", "AVZ", "$", "0x", "$G1", "$-1")] == [None] * 13
    assert [zones.zone_number(t) for t in ("7", "$07", "0x07", "x", "")] == [7, 7, 7, None, None]
    text = "\n".join(zones.describe(z, levels.LEVELS))
    assert "   0  $00  avz       Arid Valley Zone  (2 acts: avz1, avz2; sections: avz1s2)" in text and "(2 acts: acts1, acts2)" in text, text
    assert "  10  $0A  golf      Test Zone Golf  (1 act: golf1)" in text and "  23  $17  tango" in text, text
    assert "act 1 scroll codes: 0 avz, 1 avz_indoor, 2 locked, 3 drift" in text, text
    assert "act 1 scroll codes: 0 avz, 1 locked" in text, text
    assert "act 1 scroll codes: 0 drift" not in text and "acts2" in text, "a stage with one code has no line of its own"
    assert len(zones.describe(z)) == 24, "without LEVELS: one line per zone"
    print("  24 lines; numbers in decimal and hex; 7, $07 and 0x07 all find zone 7")


def check_main_picks_the_level():
    print("== python main.py --level KEY / --zone N [--act N] / nothing: which level starts; anything that is not in the table stops and says what there is")
    pick = main.pick_level
    assert pick(["main.py"]) == "avz1" == main.DEFAULT_LEVEL
    assert pick(["main.py", "--no-sound", "--level", "avz1", "--record-sound"]) == "avz1"
    assert pick(["main.py", "--level", "acts2"]) == "acts2"
    assert [pick(["main.py", "--zone", t]) for t in ("0", "avz", "1", "scroll", "3", "sandbox")] == ["avz1", "avz1", "scroll1", "scroll1", "sandbox1", "sandbox1"]
    assert [pick(["main.py", "--zone", t]) for t in ("4", "alpha", "10", "$0A", "0x0a", "golf", "23", "$17", "tango")] == ["alpha1"] * 2 + ["golf1"] * 4 + ["tango1"] * 3
    assert pick(["main.py", "--zone", "2", "--act", "2"]) == "acts2" and pick(["main.py", "--zone", "acts", "--act", "1", "--no-sound"]) == "acts1"
    assert pick(["main.py", "--act", "1"]) == "avz1", "--act alone means zone 0"
    bad = [(["--level", "nope"], ["levels.py", "avz1", "scroll1", "sandbox1"]),
           (["--level"], ["--level needs a value"]),
           (["--level", "--no-sound"], ["--level needs a value"]),
           (["--zone", "24"], ["no zone '24'", "$00  avz", "$03  sandbox", "$17  tango"]),
           (["--zone", "$18"], ["no zone '$18'"]),
           (["--zone", "nope"], ["no zone 'nope'"]),
           (["--zone"], ["--zone needs a value"]),
           (["--zone", "2", "--act", "3"], ["Zone 2 (acts: Test Zone 2 - two acts) has 2 acts", "no act 3"]),
           (["--zone", "1", "--act", "2"], ["has 1 act,", "no act 2"]),
           (["--zone", "1", "--act", "0"], ["no act 0"]),
           (["--zone", "1", "--act", "x"], ["--act needs a number"]),
           (["--zone", "1", "--act", "-1"], ["--act needs a number"]),
           (["--level", "avz1", "--zone", "1"], ["not both"]),
           (["--level", "avz1", "--act", "1"], ["not both"])]
    for args, words in bad:
        try:
            pick(["main.py"] + args)
            raise AssertionError("%s must stop" % args)
        except SystemExit as exc:
            assert all(w in str(exc.code) for w in words), (args, exc.code)
    # python main.py --list
    old_argv = sys.argv
    buf = io.StringIO()
    sys.argv = ["main.py", "--list"]
    try:
        with contextlib.redirect_stdout(buf):
            main.main()
    finally:
        sys.argv = old_argv
    out = buf.getvalue()
    assert out.startswith("The zones of levels.py") and "$00  avz" in out and "$03  sandbox" in out and "$17  tango" in out and "0 avz, 1 avz_indoor, 2 locked, 3 drift" in out, out
    assert len(out.splitlines()) == 1 + 24 + 24, "a heading, 24 zones, and a line of scroll codes for each of the 24 stages that have several (acts2 has only one)"
    print("  every way of asking works (numbers, $hex, 0xhex, keys); 14 wrong ones stop with a message; --list prints the table")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the registry of scroll codes, and the table of one stage
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_background_registry():
    print("== @register_background gives a class a name, make_background makes a new one, an unknown name says which names there are")
    assert bg.BACKGROUNDS["avz"] is AvzBackground and bg.BACKGROUNDS["avz_indoor"] is AvzIndoorBackground
    assert bg.BACKGROUNDS["locked"] is LockedBackground and bg.BACKGROUNDS["drift"] is DriftBackground
    first, second = make_background("avz"), make_background("avz")
    assert type(first) is AvzBackground and first is not second, "every call makes a new background (a level start begins from nothing)"

    @register_background("zone_checks_demo")
    class Demo(AvzBackground):
        pass
    try:
        assert bg.BACKGROUNDS["zone_checks_demo"] is Demo and type(make_background("zone_checks_demo")) is Demo
    finally:
        del bg.BACKGROUNDS["zone_checks_demo"]
    try:
        make_background("nope")
        raise AssertionError("an unknown name must be refused")
    except ValueError as exc:
        assert "'nope'" in str(exc) and "avz" in str(exc) and "levels.py" in str(exc), exc
    print("  avz, avz_indoor, locked and drift are registered; a new name works and goes away again; 'nope' is refused with the list")


def check_a_stage_table_is_read_from_its_entry():
    print("== ScrollCodes.from_spec: backgrounds=[...] (the table), background_start (a number or a name), background_regions; the old background=\"avz\" still works")
    sc = ScrollCodes.from_spec(dict(backgrounds=["avz", "avz_indoor", "drift"], background_start="avz_indoor", background_regions=[(0, 100, 0), (100, 200, "drift")]))
    assert (sc.names, sc.start, sc.regions, len(sc)) == (["avz", "avz_indoor", "drift"], 1, [(0, 100, 0), (100, 200, 2)], 3)
    assert ScrollCodes.from_spec(dict(background="locked")).names == ["locked"], "the one-name way of the earlier stages"
    assert ScrollCodes.from_spec({}).names == ["avz"] and ScrollCodes.from_spec({}).start == 0, "an entry that says nothing gets the avz code"
    assert sc.number("drift") == 2 and sc.number(0) == 0 and sc.number("avz") == 0
    assert ScrollCodes(["avz", "locked", "avz"]).number("avz") == 0, "a name that is in the table twice is the first place"
    assert type(sc.make(1)) is AvzIndoorBackground and type(sc.make("drift")) is DriftBackground and sc.make(0) is not sc.make(0)
    for spec, words in [(dict(backgrounds=["avz", "nope"]), ["background='nope'", "avz, avz_indoor, drift, locked"]),
                        (dict(backgrounds=[]), ["is empty"]),
                        (dict(backgrounds="avz"), ["has to be a list", "backgrounds=['avz']"]),
                        (dict(background="avz", backgrounds=["avz"]), ["both"]),
                        (dict(backgrounds=["avz"], background_start=1), ["no scroll code number 1", "it has 1: 0 = avz"]),
                        (dict(backgrounds=["avz"], background_start="drift"), ["'drift' is not in this stage's list", "the list is: avz"]),
                        (dict(backgrounds=["avz"], background_start=True), ["no scroll code number True"]),
                        (dict(backgrounds=["avz"], background_start=-1), ["no scroll code number -1"]),
                        (dict(backgrounds=["avz", 5]), ["background=5"]),
                        (dict(backgrounds=["avz"], background_regions=[(0, 10)]), ["(x_from, x_to, scroll code)"]),
                        (dict(backgrounds=["avz"], background_regions=[(5, 5, 0)]), ["x_from < x_to"]),
                        (dict(backgrounds=["avz"], background_regions=[(0, 1.5, 0)]), ["whole numbers"]),
                        (dict(backgrounds=["avz"], background_regions=[(0, 10, 3)]), ["no scroll code number 3"]),
                        (dict(backgrounds=["avz"], background_regions=[(0, 10, "drift")]), ["'drift' is not in this stage's list"])]:
        try:
            ScrollCodes.from_spec(spec)
            raise AssertionError("must be refused: %r" % (spec,))
        except ValueError as exc:
            assert "levels.py" in str(exc) and all(w in str(exc) for w in words), (spec, str(exc))
    print("  3 ways of writing a table, 14 mistakes refused with the reason")


def check_regions_pick_the_code_by_the_camera_x():
    print("== background_regions: the first row with x_from <= camera x < x_to wins; no row fits = None (the running code stays)")
    sc = ScrollCodes(["avz", "avz_indoor", "locked"], 0, [(10, 20, 1), (15, 30, 2), (100, 200, 0)])
    got = {x: sc.region_at(x) for x in (-5, 0, 9, 10, 14, 15, 19, 20, 29, 30, 99, 100, 199, 200, 5000)}
    assert got == {-5: None, 0: None, 9: None, 10: 1, 14: 1, 15: 1, 19: 1, 20: 2, 29: 2, 30: None, 99: None, 100: 0, 199: 0, 200: None, 5000: None}, got
    rows = {x: sc.region_row_at(x) for x in (9, 10, 19, 20, 29, 30, 100, 200)}
    assert rows == {9: None, 10: 0, 19: 0, 20: 1, 29: 1, 30: None, 100: 2, 200: None}, rows
    assert ScrollCodes(["avz"]).region_at(123) is None and ScrollCodes(["avz"]).region_row_at(123) is None
    print("  boundaries: from is in, to is out; overlapping rows: the first one wins")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the codes themselves
# ---------------------------------------------------------------------------------------------------------------------------------------
def asm_speeds(cam_x, indoors, cloud1, cloud2):
    """The words SwScrl_AVZ (s2.asm 9183-9260) writes into HScroll_table, one by one, as the asm does.  d6 is the camera's x
    (`move.w Camera_X_pos,d6 / neg.w d6 / neg.w d6`).  The first word is the sun (d0 = 0)."""
    d6 = cam_x
    rows = [0]                                              # moveq #0,d0 / move.w d0,(a2)+
    if indoors:                                             # tst.b CurrentIndoorSection / beq.s .NotIndoors  (not taken)
        rows += [0, 0]                                      # moveq #0,d5 / move.w d5,(a2)+  twice
        rows += [0] * 6                                     # building, sand, sand, sand, fence, canion: move.w d5,(a2)+
        for shift in (7, 5, 5, 4, 3, 2):                    # metal things, metal particals, sand near fence mid, ... last, fence, triangular layer
            rows.append(d6 >> shift)                        # move.w d6,d4 / asr.w #n,d4 / move.w d4,(a2)+
    else:                                                   # .NotIndoors
        rows += [cloud1, cloud2]                            # move.w BGCloudVelType1.w,(a2)+ / ...Type2
        slow = [d6 >> n for n in (7, 6, 5, 4, 3, 2)]        # buildings, sand x3, fence, triangular clay  (a3 points at the first of them)
        rows += slow
        rows += slow                                        # move.w (a3)+,(a2)+  six times: metal things ... second triangular clay
    rows.append(d6)                                         # move.w d6,(a2)+ ; cacti layer
    return rows


def check_the_two_avz_codes_are_the_two_branches_of_swscrl_avz():
    print("== avz = the .NotIndoors branch of SwScrl_AVZ, avz_indoor = the other one: every word of the HScroll table, against a line-by-line model of the asm")
    r = random.Random(1)
    xs = [0, 1, 0x7F, 0x80, 0x2A8, 0x1234, 0x5FFF, 0x6000, 0x7FFF] + [r.randrange(0, 0x8000) for _ in range(300)]
    for cls, indoors in ((AvzBackground, False), (AvzIndoorBackground, True)):
        b = cls()
        for i, x in enumerate(xs):
            b.cloud1, b.cloud2 = r.getrandbits(32), r.getrandbits(32)
            want = asm_speeds(x, indoors, (b.cloud1 >> 16) & 0xFFFF, (b.cloud2 >> 16) & 0xFFFF)
            got = b.speeds(x)
            assert len(got) == len(b.ROW_HEIGHTS) == 17 and got[:16] == want and got[16] == 0, (cls.__name__, hex(x), got, want)
    ind = AvzIndoorBackground()
    assert ind.speeds(0x1000)[:9] == [0] * 9, "sun, clouds, buildings, sand, fence, clay: nothing moves"
    assert ind.speeds(0x1000)[9:] == [0x1000 >> 7, 0x1000 >> 5, 0x1000 >> 5, 0x1000 >> 4, 0x1000 >> 3, 0x1000 >> 2, 0x1000, 0]
    # it is the same routine otherwise: the same bands, the same vertical movement, the same strips code
    a, b = AvzBackground(), AvzIndoorBackground()
    a.reset(0x300), b.reset(0x300)
    for diff in [0, 256, -512, 4096, 7, 256 * 9]:
        a.update(diff), b.update(diff)
    assert (a.bg_y16, a.cloud1, a.cloud2) == (b.bg_y16, b.cloud1, b.cloud2) and a.ROW_HEIGHTS is b.ROW_HEIGHTS
    assert [(s, p, h) for s, p, h, _ in a.strips(0x500, 224)] == [(s, p, h) for s, p, h, _ in b.strips(0x500, 224)] and contiguous(b.strips(0x500, 224), 224)
    print("  310 camera positions x 2 branches: all 16 words equal to the asm model; the 17th (the fill band) is 0")


def check_the_locked_and_drift_codes():
    print("== locked: every band at the foreground's speed;  drift: every band slides by itself (an example of a code of your own)")
    b = LockedBackground()
    for x in (0, 5, 0x2A8, 0x5FFF):
        assert b.speeds(x) == [x] * 17
        assert all(shift == x for _s, _p, _h, shift in b.strips(x, 224)) and contiguous(b.strips(x, 224), 224)
    d, plain = DriftBackground(), AvzBackground()
    assert d.slide == [0] * 17
    d.reset(0x180), plain.reset(0x180)
    for n in range(1, 41):
        d.update(300 * (n % 5)), plain.update(300 * (n % 5))
        assert d.slide == [n * DriftBackground.RATE * band for band in range(17)], n
        assert (d.bg_y16, d.cloud1, d.cloud2) == (plain.bg_y16, plain.cloud1, plain.cloud2), "the vertical movement is AvzBackground's own"
    x = 0x1234
    assert d.speeds(x) == [((pos >> 16) + (x >> 4)) & 0xFFFF for pos in d.slide] and d.speeds(x)[0] == x >> 4, "band 0 (the sun) only follows the camera"
    sp = d.speeds(x)
    assert sp[16] > sp[8] > sp[0] and sp[0] <= sp[1] <= sp[8], "the lower the band, the faster"
    d.reset(0x180)
    assert d.slide == [0] * 17, "reset: starts from nothing"
    assert contiguous(d.strips(0x100, 224), 224) and contiguous(d.strips(0x100, 300), 300)
    print("  after 40 frames band 16 has slid %d pixels, band 1 %d" % (DriftBackground.RATE * 16 * 40 >> 16, DriftBackground.RATE * 40 >> 16))


def check_a_new_code_takes_over_with_inherit_or_reset():
    print("== a switch: codes of the avz family carry on (the asm has ONE routine), anything else starts like a new level; a class may define inherit itself")
    old = AvzBackground()
    old.reset(0x400)
    for _ in range(20):
        old.update(512)
    for cls in (AvzBackground, AvzIndoorBackground, DriftBackground, LockedBackground):
        new = cls()
        new.inherit(old, 0x999)
        assert (new.bg_y16, new.cloud1, new.cloud2) == (old.bg_y16, old.cloud1, old.cloud2), cls.__name__
    new = AvzBackground()
    new.inherit(object(), 0x400)
    ref = AvzBackground()
    ref.reset(0x400)
    assert (new.bg_y16, new.cloud1, new.cloud2) == (ref.bg_y16, ref.cloud1, ref.cloud2), "an unrelated old code: reset(cam_y)"
    # through the world: a class with only reset/update/strips (no inherit) is reset; one with inherit gets (old, cam_y)
    calls = []

    @register_background("zone_checks_plain")
    class Plain:
        def reset(self, cam_y):
            calls.append(("reset", cam_y))

        def update(self, d):
            pass

        def strips(self, cam_x, h):
            return [(0, 0, h, 0)]

    @register_background("zone_checks_inherits")
    class Inherits(Plain):
        def inherit(self, old, cam_y):
            calls.append(("inherit", type(old).__name__, cam_y))
    levels.LEVELS["inh"] = dict(levels.LEVELS["avz1"], backgrounds=["avz", "zone_checks_plain", "zone_checks_inherits"])
    try:
        g = fresh("inh")
        w = g.world
        calls.clear()
        w.set_background("zone_checks_plain")
        assert calls == [("reset", w.camera.y)], calls
        calls.clear()
        w.set_background(2)
        assert calls == [("inherit", "Plain", w.camera.y)], calls
        g.draw()
        step(w, 2)
    finally:
        del levels.LEVELS["inh"]
        del bg.BACKGROUNDS["zone_checks_plain"], bg.BACKGROUNDS["zone_checks_inherits"]
    print("  ok")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the world: starting, changing and following the table
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_a_level_without_a_background_key_gets_the_avz_one():
    print("== a level written the old way (background=\"avz\", or nothing at all) still works")
    levels.LEVELS["old_way"] = {k: v for k, v in levels.LEVELS["avz1"].items() if k not in ("backgrounds", "zone", "act", "zone_key", "zone_name")}
    levels.LEVELS["old_one"] = dict(levels.LEVELS["old_way"], background="avz_indoor")
    try:
        g = fresh("old_way")
        assert type(g.world.background) is AvzBackground and g.world.scroll_codes.names == ["avz"] and (g.world.zone, g.world.act) == (0, 1), "no zone, no act: zone 0 act 1"
        g = fresh("old_one")
        assert type(g.world.background) is AvzIndoorBackground and g.world.scroll_codes.names == ["avz_indoor"]
    finally:
        del levels.LEVELS["old_way"], levels.LEVELS["old_one"]
    print("  both work: an entry that says nothing gets the avz code, background=\"name\" is a table of one")


def check_a_zone_names_its_own_background_and_start():
    print("== an entry with its own background: the world makes that class, calls reset at the start, update every step, strips when it draws; the title names the level")
    calls = []

    @register_background("zone_checks_spy")
    class Spy(AvzBackground):
        def reset(self, cam_y):
            calls.append(("reset", cam_y))
            AvzBackground.reset(self, cam_y)

        def update(self, cam_y_diff):
            calls.append(("update", cam_y_diff))
            AvzBackground.update(self, cam_y_diff)

        def strips(self, cam_x, screen_h):
            calls.append(("strips", cam_x, screen_h))
            return AvzBackground.strips(self, cam_x, screen_h)

    levels.LEVELS["spy1"] = dict(levels.LEVELS["avz1"], name="Spy Zone Act 1", backgrounds=["zone_checks_spy"], start=(0x900, 0x3C0))
    try:
        g = main.Game("spy1")
        w = g.world
        assert type(w.background) is Spy and w.level.name == "Spy Zone Act 1"
        assert (w.sonic.x, w.sonic.y) == (0x900, 0x3C0), "Sonic starts where the entry says"
        assert calls == [("reset", w.camera.y)], calls
        w.pad.set(0)
        w.step()
        assert calls[-1] == ("update", w.camera.y_diff) and [c[0] for c in calls] == ["reset", "update"], calls
        g.draw()
        assert calls[-1] == ("strips", w.camera.x, main.H), calls[-1]
        assert fp.CAPTION[0] == "Conquest - Spy Zone Act 1 (Python port)", fp.CAPTION[0]
        before = w.background
        w.level_inactive = True
        w.step()                                                    # the level restarts (Sonic died): a new background, reset again
        assert w.background is not before and [c[0] for c in calls].count("reset") == 2, calls
    finally:
        del levels.LEVELS["spy1"]
        del bg.BACKGROUNDS["zone_checks_spy"]
    print("  reset -> update -> strips in that order, a restart makes a fresh one, the window title is \"Conquest - Spy Zone Act 1 (Python port)\"")


def check_an_unknown_background_name_is_reported():
    print("== a level that asks for a background nobody registered: the game stops at the start and says which names there are")
    levels.LEVELS["bad1"] = dict(levels.LEVELS["avz1"], backgrounds=["avz", "nope"])
    levels.LEVELS["bad2"] = dict(levels.LEVELS["avz1"], background_start=7)
    levels.LEVELS["bad3"] = dict(levels.LEVELS["avz1"], background_regions=[(0, 10, 9)])
    try:
        for key, words in (("bad1", ["'nope'", "avz_indoor"]), ("bad2", ["number 7", "0 = avz, 1 = avz_indoor"]), ("bad3", ["number 9"])):
            try:
                main.Game(key)
                raise AssertionError("must not start")
            except ValueError as exc:
                assert all(w in str(exc) for w in words), (key, str(exc))
    finally:
        for key in ("bad1", "bad2", "bad3"):
            del levels.LEVELS[key]
    print("  a name that is not registered, a start number that is not in the table, a region that points outside it: all stop with the list")


def check_the_stage_starts_with_its_start_code_and_a_restart_goes_back_to_it():
    print("== background_start picks the code the stage starts with; a restart (Sonic died, Home) starts with it again, whatever the player switched to")
    levels.LEVELS["st"] = dict(levels.LEVELS["scroll1"], background_regions=[], background_start="drift")
    try:
        g = fresh("st")
        w = g.world
        assert w.background_index == 3 and type(w.background) is DriftBackground
        w.set_background(1)
        step(w, 10)
        assert w.background_index == 1
        w.level_inactive = True
        w.step()
        assert w.background_index == 3 and type(w.background) is DriftBackground and w.background.slide == [0] * 17, "back to the start code, fresh"
    finally:
        del levels.LEVELS["st"]
    print("  ok")


def check_set_background_changes_the_code_of_a_running_game():
    print("== world.set_background(number or name): the new code takes over from the old one; the same code again changes nothing; a wrong one is refused")
    g = fresh("scroll1")
    w = g.world
    names = ["avz", "avz_indoor", "locked", "drift"]
    assert w.scroll_codes.names == names and w.background_index == 0 and type(w.background) is AvzBackground
    step(w, 40)
    before = w.background
    state = (before.bg_y16, before.cloud1, before.cloud2)
    assert w.set_background("avz_indoor") == 1 and type(w.background) is AvzIndoorBackground and w.background_index == 1
    assert (w.background.bg_y16, w.background.cloud1, w.background.cloud2) == state, "the picture did not jump: the position and the clouds carried over"
    same = w.background
    assert w.set_background(1) == 1 and w.background is same and w.set_background("avz_indoor") == 1 and w.background is same, "no change when it is the running code"
    step(w, 5)
    assert w.background.bg_y16 != state[0] or w.background.cloud1 != state[1], "and it keeps running"
    assert w.set_background(3) == 3 and type(w.background) is DriftBackground and w.background.slide == [0] * 17
    for wrong in (4, -1, "nope", "zone_checks", None, 1.0, True):
        try:
            w.set_background(wrong)
            raise AssertionError("%r must be refused" % (wrong,))
        except ValueError:
            pass
        except TypeError:
            raise AssertionError("%r: a ValueError with the list is the answer" % (wrong,))
    assert w.background_index == 3 and type(w.background) is DriftBackground, "a refused change changes nothing"
    # next_background goes round in both directions
    seen = [w.next_background() for _ in range(5)]
    assert seen == [0, 1, 2, 3, 0], seen
    seen = [w.next_background(-1) for _ in range(5)]
    assert seen == [3, 2, 1, 0, 3], seen
    # the picture is drawn with the code that runs now
    class Spy(LockedBackground):
        def strips(self, cam_x, h):
            self.asked = (cam_x, h)
            return LockedBackground.strips(self, cam_x, h)
    w.background = Spy()
    g.draw()
    assert w.background.asked == (w.camera.x, main.H)
    print("  by number and by name, carried over inside the avz family, 5 wrong values refused, next/previous go round")


def check_regions_switch_the_code_while_the_camera_moves():
    print("== zone 1 (scroll): the code changes the moment the camera enters a row (at the exact pixel); inside a row a code chosen by hand stays; no row = the code stays")
    g = fresh("scroll1")
    w = g.world
    w.debug.god_mode = True

    def expected(x):                                                # the rows of SCROLL_TEST_ACT1, written out here again
        for x_from, x_to, code in ((0x0000, 0x0600, 0), (0x0600, 0x0C00, 1), (0x0C00, 0x1200, 2), (0x1200, 0x1800, 3), (0x1800, 0x6000, 0)):
            if x_from <= x < x_to:
                return code
        raise AssertionError(hex(x))
    assert levels.LEVELS["scroll1"]["background_regions"][0][:2] == (0, 0x600)
    for x in (0x5FF, 0x600, 0xBFF, 0xC00, 0x11FF, 0x1200, 0x17FF, 0x1800, 0x5FFF, 0x300, 0x2A8):
        w.camera.x = x
        w._follow_scroll_regions()
        assert w.background_index == expected(x), (hex(x), w.background_index)
    # inside a row the code can be changed by hand and it STAYS (the B key of the debug mode): the row only counts at the moment of entering
    g = fresh("scroll1")
    w = g.world
    w.debug.god_mode = True
    step(w, 30)
    assert w.background_index == 0 and w.region_row == 0
    w.set_background(3)
    step(w, 30)
    assert w.background_index == 3, "chosen by hand inside row 0: it stays"
    g.debug.teleport_sonic(0x900, 0x100)
    step(w, 6)
    assert w.background_index == 1 and w.region_row == 1, "the camera entered row 1: its code starts"
    w.set_background(0)
    step(w, 30)
    assert w.background_index == 0, "chosen by hand inside row 1: it stays"
    g.debug.teleport_sonic(0xE00, 0x100)
    step(w, 6)
    assert w.background_index == 2 and w.region_row == 2
    w = g.world
    # by playing: put Sonic in each part and let the game run; the camera follows him
    got = []
    for sonic_x in (0x2A8, 0x900, 0xE00, 0x1500, 0x1C00, 0x300):
        g.debug.teleport_sonic(sonic_x, 0x100)
        step(w, 6)
        assert w.background_index == expected(w.camera.x), (hex(sonic_x), hex(w.camera.x), w.background_index)
        got.append((hex(w.camera.x), w.scroll_codes.names[w.background_index]))
    assert [name for _x, name in got] == ["avz", "avz_indoor", "locked", "drift", "avz", "avz"], got
    # no row fits: the running code stays
    levels.LEVELS["gap"] = dict(levels.LEVELS["scroll1"], background_regions=[(0x1000, 0x2000, 1)])
    try:
        g2 = fresh("gap")
        w2 = g2.world
        w2.debug.god_mode = True
        assert w2.background_index == 0
        for sonic_x, code in ((0x1500, 1), (0x3000, 1), (0x300, 1)):
            g2.debug.teleport_sonic(sonic_x, 0x100)
            step(w2, 6)
            assert w2.background_index == code, (hex(sonic_x), w2.background_index)
        w2.set_background(3)
        step(w2, 6)
        assert w2.background_index == 3, "a code chosen by hand stays while no row asks for another one"
    finally:
        del levels.LEVELS["gap"]
    # a stage that STARTS inside a row starts with that row's code (no frame with the wrong background)
    levels.LEVELS["inside"] = dict(levels.LEVELS["scroll1"], start=(0x900, 0x100))
    try:
        g3 = fresh("inside")
        assert g3.world.background_index == 1 and type(g3.world.background) is AvzIndoorBackground, g3.world.background_index
    finally:
        del levels.LEVELS["inside"]
    print("  %s" % ", ".join("camera %s: %s" % pair for pair in got))


def check_the_debug_mode_b_key_steps_through_the_table():
    print("== debug mode: B = the next scroll code of the stage's table, Shift+B the one before, with a toast; only while the debug mode is on; F12 lists it")
    from game import debug
    g = fresh("scroll1")
    w = g.world
    ev = type("E", (), {"type": fp.KEYDOWN, "key": fp.K_b})()
    assert g.debug.handle_event(ev) is False and w.background_index == 0, "debug mode off: B is not the debug mode's"
    g.debug.on = True
    fp.MODS[0] = 0
    assert g.debug.handle_event(ev) is True and w.background_index == 1
    assert g.debug.toast_text == "SCROLL CODE 1 of 4: avz_indoor", g.debug.toast_text
    g.debug.handle_event(ev)
    g.debug.handle_event(ev)
    assert w.background_index == 3 and g.debug.toast_text == "SCROLL CODE 3 of 4: drift"
    g.debug.handle_event(ev)
    assert w.background_index == 0 and g.debug.toast_text == "SCROLL CODE 0 of 4: avz", "it goes round"
    fp.MODS[0] = fp.KMOD_SHIFT
    try:
        g.debug.handle_event(ev)
        assert w.background_index == 3 and g.debug.toast_text == "SCROLL CODE 3 of 4: drift", "Shift+B goes back"
    finally:
        fp.MODS[0] = 0
    assert any("B " in line and "scroll code" in line for line in debug.HELP), "the F12 list has the key"
    g.debug.world.pad.set(0)
    g.draw()
    print("  B: avz -> avz_indoor -> locked -> drift -> avz;  Shift+B backwards")


def check_a_copy_of_the_world_keeps_its_own_scroll_code():
    print("== World.clone() (the debug rewind): the copy has the same code with the same state, and changing one does not change the other")
    g = fresh("scroll1")
    w = g.world
    w.set_background(3)
    step(w, 25)
    c = w.clone()
    assert c.background_index == 3 and type(c.background) is DriftBackground and c.background is not w.background
    assert c.background.slide == w.background.slide and c.background.bg_y16 == w.background.bg_y16 and c.scroll_codes.names == w.scroll_codes.names
    c.set_background(1)
    step(c, 3)
    assert w.background_index == 3 and type(w.background) is DriftBackground and c.background_index == 1
    w2 = g.debug.history  # (the debug mode keeps these copies: nothing to do with them here, only that they exist)
    assert w2 is not None
    print("  ok")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the zones that are in the table
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_every_level_of_the_table_plays_and_draws_with_every_scroll_code():
    print("== every level of the table: the window title, the first frames, 150 frames of running, and every scroll code of its table draws a full picture")
    for number, key in enumerate(SHIPPED):
        spec = levels.LEVELS[key]
        g = fresh(key)
        w = g.world
        assert fp.CAPTION[0] == "Conquest - %s (Python port)" % spec["name"], fp.CAPTION[0]
        assert (w.zone, w.act, w.level.key) == (spec["zone"], spec["act"], key)
        assert (w.sonic.x, w.sonic.y) == tuple(spec.get("tunnel_start") or spec["start"])         # (act 2 of Arid Valley starts Sonic in its tunnel)
        w.debug.god_mode = True
        step(w, 150, pad.RIGHT if number % 2 == 0 else 0)
        assert not w.sonic.dead and 0 <= w.sonic.y < w.level.level_size[3] + 0x300, (key, w.sonic.y)
        for code in range(len(w.scroll_codes)):
            w.set_background(code)
            step(w, 3)
            g.draw()
            assert contiguous(w.background.strips(w.camera.x, main.H), main.H), (key, code)
            assert w.background_index == code or w.scroll_codes.region_at(w.camera.x) is not None
    print("  %s" % ", ".join("%s (zone %d act %d)" % (k, levels.LEVELS[k]["zone"], levels.LEVELS[k]["act"]) for k in SHIPPED))


def check_test_zone_2_has_two_acts_with_rows_of_their_own():
    print("== zone 2 (acts): act 1 has a short level (the camera stops at $1800), act 2 starts at the far end with another song and the drift code")
    g1 = fresh("acts1")
    w1 = g1.world
    assert (w1.sonic.x, w1.sonic.y) == (0x2A8, 0xCC) and w1.level_song == "MusicAVZ" and type(w1.background) is AvzBackground
    w1.debug.god_mode = True
    g1.debug.teleport_sonic(0x2400, 0x100)
    step(w1, 30)
    assert w1.camera.x == 0x1800, hex(w1.camera.x)
    g2 = fresh("acts2")
    w2 = g2.world
    assert (w2.sonic.x, w2.sonic.y) == (0x1A40, 0x150) and w2.level_song == "MusicAVZ11" and w2.scroll_codes.names == ["drift"] and type(w2.background) is DriftBackground
    step(w2, 60)
    assert abs(w2.sonic.x - 0x1A40) <= 1 and 0x150 < w2.sonic.y < 0x190, (w2.sonic.x, w2.sonic.y)
    g0 = main.Game()
    assert g0.world.level.level_size == (0, 0x6000, 0, 0x1200) and g0.world.level_song == "MusicAVZ", "zone 0 is not changed by the test zones that copy it"
    from audio.data import SoundLibrary
    lib = SoundLibrary.load(os.path.join(ROOT, "assets", "audio"))
    assert "MusicAVZ11" in lib.music and "MusicAVZ" in lib.music, "both songs exist"
    print("  act 1: camera stopped at $1800; act 2: Sonic landed at y $%X, song MusicAVZ11, code drift" % w2.sonic.y)


def check_every_zone_has_its_own_folder_of_files():
    print("== every zone reads its files from data/<its key>/ (24 folders, none shared); each folder is what tools/make_zone.py writes and has everything the editors and the game need")
    import make_zone
    data = os.path.join(ROOT, "data")
    folders = sorted(n for n in os.listdir(data) if os.path.isdir(os.path.join(data, n)))
    assert folders == sorted([z["key"] for z in levels.ZONES] + ["collision", "misc", "ss"]), "a folder for every zone and nothing else (ss = the special stage's files, stage 15): %s" % folders
    for zone in levels.ZONES:
        key = zone["key"]
        for act in range(1, len(zone["acts"]) + 1):
            level = levels.LEVELS[zones.level_key(key, act)]
            paths = [level[k] for k in levels.FILE_KEYS if level.get(k)] + [a["art"] for a in level["animated_tiles"]]      # (act 2 of Arid Valley has no night palette)
            foreign = [p for p in paths if not p.startswith(key + "/")]
            assert not foreign, "%s reads files of another zone's folder: %s" % (key, foreign)
            for p in paths:
                assert os.path.isfile(os.path.join(data, p)), "data/%s is missing" % p
            assert [level[k] for k in ("colarr1", "colarr2", "angles")] == [levels.COLLISION_FILES[k] for k in ("colarr1", "colarr2", "angles")], "the collision shapes are shared by the whole hack"
        assert os.path.isfile(os.path.join(data, key, "S3KLVL.ini")), "data/%s/S3KLVL.ini: the level editor lists a zone by that file" % key
    avz = os.path.join(data, "avz")
    titles = {"scroll": "Test Zone 1 - scroll codes", "acts": "Test Zone 2 - two acts", "sandbox": "Test Zone 3 - sandbox"}
    for number, zone in enumerate(levels.ZONES):
        key = zone["key"]
        if key == "avz":
            continue
        folder = os.path.join(data, key)
        assert sorted(os.listdir(folder)) == sorted(make_zone.ART_FILES + make_zone.LEVEL_FILES + ("S3KLVL.ini",)), (key, sorted(os.listdir(folder)))
        for name in make_zone.ART_FILES:
            assert read(os.path.join(folder, name)) == read(os.path.join(avz, name)), "%s/%s is a copy of Arid Valley's" % (key, name)
        if key in ("scroll", "acts"):                       # the zones that start as a copy of the whole Arid Valley level
            for name in make_zone.LEVEL_FILES:
                assert read(os.path.join(folder, name)) == read(os.path.join(avz, name)), "%s/%s" % (key, name)
        else:                                               # the flat floors
            assert tuple(read(os.path.join(folder, n)) for n in make_zone.LEVEL_FILES) == make_zone.flat_level(64), key
        assert read(os.path.join(folder, "S3KLVL.ini")).decode() == make_zone.ini_text(titles.get(key, zone["name"] + " Act 1")), key
    print("  24 folders, each with its own S3KLVL.ini and the 10 files of Arid Valley's act 1; no zone reads another zone's folder; the level files are what the tool writes")


def check_the_flat_zones_are_a_floor_with_ten_rings_and_no_objects():
    print("== zones 3 - 23: the layout is a flat floor (sky, floor, ground), ten rings, no objects - valid files of their kinds")
    import make_zone
    layout, objects, rings = make_zone.flat_level(64)
    fg, back = read_layout(layout)
    avz_fg, avz_bg = read_layout(read(os.path.join(ROOT, "data", "avz", "Layout.bin")))
    assert len(fg) == 8 and all(len(row) == 64 for row in fg) and back == avz_bg, "8 rows of 64 chunks; the background layer is Arid Valley's"
    assert [set(r) for r in fg] == [{0}] * 4 + [{77}] + [{1}] * 3, "sky, sky, sky, sky, floor, ground, ground, ground"
    assert objects == bytes.fromhex("FFFF000000000000") and read_objects(objects) == [] and why_objects_unusable(objects) is None, "no objects: only the end entry"
    ring_list = read_rings(rings)
    assert len(ring_list) == 10 and why_rings_unusable(rings) is None and all(y == 4 * 128 - 24 for _x, y in ring_list)
    for key in FLAT_AND_SANDBOX:
        spec = levels.LEVELS[key + "1"]
        assert (spec["layout"], spec["objects"], spec["rings"]) == (key + "/Layout.bin", key + "/Objects.bin", key + "/Rings.bin")
        assert spec["start"] == (0x100, 0x1C0) and spec["level_size"] == (0, 64 * 128, 0, 0x1A0), "the camera stops where the floor ends"
        assert spec["backgrounds"] == ["avz", "locked"]
    print("  8 rows x 64 chunks, 0 objects, 10 rings; the same bytes in all 21 flat zones; the table's camera limits are the floor's width")


def check_tools_make_zone_writes_a_folder_and_says_what_to_paste_into_levels_py():
    print("== python tools/make_zone.py KEY \"Name\": a flat floor or a copy of a level, art copied in, S3KLVL.ini, the row for levels.py, the next zone number; it refuses to overwrite, a bad key, a bad width, a missing source")
    import make_zone
    tmp = tempfile.mkdtemp()
    data = os.path.join(tmp, "data")
    os.makedirs(data)
    shutil.copytree(os.path.join(ROOT, "data", "avz"), os.path.join(data, "avz"))
    def run(*args):
        buf = io.StringIO()
        with contextlib.redirect_stdout(buf):
            code = make_zone.main(list(args) + ["--data-dir", data])
        return code, buf.getvalue()
    try:
        code, out = run("newone", "The New One", "--columns", "16")
        assert code == 0 and "In levels.py it will be zone 24 ($18)." in out and 'flat_zone("newone", "The New One", columns=16),' in out, out
        assert out.count("wrote ") == 11 and "Paste this line at the END of ZONES in levels.py" in out
        small_fg, _ = read_layout(read(os.path.join(data, "newone", "Layout.bin")))
        assert len(small_fg[0]) == 16 and len(small_fg) == 8
        assert "[The New One Act 1]" in read(os.path.join(data, "newone", "S3KLVL.ini")).decode()
        # a second run is refused and writes nothing; --force writes again (and leaves files the tool does not know)
        with open(os.path.join(data, "newone", "Objects.edited.bin"), "wb") as fh:
            fh.write(b"mine")
        code, out = run("newone", "The New One")
        assert code == 1 and "already exists" in out and len(small_fg[0]) == 16 and out.count("wrote ") == 0, out
        assert len(read_layout(read(os.path.join(data, "newone", "Layout.bin")))[0][0]) == 16, "the refused run changed nothing"
        code, out = run("newone", "The New One", "--force")
        assert code == 0 and len(read_layout(read(os.path.join(data, "newone", "Layout.bin")))[0][0]) == 64
        assert read(os.path.join(data, "newone", "Objects.edited.bin")) == b"mine", "a file the tool does not write is left alone"
        # a copy of a whole level, from another zone's folder; the zone is already in levels.py, so no row is asked for
        code, out = run("mine", "My Zone", "--copy-level", "--from", "newone", "--act-name", "My Level")
        assert code == 0 and 'acts=[zone_act("mine", name="My Zone Act 1")]' in out
        for name in make_zone.ART_FILES + make_zone.LEVEL_FILES:
            assert read(os.path.join(data, "mine", name)) == read(os.path.join(data, "newone", name)), name
        assert "[My Level]" in read(os.path.join(data, "mine", "S3KLVL.ini")).decode()
        code, out = run("golf", "Test Zone Golf", "--force")
        assert code == 0 and "levels.py already has this zone: zone 10 ($0A)." in out and "Paste" not in out, out
        # what it refuses
        bad = [(("a b", "X"), "letters, digits"), (("", "X"), "letters, digits"), (("x1", ""), "give the zone a name"),
               (("x2", "X", "--columns", "4"), "between 8 and 1000"), (("x3", "X", "--columns", "1001"), "between 8 and 1000"),
               (("x4", "X", "--from", "nope"), "has no Tiles.bin"), (("avz", "X"), "already exists")]
        for args, words in bad:
            code, out = run(*args)
            assert code == 1 and words in out, (args, out)
            if args[0] not in ("", "avz"):
                assert not os.path.exists(os.path.join(data, args[0])), "a refused run wrote nothing: %s" % (args,)
        os.remove(os.path.join(data, "newone", "Tiles.bin"))             # a source folder that lacks a file
        code, out = run("x5", "X", "--from", "newone")
        assert code == 1 and "has no Tiles.bin" in out and not os.path.exists(os.path.join(data, "x5"))
    finally:
        shutil.rmtree(tmp)
    print("  a flat zone (16 columns), a copy of a level, the same folder twice (refused, then --force), 7 refusals; the zone number it says is the next free one")


def check_every_level_loads_runs_and_its_objects_file_is_in_your_editors_layout():
    print("== every one of the 27 levels (26 acts and the cave) loads and runs; the flat ones land Sonic on the floor; every Objects.bin is a file of your object editor's layout")
    import objformat_checks as of
    avz_count = len(read_objects(read(os.path.join(ROOT, "data", "avz", "Objects.bin"))))
    editor_path = of.find_editor()                                # your real ObjEditorFinal.py, when it is next to the project, in tools/ or named by OBJ_EDITOR=path
    real_load, real_save = of.real_editor_code(editor_path) if editor_path else (None, None)
    tmp = tempfile.mkdtemp()
    for key in SHIPPED:
        g = fresh(key)
        w = g.world
        if key == "avz2":                       # the unfinished layout of act 2 names 10 chunk numbers its chunk file does not have: drawn as chunk 0, and said so
            assert len(w.level.problems) == 1 and "uses 10 chunk numbers" in w.level.problems[0] and "Act 2 Chunks.unc does not have" in w.level.problems[0], w.level.problems
            assert not w.level.custom_used, key
        else:
            assert not w.level.problems and not w.level.custom_used, (key, w.level.problems)
        step(w, 70)
        g.draw()
        assert not w.sonic.dead, key
        raw = read(os.path.join(ROOT, "data", w.level.spec["objects"]))
        assert why_objects_unusable(raw) is None and raw.endswith(bytes.fromhex("FFFF000000000000")), key
        listed = of.editor_load(raw)
        if real_load:                                              # your own load_layout and save_file, taken out of your file: the same list, and Save writes the same bytes
            file_path = os.path.join(ROOT, "data", w.level.spec["objects"])
            assert real_load(file_path) == listed, key
            assert real_save(real_load(file_path), os.path.join(tmp, key + ".bin")) == raw, key
        if key in ("avz1", "scroll1", "acts1", "acts2"):
            assert len(w.level.objects) == avz_count == len(listed) == 146, key
        elif key == "avz2":                                         # act 2 of Arid Valley: its own 38 objects; Sonic starts in the tunnel (levels.py tunnel_start)
            assert len(w.level.objects) == len(listed) == 38 and len(raw) == 38 * 8 + 8, key
            assert w.sonic.tunnel and 0 <= w.sonic.y <= w.level.y_wrap, (key, hex(w.sonic.x), hex(w.sonic.y))      # (70 frames later he is on his way up the shaft)
        elif key == "avz1s2":                                       # the cave of Arid Valley act 1: a layout and an object file of its own
            assert len(w.level.objects) == len(listed) == 51 and w.level.section == 2, key
            assert (w.sonic.x, w.sonic.y) == (0x2A0, 0xEC), (key, hex(w.sonic.x), hex(w.sonic.y))
        else:
            assert len(w.level.objects) == 0 and listed == [] and len(raw) == 8, key
            assert (w.sonic.x, abs(w.sonic.y - 0x1EC) <= 2) == (0x100, True), (key, hex(w.sonic.x), hex(w.sonic.y))
    shutil.rmtree(tmp)
    if real_load:
        print("  27 levels: 4 with the 146 objects of Arid Valley, the cave with its own 51, act 2 with its own 38, 21 with none (8 bytes: the end entry); YOUR real ObjEditorFinal.py (%s) reads all 27 files like the engine and its Save writes each back byte for byte" % os.path.basename(editor_path))
    else:
        print("  27 levels: 4 with the 146 objects of Arid Valley, the cave with its own 51, act 2 with its own 38, 21 with none (8 bytes: the end entry); read by my line-for-line copy of your editor's reader.  SKIPPED: ObjEditorFinal.py is not here, so your own code did NOT run (put it next to the project or set OBJ_EDITOR=path)")


def check_the_sandbox_is_a_floor_with_rings_and_saves_objects_beside_itself():
    print("== zone 3 (sandbox): Sonic lands on the floor, runs and collects its 10 rings; Ctrl+S writes data/sandbox/Objects.edited.bin in your editor's format")
    import objformat_checks as of
    tmp = tempfile.mkdtemp()
    data = os.path.join(tmp, "data")
    shutil.copytree(os.path.join(ROOT, "data"), data)
    real_data = levels.DATA_ROOT
    levels.DATA_ROOT = data
    try:
        g = fresh("sandbox1")
        w = g.world
        assert len(w.level.objects) == 0 and (w.sonic.x, w.sonic.y) == (0x100, 0x1C0)
        step(w, 90)
        assert abs(w.sonic.y - 0x1EC) <= 2 and w.sonic.x == 0x100 and not w.sonic.status & 2, (hex(w.sonic.x), hex(w.sonic.y), w.sonic.status)
        floor_y = w.sonic.y
        step(w, 260, pad.RIGHT)
        assert w.rings.count == 10 and w.sonic.x > 0x600 and w.sonic.y == floor_y, (w.rings.count, hex(w.sonic.x), w.sonic.y)
        step(w, 900, pad.RIGHT)
        assert w.sonic.x > 0x1800 and w.sonic.y == floor_y and not w.sonic.dead, (hex(w.sonic.x), w.sonic.y)       # a long run along a flat floor
        g.draw()
        # Ctrl+S with no object: the end entry only; with a placed object: the editor lists it
        real_root, g.root = g.root, tmp
        try:
            g.debug.on = True
            g.debug.save_objects()
            saved = os.path.join(data, "sandbox", "Objects.edited.bin")
            assert read(saved) == bytes.fromhex("FFFF000000000000")
            g.debug._new_object(0x01, 0x300, 0x1F0, 2, 2)            # object $01, subtype 2, flipped upside down
            g.debug._new_object(0x07, 0x200, 0x1F0, 0, 1)            # object $07, mirrored
            g.debug.save_objects()
        finally:
            g.root = real_root
        assert not os.path.exists(os.path.join(data, "avz", "Objects.edited.bin")), "nothing written into the folder of another zone"
        listed = of.editor_load(read(saved))
        assert [(o["x"], o["y"], o["id"]) for o in listed] == [(0x200, 0x1F0, 7 * 4), (0x300, 0x1F0, 1 * 4)], listed
        assert listed[1]["sub1"] == 2 and listed[1]["y_flip"] is True and listed[1]["x_flip"] is False, "subtype 2 and the flipped flag came through"
        assert listed[0]["x_flip"] is True and listed[0]["y_flip"] is False, "and the mirrored flag of the other one"
        assert len(read(saved)) == 8 * 3
    finally:
        levels.DATA_ROOT = real_data
        shutil.rmtree(tmp)
    print("  landed at y $%X, ran 1160 frames along the floor, 10 rings, Ctrl+S: 24 bytes that the editor's reader lists as 2 objects" % floor_y)


def check_a_new_zone_is_one_folder_and_one_row_at_the_end_of_the_table():
    print("== a new zone = tools/make_zone.py + one row at the END of ZONES: it gets the next zone number, loads from ITS folder, --zone finds it, Ctrl+S saves beside ITS Objects.bin")
    import make_zone
    tmp = tempfile.mkdtemp()
    data = os.path.join(tmp, "data")
    shutil.copytree(os.path.join(ROOT, "data"), data)
    real_data, real_levels = levels.DATA_ROOT, levels.LEVELS
    levels.DATA_ROOT = data                                       # (main.py joins it to its own folder; an absolute path wins)
    count = len(levels.ZONES)                                     # 24: the new zone is number 24 ($18)
    make_zone.make_zone(data, "xyz", "Xyz Zone", copy_level=True)               # a copy of the whole Arid Valley level
    make_zone.make_zone(data, "pad", "Pad Zone", columns=32)                    # a flat floor, 32 chunks wide
    shutil.rmtree(os.path.join(data, "avz"))                      # nothing can be read from the old folder by mistake (no zone but zone 0 reads it)
    levels.ZONES.append(dict(key="xyz", name="Xyz Zone", acts=[levels.zone_act("xyz", name="Xyz Zone Act 1", start=(0x1A40, 0x150))]))
    levels.ZONES.append(levels.flat_zone("pad", "Pad Zone", columns=32))
    levels.LEVELS = zones.build_levels(levels.ZONES)
    try:
        assert list(levels.LEVELS)[-2:] == ["xyz1", "pad1"] and levels.LEVELS["xyz1"]["zone"] == count and levels.LEVELS["pad1"]["zone"] == count + 1
        assert levels.LEVELS["avz1"]["zone"] == 0 and levels.LEVELS["tango1"]["zone"] == 23, "the numbers above it do not change"
        assert main.pick_level(["main.py", "--zone", str(count)]) == "xyz1" == main.pick_level(["main.py", "--zone", "xyz"]) == main.pick_level(["main.py", "--level", "xyz1"])
        assert main.pick_level(["main.py", "--zone", "$18"]) == "xyz1" and main.pick_level(["main.py", "--zone", "0x19"]) == "pad1"
        g = fresh("xyz1")
        w = g.world
        spec = w.level.spec
        assert spec["objects"] == "xyz/Objects.bin" and spec["tiles"] == "xyz/Tiles.bin" and spec["animated_tiles"][0]["art"].startswith("xyz/")
        assert w.level.name == "Xyz Zone Act 1" and fp.CAPTION[0] == "Conquest - Xyz Zone Act 1 (Python port)" and (w.zone, w.act) == (count, 1)
        assert len(w.level.objects) == 146 and (w.sonic.x, w.sonic.y) == (0x1A40, 0x150)
        step(w, 60)
        assert abs(w.sonic.x - 0x1A40) <= 1 and 0x150 < w.sonic.y < 0x190, (w.sonic.x, w.sonic.y)      # he fell onto the ground of the new zone
        g.draw()
        real_root, g.root = g.root, tmp
        try:
            g.debug.save_objects()
        finally:
            g.root = real_root
        saved = os.path.join(data, "xyz", "Objects.edited.bin")
        assert read(saved) == read(os.path.join(data, "xyz", "Objects.bin")), "no object changed: the saved file is the level's own Objects.bin"
        assert not os.path.exists(os.path.join(data, "avz")), "nothing was written into a folder of another zone"
        # the flat one: as wide as its columns say
        g2 = fresh("pad1")
        assert g2.world.level.level_size == (0, 32 * 128, 0, 0x1A0) and len(g2.world.level.fg[0]) == 32 and (g2.world.zone, g2.world.act) == (count + 1, 1)
        step(g2.world, 90)
        assert abs(g2.world.sonic.y - 0x1EC) <= 2
        print("  zone %d \"xyz\": loaded %d objects from data/xyz/, Sonic fell from y $150 to $%X, Ctrl+S wrote data/xyz/Objects.edited.bin; zone %d \"pad\": a 32-chunk floor" % (
            count, len(w.level.objects), w.sonic.y, count + 1))
    finally:
        levels.DATA_ROOT = real_data
        levels.ZONES.pop()
        levels.ZONES.pop()
        levels.LEVELS = real_levels
        shutil.rmtree(tmp)
    assert list(levels.LEVELS) == SHIPPED


def check_the_level_editor_lists_the_zones_in_table_order_and_finds_each_level_by_its_own_files():
    print("== the level editor: 24 zones in the order of levels.py (zone 0 first), each level of the table found by ITS files, nothing of one zone in another")
    import level_editor as le
    proj = le.Project(ROOT)
    assert proj.zone_names() == [z["key"] for z in levels.ZONES] and proj.zone_names()[0] == "avz", "the page opens the first one: Arid Valley"
    assert [(z["number"], z["key"], z["name"]) for z in proj.zone_list()] == [(n, z["key"], z["name"]) for n, z in enumerate(levels.ZONES)]
    claimed = {}
    for zone in levels.ZONES:
        opened = proj.zone(zone["key"])
        assert not opened.warnings, (zone["key"], opened.warnings)
        described = opened.describe()
        assert described["zone"] == zone["key"]
        for entry in opened.levels:
            if zone["key"] != "avz":                        # (the Act 2 files of the original hack have problems of their own, reported by the editor)
                assert not opened.problems_of(entry, {}), (zone["key"], entry["name"], opened.problems_of(entry, {}))
            key = entry.get("game_key")
            if key:
                assert key not in claimed, "%s is found in two zones (%s and %s)" % (key, claimed[key], zone["key"])
                claimed[key] = zone["key"]
                assert levels.LEVELS[key]["zone_key"] == zone["key"], "the level %s is in zone %s, the editor found it in %s" % (key, levels.LEVELS[key]["zone_key"], zone["key"])
        assert any(e.get("game_key") for e in opened.levels), "zone %s has no level the game plays" % zone["key"]
    # (act 2 of the 'acts' zone shares its files with act 1; act 2 of Arid Valley is listed by the editor but not paired with the game's avz2: the S3KLVL.ini says
    #  Palette.bin for it where the game reads PaletteAct2.bin, so the files differ in one name)
    assert set(claimed) == set(SHIPPED) - {"acts2", "avz2"}, "every level has its own files, except the two named above: %s" % sorted(set(SHIPPED) - set(claimed))
    assert any(e["name"] == "Arid Valley Zone Act 2" and "game_key" not in e for e in proj.zone("avz").levels), "act 2 is in the editor's list of Arid Valley"
    avz = [e for e in proj.zone("avz").levels if e["name"] == "Arid Valley Zone Act 1"][0]
    assert avz["game_key"] == "avz1" and avz["start"] == [0x2A8, 0xCC] and avz["limits_px"] == [0, 0x6000, 0, 0x1200], avz
    alpha = proj.zone("alpha").levels[0]
    assert alpha["game_key"] == "alpha1" and alpha["start"] == [0x100, 0x1C0] and alpha["limits_px"] == [0, 0x2000, 0, 0x1A0], alpha
    print("  24 zones listed in order; %d levels found, each in exactly one zone; the flat zones carry their own start and camera limits" % len(claimed))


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
