"""Checks of the level select (stage 12): the game mode in main.py, the screen in game/levelselect.py and (Current_zone).w in engine/zones.py.

    python tests/levelselect_checks.py             (runs every check)
    python tests/levelselect_checks.py word        (only the checks whose name contains "word")

No window is needed: pygame is replaced by tests/fake_pygame.py, like in the other checks.  The keys are sent the way pygame sends them: a held key is in
`pygame.key.get_pressed()` (fp.PRESSED), a key that goes down also arrives as a KEYDOWN event (fp.EVENTS).
"""
import contextlib
import io
import os
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

import object_checks as oc  # noqa: E402,F401   (installs the fake pygame)
import fake_pygame as fp  # noqa: E402
import levels  # noqa: E402
import main  # noqa: E402
from audio import ids  # noqa: E402
from engine import pixelfont, zones  # noqa: E402
from game import input as pad  # noqa: E402
from game import levelselect as ls  # noqa: E402
from game.sound import NullAudio  # noqa: E402
from game.levelselect import LevelSelect  # noqa: E402

SHIPPED = list(levels.LEVELS)                       # avz1, avz1s2 (the cave), avz2, scroll1, acts1, acts2, sandbox1, alpha1 ... tango1
ACTS = [k for k in SHIPPED if levels.LEVELS[k]["section"] == 0]     # the levels that are an act (the sections are the others)
N = len(levels.ZONES)                               # 24 zones
W, H = main.W, main.H


# ---------------------------------------------------------------------------------------------------------------------------------------
# what the player does
# ---------------------------------------------------------------------------------------------------------------------------------------
class Spy(NullAudio):
    """The sound player of a test: it keeps what the game sent it.  (It has the other attributes of a player - stats, notes, error, set_volume - from NullAudio,
    because the debug mode's F8 panel reads them.)"""
    alive = True

    def __init__(self):
        self.sent = []

    def send(self, ops):
        if ops:                                  # (the real player ignores empty frames too)
            self.sent.append(list(ops))

    def poll(self):
        pass

    def close(self):
        pass

    def ops(self):
        return [op for frame in self.sent for op in frame]


def new_game(key="avz1", select=False):
    """A Game whose sound player is a Spy from the first moment (Game() makes its sound player inside __init__, so the name main.NullAudio is swapped
    for the time of the call)."""
    fp.PRESSED.clear()
    del fp.EVENTS[:]
    real, main.NullAudio = main.NullAudio, Spy
    try:
        return main.Game(key, level_select=select)
    finally:
        main.NullAudio = real


def down(key):
    """A key goes down: pygame sends the event, and the key is held from now on."""
    fp.EVENTS.append(types.SimpleNamespace(type=fp.KEYDOWN, key=key))
    fp.PRESSED.add(key)


def up(*keys):
    for k in keys:
        fp.PRESSED.discard(k)


def frames(g, count=1):
    for _ in range(count):
        g.tick()


def tap(g, key, held=1):
    """Presses `key`, holds it for `held` frames, lets go and runs one more frame."""
    down(key)
    frames(g, held)
    up(key)
    frames(g)


def tap_event(g, key):
    """A key that only matters as an event (L, PageUp, Esc ...)."""
    fp.EVENTS.append(types.SimpleNamespace(type=fp.KEYDOWN, key=key))
    frames(g)


def choose(g, zone, act=1, section=0):
    """In the level select: the cursor to (zone, act) - or to a section of that act - with the keys a person would use (Home, then Down and Right).
    Right visits the places of a zone in order: act 1, the sections of act 1, act 2 ... and round; each zone remembers where its cursor was left,
    so the number of presses is the distance from there."""
    tap_event(g, fp.K_HOME)
    for _ in range(zone):
        tap(g, fp.K_DOWN)
    stages = g.level_select.stages(zone)
    here = stages.index((g.level_select.acts[zone], g.level_select.sections[zone]))        # (a zone remembers the place it was left on)
    for _ in range((stages.index((act, section)) - here) % len(stages)):
        tap(g, fp.K_RIGHT)
    assert (g.level_select.row, g.level_select.acts[zone], g.level_select.sections[zone]) == (zone, act, section), \
        (g.level_select.row, g.level_select.acts[zone], g.level_select.sections[zone], zone, act, section)


def start(g):
    """Start (Enter) in the level select: down for a frame, up for a frame (the level has run one frame by then)."""
    tap(g, fp.K_RETURN)


def start_now(g):
    """Start goes down for ONE frame - the frame that starts the level, the world has not run a frame yet - and is let go again."""
    down(fp.K_RETURN)
    frames(g)
    up(fp.K_RETURN)


def state(g):
    """What a level has to be the same in when it was started from scratch."""
    w = g.world
    s = w.sonic
    return (w.frame, s.x, s.y, s.x_vel, s.y_vel, s.inertia, s.status, w.camera.x, w.camera.y, w.rings.count, w.score, w.lives, len(w.objects.all()))


def pixel(surface, x, y):
    return surface.im.getpixel((x, y))[:3]


def region(surface, x, y, w, h):
    return [[pixel(surface, xx, yy) for xx in range(x, x + w)] for yy in range(y, y + h)]


# ---------------------------------------------------------------------------------------------------------------------------------------
# (Current_zone).w
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_word_is_the_zone_in_the_high_byte_and_the_act_in_the_low_byte():
    print("== (Current_zone).w: zone in the high byte, act (from 0) in the low byte; every level of the table has one, and it finds the level again")
    assert zones.zone_word(0, 1) == 0x0000 and zones.zone_word(2, 2) == 0x0201 and zones.zone_word(23, 1) == 0x1700 and zones.zone_word(255, 256) == 0xFFFF
    assert zones.split_zone_word(0x0201) == (2, 2) and zones.split_zone_word(0x1700) == (23, 1) and zones.split_zone_word(0xFFFF) == (255, 256)
    assert zones.split_zone_word(0x10201) == (2, 2), "only the low 16 bits are the word"
    seen = {}
    for number, zone in enumerate(levels.ZONES):
        for act in range(1, len(zone["acts"]) + 1):
            word = zones.zone_word(number, act)
            assert word == (number << 8) | (act - 1)
            assert zones.split_zone_word(word) == (number, act)
            key = zones.level_for_word(levels.ZONES, word)
            assert key == zones.level_key(zone["key"], act) and key in levels.LEVELS, (word, key)
            assert (levels.LEVELS[key]["zone"], levels.LEVELS[key]["act"]) == (number, act)
            seen[word] = key
    assert len(seen) == len(ACTS) == 26 and len(levels.LEVELS) == 27 and list(seen.values()) == ACTS, "one word per act, in the order of the table"
    assert zones.level_for_word(levels.ZONES, 0x0000, 2) == "avz1s2" and zones.level_for_word(levels.ZONES, 0x0000, 3) is None, "a section is picked by the word AND its number"
    assert zones.level_for_word(levels.ZONES, 0x0201, 2) is None, "an act that has no such section gives nothing"
    for word in (0x0402, 0x1800, 0xFF00, 0xFFFF, 0x0300 + 1):          # act 3 of a one-act zone, zone 24, zone 255, ..., act 2 of the sandbox zone
        assert zones.level_for_word(levels.ZONES, word) is None, hex(word)
    for bad in [(256, 1), (-1, 1), (0, 0), (0, 257), (True, 1), ("1", 1), (1.0, 1), (0, None)]:
        try:
            zones.zone_word(*bad)
            raise AssertionError("zone_word%r must be refused" % (bad,))
        except ValueError:
            pass
    print("  $0000 avz1, $0201 acts2, $1700 tango1 ...: %d levels, %d words, all different; words the table has no level for give None; 8 wrong arguments refused" % (len(seen), len(seen)))


# ---------------------------------------------------------------------------------------------------------------------------------------
# the list
# ---------------------------------------------------------------------------------------------------------------------------------------
def fresh_select(table=None, word=0, held=()):
    sel = LevelSelect(table or levels.ZONES)
    fp.PRESSED.clear()
    fp.PRESSED.update(held)
    sel.enter(word, fp.key.get_pressed())
    return sel


def step(sel, *held, count=1):
    """`count` frames of the screen with these keys held; the last answer."""
    out = None
    for _ in range(count):
        fp.PRESSED.clear()
        fp.PRESSED.update(held)
        out = sel.step(fp.key.get_pressed())
    return out


def on_screen(sel):
    return 0 <= sel.top <= max(0, sel.count - sel.visible) and sel.top <= sel.row < sel.top + sel.visible


def check_the_cursor_moves_like_a_menu_and_a_held_direction_repeats():
    print("== the list: Up / Down move the cursor one zone per press, a held direction repeats after a pause, the list goes round and scrolls")
    sel = fresh_select()
    assert sel.row == 0 and sel.visible < N, (sel.visible, N)
    assert step(sel) is None and sel.row == 0
    step(sel, fp.K_DOWN)
    assert sel.row == 1
    step(sel)
    step(sel, fp.K_DOWN)
    assert sel.row == 2, "one press = one zone"
    step(sel, fp.K_UP)
    assert sel.row == 1
    # a held direction: the frame it goes down, then nothing for REPEAT_FIRST frames, then every REPEAT_EVERY frames
    sel = fresh_select()
    rows = []
    for k in range(60):
        step(sel, fp.K_DOWN)
        rows.append(sel.row)
    moved_at = [k for k in range(60) if rows[k] != (rows[k - 1] if k else 0)]
    assert moved_at == [0] + list(range(ls.REPEAT_FIRST, 60, ls.REPEAT_EVERY)), moved_at
    assert sel.row == len(moved_at) == 15, sel.row
    # both directions at once: nothing moves
    sel = fresh_select(word=zones.zone_word(5, 1))
    step(sel, fp.K_UP, fp.K_DOWN, count=40)
    assert sel.row == 5
    # W and S are the same buttons as the arrows
    step(sel, fp.K_s)
    assert sel.row == 6
    step(sel)
    step(sel, fp.K_w)
    assert sel.row == 5
    # it goes round, and the list scrolls so that the cursor is always on the screen
    sel = fresh_select()
    step(sel, fp.K_UP)
    assert sel.row == N - 1 and sel.top == N - sel.visible and on_screen(sel), (sel.row, sel.top)
    step(sel)
    step(sel, fp.K_DOWN)
    assert sel.row == 0 and sel.top == 0 and on_screen(sel)
    for lap in range(2):
        for _ in range(N):
            step(sel)
            step(sel, fp.K_DOWN)
            assert on_screen(sel), (sel.row, sel.top, sel.visible)
    for _ in range(N + 3):
        step(sel)
        step(sel, fp.K_UP)
        assert on_screen(sel), (sel.row, sel.top)
    print("  one press = one zone; a held key moves at frame 0, %d, %d, %d ... (%d zones in 60 frames); Up on the first zone lands on the last and Down goes back; "
          "the cursor stayed on the screen for 2 laps down and 1 up" % (ls.REPEAT_FIRST, ls.REPEAT_FIRST + ls.REPEAT_EVERY, ls.REPEAT_FIRST + 2 * ls.REPEAT_EVERY, 15))


def check_page_keys_home_end_and_the_act_keys():
    print("== the list: PageUp / PageDown / Home / End, and Left / Right choose the act of the zone (each zone remembers its own)")
    sel = fresh_select()
    page = sel.visible - 1
    sel.key_down(fp.K_PAGEDOWN)
    assert sel.row == page and on_screen(sel)
    sel.key_down(fp.K_PAGEDOWN)
    sel.key_down(fp.K_PAGEDOWN)
    assert sel.row == N - 1 and on_screen(sel), "PageDown stops at the last zone (it does not go round)"
    sel.key_down(fp.K_PAGEUP)
    assert sel.row == N - 1 - page and on_screen(sel)
    sel.key_down(fp.K_HOME)
    assert sel.row == 0 and sel.top == 0
    sel.key_down(fp.K_PAGEUP)
    assert sel.row == 0, "PageUp stops at the first zone"
    sel.key_down(fp.K_END)
    assert sel.row == N - 1 and sel.top == N - sel.visible
    sel.key_down(fp.K_F5)                                           # a key the screen does not use
    assert sel.row == N - 1
    # the acts: zone 2 has two
    sel = fresh_select(word=zones.zone_word(2, 1))
    assert sel.selected_word() == 0x0200 and sel.selected_level() == "acts1"
    step(sel, fp.K_RIGHT)
    assert sel.selected_word() == 0x0201 and sel.selected_level() == "acts2"
    step(sel)
    step(sel, fp.K_RIGHT)
    assert sel.selected_word() == 0x0200, "after the last act it goes round"
    step(sel)
    step(sel, fp.K_LEFT)
    assert sel.selected_word() == 0x0201, "Left goes the other way round"
    step(sel)
    step(sel, fp.K_d)
    assert sel.selected_word() == 0x0200, "D = Right"
    step(sel)
    step(sel, fp.K_a)
    assert sel.selected_word() == 0x0201, "A = Left"
    step(sel)
    step(sel, fp.K_DOWN)                                            # on to the sandbox zone, which has one act: Left / Right do nothing
    assert sel.row == 3 and sel.selected_word() == 0x0300
    step(sel)
    step(sel, fp.K_RIGHT)
    step(sel)
    step(sel, fp.K_LEFT)
    assert sel.selected_word() == 0x0300
    step(sel)
    step(sel, fp.K_UP)
    assert sel.row == 2 and sel.selected_word() == 0x0201, "zone 2 remembered act 2"
    # entering with a word puts the cursor there
    sel.enter(zones.zone_word(17, 1))
    assert sel.row == 17 and sel.selected_word() == 0x1100 and on_screen(sel)
    sel.enter(zones.zone_word(2, 2))
    assert sel.row == 2 and sel.acts[2] == 2
    sel.enter(0x7F03)                                               # a word the table has nothing for: the nearest the screen can show
    assert sel.row == N - 1 and sel.acts[N - 1] == 1 and on_screen(sel) and sel.selected_level() == "tango1"
    sel.enter(0x0209)
    assert sel.acts[2] == 2
    print("  PageDown / PageUp move %d zones and stop at the ends, Home / End jump; zone 2 goes act 1 -> 2 -> 1 with Right, Left and D / A, a one-act zone ignores them, "
          "and the act chosen for a zone is still there when you come back" % page)


def check_start_chooses_and_buttons_that_were_already_down_do_not():
    print("== Start (Enter) and every jump button choose the zone; a button that was already down when the screen opened is not a press")
    for name, key in (("Enter", fp.K_RETURN), ("Space", fp.K_SPACE), ("Z", fp.K_z), ("X", fp.K_x), ("C", fp.K_c)):
        sel = fresh_select(word=zones.zone_word(2, 2))
        assert step(sel) is None
        assert step(sel, key) == 0x0201, name
        assert step(sel, key) is None, "%s: holding it does not choose again" % name
        assert step(sel) is None
        assert step(sel, key) == 0x0201, "%s: pressed again" % name
    for name, key in (("Enter", fp.K_RETURN), ("Space", fp.K_SPACE)):
        sel = fresh_select(word=zones.zone_word(7, 1), held=(key,))
        assert step(sel, key, count=30) is None, "%s was down when the screen opened" % name
        assert step(sel) is None
        assert step(sel, key) == 0x0700, name
    sel = fresh_select(word=zones.zone_word(7, 1), held=(fp.K_DOWN,))      # a direction that is down when the screen opens does not move the cursor at once
    step(sel, fp.K_DOWN)
    assert sel.row == 7
    step(sel)
    step(sel, fp.K_DOWN)
    assert sel.row == 8
    for key in (fp.K_UP, fp.K_DOWN, fp.K_LEFT, fp.K_RIGHT):                   # the direction keys alone never choose
        sel = fresh_select()
        assert step(sel, key) is None
    print("  Enter, Space, Z, X and C each choose on the frame they go down, once; a button held while the screen opened chooses nothing until it is pressed again")


def check_a_table_of_any_size_works():
    print("== the list works for a table of 1, 3, 24, 60 and 300 zones (the zone number is one byte: the 300 are cut at 256)")

    def table(count):
        return [dict(key="z%d" % i, name="Zone number %d" % i, acts=[{}] * (1 + i % 3)) for i in range(count)]
    for count in (1, 3, 24, 60, 300):
        sel = fresh_select(table(count))
        assert sel.count == min(count, 256)
        for _ in range(sel.count + 2):
            step(sel)
            step(sel, fp.K_DOWN)
            assert on_screen(sel), (count, sel.row, sel.top)
        sel.key_down(fp.K_END)
        assert sel.row == sel.count - 1 and on_screen(sel)
        last_acts = len(sel.zones[sel.row]["acts"])
        for _ in range(last_acts):
            step(sel)
            step(sel, fp.K_RIGHT)
        assert sel.selected_word() == (sel.count - 1) << 8, "the acts go round"
        surface = fp.Surface((W, H))
        sel.draw(surface)
        sel.key_down(fp.K_HOME)
        sel.draw(surface)
    print("  the cursor stays on the screen in every size, End goes to the last zone, the acts go round, and the picture is drawn")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the picture
# ---------------------------------------------------------------------------------------------------------------------------------------
def bar_rows(surface, x=7):
    """The y of every pixel line of the cursor bar (the column x is inside the bar, left of every letter)."""
    return [y for y in range(surface.get_height()) if pixel(surface, x, y) == ls.CURSOR]


def shows(surface, x, y, text, ground, ink, scale=1):
    """True when the box at (x, y) of `surface` looks exactly like `text` drawn by the pixel font alone on a plain `ground` (with its shadow)."""
    w = pixelfont.text_width(text, scale) + 2 * scale
    h = pixelfont.GLYPH_H * scale + scale
    alone = fp.Surface((w, h))
    alone.fill(ground)
    pixelfont.draw_text(alone, text, 0, 0, ink, scale)
    return region(surface, x, y, w, h) == region(alone, 0, 0, w, h)


def check_the_picture_shows_the_zones_the_cursor_the_word_and_the_help():
    print("== the picture: the title, every zone with its number and name, the cursor bar, the scroll bar, the word Start writes, the help")
    for width in (400, 320):
        sel = LevelSelect(levels.ZONES, width, H)
        sel.enter(zones.zone_word(2, 2), fp.key.get_pressed())
        surface = fp.Surface((width, H))
        assert sel.draw(surface) is surface and surface.get_size() == (width, H)
        assert pixel(surface, width - 20, 100) in (ls.BACKGROUND, ls.CURSOR) and pixel(surface, 3, 100) == ls.BACKGROUND
        # the title
        assert shows(surface, 10, 4, "LEVEL SELECT", ls.BAR, ls.YELLOW, 2), "title"
        # the cursor bar: exactly the 9 lines of the row of the cursor
        row_y = ls.LIST_TOP + (sel.row - sel.top) * ls.ROW_H
        assert bar_rows(surface) == list(range(row_y - 1, row_y - 1 + ls.ROW_H)), (bar_rows(surface), row_y)
        # every row on the screen: its number and name in the right colour, the act at the right
        for i in range(sel.top, sel.top + sel.visible):
            y = ls.LIST_TOP + (i - sel.top) * ls.ROW_H
            selected = i == sel.row
            ground = ls.CURSOR if selected else ls.BACKGROUND
            ink = ls.YELLOW if selected else ls.WHITE
            number = "$%02X" % i
            assert shows(surface, 22, y, number, ground, ink if selected else ls.GREY), number
            name = levels.ZONES[i]["name"].upper()
            assert shows(surface, ls.NAME_X, y, name, ground, ink), name
            many = len(sel.stages(i)) > 1                          # acts AND sections: Left / Right have somewhere to go
            label = "ACT %d" % sel.acts[i] + (" SEC %d" % sel.sections[i] if sel.sections[i] else "")
            act = ("< %s >" if selected and many else "%s") % label
            assert shows(surface, width - 14 - pixelfont.text_width(act), y, act, ground, ink if (many or selected) else ls.DIM), act
        # the line that says what Start writes, and the help
        foot = H - ls.FOOT_H
        assert shows(surface, 10, foot + 6, "CURRENT_ZONE = $0201    LEVEL ACTS2", ls.BACKGROUND, ls.CYAN), "info line"
        for line, dy in (("UP DOWN: ZONE    LEFT RIGHT: ACT", 18), ("ENTER OR JUMP: PLAY    ESC: QUIT", 28)):
            assert shows(surface, 10, foot + dy, line, ls.BACKGROUND, ls.GREY), line
        # the scroll bar: a thumb that is at the top while the list is at the top and at the bottom when it is at the bottom
        track_top, track_h = ls.LIST_TOP - 1, sel.visible * ls.ROW_H
        thumb = [y for y in range(track_top, track_top + track_h) if pixel(surface, width - 8, y) == ls.GREY]
        assert thumb and thumb[0] >= track_top and thumb[-1] < track_top + track_h
        sel.key_down(fp.K_END)
        sel.draw(surface)
        thumb_end = [y for y in range(track_top, track_top + track_h) if pixel(surface, width - 8, y) == ls.GREY]
        assert thumb_end[-1] == track_top + track_h - 1 and thumb_end[0] > thumb[0], (thumb, thumb_end)
        assert len(thumb) == len(thumb_end) >= 6
    # a list that fits has no scroll bar
    short = LevelSelect(levels.ZONES[:5])
    surface = fp.Surface((W, H))
    short.draw(surface)
    assert not [y for y in range(H) if pixel(surface, W - 8, y) == ls.GREY]
    print("  400 and 320 pixels wide: title, %d rows with number / name / act in the colours of a chosen and a not chosen row, the bar covers exactly the %d lines of the cursor row, "
          "the word and the level of the cursor, the two help lines, and a scroll bar that follows the list (none when the list fits)" % (sel.visible, ls.ROW_H))


def check_a_long_name_is_cut_and_the_cursor_row_follows_the_list():
    print("== the picture: a name that is too long is cut with two dots before it reaches the act, and the cursor bar follows the cursor down the list")
    table = [dict(key="a", name="A name that is much too long for any screen of this size " * 2, acts=[{}, {}]), dict(key="b", name="Short", acts=[{}])]
    for width in (400, 320):
        sel = LevelSelect(table, width, H)
        sel.enter(0, fp.key.get_pressed())
        surface = fp.Surface((width, H))
        sel.draw(surface)
        act_left = width - 14 - pixelfont.text_width("< ACT 9 SEC 9 >")
        chars = (act_left - ls.NAME_X - 8) // pixelfont.ADVANCE
        shown = ("A NAME THAT IS MUCH TOO LONG FOR ANY SCREEN OF THIS SIZE " * 2)[:chars - 2] + ".."
        assert shows(surface, ls.NAME_X, ls.LIST_TOP, shown, ls.CURSOR, ls.YELLOW)
        assert all(pixel(surface, x, ls.LIST_TOP + y) == ls.CURSOR for x in range(act_left - 7, act_left - 1) for y in range(7)), "the gap before the act column is empty"
    sel = fresh_select()
    surface = fp.Surface((W, H))
    for expected_row in range(0, N):
        sel.draw(surface)
        y = ls.LIST_TOP + (sel.row - sel.top) * ls.ROW_H
        assert bar_rows(surface) == list(range(y - 1, y - 1 + ls.ROW_H)), (sel.row, sel.top, bar_rows(surface))
        step(sel)
        step(sel, fp.K_DOWN)
    print("  the cut name ends in .. and leaves the gap before the act column empty (400 and 320 wide); the bar was on the right row for all %d cursor positions, scrolled or not" % N)


# ---------------------------------------------------------------------------------------------------------------------------------------
# the game mode
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_game_starts_in_the_level_mode_like_before():
    print("== main.Game(): no flag = the level mode in act 1 of zone 0, exactly as before; the word is the world's")
    g = new_game()
    assert g.game_mode == main.GAME_MODE_LEVEL == 0 and main.GAME_MODE_LEVEL_SELECT == 1
    assert (g.level.key, g.current_zone, g.world.zone_and_act) == ("avz1", 0x0000, 0x0000)
    assert g.MODE_TICKS == {0: "tick_level", 1: "tick_level_select", 2: "tick_special_stage"} and all(callable(getattr(g, n)) for n in g.MODE_TICKS.values())   # (the third mode: stage 15)
    assert main.GAME_MODE_SPECIAL_STAGE == 2
    frame = g.world.frame
    frames(g, 5)
    assert g.world.frame == frame + 5 and g.game_mode == main.GAME_MODE_LEVEL, "the level runs"
    assert not main.wants_level_select(["main.py"]) and not main.wants_level_select(["main.py", "--zone", "3"])
    assert main.wants_level_select(["main.py", "--level-select"]) and main.wants_level_select(["main.py", "--zone", "3", "--level-select"])
    # config.py: START_IN_LEVEL_SELECT makes a plain python main.py open the list; a level that was asked for still plays; the flag opens it whatever the line says
    import config
    assert config.START_IN_LEVEL_SELECT is False, "the shipped config.py plays Arid Valley at once"
    try:
        config.START_IN_LEVEL_SELECT = True
        assert main.wants_level_select(["main.py"]) and main.wants_level_select(["main.py", "--no-sound"]) and main.wants_level_select(["main.py", "--level-select", "--zone", "3"])
        for asked in (["--zone", "3"], ["--act", "2"], ["--level", "acts2"], ["--zone", "2", "--act", "2"]):
            assert not main.wants_level_select(["main.py"] + asked), asked
        del config.START_IN_LEVEL_SELECT                         # a config.py from before this stage has no such line: the game still starts
        assert not main.wants_level_select(["main.py"]) and main.wants_level_select(["main.py", "--level-select"])
    finally:
        config.START_IN_LEVEL_SELECT = False
    for key in SHIPPED:
        gg = main.Game(key)
        number, act = zones.split_zone_word(gg.current_zone)
        assert (gg.game_mode, gg.level.zone, gg.level.act) == (0, number, act) and gg.world.zone_and_act == gg.current_zone == zones.zone_word(gg.level.zone, gg.level.act), key
    print("  avz1 starts in mode 0 with Current_zone $0000 and runs; --level-select is seen by wants_level_select; all %d levels know their word when they start" % len(SHIPPED))


def check_the_level_select_flag_opens_the_list_with_the_cursor_on_the_level():
    print("== main.Game(level_select=True): the game mode is the level select, the level waits, nothing plays, the cursor is on the level that was asked for")
    for key in ("avz1", "alpha1", "acts2", "tango1"):
        g = new_game(key, select=True)
        word = g.world.zone_and_act
        assert g.game_mode == main.GAME_MODE_LEVEL_SELECT and g.level_select.selected_word() == word == g.current_zone, key
        assert g.level_select.selected_level() == key and on_screen(g.level_select)
        frame = g.world.frame
        frames(g, 40)
        assert g.world.frame == frame and g.game_mode == main.GAME_MODE_LEVEL_SELECT, "the level is kept but not run"
        assert fp.CAPTION[0] == "Conquest - Level select (Python port)", fp.CAPTION[0]
        assert g.audio.ops() == [("play", ids.BGM_STOP)], g.audio.ops()
    # what the command line makes of it
    assert main.pick_level(["main.py", "--level-select", "--zone", "17"]) == "november1"
    assert main.pick_level(["main.py", "--level-select", "--level", "acts2"]) == "acts2"
    assert main.pick_level(["main.py", "--level-select"]) == "avz1"
    try:
        main.pick_level(["main.py", "--zone", "--level-select"])
        raise AssertionError("a --zone without a value must stop")
    except SystemExit as exc:
        assert "--zone needs a value" in str(exc)
    shot = new_game("november1", select=True)
    frames(shot)
    assert shot.level_select.row == 17
    print("  avz1, alpha1, acts2 and tango1: the list opens on that zone (and act), 40 frames pass without the world moving, the window title says Level select, the sound player was told to stop all sound once; "
          "--level-select --zone 17 opens on November")


def check_start_loads_the_zone_the_word_says_and_it_is_a_fresh_game():
    print("== Start: (Current_zone).w := the chosen word, the level of that word starts from scratch (frame 0, 3 lives, no rings, a new debug mode)")
    g = new_game("avz1", select=True)
    choose(g, 4)
    assert g.level_select.selected_word() == 0x0400
    start_now(g)
    assert g.game_mode == main.GAME_MODE_LEVEL and g.current_zone == 0x0400 == g.world.zone_and_act
    assert (g.level.key, g.level.name, g.world.zone, g.world.act) == ("alpha1", "Test Zone Alpha Act 1", 4, 1), g.level.name
    assert fp.CAPTION[0] == "Conquest - Test Zone Alpha Act 1 (Python port)", fp.CAPTION[0]
    assert g.world.frame == 0 and (g.world.sonic.x, g.world.sonic.y) == tuple(g.level.start) == (0x100, 0x1C0), (g.world.frame, g.world.sonic.x, g.world.sonic.y)
    assert g.world.lives == 3 and g.world.score == 0 and g.world.rings.count == 0 and not g.debug.on and not g.paused
    first = g.world.frame
    frames(g, 10)
    assert g.world.frame == first + 10, "the new level runs"
    # act 2 of zone 2
    tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT and g.level_select.selected_word() == 0x0400, "the cursor is where you were"
    choose(g, 2, 2)
    assert g.level_select.selected_word() == 0x0201
    start(g)
    assert (g.level.key, g.current_zone, g.world.zone, g.world.act) == ("acts2", 0x0201, 2, 2)
    # the first frames of the new level start its song
    ops = g.audio.ops()
    assert ("play", ids.BGM_LEVEL) in ops, ops
    print("  alpha1 ($0400) then acts2 ($0201): the level, its window title, zone and act, 3 lives, 0 rings and a debug mode that is off; it runs; the cursor opened on the zone left")


def check_every_level_has_its_own_name_in_the_window_title():
    print("== the window title of every level says that level's own name (the flat zones used to say 'Arid Valley Zone Act 1')")
    names = {}
    for key, spec in levels.LEVELS.items():
        names.setdefault(spec["name"], []).append(key)
        g = new_game(key)
        assert fp.CAPTION[0] == "Conquest - %s (Python port)" % spec["name"] == "Conquest - %s (Python port)" % g.level.name, (key, fp.CAPTION[0])
    assert all(len(keys) == 1 for keys in names.values()), {n: k for n, k in names.items() if len(k) > 1}
    for number, zone in enumerate(levels.ZONES[4:], 4):
        assert levels.LEVELS[zones.level_key(zone["key"], 1)]["name"] == zone["name"] + " Act 1", zone["key"]
    assert levels.LEVELS["avz1"]["name"] == "Arid Valley Zone Act 1"
    assert "name" in levels.AVZ_ACT1 and levels.zone_act("xyz").get("name") is None and levels.zone_act("xyz", name="Mine")["name"] == "Mine"
    print("  %d levels, %d different names; zones 4 - 23 are called '<zone name> Act 1'; zone_act() leaves the name out unless it is given" % (len(names), len(names)))


def check_every_level_can_be_reached_from_the_menu_with_the_keys_a_person_uses():
    print("== every one of the %d levels: Home, Down x zone, Right x (act - 1), Enter -> that level runs; L goes back to the list" % len(SHIPPED))
    g = new_game("avz1", select=True)
    for key in SHIPPED:
        spec = levels.LEVELS[key]
        assert g.game_mode == main.GAME_MODE_LEVEL_SELECT
        choose(g, spec["zone"], spec["act"], spec["section"])
        start_now(g)
        assert g.game_mode == main.GAME_MODE_LEVEL and g.level.key == key, (key, g.level.key)
        assert g.current_zone == g.world.zone_and_act == zones.zone_word(spec["zone"], spec["act"]), key
        assert g.current_section == g.level.section == spec["section"], key
        assert (g.world.zone, g.world.act) == (spec["zone"], spec["act"])
        where = tuple(spec.get("tunnel_start") or spec["start"])           # (act 2 of Arid Valley starts Sonic in its tunnel: levels.py tunnel_start)
        assert g.world.frame == 0 and (g.world.sonic.x, g.world.sonic.y) == where, (key, g.world.sonic.x, g.world.sonic.y, where)
        frames(g, 20)
        assert g.world.frame == 20 and g.world.sonic.alive and not g.world.game_over, key
        g.draw()
        tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT
    print("  %s: all reached, started, run for 20 frames and drawn; L went back to the list each time" % ", ".join(SHIPPED[:3] + ["..."] + SHIPPED[-2:]))


def check_L_leaves_a_level_stops_the_sound_and_does_not_leave_a_pause_behind():
    print("== L in a level: the list opens on the level you were in, the sound stops (and a pause is lifted first), the world waits; Esc and the window's close box quit")
    g = new_game("acts2")
    frames(g, 30)
    assert g.world.frame == 30
    g.audio.sent.clear()
    tap_event(g, fp.K_RETURN)                                   # Start: pause
    assert g.paused
    g.audio.sent.clear()
    fp.PRESSED.discard(fp.K_RETURN)
    tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT and not g.paused
    assert g.audio.ops() == [("unpause",), ("play", ids.BGM_STOP)], g.audio.ops()
    assert g.level_select.selected_word() == 0x0201
    assert g.world.frame == 30, "the world did not run after the key"
    frames(g, 20)
    assert g.world.frame == 30
    # the debug mode does not take the key
    g = new_game("alpha1")
    tap_event(g, fp.K_F1)
    assert g.debug.on
    tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT, "L works with the debug mode on"
    # ... but the F8 sound-test panel of the debug mode takes the keys: L does nothing there, and works again when the panel is closed
    g = new_game("alpha1")
    tap_event(g, fp.K_F1)
    tap_event(g, fp.K_F8)
    assert g.debug.show_sound
    tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL and g.debug.show_sound, "L does nothing while the F8 panel is open"
    tap_event(g, fp.K_F8)
    assert not g.debug.show_sound
    tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT, "L works again when the panel is closed"
    # F11 in the list, then Esc quits
    full = g.fullscreen
    tap_event(g, fp.K_F11)
    assert g.fullscreen != full and g.game_mode == main.GAME_MODE_LEVEL_SELECT
    tap_event(g, fp.K_F11)
    tap_event(g, fp.K_ESCAPE)
    assert not g.running
    g = new_game("alpha1")
    fp.EVENTS.append(types.SimpleNamespace(type=fp.QUIT))
    frames(g)
    assert not g.running
    g = new_game("alpha1", select=True)
    fp.EVENTS.append(types.SimpleNamespace(type=fp.QUIT))
    frames(g)
    assert not g.running
    # F1 and Enter in the list do nothing to a level that is not running; Enter chooses
    g = new_game("alpha1", select=True)
    tap_event(g, fp.K_F1)
    assert not g.debug.on and g.game_mode == main.GAME_MODE_LEVEL_SELECT
    print("  acts2 paused -> L: unpause + stop-all-sound sent in that order, pause flag cleared, cursor on $0201, world frozen at frame 30; works with the debug mode on; F11 and Esc and the close box work in the list; F1 does not open the debug mode there")


def check_the_window_shows_the_list_and_nothing_of_the_debug_mode():
    print("== the window in the level select mode is the list scaled up - the debug overlay of the level you left is not on it - and a new level starts with the debug mode off")
    S = main.SCALE
    g = new_game("alpha1")
    tap_event(g, fp.K_F1)
    tap_event(g, fp.K_F4)                                       # object boxes + the debug panel: the window changes with the mode on
    assert g.debug.on
    g.draw()
    in_level = region(fp.display_surface, 0, 0, 60, 60)
    tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT
    g.draw()
    expected = fp.transform.scale(g.level_select.draw(fp.Surface((W, H))), (W * S, H * S))
    assert fp.display_surface.get_size() == (W * S, H * S)
    assert fp.display_surface.im.convert("RGB").tobytes() == expected.im.convert("RGB").tobytes(), "the window is the list picture, scaled"
    assert region(fp.display_surface, 0, 0, 60, 60) != in_level
    choose(g, 6)
    start_now(g)
    assert g.level.key == "charlie1" and not g.debug.on, "a level started from the list has the debug mode off"
    print("  with the debug mode on and its panel showing, L gives a window that is exactly the list picture x%d (%dx%d pixels); the next level starts with the debug mode off" % (S, W * S, H * S))


def check_a_level_started_from_the_menu_plays_exactly_like_one_started_from_the_command_line():
    print("== a level started from the list is a fresh one: 150 frames with the same buttons end in the same state as main.Game('alpha1') run from the start")
    def run(g, count=150):
        trace = []
        for f in range(count):
            fp.PRESSED.clear()
            if f >= 20:
                fp.PRESSED.add(fp.K_RIGHT)
            if f % 40 == 30:
                fp.PRESSED.add(fp.K_SPACE)
            g.tick()
            trace.append(state(g))
        fp.PRESSED.clear()
        return trace
    reference = run(new_game("alpha1"))
    g = new_game("avz1")                                        # Arid Valley first: its objects, rings and score must not leak into the next level
    fp.PRESSED.clear()
    fp.PRESSED.add(fp.K_RIGHT)
    frames(g, 120)
    g.world.rings.count = 77
    g.world.score = 12340
    g.world.lives = 1
    up(fp.K_RIGHT)
    tap_event(g, fp.K_l)
    choose(g, 4)
    start_now(g)
    assert g.level.key == "alpha1" and g.world.frame == 0
    after_menu = run(g)
    assert after_menu == reference, next((i, a, b) for i, (a, b) in enumerate(zip(after_menu, reference)) if a != b)
    # and back into Arid Valley: the same as a fresh game of it
    ref_avz = run(new_game("avz1"), 120)
    tap_event(g, fp.K_l)
    choose(g, 0)
    start_now(g)
    assert g.level.key == "avz1" and g.world.lives == 3 and g.world.rings.count == 0 and g.world.score == 0 and g.world.frame == 0
    assert run(g, 120) == ref_avz
    print("  Arid Valley (with 77 rings, 1 life, 12340 points) -> alpha1: 150 frames identical to a fresh alpha1; -> Arid Valley again: 120 frames identical to a fresh avz1")


def check_the_level_song_starts_again_and_the_menu_is_silent():
    print("== sound: the list stops the music, the level you choose starts its own song (the same commands a fresh game of it sends), the list itself sends nothing")
    ref = new_game("acts2")
    frames(ref, 2)
    wanted = [op for op in ref.audio.ops() if op[0] in ("pitch", "mslot", "play")]
    assert ("play", ids.BGM_LEVEL) in wanted
    g = new_game("avz1")
    frames(g, 5)
    g.audio.sent.clear()
    tap_event(g, fp.K_l)
    stop = g.audio.ops()
    g.audio.sent.clear()
    frames(g, 60)
    assert g.audio.ops() == [], "60 frames of the list say nothing to the sound player"
    choose(g, 2, 2)
    g.audio.sent.clear()
    start(g)
    frames(g, 2)
    got = [op for op in g.audio.ops() if op[0] in ("pitch", "mslot", "play")]
    assert got == wanted, (got, wanted)
    assert stop == [("play", ids.BGM_STOP)]
    print("  L sends stop-all-sound; 60 frames of the list send nothing; Start on acts2 sends %s" % (wanted,))


def check_a_button_held_when_the_level_starts_is_not_a_new_press():
    print("== a button that is still down when the level starts is not a new press (Sonic does not jump at frame 0 because Enter or Space chose the zone)")
    g = new_game("avz1", select=True)
    choose(g, 4)
    down(fp.K_SPACE)
    frames(g)
    assert g.game_mode == main.GAME_MODE_LEVEL and g.level.key == "alpha1"
    assert g.world.pad.pressed & pad.JUMP == 0 and g.world.pad.held & pad.JUMP, "the jump button chose the zone: it was a press for the list, not for Sonic"
    for _ in range(4):                                          # the first frames of the level: still held, never pressed
        frames(g)
        assert g.world.pad.pressed & pad.JUMP == 0 and g.world.pad.held & pad.JUMP, g.world.frame
    up(fp.K_SPACE)
    frames(g)
    assert g.world.pad.held & pad.JUMP == 0
    down(fp.K_SPACE)                                            # (a new press is a press)
    frames(g)
    assert g.world.pad.pressed & pad.JUMP, "a jump button that goes down in the level is a press"
    up(fp.K_SPACE)
    # and a jump button held while L is pressed does not choose at once
    g = new_game("alpha1")
    down(fp.K_SPACE)
    frames(g, 3)
    tap_event(g, fp.K_l)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT
    frames(g, 5)
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT, "Space was down when the list opened: it chooses nothing"
    up(fp.K_SPACE)
    frames(g)
    tap(g, fp.K_SPACE)
    assert g.game_mode == main.GAME_MODE_LEVEL and g.level.key == "alpha1"
    print("  Space held while choosing: Sonic's pad shows it held, not pressed; Space held while pressing L: the list waits until you press it again")


def check_a_word_the_table_has_no_level_for_changes_nothing():
    print("== start_zone with a word that means no level: a message, and the game stays where it is")
    g = new_game("alpha1")
    old = (g.level.key, g.world, g.game_mode, g.current_zone)
    err = io.StringIO()
    with contextlib.redirect_stderr(err):
        g.start_zone(0x1800)
        g.start_zone(0x0402)
    assert (g.level.key, g.world, g.game_mode, g.current_zone) == old
    assert "$1800" in err.getvalue() and "$0402" in err.getvalue(), err.getvalue()
    print("  $1800 (zone 24) and $0402 (act 3 of a one-act zone) were refused: %s" % err.getvalue().strip().splitlines()[0])


def check_the_level_files_are_said_once_per_level_and_the_art_once():
    print("== the messages about your own files: the level's data_custom/ files every time a level starts, the art sheets once")
    g = new_game("avz1")
    out = io.StringIO()
    g.assets.custom_used.append("objects/zzz_test_sheet")
    with contextlib.redirect_stdout(out):
        g.say_custom_art()
        g.say_custom_art()
    assert out.getvalue().count("objects/zzz_test_sheet") == 1, out.getvalue()
    g.assets.custom_used.remove("objects/zzz_test_sheet")
    g.level.custom_used = ["data_custom/avz/Rings.bin"]
    out = io.StringIO()
    with contextlib.redirect_stdout(out):
        g.say_custom_art()
        g.say_custom_art()
    assert out.getvalue().count("avz/Rings.bin") == 2, "the files of a level are said every time (a new level has its own)"
    print("  a new sheet is told once however often the function runs; a level's files are told each time")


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
