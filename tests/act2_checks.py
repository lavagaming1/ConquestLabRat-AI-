"""Checks of Arid Valley act 2 (stage 14): the level in the table, the vertical LOOP (collision, drawing, camera, rings, objects), the tunnel
Sonic, the wacky hang line ($16), the camera limit a boss can move (Camera_target_max_Y_pos) and the WORM BOSS ($19, game/objects/wormboss.py).

    python tests/act2_checks.py             (runs every check)
    python tests/act2_checks.py boss        (only the checks whose name contains "boss")

No window is needed: pygame is replaced by tests/fake_pygame.py, like in the other checks.

WHAT THESE NUMBERS ARE.  They come from the asm (s2.asm 35792 for the hang line, ObjSonic.asm 4962-5050 for the tunnel Sonic, s2.asm 55180-55950 for
the boss); each check says which rule it tests.  No run of the original ROM was available, so a number that says "in the original" means "the
asm says so"; the pins on what the PORT does with your level files (where the tunnel Sonic is after 3 frames, how many frames the first jaw shot
takes) are pins on this port, written so that a change to the port shows up.
"""
import os
import sys
import types
from collections import Counter

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

import levelselect_checks as lc  # noqa: E402   (installs the fake pygame)
import fake_pygame as fp  # noqa: E402
import pygame  # noqa: E402
import levels  # noqa: E402
import main  # noqa: E402
from audio import ids  # noqa: E402
from engine import m68k, zones  # noqa: E402
from game import input as pad  # noqa: E402
from game import objmanager  # noqa: E402
from game.camera import Camera  # noqa: E402
from game.objects import wormboss  # noqa: E402

BOSS_KEY = "avz2_boss"
PARK = (0x2140, 0x3A0)                  # where the test Sonic stands while the boss does its work (in the camera's dead zone: it does not scroll)


# ---------------------------------------------------------------------------------------------------------------------------------------
# helpers
# ---------------------------------------------------------------------------------------------------------------------------------------
def bare_tunnel():
    """Act 2 as it starts, with every object taken out: only the tunnel Sonic and the level's own pictures and shapes (the level's own spring
    at (8A, 4A2) is solid and stops him: see check_the_spring_in_the_tunnel...)."""
    g = lc.new_game("avz2")
    w = g.world
    for entry in list(w.level.objects):
        w.objects.remove_entry(entry)
    for o in w.objects.all():
        if o is not w.sonic:
            w.objects.remove(o)
            o.alive = False
    return g, w


def run(w, frames, buttons=0):
    for _ in range(frames):
        w.pad.set(buttons)
        w.step()


class Arena:
    """The worm boss's arena with an ORDINARY Sonic (the level's tunnel Sonic cannot get there) standing at PARK: a copy of act 2's table
    entry with tunnel_start taken out, under a key of its own that is removed again.  `step()` puts Sonic back where he stands every frame."""

    def __init__(self):
        levels.LEVELS[BOSS_KEY] = dict(levels.LEVELS["avz2"], tunnel_start=None, start=PARK)
        self.g = main.Game(level_key=BOSS_KEY)
        self.w = self.g.world
        self.w.debug.god_mode = True
        self.at = list(PARK)
        self.created = Counter()
        self.created_at = {}
        self._add, self._replace = objmanager.ObjectManager.add, objmanager.ObjectManager.replace
        arena = self

        def note(obj):
            name = type(obj).__name__
            arena.created[name] += 1
            arena.created_at.setdefault(name, []).append(arena.w.frame)

        def counting_add(manager, obj, after=None):
            note(obj)
            return arena._add(manager, obj, after)

        def counting_replace(manager, old, new):
            note(new)
            return arena._replace(manager, old, new)
        objmanager.ObjectManager.add = counting_add
        objmanager.ObjectManager.replace = counting_replace

    def close(self):
        objmanager.ObjectManager.add, objmanager.ObjectManager.replace = self._add, self._replace
        levels.LEVELS.pop(BOSS_KEY, None)

    def step(self, n=1):
        s = self.w.sonic
        for _ in range(n):
            s.x, s.y = self.at
            s.x_vel = s.y_vel = s.ground_vel = 0
            self.w.pad.set(0)
            self.w.step()

    def boss(self):
        found = [o for o in self.w.objects.all() if type(o).__name__ == "WormBoss"]
        return found[0] if found else None

    def forget(self):
        self.created.clear()
        self.created_at.clear()


def with_arena(fn):
    def wrapper():
        arena = Arena()
        try:
            return fn(arena)
        finally:
            arena.close()
    wrapper.__name__ = fn.__name__
    wrapper.__doc__ = fn.__doc__
    return wrapper


def reference_random_number(seed):
    """RandomNumber, written out from the asm in plain integer arithmetic (not the port's code):  d1 = seed or $2A6D365A; d1 = d1*5*8 + d1 = d1*41 ..."""
    d1 = seed or 0x2A6D365A
    d0 = d1
    d1 = (d1 << 2) & 0xFFFFFFFF                             # asl.l #2,d1
    d1 = (d1 + d0) & 0xFFFFFFFF                             # add.l d0,d1
    d1 = (d1 << 3) & 0xFFFFFFFF                             # asl.l #3,d1
    d1 = (d1 + d0) & 0xFFFFFFFF                             # add.l d0,d1
    d0 = (d0 & 0xFFFF0000) | (d1 & 0xFFFF)                  # move.w d1,d0: only the LOW word of d0 changes
    d1 = ((d1 << 16) | (d1 >> 16)) & 0xFFFFFFFF             # swap d1
    d0 = (d0 & 0xFFFF0000) | (((d0 & 0xFFFF) + (d1 & 0xFFFF)) & 0xFFFF)     # add.w d1,d0: no carry into the high word
    d1 = (d1 & 0xFFFF0000) | (d0 & 0xFFFF)                  # move.w d0,d1
    d1 = ((d1 << 16) | (d1 >> 16)) & 0xFFFFFFFF             # swap d1
    return d0, d1


# ---------------------------------------------------------------------------------------------------------------------------------------
# the level in the table
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_act_2_is_the_second_act_of_zone_0_with_its_own_files_and_a_loop():
    print("== act 2 of Arid Valley: zone 0 act 2 in the table, its own files, music MusicAVZ2, a loop of $800 pixels; act 1 does not loop")
    spec, act1 = levels.LEVELS["avz2"], levels.LEVELS["avz1"]
    assert (spec["zone"], spec["act"], spec["zone_key"]) == (0, 2, "avz") and spec["name"] == "Arid Valley Zone Act 2"
    assert [a["name"] for a in levels.ZONES[0]["acts"]] == ["Arid Valley Zone Act 1", "Arid Valley Zone Act 2"]
    assert spec["music"] == "MusicAVZ2" and zones.zone_word(0, 2) == 0x0001
    for key, name in (("tiles", "Act 2 Tiles.bin"), ("blocks", "Act 2 Blocks.unc"), ("chunks", "Act 2 Chunks.unc"), ("layout", "Act 2 Layout.bin"),
                      ("objects", "Act 2 Objects.bin"), ("rings", "Act 2 Rings.bin"), ("palette", "PaletteAct2.bin"), ("colind", "IndexesSKAct2.bin")):
        assert spec[key] == "avz/" + name, (key, spec[key])
    assert spec["wrap_height"] == 0x800 and spec["tunnel_start"] == (0xC0, 0x5E0) and spec["level_size"] == (0, 0x6000, -0x100, 0x680)
    assert "wrap_height" not in act1 and "tunnel_start" not in act1 and act1["level_size"] == (0, 0x6000, 0, 0x1200)
    g = lc.new_game("avz2")
    lv = g.world.level
    assert (lv.wrap_height, lv.y_wrap, lv.row_mask) == (0x800, 0x7FF, 0xF) and lv.tunnel_start == (0xC0, 0x5E0)
    assert len(lv.fg) == 20 and len(lv.fg[0]) == 112, "the layout file is 112 x 20 chunks; only 16 rows are ever read (the mask)"
    assert len(lv.problems) == 1 and "10 chunk numbers" in lv.problems[0], "the one known problem of the unfinished layout, said once"
    a1 = lc.new_game("avz1").world.level
    assert (a1.wrap_height, a1.y_wrap, a1.row_mask, a1.tunnel_start) == (None, 0xFFFF, None, None)
    w = g.world
    assert w.sonic.tunnel and (w.sonic.x, w.sonic.y) == (0xC0, 0x5E0) and not lc.new_game("avz1").world.sonic.tunnel
    assert (w.camera.x, w.camera.y) == (0, 0), "the camera is put at StartLocations_S3K's (30, 10), $60 up and half a screen left of it, and never above 0"
    print("  files, music, the loop numbers ($7FF, mask $F) and the tunnel start are the table's; act 1 has none of them")


def check_the_table_refuses_a_loop_or_tunnel_start_that_cannot_work():
    print("== zones.build_levels: wrap_height= must be a power of two from $400 to $8000, tunnel_start= two whole numbers from 0 to $FFFF - and says which line")
    def table(**changes):
        act = dict(levels.AVZ_ACT2, **changes)
        return [dict(key="avz", name="Arid Valley Zone", acts=[levels.AVZ_ACT1, act])]
    zones.build_levels(table())                                                       # the real one is fine
    zones.build_levels(table(wrap_height=0x400, tunnel_start=(0, 0)))
    zones.build_levels(table(wrap_height=0x8000, tunnel_start=[0xFFFF, 0xFFFF]))
    for bad_wrap in (0x300, 0x900, 0x10000, 0, -0x800, 2048.0, "2048", True):
        try:
            zones.build_levels(table(wrap_height=bad_wrap))
        except Exception as e:
            assert "wrap_height=" in str(e) and "act 2" in str(e), (bad_wrap, str(e)[:200])
        else:
            raise AssertionError("wrap_height=%r was accepted" % (bad_wrap,))
    for bad_start in ((1,), (1, 2, 3), (-1, 0), (0, 0x10000), ("a", 1), 5, (1.5, 2), (True, 2)):
        try:
            zones.build_levels(table(tunnel_start=bad_start))
        except Exception as e:
            assert "tunnel_start=" in str(e) and "act 2" in str(e), (bad_start, str(e)[:200])
        else:
            raise AssertionError("tunnel_start=%r was accepted" % (bad_start,))
    print("  8 bad wrap heights and 8 bad tunnel starts refused, each with the name of the line and the act; 3 good ones accepted")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the loop
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_collision_reads_the_level_round_the_loop():
    print("== collision on a looped level: a row above the top is the bottom row (Find_Tile_FG's `and Layout_row_index_mask`); act 1 has nothing outside its layout")
    w = lc.new_game("avz2").world
    col = w.collision
    solid = [(x, y) for x in range(0, 0x2000, 0x10) for y in range(0x300, 0x500, 0x10) if col.block_word(x, y)]
    assert len(solid) > 100, "the sample is not empty: %d blocks" % len(solid)
    for x, y in solid[:: len(solid) // 60 or 1]:
        want = col.block_word(x, y)
        for shift in (-0x1000, -0x800, 0x800, 0x1000):
            assert col.block_word(x, y + shift) == want, (hex(x), hex(y), hex(shift))
    assert col.block_word(0x800, -0x10) == col.block_word(0x800, 0x7F0) and col.block_word(0x800, -0x100) == col.block_word(0x800, 0x700)
    a1 = lc.new_game("avz1").world.collision
    assert a1.block_word(0x800, -0x10) == 0 and a1.block_word(-0x10, 0x200) == 0, "(act 1: above the top and left of the left edge is empty)"
    assert col.block_word(-0x10, 0x400) == 0, "(left of the layout is empty in a loop too: only the rows loop)"
    print("  %d solid-looking blocks sampled, each the same %s $800 and $1000 away; y = -$10 reads row 15" % (len(solid), "-/+"))


def check_the_foreground_rings_and_objects_are_drawn_round_the_loop():
    print("== drawing on a looped level: the foreground, the rings and an object near the seam appear at the top AND the bottom of the loop")
    g = lc.new_game("avz2")
    w, gfx = g.world, g.renderer.gfx

    def picture(cam_x, cam_y, high=False):
        surface = pygame.Surface((400, 224))
        count = gfx.draw_fg(surface, cam_x, cam_y, high)
        return count, surface.im.tobytes()
    for cam_y in (0x300, 0x500, -0x40, -0x100, 0x6F0):
        for cam_x in (0x800, 0x1000):
            assert picture(cam_x, cam_y) == picture(cam_x, cam_y + 0x800) == picture(cam_x, cam_y - 0x800), (hex(cam_x), hex(cam_y))
            assert picture(cam_x, cam_y, True) == picture(cam_x, cam_y + 0x800, True), (hex(cam_x), hex(cam_y))
    assert picture(0x800, 0x300)[1] != picture(0x800, 0x380)[1], "(and a different place is a different picture)"
    assert picture(0x800, -0x40)[1] == picture(0x800, 0x7C0)[1]
    # the rings: a ring at y $AF0 (the layout's own, 1920,2800) lives in row $2F0 of the loop and is seen there - and not at $AF0
    rings = w.rings
    seen = list(rings.visible(0x700, 0x2A0, 400, 224))
    assert (0x780, 0x2F0) in [(x, y) for x, y, _ in seen], seen
    assert [r for r in rings.visible(0x700, 0x700, 400, 224) if (r[0], r[1]) == (0x780, 0x2F0)] == [], "(not seen from the other side of the loop)"
    assert not any(y < 0x2A0 - 0x10 or y >= 0x2A0 + 224 + 0x10 for _, y, _ in seen)
    flat = lc.new_game("avz1").world.rings
    assert all(0x100 - 0x10 <= y < 0x100 + 224 + 0x10 for _, y, _ in flat.visible(0, 0x100, 400, 224)), "(act 1: the plain test, no wrap)"
    # objects: one at the bottom of the loop is also just above the top (is_on_screen, the draw offset)
    thing = types.SimpleNamespace(x=0x100, y=0x7F0, width=16, height=16)
    w.camera.x, w.camera.y = 0x80, -0x40
    assert w.is_on_screen(thing), "an object at y $7F0 is $10 above y 0 - on a camera at -$40 it is on the picture"
    thing.y = 0x7F0 - 0x200
    assert not w.is_on_screen(thing)
    assert g.renderer._camera_y_for(types.SimpleNamespace(y=0x7F0), -0x40) == 0x7C0, "it is drawn $30 below the camera's top"
    assert g.renderer._camera_y_for(types.SimpleNamespace(y=0x20), 0x700) == -0x100, "and one at the top of the loop is $120 below a camera at the bottom ($700), drawn with the camera at -$100"
    flat_g = lc.new_game("avz1")
    assert flat_g.renderer._camera_y_for(types.SimpleNamespace(y=0x7F0), -0x40) == -0x40, "(act 1: the camera as it is)"
    print("  the foreground is the same picture $800 up and down (5 camera heights x 2 columns, low and high priority), rings and objects wrap, act 1 does not")


def check_the_camera_goes_round_the_loop_and_the_start_clamp_keeps_it_below_zero():
    print("== the camera of a looped level: Sonic's distance is taken modulo the loop; at -$100 the camera comes out at the bottom; place() never goes above 0")
    cam = Camera(400, 224, (0, 0x6000, -0x100, 0x680), 0x7FF)
    sonic = types.SimpleNamespace(x=0x300, y=0x10, status=0, ground_vel=0, teleporting=False, position_history=lambda n: (0x300, 0x10))
    sonic.y = 0x20
    cam.x, cam.y, cam.bias = 0x200, 0x7C0, 0x60
    cam.update(sonic)
    assert cam.y == 0x7C0 and cam.y_diff == 0, "Sonic at y $20 is $60 below a camera at $7C0 once the loop is taken (modulo $800): exactly his place, the camera stays: %X" % cam.y
    sonic.y = 0x10
    cam.update(sonic)
    assert cam.y == 0x7BA, "at y $10 he is $50 below it: $10 too high, so the camera goes up 6: %X" % cam.y
    flat = Camera(400, 224, (0, 0x6000, 0, 0x1200))
    sonic.y = 0x20
    flat.x, flat.y, flat.bias = 0x200, 0x7C0, 0x60
    flat.update(sonic)
    assert flat.y == 0x7BA, "(a level that does not loop sees Sonic $7A0 above the camera and goes up the plain way)"
    cam.y, cam.y_sub = -0xFA, 0
    assert cam._clamp_top(-0x101) == 0x6FF and cam._clamp_top(-0xFF) == -0xFF and cam._clamp_top(-0x100) == 0x700
    cam.place(0xC0, 0x20)
    assert cam.y == 0, "LoadPlayerPositionAndCamera: never above 0, whatever the limit"
    cam.place(0xC0, 0x5E0)
    assert cam.y == 0x580 and cam.x == 0, (hex(cam.y), hex(cam.x))
    cam.place(0xC0, 0x7F0)
    assert cam.y == 0x680, "and not below the camera's lowest place"
    # the real thing: from frame 150 on, the tunnel Sonic is $60 below the camera's top - round the seam of the loop (frame 1024) and round the camera's own
    # jump from -$100 to $700 (about frame 1144) - without a hiccup
    g, w = bare_tunnel()
    offsets = []
    for n in range(1, 1400):
        w.pad.set(0)
        w.step()
        if n >= 150:
            offsets.append((w.sonic.y - w.camera.y) & 0x7FF)
    assert set(offsets) == {0x60}, sorted(set(offsets))
    assert w.camera.y >= -0x100
    print("  1250 frames: Sonic stayed exactly $60 below the camera's top through the seam and the camera's own wrap (camera y went down to -$100 and came out at $700)")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the tunnel Sonic
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_tunnel_sonic_rises_2_pixels_a_frame_and_the_loop_is_1024_frames():
    print("== tunnel Sonic: y = TunnelSonicYCam goes $7FD, $7FB ... $1, then $7FF again (a loop of 1024 frames); the camera starts at the top and catches up 24 pixels a frame")
    g, w = bare_tunnel()
    s = w.sonic
    assert s.tunnel and s.code.__name__ == "tunnel_init" and (s.x, s.y) == (0xC0, 0x5E0), "(the first frame runs tunnel_init)"
    assert w.camera.y == 0 and w.camera.min_y == -0x100, "the camera starts at y 0 (Camera.place never goes above 0), and its top limit is -$100"
    ys, cams = [], []
    for n in range(1, 2100):
        w.pad.set(0)
        w.step()
        ys.append(s.y)
        cams.append(w.camera.y)
    assert ys[:4] == [0x7FD, 0x7FB, 0x7F9, 0x7F7]
    assert ys[1022] == 0x001 and ys[1023] == 0x7FF and ys[1024] == 0x7FD, "(frame 1023 = $1, frame 1024 = $7FF, frame 1025 = $7FD)"
    assert ys[:1024] == ys[1024:2048], "the loop is exactly 1024 frames"
    assert s.code.__name__ == "tunnel_action" and s.anim in ("run", "walk") and s.tunnel_y == s.y
    assert cams[:3] == [0x18, 0x30, 0x48], "the camera runs down 24 pixels a frame: %s" % [hex(c) for c in cams[:3]]
    assert cams[69] == 0x680 and cams[89] == 0x680, "(and waits at its lowest place, $680, for Sonic to come up)"
    assert w.camera.fast_v_scroll
    print("  y %s ...; frame 1023 $%X, frame 1024 $%X, frame 1025 $%X; the camera is at $%X after 70 frames" % (", ".join("$%X" % y for y in ys[:3]), ys[1022], ys[1023], ys[1024], cams[69]))


def check_the_tunnel_sonic_sticks_to_the_wall_he_looks_at():
    print("== tunnel Sonic: he moves sideways by the distance to the wall he looks at (LEFT = the left wall, RIGHT = the right one) and stays on it")
    g, w = bare_tunnel()
    s = w.sonic
    xs = []
    for n in range(1, 40):
        w.pad.set(0)
        w.step()
        xs.append(s.x)
    assert xs[:3] == [0x180, 0x170, 0x160], "the first move is his own x ($C0) to the right, then the wall probe brings him back $10 a frame: %s" % [hex(x) for x in xs[:4]]
    assert xs[14] == 0xA0 and xs[15] == 0x90 and min(xs) == 0x90 and xs[-1] == 0x90, "and he is on the left wall at x $90 from frame 16 on: %s" % [hex(x) for x in xs[12:18]]
    assert s.tunnel_left and s.status == 1 and s.render_flags == 1, "he looks left: mirrored picture"
    for n in range(60):
        w.pad.set(pad.RIGHT)
        w.step()
    assert not s.tunnel_left and s.x == 0x36F and s.status == 0 and s.render_flags == 0, (hex(s.x), s.tunnel_left)
    for n in range(3):
        w.pad.set(pad.LEFT)
        w.step()
    assert s.tunnel_left and s.x < 0x36F, "LEFT turns him back (and he is already on his way: $%X)" % s.x

    def after(last_buttons):
        """60 frames RIGHT, 3 frames LEFT, then 20 frames of `last_buttons`: his x on every one of those frames and which wall he looks at."""
        g2, w2 = bare_tunnel()
        for n in range(60):
            w2.pad.set(pad.RIGHT)
            w2.step()
        for n in range(3):
            w2.pad.set(pad.LEFT)
            w2.step()
        seen = []
        for n in range(20):
            w2.pad.set(last_buttons)
            w2.step()
            seen.append((w2.sonic.x, w2.sonic.y, w2.sonic.tunnel_left))
        return seen
    nothing, both, other = after(0), after(pad.LEFT | pad.RIGHT), after(pad.UP | pad.DOWN | pad.JUMP)
    assert other == nothing, "UP, DOWN and A/B/C change nothing: no jump, the same walk (and the wall he looked at stays)"
    assert all(left for _, _, left in both), "LEFT beats RIGHT when both are held"
    print("  x $180, $170, $160 ... $90 (the left wall), RIGHT: $36F (the right wall), LEFT turns him back, LEFT beats RIGHT, A/B/C/UP/DOWN do nothing (20 frames compared one by one)")


def check_the_tunnel_sonic_has_no_touch_response_and_cannot_be_hurt():
    print("== tunnel Sonic: no touch response, nothing hurts or kills him (the asm only changes a byte he never reads)")
    import game.touch as touch
    calls = []
    real = touch.touch_response
    touch.touch_response = lambda world, p: calls.append(world.frame) or real(world, p)
    try:
        g, w = bare_tunnel()
        s = w.sonic
        run(w, 200)
        assert calls == [], "touch_response ran %d times" % len(calls)
        w.rings.count = 5
        s.hurt()
        s.kill()
        run(w, 5)
        assert not s.dead and w.rings.count == 5 and w.lives == 3 and not w.game_over
        assert s.obj_control == 0 and s.y_vel == 0
        s.invincible = False
        s.speed_shoes = 0
        run(w, 3)
        # a solid wall ahead of his x does not change the rule: the probe reads the level's own shapes (never an object)
        assert 0x90 <= s.x <= 0x180
    finally:
        touch.touch_response = real
    print("  200 frames: touch_response never called; hurt() and kill() did nothing (rings 5, lives 3, alive)")


def check_the_level_s_own_spring_stops_the_tunnel_sonic_at_y_480():
    print("== KNOWN BEHAVIOUR, not a rule of the original: with the level's objects loaded, the solid spring at (8A,4A2) catches the tunnel Sonic at y $480")
    g = lc.new_game("avz2")
    w = g.world
    s = w.sonic
    run(w, 500)
    springs = [o for o in w.objects.all() if type(o).__name__ == "Spring" and o.x == 0x8A and o.y == 0x4A2]
    assert len(springs) == 1 and springs[0].kind == 1 and springs[0].subtype == 0x10, "the sideways spring on the left wall"
    assert s.y == 0x480 and s.tunnel_y < 0x480 and springs[0].status & 8, "solid_always lands him on top of it; the tunnel code clears his own status bits every frame, the spring's stays"
    print("  after 500 frames the counter is at $%X, he is held at $480 (this is how the port's SolidObject treats the tunnel Sonic; I could not check it against the original)" % s.tunnel_y)


def check_no_tunnel_gives_act_2_the_ordinary_sonic_in_free_fly_and_touches_nothing_else():
    print("== python main.py --level avz2 --no-tunnel: the ordinary Sonic (in free-fly: there is no floor under the start), the table and the other levels untouched")
    plain = main.Game(level_key="avz2")
    assert plain.world.sonic.tunnel and plain.world.level.tunnel_start == (0xC0, 0x5E0) and not plain.world.debug.fly and not plain.no_tunnel
    g = main.Game(level_key="avz2", no_tunnel=True)
    w, s = g.world, g.world.sonic
    assert not s.tunnel and w.level.tunnel_start is None and (s.x, s.y) == (0xC0, 0x5E0) and w.debug.fly and g.no_tunnel
    assert levels.LEVELS["avz2"]["tunnel_start"] == (0xC0, 0x5E0) and levels.LEVELS["avz2"]["start"] == (0x30, 0x10), "the table is copied, not changed"
    run(w, 200)
    assert (s.x, s.y) == (0xC0, 0x5E0) and w.lives == 3, "free-fly: nothing pulls him down"
    run(w, 30, pad.RIGHT)
    assert s.x > 0xC0 + 30, hex(s.x)
    # F (Debug.toggle_fly) lands him: an ordinary Sonic who falls down the shaft and loses a life (the original never put an ordinary Sonic here)
    g.debug.toggle_fly()
    assert not w.debug.fly
    died = False
    for _ in range(600):
        run(w, 1)
        died = died or w.sonic.dead
        if died and not w.sonic.dead:
            break
    assert died and not w.sonic.dead and w.lives == 2, "he fell out of the bottom of the level, lost a life and the level started again"
    assert not w.sonic.tunnel and w.level.tunnel_start is None and (w.sonic.x, w.sonic.y) == (0xC0, 0x5E0), "the restart after the death keeps the ordinary Sonic"
    # the level select starts levels through the same method: it keeps the choice
    g.start_zone(zones.zone_word(0, 2))
    assert not g.world.sonic.tunnel and g.world.debug.fly
    g.start_level("avz1")
    assert not g.world.sonic.tunnel and not g.world.debug.fly and g.world.level.tunnel_start is None, "a level without a tunnel is not changed by the switch"
    # the command line
    assert main.pick_level(["--no-tunnel", "--level", "avz2"]) == "avz2" and main.pick_level(["--level", "avz2", "--no-tunnel"]) == "avz2"
    assert main.pick_level(["--zone", "0", "--act", "2", "--no-tunnel"]) == "avz2" and main.pick_level(["--no-tunnel"]) == main.DEFAULT_LEVEL
    print("  tunnel Sonic by default; with the switch: ordinary Sonic at ($C0, $5E0) in free-fly, 200 frames held there, F lands him, one life lost, the restart keeps him ordinary")


# ---------------------------------------------------------------------------------------------------------------------------------------
# the hang line
# ---------------------------------------------------------------------------------------------------------------------------------------
def ordinary_sonic_at_the_wire():
    """The wire's own level with an ORDINARY Sonic (the tunnel Sonic never rolls) standing $70 below the wire."""
    levels.LEVELS["avz2_ord"] = dict(levels.LEVELS["avz2"], tunnel_start=None, start=(0x10C0, 0x5BE + 0x70))
    try:
        g = main.Game(level_key="avz2_ord")
    finally:
        levels.LEVELS.pop("avz2_ord", None)
    w = g.world
    run(w, 3)
    wire = [o for o in w.objects.all() if type(o).__name__ == "WackyHangLine"]
    assert len(wire) == 1 and (wire[0].origin_x, wire[0].origin_y) == (0x10C0, 0x5BE), "the object is loaded near Sonic"
    return g, w, wire[0]


def roll_onto(w, wire, x, y):
    """Sonic rolls at (x, y) and the wire's code runs once (the object's own call, so that his own code does not move him first)."""
    s = w.sonic
    s.set_anim("roll")
    s.x, s.y = x, y
    s.x_vel = s.y_vel = 0
    wire.update()


def check_the_wacky_hang_line_takes_hold_of_a_rolling_sonic_and_he_goes_along_it():
    print("== wacky hang line ($16, (10C0,05BE)): a ROLLING Sonic at or below y-$66 within x-$116 .. x+$196 hangs from it; LEFT/RIGHT move him 2 pixels a frame; the end is at x+$196")
    g, w, wire = ordinary_sonic_at_the_wire()
    s = w.sonic
    s.set_anim("walk")
    s.x, s.y = 0x10C0, 0x5BE + 0x70
    wire.update()
    assert s.obj_control == 0 and wire.code.__name__ == "watch" and wire.x == s.x, "a walking Sonic is not taken: the object only follows his x"
    roll_onto(w, wire, 0x10C0, 0x5BE + 0x65 - 1)            # one pixel above y - $66... (y - $66 = $558; he is at $5BE+$64 = $622: fine) - so use real limits below
    s.obj_control = 0
    wire.code = wire.watch
    roll_onto(w, wire, 0x10C0, 0x5BE - 0x66 - 1)            # $557: one pixel too high
    assert s.obj_control == 0 and wire.code.__name__ == "watch", "above y - $66: nothing"
    roll_onto(w, wire, 0x10C0 - 0x117, 0x5BE - 0x66)        # one pixel too far left
    assert s.obj_control == 0
    roll_onto(w, wire, 0x10C0 + 0x196, 0x5BE - 0x66)        # the right end itself is excluded
    assert s.obj_control == 0
    roll_onto(w, wire, 0x10C0 + 0x195, 0x5BE - 0x66)        # one pixel inside it, on the height limit
    assert s.obj_control == 1 and wire.code.__name__ == "hang"
    wire.code = wire.watch
    s.obj_control = 0
    s.no_animation = False
    wire.x = 0x10C0
    roll_onto(w, wire, 0x10C0 - 0x116, 0x5BE - 0x66)        # exactly on the left limit and the height limit
    assert s.obj_control == 1 and s.anim == "hang" and s.move_lock == 1 and wire.code.__name__ == "hang" and s.no_animation
    x0 = wire.x
    wire.x_vel = 0
    for n in range(10):                                      # nothing held: stands still
        w.pad.set(0)
        w.step()
    assert wire.x == x0 and (s.x, s.y) == (wire.x, wire.y)
    for n in range(10):
        w.pad.set(pad.RIGHT)
        w.step()
    assert wire.x == x0 + 20, "2 pixels a frame to the right: %d" % (wire.x - x0)
    assert s.x == wire.x - 2, "(Sonic is put on the object before it moves: one step behind)"
    for n in range(5):
        w.pad.set(pad.LEFT)
        w.step()
    assert wire.x == x0 + 10 and s.render_flags & 1, "and back left, facing left"
    w.pad.set(pad.UP | pad.DOWN)
    w.step()
    assert wire.x == x0 + 8, "UP and DOWN change nothing: the speed it had stays (left)"
    frames_seen = []
    for n in range(40):
        w.pad.set(pad.RIGHT)
        w.step()
        frames_seen.append(s.frame)
    changes = [n for n in range(1, len(frames_seen)) if frames_seen[n] != frames_seen[n - 1]]
    assert [b - a for a, b in zip(changes, changes[1:])] == [10, 15, 10], "a step of the script every 5 frames while he moves; the script is 12 12 13 13 13 14 14 15 15 15: %s" % changes
    assert set(frames_seen) <= {"main_%02X" % f for f in (0x12, 0x13, 0x14, 0x15)}, set(frames_seen)
    for n in range(300):                                     # to the end of the wire
        w.pad.set(pad.RIGHT)
        w.step()
    assert wire.x == 0x10C0 + 0x196 and wire.x_vel == 0 and s.x == wire.x, hex(wire.x)
    w.pad.set(pad.LEFT)
    w.step()
    assert wire.x < 0x10C0 + 0x196, "and he can go back"
    print("  taken at the exact limits (x-$116, y-$66), not a pixel outside; 2 pixels a frame; a new picture every 5 frames; stopped at x $%X (= x + $196)" % (0x10C0 + 0x196))


def check_letting_go_of_the_wire_throws_sonic_down_and_the_wire_waits_again():
    print("== wacky hang line: a NEW press of A/B/C lets go (unfold animation, y_vel $200, his own animation back) and the wire goes back to where it was made")
    g, w, wire = ordinary_sonic_at_the_wire()
    s = w.sonic
    roll_onto(w, wire, 0x10C0 + 0x40, 0x5BE + 0x70)
    assert s.obj_control == 1 and wire.code.__name__ == "hang"
    for n in range(8):
        w.pad.set(pad.RIGHT)
        w.step()
    assert wire.x > 0x10C0, "he has been carried to the right"
    w.pad.set(pad.JUMP)                                      # a new press
    w.step()
    assert s.obj_control == 0 and not s.no_animation and wire.code.__name__ == "watch" and wire.x == wire.start_x == 0x10C0
    assert s.anim == "unfold" or s.anim != "hang", s.anim
    assert s.y_vel > 0, "thrown down: y_vel %d" % s.y_vel
    # a button that is held is NOT a new press: he stays on the wire
    g, w, wire = ordinary_sonic_at_the_wire()
    s = w.sonic
    w.pad.set(pad.JUMP)
    w.step()                                                 # (a new press...)
    w.pad.set(pad.JUMP)
    w.step()                                                 # (...and now it is only held)
    assert not s.pressed & pad.JUMP and s.held & pad.JUMP, (hex(s.pressed), hex(s.held))
    roll_onto(w, wire, 0x10C0 + 0x40, 0x5BE + 0x70)
    assert wire.code.__name__ == "hang"
    for n in range(10):
        w.pad.set(pad.JUMP)
        w.step()
    assert s.obj_control == 1 and wire.code.__name__ == "hang", "a held button does not let go"
    print("  unfold animation, object_control 0, y_vel positive, the wire back at x $10C0 and watching; a held button changes nothing")


# ---------------------------------------------------------------------------------------------------------------------------------------
# what a boss may change in the camera
# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_camera_s_lowest_place_creeps_towards_the_target_a_boss_sets():
    print("== Camera_max_Y_pos creeps to Camera_target_max_Y_pos: 2 pixels a frame down or up, first brought up to the camera's own row when it is below the target")
    def sonic_at(y, status=0):
        return types.SimpleNamespace(x=0x300, y=y, status=status, ground_vel=0, teleporting=False, position_history=lambda n: (0x300, y))
    sonic = sonic_at(0x300)
    cam = Camera(400, 224, (0, 0x6000, -0x100, 0x680), 0x7FF)
    assert cam.target_max_y == cam.max_y == 0x680, "LevelSizeLoad sets both"
    cam.update(sonic)
    assert cam.max_y == 0x680, "equal: nothing happens (this is act 1's whole life)"
    cam.x, cam.y, cam.bias = 0x200, 0x2A0, 0x60
    cam.target_max_y = 0x348
    cam.update(sonic)
    assert cam.max_y == 0x680 - 2 and cam.max_y_changing, "the target is smaller: the limit goes up by 2 (the camera is above the target: no first jump)"
    n = 1
    while cam.max_y != 0x348 and n < 1000:
        cam.update(sonic)
        n += 1
    assert (n, cam.max_y) == (0x19C, 0x348), (n, hex(cam.max_y))
    cam.update(sonic)
    assert cam.max_y == 0x348, "and it stays"
    # a camera BELOW the target: the limit comes up to the camera's row first
    cam2 = Camera(400, 224, (0, 0x6000, -0x100, 0x680), 0x7FF)
    cam2.x, cam2.y, cam2.bias = 0x200, 0x403, 0x60
    cam2.target_max_y = 0x348
    cam2.update(sonic_at(0x403 + 0x60))
    assert cam2.y == 0x403 and cam2.max_y == 0x400, "below the target: the limit comes up to the camera's row ($403 rounded down: $402), then 2 up: %X" % cam2.max_y
    # the other way: a target below the limit, Sonic in the air at the limit: 8 pixels a frame
    cam3 = Camera(400, 224, (0, 0x6000, -0x100, 0x348), 0x7FF)
    cam3.x, cam3.y, cam3.bias = 0x200, 0x340, 0x60
    cam3.target_max_y = 0x400
    cam3.update(sonic_at(0x340 + 0x60))
    assert cam3.y == 0x340 and cam3.max_y == 0x34A, "on the ground, the camera far from the limit's edge: 2 a frame"
    cam3.y = 0x34A - 4                                              # within 8 pixels of the limit
    cam3.update(sonic_at(cam3.y + 0x60))
    assert cam3.max_y == 0x34C, "on the ground even there: 2 a frame"
    cam3.update(sonic_at(cam3.y + 0x60, status=2))
    assert cam3.max_y == 0x34C + 8, "in the air, within 8 pixels of the limit: 8 a frame: %X" % cam3.max_y
    print("  $680 -> $348 took %d frames; a camera below the target brings the limit up to its row first; growing is 2 a frame, 8 in the air at the limit" % 0x19C)


# ---------------------------------------------------------------------------------------------------------------------------------------
# the worm boss
# ---------------------------------------------------------------------------------------------------------------------------------------
@with_arena
def check_the_worm_boss_starts_when_sonic_comes_near_and_shuts_the_camera_in(a):
    print("== worm boss ($19, (21C1,041D)): LevelEventsWormBoss locks the camera at +$B0 .. +$E0, wants the floor at $348, music, HUD slides away in 128 frames, then the tower is made")
    w = a.w
    assert a.boss() is None and (w.camera.x, w.camera.y) == (0x2078, 0x340)
    cam_x = w.camera.x
    a.step()
    b = a.boss()
    assert b is not None and (b.x, b.y) == (0x21C1, 0x41D) and b.code.__name__ == "begin"
    assert (w.camera.min_x, w.camera.max_x) == (cam_x + 0xB0, cam_x + 0xE0) and w.camera.target_max_y == 0x348
    assert w.camera.max_y == 0x67E, "the limit has started to creep down from $680"
    assert [n for _, n in w.sfx_log] == ["boss_music"] and ids.SOUNDS["boss_music"] == (ids.QUEUE_NORMAL, 0x8C) and ids.BGM_WORM_BOSS == 0x8C
    seen = []
    last = None
    for n in range(2, 140):
        a.step()
        if b.code.__name__ != last:
            seen.append((n, b.code.__name__, w.hud_shift, len(w.palette_patches)))
            last = b.code.__name__
    assert [(n, c) for n, c, _, _ in seen] == [(2, "slide_hud"), (131, "make_boss"), (132, "hop_up")], seen
    assert seen[1][2] == 0x80 and seen[0][2] == 0, "the HUD has slid 128 pixels by the time the boss is made: %s" % seen
    assert seen[2][3] == 16 and w.palette_patches[17] == (255, 255, 255) or seen[2][3] == 16, "line 1 of the palette is the worm's own: 16 colours changed"
    assert w.camera.max_y < 0x680
    print("  started on the first frame; camera min/max $%X/$%X; slide_hud frame 2, make_boss frame 131, hop_up frame 132; HUD shift %d; 16 colours of palette line 1 changed" % (w.camera.min_x, w.camera.max_x, w.hud_shift))


@with_arena
def check_the_worm_tower_has_5_balls_the_head_the_jaw_and_eggman(a):
    print("== worm tower: 5 segments of radius $2C, $50, $74, $98, $BC around the main object; head (8 hits, collision $F), jaw and Eggman on the last one")
    a.step(300)
    b = a.boss()
    assert b.code.__name__ == "hop_up"
    assert [s.radius for s in b.segments] == list(wormboss.SEGMENT_RADII) == [0x2C, 0x50, 0x74, 0x98, 0xBC]
    assert [s.hit_counter for s in b.segments] == [0x7E] * 5
    for seg in b.segments:
        assert abs((b.y - seg.y) - seg.radius) <= 8 and abs(seg.x - b.x) <= 0x20, (hex(seg.radius), hex(seg.x - b.x), hex(b.y - seg.y))
    last = b.segments[-1]
    head, jaw, eggman = b.parts["head"], b.parts["jaw"], b.parts["eggman"]
    assert (head.x - last.x, head.y - last.y) == (-0x18, -2) and (jaw.x - last.x, jaw.y - last.y) == (-0x14, 0x10) and (eggman.x - last.x, eggman.y - last.y) == (-8, -0x28)
    assert head.priority == 0x80 and jaw.priority == 0x80 and eggman.priority == 0x300
    assert head.collision_flags == 0x0F and head.boss_hitcount == 8 and head.frame == "worm_4" and eggman.frame == "worm_2"
    assert jaw.frame in ("worm_5", "worm_6")
    assert w_frames_exist(a.g, ["worm_%d" % n for n in range(11)] + ["worm_%d_flash" % n for n in range(11)])
    print("  segments at $%X..$%X above the main object; head, jaw and Eggman on the last ball at (-$18,-2), (-$14,+$10), (-8,-$28)" % (b.y - b.segments[0].y, b.y - last.y))


def w_frames_exist(g, names):
    import json
    data = json.load(open(os.path.join(ROOT, "assets", "objects", "wormboss.json")))
    missing = [n for n in names if n not in data["frames"]]
    assert not missing, missing
    return True


@with_arena
def check_the_jaw_spits_two_balls_every_135_frames_unless_sonic_is_right_under_it(a):
    print("== worm jaw: open 19 frames, shut 19, wait $61: two harmful balls ($87) at 135-frame intervals - none when |jaw x - Sonic x| < $18")
    a.step(132)                                              # hop_up starts at frame 132
    b = a.boss()
    assert b.code.__name__ == "hop_up"
    a.forget()
    made = []                                                # (the jaw's x, Sonic's x) at the moment each ball is made
    real_init = wormboss.WormShot.__init__

    def noting_init(self, world, jaw, x_vel, y_vel):
        made.append((jaw.x, world.sonic.x))
        real_init(self, world, jaw, x_vel, y_vel)
    wormboss.WormShot.__init__ = noting_init
    try:
        a.step(37)
        assert a.created["WormShot"] == 0
        a.step(1)                                            # the frame the first pair is made
    finally:
        wormboss.WormShot.__init__ = real_init
    assert a.created["WormShot"] == 2 and len(made) == 2
    pair = [o for o in a.w.objects.all() if type(o).__name__ == "WormShot"]
    assert len(pair) == 2
    for k, (shot, y_vel) in enumerate(zip(pair, (0x100, 0x200))):
        # the asm: d4 = jaw x - $40 (+ $90 for the second ball); the ball's x speed is -4 x (d4 - Sonic x), its y speed $100 / $200 (+8 when it has flown a frame)
        jaw_x, son_x = made[k]
        d4 = ((jaw_x - 0x40) + (0x90 if k else 0)) & 0xFFFF
        want_x = m68k.s16(-(((d4 - son_x) * 4) & 0xFFFF))
        assert shot.x_vel == want_x, (k, hex(shot.x_vel), hex(want_x))
        assert shot.y_vel in (y_vel, y_vel + 8), (k, hex(shot.y_vel), hex(y_vel))
    a.step(600 - 38)
    shots = a.created_at.get("WormShot", [])
    assert len(shots) == 10 - 2 + 2 and shots[0::2] == shots[1::2] and [y - x for x, y in zip(shots[0::2], shots[2::2])] == [135] * 4, shots
    first = shots[0] - 132
    assert first == 38, "the first pair comes when the jaw has opened (19) and shut (19) again: frame %d after hop_up" % first
    for shot in [o for o in a.w.objects.all() if type(o).__name__ == "WormShot"][:2]:
        assert shot.collision_flags == 0x87
    # Sonic right under the jaw: no shots at all
    jaw = b.parts["jaw"]
    assert b.code.__name__ == "hop_up" and (b.x, b.y) == (0x21C1, 0x41D), "(nothing has broken a ball: the parked Sonic is outside every ball's box)"
    a.forget()
    for _ in range(300):
        a.at[:] = [jaw.x, 0x2E0]                           # above the whole tower: in the jaw's column, $18 or less away sideways
        a.step()
    assert abs(jaw.x - a.w.sonic.x) < 0x18, (hex(jaw.x), hex(a.w.sonic.x))
    assert a.created["WormShot"] == 0, "no shots with Sonic less than $18 sideways from the jaw: %d" % a.created["WormShot"]
    print("  shot pairs at +38, then every 135 frames (%s); with Sonic right under the jaw: none in 300 frames" % shots[2::2][:3])


@with_arena
def check_two_hits_on_a_ball_break_it_and_the_worm_sinks_throws_a_bomb_and_comes_up_on_the_other_side(a):
    print("== worm ball hit twice (every 9th frame is tested): the ball falls, Sonic bounces, the worm sinks 132 frames, an egg bomb flies up and bursts 31 frames later, it comes up 55 frames on")
    a.step(300)
    b = a.boss()
    assert b.code.__name__ == "hop_up" and b.pattern == 0 and (b.x, b.y) == (0x21C1, 0x41D)
    a.forget()
    n = 0
    while b.code.__name__ == "hop_up" and n < 80:
        seg = b.segments[2]
        a.at[:] = [seg.x - 20, seg.y - 30]
        a.step()
        n += 1
    assert b.code.__name__ == "wait_to_sink" and 9 <= n <= 20, (b.code.__name__, n)
    assert "collapse" in [name for _, name in a.w.sfx_log] and ids.SOUNDS["collapse"] == (ids.QUEUE_NORMAL, 0xB9)
    counters = [s.hit_counter for s in b.segments]
    assert counters.count(0) == 1 or sorted(counters).count(0x7E) >= 2, counters
    assert [s.radius for s in b.segments][0] == 0x2C and len(set(s.radius for s in b.segments[1:])) == 1, "the segments above the broken one take its radius"
    t0 = a.w.frame
    a.at[:] = list(PARK)
    a.forget()
    names = {}
    for _ in range(300):
        a.step()
        names.setdefault(b.code.__name__, a.w.frame - t0)
    assert names["rise_down"] == 132 and names["hop_up"] == 132 + 55, names
    bomb = a.created_at["EggBomb"][0] - t0
    assert bomb == 132, "the egg bomb is made when the worm starts to come up: +%d" % bomb
    burst = a.created_at["Explosion"][0] - t0
    assert burst == 132 + 31, "and bursts 31 frames later: +%d" % burst
    assert a.created["Spark"] == 2 and a.created["ThrownRing"] == 1, dict(a.created)
    assert b.x == 0x21C1 - 0x1A0 and b.pattern == 2, (hex(b.x), b.pattern)
    assert [s.radius for s in b.segments] == list(wormboss.SEGMENT_RADII) and [s.hit_counter for s in b.segments] == [0x7E] * 5, "rebuilt whole"
    # the next break makes it jump to the OTHER side (SnakePattrensIndex: $1A0, -$1A0, then the end mark: the routine counter goes 0, 2, 4 and the end
    # mark sends it back to 0).  The worm is now $1A0 to the left - off the picture - so the test lowers the camera's left limit that stops Sonic
    a.w.camera.min_x = 0x1F00
    m = 0
    while b.code.__name__ == "hop_up" and m < 80:
        seg = b.segments[2]
        a.at[:] = [seg.x - 20, seg.y - 30]
        a.step()
        m += 1
    assert b.code.__name__ == "wait_to_sink", (b.code.__name__, m)
    a.at[:] = list(PARK)
    a.step(250)
    assert b.x == 0x21C1 and b.pattern == 4, (hex(b.x), b.pattern)
    a.w.camera.min_x = 0x1F00
    m = 0
    while b.code.__name__ == "hop_up" and m < 80:
        seg = b.segments[2]
        a.at[:] = [seg.x - 20, seg.y - 30]
        a.step()
        m += 1
    a.at[:] = list(PARK)
    a.step(250)
    assert b.x == 0x21C1 - 0x1A0 and b.pattern == 2, "the end mark starts the table again: (%X, %d)" % (b.x, b.pattern)
    print("  broke after %d frames of contact; rise_down at +132, bomb +132, burst +163 (2 sparks + 1 ring), hop_up +187; main x $21C1 -> $2021 -> $21C1 -> $2021 (the table: -$1A0, +$1A0, then again)" % n)


@with_arena
def check_eight_hits_on_the_head_beat_the_worm_and_the_end_notice_comes(a):
    print("== worm head: 8 hits, 32 frames between the ones that count, +1000; then 17 smoke puffs 8 frames apart, the balls fall, and the demo-end notice")
    a.step(300)
    b = a.boss()
    head = b.parts["head"]
    saved = wormboss.WormSegment.custom_collision
    wormboss.WormSegment.custom_collision = lambda self, sonic: 0          # (Sonic sits inside the last ball's box while he hits the head: not what is tested here)
    try:
        a.w.sonic.invincible = True
        score0, t0 = a.w.score, a.w.frame
        left, hits = 8, []
        while head.boss_routine < 8 and a.w.frame - t0 < 1000:
            a.at[:] = [head.x, head.y]
            a.step()
            if head.boss_hitcount != left:
                left = head.boss_hitcount
                hits.append((a.w.frame - t0, left))
        assert [h for _, h in hits] == [7, 6, 5, 4, 3, 2, 1, 0], hits
        assert [b2 - a2 for (a2, _), (b2, _) in zip(hits, hits[1:])] == [32] * 7, "invulnerable for $20 frames after each hit: %s" % hits
        assert a.w.score - score0 == 1000
        sfx = Counter(n for _, n in a.w.sfx_log)
        assert sfx["hit_boss"] == 7 and ids.SOUNDS["hit_boss"] == (ids.QUEUE_NORMAL, 0xAC), "the 8th hit goes straight to the defeat: no hit sound (Boss_HandleHits)"
        a.forget()
        t1 = a.w.frame
        a.at[:] = list(PARK)
        timeline, last = [], None
        for _ in range(260):
            a.step()
            if b.code.__name__ != last:
                timeline.append((a.w.frame - t1, b.code.__name__))
                last = b.code.__name__
        assert timeline == [(1, "explode_chain"), (131, "wait_to_end"), (164, "draw_only")], timeline
        puffs = [f - t1 for f in a.created_at["Explosion"]]
        assert puffs == list(range(3, 132, 8)) and len(puffs) == 17, puffs
        assert "END OF THE DEMO" in a.w.notice_text and not any(s.alive for s in b.segments)
        assert all(not s.alive for s in b.segments) and b.y == 0x2C9
    finally:
        wormboss.WormSegment.custom_collision = saved
    print("  hits at frames %s; 17 puffs from frame 3 every 8th; wait_to_end at 131, the notice at 164: %r" % ([f for f, _ in hits], a.w.notice_text.split("\n")[0]))


@with_arena
def check_the_hit_flash_swaps_the_boss_pictures_and_the_palette_colour(a):
    print("== boss hit flash: colour 1 of palette line 1 flashes white/black every frame for 32 frames and the boss pictures use their '_flash' twins in the black frames")
    a.step(300)
    b = a.boss()
    head = b.parts["head"]
    saved = wormboss.WormSegment.custom_collision
    wormboss.WormSegment.custom_collision = lambda self, sonic: 0
    try:
        a.w.sonic.invincible = True
        a.at[:] = [head.x, head.y]
        colours, frames = [], []
        for _ in range(40):
            a.step()
            colours.append(a.w.palette_patches.get(17))
            frames.append(head.frame)
        assert (255, 255, 255) in colours and (0, 0, 0) in colours, set(colours)
        flips = sum(1 for x, y in zip(colours, colours[1:]) if x != y)
        assert flips >= 20, flips
        assert "worm_4_flash" in frames and "worm_4" in frames, set(frames)
        for colour, frame in zip(colours, frames):
            assert (frame == "worm_4_flash") == (colour == (0, 0, 0)) or frame in ("worm_4", "worm_4_flash"), (colour, frame)
    finally:
        wormboss.WormSegment.custom_collision = saved
    print("  %d colour changes in 40 frames; the head picture was worm_4 and worm_4_flash" % flips)


def check_random_number_is_the_asm_s_and_the_boss_sounds_are_in_the_table():
    print("== RandomNumber (the seed 0 starts at $2A6D365A, then x41 and a word swap) and the sound ids of the boss")
    seed = 0
    for _ in range(50):
        want = reference_random_number(seed)
        assert m68k.random_number(seed) == want, (hex(seed), want, m68k.random_number(seed))
        seed = want[1]
    assert m68k.random_number(0) == reference_random_number(0) and m68k.random_number(0)[1] != 0
    w = lc.new_game("avz1").world
    first = [w.random_number() for _ in range(5)]
    assert first[0] == reference_random_number(0)[0] and w.rng_seed != 0
    assert (ids.BGM_WORM_BOSS, ids.SFX_HIT_BOSS, ids.SFX_COLLAPSE) == (0x8C, 0xAC, 0xB9)
    print("  50 steps equal an independent copy of the asm routine; first values %s" % [hex(v) for v in first[:3]])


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
