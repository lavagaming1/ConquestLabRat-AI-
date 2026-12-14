"""Checks of the cave (stage 13): the SECTIONS of an act in the zone table (engine/zones.py, levels.py), the door that leads there
(game/objects/cavesegmenter.py + World.enter_section), what the new level keeps and changes, the level select's section entries
(game/levelselect.py), the cave's own sprite colours, and the three objects only the cave has: the button and the wooden trap door
(game/objects/trapdoor.py) and the zip line (game/objects/hangerzip.py).  The sandworm has its own file: tests/sandworm_checks.py.

    python tests/section_checks.py             (runs every check)
    python tests/section_checks.py door        (only the checks whose name contains "door")

No window is needed: pygame is replaced by tests/fake_pygame.py, like in the other checks.  The numbers come from the asm: each check says
which.
"""
import os
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

import levelselect_checks as lc  # noqa: E402   (installs the fake pygame)
import object_checks as oc  # noqa: E402
import fake_pygame as fp  # noqa: E402
import levels  # noqa: E402
import main  # noqa: E402
from audio import ids  # noqa: E402
from engine import sprites, zones  # noqa: E402
from engine.level import Level  # noqa: E402
from game import input as pad  # noqa: E402

DOOR_AT = (0x36A0, 0x01F0)            # the cave door of Arid Valley act 1 (subtype 1: section 2)
CAVE_START = (0x2A0, 0x0EC)
BUTTON_AT = (0xC6E, 0x315)            # the button of the cave
TRAP_DOOR_AT = (0x1436, 0x386)        # the wooden trap door it opens (written in the button's code: room $14, $03)
ZIP_AT = (0xBA8, 0x1B1)


def kinds(w, name):
    return [o for o in w.objects.all() if type(o).__name__ == name]


def table(**acts_overrides):
    """A small zone table of my own: zone 0 has an act with a section, zone 1 has two acts and no sections."""
    base = dict(layout="x/Layout.bin", tiles="x/Tiles.bin", blocks="x/Blocks.bin", chunks="x/Chunks.bin", palette="x/Palette.bin",
                objects="x/Objects.bin", rings="x/Rings.bin", colind="x/ColInd.bin", colarr1="x/Col1.bin", colarr2="x/Col2.bin",
                angles="x/Angles.bin", start=(0, 0))
    act1 = dict(base, name="First", **acts_overrides)
    return [dict(key="aaa", name="Zone A", acts=[act1]), dict(key="bbb", name="Zone B", acts=[dict(base), dict(base, name="Second")])]


# ---------------------------------------------------------------------------------------------------------------------------------------
# the zone table
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_a_section_is_the_act_with_its_own_lines_and_gets_a_level_of_its_own():
    print("== sections={2: dict(...)} of an act: a level of its own (zone key + act + 's' + number) made from the act with those lines put over it")
    t = table(sections={2: dict(layout="x/LayoutSec2.bin", start=(5, 6), theme="cave"), 7: dict(name="The attic")})
    built = zones.build_levels(t)
    print("  levels:", list(built))
    assert list(built) == ["aaa1", "aaa1s2", "aaa1s7", "bbb1", "bbb2"], "the act first, then its sections, then the next act"
    act, cave, attic = built["aaa1"], built["aaa1s2"], built["aaa1s7"]
    assert act["section"] == 0 and cave["section"] == 2 and attic["section"] == 7
    assert cave["layout"] == "x/LayoutSec2.bin" and cave["start"] == (5, 6) and cave["theme"] == "cave"
    assert cave["tiles"] == act["tiles"] and cave["palette"] == act["palette"], "everything it does not say it takes from the act"
    assert (cave["zone"], cave["act"]) == (act["zone"], act["act"]) == (0, 1), "a section is IN its act: the zone word does not change"
    assert cave["name"] == "First - section 2" and attic["name"] == "The attic", "a name of its own wins"
    assert cave["key_of_act"] == "aaa1" and "key_of_act" not in act
    assert sorted(act["sections"]) == [2, 7] and act["sections"][2] is cave, "the act knows its sections (so a level can start one without looking anything up)"
    assert "sections" not in cave, "a section does not have sections"
    assert zones.section_key("aaa", 1, 0) == "aaa1" and zones.section_key("aaa", 1, 2) == "aaa1s2"
    assert zones.stages_of_zone(t[0]) == [(1, 0), (1, 2), (1, 7)] and zones.stages_of_zone(t[1]) == [(1, 0), (2, 0)]
    assert zones.level_for_word(t, 0x0000, 2) == "aaa1s2" and zones.level_for_word(t, 0x0000, 3) is None and zones.level_for_word(t, 0x0101, 2) is None
    assert zones.level_for_word(t, 0x0000) == "aaa1" and zones.level_for_word(t, 0x0000, 0) == "aaa1"
    text = "\n".join(zones.describe(t, built))
    assert "(1 act: aaa1; sections: aaa1s2, aaa1s7)" in text and "(2 acts: bbb1, bbb2)" in text, text
    print("  ok")


def check_a_table_with_a_bad_section_is_refused_with_the_reason():
    print("== bad sections= entries are refused, each with its reason")
    bad = [
        (dict(sections=[2]), "has to be a dict"),
        (dict(sections={0: dict()}), "1 - 255"),
        (dict(sections={256: dict()}), "1 - 255"),
        (dict(sections={"2": dict()}), "1 - 255"),
        (dict(sections={True: dict()}), "1 - 255"),
        (dict(sections={2: "layout"}), "is not a dict"),
        (dict(sections={2: dict(sections={3: dict()})}), "cannot have sections"),
    ]
    for override, words in bad:
        found = zones.problems(table(**override))
        print("  %-52s -> %s" % (override, found[0][:80] if found else None))
        assert found and any(words in line for line in found), (override, found)
        try:
            zones.build_levels(table(**override))
            raise AssertionError("build_levels has to refuse %r" % (override,))
        except ValueError:
            pass
    assert zones.problems(table(sections={2: dict(), 255: dict()})) == [], "1 and 255 are fine"
    assert zones.problems(table()) == []


def check_arid_valley_act_1_has_the_cave_as_section_2():
    print("== levels.py: avz1 has section 2 = the cave (CurrentIndoorSection 2) with its own layout, objects, rings, palette, start, death line and background")
    act, cave = levels.LEVELS["avz1"], levels.LEVELS["avz1s2"]
    assert list(act["sections"]) == [2] and act["sections"][2] is cave
    assert cave["layout"] == "avz/LayoutSec2.bin" and cave["objects"] == "avz/Objects1.1.bin" and cave["rings"] == "avz/RingsSec1.bin"
    assert cave["palette"] == "avz/PaletteNight.bin" and tuple(cave["start"]) == CAVE_START and cave["player_max_y"] == 0x818
    assert cave["backgrounds"] == ["avz_indoor"] and cave["theme"] == "cave"
    assert (cave["zone"], cave["act"], cave["section"]) == (0, 1, 2) and cave["tiles"] == act["tiles"] and cave["blocks"] == act["blocks"]
    assert "music" not in levels.ZONES[0]["acts"][0]["sections"][2], "the cave's song comes from the INDOOR swap of the sound code, not from a song of its own"
    for key in ("acts1", "acts2"):
        assert not levels.LEVELS[key]["sections"], "the copies of act 1 (the test zones) have no cave: their door has nowhere to go"
    print("  ok")


def check_for_section_builds_a_fresh_level_of_the_cave():
    print("== Level.for_section(n): a new Level (new uid) of that section with its own files; None when the act has no such section")
    g = lc.new_game("avz1")
    act = g.level
    cave = act.for_section(2)
    assert cave is not None and cave.section == 2 and cave.uid != act.uid and cave is not act
    assert cave.theme == "cave" and cave.player_max_y == 0x818 and tuple(cave.start) == CAVE_START
    assert (cave.width, cave.height) != (act.width, act.height) or cave.fg != act.fg, "its own layout"
    assert len(cave.objects) == 51 and len(act.objects) == 146
    assert act.for_section(3) is None and act.for_section(0) is None
    assert g.level.for_section(2).uid != cave.uid, "every call makes a new one"
    assert lc.new_game("acts1").level.for_section(2) is None
    copy_level = __import__("copy").copy(cave)
    assert copy_level.uid == cave.uid, "a copy (what a rewind brings back) is the same level"
    print("  ok")


def check_a_layout_that_uses_chunks_the_table_does_not_have_is_padded_and_says_so():
    print("== a layout with chunk numbers past the chunk table (the cave's act 2 does it) gets empty chunks added and the level says so")
    g = lc.new_game("avz1")
    level = g.level
    n = len(level.chunks)
    level.problems = []
    level.fg[0][0] = n + 3
    level._cover_missing_chunks()
    assert len(level.chunks) >= n + 4 and level.problems and "chunk" in level.problems[-1].lower(), level.problems
    assert level.chunk_at(0, 0) == n + 3
    level.block_word_at(0, 0)
    print("  ", level.problems[-1][:100])


# ---------------------------------------------------------------------------------------------------------------------------------------
# the door and the new level
# ---------------------------------------------------------------------------------------------------------------------------------------
def walk_into_the_door(key="avz1", lives=5, score=1234, rings=7, subtype=None, keep_up=False):
    """A game in `key`, Sonic standing in the door's box with UP pressed (and the door's subtype changed to `subtype` when it is given).
    Returns (game, number of frames until the level changed - or the door said something).  g.desert_level is the level it started in,
    g.stood_at the place Sonic pressed UP at.  keep_up=True leaves UP pressed."""
    g = lc.new_game(key)
    lc.frames(g, 3)
    w = g.world
    w.lives, w.score = lives, score
    oc.teleport(w, DOOR_AT[0] - 6, DOOR_AT[1] + 0x10)
    lc.frames(g, 10)
    w.rings.count = rings
    if subtype is not None:
        kinds(w, "CaveSegmenter")[0].subtype = subtype
    g.audio.sent.clear()
    old = g.desert_level = g.level
    g.stood_at = (w.sonic.x_l, w.sonic.y_l)
    n = 0
    fp.PRESSED.add(fp.K_UP)
    try:
        while n < 200:
            lc.frames(g)
            n += 1
            if g.level is not old or g.world.notice_time > 0 or g.game_mode != main.GAME_MODE_LEVEL:
                break
    finally:
        if not keep_up:
            fp.PRESSED.discard(fp.K_UP)
    return g, n


def check_the_door_starts_the_cave_and_keeps_lives_and_score_but_not_rings_or_time():
    print("== the door: UP in its box -> 62 frames of animation -> the level is rebuilt as section 2 (CurrentIndoorSection = 2) with lives and score kept")
    g, n = walk_into_the_door()
    w = g.world
    print("  level changed after %d frames: %s, section %d, Sonic at %X,%X, lives %d, score %d, rings %d, frame %d" % (
        n, g.level.key, g.level.section, w.sonic.x, w.sonic.y, w.lives, w.score, w.rings.count, w.frame))
    assert 62 <= n <= 64, "the door sees Sonic's animation end in T+62 and the rebuild is at the end of that frame"
    assert g.level.key == "avz1s2" and g.level.section == 2 == w.indoor_section == g.current_section
    assert g.world.level is g.level and g.renderer.level is g.level, "the picture follows the level"
    assert (w.sonic.x, w.sonic.y) == CAVE_START
    assert w.lives == 5 and w.score == 1234, "lives and score are the player's, not the level's"
    assert w.rings.count == 0 and w.frame == 0 and w.time_frames == 0, "rings and time start again, like after any level start"
    assert w.zone_and_act == zones.zone_word(0, 1) == g.current_zone, "the zone and the act do not change: the cave is IN act 1"
    assert w.player_max_y == 0x818 and tuple(g.level.start) == CAVE_START
    lc.frames(g, 4)                                                # (the objects of a level are made in its first frames)
    old_entries = {id(e) for e in g.desert_level.objects}
    new_entries = {id(e) for e in g.level.objects}
    mine = [o.layout for o in w.objects.all() if getattr(o, "layout", None) is not None]
    assert len(mine) >= 3 and all(id(e) in new_entries for e in mine) and not any(id(e) in old_entries for e in mine), "every object that comes from a file comes from the CAVE's file"
    assert not any(type(o).__name__ == "CaveSegmenter" and (o.x, o.y) == DOOR_AT for o in w.objects.all()), "the door is gone with the old level"
    print("  ok")


def check_the_cave_has_its_own_colours_background_and_song():
    print("== the cave: its sprites are drawn in the cave palette (<name>.cave.png), its background is the indoor one, and its song replaces the desert's at the start")
    g, n = walk_into_the_door()
    w = g.world
    g.draw()
    assert sprites.THEME == "cave", sprites.THEME
    assert type(w.background).__name__ == "AvzIndoorBackground", type(w.background).__name__
    ops = g.audio.ops()
    print("  sound right away:", [op for op in ops if op[0] in ("play", "mslot")])
    assert ("play", ids.BGM_FADE) in ops, "the old song fades out first (the level restarts, like after a death)"
    lc.frames(g, 120)
    ops = g.audio.ops()
    slots = [op for op in ops if op[0] == "mslot" and op[1] == ids.BGM_LEVEL]
    print("  after the fade:", [op for op in ops if op[0] in ("play", "mslot")][1:])
    assert slots == [("mslot", ids.BGM_LEVEL, "MusicAVZ"), ("mslot", ids.BGM_LEVEL, ids.MUSIC_INDOOR)], "PlayGameMusic writes the level's song, Level_PlayBgm swaps in the cave's"
    assert ops[-1] == ("play", ids.BGM_LEVEL)
    g2 = lc.new_game("avz1")
    lc.frames(g2, 3)
    g2.draw()
    assert sprites.THEME == "day" and "mslot" in [op[0] for op in g2.audio.ops()] and ("mslot", ids.BGM_LEVEL, ids.MUSIC_INDOOR) not in g2.audio.ops()
    print("  the outdoor level draws in the day colours and never swaps in the cave's song")


def check_after_a_power_up_in_the_cave_the_outdoor_song_comes_back_as_in_the_asm():
    print("== in the cave: the song that comes back after invincibility or the speed shoes is the OUTDOOR one (PlayGameMusic without the Level_PlayBgm swap) - the asm does it, so the port does")
    g, n = walk_into_the_door()
    lc.frames(g, 130)
    w = g.world
    assert ("mslot", ids.BGM_LEVEL, ids.MUSIC_INDOOR) in g.audio.ops(), "(the cave's song is playing)"
    g.audio.sent.clear()
    w.play_music_level()
    lc.frames(g, 2)
    ops = g.audio.ops()
    print("  ", [op for op in ops if op[0] in ("mslot", "play")])
    assert ("mslot", ids.BGM_LEVEL, "MusicAVZ") in ops and ("mslot", ids.BGM_LEVEL, ids.MUSIC_INDOOR) not in ops and ("play", ids.BGM_LEVEL) in ops


def check_the_cave_has_the_death_line_of_the_asm_and_dying_there_restarts_the_cave():
    print("== the cave: Sonic is dead when his y is BELOW $818 (not on it); with lives left the CAVE restarts, not the desert")
    g, n = walk_into_the_door(lives=3)
    w = g.world
    lc.frames(g, 5)
    s = w.sonic
    assert w.lives == 3 and not s.dead and w.player_max_y == 0x818
    s.y_l = (0x818 << 16) | 0xFFFF                                  # y = $818 and a bit: on the line
    s.level_bound()
    assert not s.dead, "on the line is not below it (Sonic_Boundary_Bottom: PlayerMaxYBounds < y)"
    s.y_l = 0x819 << 16                                             # one pixel below it
    s.level_bound()
    assert s.dead, "one pixel below the line he is dead"
    for i in range(900):
        lc.frames(g)
        if g.world.lives == 2 and not g.world.sonic.dead and g.world.frame > 2:
            break
    w = g.world
    print("  then: level %s, section %d, lives %d, Sonic at %X,%X" % (g.level.key, g.level.section, w.lives, w.sonic.x, w.sonic.y))
    assert w.lives == 2 and g.level.key == "avz1s2" and w.indoor_section == g.current_section == 2, "the cave starts again"
    assert abs(w.sonic.x - CAVE_START[0]) < 40, "back at the cave's start"
    assert g.renderer.level is g.level
    desert = lc.new_game("avz1")
    assert desert.world.player_max_y == desert.world.camera.max_y + 0xE0, "the desert has no line of its own: the lowest the camera goes + $E0"


def check_rewinding_across_the_door_brings_back_the_desert_and_its_picture():
    print("== debug rewind across the door: the world comes back as the OUTDOOR level (it is a copy of the same Level, uid kept) and the renderer follows both ways")
    g = lc.new_game("avz1")
    lc.frames(g, 3)
    lc.tap_event(g, fp.K_F1)                                         # the debug mode records one world per frame
    assert g.debug.on
    w = g.world
    oc.teleport(w, DOOR_AT[0] - 6, DOOR_AT[1] + 0x10)
    lc.frames(g, 10)
    desert_level, desert_renderer = g.level, g.renderer
    fp.PRESSED.add(fp.K_UP)
    n = 0
    while g.level is desert_level and n < 200:
        lc.frames(g)
        n += 1
    fp.PRESSED.discard(fp.K_UP)
    assert g.level.key == "avz1s2"
    cave_renderer = g.renderer
    assert cave_renderer is not desert_renderer
    # a rewind inside the cave brings back a COPY of the cave: nothing to follow, the renderer stays
    lc.frames(g, 4)
    g.debug.rewind(2)
    g.follow_level()
    assert g.level.key == "avz1s2" and g.renderer is cave_renderer, "a copy of the same level does not rebuild the renderer"
    # back across the boundary: the desert
    for _ in range(8):
        if not g.debug.history or g.world.level.key == "avz1":
            break
        g.debug.rewind(1)
    g.follow_level()
    print("  after rewinding: %s section %d, renderer is the desert's old one: %s" % (g.level.key, g.current_section, g.renderer.level.key))
    assert g.world.level.key == "avz1" and g.level.key == "avz1" and g.current_section == 0
    assert g.renderer.level is g.level and g.world.indoor_section == 0
    assert g.world.sonic.code.__name__ in ("sonic_door", "control"), "he was in the door when the rewind caught him"


def check_the_cave_after_the_door_plays_exactly_like_the_cave_from_the_level_select():
    print("== the cave reached through the door and the cave started from the menu are the same level: walls, camera limits, rings, objects - Sonic's every frame equal for 400 frames")
    through_the_door, n = walk_into_the_door()
    straight = lc.new_game("avz1s2")

    def snap(g):
        w = g.world
        s, c = w.sonic, w.camera
        rings = w.rings
        return dict(sonic=(s.x_l, s.y_l, s.x_vel, s.y_vel, s.inertia, s.status, s.angle), camera=(c.x, c.y, c.min_x, c.max_x, c.min_y, c.max_y),
                    objects=sorted(type(o).__name__ for o in w.objects.all()), death_line=w.player_max_y, section=w.indoor_section,
                    rings=(rings.perfect_left, rings.collected_total, repr(rings.state)[:400]), level_size=(g.level.width, g.level.height),
                    background=type(w.background).__name__, song=w.level_song)

    assert snap(through_the_door)["rings"] == snap(straight)["rings"] and snap(through_the_door) == snap(straight), "at frame 0"
    first_difference = None
    try:
        for i in range(400):
            fp.PRESSED.discard(fp.K_RIGHT)
            if i >= 100:
                fp.PRESSED.add(fp.K_RIGHT)                    # 100 frames of standing, then running to the right
            lc.frames(through_the_door, 1)
            lc.frames(straight, 1)
            a, b = snap(through_the_door), snap(straight)
            if a != b:
                first_difference = (i, [k for k in a if a[k] != b[k]], {k: (a[k], b[k]) for k in a if a[k] != b[k] and k != "objects"})
                break
    finally:
        fp.PRESSED.discard(fp.K_RIGHT)
    assert first_difference is None, first_difference
    s = through_the_door.world.sonic
    print("  both end at Sonic %X,%X" % (s.x, s.y))
    assert s.x > CAVE_START[0] + 100, "(he did run)"
    for where in ((0xB00, 0x690), (0xC50, 0x2F0), (0x1436 - 0x60, 0x386 + 0x40)):          # the sandworms, the button, the trap door: the objects of the cave
        for g in (through_the_door, straight):
            oc.teleport(g.world, *where)
        lc.frames(through_the_door, 12)
        lc.frames(straight, 12)
        a, b = snap(through_the_door), snap(straight)
        print("  at %X,%X: %d objects (%s ...)" % (where + (len(a["objects"]), ", ".join(sorted(set(a["objects"]))[:5]))))
        assert a == b and len(a["objects"]) > 3, (where, [k for k in a if a[k] != b[k]])


def ctrl_s(g):
    """Ctrl+S goes to the debug mode (the game loop hands every event to it first)."""
    import types
    fp.MODS[0] = fp.KMOD_CTRL
    try:
        g.debug.handle_event(types.SimpleNamespace(type=fp.KEYDOWN, key=fp.K_s))
    finally:
        fp.MODS[0] = 0


def check_ctrl_s_in_the_cave_saves_the_caves_own_file_and_never_touches_the_outdoor_one():
    print("== debug Ctrl+S: the cave (data/avz/Objects1.1.bin) saves Objects1.1.edited.bin; the outdoor level still saves Objects.edited.bin; neither overwrites the other")
    import tempfile
    from engine.level import read_objects
    tmp = tempfile.mkdtemp()
    try:
        os.makedirs(os.path.join(tmp, "data", "avz"))
        outdoor_file = os.path.join(tmp, "data", "avz", "Objects.edited.bin")
        cave_file = os.path.join(tmp, "data", "avz", "Objects1.1.edited.bin")
        open(outdoor_file, "wb").write(b"the outdoor edits of the user")
        g = lc.new_game("avz1s2")
        lc.frames(g, 3)
        real_root, g.root = g.root, tmp
        try:
            lc.tap_event(g, fp.K_F1)
            assert g.debug.on
            ctrl_s(g)
        finally:
            g.root = real_root
        print("  toast:", g.debug.toast_text, "- files:", sorted(os.listdir(os.path.join(tmp, "data", "avz"))))
        assert g.debug.toast_text.startswith("SAVED") and "Objects1.1.edited.bin" in g.debug.toast_text
        assert open(outdoor_file, "rb").read() == b"the outdoor edits of the user", "the outdoor file is not touched"
        saved = read_objects(open(cave_file, "rb").read())
        assert len(saved) == len(g.level.objects) == 51, len(saved)
        g = lc.new_game("avz1")
        lc.frames(g, 3)
        g.root = tmp
        lc.tap_event(g, fp.K_F1)
        ctrl_s(g)
        assert len(read_objects(open(outdoor_file, "rb").read())) == 146, "the outdoor level saves Objects.edited.bin as before"
        assert len(read_objects(open(cave_file, "rb").read())) == 51, "and the cave's file is still the cave's"
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    from game.debug import Debug
    assert [Debug.edited_name(n) for n in ("avz/Objects.bin", "avz/Objects1.1.bin", "sandbox/Objects.bin", "avz/Act 2 Objects.bin", "x/Objects")] == \
        ["Objects.edited.bin", "Objects1.1.edited.bin", "Objects.edited.bin", "Act 2 Objects.edited.bin", "Objects.edited"]


def check_a_door_with_no_section_to_go_to_gives_sonic_back_and_says_why():
    print("== a door that has nowhere to go gives Sonic back where he stood and says why: no such section (a test zone), the end of the demo ($FF)")
    cases = [
        ("acts1", None, "THERE IS NO SECTION 2"),                      # the copy of act 1 has the door but no cave
        ("avz1", 0xFF, "END OF THE DEMO"),
        ("avz1", 5, "THERE IS NO SECTION 6"),                         # the subtype is the section MINUS one
    ]               # ($FE, the special stage, is a game mode of its own now: tests/specialstage_checks.py)
    for key, subtype, text in cases:
        g, n = walk_into_the_door(key, subtype=subtype, keep_up=True)
        w = g.world
        print("  %-5s subtype %-4s -> after %3d frames: %r" % (key, "file" if subtype is None else "%02X" % subtype, n, w.notice_text.replace("\n", " ")))
        assert g.level is g.desert_level and w.notice_text.startswith(text), (key, subtype, w.notice_text)
        lc.frames(g, 1)
        s = w.sonic
        assert (s.x_l, s.y_l) == g.stood_at, "he stands where he went in"
        assert s.code.__name__ == "control" and s.visible and s.x_vel == s.y_vel == 0
        door = kinds(w, "CaveSegmenter")[0]
        assert door.code.__name__ == "watch" and not door.armed
        lc.frames(g, 120)                                              # UP is still held: the door does not take him again
        assert w.sonic.code.__name__ == "control" and w.notice_time < 240 - 100 and g.level is g.desert_level
        fp.PRESSED.discard(fp.K_UP)
        lc.frames(g, 3)
        assert door.armed, "when UP has been let go the door is ready again"
        w.notice_text, w.notice_time = "", 0
        fp.PRESSED.add(fp.K_UP)
        for _ in range(80):
            lc.frames(g)
            if w.notice_time > 0:
                break
        fp.PRESSED.discard(fp.K_UP)
        assert w.notice_text.startswith(text), "and takes him in again (%r)" % w.notice_text


# ---------------------------------------------------------------------------------------------------------------------------------------
# the level select
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_level_select_lists_the_cave_after_act_1_and_start_plays_it():
    print("== level select: Right on Arid Valley goes ACT 1 -> ACT 1 SEC 2 -> ACT 2 -> (round) ACT 1; Start on the section plays the cave with the same zone word")
    g = lc.new_game("avz1", select=True)
    sel = g.level_select
    assert sel.stages(0) == [(1, 0), (1, 2), (2, 0)] and sel.stages(2)[0] == (1, 0)
    assert (sel.row, sel.acts[0], sel.sections[0]) == (0, 1, 0)
    assert sel.selected_level() == "avz1"
    lc.tap(g, fp.K_RIGHT)
    assert (sel.acts[0], sel.sections[0]) == (1, 2) and sel.selected_level() == "avz1s2" and sel.selected_word() == 0x0000 and sel.selected_section() == 2
    surface = fp.Surface((lc.W, lc.H))
    sel.draw(surface)
    from game import levelselect as ls
    label = "< ACT 1 SEC 2 >"
    from engine import pixelfont
    assert lc.shows(surface, lc.W - 14 - pixelfont.text_width(label), ls.LIST_TOP, label, ls.CURSOR, ls.YELLOW), "the act column says SEC 2"
    assert lc.shows(surface, 10, lc.H - ls.FOOT_H + 6, "CURRENT_ZONE = $0000    LEVEL AVZ1S2    SECTION 2", ls.BACKGROUND, ls.CYAN), "the info line says so"
    lc.tap(g, fp.K_RIGHT)
    assert (sel.acts[0], sel.sections[0]) == (2, 0) and sel.selected_level() == "avz2" and sel.selected_word() == 0x0001, "after the cave comes act 2"
    lc.tap(g, fp.K_RIGHT)
    assert (sel.acts[0], sel.sections[0]) == (1, 0), "round the list"
    lc.tap(g, fp.K_LEFT)
    assert (sel.acts[0], sel.sections[0]) == (2, 0), "and back, the other way round"
    lc.tap(g, fp.K_LEFT)
    assert (sel.acts[0], sel.sections[0]) == (1, 2), "and back to the cave"
    lc.start_now(g)
    assert g.game_mode == main.GAME_MODE_LEVEL and g.level.key == "avz1s2" and g.current_section == 2 and g.world.indoor_section == 2
    assert (g.world.sonic.x, g.world.sonic.y) == CAVE_START and g.world.frame == 0 and g.world.lives == 3, "a fresh game, in the cave"
    print("  ok")


def check_L_in_the_cave_opens_the_list_on_the_cave():
    print("== L inside the cave: the list opens with the cursor on ACT 1 SEC 2 (and in the desert on ACT 1)")
    g = lc.new_game("avz1s2")
    lc.frames(g, 5)
    lc.tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT
    sel = g.level_select
    assert (sel.row, sel.acts[0], sel.sections[0]) == (0, 1, 2) and sel.selected_level() == "avz1s2"
    g = lc.new_game("avz1")
    lc.frames(g, 5)
    lc.tap_event(g, fp.K_l)
    assert (g.level_select.acts[0], g.level_select.sections[0]) == (1, 0)
    g = lc.new_game("acts2")
    lc.frames(g, 5)
    lc.tap_event(g, fp.K_l)
    assert g.level_select.row == 2 and g.level_select.acts[2] == 2 and g.level_select.sections[2] == 0
    print("  ok")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the cave's art
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_every_cave_picture_has_the_layout_of_its_day_picture():
    print("== every assets/objects/<name>.cave.png has the size of <name>.png and the JSON says where it is - one file of the same layout, so the frames match")
    import json
    from PIL import Image
    root = os.path.join(ROOT, "assets", "objects")
    names = sorted(f[:-len(".cave.png")] for f in os.listdir(root) if f.endswith(".cave.png"))
    assert len(names) >= 17, names
    for name in names:
        meta = json.load(open(os.path.join(root, name + ".json")))
        assert meta.get("cave_image") == name + ".cave.png", name
        day = Image.open(os.path.join(root, name + ".png"))
        cave = Image.open(os.path.join(root, name + ".cave.png"))
        assert day.size == cave.size, (name, day.size, cave.size)
        assert day.convert("RGBA").tobytes() != cave.convert("RGBA").tobytes(), "%s: a cave picture that is the day picture is no use" % name
    for name in ("sandworm", "springvine", "hanger", "button"):
        assert name in names or name == "button", name
    print("  %d sheets have a cave picture" % len(names))


def check_every_theme_draws_the_picture_of_its_own_file():
    print("== a sheet draws its day picture by day, its night picture at night (the Sonic 4 boss event) and its cave picture in the cave; a sheet with no cave picture keeps its day picture there")
    import json
    import numpy as np
    from PIL import Image
    g = lc.new_game("avz1")
    root = os.path.join(ROOT, "assets", "objects")

    def pixels(img, box):
        a = np.array(img.convert("RGBA").crop(box))
        a[a[..., 3] == 0] = 0                                       # (what is see-through has no colour)
        return a

    def drawn(sheet, name):
        surf, ox, oy = sheet.get(name)
        a = np.array(surf.im.convert("RGBA"))
        a[a[..., 3] == 0] = 0
        return a

    sheet = g.assets.sheet("objects/sandworm")
    files = {t: Image.open(os.path.join(root, "sandworm" + suffix)) for t, suffix in (("day", ".png"), ("night", ".night.png"), ("cave", ".cave.png"))}
    must_differ = ("sandworm_0", "sandworm_3@2", "sandworm_8@2")             # (the frames of line 0 that are only sand are the same in the cave)
    for name in must_differ + ("sandworm_8",):
        f = sheet.frames[name]
        box = (f["x"], f["y"], f["x"] + f["w"], f["y"] + f["h"])
        try:
            for theme in ("day", "night", "cave", "day"):
                sprites.set_theme(theme)
                assert (drawn(sheet, name) == pixels(files[theme], box)).all(), (name, theme)
        finally:
            sprites.set_theme("day")
        if name in must_differ:
            assert not (pixels(files["cave"], box) == pixels(files["day"], box)).all(), "%s: the cave picture is another picture" % name
    plain = [f[:-5] for f in sorted(os.listdir(root)) if f.endswith(".json") and not json.load(open(os.path.join(root, f))).get("cave_image")]
    print("  sheets with no cave picture:", plain)
    assert plain, "(some sheet has no cave picture - their colours do not change)"
    other = g.assets.sheet("objects/" + plain[0])
    name = other.names()[0]
    try:
        sprites.set_theme("cave")
        in_the_cave = drawn(other, name)
        sprites.set_theme("day")
        assert (in_the_cave == drawn(other, name)).all(), "a sheet that has nothing for the cave draws its day picture"
    finally:
        sprites.set_theme("day")
    print("  ok")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the button and the trap door
# ---------------------------------------------------------------------------------------------------------------------------------------
def cave_game():
    g = lc.new_game("avz1s2")
    lc.frames(g, 3)
    return g, g.world


def stand_on_the_button(g, w):
    oc.teleport(w, BUTTON_AT[0] - 0x50, BUTTON_AT[1] - 0x20)
    lc.frames(g, 4)
    b = kinds(w, "ButtonDoor")[0]
    w.sonic.x_l, w.sonic.y_l = b.x << 16, (b.y - 12) << 16
    w.sonic.x_vel = w.sonic.y_vel = 0
    return b


def check_standing_on_the_button_writes_a_one_into_the_trap_doors_entry_and_plays_a_sound():
    print("== button (Obj_ButtonAVZDoor): stand on it -> the entries of id $09 in room ($14, $03) get second subtype 1, its own entry subtype $FF, the pressed picture, a sound")
    g, w = cave_game()
    doors = [e for e in g.level.objects if e.id == 9]
    assert len(doors) == 1 and (doors[0].x, doors[0].y) == TRAP_DOOR_AT and doors[0].subtype2 == 0
    b = stand_on_the_button(g, w)
    assert b.frame == "button_0" and b.layout.subtype == 0
    g.audio.sent.clear()
    for _ in range(10):
        lc.frames(g)
        if b.routine:
            break
    print("  pressed: routine %d, picture %s, entry subtype %02X, door entry second subtype %d, sound %s" % (
        b.routine, b.frame, b.layout.subtype, doors[0].subtype2, [op for op in g.audio.ops() if op[0] == "sslot"]))
    assert b.routine == 1 and b.frame == "button_1" and b.layout.subtype == 0xFF
    assert doors[0].subtype2 == 1
    assert ("sslot", 0xA8, "SoundA8") in g.audio.ops() and ("special", 0xA8) in g.audio.ops(), g.audio.ops()
    # a button that is made again (Sonic walks away and comes back) is only a picture
    oc.teleport(w, BUTTON_AT[0] + 0x400, BUTTON_AT[1] - 0x20)
    lc.frames(g, 5)
    oc.teleport(w, BUTTON_AT[0] - 0x50, BUTTON_AT[1] - 0x20)
    lc.frames(g, 5)
    again = kinds(w, "ButtonDoor")[0]
    assert again is not b and again.frame == "button_1" and again.code.__name__ == "mark_obj_gone"
    print("  and a button that was pressed comes back pressed (and, like the asm, 4 pixels lower: it sank %d)" % (again.y - b.y))
    assert again.y - b.y == 4


def check_the_trap_door_is_a_wall_until_the_button_was_pressed_and_then_swings_open_in_42_frames():
    print("== wooden trap door: closed it is a solid wall of balls ($1B wide, $7F up and down); an entry with second subtype 1 turns it $180 a frame until the angle's high byte is $3F")
    g, w = cave_game()
    oc.teleport(w, TRAP_DOOR_AT[0] - 0x60, TRAP_DOOR_AT[1] + 0x40)
    lc.frames(g, 30)
    d = kinds(w, "WoodenTrapDoor")[0]
    assert d.angle >> 8 == 0, "closed: it stays where it is (the angle is not turned)"
    start_x = w.sonic.x
    for _ in range(150):
        fp.PRESSED.add(fp.K_RIGHT)
        lc.frames(g)
    fp.PRESSED.discard(fp.K_RIGHT)
    wall = d.x - 0x1B
    print("  closed: Sonic pushed against it from x=%X and stopped at x=%X (wall at %X)" % (start_x, w.sonic.x, wall))
    assert w.sonic.x < d.x, "he could not get through"
    assert wall - 0x20 <= w.sonic.x <= wall, (hex(w.sonic.x), hex(wall))
    # now press the button's flag and make the door again
    g, w = cave_game()
    for e in g.level.objects:
        if e.id == 9:
            e.subtype2 = 1
    oc.teleport(w, TRAP_DOOR_AT[0] - 0x60, TRAP_DOOR_AT[1] + 0x40)
    angles = []
    for _ in range(60):
        lc.frames(g)
        ds = kinds(w, "WoodenTrapDoor")
        if ds:
            angles.append(ds[0].angle >> 8)
    d = kinds(w, "WoodenTrapDoor")[0]
    print("  open: angle high byte per frame %s ... ends at %d; balls at %s" % (angles[:6], angles[-1], [(b.x - d.x, b.y - d.y) for b in d.balls][:3]))
    assert angles[-1] == 0x3F and angles == sorted(angles), "it turns until $3F and stops"
    first_full = next(i for i, a in enumerate(angles) if a == 0x3F)
    assert angles[:4] == [0, 1, 3, 4] and first_full == 42, (angles[:4], first_full)       # $180 a frame: byte = 1.5 * frames, $3F after 42
    assert [(b.x - d.x, b.y - d.y) for b in d.balls] == [(15 * (i + 1), 0) for i in range(7)], "a horizontal row to the right of the pivot, 15 pixels apart"
    for _ in range(100):
        fp.PRESSED.add(fp.K_RIGHT)
        lc.frames(g)
    fp.PRESSED.discard(fp.K_RIGHT)
    assert w.sonic.x > d.x + 0x1B, "an open door lets him through (%X)" % w.sonic.x


# ---------------------------------------------------------------------------------------------------------------------------------------
# the zip line
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_zip_line_carries_sonic_along_its_rail_and_drops_him_at_the_end():
    print("== zip line (HangerZip): Sonic on the handle -> it crawls, speeds up along the rail ($810 start), carries him to the end and falls apart")
    g, w = cave_game()
    oc.teleport(w, ZIP_AT[0] - 0x60, ZIP_AT[1] + 0x30)
    lc.frames(g, 6)
    z = kinds(w, "HangerZip")[0]
    assert (z.x, z.y) == ZIP_AT and z.code.__name__ == "wait"
    h = z.pieces[0]
    w.sonic.x_l, w.sonic.y_l = h.x << 16, (h.y + 8) << 16
    w.sonic.x_vel = w.sonic.y_vel = 0
    seen = {}
    xs = []
    for i in range(600):
        lc.frames(g)
        name = z.code.__name__
        seen.setdefault(name, i)
        if z.alive:
            xs.append((w.sonic.x, w.sonic.y))
        if not z.alive:
            break
    print("  code changes at frames:", seen, "- Sonic went from", [hex(v) for v in xs[0]], "to", [hex(v) for v in xs[-1]])
    # (these frame numbers are what the port's code does when it runs - checked against the asm's routines when it was ported)
    assert list(seen) == ["start_moving", "carry", "break_up", "delete"] and (seen["carry"], seen["break_up"]) == (129, 377), seen
    assert seen["carry"] - seen["start_moving"] > 100, "a slow start along the first stretch of the rail"
    assert xs[-1][0] - xs[0][0] > 0x600, "he is carried more than 1500 pixels to the right"
    assert not z.alive
    pieces = kinds(w, "HangerPiece")
    assert len(pieces) == 4 and all(p.code.__name__ == "flicker_move" for p in pieces), "the handle and the strings fly apart as debris"
    s = w.sonic
    assert s.obj_control == 0 and not s.no_animation and s.code.__name__ == "control", "Sonic is his own master again"
    print("  ok")


# ---------------------------------------------------------------------------------------------------------------------------------------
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
