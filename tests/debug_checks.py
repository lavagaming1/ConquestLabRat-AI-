"""Headless checks of the debug mode (game/debug.py): they send it the same events pygame would.

    python tests/debug_checks.py                 (runs every check)
    python tests/debug_checks.py rewind          (only the checks whose name contains "rewind")
    python tests/debug_checks.py "" some_folder  (also saves screenshots of the debug overlays into some_folder)

No window is needed: pygame is replaced by tests/fake_pygame.py (a few lines of Pillow).
"""
import os
import struct
import shutil
import sys
import tempfile
import types

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import object_checks as oc  # noqa: E402   (installs the fake pygame, builds the Game)
import fake_pygame as fp  # noqa: E402
from engine.level import read_objects, write_objects  # noqa: E402
from game.debug import Debug  # noqa: E402

S = 3                                   # config.SCALE
SHOTS = None                            # a folder for screenshots (set from the command line)


# ---------------------------------------------------------------------------------------------------------
# helpers: what the player does
# ---------------------------------------------------------------------------------------------------------
def event(kind, **kw):
    return types.SimpleNamespace(type=kind, **kw)


def press(g, key, mods=0):
    """A key goes down (the game loop hands every event to the debug mode first)."""
    fp.MODS[0] = mods
    used = g.debug.handle_event(event(fp.KEYDOWN, key=key))
    fp.MODS[0] = 0
    return used


def mouse_move(g, pos):
    g.debug.handle_event(event(fp.MOUSEMOTION, pos=pos, rel=(0, 0), buttons=(1, 0, 0)))


def mouse_down(g, pos):
    g.debug.handle_event(event(fp.MOUSEBUTTONDOWN, button=1, pos=pos))


def mouse_up(g, pos):
    g.debug.handle_event(event(fp.MOUSEBUTTONUP, button=1, pos=pos))


def click(g, pos):
    mouse_move(g, pos)
    mouse_down(g, pos)
    mouse_up(g, pos)


def screen_pos(g, x, y):
    """Where a world position is on the window (3x the game picture)."""
    cam = g.world.camera
    return int((x - cam.x) * S + S // 2), int((y - cam.y) * S + S // 2)


def debug_game(x=0x8C8 + 0x60, y=0x43C - 0x20, frames=3, held=()):
    """The shared Game with Sonic at (x, y), a fresh Debug object, the debug mode switched on via F1."""
    oc.scene(x, y)
    g = oc.GAME
    g.debug = Debug(g)
    fp.PRESSED.clear()
    fp.PRESSED.update(held)
    press(g, fp.K_F1)
    assert g.debug.on
    for _ in range(frames):
        g.tick()
    return g


def shot(g, name):
    if SHOTS:
        g.draw()
        os.makedirs(SHOTS, exist_ok=True)
        g.screen.im.convert("RGB").save(os.path.join(SHOTS, name))


# ---------------------------------------------------------------------------------------------------------
# the checks
# ---------------------------------------------------------------------------------------------------------
def check_switch_and_overlays():
    print("== F1 switches it on and off; every overlay (F2-F7, 1-5, F12) draws without errors")
    oc.scene(0x8C8 + 0x60, 0x43C - 0x20)
    g = oc.GAME
    g.debug = Debug(g)
    f0 = g.world.frame
    g.tick()
    assert g.world.frame == f0 + 1 and not g.debug.history, "off: the game just runs"
    press(g, fp.K_F1)
    assert g.debug.on
    g.tick()
    assert len(g.debug.history) == 1, "on: every step is remembered for rewinding"
    for k in (fp.K_F2, fp.K_F3, fp.K_F4, fp.K_F5, fp.K_F6, fp.K_F7):
        assert press(g, k)
        g.tick()
    d = g.debug
    shot(g, "debug_overlays_all.png")
    assert press(g, fp.K_F12)
    g.tick()
    shot(g, "debug_help.png")
    assert d.show_grid and d.show_collision and d.show_objects and d.show_touch and d.show_sensors and d.show_camera and d.show_help
    assert g.world.collision.trace is None, "the probe recorder is off outside the step"
    assert d.last_trace, "F6 recorded the floor / wall probes of the last step"
    kinds = {k for k, *_ in d.last_trace}
    print("  probes recorded in one step: %d  (%s)" % (len(d.last_trace), ", ".join(sorted(kinds))))
    press(g, fp.K_F12)
    for i, k in enumerate((fp.K_1, fp.K_2, fp.K_3, fp.K_4, fp.K_5, fp.K_6, fp.K_7, fp.K_8)):
        name = ("show_bg", "show_fg", "show_objects", "show_rings", "show_hud", "show_bgb", "show_fgf", "show_silhouette")[i]
        before = getattr(g.renderer, name)
        press(g, k)
        assert getattr(g.renderer, name) != before
        g.tick()
        shot(g, "debug_layer_%d.png" % (i + 1)) if i in (0, 2) else None
        press(g, k)
        assert getattr(g.renderer, name) == before
    press(g, fp.K_F1)
    assert not g.debug.on and not g.debug.history
    g.tick()


def check_pause_step_rewind():
    print("== P pauses, . steps one frame, , steps one frame BACK (the whole world: Sonic, objects, rings, entries)")
    g = debug_game(held=(fp.K_RIGHT,))
    w = g.world
    for _ in range(20):
        g.tick()
    press(g, fp.K_p)
    assert g.debug.paused
    f = g.world.frame
    for _ in range(5):
        g.tick()
    assert g.world.frame == f, "paused: nothing moves"
    log = {g.world.frame: (g.world.sonic.x_l, g.world.sonic.x_vel, g.world.sonic.inertia)}
    for _ in range(8):
        press(g, fp.K_PERIOD)
        g.tick()
        log[g.world.frame] = (g.world.sonic.x_l, g.world.sonic.x_vel, g.world.sonic.inertia)
    assert g.world.frame == f + 8 and g.debug.paused
    print("  stepped 8 frames: Sonic x %X -> %X" % (log[f][0] >> 16, log[f + 8][0] >> 16))
    assert log[f + 8][0] > log[f][0], "holding right he runs on"
    before_world = g.world
    for back in range(1, 9):
        press(g, fp.K_COMMA)
        g.tick()                                           # (paused: nothing happens, the rewound picture is drawn)
        assert g.world.frame == f + 8 - back
        assert (g.world.sonic.x_l, g.world.sonic.x_vel, g.world.sonic.inertia) == log[g.world.frame], "frame %d" % g.world.frame
    assert g.world is not before_world, "rewinding swaps in an earlier copy of the world"
    for fwd in range(1, 9):                                # and forward again: exactly the same run
        press(g, fp.K_PERIOD)
        g.tick()
        assert (g.world.sonic.x_l, g.world.sonic.x_vel, g.world.sonic.inertia) == log[g.world.frame], "replay frame %d" % g.world.frame
    print("  rewound 8 frames and replayed them: identical")
    # rewind a long way
    press(g, fp.K_p)
    for _ in range(100):
        g.tick()
    n = len(g.debug.history)
    for _ in range(60):
        press(g, fp.K_COMMA)
    assert len(g.debug.history) == n - 60 and g.world.frame == f + 8 + 100 - 60
    # nothing left to rewind: it says so and stays put
    g.debug.history.clear()
    fr = g.world.frame
    press(g, fp.K_COMMA)
    assert g.world.frame == fr and g.debug.toast_text == "NOTHING TO REWIND"
    # the history is limited to 10 seconds
    g2 = debug_game()
    for _ in range(650):
        g2.tick()
    assert len(g2.debug.history) == 600
    print("  history is capped at %d frames (10 seconds)" % len(g2.debug.history))


def check_rewind_keeps_objects_straight():
    print("== rewinding brings back objects that were destroyed / unloaded since (entries are part of the snapshot)")
    g = debug_game(x=0x8C8 + 0xC0, y=0x43C - 0x40, frames=2)
    w = g.world
    t = oc.find(w, "TonBo")[0]
    entry_x = t.layout.x
    for _ in range(10):
        w.sonic.x_l, w.sonic.y_l, w.sonic.x_vel, w.sonic.y_vel = (0x8C8 + 0xC0) << 16, (0x43C - 0x40) << 16, 0, 0
        g.tick()
    mark = g.world.frame
    # Sonic leaves: the Tonbo unloads and writes its position into the entry
    g.world.sonic.x_l = (0x8C8 + 0x400) << 16
    g.tick()
    w2 = g.world
    assert not t.alive and not t.layout.loaded, "it unloaded (a different Tonbo further right may have loaded - that is fine)"
    # go back to before it happened
    press(g, fp.K_p)
    press(g, fp.K_COMMA)
    w3 = g.world
    assert w3.frame == mark
    tt = oc.find(w3, "TonBo")
    assert len(tt) == 1 and tt[0].layout.loaded and tt[0].layout in w3.level.objects, "its entry is the restored one"
    assert tt[0].layout is not t.layout, "the snapshot owns its own copy of the entries"
    # stepping on from the snapshot does not duplicate it
    press(g, fp.K_PERIOD)
    g.tick()
    assert len(oc.find(g.world, "TonBo")) == 1
    print("  Tonbo back after the rewind: 1 object, entry alive")


def check_slow_motion():
    print("== - and = : slow motion 1/2, 1/4, 1/8, 1/16 and back")
    g = debug_game()
    for key, want in ((fp.K_MINUS, 2), (fp.K_MINUS, 4), (fp.K_MINUS, 8), (fp.K_MINUS, 16), (fp.K_MINUS, 16),
                      (fp.K_EQUALS, 8), (fp.K_EQUALS, 4), (fp.K_EQUALS, 2), (fp.K_EQUALS, 1), (fp.K_EQUALS, 1)):
        press(g, key)
        assert g.debug.toast_text == "SPEED 1/%d" % want, g.debug.toast_text
    press(g, fp.K_MINUS)
    press(g, fp.K_MINUS)                                   # 1/4
    f = g.world.frame
    for _ in range(40):
        g.tick()
    print("  at 1/4 speed: 40 displayed frames = %d logic steps" % (g.world.frame - f))
    assert g.world.frame - f == 10


def check_select_drag_nudge_delete_clone():
    print("== SELECT tool: click picks an object, drag moves it (and its Objects.bin entry), arrows nudge, C copies, Delete removes")
    g = debug_game(frames=2)
    w = g.world
    t = oc.find(w, "TonBo")[0]
    assert g.debug.tool == 0
    click(g, screen_pos(g, t.x, t.y))
    assert g.debug.selected is t, "picked %r" % g.debug.selected
    g.tick()
    shot(g, "debug_inspector.png")
    # the inspector lists the object's own variables
    rows = []
    real_text = g.debug._text
    g.debug._text = lambda screen, text, *a, **k: rows.append(text)
    g.debug.draw_inspector(g.screen)
    g.debug._text = real_text
    names = " | ".join(rows)
    for want in ("x_vel =", "y_vel =", "swing_accel =", "turn_timer =", "code = fly()", "collision_flags ="):
        assert want in names, want
    print("  inspector shows %d rows, e.g. %s" % (len(rows), rows[1:4]))
    # drag
    x0, y0 = t.x, t.y
    p0 = screen_pos(g, x0, y0)
    mouse_move(g, p0)
    mouse_down(g, p0)
    assert g.debug.dragging
    mouse_move(g, (p0[0] + 24, p0[1] + 12))
    mouse_up(g, (p0[0] + 24, p0[1] + 12))
    assert (t.x, t.y) == (x0 + 8, y0 + 4), (t.x, t.y)
    assert (t.layout.x, t.layout.y) == (t.x, t.y), "the entry follows (Ctrl+S would save the new place)"
    # nudge needs the pause
    press(g, fp.K_RIGHT)
    assert t.x == x0 + 8, "arrows only nudge while paused"
    press(g, fp.K_p)
    press(g, fp.K_RIGHT)
    press(g, fp.K_DOWN)
    press(g, fp.K_LEFT, fp.KMOD_SHIFT)
    press(g, fp.K_UP, fp.KMOD_SHIFT)
    assert (t.x, t.y) == (x0 + 8 + 1 - 8, y0 + 4 + 1 - 8), (t.x, t.y)
    g.debug.sync_layout(t)
    press(g, fp.K_p)
    # copy: C puts a duplicate under the mouse
    target = screen_pos(g, t.x + 40, t.y + 20)
    mouse_move(g, target)
    n = len(w.level.objects)
    press(g, fp.K_c)
    copy_ = g.debug.selected
    assert copy_ is not t and type(copy_).__name__ == "TonBo" and len(w.level.objects) == n + 1
    assert copy_.layout in w.level.objects and (copy_.x, copy_.y) == (t.x + 40, t.y + 20)
    g.tick()
    assert copy_.alive and copy_.code.__name__ == "fly"
    # delete the copy again
    press(g, fp.K_DELETE)
    assert not copy_.alive and len(w.level.objects) == n and g.debug.selected is None
    # delete the original: the entry goes, the wings follow one frame later
    wings = oc.find(w, "TonBoWings")
    click(g, screen_pos(g, t.x, t.y))
    assert g.debug.selected is t
    press(g, fp.K_DELETE)
    assert not t.alive and t.layout not in w.level.objects
    g.tick()
    g.tick()
    assert not oc.find(g.world, "TonBoWings") or all(not o.alive for o in wings)
    print("  copy / delete / entry bookkeeping fine, entries now: %d" % len(w.level.objects))
    # clicking on nothing selects nothing
    click(g, (5, 5))
    assert g.debug.selected is None


def check_place_and_save():
    print("== PLACE tool: wheel / Q / E picks the type, [ ] the subtype, X Y flip, click places; Ctrl+S writes Objects.edited.bin")
    g = debug_game(frames=2)
    w = g.world
    d = g.debug
    press(g, fp.K_TAB)
    assert d.tool == 1 and d.toast_text == "TOOL: PLACE"
    d.place_index = d.place_types.index(0x1A)
    assert d.place_types[d.place_index] == 0x1A
    press(g, fp.K_e)
    assert d.place_types[d.place_index] > 0x1A
    press(g, fp.K_q)
    assert d.place_types[d.place_index] == 0x1A
    d.handle_event(event(fp.MOUSEWHEEL, x=0, y=1))
    d.handle_event(event(fp.MOUSEWHEEL, x=0, y=-1))
    assert d.place_types[d.place_index] == 0x1A, "the wheel moves one type"
    for _ in range(3):
        press(g, fp.K_RIGHTBRACKET)
    press(g, fp.K_LEFTBRACKET)
    press(g, fp.K_RIGHTBRACKET, fp.KMOD_SHIFT)
    assert d.place_subtype == 3 - 1 + 16, d.place_subtype
    d.place_subtype = 0
    press(g, fp.K_x)
    assert d.place_flags == 1
    n = len(w.level.objects)
    pos = (w.sonic.x + 0x30, w.sonic.y - 0x20)
    click(g, screen_pos(g, *pos))
    new = d.selected
    assert type(new).__name__ == "TonBo" and new.alive and len(w.level.objects) == n + 1
    assert (new.x, new.y)[0] in range(pos[0] - 2, pos[0] + 3) and new.render_flags & 1
    g.tick()
    assert new.code.__name__ == "fly" and new.x_vel > 0, "placed flipped: it flies to the right"
    print("  placed %s at %X,%X flipped, x_vel %d" % (new.name, new.x, new.y, new.x_vel))
    # a type nobody has ported yet becomes a stub that still shows up (box + name).  Every object of Arid Valley has a
    # class by now, so one is taken out of the registry for the length of this check to make an "unported" id.
    from game.objects import REGISTRY
    unported = REGISTRY.pop(0x12)
    try:
        d.place_index = d.place_types.index(0x12)
        click(g, screen_pos(g, w.sonic.x - 0x30, w.sonic.y - 0x20))
        assert type(d.selected).__name__ == "StubObject"
        g.tick()
    finally:
        REGISTRY[0x12] = unported
    # (a y of $1100: this level is $1200 = 4608 pixels tall)
    d.place_index = d.place_types.index(0x1A)
    d._new_object(0x1A, w.sonic.x + 0x10, 0x1100, 3, 2)
    deep = d.selected
    assert (deep.y, deep.render_flags, deep.layout.y, deep.layout.render_flags, deep.layout.subtype2) == (0x1100, 2, 0x1100, 2, 0x80), "y $1100, flipped upside down"
    d.show_objects = True
    g.draw()
    # save
    tmp = tempfile.mkdtemp()
    try:
        os.makedirs(os.path.join(tmp, "data", "avz"))
        real_root, g.root = g.root, tmp
        press(g, fp.K_s, fp.KMOD_CTRL)
        g.root = real_root
        path = os.path.join(tmp, "data", "avz", "Objects.edited.bin")
        assert os.path.exists(path) and d.toast_text.startswith("SAVED")
        raw = open(path, "rb").read()
        back = read_objects(raw)
        assert len(back) == len(w.level.objects) == n + 3
        assert len(raw) == 8 * (len(back) + 1) and raw[-8:] == bytes.fromhex("FFFF" "0000" "0000" "00" "00"), "8 bytes per object and the x = $FFFF end entry of your object editor: no header"
        key = lambda e: (e.x, e.y, e.id, e.subtype, e.subtype2, e.render_flags)
        assert [key(e) for e in back] == [key(e) for e in sorted(w.level.objects, key=lambda e: (e.x, e.index))], "the file holds what the game holds, sorted by x like the editor's Save"
        assert [e.x for e in back] == sorted(e.x for e in back)
        original = read_objects(open(os.path.join(HERE, "..", "data", "avz", "Objects.bin"), "rb").read())
        assert len(original) == n
        kept = [key(e) for e in original]
        assert [key(e) for e in back if key(e) in kept][:n] == kept, "the objects that were there before keep their order"
        mine = [e for e in back if e.id == 0x1A and e.subtype == 0 and e.render_flags & 1]
        assert mine, "the flipped Tonbo is in the file"
        deep = [e for e in back if e.y == 0x1100 and e.subtype == 3]
        assert len(deep) == 1 and (deep[0].render_flags, deep[0].subtype2) == (2, 0x80), "y $1100 and the flip (bit 7 of subtype 2) are in the file"
        at = raw.index(struct.pack(">HH", deep[0].x, 0x1100))
        assert raw[at + 7] == 0x80 and not struct.unpack(">H", raw[at + 2: at + 4])[0] & 0x8000, "flipped upside down = bit 7 of subtype 2; mirrored would be bit 15 of the y word"
        mirrored = [e for e in back if e.id == 0x1A and e.render_flags & 1 and e.subtype == 0]
        word = struct.unpack(">H", raw[raw.index(struct.pack(">H", mirrored[0].x)) + 2: raw.index(struct.pack(">H", mirrored[0].x)) + 4])[0]
        assert word & 0x8000, "mirrored = bit 15 of the y word"
        print("  saved %d bytes, %d entries (+3 placed), sorted by x, 8 bytes each and the end entry, mirror and flip flags kept, y $1100 kept" % (len(raw), len(back)))
    finally:
        shutil.rmtree(tmp)
    # a placed object unloads and returns like any other
    press(g, fp.K_TAB)
    assert d.tool == 2


def check_objects_bin_roundtrip():
    print("== write_objects(read_objects(Objects.bin)) gives the original file back, byte for byte (it is sorted by x and ends with the x = $FFFF entry)")
    for name in ("Objects.bin", "Objects1.1.bin", "Act 2 Objects.bin"):
        path = os.path.join(HERE, "..", "data", "avz", name)
        if not os.path.exists(path):
            continue
        raw = open(path, "rb").read()
        entries = read_objects(raw)
        out = write_objects(entries)
        print("  %-18s %5d bytes, %3d entries -> %s" % (name, len(raw), len(entries), "identical" if out == raw else "DIFFERENT (%d bytes)" % len(out)))
        assert out == raw, name


def check_teleport_fly_god_kill_restart():
    print("== TELEPORT tool, F free-fly, G god mode, K kill, H hurt, R rings, Home restart")
    g = debug_game(frames=2)
    d = g.debug
    w = g.world
    press(g, fp.K_TAB)
    press(g, fp.K_TAB)
    assert d.tool == 2
    target = (0x1A40, 0x0150)
    click(g, screen_pos(g, *target))
    s = g.world.sonic
    assert abs(s.x - target[0]) <= 1 and abs(s.y - target[1]) <= 1, (s.x, s.y)
    assert g.world.camera.x <= s.x <= g.world.camera.x + 400 and g.world.camera.y <= s.y <= g.world.camera.y + 224
    assert s.status & 2, "he is in the air after a teleport and falls until he finds ground"
    for _ in range(60):
        g.tick()
    assert not s.status & 2 and abs(s.y - target[1]) < 0x40, "...and lands again"
    print("  teleported to %X,%X; after 60 frames he is at %X,%X (status %02X)" % (target[0], target[1], s.x, s.y, s.status))
    # rings
    r0 = g.world.rings.count
    press(g, fp.K_r)
    assert g.world.rings.count == r0 + 50
    # fly
    press(g, fp.K_f)
    assert g.world.debug.fly
    x0, y0 = s.x, s.y
    fp.PRESSED.update({fp.K_RIGHT, fp.K_UP})
    for _ in range(30):
        g.tick()
    fp.PRESSED.clear()
    assert s.x > x0 + 20 and s.y < y0 - 20, "free-fly: the arrows move him through everything: %d,%d" % (s.x - x0, s.y - y0)
    print("  free-fly 30 frames right+up: dx=%d dy=%d" % (s.x - x0, s.y - y0))
    press(g, fp.K_f)
    assert not g.world.debug.fly
    # god mode: spikes / badniks cannot hurt, K still kills
    press(g, fp.K_g)
    assert g.world.debug.god_mode
    g.world.rings.count = 0
    s.hurt(None)
    assert s.code.__name__ != "hurt_state" and not s.dead, "god mode: no damage"
    press(g, fp.K_k)
    assert s.dead or s.code.__name__ in ("die", "dead_state", "death"), (s.code.__name__, s.dead)
    print("  god mode on: hurt ignored; K: Sonic dead (%s)" % s.code.__name__)
    # restart
    press(g, fp.K_HOME)
    assert not g.debug.history
    g.tick()
    g.tick()
    s2 = g.world.sonic
    sx, sy = g.world.level.start
    assert not s2.dead and abs(s2.x - sx) < 0x40 and g.world.frame <= 3, (s2.x, sx, g.world.frame)
    print("  Home: the level restarted, Sonic is back at the start (%X,%X)" % (s2.x, s2.y))


def check_picking_is_sane():
    print("== picking: the nearest object wins, Sonic is never picked, empty space picks nothing")
    g = debug_game(frames=2)
    w = g.world
    s = w.sonic
    assert g.debug.pick(s.x, s.y) is not s
    near = [o for o in w.objects.all() if o is not s]
    for o in near:
        hit = g.debug.pick(o.x, o.y)
        assert hit is not None and hit is not s
    assert g.debug.pick(s.x, s.y - 0x300) is None
    print("  %d objects, each can be picked at its own centre" % len(near))


def check_sound_test_panel():
    print("== F8 sound test: freezes the game, lists the songs and sound effects, plays them through the driver")
    from sound_checks import RecordingAudio, library
    from game.sound import NullAudio
    lib = library()
    g = debug_game(frames=2)
    rec = RecordingAudio()
    g.audio = rec
    try:
        d = g.debug
        f0 = g.world.frame
        g.world.sound.take()
        assert press(g, fp.K_F8) and d.show_sound
        for _ in range(3):
            g.tick()
        assert g.world.frame == f0, "the game stands still while the panel is open"
        by_name, by_id, effects = d.sound_names
        assert sorted(n for n, _ in by_name) == sorted(lib.music), "every song, by its name"
        assert [n for n, _ in by_name][:5] == ["MusicAVZ", "MusicAVZ11", "MusicAVZ2", "MusicAVZSpeed", "MusicAVZWater"], "the hack's own songs first"
        assert [i for i, _ in by_id] == list(range(0x81, 0x81 + len(lib.music_slots)))
        assert [i for i, _ in effects] == list(range(0xA0, 0xA0 + len(lib.sound_slots)))
        assert by_name[0][1] == "Arid Valley Zone (Act 1)" and effects[0][1] == "A0 jump", (by_name[0], effects[0])
        starred = lambda rows: [text.split()[0] for _, text in rows if text.endswith("*")]
        assert starred(by_id) == ["81", "82", "85", "87"] and starred(effects) == ["A2", "A5", "A8"], (starred(by_id), starred(effects))
        print("  %d songs by name (first: %s), %d song ids, %d sound effects (first: %s); re-pointed by the game: %s" % (
            len(by_name), by_name[0][1], len(by_id), len(effects), effects[0][1], starred(by_id) + starred(effects)))
        shot(g, "debug_sound_test.png")

        rec.sent.clear()
        assert press(g, fp.K_RETURN)
        assert rec.sent == [[("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]], "songs by name are played through slot $81, like the level's song"
        press(g, fp.K_DOWN)
        press(g, fp.K_DOWN)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("mslot", 0x81, "MusicAVZ2"), ("play", 0x81)]
        press(g, fp.K_PAGEDOWN)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("mslot", 0x81, by_name[12][0]), ("play", 0x81)], rec.sent[-1]
        for _ in range(8):
            press(g, fp.K_PAGEDOWN)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("mslot", 0x81, by_name[-1][0]), ("play", 0x81)], "the cursor stops at the last entry"
        for _ in range(9):
            press(g, fp.K_PAGEUP)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)], "... and at the first"
        # the second list: the sound ids, with PlaySound (the song in the slot at that moment)
        press(g, fp.K_RIGHT)
        assert d.sound_page == 1
        press(g, fp.K_DOWN)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("play", 0x82)]
        # the third: sound effects are played with PlaySfxSpecial
        press(g, fp.K_RIGHT)
        assert d.sound_page == 2
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("special", 0xA0)]
        press(g, fp.K_DOWN)
        press(g, fp.K_KP_ENTER)
        assert rec.sent[-1] == [("special", 0xA1)]
        press(g, fp.K_RIGHT)
        assert d.sound_page == 3, "the fourth list is the MP3 files (check_sound_test_mp3_page)"
        press(g, fp.K_RIGHT)
        assert d.sound_page == 3, "there is no fifth list"
        press(g, fp.K_LEFT)
        press(g, fp.K_LEFT)
        press(g, fp.K_LEFT)
        assert d.sound_page == 0
        shot(g, "debug_sound_test_a.png")
        # stop and fade
        press(g, fp.K_SPACE)
        assert rec.sent[-1] == [("play", 0xE4)]
        press(g, fp.K_f)
        assert rec.sent[-1] == [("play", 0xE0)]
        # every other key is swallowed (the overlays and tools do not react behind the panel)
        grid = d.show_grid
        assert press(g, fp.K_F2) and press(g, fp.K_a) and press(g, fp.K_k)
        assert d.show_grid == grid and not g.world.sonic.dead
        for _ in range(2):
            g.tick()
        # with no sound behind it the panel says so
        g.audio = NullAudio()
        g.tick()
        shot(g, "debug_sound_test_off.png")
        g.audio = rec
        # closing: stop all sound, then the level's song starts again (the game sends it with the next frame)
        rec.sent.clear()
        g.world.sound.take()
        assert press(g, fp.K_F8) and not d.show_sound
        assert rec.sent == [[("play", 0xE4)]]
        assert g.world.sound.ops == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]
        g.tick()
        assert rec.sent[-1] == [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)] and g.world.frame > f0
        # F1 (leaving the debug mode) closes the panel too
        press(g, fp.K_F8)
        assert d.show_sound
        press(g, fp.K_F1)
        assert not d.show_sound and not d.on
    finally:
        g.audio = NullAudio()


def check_sound_test_mp3_page():
    print("== F8 sound test, fourth list: your MP3 files, channels 1-4, U = underwater, and what the channels are doing")
    import wave
    from audio.clips import default_folders
    from game.sound import NullAudio
    from sound_checks import RecordingAudio

    root = tempfile.mkdtemp()

    def wav(*parts):
        path = os.path.join(root, *parts)
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with wave.open(path, "wb") as w:
            w.setnchannels(2)
            w.setsampwidth(2)
            w.setframerate(44100)
            w.writeframes(b"\0\0" * 2 * 441)
        return path

    wav("assets_custom", "mp3", "music", "drums.wav")
    wav("assets_custom", "mp3", "music", "bass.wav")
    wav("assets", "mp3", "music", "drums.wav")                    # the same name in the second folder: listed once
    wav("assets", "mp3", "sfx", "zap.wav")
    wav("assets_custom", "mp3", "sfx", "boss", "hit.wav")         # in a sub-folder: its name has the folder in it
    open(os.path.join(root, "assets_custom", "mp3", "sfx", "notes.txt"), "w").close()      # not a sound: not listed
    g = debug_game(frames=2)
    rec = RecordingAudio()
    g.audio = rec
    try:
        d = g.debug
        d.mp3_folders = lambda: default_folders(root)
        g.world.sound.take()
        assert press(g, fp.K_F8) and d.show_sound and not d.sound_mp3_used
        assert [what for what, _ in d.sound_files] == [("music", "bass.wav"), ("music", "drums.wav"),
                                                       ("sfx", "boss/hit.wav"), ("sfx", "zap.wav")], d.sound_files
        assert [text for _, text in d.sound_files] == ["MUSIC/BASS.WAV", "MUSIC/DRUMS.WAV", "SFX/BOSS/HIT.WAV", "SFX/ZAP.WAV"]
        assert len(d.sound_names) == 3, "the other three lists are what they were"
        for _ in range(3):
            press(g, fp.K_RIGHT)
        assert d.sound_page == 3
        print("  the list: %s" % ", ".join(text.lower() for _, text in d.sound_files))

        # music: Enter = channel 1, 1-3 = that channel (the audio process gives all three the one shared clock)
        rec.sent.clear()
        assert press(g, fp.K_RETURN)
        assert rec.sent == [[("music", 1, "bass.wav", 1.0)]], rec.sent
        for key, channel in ((fp.K_2, 2), (fp.K_3, 3), (fp.K_1, 1)):
            press(g, key)
            assert rec.sent[-1] == [("music", channel, "bass.wav", 1.0)], rec.sent[-1]
        sent = len(rec.sent)
        press(g, fp.K_4)
        assert len(rec.sent) == sent and d.toast_text == "MUSIC HAS CHANNELS 1-3", "music has three channels: key 4 only says so"
        press(g, fp.K_DOWN)
        press(g, fp.K_2)
        assert rec.sent[-1] == [("music", 2, "drums.wav", 1.0)]
        # sound effects: Enter = the first free channel, 1-4 = that channel
        press(g, fp.K_DOWN)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("sfx", "boss/hit.wav", None, 1.0, False)], rec.sent[-1]
        for key, channel in ((fp.K_4, 4), (fp.K_3, 3), (fp.K_2, 2), (fp.K_1, 1)):
            press(g, key)
            assert rec.sent[-1] == [("sfx", "boss/hit.wav", channel, 1.0, False)], rec.sent[-1]
        press(g, fp.K_PAGEDOWN)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("sfx", "zap.wav", None, 1.0, False)], "the cursor stops at the last file"
        press(g, fp.K_PAGEUP)
        press(g, fp.K_RETURN)
        assert rec.sent[-1] == [("music", 1, "bass.wav", 1.0)], "... and at the first"
        # the digits do nothing on the other lists
        press(g, fp.K_LEFT)
        sent = len(rec.sent)
        press(g, fp.K_1)
        press(g, fp.K_3)
        assert len(rec.sent) == sent and d.sound_page == 2
        press(g, fp.K_RIGHT)

        # U: the underwater flag, from any list
        assert not d.sound_underwater
        press(g, fp.K_u)
        assert rec.sent[-1] == [("underwater", True)] and d.sound_underwater
        press(g, fp.K_LEFT)
        press(g, fp.K_u)
        assert rec.sent[-1] == [("underwater", False)] and not d.sound_underwater
        press(g, fp.K_u)
        press(g, fp.K_RIGHT)
        assert d.sound_underwater

        # what the panel shows: the audio process reports the channels once a second
        rec.stats = dict(RecordingAudio.stats, mp3={
            "underwater": True, "underwater_amount": 1.0, "paused": False, "music": ["bass.wav", "bass.wav", None],
            "music_volume": [1.0, 1.0, 1.0], "music_clock": 3.5, "music_length": 8.0, "sfx": ["boss/hit.wav", None, None, "zap.wav"],
            "waiting": 0, "cache_mb": 1.0, "notes": []})
        rec.notes = ["could not read file 'sfx/nope.mp3': pygame: no ... / ffmpeg: not installed"]
        g.draw()
        shot(g, "debug_sound_test_mp3.png")

        # Space stops everything, the MP3 channels too (once the panel has used them)
        press(g, fp.K_SPACE)
        assert rec.sent[-1] == [("play", 0xE4), ("sfx_stop", None), ("music_stop", None)], rec.sent[-1]
        # closing it: stop all sound, the MP3 channels, and the flag as the game has it (not under water) ...
        rec.sent.clear()
        g.world.sound.take()
        assert press(g, fp.K_F8) and not d.show_sound
        assert rec.sent == [[("play", 0xE4), ("sfx_stop", None), ("music_stop", None), ("underwater", False)]], rec.sent
        # ... and when the panel used none of it, closing sends what it always did
        assert press(g, fp.K_F8) and d.show_sound and not d.sound_mp3_used
        press(g, fp.K_RIGHT)
        press(g, fp.K_SPACE)
        assert rec.sent[-1] == [("play", 0xE4)], "nothing was started on the MP3 channels: nothing to stop"
        rec.sent.clear()
        assert press(g, fp.K_F8)
        assert rec.sent == [[("play", 0xE4)]], rec.sent
        sent = len(rec.sent)
        assert not press(g, fp.K_u) and len(rec.sent) == sent, "U means nothing while the panel is closed"

        # a level that is under water: the panel starts with the flag on, can switch it off, and gives it back on closing
        g.world.sound.underwater = True
        g.world.sound.take()
        press(g, fp.K_F8)
        assert d.sound_underwater, "the panel starts from what the game has"
        press(g, fp.K_u)
        assert rec.sent[-1] == [("underwater", False)]
        rec.sent.clear()
        press(g, fp.K_F8)
        assert rec.sent == [[("play", 0xE4), ("sfx_stop", None), ("music_stop", None), ("underwater", True)]], rec.sent
        g.world.sound.underwater = False
        g.world.sound.take()

        # the list is read again every time the panel opens: a file you added a minute ago is there, a cursor past the end is pulled back
        wav("assets_custom", "mp3", "sfx", "new_one.wav")
        press(g, fp.K_F8)
        assert [t for _, t in d.sound_files][-3:] == ["SFX/NEW_ONE.WAV", "SFX/BOSS/HIT.WAV", "SFX/ZAP.WAV"], d.sound_files   # (a folder's own files, then its sub-folders)
        d.sound_cursor[3] = 4
        press(g, fp.K_F8)
        shutil.rmtree(os.path.join(root, "assets_custom"))
        press(g, fp.K_F8)
        assert [t for _, t in d.sound_files] == ["MUSIC/DRUMS.WAV", "SFX/ZAP.WAV"], d.sound_files
        assert d.sound_cursor[3] == 1, "the cursor is on the last file of the new list"
        press(g, fp.K_F8)

        # no files at all: the panel says where to put them, and nothing is sent
        d.mp3_folders = lambda: default_folders(os.path.join(root, "nothing_here"))
        press(g, fp.K_F8)
        assert d.sound_files == [] and d.sound_cursor[3] == 0
        for _ in range(3):
            press(g, fp.K_RIGHT)
        rec.sent.clear()
        for key in (fp.K_RETURN, fp.K_1, fp.K_4, fp.K_DOWN, fp.K_PAGEDOWN):
            assert press(g, key)
        assert rec.sent == []
        g.draw()
        shot(g, "debug_sound_test_mp3_empty.png")
        g.audio = NullAudio()                                     # no sound behind the panel: the status block must cope
        g.draw()
        g.audio = rec
        press(g, fp.K_F8)

        # without numpy the folders cannot be listed (there is no sound either): the list is empty, nothing breaks
        d.mp3_folders = lambda: (_ for _ in ()).throw(ImportError("no numpy"))
        assert d.list_mp3_files() == []
    finally:
        g.audio = NullAudio()
        g.world.sound.underwater = False
        g.world.sound.take()
        shutil.rmtree(root, ignore_errors=True)


def check_rewind_puts_the_underwater_flag_back():
    print("== rewinding to before the dive: the sound goes dry again (the song is not rewound, the flag is)")
    from game.sound import NullAudio
    from sound_checks import RecordingAudio
    g = debug_game(frames=2)
    rec = RecordingAudio()
    g.audio = rec
    try:
        for _ in range(3):
            g.tick()
        g.world.sound.underwater = True                       # a dive: the game sets the flag
        for _ in range(3):
            g.tick()
        rec.sent.clear()
        press(g, fp.K_COMMA)
        assert g.world.sound.underwater and rec.sent[-1] == [("underwater", True)], "still after the dive: it stays on"
        for _ in range(3):
            press(g, fp.K_COMMA)
        assert not g.world.sound.underwater and rec.sent[-1] == [("underwater", False)], "back before the dive: dry again"
        g.debug.history.clear()
        sent = len(rec.sent)
        press(g, fp.K_COMMA)
        assert g.debug.toast_text == "NOTHING TO REWIND" and len(rec.sent) == sent, "no rewind, no command"
    finally:
        g.audio = NullAudio()
        g.world.sound.underwater = False
        g.world.sound.take()


CHECKS = [check_switch_and_overlays, check_pause_step_rewind, check_rewind_keeps_objects_straight, check_slow_motion,
          check_select_drag_nudge_delete_clone, check_place_and_save, check_objects_bin_roundtrip,
          check_teleport_fly_god_kill_restart, check_picking_is_sane, check_sound_test_panel,
          check_sound_test_mp3_page, check_rewind_puts_the_underwater_flag_back]

if __name__ == "__main__":
    only = sys.argv[1] if len(sys.argv) > 1 else ""
    if len(sys.argv) > 2:
        SHOTS = sys.argv[2]
    for fn in CHECKS:
        if only in fn.__name__:
            fn()
    print("debug checks done")
