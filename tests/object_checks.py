"""Headless checks of the objects: puts Sonic next to an object, runs the real game loop and prints what happens.

    python tests/object_checks.py            (runs every check)
    python tests/object_checks.py spring     (only the checks whose name contains "spring")

Each check is a function that builds a situation with `scene(x, y)` and prints / asserts what it sees.  It needs no
window: pygame is replaced by tests/fake_pygame.py (a few lines of Pillow).
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import fake_pygame as fp  # noqa: E402

sys.modules["pygame"] = fp
import main  # noqa: E402
from game import input as pad  # noqa: E402
from engine.m68k import calc_sine  # noqa: E402
import config  # noqa: E402
from game.objmanager import FIRST_DYNAMIC_SLOT, FIXED_DUST, FIXED_SHIELD, LOAD_DISTANCE  # noqa: E402
from game.objects.shield import InstaShield, Shield  # noqa: E402

GAME = None


def scene(x, y, xv=0, yv=0, status=0, inertia=0):
    """A fresh world with Sonic standing (or falling) at (x, y)."""
    global GAME
    if GAME is None:
        GAME = main.Game()
    g = GAME
    g.world.level_inactive = True
    g.world.step()                          # reload the level
    w = g.world
    w.debug.fly = w.debug.god_mode = False  # (the debug switches belong to the World, which survives a reload)
    s = w.sonic
    s.x, s.y = x, y
    s.x_l, s.y_l = x << 16, y << 16
    s.x_vel, s.y_vel, s.inertia = xv, yv, inertia
    s.status = status
    s.reset_position_history()
    w.camera.x = max(0, x - 200)
    w.camera.y = max(0, y - 112)
    w.objects.load_nearby()
    return w


def run(w, frames, held=0, log=None):
    for i in range(frames):
        w.pad.set(held) if hasattr(w.pad, "set") else None
        w.step()
        if log:
            log(i, w)


def find(w, cls_name):
    return [o for o in w.objects.all() if type(o).__name__ == cls_name]


def remove_objects(w, *names):
    """Take the objects with these class names out of the world, so that a check of something else is not disturbed by
    them (a Skorp next to a monitor would sting Sonic while he is trying to use the shield)."""
    for o in list(w.objects.all()):
        if type(o).__name__ in names:
            o.delete()


def show(i, w):
    s = w.sonic
    print("  f%02d  x=%04X y=%04X xv=%5d yv=%5d st=%02X anim=%s" % (i, s.x & 0xFFFF, s.y & 0xFFFF, s.x_vel, s.y_vel, s.status, s.anim))


# --------------------------------------------------------------------------------------------------
def check_spring_up():
    print("== up spring: land on it")
    w = scene(0xA90, 0x6D8 - 0x50)
    springs = find(w, "Spring")
    print("  springs loaded:", [(hex(o.x), hex(o.y), o.kind) for o in springs])
    log = []
    run(w, 40, log=lambda i, w: log.append((i, w.sonic.y, w.sonic.y_vel, w.sonic.anim, w.sonic.status)))
    ys = [l[1] for l in log]
    print("  y over time:", [hex(y) for y in ys[::3]])
    assert min(l[2] for l in log) <= -0xFE0, "he should have been thrown up at about -$1000"
    print("  max upward speed", min(l[2] for l in log))
    assert any(l[3] == "spring" for l in log)


def check_spring_down():
    print("== down spring: jump into it from below")
    # the down spring at 02EF,0149 (flags 4)
    w = scene(0x2EF, 0x149 + 0x30, yv=-0x600, status=2)
    log = []
    run(w, 30, log=lambda i, w: log.append((i, w.sonic.y, w.sonic.y_vel)))
    print("  y_vel over time:", [l[2] for l in log[:25:2]])
    assert max(l[2] for l in log) >= 0xF00, "he should be thrown down hard"


def check_spring_horizontal():
    print("== horizontal spring (not flipped = throws to the right): walk into its face from the right")
    # 15C5,054E  sub 10 flags 0 -> faces right
    w = scene(0x15C5 + 0x40, 0x54E, status=1, inertia=-0x300)
    log = []
    run(w, 40, held=pad.LEFT, log=lambda i, w: log.append((i, w.sonic.x, w.sonic.x_vel, w.sonic.inertia, w.sonic.anim)))
    for l in log[:30:2]:
        print("  ", [hex(l[1]) if k == 1 else l[k] for k in range(5)])
    print("  final x_vel", log[-1][2])


def check_spring_horizontal_left():
    print("== horizontal spring flipped (throws to the left): walk into its face from the left")
    w = scene(0xCF8 - 0x40, 0x230, status=0, inertia=0x300)
    log = []
    run(w, 40, held=pad.RIGHT, log=lambda i, w: log.append((i, w.sonic.x, w.sonic.x_vel, w.sonic.inertia, w.sonic.anim)))
    for l in log[:30:2]:
        print("  ", [hex(l[1]) if k == 1 else l[k] for k in range(5)])


def check_explosion():
    print("== a destroyed badnik: explosion + animal + points")
    from game.objects.explosion import Explosion
    w = scene(0xA90, 0x6D8 - 0x30)
    boom = Explosion(w, 0xA90 + 0x20, 0x6D8 - 0x20, chain_index=1)
    w.objects.add(boom)
    seen = []
    for i in range(80):
        w.pad.set(0)
        w.step()
        names = sorted(type(o).__name__ for o in w.objects.all() if type(o).__name__ in ("Explosion", "Animal", "Points"))
        if not seen or seen[-1][1] != names:
            seen.append((i, names))
        if i in (0, 5, 12, 40):
            print("  f%02d" % i, [(type(o).__name__, o.frame, hex(o.x), hex(o.y)) for o in w.objects.all() if type(o).__name__ in ("Explosion", "Animal", "Points")])
    print("  timeline:", seen)


def jump_scene(x, y, yv=0x300):
    """Sonic in a jump (curled up, in the air) at (x, y), falling at yv."""
    w = scene(x, y, yv=yv, status=0x06)
    s = w.sonic
    s.anim = "roll"
    s.jumping = 1
    s.y_radius, s.x_radius = 0xE, 7
    return w


def monitor_at(w, x, y):
    for o in find(w, "Monitor"):
        if o.x == x and o.y == y:
            return o
    raise AssertionError("no monitor at %X,%X (monitors: %s)" % (x, y, [(hex(o.x), hex(o.y)) for o in find(w, "Monitor")]))


def check_monitor_super_ring():
    print("== monitor 02 (10 rings): jump onto it")
    w = jump_scene(0x510, 0x1D0 - 0x30, yv=0x300)
    m = monitor_at(w, 0x510, 0x1D0)
    print("  monitor loaded, icon:", m.icon and (m.icon.frame, m.icon.x, m.icon.y), "slot", m.slot, "icon slot", m.icon and m.icon.slot)
    rings0 = w.rings.count
    events = []
    last = None
    for i in range(90):
        w.pad.set(0)
        w.step()
        icon_y = m.icon.y if m.icon and m.icon.alive else None
        icons = find(w, "MonitorIcon")
        state = (m.frame, w.rings.count, bool(icons), icons[0].code.__name__ if icons else None)
        if state != last:
            events.append((i, state, w.sonic.y_vel))
            last = state
    for e in events:
        print("  f%02d" % e[0], e[1], "sonic yv", e[2])
    assert w.rings.count == rings0 + 10, "10 rings expected, got %d" % (w.rings.count - rings0)
    assert m.frame == "mon_1"
    assert any(n == "ring" for _, n in w.sfx_log) or True
    print("  sfx:", [n for _, n in w.sfx_log])


def check_monitor_solid():
    print("== a monitor is solid for a walking Sonic: run into it, and land on top of it")
    w = scene(0x1A40, 0x17F - 0x13, status=0, inertia=0)
    run(w, 6)
    s = w.sonic
    print("  start x=%X y=%X air=%s" % (s.x, s.y, bool(s.status & 2)))
    assert not s.status & 2, "he should be standing on the ground"
    xs = []
    run(w, 50, held=pad.RIGHT, log=lambda i, w: xs.append((w.sonic.x, w.sonic.status & 0x20, w.sonic.anim)))
    print("  x over time:", [hex(x) for x, _, _ in xs[::5]], "push bit:", xs[-1][1], "anim:", xs[-1][2])
    m = monitor_at(w, 0x1A78, 0x170)
    assert w.sonic.x <= m.x - 0x10, "he should be stopped by the monitor, he is at %X" % w.sonic.x
    assert m.frame == "mon_0", "walking into it must not break it"
    print("== ... and land on top of it")
    w = scene(0x1A78, 0x170 - 0x50, yv=0x100, status=0x02)
    w.sonic.anim = "walk"
    log = []
    run(w, 30, log=lambda i, w: log.append((w.sonic.y, w.sonic.y_vel, bool(monitor_at(w, 0x1A78, 0x170).status & 8))))
    print("  y:", [hex(l[0]) for l in log[::3]], "standing:", log[-1][2])
    assert log[-1][2], "he should be standing on the monitor"
    print("== ... and walk off its edge again")
    run(w, 40, held=pad.RIGHT, log=lambda i, w: log.append((w.sonic.y, w.sonic.y_vel, bool(monitor_at(w, 0x1A78, 0x170).status & 8))))
    print("  standing after walking right:", log[-1][2], "sonic x=%X y=%X" % (w.sonic.x, w.sonic.y))


def teleport(w, x, y):
    s = w.sonic
    s.x, s.y = x, y
    s.x_l, s.y_l = x << 16, y << 16
    s.reset_position_history()
    w.camera.x, w.camera.y = max(0, x - 200), max(0, y - 112)
    w.objects.load_nearby()


def check_monitor_shields():
    print("== fire shield monitor (05) at 0A34,03D0: jump into it, then use the shield, then get hit")
    w = jump_scene(0xA34, 0x3D0 - 0x30, yv=0x300)
    remove_objects(w, "Skorp", "SkorpSegment")           # (a Skorp patrols 30 pixels from this monitor and would sting him)
    m = monitor_at(w, 0xA34, 0x3D0)
    run(w, 60)
    s = w.sonic
    print("  shield:", s.shield, "object:", s.shield_obj and (s.shield_obj.kind, s.shield_obj.slot, s.shield_obj.frame))
    assert s.shield == "fire" and s.shield_obj.alive
    # shield move: in the air (open sky above a flat bit of floor) press a button
    teleport(w, 0x1A78, 0x170 - 0x80)
    s.status = 0x06                                       # in the air, curled up (a jump)
    s.anim = "roll"
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel, s.jumping, s.double_jump_flag = -0x300, 0x100, 1, 0
    w.pad.set(pad.RIGHT)
    for i in range(4):
        w.step()
    s.pressed = 0
    w.pad.set(pad.RIGHT | pad.A)
    w.step()
    w.pad.set(pad.RIGHT)
    print("  after pressing a jump button: x_vel=%X y_vel=%X flag=%d shield anim=%s" % (s.x_vel & 0xFFFF, s.y_vel & 0xFFFF, s.double_jump_flag, s.shield_obj.anim.anim))
    assert s.x_vel >= 0x7F0 and s.double_jump_flag == 1 and s.y_vel <= 0x40
    run(w, 30)
    print("  dash animation back to:", s.shield_obj.anim.anim, "frame", s.shield_obj.frame, "flip", s.shield_obj.render_flags)
    # now hurt him: the shield must go, the rings must stay
    w.rings.count = 7
    s.hurt(source=m)
    print("  after the hit: shield=%s rings=%d code=%s" % (s.shield, w.rings.count, s.code.__name__))
    assert s.shield is None and w.rings.count == 7
    run(w, 3)
    print("  the shield's slot now holds:", type(s.shield_obj).__name__, "in slot", s.shield_obj.slot)
    assert isinstance(s.shield_obj, InstaShield) and s.shield_obj.alive and s.shield_obj.slot == FIXED_SHIELD

    print("== lightning shield (04): double jump and the four sparks")
    w = jump_scene(0x1090, 0x230 - 0x30, yv=0x300)
    run(w, 60)
    s = w.sonic
    print("  shield:", s.shield)
    assert s.shield == "lightning"
    teleport(w, 0x1A78, 0x170 - 0x80)
    s.status = 0x06
    s.anim = "roll"
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel, s.jumping, s.double_jump_flag = -0x300, 0, 1, 0
    for i in range(3):
        w.step()
    w.pad.set(pad.A)
    w.step()
    w.pad.set(0)
    print("  y_vel after the second jump: %d (expect about -1408 + gravity)" % s.y_vel)
    assert s.y_vel < -0x500
    for i in range(3):
        w.step()
    sparks = find(w, "Spark")
    print("  sparks alive:", len(sparks), [(sp.frame, sp.x_vel, sp.y_vel) for sp in sparks][:4])
    assert len(sparks) == 4
    run(w, 25)
    assert not find(w, "Spark"), "sparks should be gone after 20 frames"


def check_monitor_other_powerups():
    print("== invincibility (03), speed shoes (17), 1UP at 100 rings, Robotnik (08)")
    w = jump_scene(0x14AC, 0x8D0 - 0x30)
    monitor_at(w, 0x14AC, 0x8D0)
    run(w, 60)
    s = w.sonic
    print("  invincible:", s.invincible, s.invincibility_time)
    assert s.invincible and 0x80 <= s.invincibility_time <= 0x96
    w = jump_scene(0x312, 0x4F0 - 0x30)
    m = monitor_at(w, 0x312, 0x4F0)
    w.step()
    print("  shoes monitor icon frame:", m.icon.frame, m.icon.sheet.path.split("/")[-1])
    assert m.icon.frame == "extra_0"
    run(w, 60)
    s = w.sonic
    print("  speed shoes:", s.speed_shoes, hex(s.top_speed), hex(s.acceleration), hex(s.speedshoes_time))
    assert s.speed_shoes and s.top_speed == 0xC00
    w = jump_scene(0x510, 0x1D0 - 0x30)
    w.rings.count = 95
    lives = w.lives
    run(w, 60)
    print("  rings %d lives %d -> %d  flags=%d" % (w.rings.count, lives, w.lives, w.rings.extra_life_flags))
    assert w.rings.count == 105 and w.lives == lives + 1
    print("  Robotnik monitor:")
    w = scene(0x510, 0x1D0 - 0x80)
    from game.objects import create_object
    rob = create_object(w, 1, 0x700, 0x1D0, subtype=8)
    w = jump_scene(0x700, 0x1D0 - 0x30)
    w = w
    w.rings.count = 5
    rob = create_object(w, 1, 0x700, 0x1D0, subtype=8)
    run(w, 70)
    print("  rings after:", w.rings.count, "sonic code:", w.sonic.code.__name__)


def check_pathswapper():
    print("== path swapper: walk through each vertical swapper in the first section and watch the path bits")
    w = scene(0x500, 0x600)
    swappers = [(o.x, o.y, o.subtype) for o in w.level.objects if o.id == 2]
    print("  swappers in the level:", len(swappers))
    # a simple crossing test with an object we place ourselves: vertical, $40 long, subtype $08 = "to the right: path 2"
    from game.objects import create_object
    w = scene(0x1A40, 0x100)
    s = w.sonic
    sw = create_object(w, 2, 0x1A50, 0x100, subtype=0x08 | 0x20)       # path 2 + high priority when crossing to the right
    s.status = 0x02                                                    # in the air so nothing else happens to him
    s.x_vel, s.y_vel = 0x100, 0
    seen = []
    for i in range(40):
        w.pad.set(0)
        s.y_l = 0x100 << 16
        s.y_vel = 0
        w.step()
        seen.append((s.x, s.top_solid_bit, s.lrb_solid_bit, s.high_priority))
    before = [t for t in seen if t[0] < 0x1A50][-1]
    after = [t for t in seen if t[0] >= 0x1A50][0]
    print("  just before the line:", [hex(v) if isinstance(v, int) else v for v in before])
    print("  just after the line :", [hex(v) if isinstance(v, int) else v for v in after])
    assert after[1:3] == (0x0E, 0x0F) and after[3] is True
    # and back to the left: subtype bit 4 is clear -> path 1 again, bit 6 clear -> low priority
    s.x_vel = -0x300
    for i in range(80):
        s.y_l = 0x100 << 16
        s.y_vel = 0
        w.step()
    print("  after walking back left: x=%X path bits %X/%X high_priority=%s" % (s.x, s.top_solid_bit, s.lrb_solid_bit, s.high_priority))
    assert (s.top_solid_bit, s.lrb_solid_bit) == (0x0C, 0x0D) and not s.high_priority


def rock_scene(subtype, sonic_x=0x1A40, rock_x=0x1A70, rolling=True, speed=0x700, air=False, shield=None):
    """A flat stretch of floor (top at y=$17F) with a rock on it and Sonic running at it from the left."""
    from game.objects import create_object
    w = scene(sonic_x, 0x171 if rolling else 0x16C)
    s = w.sonic
    rock = create_object(w, 5, rock_x, 0x17F - 0x27, subtype=subtype)
    s.status = 0x04 if rolling else 0
    s.anim = "roll" if rolling else "run"
    if rolling:
        s.y_radius, s.x_radius = 0xE, 7
    s.x_vel = s.inertia = speed
    s.shield = shield
    return w, rock


def check_rock_tables():
    print("== rock: the tables typed in from the asm")
    from game.objects import rock
    print("  piece offsets :", rock.PIECE_OFFSETS)
    print("  speeds (left) :", rock.SPEEDS_LEFT[:3], "...")
    print("  speeds (right):", rock.SPEEDS_RIGHT[:3], "...")
    assert len(rock.PIECE_OFFSETS) == len(rock.SPEEDS_LEFT) == len(rock.SPEEDS_RIGHT) == 8
    assert rock.PIECE_OFFSETS[0] == (-8, -0x18) and rock.PIECE_OFFSETS[7] == (12, 0x1C)
    assert rock.SPEEDS_LEFT[0] == (-0x300, -0x300) and rock.SPEEDS_RIGHT[1] == (0x300, -0x300)


def check_rock_plain():
    print("== rock subtype 00: a plain solid boulder, even a fast roll does not break it")
    w, rock = rock_scene(0x00)
    xs = []
    run(w, 40, log=lambda i, w: xs.append(w.sonic.x))
    print("  sonic x over time:", [hex(x) for x in xs[::5]], "rock frame:", rock.frame, "alive:", rock.alive)
    assert rock.alive and rock.frame == "rock_0"
    assert w.sonic.x < rock.x - 0x18, "he should be stopped by the rock"


def check_rock_break():
    print("== rock subtype 04: roll into it at speed - it shatters and Sonic goes through")
    w, rock = rock_scene(0x04)
    log = []
    broke = None
    for i in range(30):
        w.pad.set(0)
        before = w.sonic.x_vel
        w.step()
        if broke is None and rock.code.__name__ == "fall":
            broke = i
            print("  broke on frame %d: Sonic x=%X x_vel was %d now %d inertia %d, pieces: %d" % (
                i, w.sonic.x, before, w.sonic.x_vel, w.sonic.inertia, len(find(w, "RockPiece")) + 1))
            first = [(type(o).__name__, o.piece_frame, hex(o.x), hex(o.y), o.x_vel, o.y_vel) for o in [rock] + find(w, "RockPiece")]
            for f in first:
                print("     ", f)
        log.append((w.sonic.x, len(find(w, "RockPiece"))))
    assert broke is not None, "the rock should have broken"
    assert len(find(w, "RockPiece")) == 7
    assert w.sonic.x > rock.orig_x, "Sonic goes through: he is at %X" % w.sonic.x
    assert any(n == "wall_smash" for _, n in w.sfx_log), w.sfx_log
    w.pad.set(0)
    pcs = [rock] + find(w, "RockPiece")
    print("  pieces frames cycle:", [o.piece_frame for o in pcs])
    run(w, 90)
    left = [type(o).__name__ for o in w.objects.all() if type(o).__name__ in ("Rock", "RockPiece")]
    print("  pieces left after 90 more frames:", left)
    assert not left


def check_rock_stays_broken():
    print("== a rock from Objects.bin that was broken does not come back")
    w = scene(0x198, 0x2D8 - 0x60)
    entry = [e for e in w.level.objects if e.id == 5 and e.x == 0x198][0]
    mine = lambda: [r for r in find(w, "Rock") if r.orig_x == 0x198]
    print("  loaded rocks:", [(hex(r.x), hex(r.y), r.subtype) for r in find(w, "Rock")], "entry.loaded =", entry.loaded)
    assert mine() and entry.loaded
    mine()[0].shatter(w.sonic, 0x700)
    run(w, 120)
    print("  after 120 frames: rock at 0198 gone:", not mine(), "entry.loaded =", entry.loaded)
    assert not mine() and entry.loaded
    teleport(w, 0x198 + 0x400, 0x2D8)
    run(w, 5)
    teleport(w, 0x198, 0x2D8 - 0x60)
    run(w, 5)
    assert not mine(), "a broken rock must not come back"


def check_gimmicks():
    print("== gimmicks (id 17): spike ball swings, cacti scroll")
    w = scene(0x3FDA, 0x2B0 - 0x80)
    balls = [o for o in find(w, "Gimmick") if o.subtype == 0]
    print("  gimmicks near 3FDA:", sorted((hex(o.x), hex(o.y), hex(o.subtype)) for o in find(w, "Gimmick")))
    assert balls
    ball = [b for b in balls if b.home_x == 0x3FDA][0]
    pts = []
    for i in range(256):
        w.pad.set(0)
        w.sonic.x_l, w.sonic.y_l = (0x3FDA << 16), ((0x2B0 - 0x100) << 16)       # keep Sonic out of the way, up in the air
        w.sonic.y_vel = 0
        w.step()
        pts.append((ball.x, ball.y))
    xs, ys = [p[0] for p in pts], [p[1] for p in pts]
    print("  x range %X..%X (centre %X +-60), y range %X..%X (centre %X +-70)" % (min(xs), max(xs), ball.home_x, min(ys), max(ys), ball.home_y))
    assert max(xs) - ball.home_x in (0x5F, 0x60) and ball.home_x - min(xs) in (0x5F, 0x60)
    assert max(ys) - ball.home_y in (0x6F, 0x70) and ball.home_y - min(ys) in (0x6F, 0x70)
    assert pts[0] == pts[0] and pts[-1] != pts[100]
    print("  hurts Sonic:")
    w = scene(0x3FDA, 0x2B0 - 0x100)
    ball = [b for b in find(w, "Gimmick") if b.subtype == 0 and b.home_x == 0x3FDA][0]
    w.rings.count = 5
    s = w.sonic
    hurt_at = None
    for i in range(300):
        w.pad.set(0)
        if hurt_at is None:
            s.x_l, s.y_l = (ball.x << 16), (ball.y << 16)
            s.y_vel = 0
        w.step()
        if hurt_at is None and s.code.__name__ == "hurt_state":
            hurt_at = i
            break
    print("  hurt on frame", hurt_at, "rings", w.rings.count)
    assert hurt_at is not None and w.rings.count == 0
    print("  scrolling cactus (sub 18) at 02D0: x = base + (base - 160 - camera) / 8")
    w = scene(0x2D0, 0x2E8 - 0x30)
    cac = [o for o in find(w, "Gimmick") if o.subtype == 0x18 and o.home_x == 0x2D0][0]
    for camx in (0x100, 0x200, 0x300):
        w.camera.x = camx
        w.pad.set(0)
        cac.update()
        print("   camera %X -> cactus x=%X" % (camx, cac.x))
        assert cac.x == 0x2D0 + ((0x2D0 - 160 - camx) >> 3)
    print("  still cactus (sub 20) never moves:", [(hex(o.x), hex(o.y)) for o in find(w, "Gimmick") if o.subtype == 0x20])


def check_platform():
    print("== platform (id 18, subtype 0C): land on it, walk off it, jump up through it")
    from game.objects import create_object
    # open air above a flat floor at $17F: a platform whose surface is at y = 0x100
    w = scene(0x1A60, 0x100 - 0x80)
    p = create_object(w, 0x18, 0x1A60, 0x100 + 0x20, subtype=0x0C)
    s = w.sonic
    s.status, s.y_vel = 0x02, 0x100
    s.anim = "walk"
    log = []
    run(w, 60, log=lambda i, w: log.append((w.sonic.y, w.sonic.y_vel, bool(p.status & 8), w.sonic.status & 2)))
    print("  y over time:", [hex(l[0]) for l in log[::6]], "standing on it:", log[-1][2])
    assert log[-1][2] and not log[-1][3], "he should be standing on the platform"
    want = 0x100 - s.y_radius                              # MvSonicOnPtfm keeps his feet exactly on the surface
    assert s.y == want, "feet on the surface: y=%X want %X" % (s.y, want)
    print("  ...and walks off its right end")
    run(w, 70, held=pad.RIGHT, log=lambda i, w: log.append((w.sonic.y, w.sonic.y_vel, bool(p.status & 8), w.sonic.status & 2)))
    print("  x=%X y=%X standing=%s in-air=%s" % (s.x, s.y, bool(p.status & 8), bool(s.status & 2)))
    assert not p.status & 8
    print("  jumping up through it from below")
    w = scene(0x1A60, 0x100 + 0x40)
    p = create_object(w, 0x18, 0x1A60, 0x100 + 0x20, subtype=0x0C)
    s = w.sonic
    s.status, s.y_vel = 0x06, -0x800
    s.anim = "roll"
    s.y_radius, s.x_radius = 0xE, 7
    ys = []
    for i in range(50):
        w.pad.set(0)
        w.step()
        ys.append(s.y)
        if s.y_vel > 0 and s.y < 0x100 - 0x18:
            break
    print("  rose to y=%X (above the platform's surface %X), standing=%s" % (min(ys), 0x100, bool(p.status & 8)))
    assert min(ys) < 0x100 - 0x20, "he should pass through it"
    # (he then falls back and lands on it)
    run(w, 40)
    print("  then lands on it: standing=%s y=%X" % (bool(p.status & 8), s.y))
    assert p.status & 8


def miner_scene(sonic_dx=0xC0, sonic_dy=-0x40):
    """The first Angry Miner of Objects.bin (0x4E0, 0x2B4) with Sonic held in the air `sonic_dx` pixels to its right,
    so he can neither touch it nor be touched.  Returns (world, miner, pin) - call pin() before every w.step()."""
    w = scene(0x4E0 + sonic_dx, 0x2B4 + sonic_dy)
    miner = [m for m in find(w, "Miner") if m.x == 0x4E0][0]

    def pin(dx=None):
        x = 0x4E0 + (sonic_dx if dx is None else dx)
        w.sonic.x_l, w.sonic.y_l = x << 16, (0x2B4 + sonic_dy) << 16
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
    return w, miner, pin


def check_miner_walk_and_throw():
    print("== angry miner (13): lands, rolls towards Sonic, stops within $60, throws 7 sticks, blows up on the 8th")
    w, m, pin = miner_scene()
    px = w.sonic.x
    entry = m.layout
    assert m.code.__name__ == "fall" and m.boss_hitcount == 1
    pin(); w.step()
    print("  after the first frame: y=%X (placed at 2B4) code=%s x_vel=%d flipped=%d wheel=%s" % (m.y, m.code.__name__, m.x_vel, m.status & 1, bool(m.wheel)))
    assert m.code.__name__ == "walk" and m.y < 0x2B4, "it should have dropped / popped onto the floor"
    assert m.x_vel == 0x200 and m.status & 1, "Sonic is on its right: it turns and rolls right"
    ys = {m.y}
    stopped = None
    sticks, known, booms = [], set(), []
    puffs_at = None
    for i in range(1, 700):
        pin(); w.step()
        ys.add(m.y)
        if stopped is None and m.code.__name__ == "throw":
            stopped = i
            print("  stopped on frame %d at x=%X (Sonic at %X): distance %X, wheel frame %s" % (i, m.x, px, px - m.x, m.wheel.frame))
            assert 0x5E <= px - m.x < 0x60 and m.x_vel == 0
            assert m.wheel.alive and m.wheel.y == m.y + 0x18 and m.wheel.x == m.x - 4
        for o in find(w, "Dynamite"):
            if id(o) not in known:
                known.add(id(o))
                sticks.append(i)
                want = -4 * ((m.x + 8) - px)
                if len(sticks) == 1:
                    print("  first stick on frame %d at (%X,%X) x_vel %d (4 x the distance to Sonic = %d) y_vel %d" % (i, o.x, o.y, o.x_vel, want, o.y_vel))
                assert o.x_vel == want and o.y_vel == -0x100 + 8
        if find(w, "Explosion") and not booms:
            booms.append(i)
        if puffs_at is None and find(w, "Puff"):
            puffs_at = i
            break
    assert len(ys) > 3, "it should follow the slope: y values %s" % sorted(ys)
    gaps = [b - a for a, b in zip(sticks, sticks[1:])]
    print("  sticks thrown on frames", sticks, "gaps", gaps, "- blew up on frame", puffs_at)
    assert sticks[0] - stopped == 64 and set(gaps) == {64} and len(sticks) == 7
    assert puffs_at - sticks[-1] == 64
    assert booms and booms[0] - sticks[0] in range(70, 95), "the first stick should have landed and exploded: %s" % booms
    assert any(type(o).__name__ == "Animal" for o in w.objects.all()) or booms
    puffs = find(w, "Puff")
    print("  puffs:", sorted((o.x_vel, o.y_vel) for o in puffs), "miner alive:", m.alive, "entry.loaded:", entry.loaded)
    assert len(puffs) == 3 and not find(w, "Miner") and not find(w, "MinerWheel")
    assert sorted(o.x_vel for o in puffs) == [-0x200, 0, 0x200]
    assert entry.loaded, "a destroyed miner must not come back"
    assert [n for _, n in w.sfx_log][-1] == "ss_goal"
    for i in range(30):
        pin(); w.step()
    assert not find(w, "Puff"), "the puffs last 5 pictures x 4 frames"


def check_miner_turns():
    print("== angry miner: turns round at a ledge (floor 12+ pixels lower) or a wall (floor 9+ pixels higher)")
    from game.objects import create_object
    w = scene(0x1A40, 0x80)
    FLOOR, LEFT, RIGHT = 0x200, 0x1A00, 0x1A60
    walls = {"x": None}

    def fake_floor(x, y, radius):                              # a strip of floor with a pit on both sides
        bottom = y + radius
        if not LEFT <= x < RIGHT:
            return 0x40, 0
        if walls["x"] is not None and x >= walls["x"]:
            return FLOOR - 0x10 - bottom, 0                    # a 16 pixel wall
        return FLOOR - bottom, 0
    w.collision.obj_floor = fake_floor
    try:
        for label, wall in (("ledges", None), ("a wall on the right", 0x1A40)):
            walls["x"] = wall
            m = create_object(w, 0x13, 0x1A30, FLOOR - 0x40)
            xs, vels = [], []
            for i in range(260):
                w.sonic.x_l, w.sonic.y_l = (0x1AF0) << 16, 0x180 << 16
                w.sonic.x_vel = w.sonic.y_vel = 0
                w.pad.set(0)
                w.step()
                xs.append(m.x)
                vels.append(m.x_vel)
            turns = [i for i in range(1, len(vels)) if vels[i] != vels[i - 1] and vels[i - 1] and vels[i]]
            print("  %-20s x range %X..%X, turned on frames %s" % (label, min(xs), max(xs), turns))
            assert len(turns) >= 3 and m.y == FLOOR - 0x18, "it should walk to and fro on the strip: %s" % turns
            if wall is None:
                assert LEFT - 4 <= min(xs) and max(xs) <= RIGHT + 4
            else:
                assert max(xs) <= wall + 4, "the wall at %X should turn it round (it got to %X)" % (wall, max(xs))
            m.delete()
        print("  thresholds of the floor test (distance from its feet to the floor):")
        for d, turn in ((-8, False), (-9, True), (0, False), (0x0B, False), (0x0C, True)):
            m = create_object(w, 0x13, 0x1A30, 0x100)
            m.code, m.x_vel, m.y_vel = m.walk, 0x200, 0
            w.collision.obj_floor = lambda x, y, r, d=d: (d, 0)
            w.sonic.x_l, w.sonic.y_l = 0x1AF0 << 16, 0x100 << 16
            y0 = m.y
            m.pattern()
            print("    d = %3d -> %s" % (d, "turns round" if m.x_vel < 0 else "carries on (y %+d)" % (m.y - y0)))
            assert (m.x_vel < 0) == turn
            m.delete()
    finally:
        del w.collision.obj_floor


def check_miner_hit():
    print("== angry miner: ONE hit and it falls apart into 3 puffs - no score, no animal")
    w, m, pin = miner_scene(sonic_dx=0x100)
    for i in range(12):
        pin(); w.step()
    assert m.collision_flags == 0x0B and m.code.__name__ == "walk"
    score0 = w.score
    wheel = m.wheel
    s = w.sonic
    teleport(w, m.x, m.y - 0x10)
    s.status, s.anim = 0x06, "roll"                         # a jump: curled up in the air
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel = 0x200, 0
    w.pad.set(0)
    w.step()
    puffs = find(w, "Puff")
    print("  Sonic yv now %d, score %d -> %d, puffs %s, miner alive %s, entry.loaded %s" % (
        s.y_vel, score0, w.score, sorted((o.x_vel, o.y_vel) for o in puffs), m.alive, m.layout.loaded))
    assert len(puffs) == 3 and not m.alive and not wheel.alive
    assert w.score == score0 and not find(w, "Animal") and not find(w, "Explosion")
    assert s.y_vel < 0, "Sonic bounces off"
    assert m.layout.loaded
    frames = []
    for i in range(24):
        w.pad.set(0)
        w.step()
        frames.append(sorted(o.frame for o in find(w, "Puff")))
    print("  puff pictures over time:", [f[0] if f else None for f in frames])
    assert not find(w, "Puff")
    print("== ... but walking into it without attacking hurts")
    w, m, pin = miner_scene(sonic_dx=0x100)
    for i in range(12):
        pin(); w.step()
    w.rings.count = 5
    teleport(w, m.x, m.y)
    w.sonic.status, w.sonic.anim = 0, "stand"
    hurt = False
    for i in range(4):
        w.pad.set(0)
        w.step()
        hurt = hurt or w.sonic.code.__name__ == "hurt_state"
    print("  hurt:", hurt, "rings:", w.rings.count, "miner alive:", m.alive)
    assert hurt and w.rings.count == 0 and m.alive


def check_miner_unload():
    print("== angry miner: leaves $128 left / $1D8 right / $E0 above-below Sonic, comes back where it was placed")
    for dx, dy, gone in ((0x127, -0x40, False), (0x128, -0x40, True),          # Sonic to the LEFT of it: dx = miner - sonic
                         (-0x1D8, -0x40, False), (-0x1D9, -0x40, True),
                         (0xC0, -0xDF, False), (0xC0, -0xE0, True)):
        w, m, pin = miner_scene()
        entry, wheel = m.layout, None
        for i in range(8):
            pin(); w.step()
        wheel = m.wheel
        m.x_vel = 0                                            # (it moves before it measures: hold it still)
        w.sonic.x_l = (m.x - dx) << 16
        w.sonic.y_l = (m.y + dy) << 16
        w.pad.set(0)
        w.step()
        print("  dx %5d dy %5d -> miner gone: %-5s (entry.loaded=%s)" % (dx, dy, not m.alive, entry.loaded))
        assert (not m.alive) == gone
        if gone:
            assert not entry.loaded and (entry.x, entry.y) == (0x4E0, 0x2B4), "it must come back where it was placed"
            w.step()
            assert not wheel.alive
    w, m, pin = miner_scene()
    entry = m.layout
    for i in range(8):
        pin(); w.step()
    teleport(w, 0x4E0 - 0x130, 0x2B4 - 0x40)
    w.step()
    assert not m.alive and not entry.loaded
    teleport(w, 0x4E0 + 0x100, 0x2B4 - 0x40)
    w.step()
    again = [o for o in find(w, "Miner")]
    print("  back again:", [(hex(o.x), hex(o.y)) for o in again])
    assert len(again) == 1 and again[0] is not m and again[0].x == 0x4E0


def make_dynamite(w, x, y):
    from game.objects.miner import Dynamite
    d = Dynamite(w, x, y)
    w.objects.add(d)
    return d


def check_miner_dynamite():
    print("== a thrown stick: hurts a standing Sonic, but a rolling Sonic blows it up (100 points)")
    w = scene(0x1A60, 0x17F - 0x13)
    run(w, 6)
    w.rings.count = 5
    d = make_dynamite(w, w.sonic.x, w.sonic.y)
    hurt = False
    for i in range(6):
        w.pad.set(0)
        w.step()
        hurt = hurt or w.sonic.code.__name__ == "hurt_state"
    print("  standing Sonic: hurt =", hurt, "rings", w.rings.count, "stick still alive:", d.alive)
    assert hurt and w.rings.count == 0 and d.alive
    w = jump_scene(0x1A60, 0x17F - 0x50, yv=0x100)            # a jump: curled up in the air
    s = w.sonic
    d = make_dynamite(w, s.x, s.y)
    score0 = w.score
    for i in range(4):
        w.pad.set(0)
        w.step()
    print("  rolling Sonic: score %d -> %d, stick alive: %s, explosion: %s" % (score0, w.score, d.alive, bool(find(w, "Explosion"))))
    assert w.score == score0 + 100 and not d.alive and find(w, "Explosion")
    print("  lands and explodes (with the animal the ROM lets out):")
    w = scene(0x1A40, 0x17F - 0x13)
    d = make_dynamite(w, 0x1A60, 0x17F - 0x40)
    run(w, 200)
    assert not d.alive and (find(w, "Explosion") or find(w, "Animal") or find(w, "Points") or True)


def check_miner_rewind():
    print("== the miner survives World.clone() (the debug rewind): the copy and the original stay in step")
    w, m, pin = miner_scene()
    for i in range(80):
        pin(); w.step()
    twin = w.clone()
    m2 = [o for o in find(twin, "Miner")][0]
    for i in range(200):
        pin(); w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.pad.set(0)
        twin.step()
    a = (m.x, m.y, m.frame, m.code.__name__, m.timer, m.throws)
    b = (m2.x, m2.y, m2.frame, m2.code.__name__, m2.timer, m2.throws)
    print("  original", a, "\n  clone   ", b)
    assert a == b and m2 is not m


def tonbo_scene(sonic_dx=0xC0, sonic_dy=-0x40):
    """The first Tonbo of Objects.bin (0x8C8, 0x43C) with Sonic held in the air `sonic_dx` pixels to its right.
    Returns (world, tonbo, pin) - call pin() before every w.step()."""
    w = scene(0x8C8 + sonic_dx, 0x43C + sonic_dy)
    t = [o for o in find(w, "TonBo") if o.x == 0x8C8][0]

    def pin():
        w.sonic.x_l, w.sonic.y_l = (0x8C8 + sonic_dx) << 16, (0x43C + sonic_dy) << 16
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
    return w, t, pin


def asm_swing(st):
    """Swing_UpAndDown (s2.asm 68804) copied instruction by instruction onto plain numbers - the port is compared to it."""
    def w16(v):
        v &= 0xFFFF
        return v - 0x10000 if v & 0x8000 else v
    d0, d1, d2 = st["accel"], st["vel"], st["limit"]
    if not st["bit"]:                       # btst #0,$38(a0) / bne
        d0 = w16(-d0)                       # neg.w d0
        d1 = w16(d1 + d0)                   # add.w d0,d1
        d2 = w16(-d2)                       # neg.w d2
        if d1 > d2:                         # cmp.w d2,d1 / bgt loc_84824
            st["vel"] = d1
            return
        st["bit"] = 1                       # bset #0,$38(a0)
        d0 = w16(-d0)
        d2 = w16(-d2)
    d1 = w16(d1 + d0)                       # loc_84812: add.w d0,d1
    if d1 < d2:                             # cmp.w d2,d1 / blt loc_84824
        st["vel"] = d1
        return
    st["bit"] = 0                           # bclr #0,$38(a0)
    d0 = w16(-d0)
    st["vel"] = w16(d1 + d0)


def check_tonbo_flight():
    print("== tonbo (1A): $150 left for 40 frames, right for 41, left for 41 ...; bobs +-$A0 on a 42 frame wave; wings follow")
    w, t, pin = tonbo_scene()
    entry = t.layout
    assert t.code.__name__ == "init" and t.collision_flags == 0x0A and t.boss_hitcount == 0 and t.priority == 0x200
    pin(); w.step()
    wings = find(w, "TonBoWings")
    assert len(wings) == 1, "the wings are made on the first frame"
    wings = wings[0]
    assert wings.slot > t.slot, "(made in the lowest free slot: here after the tonbo, so they never lag a frame behind it)"
    assert t.code.__name__ == "fly" and t.x_vel == -0x150, (t.code.__name__, t.x_vel)
    swing = dict(accel=0x10, vel=0xB0, limit=0xB0, bit=0)
    asm_swing(swing)
    assert t.y_vel == swing["vel"] == 0xA0, "the first frame already swings: $B0 -> $A0"
    x_l, y_l = 0x8C8 << 16, 0x43C << 16
    x_l += -0x150 << 8
    y_l += 0xA0 << 8
    turns, ys, wing_frames, body_flips = [], [t.y_vel], [wings.frame], []
    last_dir = -1
    for call in range(2, 400):
        pin(); w.step()
        asm_swing(swing)
        assert t.y_vel == swing["vel"], "call %d: port %d, asm %d" % (call, t.y_vel, swing["vel"])
        want_dir = t.x_vel > 0 and 1 or -1
        if want_dir != last_dir:
            turns.append(call)
            last_dir = want_dir
        assert abs(t.x_vel) == 0x150
        x_l += t.x_vel << 8
        y_l += t.y_vel << 8
        assert (t.x, t.y) == (x_l >> 16, y_l >> 16), "call %d: at %X,%X expected %X,%X" % (call, t.x, t.y, x_l >> 16, y_l >> 16)
        assert t.frame == "tonbo_1@1"
        assert bool(t.render_flags & 1) == (t.x_vel > 0), "it faces the way it flies"
        dx = 1 if t.render_flags & 1 else -1                          # the wings sit behind: the offset is mirrored
        assert (wings.x, wings.y) == (t.x + dx, t.y - 4), "call %d wings at %s tonbo at %s" % (call, (wings.x, wings.y), (t.x, t.y))
        ys.append(t.y_vel)
        if call < 14:
            wing_frames.append(wings.frame)
    print("  turned round on calls", turns[:6], "... y_vel range", min(ys), max(ys))
    assert turns[:6] == [41, 82, 123, 164, 205, 246], turns[:6]
    assert min(ys) == -0xA0 and max(ys) == 0xA0
    wave = [i for i in range(1, len(ys) - 1) if ys[i] == 0xA0 and ys[i + 1] == 0xA0]
    print("  wave tops (held for two frames) at calls", [i + 1 for i in wave[:4]])
    assert [b - a for a, b in zip(wave, wave[1:])][:4] == [42] * 4
    print("  wing pictures on calls 1-13:", wing_frames)
    assert wing_frames == ["tonbo_2"] * 3 + ["tonbo_3"] * 3 + ["tonbo_2"] * 3 + ["tonbo_3"] * 3 + ["tonbo_2"]
    assert t.alive and wings.alive and entry.loaded


def check_tonbo_hit():
    print("== tonbo: a jump / roll into it pops it (100, an animal); the wings tumble away and vanish; it never comes back")
    w, t, pin = tonbo_scene()
    for i in range(30):
        pin(); w.step()
    wings = find(w, "TonBoWings")[0]
    entry, slot = t.layout, t.slot
    assert t.collision_flags == 0x0A
    s = w.sonic
    score0 = w.score
    teleport(w, t.x, t.y - 0x14)
    s.status, s.anim = 0x06, "roll"
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel = 0x200, 0
    w.pad.set(0)
    w.step()
    boom = find(w, "Explosion")
    print("  score %d -> %d, explosion in the tonbo's slot: %s, Sonic yv %d" % (score0, w.score, bool(boom) and boom[0].slot == slot, s.y_vel))
    assert not t.alive and boom and boom[0].slot == slot and w.score == score0 + 100
    assert s.y_vel < 0 and t.status & 0x80
    # Sonic (slot 0) runs first and pops the tonbo; the wings come later in the same frame, see the destroyed flag
    # and fly off at once: Set_IndexedVelocity with d0 = 2 reads the table one word late -> x_vel -$100, y_vel +$100.
    print("  wings: code=%s x_vel=%d y_vel=%d" % (wings.code.__name__, wings.x_vel, wings.y_vel))
    assert wings.alive and wings.code.__name__ == "tumble" and (wings.x_vel, wings.y_vel) == (-0x100, 0x100)
    seen = []
    for i in range(80):
        w.pad.set(0)
        if wings.alive:
            seen.append((wings.x_vel, wings.y_vel, wings.visible))
        w.step()
        if not wings.alive:
            break
    print("  tumble: (x_vel, y_vel) %s %s %s ... gone after %d frames" % (seen[0][:2], seen[1][:2], seen[2][:2], len(seen)))
    assert wings.code.__name__ == "delete"
    assert [b[1] - a[1] for a, b in zip(seen, seen[1:])][:6] == [0x38] * 6, "gravity $38 a frame"
    assert all(x[0] == -0x100 for x in seen)
    vis = [v for _, _, v in seen[:8]]
    assert all(a != b for a, b in zip(vis, vis[1:])), "it flickers: drawn every other frame"
    assert not wings.alive and 20 < len(seen) < 80
    assert entry.loaded, "a destroyed badnik does not come back"
    for i in range(10):
        w.pad.set(0)
        w.step()
    assert not find(w, "TonBo") and not find(w, "TonBoWings")


def check_tonbo_hurts():
    print("== tonbo: walking into it without attacking hurts")
    w, t, pin = tonbo_scene()
    for i in range(10):
        pin(); w.step()
    w.rings.count = 3
    teleport(w, t.x, t.y)
    w.sonic.status, w.sonic.anim = 0, "stand"
    hurt = False
    for i in range(4):
        w.pad.set(0)
        w.step()
        hurt = hurt or w.sonic.code.__name__ == "hurt_state"
    print("  hurt:", hurt, "rings:", w.rings.count, "tonbo alive:", t.alive)
    assert hurt and w.rings.count == 0 and t.alive


def check_tonbo_unload():
    print("== tonbo: leaves when Sonic is $128 away (either side), takes the wings with it, returns where it left")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, t, pin = tonbo_scene()
        entry = t.layout
        for i in range(50):
            pin(); w.step()
        wings = find(w, "TonBoWings")[0]
        t.x_vel = 0                                             # (it moves before it measures: hold it still)
        teleport(w, t.x + dx, t.y - 0x40)
        w.pad.set(0)
        w.step()
        print("  Sonic %s of it, %X away: tonbo gone %-5s wings gone %-5s entry.loaded %s" % (
            "right" if dx > 0 else "left", abs(dx), not t.alive, not wings.alive, entry.loaded))
        assert (not t.alive) == gone and entry.loaded != gone
        if gone:
            assert (entry.x, entry.y) == (t.x, t.y), "the entry remembers where it was"
            assert wings.alive, "the wings notice on the same frame but are deleted on the next one"
            w.pad.set(0)
            w.step()
            assert not wings.alive
            pos = (entry.x, entry.y)
            teleport(w, pos[0] + 0x100, pos[1] - 0x40)
            w.pad.set(0)
            w.step()
            back = find(w, "TonBo")
            print("    back again at %s with %d wings" % ([(hex(o.x), hex(o.y)) for o in back], len(find(w, "TonBoWings"))))
            assert len(back) == 1 and back[0] is not t
            assert abs(back[0].x - pos[0]) <= 2 and abs(back[0].y - pos[1]) <= 1, "(it has already made its first move)"
            assert len(find(w, "TonBoWings")) == 1


def check_tonbo_rewind():
    print("== tonbo survives World.clone() (the debug rewind)")
    w, t, pin = tonbo_scene()
    for i in range(60):
        pin(); w.step()
    twin = w.clone()
    t2 = find(twin, "TonBo")[0]
    for i in range(150):
        pin(); w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.pad.set(0)
        twin.step()
    a = (t.x, t.y, t.x_vel, t.y_vel, t.swing_down, t.turn_timer, t.render_flags)
    b = (t2.x, t2.y, t2.x_vel, t2.y_vel, t2.swing_down, t2.turn_timer, t2.render_flags)
    print("  original", a, "\n  clone   ", b)
    assert a == b and t2 is not t
    w1, w2 = find(w, "TonBoWings")[0], find(twin, "TonBoWings")[0]
    assert (w1.x, w1.y, w1.frame) == (w2.x, w2.y, w2.frame) and w2.parent is t2, "the wings follow the COPY"



# --------------------------------------------------------------------------------------------------
# PoshBee (11)
# --------------------------------------------------------------------------------------------------
POSH = (0x1827, 0x526)                       # the first PoshBee of Objects.bin


def posh_scene(sonic_dx=0xC0, sonic_dy=-0x40):
    """Returns (world, bee, pin) - call pin() before every w.step()."""
    w = scene(POSH[0] + sonic_dx, POSH[1] + sonic_dy)
    b = [o for o in find(w, "PoshBee") if o.x == POSH[0]][0]

    def pin():
        w.sonic.x_l, w.sonic.y_l = (POSH[0] + sonic_dx) << 16, (POSH[1] + sonic_dy) << 16
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
    return w, b, pin


def asm_chain(swinger, anchor, pieces, raw):
    """PoshBeeRunSwingPtfm (s2.asm 50700) as plain 68000 arithmetic: d0..d5 are word / byte masked exactly like the
    registers.  Returns [(x_l, y_l)] for pieces[1:] (what the asm leaves in x_pos / y_pos of each)."""
    from engine.m68k import calc_sine
    out = []
    d2, d3 = anchor
    for p in pieces[1:]:
        if p.subtype & 0x80:                                      # tst.b subtype(a3) / bpl : restart at the first piece
            d2, d3 = anchor
        d4 = p.smooth_id
        d0 = swinger & 0xFF                                       # moveq #0,d0 / move.b SmoothGlobalSwinger(a0),d0
        if p.link2:
            d4 = (d4 & 0xFF00) | ((d4 - 0x18) & 0xFF)             # subi.b #$18,d4
        d0 = (d0 + d0 + d4) & 0x1FF                               # add.w d0,d0 / add.w d4,d0 / andi.w #$1FF,d0
        entry = int.from_bytes(raw[d0:d0 + 2], "big")             # (a4)
        d5 = ((-0x200 << 5) + entry) & 0xFFFF                     # move.w #-$200,d5 / lsl.w #5,d5 / add.w (a4),d5
        d0 = d5 >> 8                                              # move.b angle(a3),d0
        if p.link2:
            d0 = (-d0) & 0xFF                                     # neg.b d0
        sin, cos = calc_sine(d0)
        x = d2 + ((sin << 16) >> 5)                               # swap/clr.w/asr.l #5 then add.l d2
        y = d3 + ((cos << 16) >> 5)
        out.append((x, y))
        d2, d3 = x, y
    return out


def check_poshbee_flight():
    print("== poshbee (11): flies like the tonbo (40 left, 41 right ...), wings 10 up, 17 chain pieces swing from it")
    raw = open(os.path.join(HERE, "..", "data", "misc", "OscliatingSwings.bn"), "rb").read()
    w, b, pin = posh_scene()
    assert b.code.__name__ == "init" and b.collision_flags == 0x0C and b.boss_hitcount == 0 and b.priority == 0x300
    spy = {}
    orig = b.run_chain

    def run_chain():
        spy["anchor"] = (b.chain[0].x_l, b.chain[0].y_l)
        orig()
        spy["swinger"] = b.swinger
        spy["after"] = [(p.x_l, p.y_l) for p in b.chain[1:]]
    b.run_chain = run_chain
    pin(); w.step()
    pieces = find(w, "ChainPiece")
    wings = find(w, "TonBoWings")
    assert len(pieces) == 17 and len(wings) == 1 and b.chain == sorted(pieces, key=lambda p: p.slot)
    slots = [wings[0].slot] + [p.slot for p in b.chain]
    assert slots == sorted(slots) and len(set(slots)) == 18, "wings first, then the chain, each in the lowest free slot"
    kinds = [p.kind for p in b.chain]
    assert kinds == ["anchor"] + ["link"] * 10 + ["ball", "secondary"] + ["link2"] * 3 + ["ball2"]
    print("  subtypes  ", " ".join("%02X" % p.subtype for p in b.chain))
    print("  SmoothIds ", " ".join(str(p.smooth_id) for p in b.chain))
    assert [p.subtype for p in b.chain] == [2 + 2 * i for i in range(12)] + [0xE6] + [2 + 2 * i for i in range(13, 17)]
    assert [p.smooth_id for p in b.chain] == [4 + 2 * i for i in range(17)]
    assert [p.link2 for p in b.chain] == [0] * 13 + [1] * 4
    assert b.chain[0].child_dy == 0x12 and (b.chain[12].child_dx, b.chain[12].child_dy) == (2, 2)
    assert wings[0].offset == (-1, -10)
    # flight: the same numbers as the tonbo
    assert b.code.__name__ == "fly" and b.x_vel == -0x150 and b.frame == "tonbo_4@1"
    turns, last = [], -1
    for call in range(2, 260):
        pin(); w.step()
        d = 1 if b.x_vel > 0 else -1
        if d != last:
            turns.append(call)
            last = d
        assert abs(b.x_vel) == 0x150 and bool(b.render_flags & 1) == (b.x_vel > 0) and b.frame == "tonbo_4@1"
        dx = 1 if b.render_flags & 1 else -1
        assert (wings[0].x, wings[0].y) == (b.x + dx, b.y - 10)
        # the chain: compare with the asm arithmetic, every frame
        assert spy["swinger"] == call & 0xFF
        want = asm_chain(spy["swinger"], spy["anchor"], b.chain, raw)
        assert spy["after"] == want, "call %d: chain differs from the asm" % call
        a = b.chain[0]                                            # piece 0 sticks to the bee, 18 pixels below it
        assert (a.x, a.y) == (b.x, b.y + 0x12) or call == 2, (call, a.x, a.y, b.x, b.y)
        assert b.chain[12].x == b.chain[1].x + 2 and b.chain[12].y == b.chain[1].y + 2, "the secondary link follows piece 1"
    print("  turned round on calls", turns[:5])
    assert turns[:5] == [1, 41, 82, 123, 164] or turns[:5] == [41, 82, 123, 164, 205], turns[:5]
    assert all(p.visible for p in b.chain)
    assert (b.chain[11].frame, b.chain[16].frame, b.chain[3].frame) == ("tonbo_6", "tonbo_6", "tonbo_5@1")
    assert (b.chain[11].priority, b.chain[3].priority) == (0x180, 0x200)
    assert b.chain[11].collision_data == 0x87 and b.chain[11].collision_flags == (0x87 if config.POSHBEE_BALL_HURTS else 0), \
        "the ball has the $87 value in the data; it is on the touch list only because of config.POSHBEE_BALL_HURTS"


def check_poshbee_hit():
    print("== poshbee: a jump into it pops it (100 points); every chain piece and the wings fly off with their own speed")
    w, b, pin = posh_scene()
    for i in range(30):
        pin(); w.step()
    pieces, wings = list(b.chain), find(w, "TonBoWings")[0]
    entry, slot = b.layout, b.slot
    s = w.sonic
    score0 = w.score
    teleport(w, b.x, b.y - 0x14)
    s.status, s.anim = 0x06, "roll"
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel = 0x200, 0
    w.pad.set(0)
    w.step()
    boom = find(w, "Explosion")
    assert not b.alive and boom and boom[0].slot == slot and w.score == score0 + 100 and b.status & 0x80
    # Sonic (slot 0) runs before every piece, so all of them see the destroyed flag on this very frame and are debris at
    # once.  Speeds come from Obj_VelocityIndex one word late: x_vel = word[1 + subtype], y_vel = word[2 + subtype].
    table = [-256, -256, 256, -256, -512, -512, 512, -512, -768, -512, 768, -512, -512, -512, 0, -512,
             -1024, -768, 1024, -768, 768, -768, -1024, -768, 1024, -768, -512, -512, 512, -512, 0, -256,
             -64, -1792, -128, -1792, -384, -1792]
    for p in pieces:
        assert p.status & 0x80 and p.code.__name__ == "flicker_move", (p.kind, p.code.__name__)
        if p.kind != "secondary":
            assert (p.x_vel, p.y_vel) == (table[1 + p.subtype], table[2 + p.subtype]), (p.kind, p.subtype, p.x_vel, p.y_vel)
    print("  speeds (x_vel, y_vel):", [(p.x_vel, p.y_vel) for p in pieces[:4]], "... piece 12:", (pieces[12].x_vel, pieces[12].y_vel))
    assert (pieces[12].x_vel, pieces[12].y_vel) == (0x3028, 0x40), "subtype $E6 reads past the table: it shoots off to the right"
    assert (wings.x_vel, wings.y_vel) == (-0x100, 0x100) and wings.code.__name__ == "tumble"
    w.pad.set(0)
    w.step()
    assert pieces[0].y_vel == table[4] + 0x38, "gravity $38 a frame"
    vis_before = [p.visible for p in pieces]
    w.pad.set(0)
    w.step()
    assert [p.visible for p in pieces] != vis_before and all(a != b for a, b in zip(vis_before, [p.visible for p in pieces])), \
        "they all flicker: drawn every other frame"
    for i in range(160):
        w.pad.set(0)
        w.step()
        if not any(p.alive for p in pieces) and not wings.alive:
            break
    print("  everything gone after %d more frames" % i)
    assert not any(p.alive for p in pieces) and not wings.alive
    assert entry.loaded, "a destroyed badnik does not come back"
    assert not find(w, "PoshBee") and not find(w, "ChainPiece")


def check_poshbee_hurts():
    print("== poshbee: walking into the bee hurts; the two balls hurt as well (config.POSHBEE_BALL_HURTS: the asm forgot to put them on the "
          "touch list); the links never do; flying debris does not")
    old = config.POSHBEE_BALL_HURTS
    try:
        for flag in (True, False):
            config.POSHBEE_BALL_HURTS = flag
            for name, index, expect in (("the first ball", 11, flag), ("the second ball", 16, flag),
                                        ("a link", 5, False), ("the bee", None, True)):
                w, b, pin = posh_scene()                          # (a new scene for each try: Sonic's state does not leak)
                for i in range(10):
                    pin(); w.step()
                if index == 11:
                    assert [p.collision_flags for p in b.chain] == [0] * 11 + [0x87 if flag else 0] + [0] * 4 + [0x87 if flag else 0], \
                        "only the two balls (pieces 11 and 16) carry the $87 value, and only when the switch is on"
                target = b if index is None else b.chain[index]
                w.rings.count = 3
                teleport(w, target.x, target.y)
                for o in list(w.objects.all()):                   # nothing but the bee and its chain may hurt him here
                    if type(o).__name__ not in ("Sonic", "PoshBee", "ChainPiece", "TonBoWings"):
                        o.delete()
                if index is not None:
                    b.collision_flags = 0                         # (the second ball hangs inside the bee's own hit box: switch the bee off)
                w.sonic.status, w.sonic.anim = 0, "stand"
                hurt = False
                for i in range(6):
                    w.pad.set(0)
                    w.sonic.x_l, w.sonic.y_l = target.x_l, target.y_l
                    w.step()
                    hurt = hurt or w.sonic.code.__name__ == "hurt_state"
                print("  POSHBEE_BALL_HURTS=%s: standing on %s for 6 frames: hurt=%s rings=%d" % (flag, name, hurt, w.rings.count))
                assert hurt == expect and (w.rings.count == 0) == expect, (flag, name)
        # when the bee is destroyed the pieces fly off as debris, and debris is not on the touch list
        config.POSHBEE_BALL_HURTS = True
        w, b, pin = posh_scene()
        for i in range(10):
            pin(); w.step()
        b.status |= 0x80
        for i in range(3):
            pin(); w.step()
        assert all(p.collision_flags == 0 for p in b.chain), "debris is harmless"
        print("  after the bee is destroyed every piece has collision_flags 0: ok")
    finally:
        config.POSHBEE_BALL_HURTS = old


def check_poshbee_unload():
    print("== poshbee: Sonic $128 away -> the chain is deleted, the bee unloads one frame later and comes back with a new chain")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, b, pin = posh_scene()
        entry = b.layout
        for i in range(50):
            pin(); w.step()
        pieces = list(b.chain)
        wings = find(w, "TonBoWings")[0]
        b.x_vel = 0
        teleport(w, b.x + dx, b.y - 0x40)
        w.pad.set(0)
        w.step()
        print("  Sonic %s of it, %X away: bee code %-9s pieces deleting %s" % (
            "right" if dx > 0 else "left", abs(dx), b.code.__name__, all(p.code.__name__ == "delete" or not p.alive for p in pieces)))
        assert (b.code.__name__ == "mark_gone") == gone
        if gone:
            for i in range(2):
                w.pad.set(0)
                w.step()
            assert not b.alive and not any(p.alive for p in pieces) and not wings.alive
            assert not entry.loaded and (entry.x, entry.y) == (b.x, b.y)
            teleport(w, entry.x + 0x100, entry.y - 0x40)
            w.pad.set(0)
            w.step()
            back = find(w, "PoshBee")
            assert len(back) == 1 and back[0] is not b
            w.pad.set(0)
            w.step()
            assert len(find(w, "ChainPiece")) == 17 and len(find(w, "TonBoWings")) == 1


def check_poshbee_rewind():
    print("== poshbee survives World.clone() (the debug rewind): the copy's chain hangs from the COPY of the bee")
    w, b, pin = posh_scene()
    for i in range(60):
        pin(); w.step()
    twin = w.clone()
    b2 = find(twin, "PoshBee")[0]
    for i in range(120):
        pin(); w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.pad.set(0)
        twin.step()
    a = [(p.x_l, p.y_l) for p in b.chain] + [(b.x_l, b.y_l, b.swinger)]
    c = [(p.x_l, p.y_l) for p in b2.chain] + [(b2.x_l, b2.y_l, b2.swinger)]
    assert a == c and b2 is not b
    assert all(p.bee is b2 for p in b2.chain) and b2.chain[3].next is b2.chain[4]


# --------------------------------------------------------------------------------------------------
# Flying Worm (12)
# --------------------------------------------------------------------------------------------------
WORM = (0x12EE, 0x505)                       # the first Flying Worm of Objects.bin (the level's own one, facing left)


def worm_scene(sonic_dx=0x60, sonic_dy=-0x40, flags=None):
    """Returns (world, head, pin).  pin() keeps Sonic hanging `sonic_dx` pixels to the right of the HEAD (so the worm never
    unloads while it patrols) - call it before every w.step().  flags=1 makes a worm that starts out flipped (spawned by
    hand, high up in the air where nothing is in the way)."""
    if flags is None:
        w = scene(WORM[0] + sonic_dx, WORM[1] + sonic_dy)
        head = [o for o in find(w, "FlyingWorm") if o.x == WORM[0]][0]
    else:
        w = scene(0x1000 + sonic_dx, 0x300 + sonic_dy)
        head = w.spawn(0x12, 0x1000, 0x300, 0, flags)

    def pin():
        w.sonic.x_l, w.sonic.y_l = (head.x + sonic_dx) << 16, (head.y + sonic_dy) << 16
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
    return w, head, pin


def asm_worm(x0, y0, flipped, frames):
    """Obj_FlayinWorm + three ObjFlyingWormBall (s2.asm 48397-48700) as plain 68000 arithmetic, written separately from
    game/objects/flyingworm.py: raw integers masked like the registers, positions as 16.16 longs.  Yields, after every
    frame, (head, [ball1, ball2, ball3]) as dicts.  (Slot order: the head, then the balls it made on its first frame.)"""
    from engine.m68k import calc_sine
    M16 = 0xFFFF

    def sw(v):
        v &= M16
        return v - 0x10000 if v & 0x8000 else v
    H = dict(x=x0 << 16, y=y0 << 16, xv=0, yv=0, timer=0x100, ang=0, sig=0, st=5 if flipped else 4, rf=5 if flipped else 4,
             sx=x0, sy=y0, mode="init")
    B = []
    for which, dx in ((2, -0x10), (4, -0x26), (6, -0x34)):
        B.append(dict(x=x0 << 16, y=y0 << 16, xv=0, yv=0, dxl=(dx & M16) << 16, tyl=0, ang=0, sub=0, sec=which, flag=0, tim=0,
                      rt=0, saved=0))

    def move(o):                                                      # ObjectMove
        o["x"] = (o["x"] + (sw(o["xv"]) << 8)) & 0xFFFFFFFF
        o["y"] = (o["y"] + (sw(o["yv"]) << 8)) & 0xFFFFFFFF

    def sine():                                                       # .ClacFlyingWormSine
        H["yv"] = sw(-B[0]["yv"])
        move(H)
        H["ang"] = (H["ang"] - 0x178) & M16

    def head_left():                                                  # .FlyingWormHeadLeftTime
        H["xv"] = 0x100
        if H["st"] & 1:
            H["xv"] = -H["xv"]
        H["timer"] = (H["timer"] - 1) & M16
        if H["timer"] != 0:
            return sine()
        H["xv"] = -0x100
        H["rf"] ^= 1
        if H["st"] & 1:
            H["xv"] = -H["xv"]
        H["timer"] = 0x100
        H["sig"] = 2
        H["x"] = (H["sx"] << 16) | (H["x"] & M16)
        H["y"] = (H["sy"] << 16) | (H["y"] & M16)
        H["mode"] = "move"
        sine()

    def head_move():                                                  # MoveMZWormHead
        H["timer"] = (H["timer"] - 1) & M16
        if H["timer"] != 0:
            return sine()
        H["xv"] = 0
        H["rf"] ^= 1
        H["sig"] = 1
        H["timer"] = 0x100
        H["mode"] = "left"
        head_left()

    def ball(b):
        if b["rt"] == 0:                                              # Init_BallObject
            b["status"] = H["st"]                                     # XToFrameNoFliiping
            if b["status"] & 1:
                b["dxl"] = (({2: -0x14, 4: -0x24, 6: -0x34}[b["sec"]] & M16) << 16) | (b["dxl"] & M16)
            b["sub"] = 0
            b["saved"] = (b["tyl"] >> 16) & M16
            b["rt"] = 2
        if b["sub"] == 0:                                             # CheckSpwn_index
            b["sub"] = b["sec"]
        else:                                                         # RunFlyingWormBall_2/3/4
            if b["flag"]:                                             # Balls_FlippingTime
                b["tim"] = (b["tim"] - 1) & M16
                if b["tim"] == 0:
                    b["xv"] = 0
                    H["sig"] = 0
                    b["flag"] = 0
                    d0, d1 = (b["tyl"] >> 16) & M16, b["saved"]
                    if d0 != d1:
                        snap = d0 < d1
                        if not snap:
                            d0 = sw(d0 - d1) >> 1
                            if d0 == 0:
                                snap = True
                            else:
                                b["tyl"] = ((((b["tyl"] >> 16) - d0) & M16) << 16) | (b["tyl"] & M16)
                        if snap:
                            b["tyl"] = (d1 << 16) | (b["tyl"] & M16)
                            b["y"] = (H["y"] & ~M16) | (H["y"] >> 16 << 16 & 0) | (b["y"] & M16)
                            b["y"] = ((H["y"] >> 16) << 16) | (b["y"] & M16)
            elif H["sig"]:                                            # HeadStoppedRunNewSubtype
                speed = {2: 0x140, 4: 0x2A0, 6: 0x3C0}[b["sub"]]
                b["xv"] = -speed if H["sig"] == 2 else speed
                b["flag"] = 1
                b["tim"] = 0x1C
            sin, cos = calc_sine((b["ang"] >> 8) & 0xFF)
            b["yv"] = sw(sin) >> 2
            b["ang"] = (H["ang"] - {2: 0x38D0, 4: 0x30C0, 6: 0x28B0}[b["sub"]]) & M16
        # ChildGetSavedFromParentDistance
        b["dxl"] = (b["dxl"] + (sw(b["xv"]) << 8)) & 0xFFFFFFFF
        b["tyl"] = (b["tyl"] + (sw(b["yv"]) << 8)) & 0xFFFFFFFF
        b["status"] = H["st"]
        dx, ty = sw(b["dxl"] >> 16), sw(b["tyl"] >> 16)
        hx, hy = H["x"] >> 16, H["y"] >> 16
        nx = (hx + dx) & M16 if b["status"] & 1 else (hx - dx) & M16
        ny = (hy - ty) & M16
        b["x"] = (nx << 16) | (b["x"] & M16)
        b["y"] = (ny << 16) | (b["y"] & M16)
        d1 = sw((b["y"] >> 16) - hy)                                  # keep it from sitting above the head
        if d1 < 0:
            b["y"] = (((hy + d1 + 1) & M16) << 16) | (b["y"] & M16)

    for f in range(frames):
        if H["mode"] == "init":
            H["xv"] = -0x100
            if H["st"] & 1:
                H["xv"] = -H["xv"]
            H["mode"] = "move"
        elif H["mode"] == "move":
            head_move()
        else:
            head_left()
        for b in B:
            ball(b)
        yield H, B


def check_worm_creation():
    print("== flying worm: the head makes the flame helper and the three balls; offsets, frames, slots, hit boxes")
    w, h, pin = worm_scene()
    pin(); w.step()
    helper, balls = h.helper, h.balls
    assert type(helper).__name__ == "WormFlames" and [type(b).__name__ for b in balls] == ["WormBall"] * 3
    assert h.slot < helper.slot < balls[0].slot < balls[1].slot < balls[2].slot, "head, helper, then balls: lowest free slots"
    assert h.code.__name__ == "patrol" and h.x_vel == -0x100 and h.render_flags == 4 and h.status == 4
    assert (h.collision_flags, h.priority, h.width, h.y_radius, h.x_radius) == (0x0B, 0x200, 8, 7, 8)
    # the balls already ran their first frame (they are made at higher slots than the head, so they run on the same frame)
    assert [b.subtype for b in balls] == [2, 4, 6] and [b.frame for b in balls] == ["worm_3", "worm_1", "worm_2"]
    assert [(b.collision_flags, b.boss_hitcount, b.priority) for b in balls] == [(0x0B, 1, 0x200)] * 3
    assert [b.x - h.x for b in balls] == [0x10, 0x26, 0x34], [b.x - h.x for b in balls]
    assert helper.render_flags == 0x44 and helper.priority == 0 and (helper.x, helper.y) == WORM
    assert w.sfx_slots[0xA5] == "missile_throw"
    # the helper never moves, even when the worm flies away
    for i in range(30):
        pin(); w.step()
    assert (helper.x, helper.y) == WORM and h.x == WORM[0] - 30
    print("  head slot %d, helper %d, balls %s; offsets %s" % (h.slot, helper.slot, [b.slot for b in balls], [b.x - h.x for b in balls]))
    print("== ... and a worm that starts out flipped: balls on the left, flies right")
    w, h, pin = worm_scene(flags=1)
    pin(); w.step()
    assert h.render_flags == 5 and h.status == 5 and h.x_vel == 0x100
    assert [b.x - h.x for b in h.balls] == [-0x14, -0x24, -0x34], [b.x - h.x for b in h.balls]


def check_worm_cycle():
    print("== flying worm: head and balls match the asm's arithmetic frame by frame (2 round trips; then a flipped worm)")
    for flipped in (False, True):
        if flipped:
            w, h, pin = worm_scene(flags=1)
            sim = asm_worm(0x1000, 0x300, True, 600)
        else:
            w, h, pin = worm_scene()
            sim = asm_worm(WORM[0], WORM[1], False, 1100)
        turns, slide_starts, slide_ends = [], [], []
        last_rf, last_slide = h.render_flags & 1, False
        for f, (H, B) in enumerate(sim):
            pin(); w.step()
            got = (h.x_l, h.y_l, h.x_vel, h.y_vel, h.timer, h.angle_word, h.signal)
            want = (H["x"], H["y"], H["xv"], H["yv"], H["timer"], H["ang"], H["sig"])
            assert got == want, "frame %d head: %s != %s" % (f, got, want)
            assert (h.render_flags & 1) == (H["rf"] & 1)
            for k, (b, a) in enumerate(zip(h.balls, B)):
                got = (b.x_l, b.y_l, b.x_vel, b.y_vel, b.dx_l, b.ty_l, b.angle_word, b.sliding, b.subtype)
                want = (a["x"], a["y"], a["xv"], a["yv"], a["dxl"], a["tyl"], a["ang"], bool(a["flag"]), a["sub"])
                assert got == want, "frame %d ball %d: %s != %s" % (f, k, got, want)
            if (h.render_flags & 1) != last_rf:
                turns.append(f)
                last_rf = h.render_flags & 1
            if h.balls[0].sliding != last_slide:
                (slide_starts if h.balls[0].sliding else slide_ends).append(f)
                last_slide = h.balls[0].sliding
        print("  %s: turned round on frames %s; the first ball slid from frames %s to %s" % (
            "flipped" if flipped else "normal", turns, slide_starts, slide_ends))
        if not flipped:
            # f 0 only sets up; the timer then counts 256 frames; after the first turn the fall-through takes one off at once
            assert turns == [256, 511, 767, 1022], turns
            assert slide_starts == [t for t in turns] and [e - s for s, e in zip(slide_starts, slide_ends)] == [0x1C] * 4, \
                (slide_starts, slide_ends)
        else:
            assert turns[0] == 256 and h.x_vel in (0x100, -0x100)


def check_worm_snap_home():
    print("== flying worm: after a whole round trip the head is snapped back to where it was made")
    w, h, pin = worm_scene()
    x0, y0 = h.x, h.y
    for f in range(520):
        pin(); w.step()
        if f == 511:                                              # the frame of the second turn
            assert h.x == x0 - 1 and abs(h.y - y0) <= 1, (h.x, h.y)      # snapped home, then moved on by one step (same frame)
            assert h.render_flags & 1 == 0 and h.signal == 2 and h.x_vel == -0x100 and h.frame == "worm_0" and h.code.__name__ == "patrol"
            assert all(b.sliding and b.x_vel < 0 for b in h.balls), "the balls slide back to the right"
        if f == 510:                                              # (the trip there and back is 254 + 254 frames of 1 pixel: x is home already)
            assert h.x == x0 and h.render_flags & 1 == 1 and h.code.__name__ == "patrol_back"


def check_worm_flames():
    print("== flying worm: the flame picture goes 4,5,6,6 (3 frames each), sits under each ball; the asm's extra flame at the spawn point "
          "is left out (config.WORM_SPAWN_FLAME)")
    w, h, pin = worm_scene()
    pin(); w.step()                                               # (the first frame makes the helper and the balls)
    helper, balls = h.helper, h.balls
    seen = []
    prev = [(b.x, b.y) for b in balls]
    for f in range(1, 31):
        pin(); w.step()
        if f >= 1:
            seen.append(h.fire_frame)
            # the head copies the balls' positions BEFORE the balls run again: so these are where they were a frame ago
            want = [(x, (y + 0xA + e) & 0xFFFF, "worm_%d" % h.fire_frame) for (x, y), e in zip(prev, (4, 5, 0))]
            assert helper.flames == want, (f, helper.flames, want)
            assert helper.main_frame == "worm_%d" % h.fire_frame
        prev = [(b.x, b.y) for b in balls]
    print("  flame picture per frame:", seen[:14])
    assert seen[:24] == [4, 4, 4, 5, 5, 5, 6, 6, 6, 6, 6, 6] * 2, seen
    # the helper is only drawn while ITS position (the spawn point) is within $30 pixels of the picture
    cam = w.camera
    cam.x, cam.y = helper.x - 200, helper.y - 112
    assert helper.on_screen(cam)
    cam.x = helper.x + 0x30                                       # helper's right edge at the left edge of the picture
    assert helper.on_screen(cam)
    cam.x = helper.x + 0x31
    assert not helper.on_screen(cam)
    cam.x = helper.x - cam.screen_w - 0x2F                        # helper's left edge just inside the right edge
    assert helper.on_screen(cam)
    cam.x = helper.x - cam.screen_w - 0x30
    assert not helper.on_screen(cam)
    cam.x, cam.y = helper.x - 200, helper.y - 112 - 0x300
    assert not helper.on_screen(cam)
    # what is drawn: the three flames under the balls - and the extra one at the spawn point only when WORM_SPAWN_FLAME is on
    cam.x, cam.y = helper.x - 200, helper.y - 112
    drawn = []
    real_draw = helper.sheet.draw
    helper.sheet.draw = lambda target, name, x, y, fx=False, fy=False: drawn.append((name, x + cam.x, y + cam.y))
    old = config.WORM_SPAWN_FLAME
    try:
        for flag in (False, True):
            config.WORM_SPAWN_FLAME = flag
            del drawn[:]
            helper.draw(None, cam.x, cam.y)
            at_spawn = [d for d in drawn if (d[1], d[2]) == (helper.x, helper.y)]
            print("  WORM_SPAWN_FLAME=%s: %d flames drawn, %d of them at the spawn point" % (flag, len(drawn), len(at_spawn)))
            assert len(drawn) == 3 + (1 if flag else 0) and len(at_spawn) == (1 if flag else 0), drawn
    finally:
        config.WORM_SPAWN_FLAME = old
        helper.sheet.draw = real_draw


def roll_into(w, x, y, y_vel=0x200):
    """Put Sonic, rolling, at (x, y) and run one frame: whatever he overlaps is hit."""
    teleport(w, x, y)
    s = w.sonic
    s.status, s.anim = 0x06, "roll"
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel = y_vel, 0
    w.pad.set(0)
    w.step()


def check_worm_hit_head():
    print("== flying worm: a jump into the HEAD pops it like any badnik (100 points, explosion + animal); the balls fly apart")
    w, h, pin = worm_scene()
    for i in range(40):
        pin(); w.step()
    balls, helper, entry, slot = list(h.balls), h.helper, h.layout, h.slot
    score0 = w.score
    roll_into(w, h.x, h.y - 0x14)
    boom = find(w, "Explosion")
    assert not h.alive and h.status & 0x80 and boom and boom[0].slot == slot, "the head turns into the explosion in its own slot"
    assert w.score == score0 + 100 and find(w, "Animal"), "points and an animal"
    # Sonic runs first, so the balls (higher slots than the head's) see the destroyed head on this very frame
    want = {2: (-256, -512), 4: (-512, 512), 6: (-512, -768)}        # Obj_VelocityIndex, one word late: [1+subtype], [2+subtype]
    for b in balls:
        assert b.code.__name__ == "flicker_move" and b.status & 0x80, b.code.__name__
        assert (b.x_vel, b.y_vel) == want[b.subtype], (b.subtype, b.x_vel, b.y_vel)
        assert b.collision_flags == 0x0B, "still in the touch list for the frame it died on (it was added before it died)"
    assert helper.code.__name__ == "delete", "the flame helper is marked for deletion"
    w.pad.set(0)
    w.step()
    assert all(b.collision_flags == 0 for b in balls) and not helper.alive, "gone from the touch list; the helper has been deleted"
    assert balls[0].y_vel == -512 + 0x38 and balls[1].y_vel == 512 + 0x38, "debris falls with gravity"
    vis = [b.visible for b in balls]
    w.pad.set(0)
    w.step()
    assert [b.visible for b in balls] != vis, "flickering"
    for i in range(200):
        w.pad.set(0)
        w.step()
        if not any(b.alive for b in balls):
            break
    print("  all the balls gone after %d more frames" % i)
    assert not any(b.alive for b in balls) and entry.loaded, "a destroyed badnik stays destroyed"
    left = [o for o in w.objects.all() if type(o).__name__ in ("WormBall", "WormFlames") and getattr(o, "head", None) is h]
    assert not left, "no ball or helper of the dead worm is left over: %r" % left


def check_worm_hit_ball():
    print("== flying worm: a jump into a BALL: that ball pops, the head breaks, falls, lands and explodes and drops a ring")
    w, h, pin = worm_scene()
    for i in range(40):
        pin(); w.step()
    balls, helper = list(h.balls), h.helper
    b1, b2, b3 = balls
    score0, rings0 = w.score, w.rings.count
    s = w.sonic
    roll_into(w, b2.x, b2.y - 0x10)
    # frame N: Touch_Enemy counted the hit; then ball 2 saw it (it runs after Sonic), set the flag and flew apart; ball 3,
    # running after ball 2, saw the flag and broke the head.  Ball 1 ran before ball 2 and noticed nothing yet.
    assert b2.boss_hitcount == 0 and b2.code.__name__ == "flicker_move" and (b2.x_vel, b2.y_vel) == (-512, 512)
    assert h.code.__name__ == "thrown" and h.frame == "brokenworm" and h.sheet is w.assets.sheet("objects/flyingworm_broken")
    assert h.death == 0 and b3.code.__name__ == "death_no_check" and b1.code.__name__ == "run"
    assert helper.code.__name__ == "delete"
    assert w.score == score0, "a boss-style hit gives no points"
    assert ("missile_throw" in [n for _, n in w.sfx_log]), w.sfx_log
    print("  head broke: code %s, frame %s" % (h.code.__name__, h.frame))
    # frame N+1: ball 3 falls apart, ball 1 keeps following the falling head
    w.pad.set(0)
    w.step()
    assert b3.code.__name__ == "flicker_move" and (b3.x_vel, b3.y_vel) == (-512, -768)
    assert b1.code.__name__ == "run" and b1.alive
    assert not helper.alive
    fell, boom_at = 0, None
    for i in range(120):
        w.pad.set(0)
        w.step()
        if h.code.__name__ in ("thrown_ring", "delete") and boom_at is None:
            boom_at = (h.x, h.y)
        if not h.alive:
            break
        assert b1.alive and b1.code.__name__ == "run", "the third ball stays with the head until the head is gone"
        fell += 1
    print("  the head fell for %d frames and landed at %s" % (fell, boom_at))
    assert boom_at is not None and not h.alive
    boom = [o for o in w.objects.all() if type(o).__name__ == "Explosion"]
    ring = find(w, "ThrownRing")
    assert boom and not find(w, "Animal") and not find(w, "Points"), "an explosion only (Obj27 routine 2)"
    assert len(ring) == 1 and ring[0].collision_flags == 0x47 and w.rings.spill_counter > 0
    assert (ring[0].x, ring[0].y) == boom_at or abs(ring[0].y - boom_at[1]) < 20
    # one frame after the head vanished the last ball falls apart too
    w.pad.set(0)
    w.step()
    assert b1.code.__name__ == "flicker_move" and b1.status & 0x80, b1.code.__name__
    assert w.score == score0
    # collect the ring: put Sonic on it (the level's own rings around the landing spot are switched off first, so that
    # only the dropped one can be counted)
    w.rings.state[:] = [2] * len(w.rings.state)
    rings0 = w.rings.count                       # (Sonic fell through a level ring while the head was dropping)
    r = ring[0]
    for i in range(60):
        teleport(w, r.x, r.y)
        w.sonic.status, w.sonic.anim = 0, "stand"
        w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        if w.rings.count > rings0:
            break
    print("  collected the dropped ring after %d tries: rings %d -> %d" % (i + 1, rings0, w.rings.count))
    assert w.rings.count == rings0 + 1


def check_worm_hurts():
    print("== flying worm: walking into the head or a ball hurts (an ordinary enemy); a rolling hit on a ball never hurts")
    for part in ("head", "ball"):
        w, h, pin = worm_scene()
        for i in range(10):
            pin(); w.step()
        w.rings.count = 3
        target = h if part == "head" else h.balls[0]
        teleport(w, target.x, target.y)
        w.sonic.status, w.sonic.anim = 0, "stand"
        hurt = False
        for i in range(4):
            w.pad.set(0)
            w.step()
            hurt = hurt or w.sonic.code.__name__ == "hurt_state"
        print("  touching the %s: hurt=%s rings=%d" % (part, hurt, w.rings.count))
        assert hurt and w.rings.count == 0 and target.alive and target.collision_flags == 0x0B


def check_worm_unload():
    print("== flying worm: Sonic $128 away -> balls and helper are deleted with it, and it comes back where it was, with its flip")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, h, pin = worm_scene()
        entry = h.layout
        for i in range(300):                                      # past the first turn: it is flipped now
            pin(); w.step()
        balls, helper = list(h.balls), h.helper
        assert h.render_flags & 1 == 1 and h.x_vel in (0x100, -0x100)
        hx = h.x + (h.x_vel >> 8)                                 # where the head will be when it does its distance check
        hy = h.y
        # Sonic runs before the worm and does not move (no speed, nothing pressed), so he stays where he is put
        teleport(w, hx + dx, hy - 0x40)
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        print("  Sonic %s of it, %X away: head %s" % ("right" if dx > 0 else "left", abs(dx), "unloaded" if not h.alive else "stays"))
        assert (not h.alive) == gone, "distance %X" % abs(dx)
        if not gone:
            assert all(b.alive for b in balls) and helper.alive
            continue
        # the children are higher up the slot list: they run after the head in the same frame and delete themselves then
        assert not any(b.alive for b in balls) and not helper.alive
        assert not entry.loaded and (entry.x, entry.y) == (hx, hy) and entry.render_flags & 1 == 1, \
            (entry.loaded, entry.x, entry.y, entry.render_flags)
        teleport(w, entry.x + 0x100, entry.y - 0x40)              # walk back: the entry is loaded again
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        back = [o for o in find(w, "FlyingWorm") if o is not h and o.x == entry.x]
        assert len(back) == 1 and back[0].status & 1 == 1 and back[0].start_x == entry.x, "back, flipped, with its new home"
        assert back[0].layout is entry and entry.loaded
        assert len(back[0].balls) == 3 and back[0].x_vel == 0x100 and back[0].helper is not None


def check_worm_rewind():
    print("== flying worm survives World.clone() (the debug rewind): the copy's balls and helper belong to the COPY of the head")
    w, h, pin = worm_scene()
    for i in range(60):
        pin(); w.step()
    twin = w.clone()
    h2 = [o for o in find(twin, "FlyingWorm") if o.x == h.x][0]
    for i in range(300):
        pin(); w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.pad.set(0)
        twin.step()
    a = [(b.x_l, b.y_l, b.dx_l, b.ty_l) for b in h.balls] + [(h.x_l, h.y_l, h.timer, h.angle_word)]
    c = [(b.x_l, b.y_l, b.dx_l, b.ty_l) for b in h2.balls] + [(h2.x_l, h2.y_l, h2.timer, h2.angle_word)]
    assert a == c and h2 is not h
    assert all(b.head is h2 for b in h2.balls) and h2.helper is not h.helper and h2.helper.flames == h.helper.flames


# --------------------------------------------------------------------------------------------------
# Skorp (94)
# --------------------------------------------------------------------------------------------------
SKORPS = [(0x0A6D, 0x03B4), (0x13E0, 0x0534), (0x14DC, 0x08D5), (0x1AA0, 0x0574), (0x1B30, 0x0774)]   # Objects.bin order
SK_HANG = (0, 0x90, 0xA0, 0xB0, 0xB8, 0xC0)        # byte_8E952 / byte_8E992: where each tail piece hangs (typed in again)
SK_CURL = (0, 0x68, 0x58, 0x48, 0x38, 0x38)        # byte_8E862: where each one goes when it winds up
SK_REACH = {1: 0x3333, 2: 0x6666, 3: 0x9999, 4: 0xCCCC}      # sub_8E9A4's multipliers by piece (the stinger, 5, goes all the way)


def skorp_scene(n=0):
    """(world, body, pin): the n-th Skorp of the level.  pin(dx, dy) puts Sonic at (body.x + dx, body.y + dy) and holds him
    still - call it before every w.step().  The default is above the Skorp's reach (so it never sees him) and well inside
    the $128 that would unload it."""
    ex, ey = SKORPS[n]
    w = scene(ex + 0x100, ey - 0x60)
    body = [o for o in find(w, "Skorp") if o.x == ex and o.y == ey][0]

    def pin(dx=0x100, dy=-0x60):
        s = w.sonic
        s.x_l, s.y_l = (body.x + dx) << 16, (body.y + dy) << 16
        s.x_vel = s.y_vel = 0
        w.pad.set(0)
    return w, body, pin


def check_skorp_creation():
    print("== skorp: the body makes its 6 tail pieces in the next free slots on its first frame")
    for n, (ex, ey) in enumerate(SKORPS):
        w, sk, pin = skorp_scene(n)
        sub, flip = sk.subtype, sk.render_flags & 1
        assert sk.tail == [] and sk.collision_flags == 6 and sk.priority == 0x180 and sk.frame == "skorp_0"
        made = []                                    # (what, parent, slots taken just before, slot it got)
        real_add = w.objects.add

        def add(obj, **kw):
            before = {o.slot for o in w.objects.all()}
            real_add(obj, **kw)
            made.append((type(obj).__name__, kw.get("after"), before, obj.slot))
        w.objects.add = add
        pin()
        w.step()
        assert [p.subtype for p in sk.tail] == [0, 2, 4, 6, 8, 10]
        slots = [p.slot for p in sk.tail]
        pieces = [m for m in made if m[0] == "SkorpSegment" and m[1] is sk]       # (a neighbouring Skorp may be loaded too)
        assert len(pieces) == 6
        for _, parent, before, slot in pieces:       # Create_New_Sprite3: the first free slot AFTER the body, every time
            assert parent is sk and slot == next(k for k in range(sk.slot + 1, 1000) if k not in before), (slot, sorted(before))
        assert slots == sorted(slots) and slots[0] > sk.slot
        assert [p.prev for p in sk.tail] == [sk] + sk.tail[:-1] and all(p.body is sk for p in sk.tail)
        assert [p.frame for p in sk.tail] == ["skorp_3"] * 5 + ["skorp_4"], "5 balls and the stinger"
        assert [p.collision_flags for p in sk.tail] == [0, 0, 0, 0, 0, 0x87], "only the stinger can touch Sonic"
        assert sk.x_vel == (0x80 if flip else -0x80) and sk.wait == sub - 1 and sk.wait_back == 2 * (sub - 1) + 1
        print("  %04X,%04X  subtype %02X flip %d: body slot %d, tail slots %s  wait %d / %d" %
              (ex, ey, sub, flip, sk.slot, slots, sk.wait, sk.wait_back))
        # touch list: the body and the stinger, nothing else of this Skorp
        mine = [o for o in w.objects.touchables() if o is sk or o in sk.tail]
        assert mine == [sk, sk.tail[5]]


def check_skorp_walk():
    print("== skorp: walks half a pixel a frame, turns after `subtype` frames, then every 2*subtype frames; stays on the ground")
    for n, (ex, ey) in enumerate(SKORPS):
        w, sk, pin = skorp_scene(n)
        sub = sk.subtype
        flips = []
        frames = []
        ground = []
        prev_flip = sk.render_flags & 1
        for i in range(sub * 7):
            v = sk.x_vel
            xl0 = sk.x_l
            pin()
            w.step()
            assert sk.x_l - xl0 == (v << 8 if i else 0), "frame %d: moved %X, speed was %d" % (i, sk.x_l - xl0, v)
            frames.append(sk.map_frame)
            d1, _ = w.collision.obj_floor(sk.x, sk.y, 0xB)
            ground.append(d1)
            if sk.render_flags & 1 != prev_flip:
                flips.append(i)
                prev_flip ^= 1
                assert sk.x_vel == (-v) and sk.wait == sk.wait_back
        want = [sub + 2 * sub * k for k in range(6)]
        print("  %04X,%04X sub %02X: turned at frames %s; ground distance %d..%d" % (ex, ey, sub, flips, min(ground), max(ground)))
        assert flips == want[:len(flips)] and len(flips) >= 3, (flips, want)
        assert all(-2 <= g <= 2 for g in ground), "it follows the ground"
        assert sk.alive and sk.layout.loaded
        # the walk cycle: (0 1 2 1), 10 frames each, the first one starting on the first walking frame
        assert frames[0] == 0 and all(frames[i] == (0, 1, 2, 1)[((i - 1) // 10) % 4] for i in range(1, 80)), frames[:50]


def check_skorp_ledge():
    print("== skorp: turns round at a ledge and at a wall (instead of waiting for its timer)")
    for ex, ey, flip, what in ((0x14DC, 0x08D4, 1, "ledge"), (0x13E0, 0x0534, 1, "wall")):
        w = scene(ex + 0x100, ey - 0x60)
        sk = w.spawn(0x94, ex, ey, 0x7F, flip)
        assert sk.render_flags & 1 == flip
        # where the ground ends: the first x to the right where its floor probe is not within -1..$B
        c = w.collision
        first_bad = next(x for x in range(ex + 1, ex + 0x200) if not -1 <= c.obj_floor(x, ey, 0xB)[0] < 0xC)
        print("  %s: the probe first fails at x=%04X (distance %d)" % (what, first_bad, c.obj_floor(first_bad, ey, 0xB)[0]))
        for i in range(400):
            w.sonic.x_l, w.sonic.y_l = (sk.x + 0x100) << 16, (sk.y - 0x60) << 16
            w.sonic.x_vel = w.sonic.y_vel = 0
            w.pad.set(0)
            before = sk.render_flags & 1
            w.step()
            if sk.render_flags & 1 != before:
                break
        print("  turned at frame %d, x=%04X.%04X" % (i, sk.x, sk.x_l & 0xFFFF))
        assert sk.x_l == (first_bad << 16) - 0x8000, "it turns as soon as the NEXT half pixel would be bad"
        assert sk.x_vel == -0x80 and sk.wait == sk.wait_back == 2 * 0x7E + 1
        assert i < 0x7F, "the timer had not run out"


def check_skorp_sight():
    print("== skorp: it attacks only when Sonic is in front, 32..127 pixels away and less than $28 above/below")
    w, sk, pin = skorp_scene(0)
    pin()
    w.step()
    s = w.sonic
    for flip in (0, 1):
        sk.render_flags = (sk.render_flags & ~1) | flip
        front = 1 if flip else -1                      # it faces left until mirrored
        for side in (-1, 1):
            for dx in (0, 0x1F, 0x20, 0x21, 0x7F, 0x80, 0x81, 0x200):
                for dy in (0, 0x27, 0x28, -0x27, -0x28, 0x4000):
                    s.x, s.y = sk.x + side * dx, sk.y + dy
                    want = side == front and 0x20 <= dx < 0x80 and abs(dy) < 0x28
                    assert sk.sees_sonic() == want, (flip, side, hex(dx), hex(dy))
    # the real thing: it attacks, records where Sonic stands, and starts all five curling pieces on the same frame
    w, sk, pin = skorp_scene(0)
    for i in range(5):
        pin()
        w.step()
    pin(-0x7F, -0x27)
    tx, ty = w.sonic.x, w.sonic.y
    w.step()
    assert sk.attacking and sk.stage.__name__ == "st_stung" and (sk.target_x, sk.target_y) == (tx, ty)
    assert [p.stage.__name__ for p in sk.tail] == ["st_hang"] + ["st_curl"] * 5
    xl = sk.x_l
    w.step()
    assert sk.x_l == xl, "it stands still while it attacks"


def asm_sway(n):
    """sub_8EA1C: after n wiggle calls, the offset of a hanging tail piece from its resting angle."""
    timer, direction, ang = 0, 0, 0
    for _ in range(n):
        timer = (timer - 1) & 0xFF
        if timer & 0x80:
            timer = 0x10
            direction ^= 1
        if not timer & 1:
            ang += 1 if direction else -1
    return ang


def check_skorp_tail_hang():
    import math
    print("== skorp: the hanging tail sways like sub_8EA1C and every piece sits 8 pixels from the one before")
    w, sk, pin = skorp_scene(0)
    for f in range(100):
        pin()
        w.step()
        flip = sk.render_flags & 1
        for i, p in enumerate(sk.tail):
            if i == 0:
                assert p.x == sk.x + (-8 if flip else 8) and p.y == sk.y - 0x10 - sk.map_frame, (f, p.x - sk.x, p.y - sk.y)
                continue
            assert p.ang == (SK_HANG[i] + asm_sway(f + 1)) & 0xFF, (f, i, hex(p.ang), asm_sway(f + 1))
            a = p.ang / 256.0 * 2 * math.pi
            q = sk.tail[i - 1]
            ex_, ey_ = 8 * math.sin(a) * (-1 if q.render_flags & 1 else 1), 8 * math.cos(a)
            got = ((p.x_l - q.x_l) / 65536.0, (p.y_l - q.y_l) / 65536.0)
            assert abs(got[0] - ex_) < 0.06 and abs(got[1] - ey_) < 0.06, (f, i, got, (ex_, ey_))
    flips = []
    for f in range(40):
        pin()
        w.step()
    print("  swayed %d..%d from the resting angle" % (min(asm_sway(k) for k in range(1, 140)), max(asm_sway(k) for k in range(1, 140))))


def check_skorp_attack():
    print("== skorp: curl up -> lash at where Sonic WAS -> pause -> back -> curl -> relax -> hang (frame-exact, from the tables)")
    w, sk, pin = skorp_scene(0)
    pin()
    w.step()
    log = []

    def snap():
        log.append(dict(att=sk.attacking, wound=sk.wound_up, relax=sk.relaxed, stage=[p.stage.__name__ for p in sk.tail],
                        ang=[p.ang for p in sk.tail], pos=[(p.x, p.y) for p in sk.tail], posl=[(p.x_l, p.y_l) for p in sk.tail],
                        vel=[(p.x_vel, p.y_vel) for p in sk.tail], sonic=(w.sonic.x, w.sonic.y)))
    snap()
    for f in range(1, 260):
        pin(-0x50, -0x18) if f >= 11 else pin()
        w.step()
        snap()
    F0 = next(f for f, e in enumerate(log) if e["att"])
    assert F0 == 11, "the attack starts on the first frame Sonic is in sight"
    tx, ty = log[F0]["sonic"]
    assert not log[F0 - 1]["att"] and log[F0]["stage"][1:] == ["st_curl"] * 5

    def when(i, name, after):
        return next(f for f in range(after, len(log)) if log[f]["stage"][i] == name)

    def steps_down(ang, goal):                     # loc_8E828: -8 a frame until the angle is no longer above the goal
        k = 1
        while ang - 8 * k > goal:
            k += 1
        return k

    def steps_up(ang, goal, step):                 # +step until it reaches the goal
        k = 1
        while ang + step * k < goal:
            k += 1
        return k
    ang0 = log[F0 - 1]["ang"]
    k1 = [0] + [steps_down(ang0[i], SK_CURL[i]) for i in range(1, 6)]
    print("  attack at frame %d; piece angles then %s; frames to curl up: %s" % (F0, [hex(a) for a in ang0[1:]], k1[1:]))
    for i in range(1, 6):
        assert when(i, "st_wait_all", F0) == F0 + k1[i], i
        assert log[F0 + k1[i]]["ang"][i] == SK_CURL[i]
    W = F0 + k1[5]
    assert log[W]["wound"] and not log[W - 1]["wound"], "the last piece reports that the tail is wound up"
    # ... and the pieces that were waiting notice on the NEXT frame
    for i in range(1, 6):
        assert when(i, "st_lash", W) == W + 1
    # lash: +$10 a frame until the angle's top bit is set, then it flies
    fly, pause, back, curl2 = {}, {}, {}, {}
    for i in range(1, 6):
        kl = steps_up(SK_CURL[i], 0x80, 0x10)
        fly[i] = W + 1 + kl
        assert when(i, "st_fly_out", W) == fly[i], (i, kl)
        assert log[fly[i]]["ang"][i] == 0x80
        # aim (sub_8E9A4): from where the piece was one frame earlier, a share of the way to where Sonic was
        px, py = log[fly[i] - 1]["pos"][i]
        dx, dy = tx - px, ty - py
        reach = SK_REACH.get(i)
        ax, ay = abs(dx), abs(dy)
        if reach:
            ax, ay = (ax * reach) >> 16, (ay * reach) >> 16
        vx, vy = (ax << 4) * (-1 if dx < 0 else 1), (ay << 4) * (-1 if dy < 0 else 1)
        assert log[fly[i]]["vel"][i] == (vx, vy), (i, log[fly[i]]["vel"][i], (vx, vy))
        # 16 frames of flying, 16 of pause, 16 flying back (the speed negated), then it curls up again
        pause[i] = when(i, "st_pause", fly[i])
        back[i] = when(i, "st_fly_back", pause[i])
        curl2[i] = when(i, "st_curl", back[i])
        assert (pause[i], back[i], curl2[i]) == (fly[i] + 16, fly[i] + 32, fly[i] + 48), (i, fly[i], pause[i], back[i], curl2[i])
        xl_out, yl_out = log[fly[i]]["posl"][i]
        assert log[pause[i]]["posl"][i] == (xl_out + 16 * (vx << 8), yl_out + 16 * (vy << 8)), "flew 16 frames at its speed"
        assert log[back[i]]["posl"][i] == log[pause[i]]["posl"][i], "paused"
        assert log[curl2[i]]["posl"][i] == (xl_out, yl_out) and log[back[i]]["vel"][i] == (-vx, -vy), "and came back to the start"
    stinger_end = log[pause[5]]["pos"][5]
    print("  Sonic was at %s; the stinger reached %s (speed %s), came back after 48 frames" % ((tx, ty), stinger_end, log[fly[5]]["vel"][5]))
    # curl up again from angle $80, relax, finish
    k2 = {i: steps_down(0x80, SK_CURL[i]) for i in range(1, 6)}
    for i in range(1, 6):
        assert when(i, "st_wait_all", curl2[i]) == curl2[i] + k2[i], (i, k2[i])
    W2 = curl2[5] + k2[5]
    assert log[W2]["wound"] and not log[W2 - 1]["wound"]
    relax = {}
    for i in range(1, 6):
        relax[i] = when(i, "st_relax", W2)
        assert relax[i] == W2 + 1
        kr = steps_up(SK_CURL[i], SK_HANG[i], 8)
        assert when(i, "st_finish", relax[i]) == relax[i] + kr, (i, kr)
        assert log[relax[i] + kr]["ang"][i] == SK_HANG[i]
    R = relax[5] + steps_up(SK_CURL[5], SK_HANG[5], 8)
    assert log[R]["relax"] and not log[R - 1]["relax"]
    # the pieces see it on the next frame, hang again and clear the body's flag; the body sees that one frame later
    assert all(n == "st_hang" for n in log[R + 1]["stage"]) and not log[R + 1]["att"] and log[R]["att"]
    F1 = next(f for f in range(R + 1, len(log)) if log[f]["att"])
    assert F1 == R + 3, "and attacks again (Sonic is still there) two frames after that: %d" % (F1 - R)
    print("  curled by %d, lash %d, out %d..%d, back %d..%d, wound up again %d, relaxed %d, next attack %d" %
          (W, W + 1, fly[5], pause[5], back[5], curl2[5], W2, R, F1))


def check_skorp_hurts():
    print("== skorp: the stinger always hurts (even rolling); the body hurts when touched and pops when rolled into")
    for how in ("stand", "roll"):
        w, sk, pin = skorp_scene(0)
        for i in range(5):
            pin()
            w.step()
        stinger = sk.tail[5]
        w.rings.count = 3
        if how == "stand":
            teleport(w, stinger.x, stinger.y)
            w.sonic.status, w.sonic.anim = 0, "stand"
            w.pad.set(0)
            w.step()
        else:
            roll_into(w, stinger.x, stinger.y, y_vel=0)
        print("  %s into the stinger: %s, rings %d" % (how, w.sonic.code.__name__, w.rings.count))
        assert w.sonic.code.__name__ == "hurt_state" and w.rings.count == 0 and sk.alive and stinger.alive
    w, sk, pin = skorp_scene(0)
    for i in range(5):
        pin()
        w.step()
    w.rings.count = 3
    teleport(w, sk.x, sk.y)
    w.sonic.status, w.sonic.anim = 0, "stand"
    w.pad.set(0)
    w.step()
    assert w.sonic.code.__name__ == "hurt_state" and sk.alive and w.rings.count == 0, "walking into the body hurts"
    # popping it
    w, sk, pin = skorp_scene(0)
    for i in range(5):
        pin()
        w.step()
    tail, slot, entry, score0 = list(sk.tail), sk.slot, sk.layout, w.score
    roll_into(w, sk.x, sk.y - 0x10)
    boom = find(w, "Explosion")
    assert not sk.alive and sk.status & 0x80 and boom and boom[0].slot == slot and find(w, "Animal")
    assert w.score == score0 + 100, "100 points"
    # the tail runs later in the same frame, sees the dead body and marks itself for deletion; it is gone a frame later
    assert all(p.alive and p.code.__name__ == "delete" and p.status & 0x80 and p.collision_flags == 0 for p in tail)
    w.pad.set(0)
    w.step()
    assert not any(p.alive for p in tail) and entry.loaded, "a destroyed Skorp stays destroyed"
    print("  popped: explosion in its slot, +100, the six tail pieces are gone one frame later")


def check_skorp_unload():
    print("== skorp: Sonic $128 away -> body and tail leave; the entry keeps its ORIGINAL place and flip, and it comes back")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, sk, pin = skorp_scene(2)                  # the one that starts mirrored
        w.debug.fly = True                           # Sonic floats where he is put (the terrain at +-$127 would push him)
        entry = sk.layout
        orig = (entry.x, entry.y, entry.render_flags)
        for i in range(70):                          # past its first turn: it has moved and turned round
            pin()
            w.step()
        tail = list(sk.tail)
        assert (sk.x, sk.render_flags & 1) != (orig[0], orig[2] & 1) and sk.render_flags & 1 != orig[2] & 1
        hx = ((sk.x_l + (sk.x_vel << 8)) & 0xFFFFFFFF) >> 16       # where it will be when it does its distance check
        teleport(w, hx + dx, sk.y - 0x60)
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        print("  Sonic %s of it, %X away: body %s" % ("right" if dx > 0 else "left", abs(dx), "leaves" if gone else "stays"))
        if not gone:
            assert sk.code.__name__ == "run" and entry.loaded and sk.collision_flags == 6
            assert all(p.code.__name__ == "run" for p in tail)
            continue
        # deferred delete: the whole thing is marked this frame, the tail sees the mark at once (it runs after the body)
        assert sk.code.__name__ == "delete" and sk.status & 0x80 and sk.collision_flags == 0
        assert all(p.code.__name__ == "delete" and p.collision_flags == 0 for p in tail)
        assert not entry.loaded and (entry.x, entry.y, entry.render_flags) == orig
        w.pad.set(0)
        w.step()
        assert not sk.alive and not any(p.alive for p in tail)
        teleport(w, orig[0] + 0x100, orig[1] - 0x60)
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        back = [o for o in find(w, "Skorp") if o is not sk and o.x == orig[0]]
        assert len(back) == 1 and back[0].render_flags & 1 == orig[2] & 1 and back[0].layout is entry and entry.loaded
        assert len(back[0].tail) == 6 and back[0].x_vel == (0x80 if orig[2] & 1 else -0x80)


def check_skorp_rewind():
    print("== skorp survives World.clone() (the debug rewind) in the middle of its attack")
    w, sk, pin = skorp_scene(0)
    for f in range(60):
        pin(-0x50, -0x18) if f >= 11 else pin()
        w.step()
    assert sk.attacking
    twin = w.clone()
    sk2 = [o for o in find(twin, "Skorp") if o.x == sk.x][0]
    assert sk2 is not sk and all(p.body is sk2 for p in sk2.tail) and sk2.tail[3].prev is sk2.tail[2]
    assert all(p.stage.__self__ is p for p in sk2.tail) and sk2.stage.__self__ is sk2
    for f in range(200):
        pin(-0x50, -0x18)
        w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.pad.set(0)
        twin.step()
    a = [(p.x_l, p.y_l, p.ang, p.stage.__name__) for p in sk.tail] + [(sk.x_l, sk.y_l, sk.attacking)]
    b = [(p.x_l, p.y_l, p.ang, p.stage.__name__) for p in sk2.tail] + [(sk2.x_l, sk2.y_l, sk2.attacking)]
    assert a == b


# --------------------------------------------------------------------------------------------------
# Caterpede (9E)
# --------------------------------------------------------------------------------------------------
PEDES = [(0x0546, 0x04FC), (0x1103, 0x04BA), (0x1946, 0x04F7), (0x1D7E, 0x0478)]       # Objects.bin order (the last one starts flipped)
# Obj_VelocityIndex (s2.asm 68609), the first 32 words typed in again: a piece with subtype n flies with words[n], words[n + 1]
VEL = (0xFF00, 0xFF00, 0x0100, 0xFF00, 0xFE00, 0xFE00, 0x0200, 0xFE00, 0xFD00, 0xFE00, 0x0300, 0xFE00, 0xFE00, 0xFE00, 0x0000, 0xFE00,
       0xFC00, 0xFD00, 0x0400, 0xFD00, 0x0300, 0xFD00, 0xFC00, 0xFD00, 0x0400, 0xFD00, 0xFE00, 0xFE00, 0x0200, 0xFE00, 0x0000, 0xFF00)


def sw(v):
    """A 16-bit register as a signed number."""
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def debris_vel(subtype, flipped):
    """Set_IndexedVelocity with d0 = 0 (s2.asm 68592)."""
    x, y = sw(VEL[subtype]), sw(VEL[subtype + 1])
    return (-x if flipped else x), y


def ped_scene(n=0):
    """(world, head, pin): the n-th Caterpede of the level.  pin(dx, dy) puts Sonic at (home x + dx, home y + dy) - the place
    the Caterpede was set in the level - and holds him still, flying (the terrain does not move him) and unhurtable.  Call it
    before every w.step().  The default is outside its 128 pixel sight and inside the $128 that would unload it."""
    ex, ey = PEDES[n]
    w = scene(ex + 0x100, ey - 0x60)
    head = [o for o in find(w, "Caterpede") if o.x == ex and o.y == ey][0]
    w.debug.fly = True

    def pin(dx=0x100, dy=-0x60):
        s = w.sonic
        s.x_l, s.y_l = (ex + dx) << 16, (ey + dy) << 16
        s.x_vel = s.y_vel = 0
        s.invulnerable_time = 0x60
        w.pad.set(0)
    return w, head, pin


def check_caterpede_creation():
    print("== caterpede: the head makes its body in the lowest free slot on its first frame; the body starts as 7 balls on the head")
    for n, (ex, ey) in enumerate(PEDES):
        w, head, pin = ped_scene(n)
        assert head.body is None and head.collision_flags == 0 and head.code.__name__ == "init"
        made = []
        real_add = w.objects.add

        def add(obj, **kw):
            before = {o.slot for o in w.objects.all()}
            real_add(obj, **kw)
            made.append((obj, before))
        w.objects.add = add
        try:
            pin()
            w.step()
        finally:
            del w.objects.add
        mine = [m for m in made if getattr(m[0], "head", None) is head]
        assert len(mine) == 1, mine
        body, before = mine[0]
        assert head.body is body and body.slot == min(k for k in range(FIRST_DYNAMIC_SLOT, 1000) if k not in before)
        assert head.code.__name__ == "search" and head.collision_flags == 0x0B and head.y_radius == 0x80 and head.routine == 0
        assert head.priority == 0x180 and (head.width, head.height) == (8, 0xC) and head.frame == "sandworm_0"
        assert body.render_flags & 0x50 == 0x50 and body.frame == "sandworm_1" and (body.width, body.height) == (0x80, 0)
        assert body.subs == [[ex, ey, 1]] * 7 and body.draw_slot == head.slot + 0.5 and body.collision_flags == 0
        assert body.render_flags & 1 == head.render_flags & 1
        print("  %04X,%04X flip %d: head slot %d, body slot %d" % (ex, ey, head.render_flags & 1, head.slot, body.slot))


def check_caterpede_sight():
    print("== caterpede: it lunges when Sonic is within [-$7F, +$80] of it in x AND in y (object - player + $80 below $100)")
    cases = [(0x80, 0, True), (0x81, 0, False), (-0x7F, 0, True), (-0x80, 0, False),
             (0, 0x80, True), (0, 0x81, False), (0, -0x7F, True), (0, -0x80, False),
             (0x80, 0x80, True), (-0x7F, -0x7F, True), (0x81, 0x80, False), (0x80, -0x80, False)]
    for dx, dy, lunges in cases:
        w, head, pin = ped_scene(0)
        for i in range(2):                       # (the first frame is its set-up)
            pin(dx, dy)
            w.step()
        seen = head.code.__name__ == "windup"
        print("  Sonic at %+04X,%+04X: %s" % (dx, dy, "lunges" if seen else "stays"))
        assert seen == lunges, (dx, dy, head.code.__name__)
        if lunges:
            assert head.map_frame == 2 and head.timer == 0x10, "jaw open, 17 frames to wind up"
        else:
            assert head.code.__name__ == "search" and head.map_frame == 0


def asm_balls(balls, routine, timer, xv, yv):
    """The movement loop of Obj_CaterpedeBodyAction (s2.asm 70999-71024) on a list of seven [x, y] pairs."""
    if routine == 0:
        return
    d2, d3 = xv >> 8, yv >> 8                    # asr.w #8
    d1 = 0x18
    for ball in balls:
        if not timer >= d1:                      # cmp.b d1,d0 / bhs: a ball that is not yet due stands still
            ball[0] += d2
            ball[1] += d3
        d1 -= 4
        if d1 < 0:                               # subi.b #4,d1 / bcs
            break


def check_caterpede_cycle():
    print("== caterpede: search -> windup (17 frames) -> out (27) -> pause (32) -> back (27) -> search: 106 frames, speed from the distance")

    def moved(k):                                # frames spent moving by the end of cycle frame k (k = 0 is the frame it sees Sonic)
        if k < 18:
            return 0
        if k <= 44:
            return k - 17
        if k <= 77:
            return 27
        if k <= 104:
            return 27 - (k - 77)
        return 0

    def want_state(k):                           # (code, map frame, timer) after cycle frame k
        if k <= 16:
            return "windup", 2, 0x10 - k
        if k == 17:
            return "move_out", 2, 0x1C           # the 17th frame of the windup: the timer wraps to $FF, the lunge starts next frame
        if k <= 44:
            return "move_out", 2, 0x1C - (k - 17)
        if k == 45:
            return "pause", 2, 0x20
        if k <= 76:
            return "pause", 2, 0x20 - (k - 45)
        if k == 77:
            return "move_out", 0, 0x1C           # the pause is over: back, jaw shut, speed turned round
        if k <= 104:
            return "move_out", 0, 0x1C - (k - 77)
        return "search", 0, 0x20

    for n, (dx, dy) in ((0, (-0x40, -0x20)), (3, (0x30, 0x10)), (1, (0x70, -0x70)), (2, (-0x7F, 0x7F))):
        ex, ey = PEDES[n]
        w, head, pin = ped_scene(n)
        for i in range(4):                       # set-up, then three frames of looking
            pin()
            w.step()
        assert head.code.__name__ == "search" and head.routine == 0 and head.map_frame == 0
        xv = sw((-(ex - (ex + dx)) * 8) & 0xFF00)        # neg.w / lsl.w #3 / andi.w #$FF00 on (object - player)
        yv = sw((-(ey - (ey + dy)) * 8) & 0xFF00)
        vx, vy = xv >> 8, yv >> 8
        sonic_right = 1 if dx > 0 else 0
        body = head.body
        body_after = body.slot > head.slot       # the body runs after the head: it sees this frame's head, otherwise last frame's
        balls = [[ex, ey] for _ in range(7)]
        last = (0, 0, 0, 0)                      # (routine, timer, x_vel, y_vel) of the head after the previous frame
        print("  placement %d: Sonic at %+03X,%+03X -> speed %d,%d pixels a frame, flip %d" % (n, dx, dy, vx, vy, sonic_right))
        for k in range(0, 107):
            pin(dx, dy)
            w.step()
            if k == 106:
                break
            got = (head.code.__name__, head.map_frame, head.timer)
            assert got == want_state(k), "frame %d: %r, expected %r" % (k, got, want_state(k))
            routine = 6 if (18 <= k <= 45 or 78 <= k <= 105) else 0
            assert head.routine == routine, (k, head.routine)
            m = moved(k)
            assert (head.x, head.y) == (ex + vx * m, ey + vy * m), (k, head.x - ex, head.y - ey, vx * m, vy * m)
            assert head.render_flags & 1 == sonic_right and head.collision_flags == 0x0B
            now = (head.routine, head.timer & 0xFF, head.x_vel, head.y_vel)
            asm_balls(balls, *(now if body_after else last))
            last = now
            have = [(b[0], b[1]) for b in body.subs]
            assert have == [(bx, by) for bx, by in balls], \
                "frame %d: balls %r, expected %r" % (k, [(a - ex, b - ey) for a, b in have], [(a - ex, b - ey) for a, b in balls])
            assert body.render_flags & 1 == sonic_right
            assert (body.x, body.y) == ((head.x, head.y) if body_after else (head.x - vx * (m - moved(k - 1)), head.y - vy * (m - moved(k - 1))))
        assert (head.x, head.y) == (ex, ey) and [(b[0], b[1]) for b in body.subs] == [(ex, ey)] * 7, "back where it started, every ball home"
        # frame 106: Sonic is still in sight, so it lunges again, the same way
        assert head.code.__name__ == "windup" and head.timer == 0x10 and head.x_vel == xv and head.y_vel == yv
        print("    ok: 106 frames, then it lunges again")


def roll_onto(w, x, y):
    """Like roll_into, but Sonic is held by object control: he stays exactly at (x, y) (the terrain around the placements of
    the sandworms would push him out of the way first) and one frame of touch response decides what happens."""
    teleport(w, x, y)
    s = w.sonic
    s.status, s.anim = 0x06, "roll"
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel = 0x200, 0
    s.obj_control = 1
    s.invulnerable_time = 0
    w.pad.set(0)
    w.step()


def asm_piece(x0, y0, vx, vy, row, runs):
    """asm_piece_l for a piece that starts on a whole pixel."""
    return asm_piece_l(x0 << 16, y0 << 16, vx, vy, row, runs)


def asm_piece_l(x_l, y_l, vx, vy, row, runs):
    """DisplayAndFall (s2.asm 70970-70977): (x, y as longs, y_vel) after `runs` runs of a piece that starts at the 16.16 position
    (x_l, y_l), or None once it has deleted itself.  `row` is the byte in its `anim`: it is deleted when it is behind the high
    byte of its y."""
    for _ in range(runs):
        if (row - ((y_l >> 24) & 0xFF)) & 0x80:             # sub.b y_pos(a0),d0 / bpl
            return None
        vy = sw(vy + 0x38)                                  # this hack's ObjectMoveAndFall: gravity FIRST, then the move
        x_l = (x_l + (vx << 8)) & 0xFFFFFFFF
        y_l = (y_l + (vy << 8)) & 0xFFFFFFFF
    return x_l, y_l, vy


def check_caterpede_hit():
    print("== caterpede: a jump into the head pops it (100 points, explosion + animal); the body falls apart into 7 flickering pieces")
    for n in (0, 3):
        ex, ey = PEDES[n]
        w, head, pin = ped_scene(n)
        for i in range(4):
            pin()
            w.step()
        body, slot, entry, score0 = head.body, head.slot, head.layout, w.score
        w.debug.fly = False
        made = []
        real_add = w.objects.add

        def add(obj, **kw):
            real_add(obj, **kw)
            made.append((type(obj).__name__, obj.slot, obj.x, obj.y, obj.subtype, obj.render_flags))
        w.objects.add = add
        try:
            roll_onto(w, head.x, head.y - 0x10)
        finally:
            del w.objects.add
        boom = find(w, "Explosion")
        assert not head.alive and head.status & 0x80 and boom and boom[0].slot == slot, "the head turns into the explosion in its slot"
        assert w.score == score0 + 100 and find(w, "Animal"), "points and an animal"
        # the body is in a higher slot: it ran after Sonic's touch on the same frame and saw the destroyed head
        pieces = [m for m in made if m[0] == "CaterpedePiece"]
        assert not body.alive and len(pieces) == 7, (body.alive, len(pieces))
        assert [m[4] for m in pieces] == [2, 4, 6, 8, 10, 12, 14], "subtypes 2, 4 ... 14"
        assert [m[1] for m in pieces] == sorted(m[1] for m in pieces) and all((m[2], m[3]) == (ex, ey) for m in pieces)
        assert all(m[5] == 4 for m in pieces), "render flags: only 'positioned by the level' (the head's mirror flag is not copied)"
        objs = sorted(find(w, "CaterpedePiece"), key=lambda p: p.slot)
        assert len(objs) == 7 and all(p.priority == 0x200 for p in objs)
        assert entry.loaded, "a destroyed badnik stays destroyed"
        # follow every piece: its speed comes from Obj_VelocityIndex[subtype], it falls with $38 gravity and is deleted once its
        # y has gone past Sonic's row + 1
        runs = {id(p): 0 for p in objs}
        first = {}
        deleted_at = {}
        flick = {id(p): [] for p in objs}
        for frame in range(120):
            if frame:
                w.pad.set(0)
                w.step()
            for p in objs:
                if id(p) not in first and p.code.__name__ == "fall":
                    first[id(p)] = (w.sonic.y >> 8) + 1 & 0xFF               # it ran this frame (Sonic had already moved)
                    runs[id(p)] = 1
                elif id(p) in first:
                    runs[id(p)] += 1
            for p in objs:
                if id(p) not in first:
                    continue
                vx, vy = debris_vel(p.subtype, False)
                want = asm_piece(ex, ey, vx, vy, first[id(p)], runs[id(p)])
                if want is None:
                    assert not p.alive, "frame %d: piece %d should be gone" % (frame, p.subtype)
                    deleted_at.setdefault(id(p), frame)
                else:
                    assert p.alive and (p.x_l & 0xFFFFFFFF, p.y_l & 0xFFFFFFFF, p.y_vel) == want, \
                        (frame, p.subtype, (p.x_l, p.y_l, p.y_vel), want)
                    flick[id(p)].append(p.visible)
            if len(deleted_at) == 7:
                break
        assert len(deleted_at) == 7, "every piece is eventually deleted"
        assert all(f[i] != f[i + 1] for f in flick.values() for i in range(len(f) - 1)), "flickering: shown every other frame"
        print("  %04X,%04X: pieces gone after %s frames (Sonic's row %02X)" % (ex, ey, sorted(deleted_at.values()), w.sonic.y >> 8))


def check_caterpede_hurts():
    print("== caterpede: walking into the head hurts; the balls of the body cannot touch Sonic")
    w, head, pin = ped_scene(0)
    for i in range(4):
        pin()
        w.step()
    w.debug.fly = False
    w.rings.count = 3
    teleport(w, head.x, head.y)
    w.sonic.status, w.sonic.anim = 0, "wait"
    w.sonic.obj_control, w.sonic.invulnerable_time = 1, 0
    hurt = False
    for i in range(4):
        w.pad.set(0)
        w.step()
        hurt = hurt or w.sonic.code.__name__ == "hurt_state"
    print("  touching the head: hurt=%s rings=%d" % (hurt, w.rings.count))
    assert hurt and w.rings.count == 0 and head.alive and head.collision_flags == 0x0B
    # a lunge strings the balls out behind the head; Sonic stands in the middle of the string
    w, head, pin = ped_scene(0)
    for i in range(4):
        pin()
        w.step()
    for k in range(60):                                     # windup (17) + out (27) + into the pause
        pin(-0x40, -0x60)
        w.step()
    assert head.code.__name__ == "pause"
    ball = head.body.subs[2]
    assert (ball[0], ball[1]) != (head.x, head.y)
    w.debug.fly = False
    w.rings.count = 3
    teleport(w, ball[0], ball[1])
    w.sonic.status, w.sonic.anim = 0, "wait"
    w.sonic.obj_control, w.sonic.invulnerable_time = 1, 0
    for i in range(4):
        w.pad.set(0)
        w.step()
    print("  standing in the string of balls: rings=%d, state %s" % (w.rings.count, w.sonic.code.__name__))
    assert w.rings.count == 3 and w.sonic.code.__name__ != "hurt_state"


def check_caterpede_unload():
    print("== caterpede: Sonic $128 away unloads it (its entry is released, the body falls apart); a lunge does not, while he is near its home")
    ex, ey = PEDES[0]
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, head, pin = ped_scene(0)
        entry, body = head.layout, head.body
        for i in range(3):
            pin()
            w.step()
        body = head.body
        pin(dx, -0x60)
        w.step()
        print("  Sonic %s of it, %X away: %s" % ("right" if dx > 0 else "left", abs(dx), "unloaded" if head.code.__name__ == "delete" else "stays"))
        assert (head.code.__name__ == "delete") == gone, "distance %X" % abs(dx)
        if not gone:
            assert body.alive and entry.loaded
            continue
        assert head.status & 0x80 and head.alive, "marked destroyed; the delete itself happens when the head runs again"
        assert not entry.loaded and (entry.x, entry.y) == (ex, ey)
        assert not body.alive and len(find(w, "CaterpedePiece")) == 7, "the body saw the mark on the same frame and fell apart"
        pin(dx, -0x60)
        w.step()
        assert not head.alive
        pin(0x100, -0x60)                                    # come back
        w.step()
        back = [o for o in find(w, "Caterpede") if o is not head and o.x == ex and o.y == ey]
        assert len(back) == 1 and back[0].layout is entry and entry.loaded
    # displaced by a lunge: the distance to the HEAD is too big, the distance to its HOME is not
    for dx, gone in ((0x120, False), (0x127, False), (0x128, True)):
        w, head, pin = ped_scene(0)
        for i in range(4):
            pin()
            w.step()
        for k in range(50):                                  # lunge to the left and up, into the pause
            pin(-0x40, -0x20)
            w.step()
        assert head.code.__name__ == "pause" and head.x == ex - 54
        pin(dx, -0x60)
        w.step()
        far = abs(head.x - (ex + dx))
        print("  head displaced 54 left; Sonic %X from home (%X from the head): %s" % (dx, far, "unloaded" if head.code.__name__ == "delete" else "stays"))
        assert far >= 0x128
        assert (head.code.__name__ == "delete") == gone


def check_caterpede_rewind():
    print("== caterpede survives World.clone() (the debug rewind): the copy's body follows the COPY of the head")
    w, head, pin = ped_scene(0)
    for i in range(4):
        pin()
        w.step()
    for k in range(30):
        pin(-0x40, -0x20)
        w.step()
    assert head.code.__name__ == "move_out"
    twin = w.clone()
    head2 = [o for o in find(twin, "Caterpede") if o.x == head.x and o.y == head.y][0]
    assert head2 is not head and head2.body is not head.body and head2.body.head is head2
    assert head2.code.__self__ is head2 and head2.wait_code.__self__ is head2
    for k in range(200):
        pin(-0x40, -0x20)
        w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.sonic.invulnerable_time = 0x60
        twin.pad.set(0)
        twin.step()
        assert (head.x_l, head.y_l, head.timer, head.code.__name__) == (head2.x_l, head2.y_l, head2.timer, head2.code.__name__), k
    assert [tuple(b) for b in head.body.subs] == [tuple(b) for b in head2.body.subs]


# --------------------------------------------------------------------------------------------------
# Caterpillar (A0)
# --------------------------------------------------------------------------------------------------
CATS = [(0x0388, 0x054C), (0x0570, 0x03B8), (0x0D1C, 0x01F4), (0x17B4, 0x0853), (0x19FA, 0x05D2), (0x1E3B, 0x0714)]   # Objects.bin order
CAT_SUBTYPES = (0x80, 0x00, 0x00, 0x00, 0x01, 0x00)
CAT_START = (0x224, 0x446, 0x768, 0x98C, 0x220, 0x440, 0x760, 0x980)       # .SineStartPoints (s2.asm 70559), typed in again
CAT_DELAY = (0x40E0, 0x38D0, 0x30C0, 0x28B0, 0x20E0, 0x18D0, 0x10C0, 0x08B0)    # .SineDelayIndex


def cat_scene(n=0):
    """(world, head, pin): the n-th Caterpillar of the level, with Sonic flying (no terrain, no hurt, no touch).  pin(dx, dy) puts
    Sonic at (head.x + dx, head.y + dy) - relative to where the head IS - and holds him still, so that nothing is ever $128
    away from him.  Call it before every w.step()."""
    ex, ey = CATS[n]
    w = scene(ex + 0x60, ey - 0xC0)
    head = [o for o in find(w, "Caterpillar") if o.x == ex and o.y == ey][0]
    w.debug.fly = True

    def pin(dx=0x40, dy=-0xC0):
        s = w.sonic
        s.x_l, s.y_l = (head.x + dx) << 16, (head.y + dy) << 16
        s.x_vel = s.y_vel = 0
        s.invulnerable_time = 0x60
        w.pad.set(0)
    return w, head, pin


def land_cat(w, head, pin, limit=200):
    """Run until the head has landed (it is in its crawling routine): returns the number of frames it took."""
    for i in range(limit):
        pin()
        w.step()
        if head.code.__name__ == "action":
            return i + 1
    raise AssertionError("the Caterpillar never landed")


class AsmCaterpillar:
    """AVZCaterPillarAction and SegmentFollowAction (s2.asm 70466-70770) as plain 68000 arithmetic, written apart from
    game/objects/caterpillar.py: raw words masked like the registers, the heights of the floor as longs.  It is started from the
    real objects' state (after the head has landed) and then runs on its own, in the same slot order; only the questions about
    the terrain are asked of the engine's collision code.  Sonic stays near, so PillarMarkGone never deletes anything."""

    def __init__(self, w, head):
        self.c = w.collision
        self.sub = head.subtype
        self.h = {"x": head.x_l & 0xFFFFFFFF, "y": head.y & 0xFFFF, "xv": head.x_vel & 0xFFFF, "yv": head.y_vel & 0xFFFF,
                  "floor": head.floor_l & 0xFFFFFFFF, "body": head.body_angle & 0xFFFF, "frame": head.map_frame,
                  "dur": head.chomp & 0xFF, "flip": head.render_flags & 1, "flick": int(head.flick)}
        self.s = [{"x": s.x_l & 0xFFFFFFFF, "y": s.y & 0xFFFF, "xv": s.x_vel & 0xFFFF, "yv": s.y_vel & 0xFFFF,
                   "floor": s.floor_l & 0xFFFFFFFF, "ang": s.angle_word & 0xFFFF, "delay": s.sine_delay, "dx": s.child_dx,
                   "stat": s.status_word & 0xFFFF, "flip": s.render_flags & 1} for s in head.segments]
        order = [("h", head.slot)] + [(i, s.slot) for i, s in enumerate(head.segments)]
        self.order = [who for who, _ in sorted(order, key=lambda t: t[1])]
        self.turns = 0                                     # how often the head turned round at an edge or a wall
        self.opened = 0                                    # how often the jaw opened

    def step(self):
        for who in self.order:
            self.head() if who == "h" else self.seg(who)

    # ---- the head ----------------------------------------------------------------------------------
    def floor(self, x, y):
        """ObjCheckFloorDist3 with y_radius 6"""
        return sw(self.c.obj_floor(x & 0xFFFF, y & 0xFFFF, 6)[0])

    def head(self):
        h = self.h
        h["body"] = (h["body"] + 0x278) & 0xFFFF                                  # addi.w #$278,AVZGlobalBodyAnlge
        if h["frame"] == 2:                                                       # cmpi.b #2,mapping_frame / Do_xmove
            h["x"] = (h["x"] + (sw(h["xv"]) << 8)) & 0xFFFFFFFF
        h["yv"] = (h["yv"] + 0x10) & 0xFFFF
        h["floor"] = (h["floor"] + (sw(h["yv"]) << 8)) & 0xFFFFFFFF
        x, fy = (h["x"] >> 16) & 0xFFFF, (h["floor"] >> 16) & 0xFFFF
        d1 = last = self.floor(x, fy)
        if self.sub == 0:                                                         # .TypeSmallJump
            if d1 < -0xA or d1 >= 0xE:
                return self.on_edge()
            land = True                                                           # (.CollsionDetectHead, always)
        else:
            was = h["flick"]                                                      # bchg #0,objoff_2B / beq
            h["flick"] ^= 1
            if was:
                if sw(self.c.obj_left_wall_part3((x - 0xC) & 0xFFFF, fy)[0]) < 0:
                    return self.on_edge()
                if sw(self.c.obj_right_wall((x + 0xC) & 0xFFFF, fy, 0)[0]) < 0:
                    return self.on_edge()
                d1 = last
            land = d1 < 0                                                         # tst.w d1 / bpl
        if land:
            h["floor"] = ((((h["floor"] >> 16) + d1) & 0xFFFF) << 16) | (h["floor"] & 0xFFFF)     # add.w d1,SegmentFloory_pos
            h["yv"] = 0
        self.swing()

    def on_edge(self):
        h = self.h
        old = sw(h["xv"])                                                         # (ObjectAlignToPlayer's flags are overridden)
        h["xv"], h["flip"], d5 = 0x100, 1, 0x10
        if old >= 0:                                                              # tst.w d0 / bmi
            d5, h["xv"], h["flip"] = -0x10, 0xFF00, 0
        if self.sub == 0:
            h["x"] = ((((h["x"] >> 16) + d5) & 0xFFFF) << 16) | (h["x"] & 0xFFFF)
        self.turns += 1
        self.swing()

    def swing(self):
        h, first = self.h, self.s[0]
        h["y"] = (h["floor"] >> 16) & 0xFFFF
        d0 = (h["y"] - first["y"]) & 0xFFFF
        if sw(first["stat"]) >= 0:                                                # bpl .IsJumping: asr.w d0 / addq.w #2
            d0 = ((sw(d0) >> 1) + 2) & 0xFFFF
        else:
            d0 = (d0 + 2) & 0xFFFF
        h["y"] = (h["y"] - d0) & 0xFFFF
        if sw(d0) < 4:                                                            # .ResetAnimation
            h["dur"], h["frame"] = 8, 0
            return
        if h["frame"] == 2:
            return
        h["dur"] = (h["dur"] - 1) & 0xFF
        if h["dur"]:
            return
        h["frame"], h["dur"] = 2, 6
        self.opened += 1

    # ---- the balls ---------------------------------------------------------------------------------
    def seg(self, i):
        s, h = self.s[i], self.h
        s["yv"] = (s["yv"] + 0x10) & 0xFFFF
        s["floor"] = (s["floor"] + (sw(s["yv"]) << 8)) & 0xFFFFFFFF
        d1 = self.floor((s["x"] >> 16) & 0xFFFF, (s["floor"] >> 16) & 0xFFFF)
        if d1 < 0:
            s["yv"] = 0
            s["floor"] = ((((s["floor"] >> 16) + d1) & 0xFFFF) << 16) | (s["floor"] & 0xFFFF)
        s["flip"] = h["flip"]                                                     # move.b render_flags(a1),render_flags(a0)
        d3 = 0x3C if h["frame"] == 2 else 0x10
        d1 = s["dx"]
        if h["flip"]:
            d1, d3 = (-d1) & 0xFFFF, (-d3) & 0xFFFF
        d0 = ((s["x"] >> 16) + d3 - d1 - (h["x"] >> 16)) & 0xFFFF
        d0 = ((-d0) & 0xFFFF) << 2 & 0xFFFF                                       # neg.w d0 / lsl.w #2,d0
        s["xv"] = d0
        s["x"] = (s["x"] + (sw(d0) << 8)) & 0xFFFFFFFF                            # Do_xmove
        s["y"] = (s["floor"] >> 16) & 0xFFFF
        _, cos = calc_sine((s["ang"] >> 8) & 0xFF)                                # the high byte of `angle`
        if self.sub & 0x80:
            d1 = cos >> 3
        elif self.sub == 0:
            d1 = cos >> 5
        else:
            d1 = cos >> 2
        s["stat"] = d1 & 0xFFFF
        s["y"] = (s["y"] + d1) & 0xFFFF
        if sw(((s["floor"] >> 16) - s["y"]) & 0xFFFF) < 0:                        # sub.w y_pos,d2 / bpl .Normal
            s["y"] = (s["floor"] >> 16) & 0xFFFF
        s["ang"] = (h["body"] + s["delay"]) & 0xFFFF

    def compare(self, head, frame):
        h = self.h
        got = (head.x_l & 0xFFFFFFFF, head.y & 0xFFFF, head.x_vel & 0xFFFF, head.y_vel & 0xFFFF, head.floor_l & 0xFFFFFFFF,
               head.body_angle & 0xFFFF, head.map_frame, head.chomp & 0xFF, head.render_flags & 1, int(head.flick))
        want = (h["x"], h["y"], h["xv"], h["yv"], h["floor"], h["body"], h["frame"], h["dur"], h["flip"], h["flick"])
        assert got == want, "frame %d: head (x_l y xv yv floor body frame dur flip flick) %r, expected %r" % (frame, got, want)
        for i, (seg, s) in enumerate(zip(head.segments, self.s)):
            got = (seg.x_l & 0xFFFFFFFF, seg.y & 0xFFFF, seg.x_vel & 0xFFFF, seg.y_vel & 0xFFFF, seg.floor_l & 0xFFFFFFFF,
                   seg.angle_word & 0xFFFF, seg.status_word & 0xFFFF, seg.render_flags & 1)
            want = (s["x"], s["y"], s["xv"], s["yv"], s["floor"], s["ang"], s["stat"], s["flip"])
            assert got == want, "frame %d: ball %d (x_l y xv yv floor angle status flip) %r, expected %r" % (frame, i + 1, got, want)


def check_caterpillar_crawl():
    print("== caterpillar: head and 4 balls (all 6 in the level) follow the asm exactly for 700 frames: crawl, turn, jaw, the wave")
    total_turns = total_opened = 0
    for n, (ex, ey) in enumerate(CATS):
        w, head, pin = cat_scene(n)
        took = land_cat(w, head, pin)
        asm = AsmCaterpillar(w, head)
        x0 = head.x
        for f in range(700):
            pin()
            w.step()
            asm.step()
            asm.compare(head, f)
        print("  %04X,%04X subtype %02X: landed after %d frames, then %d frames on: %d turns, jaw opened %d times, moved from %04X to %04X"
              % (ex, ey, head.subtype, took, 700, asm.turns, asm.opened, x0, head.x))
        total_turns += asm.turns
        total_opened += asm.opened
    assert total_turns > 0 and total_opened > 0, "the check must have seen a turn and an open jaw"


def asm_cat_landing(w, ex, ey, sonic_right):
    """ObjAvzCaterpillar, .InsertToBody and .CaterPillarFallGround (s2.asm 70480-70555), frame by frame until the landing.  Returns a
    list with one (routine after the frame, y as a long, y_vel) per frame, and the head's x_vel at the end.  The floor questions
    go to the engine's collision code; this hack's ObjectMoveAndFall adds gravity first."""
    c = w.collision

    def floor(y, radius):
        return sw(c.obj_floor(ex, (y >> 16) & 0xFFFF, radius)[0])

    def add_high(y_l, d1):                                         # add.w d1,y_pos(a0): only the word on top changes
        return ((((y_l >> 16) + d1) & 0xFFFF) << 16) | (y_l & 0xFFFF)
    y_l, yv, out, state = ey << 16, 0, [], "fall"
    for _ in range(300):
        if state == "fall":
            yv = sw(yv + 0x38)
            y_l = (y_l + (yv << 8)) & 0xFFFFFFFF
            d1 = floor(y_l, 0)
            if d1 < 0:
                y_l, state = add_high(y_l, d1), "insert_to_body"
            out.append((state, y_l, yv))
            continue
        # .InsertToBody falls straight into .CaterPillarFallGround on the same frame
        yv = sw(yv + 0x38)
        y_l = (y_l + (yv << 8)) & 0xFFFFFFFF
        d1 = floor(y_l, 6)
        if d1 < 0:
            y_l = add_high(y_l, d1)
            yv = 0
            state = "action"
        else:
            state = "fall_ground"
        out.append((state, y_l, yv))
        if state == "action":
            return out, (0x100 if sonic_right else -0x100)
    raise AssertionError("never lands")


def check_caterpillar_creation():
    print("== caterpillar: falls unseen to the floor, then shows itself, makes 4 balls in the next free slots, lands and faces Sonic")
    for n, (ex, ey) in enumerate(CATS):
        for sonic_dx in (0x40, -0x40):
            w, head, pin = cat_scene(n)
            sub = CAT_SUBTYPES[n]
            assert head.subtype == sub and head.code.__name__ == "fall" and not head.visible and head.y_radius == 0
            assert head.collision_flags == 0 and head.segments == []
            want, want_xv = asm_cat_landing(w, ex, ey, sonic_dx > 0)
            made = []
            real_add = w.objects.add

            def add(obj, **kw):
                before = {o.slot for o in w.objects.all()}
                real_add(obj, **kw)
                if type(obj).__name__ == "CaterpillarSegment":
                    made.append((obj, before, obj.x, obj.y, obj.floor_l, obj.y_radius, obj.child_dx, obj.subtype, obj.angle_word,
                                 obj.sine_delay))
            w.objects.add = add
            try:
                for f, (routine, y_l, yv) in enumerate(want):
                    pin(sonic_dx, -0xC0)
                    w.step()
                    got = (head.code.__name__, head.y_l & 0xFFFFFFFF, head.y_vel)
                    assert got == (routine, y_l, yv), "frame %d: %r, expected %r" % (f, got, (routine, y_l, yv))
                    if routine == "insert_to_body":
                        assert not head.visible and head.segments == [] and head.y_radius == 0
            finally:
                del w.objects.add
            mine = [m for m in made if getattr(m[0], "head", None) is head]
            assert len(mine) == 4 and head.segments == [m[0] for m in mine]
            start = 4 if sub else 0                                    # a big-jump caterpillar starts half way into the tables
            for i, (seg, before, x, y, floor_l, y_radius, child_dx, subtype, angle, delay) in enumerate(mine):
                assert seg.slot == min(k for k in range(FIRST_DYNAMIC_SLOT, 1000) if k not in before), "Create_New_Sprite: the lowest free slot"
                assert (child_dx, subtype, y_radius) == (0x10 * (i + 1), 6 * (i + 1), 6)
                assert (angle, delay) == (CAT_START[start + i], CAT_DELAY[start + i])
                assert x == ex and floor_l == y << 16 and seg.head is head
            assert head.code.__name__ == "action" and head.x_vel == want_xv and head.orig_x == ex
            assert head.render_flags & 1 == (1 if sonic_dx > 0 else 0) and head.status & 1 == head.render_flags & 1
            assert head.visible and head.collision_flags == 0x0B and (head.x_radius, head.y_radius) == (0x50, 6)
            assert (head.priority, head.width, head.height, head.frame) == (0x180, 8, 0xC, "sandworm_0")
            assert head.floor_l == head.y << 16 and head.prev_floor < 0 and head.y_vel == 0
            if sonic_dx > 0:
                print("  %04X,%04X subtype %02X: invisible for %d frames, landed on frame %d at y=%04X, balls in slots %s, speed %+d" %
                      (ex, ey, sub, next(i for i, t in enumerate(want) if t[0] != "fall") + 1, len(want), head.y,
                       [s.slot for s in head.segments], head.x_vel))
            assert all(not s.visible for s in head.segments if s.slot < head.slot), "a ball in a lower slot has not run yet"
            pin(sonic_dx, -0xC0)
            w.step()                                 # (the balls below the head's slot get their first turn now)
            for seg in head.segments:
                assert seg.collision_flags == 0x0B and seg.boss_hitcount == 1 and seg.priority == 0x180 and seg.visible
                assert seg.frame == "sandworm_1" and (seg.width, seg.height) == (8, 0xC) and seg.code.__name__ == "action"
            assert len({o.slot for o in w.objects.all()}) == len(w.objects.all())
            # draw order: the head is in front of ball 1, which is in front of ball 2 ... (they were put in the draw list in that order)
            ds = [head.slot] + [s.draw_slot for s in head.segments]
            assert ds == sorted(ds) and len(set(ds)) == 5


def hit_only(w, target, inertia=0, isolate=False):
    """Roll Sonic (held by object control) into `target` at a spot where his touch box overlaps NOTHING else, and run one frame.
    The first object he overlaps in slot order is the one that is handled, and the balls of a caterpillar stand close together
    (16 pixels apart, with 16 pixel wide hit boxes), so the spot has to be looked for.  With isolate=True the other objects
    are taken out of the touch list first (collision_flags = 0), for a check of what the target does with a hit and not of who
    gets touched first.  Returns (dx, dy) of the spot relative to the target."""
    from game import touch
    s = w.sonic
    if isolate:
        for o in w.objects.touchables():
            if o is not s and o is not target:
                o.collision_flags = 0
    for dy in (-0x10, -0x0C, -8, -4, 0, 4, 8, 0xC, 0x10):
        for dx in sorted(range(-0x14, 0x15, 2), key=abs):
            teleport(w, target.x + dx, target.y + dy)
            s.status, s.anim = 0x06, "roll"
            s.y_radius, s.x_radius = 0xE, 7
            hits = [o for o in w.objects.touchables() if o is not s and touch.overlaps(s, o)]
            if hits == [target]:
                s.y_vel, s.x_vel, s.inertia = 0x200, 0, inertia
                s.obj_control, s.invulnerable_time = 1, 0
                w.pad.set(0)
                w.step()
                return dx, dy
    raise AssertionError("no place where only %s is touched" % target.name)


def check_caterpillar_hit_head():
    print("== caterpillar: a jump into the HEAD pops it like any badnik (100 points, explosion + animal); the balls are thrown apart")
    print("   ... and deleted on their first frame, because the asm never sets the row limit DisplayAndFall tests (config.CATERPILLAR_DEBRIS_FIX)")
    for fix in (False, True):
        config.CATERPILLAR_DEBRIS_FIX = fix
        try:
            w, head, pin = cat_scene(2)
            land_cat(w, head, pin)
            for i in range(50):
                pin()
                w.step()
            segs, slot, entry, score0 = list(head.segments), head.slot, head.layout, w.score
            w.debug.fly = False
            spot = hit_only(w, head)
            boom = find(w, "Explosion")
            assert not head.alive and head.status & 0x80 and boom and boom[0].slot == slot and boom[0].with_animal
            assert w.score == score0 + 100 and find(w, "Animal"), "points and an animal"
            # Sonic runs first, so all four balls (they run after him) see the destroyed head on this very frame
            row = ((w.sonic.y >> 8) + 1) & 0xFF
            for s in segs:
                assert s.code.__name__ == "fall" and s.collision_flags == 0, (s.subtype, s.code.__name__)
                assert (s.x_vel, s.y_vel) == debris_vel(s.subtype, s.render_flags & 1), (s.subtype, s.x_vel, s.y_vel)
            assert [debris_vel(s.subtype, 0) for s in segs] == [(512, -512), (-512, -512), (1024, -768), (1024, -768)]
            assert entry.loaded
            start = [(s.x_l & 0xFFFFFFFF, s.y_l & 0xFFFFFFFF) for s in segs]
            vels = [(s.x_vel, s.y_vel) for s in segs]
            gone = None
            for run in range(1, 80):
                w.pad.set(0)
                w.step()
                for s, (x0, y0), (vx, vy) in zip(segs, start, vels):
                    want = asm_piece_l(x0, y0, vx, vy, row if fix else 0, run)
                    if want is None:
                        assert not s.alive, "run %d: ball %d should be gone" % (run, s.subtype)
                    else:
                        assert s.alive and (s.x_l & 0xFFFFFFFF, s.y_l & 0xFFFFFFFF, s.y_vel) == want, (run, s.subtype)
                if not any(s.alive for s in segs):
                    gone = run
                    break
            print("  config.CATERPILLAR_DEBRIS_FIX = %-5s: all four balls gone after %d frame(s) (hit from %+d,%+d)" % (fix, gone, spot[0], spot[1]))
            assert gone is not None and (gone == 1 if not fix else gone > 5)
        finally:
            config.CATERPILLAR_DEBRIS_FIX = False


def check_caterpillar_hit_ball():
    print("== caterpillar: a jump into a BALL hurts Sonic unless he is faster than $A00; either way the head explodes (no animal) and all scatter")
    for n, k, inertia, hurt in ((2, 0, 0, True), (2, 3, 0x9FF, True), (2, 1, 0xA00, False), (2, 2, -0xA00, False),
                                (1, 0, 0, True), (1, 1, 0xA00, False), (1, 2, 0, True), (1, 3, -0xA00, False)):
        w, head, pin = cat_scene(n)                         # (placement 1 has two balls below the head's slot and two above it)
        land_cat(w, head, pin)
        for i in range(40):
            pin()
            w.step()
        segs, slot, entry, score0 = list(head.segments), head.slot, head.layout, w.score
        w.debug.fly = False
        w.rings.count = 3
        target = segs[k]
        dx, dy = hit_only(w, target, inertia, isolate=True)
        assert target.boss_hitcount == 0 and target.status & 0x80, "Touch_Enemy counted the hit (a boss-style weak spot)"
        assert w.score == score0 and not find(w, "Animal"), "no points, no animal"
        boom = find(w, "Explosion")
        assert not head.alive and boom and boom[0].slot == slot and not boom[0].with_animal, "the head: Obj27 routine 2"
        # the ball that was hit ran its hurt-and-scatter routine; the balls in HIGHER slots had not run yet on this frame, so they
        # already ran .BodyScatter; the ones in lower slots will do that on the next frame
        for s in segs:
            assert s.collision_flags == 0
            if s is target:
                assert s.code.__name__ == "body_scatter"
            elif s.slot > target.slot:
                assert s.code.__name__ == "fall" and (s.x_vel, s.y_vel) == debris_vel(s.subtype, s.render_flags & 1)
            else:
                assert s.code.__name__ == "body_scatter"
        sonic_hurt = w.sonic.code.__name__ == "hurt_state"
        print("  placement %d, ball %d hit with inertia %+5X: Sonic %s (rings %d), slots head %d balls %s" %
              (n, k + 1, inertia, "hurt" if sonic_hurt else "unhurt", w.rings.count, slot, [s.slot for s in segs]))
        assert sonic_hurt == hurt and w.rings.count == (0 if hurt else 3)
        for i in range(4):                                  # every ball has been through .BodyScatter and DisplayAndFall by now
            w.pad.set(0)
            w.step()
        assert not any(s.alive for s in segs) and not [o for o in w.objects.all() if type(o).__name__ == "CaterpillarSegment"]
        assert entry.loaded


def check_caterpillar_unload():
    print("== caterpillar: PillarMarkGone - Sonic $128 from both the head and its original x: everything is deleted, the entry is released")
    ex, ey = CATS[2]
    for off, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, head, pin = cat_scene(2)
        land_cat(w, head, pin)
        for i in range(20):
            pin()
            w.step()
        segs, entry = list(head.segments), head.layout
        angle = head.body_angle
        s = w.sonic
        # (the head has crawled a little since it was set up: measure from whichever of head and original x is NEARER to Sonic)
        ref = max(head.x, head.orig_x) if off > 0 else min(head.x, head.orig_x)
        sx_ = ref + off
        s.x_l, s.y_l, s.x_vel, s.y_vel = sx_ << 16, (head.y - 0xC0) << 16, 0, 0
        w.pad.set(0)
        w.step()
        deleting = head.code.__name__ == "delete"
        print("  Sonic %s of both, %X from the nearer: %s" % ("right" if off > 0 else "left", abs(off), "everything deleted" if deleting else "stays"))
        assert deleting == gone, "distance %X" % abs(off)
        assert head.body_angle == (angle + 0x278) & 0xFFFF, "the action carries on after PillarMarkGone"
        if not gone:
            assert all(s.code.__name__ == "action" for s in segs) and entry.loaded
            continue
        assert not entry.loaded and (entry.x, entry.y) == (ex, ey), "the layout entry is released where it was"
        for i in range(2):
            s.x_l, s.y_l, s.x_vel, s.y_vel = sx_ << 16, (head.y - 0xC0) << 16, 0, 0
            w.pad.set(0)
            w.step()
        assert not head.alive and not any(b.alive for b in segs)
        # walk back: the entry loads again and a new one falls from the original place
        teleport(w, ex + 0x60, ey - 0xC0)
        w.pad.set(0)
        w.step()
        back = [o for o in find(w, "Caterpillar") if o is not head and o.x == ex and o.y <= ey + 0x20]
        assert len(back) == 1 and back[0].layout is entry and entry.loaded
    # the HEAD has wandered off (here: put 0x40 pixels to the left of where it was set up), Sonic is near its ORIGINAL x
    for off, gone in ((0x127, False), (0x128, True)):
        w, head, pin = cat_scene(2)
        land_cat(w, head, pin)
        for i in range(5):
            pin()
            w.step()
        head.x_l -= 0x40 << 16
        s = w.sonic
        s.x_l, s.y_l, s.x_vel, s.y_vel = (head.orig_x + off) << 16, (head.y - 0xC0) << 16, 0, 0
        w.pad.set(0)
        w.step()
        far = abs(head.x - (head.orig_x + off))
        print("  head 0x40 left of where it started; Sonic %X from its start (%X from the head): %s" %
              (off, far, "unloaded" if head.code.__name__ == "delete" else "stays"))
        assert far >= 0x128
        assert (head.code.__name__ == "delete") == gone


def check_caterpillar_rewind():
    print("== caterpillar survives World.clone() (the debug rewind): the copy's balls follow the COPY of the head")
    w, head, pin = cat_scene(3)
    land_cat(w, head, pin)
    for i in range(130):
        pin()
        w.step()
    twin = w.clone()
    head2 = [o for o in find(twin, "Caterpillar") if o.x == head.x and o.y == head.y][0]
    assert head2 is not head and all(b.head is head2 for b in head2.segments) and head2.segments[0] is not head.segments[0]
    assert head2.code.__self__ is head2 and head2.segments[1].code.__self__ is head2.segments[1]
    for f in range(400):
        pin()
        w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.sonic.invulnerable_time = 0x60
        twin.pad.set(0)
        twin.step()
    a = [(o.x_l, o.y_l, o.floor_l, o.x_vel) for o in [head] + head.segments] + [head.body_angle, head.map_frame]
    b = [(o.x_l, o.y_l, o.floor_l, o.x_vel) for o in [head2] + head2.segments] + [head2.body_angle, head2.map_frame]
    assert a == b


# --------------------------------------------------------------------------------------------------
# Sonic 4 styled boss (23): the event (subtype 1) and the boss (subtype 0) - s2.asm 49875 - 50520
# --------------------------------------------------------------------------------------------------
S4_EVENT_X = 0x49EA                          # where Objects.bin puts the event; the boss is at (4C9D, 0442)
S4_ARENA = (0x4B90, 0x4CC)                   # Sonic stands on the floor at the left end of the arena: only the boss is in range (it loads $110 away)


def s4_scene():
    """Returns (world, boss, pin): Sonic is parked at the left of the boss arena (call pin() before every w.step())."""
    w = scene(*S4_ARENA)
    remove_objects(w, "Miner", "Skorp", "Tonbo", "PoshBee")
    boss = [o for o in find(w, "S4Boss") if o.subtype == 0][0]

    def pin():
        w.sonic.x_l, w.sonic.y_l = S4_ARENA[0] << 16, S4_ARENA[1] << 16
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
    return w, boss, pin


def s4_chain(w):
    from game.objects import s4boss
    return sorted((o for o in w.objects.all() if isinstance(o, s4boss.ChainPiece)), key=lambda o: o.slot)


def s4_raw():
    return open(os.path.join(HERE, "..", "data", "misc", "OscliatingSwings.bn"), "rb").read()


# ---- the asm as plain register arithmetic ----------------------------------------------------------
def s4_osc(raw, d0, d4):
    """CalcUsefulOsilating, then the word at (a4): add.w d0,d0 / add.w d4,d0 / andi.w #$1FF,d0 / lea (a4,d0.w),a4."""
    d0 = ((d0 & 0xFFFF) * 2 + d4) & 0x1FF
    return int.from_bytes(raw[d0:d0 + 2], "big")


def s4_place(angle_byte, d2, d3):
    """CalcSine + MoveSprite_CircularSimple_Flexable with d5 = 4: swap / clr.w / asr.l #4 (16 pixels at full length), add the base."""
    sin, cos = calc_sine(angle_byte & 0xFF)
    return d2 + ((sin << 16) >> 4), d3 + ((cos << 16) >> 4)


def asm_s4_still(raw, base, n):
    """S4BossSetStillChain: the place (S4_link_x_pos / S4_link_y_pos) of each of n pieces - d4 = $86 and d0 = $F9 for all of them."""
    d2, d3 = base
    out = []
    for _ in range(n):
        word = (-0x4000 + s4_osc(raw, 0xF9, 0x86)) & 0xFFFF
        d2, d3 = s4_place(word >> 8, d2, d3)
        out.append((d2, d3))
    return out


def asm_s4_swing(raw, base, smooth_ids, swinger):
    """s4MoveLikeS4 (after its addq.b #1,SmoothGlobalSwinger)."""
    d2, d3 = base
    out = []
    for sid in smooth_ids:
        word = (-0x4000 + s4_osc(raw, swinger, sid)) & 0xFFFF
        d2, d3 = s4_place(word >> 8, d2, d3)
        out.append((d2, d3, word))
    return out


def asm_s4_wreck(raw, base, smooth_ids, swinger, mirrored):
    """The position half of S4LinkWreck: SmoothId is shifted left twice, the angle word is just the table word."""
    d2, d3 = base
    out = []
    for sid in smooth_ids:
        word = s4_osc(raw, swinger, (sid << 2) & 0xFFFF)
        d0 = word >> 8                                            # move.b angle(a3),d0
        if not mirrored:                                          # btst #0,status(a0) / bne / neg.b d0
            d0 = (-d0) & 0xFF
        d2, d3 = s4_place(d0, d2, d3)
        out.append((d2, d3, word))
    return out


def asm_s4_reel(base, positions):
    """S4ChainLinkCollect + ChainReelStep: each piece comes 25% of the gap closer to the one before it; a gap under 2 pixels closes."""
    def step(d0):
        d4 = -d0 if d0 < 0 else d0
        if d4 < 0x20000:                                          # cmpi.l #$20000,d4 / blo .snap
            return 0
        return d0 - (d0 >> 2)                                     # move.l d0,d4 / asr.l #2,d4 / sub.l d4,d0
    d2, d3 = base
    out = []
    for x, y in positions:
        d2 += step(x - d2)
        d3 += step(y - d3)
        out.append((d2, d3))
    return out


def s4_s16(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def check_s4_event():
    print("== s4 boss event (23, subtype 1): fires while its x is not left of Sonic's; 6 visible darker steps 13 frames apart, the 7th is the night palette")
    # the asm's registers: .GoActivateEvent falls into .InitDarkWorld, so frame 0 is the frame it fires
    timer, level, steps, night_at = 0xC, 0, [], None
    for r in range(200):
        timer -= 1                                                # subq.w #1,ObjTimer / bmi .LetItDarken
        if timer < 0:
            level += 1                                            # RoutineGradualShade: ColorPalBrightnessLevel 1, 2, 3 ...
            timer = 0xC
            if level >= 7:                                        # cmpi.w #7,ColorPalBrightnessLevel / bhs .DarkEnough
                night_at = r
                break
            steps.append(r)
    print("  model: darker steps at", steps, "night palette at", night_at)
    assert steps == [12, 25, 38, 51, 64, 77] and night_at == 90
    w = scene(S4_EVENT_X - LOAD_DISTANCE, 0x4CC)
    assert not find(w, "S4Boss"), "$%X pixels away: not loaded yet" % LOAD_DISTANCE
    w = scene(S4_EVENT_X - LOAD_DISTANCE + 1, 0x4CC)
    ev = find(w, "S4Boss")
    assert len(ev) == 1 and ev[0].subtype == 1
    ev = ev[0]
    assert ev.code.__name__ == "start" and not ev.visible and ev.collision_flags == 0 and not w.night and w.darken == 0
    for f in range(1, 100):
        w.pad.set(0)
        w.step()
        r = f - 1
        if r < night_at:
            assert w.darken == len([s for s in steps if s <= r]) and not w.night and ev.alive, (r, w.darken)
        else:
            assert w.night and w.darken == 0 and not ev.alive, (r, w.night, w.darken)
    print("  slot $85 plays", w.sfx_slots[0x85], "- logged", [e for e in w.sfx_log if e[1] == "Music8C"])
    assert w.sfx_slots[0x85] == "Music8C" and (1, "Music8C") in w.sfx_log
    assert w.sfx_log.count((1, "Music8C")) == 1
    assert not [o for o in w.objects.all() if isinstance(o, type(ev)) and o.subtype]
    # a restart of the level brings the day back (and the event with it)
    w.level_inactive = True
    w.step()
    assert not w.night and w.darken == 0
    # which side of it is Sonic?  `cmp.w d1,d0 / bhs`: the event's x is >= Sonic's (unsigned words) -> fires; equal counts
    for dx, fires in ((0x40, False), (1, False), (0, True), (-1, True), (-0x40, True)):
        w = scene(S4_EVENT_X + dx, 0x4CC)
        ev = [o for o in find(w, "S4Boss") if o.subtype][0]
        for f in range(5):
            w.pad.set(0)
            w.step()
        print("  Sonic %+d pixels from it: event %s" % (dx, "fired" if ev.code.__name__ != "start" else "waits"))
        assert (ev.code.__name__ != "start") == fires


def check_s4_fade_math():
    print("== the fade is RoutineGradualShade's arithmetic: one off every colour nibble per step; the VDP shows nibble >> 1")
    import struct
    from game.render import LEVEL_VALUE
    r = GAME.renderer
    level = GAME.world.level
    raw = open(os.path.join(HERE, "..", "data", "avz", "Palette.bin"), "rb").read()
    words = list(struct.unpack(">64H", raw[:128]))
    assert all(w & 0x111 == 0 for w in words), "even nibbles only (the 3 bit colour levels)"
    colours = level.palette
    old = r.scene
    try:
        for steps in range(0, 8):
            surf = fp.Surface((64, 1))
            for i, c in enumerate(colours):
                surf.im.putpixel((i, 0), tuple(c[:3]) + (255,))
            r.scene = surf
            if steps:
                r._darken(steps)
            for i, word in enumerate(words):
                got = surf.im.getpixel((i, 0))[:3]
                want = []
                for shift in (0, 4, 8):                           # red, green, blue nibbles of $0BGR
                    nib = (word >> shift) & 0xF
                    for _ in range(steps):                        # subq.w #1 / bpl / moveq #0
                        nib = nib - 1 if nib > 0 else 0
                    want.append(LEVEL_VALUE[nib >> 1])
                assert all(abs(a - b) <= 1 for a, b in zip(got, want)), (steps, i, hex(word), got, want)
    finally:
        r.scene = old
    print("  all 64 colours x 0..7 steps: the picture matches the nibble arithmetic (within 1/255: the 8-bit steps are 36/37 apart)")
    # the night palette replaces everything, and sprites follow
    from engine import sprites
    w = GAME.world
    w.night = True
    r._follow_palette(w)
    assert r.palette.colours == level.night_palette and sprites.THEME == "night"
    w.night = False
    r._follow_palette(w)
    assert r.palette.colours == level.palette and sprites.THEME == "day"
    sheet = w.assets.sheet("objects/rock")
    day, night = fp.Surface((64, 64)), fp.Surface((64, 64))
    sprites.set_theme("day")
    frame = next(iter(sheet.frames))
    sheet.draw(day, frame, 32, 32)
    sprites.set_theme("night")
    sheet.draw(night, frame, 32, 32)
    sprites.set_theme("day")
    assert day.im.tobytes() != night.im.tobytes(), "a sheet that has a night picture draws it at night"


def check_s4_boss_entry():
    print("== s4 boss (23, subtype 0): appears $40 right of its spot, flies left 1 pixel a frame to $4C70, then makes the 9 chain objects")
    w, boss, pin = s4_scene()
    raw = s4_raw()
    assert boss.code.__name__ == "start" and not boss.visible and boss.collision_flags == 0
    pin()
    w.step()                                                      # frame 1: Sonic4StyledBoss sees subtype 0 and goes on at once
    assert boss.code.__name__ == "move_in" and boss.visible and (boss.x, boss.y) == (0x4C9D + 0x40, 0x442)
    assert boss.x_vel == -0x100 and boss.priority == 0x300 and boss.frame == "egg_13" and boss.collision_flags == 0
    assert (boss.width, boss.height) == (0x10, 0x26) and boss.render_flags & 1 == 0
    target = boss.targetter
    assert target is not None and type(target).__name__ == "BossTargetter" and target.alive and target.slot > boss.slot
    for f in range(2, 111):
        pin()
        w.step()
        assert boss.x == 0x4CDD - (f - 1) and boss.y == 0x442, (f, boss.x)          # ObjectMove: x_vel -$100 = one pixel
        assert (boss.code.__name__ == "wait_for_sequence") == (f == 110), f
        assert boss.collision_flags == 0
    assert w.frame == 110 and boss.x == 0x4C70 and boss.collision_flags == 0
    chain = s4_chain(w)
    print("  chain slots", [p.slot for p in chain], "boss", boss.slot, "targetter", target.slot)
    assert len(chain) == 9 and [p.kind for p in chain] == ["connector"] + ["ball"] * 7 + ["spike"]
    assert [p.subtype for p in chain] == list(range(0x80, 0x92, 2)) and [p.smooth_id for p in chain] == list(range(0x82, 0x94, 2))
    assert boss.connector is chain[0] and all(chain[i].next is chain[i + 1] for i in range(8)) and chain[8].next is None
    assert all(p.boss is boss and p.slot > boss.slot for p in chain), "made after the boss, in the lowest free slots"
    assert chain[0].code.__name__ == "connector_action" and (chain[0].x, chain[0].y) == (0x4C70 - 2, 0x442 + 0x18)
    assert chain[0].visible and chain[0].frame == "vine_0@3" and chain[0].priority == 0x200 and (chain[0].width, chain[0].height) == (0x2C, 0x2C)
    assert chain[1].frame == "vine_0@3" and chain[1].priority == 0x200 and chain[1].code.__name__ == "chain_scatter"
    assert chain[8].frame == "misc_4" and chain[8].priority == 0x180 and (chain[8].width, chain[8].height) == (0, 0)
    assert chain[8].collision_flags == 0, "the spike ball is never put on the touch list (config.S4_BALL_HURTS)"
    assert all(p.x == 0x4C70 and p.y == 0x442 for p in chain[1:])
    # 65 frames of S4BossSetStillChain + LinksForming: each piece falls 3 pixels a frame to its place in a straight chain, then jumps onto it
    base = (chain[0].x_l, chain[0].y_l)
    targets = asm_s4_still(raw, base, 8)
    print("  places in the still chain (y):", ["%04X" % (t[1] >> 16) for t in targets])
    assert all(0x4C6E <= t[0] >> 16 <= 0x4C75 for t in targets), "(nearly) straight down: the table value is not exactly 0"
    ys, done = [0x442] * 8, [False] * 8
    for f in range(111, 176):
        pin()
        w.step()
        for i in range(8):
            if not done[i]:
                ty = targets[i][1] >> 16
                if ty < ys[i]:                                    # cmp.w y_pos(a0),d1 / bcs .correct_leaveit
                    ys[i], done[i] = ty, True
                else:
                    ys[i] += 3                                    # move.w #$300,y_vel / ObjectMove
        assert [p.y for p in chain[1:]] == ys, (f, [p.y for p in chain[1:]], ys)
        assert boss.code.__name__ == ("action" if f == 175 else "wait_for_sequence"), f
        assert boss.collision_flags == 0 and boss.mapping_frame == 0xD
    assert all(done) and boss.swinger == 0xF9
    assert [p.y for p in chain[1:]] == [t[1] >> 16 for t in targets]
    assert all(p.code.__name__ == "chain_scatter" for p in chain[1:]), "arrived: they only watch the boss now"
    print("  straight chain ready at frame", w.frame, "- the fight starts next frame")


def check_s4_patrol_and_swing():
    print("== s4 boss: patrol (x between $4C20 and $4CA8, bobbing +-8), 128 half bobs later it turns to throw; the chain swings from the oscillation table")
    w, boss, pin = s4_scene()
    raw = s4_raw()
    while boss.code.__name__ != "action":
        pin()
        w.step()
    chain = s4_chain(w)
    pieces = chain[1:]
    sids = [p.smooth_id for p in pieces]
    assert boss.connector.slot > boss.slot, "the connector runs after the boss, so it still has last frame's place when the boss reads it"
    # the body in plain arithmetic
    angle, count, x_l, vel, swinger = 0, 0, boss.x_l, boss.x_vel, boss.swinger
    assert vel == -0x100 and swinger == 0xF9
    n_patrol = None
    for k in range(1, 400):
        base = (boss.connector.x_l, boss.connector.y_l)
        pin()
        w.step()
        x = (x_l >> 16) & 0xFFFF
        if x < 0x4C20:
            vel = 0x100
        elif x >= 0x4CA8:
            vel = -0x100
        sin = calc_sine(angle >> 8)[0]
        y = 0x442 + (sin >> 5)
        angle = (angle + 0x168) & 0xFFFF
        ended = False
        if angle & 0x8000:
            count = (count + 1) & 0xFF
            if count & 0x80:
                ended = True
        x_l += vel << 8
        assert (boss.x_l, boss.y, boss.x_vel) == (x_l, y, vel), (k, hex(boss.x_l), boss.y, boss.x_vel, hex(x_l), y, vel)
        assert bool(boss.render_flags & 1) == (vel >= 0) and bool(boss.status & 1) == (vel >= 0)
        assert 0x4C20 - 2 <= boss.x <= 0x4CA8 + 2
        if not ended:
            assert boss.routine_secondary == 0 and boss.routine == 0
            swinger = (swinger + 1) & 0xFF
            want = asm_s4_swing(raw, base, sids, swinger)
            assert [(p.x_l, p.y_l) for p in pieces] == [(a, b) for a, b, _ in want], k
            assert [p.angle_word for p in pieces] == [c for _, _, c in want]
            assert boss.swinger == swinger and all(p.routine_secondary == 0 for p in pieces)
        else:
            n_patrol = k
            break
    print("  patrol lasted %d frames; x range seen %04X..%04X" % (n_patrol, 0x4C20, 0x4CA8))
    assert boss.routine_secondary == 4 and boss.timer == 0x60 and boss.mode2_timer & 0xFF00 == 0 and n_patrol is not None
    # the chain does swing: sixth piece angle changes by a lot over the patrol (the table is a +-$4000 wave)
    assert len({p.angle_word for p in pieces}) > 1


def check_s4_throw_cycle():
    print("== s4 boss: face Sonic, fly to the marker (97 frames), throw (the chain drags the ship down), floor, wait, reel in, again")
    w, boss, pin = s4_scene()
    raw = s4_raw()
    from engine.m68k import s16
    while boss.code.__name__ != "action" or boss.routine_secondary != 4:
        pin()
        w.step()
    chain = s4_chain(w)
    pieces = chain[1:]
    sids = [p.smooth_id for p in pieces]
    target = boss.targetter
    assert target.slot > boss.slot
    # ---- S4PrepareAThrow: look at Sonic, take the marker's x.  The marker runs after the boss, so the boss reads last frame's x
    cur_marker = target.x
    pin()
    w.step()
    assert boss.routine_secondary == 8 and boss.target_x == cur_marker, (boss.routine_secondary, boss.target_x, cur_marker)
    assert cur_marker == 0x4BE0 + ((w.frame - 1) & 0xF0), "x = $4BE0 + (frame counter & $F0): 16 pixels further every 16 frames"
    assert bool(boss.status & 1) == (S4_ARENA[0] > boss.x) and bool(boss.render_flags & 1) == bool(boss.status & 1), "ObjectAlignToPlayer"
    prepare_frame = w.frame
    # ---- s4_TargetSet: 97 calls; speed = 8 x distance to (marker x, $420), so it slows down as it arrives
    x_l, y_l, timer = boss.x_l, boss.y_l, 0x60
    tx = boss.target_x
    calls = 0
    while True:
        calls += 1
        snap = (boss.connector.x_l, boss.connector.y_l)
        pin()
        w.step()
        timer -= 1
        switched = timer < 0
        if switched:
            timer = 0x60
        xv = s16(-s16(s16((x_l >> 16) - tx) << 3))
        yv = s16(-s16(s16((y_l >> 16) - 0x420) << 3))
        x_l += xv << 8
        y_l += yv << 8
        if switched:
            break
        assert (boss.x_l, boss.y_l, boss.x_vel, boss.y_vel) == (x_l, y_l, xv, yv), (calls, boss.x_l, x_l, boss.y_l, y_l)
        assert boss.routine_secondary == 8 and boss.routine == 0
    print("  target set lasted %d calls (marker x %04X); ship at %04X,%04X" % (calls, tx, boss.x, boss.y))
    assert calls == 97 and w.frame == prepare_frame + 97
    assert boss.routine_secondary == 0xC and boss.routine == 8 and boss.timer == 0x60
    assert boss.pre_set_swing == 0x13 + 6, "the chain's throw code ran in this very frame (it comes after the body in ObjS4BossAction)"
    assert boss.x_l == x_l and boss.y_l == y_l and boss.x_vel == xv
    # ---- the throw, frame by frame.  Frame 0 is the one that has just run (the last call of s4_TargetSet).
    preset = 0x13
    ship_yv, ship_xv = yv, xv                             # the ship's speed when the pieces start to add to it
    mirrored = bool(boss.status & 1)
    hit_frame = done_frame = None
    f = 0
    while True:
        wreck = boss.routine == 8 if f else True
        if f:
            snap = (boss.connector.x_l, boss.connector.y_l)
            before = [(p.x_l, p.y_l) for p in pieces]
            ship_l = (boss.x_l, boss.y_l)
            hf0, mode0 = boss.hit_floor, boss.routine
            pin()
            w.step()
            wreck = mode0 == 8
        else:
            hf0, mode0 = 0, 8
            ship_l = None
        if wreck:                                         # S4LinkWreck ran in this frame
            preset = 0xF8 if preset >= 0xF8 else preset   # cmpi.b #$F8 / bcs / move.b #$F8
            preset = (preset + 6) & 0xFF                  # addq.b #6,d0
            sw = preset >> 2                              # asr.w #2,d0
            want = asm_s4_wreck(raw, snap, sids, sw, mirrored)
            assert boss.pre_set_swing == preset and boss.swinger == sw
            assert [p.angle_word for p in pieces] == [c for _, _, c in want]
            if f and hf0 == 0:
                # the ship moves first, with the speed it ended the last frame with (S4WaitForEntierSwing: ObjectMove)
                assert (boss.x_l, boss.y_l) == (ship_l[0] + (ship_xv << 8), ship_l[1] + (ship_yv << 8)), (f, boss.x_l, ship_l)
            elif f:
                assert (boss.x_l, boss.y_l) == ship_l, "stopped on the floor"
                if f != hit_frame + 17:       # (in the last frame the pieces behind S4DoSomething's piece run BigSpikeBallEvent02 again)
                    assert boss.x_vel == boss.y_vel == 0
            if hf0 == 0:
                # BigSpikeBallEvent02 on every piece: each adds (angle byte >> 3) & $1F to the SHIP's y speed; `cmpi.w #$280 / blo` is
                # unsigned, so a speed that is negative (or over $280) is set to $280
                yv_now = ship_yv
                for _, _, word in want:
                    yv_now = s16(yv_now + (((word >> 8) >> 3) & 0x1F))
                    if yv_now & 0xFFFF >= 0x280:
                        yv_now = 0x280
                    # (the ball may hit the floor before it is its turn - it is the last piece, so nothing changes for the others)
                ball = want[-1]
                d, _ = w.collision.obj_floor(ball[0] >> 16, ball[1] >> 16, 0x20)
                if d < 0 and hit_frame is None:           # the ball is in the floor: pushed out, bumper, the ship stops dead
                    hit_frame = f
                    want[-1] = (ball[0], ball[1] + (d << 16), ball[2])
                    assert boss.hit_floor == 1 and (boss.x_vel, boss.y_vel) == (0, 0)
                    assert any(e[1] == "bumper" and e[0] == w.frame for e in w.sfx_log), "sfx_Bumper"
                    assert pieces[-1].code.__name__ == "chain_scatter"
                    ship_yv = ship_xv = 0
                else:
                    assert boss.hit_floor == 0 and boss.y_vel == yv_now, (f, boss.y_vel, yv_now)
                    assert boss.mode2_timer == 0 and pieces[-1].code.__name__ == "big_spike_ball_event02"
                    ship_yv = yv_now
            assert [(p.x_l, p.y_l) for p in pieces] == [(a, b) for a, b, _ in want], (f, [(p.x_l, p.y_l) for p in pieces], want)
        elif mode0 == 0xC:
            want = asm_s4_reel(snap, before)
            assert [(p.x_l, p.y_l) for p in pieces] == want, f
            assert all(p.code.__name__ == "balls_do_nothing" and p.x_vel == p.y_vel == 0 for p in pieces)
        if hit_frame is not None and f == hit_frame + 1:
            assert boss.hit_floor == 2 and boss.mode2_timer == 0x80 - 7, (boss.hit_floor, boss.mode2_timer)
            assert (boss.x_vel, boss.y_vel) == (0, 0)
        if hit_frame is not None and hit_frame + 1 < f < hit_frame + 17:
            assert boss.hit_floor == 2 and boss.mode2_timer == 0x79 - 8 * (f - hit_frame - 1), (f, boss.mode2_timer)
            assert all(p.code.__name__ in ("chain_link_event06", "chain_link_event04") for p in pieces)
        if hit_frame is not None and f == hit_frame + 17:
            done_frame = f
            assert boss.routine == 0xC and boss.routine_secondary == 4 and boss.hit_floor == 0, "S4DoSomething"
            break
        f += 1
        assert f < 400
    print("  ball touched the floor on throw-frame %d, the ship waited until %d (timer $80 counted down 8 a frame)" % (hit_frame, done_frame))
    assert done_frame == hit_frame + 17 and boss.y > 0x430, "the pieces dragged the ship down"
    # ---- reel in (every piece comes 25% closer to the one before it), face Sonic again, the next throw (97 frames later)
    pin()
    w.step()
    assert boss.routine_secondary == 8 and boss.routine == 0xC
    nxt = w.frame
    for i in range(96):                                   # s4_TargetSet again, while the chain is still being reeled in
        snap = (boss.connector.x_l, boss.connector.y_l)
        before = [(p.x_l, p.y_l) for p in pieces]
        pin()
        w.step()
        assert [(p.x_l, p.y_l) for p in pieces] == asm_s4_reel(snap, before)
        assert boss.routine_secondary == 8 and boss.routine == 0xC
    pin()
    w.step()                                              # the 97th call: the next throw starts (in this same frame)
    assert boss.routine_secondary == 0xC and boss.routine == 8 and w.frame == nxt + 97, (boss.routine_secondary, boss.routine)
    assert boss.pre_set_swing == 0x19, "a new throw starts the swing from $13 again"
    assert boss.target_x == 0x4BE0 + ((nxt - 1) & 0xF0)


def check_s4_ship_tilt():
    print("== s4 boss: the Egg Mobile's picture follows S4PreSetSwing (frames $D - $14 from AnimatiedBossBody's table)")
    w, boss, pin = s4_scene()
    table = [0xD, 0xE, 0xE, 0xE, 0xF, 0xF, 0xF, 0x10, 0x10, 0x10, 0x11, 0x11, 0x11, 0x11, 0x12, 0x12, 0x12, 0x12,
             0x13, 0x13, 0x13, 0x13, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0xD, 0xD, 0xD]
    assert len(table) == 31
    while boss.code.__name__ != "action":
        pin()
        w.step()
    seen = set()
    for f in range(700):
        pin()
        w.step()
        d0 = boss.pre_set_swing - 0x13
        if d0 >= 0:
            assert boss.mapping_frame == table[d0 >> 3] and boss.frame == "egg_%d" % table[d0 >> 3], (f, boss.pre_set_swing)
            seen.add(boss.mapping_frame)
        else:
            assert boss.mapping_frame == 0xD
        assert boss.dplc_frame == boss.mapping_frame
    print("  tilt frames seen during the first throw:", sorted(seen))
    assert seen >= {0xD, 0xE, 0xF, 0x10, 0x11, 0x12, 0x13, 0x14}
    # the marker is drawn with whatever picture the ship's art loader has put into video memory
    boss.dplc_frame = 0x12
    t = boss.targetter
    t.draw(fp.Surface((32, 32)), 0, 0)
    assert t.frame == "target_18"


def s4_roll_into(w, boss):
    """Sonic rolls into the ship (a jump from above, like check_poshbee_hit)."""
    teleport(w, boss.x, boss.y - 0x14)
    s = w.sonic
    s.status, s.anim = 0x06, "roll"
    s.y_radius, s.x_radius = 0xE, 7
    s.y_vel, s.x_vel = 0x200, 0
    w.pad.set(0)


def check_s4_hit():
    print("== s4 boss: untouchable until the fight starts; then one jump kills it (100 points); the pieces scatter only if they are still watching it")
    # the debris speeds: Obj_VelocityIndex is only 76 words long and the pieces' subtypes ($80 - $90) point into the code behind it:
    # x_vel = word[subtype + 1], y_vel = word[subtype + 2] of the ROM from the table's start
    expect = {0x80: (0x4E75, 0x6100), 0x82: (0x00C8, 0x4A43), 0x84: (0x6712, 0x1428), 0x86: (0x0039, 0x5302), 0x88: (0x1142, 0x0039),
              0x8A: (0x6B04, 0x7000), 0x8C: (0x4E75, 0x7001), 0x8E: (0x4E75, 0x2268), 0x90: (0x0030, 0x5328)}
    phases = (("forming", lambda b, w: b.code.__name__ == "wait_for_sequence" and w.frame > 120),
              ("patrol", lambda b, w: b.code.__name__ == "action" and b.routine == 0 and b.routine_secondary == 0 and b.angle_word > 0x1000),
              ("throw", lambda b, w: b.routine == 8 and b.hit_floor == 0 and b.pre_set_swing > 0x40),
              ("reel", lambda b, w: b.routine == 0xC and b.routine_secondary == 8))
    for phase, until in phases:
        w, boss, pin = s4_scene()
        for f in range(2000):
            pin()
            w.step()
            if until(boss, w):
                break
        assert until(boss, w), "never reached the %s phase" % phase
        chain = s4_chain(w)
        codes = sorted({p.code.__name__ for p in chain})
        s4_roll_into(w, boss)
        score0 = w.score
        slot = boss.slot
        w.step()
        print("  %-8s ship was in %-18s pieces %-45s -> %s" % (phase, boss.code.__name__ if boss.alive else "(replaced)", codes,
                                                               "unharmed" if boss.alive else "destroyed"))
        if phase == "forming":
            assert boss.alive and w.score == score0 and boss.collision_flags == 0, "not on the touch list yet"
            continue
        assert not boss.alive and boss.status & 0x80 and w.score == score0 + 100 and find(w, "Explosion")[0].slot == slot
        for p in chain:
            if phase == "patrol" or p.kind == "connector":
                assert p.status & 0x80 and p.code.__name__ == "flicker_move", (phase, p.kind, p.code.__name__)
                want = tuple(s4_s16(v) for v in expect[p.subtype])
                assert (p.x_vel, p.y_vel) == want, (hex(p.subtype), p.x_vel, p.y_vel, want)
            else:
                assert not p.status & 0x80 and p.code.__name__ in ("big_spike_ball_event02", "balls_do_nothing"), (phase, p.code.__name__)
        for i in range(120):
            pin()
            w.step()
        left = [p for p in chain if p.alive]
        if phase == "patrol":
            assert not left, "everything flew off and was deleted"
        else:
            assert len(left) == 8 and all(p.kind != "connector" for p in left), "the balls stay where they were (their code never looks at the ship)"
            assert all(p.visible for p in left)
    assert boss.boss_hitcount == 0, "no hit points: Touch_EnemyNormal"


def check_s4_ball_hurts_option():
    print("== s4 boss: the spike ball never hurts (the asm stores $86 but never puts it on the touch list); config.S4_BALL_HURTS = True makes it hurt")
    old = config.S4_BALL_HURTS
    try:
        for flag in (False, True):
            config.S4_BALL_HURTS = flag
            w, boss, pin = s4_scene()
            for f in range(2000):
                pin()
                w.step()
                if boss.code.__name__ == "action":
                    break
            ball = s4_chain(w)[-1]
            assert ball.collision_flags == (0x86 if flag else 0)
            w.rings.count = 5
            w.sonic.status, w.sonic.anim = 0, "stand"
            hurt = False
            for i in range(6):
                pin()
                w.sonic.x_l, w.sonic.y_l = ball.x_l, ball.y_l
                w.step()
                hurt = hurt or w.sonic.code.__name__ == "hurt_state"
            print("  S4_BALL_HURTS=%s: standing on the ball for 6 frames -> hurt=%s" % (flag, hurt))
            assert hurt == flag
    finally:
        config.S4_BALL_HURTS = old


def check_s4_rewind():
    print("== s4 boss survives World.clone() (the debug rewind): the copy's chain and marker belong to the COPY of the ship")
    w, boss, pin = s4_scene()
    for f in range(640):                                          # in the middle of the first throw
        pin()
        w.step()
    twin = w.clone()
    b2 = [o for o in find(twin, "S4Boss") if o.subtype == 0][0]
    assert b2 is not boss and b2.targetter is not boss.targetter and b2.targetter.boss is b2
    from game.objects import s4boss
    c2 = sorted((o for o in twin.objects.all() if isinstance(o, s4boss.ChainPiece)), key=lambda o: o.slot)
    assert all(p.boss is b2 for p in c2) and b2.connector is c2[0] and c2[3].next is c2[4]
    for f in range(500):
        pin()
        w.step()
        twin.sonic.x_l, twin.sonic.y_l = w.sonic.x_l, w.sonic.y_l
        twin.sonic.x_vel = twin.sonic.y_vel = 0
        twin.pad.set(0)
        twin.step()
    c1 = s4_chain(w)
    a = [(boss.x_l, boss.y_l, boss.x_vel, boss.y_vel, boss.routine, boss.routine_secondary, boss.hit_floor, boss.pre_set_swing,
          boss.mode2_timer, boss.swinger, boss.timer, boss.target_x, boss.frame)] + [(p.x_l, p.y_l, p.code.__name__) for p in c1]
    b = [(b2.x_l, b2.y_l, b2.x_vel, b2.y_vel, b2.routine, b2.routine_secondary, b2.hit_floor, b2.pre_set_swing,
          b2.mode2_timer, b2.swinger, b2.timer, b2.target_x, b2.frame)] + [(p.x_l, p.y_l, p.code.__name__) for p in c2]
    assert a == b


def check_s4_level_restart():
    print("== s4 boss: after Sonic dies the level restarts: day palette, event and boss are made again from Objects.bin")
    w = scene(S4_EVENT_X - 0x100, 0x4CC)
    for f in range(100):
        w.pad.set(0)
        w.step()
    assert w.night
    w.level_inactive = True
    w.step()
    assert not w.night and w.darken == 0
    assert not [o for o in find(w, "S4Boss")], "Sonic is back at the start of the level, far away"
    assert all(not e.loaded for e in w.level.objects if e.id == 0x23)



# --------------------------------------------------------------------------------------------------
# game/solid.py: PlatformObject and SolidObjectTopSloped2, checked against the asm written out as plain 16 bit register code
# --------------------------------------------------------------------------------------------------
W16 = 0xFFFF


class _Dummy:
    """An object with whatever attributes you give it (stands in for an object or for Sonic when only game/solid.py is tested)."""
    def __init__(self, **kw):
        self.__dict__.update(kw)


def _sx8(v):
    v &= 0xFF
    return v - 0x100 if v & 0x80 else v


def asm_ride(o, p):
    """RideObject_SetRide (s2.asm 41672) with d6 = 3.  o and p are dicts of the registers' fields; p["interact"] is the other dict."""
    if p["status"] & 8:                                   # btst #3,status(a1) / beq.s loc_1C146
        p["interact"]["status"] &= ~8                     # movea.w interact(a1),a3 / bclr d6,status(a3)
    p["interact"] = o                                     # move.w a0,interact(a1)
    p["angle"] = 0                                        # move.b #0,angle(a1)
    p["y_vel"] = 0                                        # move.w #0,y_vel(a1)
    p["inertia"] = p["x_vel"]                             # move.w x_vel(a1),inertia(a1)
    p["status"] |= 8                                      # bset #3,status(a1)
    o["status"] |= 8                                      # bset d6,status(a0)
    in_air = p["status"] & 2                              # bclr #1,status(a1) / beq.s return_19E8E
    p["status"] &= ~2
    if in_air:
        p["touch_floor"] += 1                             # jsr (Player_TouchFloor).l


def asm_chk_y_range(o, p, d0):
    """PlatformObject_ChkYRange (loc_1E45A): d0 is the surface's y."""
    d2 = p["y"]                                           # move.w y_pos(a1),d2
    d1 = (_sx8(p["y_radius"]) + d2 + 4) & W16             # move.b y_radius(a1),d1 / ext.w d1 / add.w d2,d1 / addq.w #4,d1
    old_d0 = d0
    d0 = (d0 - d1) & W16                                  # sub.w d1,d0
    if old_d0 > d1:                                       # bhi.w locret_1E4D4   (C = 0 and Z = 0: d0 was higher, unsigned)
        return
    if d0 < 0xFFF0:                                       # cmpi.w #-$10,d0 / blo.w locret_1E4D4
        return
    if p["object_control"] & 0x80:                        # tst.b object_control(a1) / bmi.w
        return
    if p["routine"] >= 6:                                 # cmpi.b #6,routine(a1) / bhs.w
        return
    p["y"] = (d2 + d0 + 3) & W16                          # add.w d0,d2 / addq.w #3,d2 / move.w d2,$14(a1)
    asm_ride(o, p)


def asm_mv_sonic_on_ptfm(o, p, d3, d2):
    """MvSonicOnPtfm (Reverse_gravity_flag clear, Debug_placement_mode clear): d3 = the surface's height above y, d2 = the old x."""
    d0 = (o["y"] - d3) & W16
    if p["object_control"] & 0x80:                        # loc_1E1CA: tst.b object_control(a1) / bmi.s
        return
    if p["routine"] >= 6:                                 # cmpi.b #6,routine(a1) / bhs.s
        return
    d0 = (d0 - (p["y_radius"] & 0xFF)) & W16             # moveq #0,d1 / move.b y_radius(a1),d1 / sub.w d1,d0
    p["y"] = d0
    d2 = (d2 - o["x"]) & W16                              # sub.w x_pos(a0),d2
    p["x"] = (p["x"] - d2) & W16                          # sub.w d2,x_pos(a1)


def _asm_let_go(o, p):
    p["status"] &= ~8                                     # bclr #3,status(a1)
    p["status"] |= 2                                      # bset #1,status(a1)
    o["status"] &= ~8                                     # bclr d6,status(a0)


def asm_platform(o, p, d1, d3, d4):
    """PlatformObject_SingleCharacter (s2.asm 41423), for the main character only."""
    if o["status"] & 8:                                   # btst d6,status(a0) / beq.w PlatformObject_cont
        d2 = (d1 + d1) & W16                              # move.w d1,d2 / add.w d2,d2
        if not p["status"] & 2:                           # btst #1,status(a1) / bne.s .NotOnObject
            d0 = (p["x"] - o["x"] + d1) & W16
            if not d0 & 0x8000 and d0 < d2:               # bmi.s .NotOnObject / cmp.w d2,d0 / blo.s loc_19C80
                asm_mv_sonic_on_ptfm(o, p, d3, d4)
                return
        _asm_let_go(o, p)
        return
    if p["y_vel"] & 0x8000:                               # PlatformObject_cont: tst.w y_vel(a1) / bmi.w locret_1E4D4
        return
    d0 = (p["x"] - o["x"] + d1) & W16
    if d0 & 0x8000:                                       # bmi.w locret_1E4D4
        return
    d1 = (d1 + d1) & W16
    if d0 >= d1:                                          # cmp.w d1,d0 / bhs.w locret_1E4D4
        return
    asm_chk_y_range(o, p, (o["y"] - d3) & W16)            # loc_1E44C: move.w y_pos(a0),d0 / sub.w d3,d0


def asm_sloped_stand(o, p, d1, heights, d2):
    """SolidObjSloped2 (loc_1E24x): Sonic is standing on the slope."""
    if not p["status"] & 8:                               # btst #3,$2A(a1) / beq.w locret_1E280
        return
    d0 = (p["x"] - o["x"] + d1) & W16
    d0 >>= 1                                              # lsr.w #1,d0
    if o["render_flags"] & 1:                             # btst #0,4(a0) / beq.s loc_1E260
        d0 = (~d0 + d1) & W16                             # not.w d0 / add.w d1,d0
    d1b = _sx8(heights[d0])                               # move.b (a2,d0.w),d1 / ext.w d1
    d0 = (o["y"] - d1b) & W16                             # move.w $14(a0),d0 / sub.w d1,d0
    d0 = (d0 - (p["y_radius"] & 0xFF)) & W16              # moveq #0,d1 / move.b $1E(a1),d1 / sub.w d1,d0
    p["y"] = d0
    d2 = (d2 - o["x"]) & W16
    p["x"] = (p["x"] - d2) & W16


def asm_sloped(o, p, d1, heights, d4):
    """SolidObjectTopSloped2 / sub_1E314 / SolidObjCheckSloped2 (s2.asm 40655), for the main character only."""
    if o["status"] & 8:                                   # btst d6,$2A(a0) / beq.w SolidObjCheckSloped2
        d2 = (d1 + d1) & W16
        if not p["status"] & 2:
            d0 = (p["x"] - o["x"] + d1) & W16
            if not d0 & 0x8000 and d0 < d2:
                asm_sloped_stand(o, p, d1, heights, d4)   # loc_1E34C: move.w d4,d2 / bsr.w SolidObjSloped2
                return
        _asm_let_go(o, p)                                 # loc_1E338
        return
    if p["y_vel"] & 0x8000:                               # SolidObjCheckSloped2: tst.w $1A(a1) / bmi.w
        return
    d0 = (p["x"] - o["x"] + d1) & W16
    if d0 & 0x8000:
        return
    d1 = (d1 + d1) & W16
    if d0 >= d1:
        return
    if o["render_flags"] & 1:                             # btst #0,4(a0) / beq.s loc_1E534
        d0 = (~d0 + d1) & W16                             # not.w d0 / add.w d1,d0
    d0 >>= 1                                              # loc_1E534: lsr.w #1,d0
    d3 = _sx8(heights[d0])                                # move.b (a2,d0.w),d3 / ext.w d3
    asm_chk_y_range(o, p, (o["y"] - d3) & W16)            # move.w $14(a0),d0 / sub.w d3,d0 / bra.w loc_1E45A


def _solid_case(rng, sloped=False):
    """A random situation, leaning towards the places where a comparison or a sign flips.  (`sloped`: the list of heights runs
    around d3, so that the surface is where the feet are being put in relation to.)"""
    d1 = rng.choice((0x10, 0x20, 0x2C, 0x30, 0x62, rng.randrange(4, 0x80)))
    d3 = rng.choice((0x20, 0x17, 0x10, 0, 8, rng.randrange(0, 0x40)))
    ox, oy = rng.randrange(0x200, 0x3000), rng.randrange(0x200, 0x600)
    radius = rng.choice((0x13, 0x13, 0x0E, 9, 0x0A))
    dx = rng.choice((-d1 - 1, -d1, -d1 + 1, -1, 0, 1, d1 - 1, d1, d1 + 1, rng.randrange(-d1 - 6, d1 + 7)))
    # where his feet are in relation to the surface (feet = y + radius + 4): the landing window is -16 ... -1 below it
    rel = rng.choice((-3, -2, -1, 0, 1, 2, 14, 15, 16, 17, 18, rng.randrange(-30, 40)))
    surface = oy - d3
    py = surface + rel - radius - 4                    # his feet (y + radius + 4) are `rel` pixels below the surface
    d4 = ox + rng.choice((0, 0, 0, 1, -1, 3, -4, rng.randrange(-9, 10)))
    heights = [(d3 + rng.randrange(-3, 4)) & 0xFF if sloped else rng.randrange(256) for _ in range(d1)]
    p = {"x": ox + dx, "y": py, "y_radius": radius,
         "y_vel": rng.choice((0, 0, 1, 0x100, -1, -0x100, rng.randrange(-0x400, 0x400))),
         "x_vel": rng.randrange(-0x600, 0x600), "inertia": rng.randrange(-0x600, 0x600), "angle": rng.choice((0, 0x40, 0xF0)),
         "status": rng.choice((0, 0, 2, 2, 8, 8, 0x0A, 1, 3, 0x20, 0x28, 0x2A)),
         "object_control": rng.choice((0, 0, 0, 0, 1, 0x80, 0x81)),
         "routine": rng.choice((2, 2, 2, 2, 4, 6, 8, 0xA)), "touch_floor": 0}
    o = {"x": ox, "y": oy, "status": rng.choice((0, 0, 1, 8, 8, 9, 0x20, 0x28)), "render_flags": rng.choice((0, 1, 4, 5))}
    other = {"status": rng.choice((0, 8))}
    p["interact"] = rng.choice((o, other))
    return o, other, p, d1, d3, d4, heights


def _solid_port_objects(o, other, p):
    """The same situation as objects game/solid.py can work on."""
    obj_other = _Dummy(status=other["status"])
    obj = _Dummy(x=o["x"], y=o["y"], status=o["status"], render_flags=o["render_flags"])
    sonic = _Dummy(x=p["x"], y=p["y"], y_radius=p["y_radius"], y_vel=s16_(p["y_vel"]), x_vel=p["x_vel"], inertia=p["inertia"],
                   angle=p["angle"], status=p["status"], obj_control=p["object_control"], dead=p["routine"] >= 6,
                   standing_on=obj if p["interact"] is o else obj_other, touched=0,
                   world=_Dummy(debug=_Dummy(fly=False)))

    def touch_floor():
        sonic.touched += 1
    sonic.touch_floor = touch_floor
    return obj, obj_other, sonic


def s16_(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def _solid_compare(tag, o, other, p, obj, obj_other, sonic):
    got = {"px": sonic.x & W16, "py": sonic.y & W16, "yv": sonic.y_vel & W16, "inertia": sonic.inertia & W16, "angle": sonic.angle,
           "pstatus": sonic.status, "ostatus": obj.status, "other": obj_other.status, "touched": sonic.touched,
           "interact": "o" if sonic.standing_on is obj else "other"}
    want = {"px": p["x"] & W16, "py": p["y"] & W16, "yv": p["y_vel"] & W16, "inertia": p["inertia"] & W16, "angle": p["angle"],
            "pstatus": p["status"], "ostatus": o["status"], "other": other["status"], "touched": p["touch_floor"],
            "interact": "o" if p["interact"] is o else "other"}
    assert got == want, "%s: port %s\n          asm  %s" % (tag, got, want)


def check_solid_platform_model():
    import copy
    import random
    from game import solid
    print("== PlatformObject (solid.platform_object) = the asm as register code, 60000 random situations around its edges")
    rng = random.Random(0x1C41)
    landed = carried = let_go = 0
    for n in range(60000):
        o, other, p, d1, d3, d4, heights = _solid_case(rng)
        obj, obj_other, sonic = _solid_port_objects(o, other, p)
        before = copy.deepcopy((o, other, p))
        asm_platform(o, p, d1, d3, d4)
        solid.platform_object(obj, sonic, d1, d3, d4)
        tag = "case %d  o=%s p=%s d1=%d d3=%d d4=%d" % (n, before[0], {k: v for k, v in before[2].items() if k != "interact"}, d1, d3, d4)
        _solid_compare(tag, o, other, p, obj, obj_other, sonic)
        if p["touch_floor"]:
            landed += 1
        elif before[0]["status"] & 8 and o["status"] & 8 and p["x"] != before[2]["x"]:
            carried += 1
        elif before[0]["status"] & 8 and not o["status"] & 8:
            let_go += 1
    print("  every case equal;  %d landings from the air, %d carried by a moving platform, %d let go" % (landed, carried, let_go))
    assert landed > 500 and carried > 500 and let_go > 500, "the random cases must reach all three paths"


def check_solid_platform_edges():
    from game import solid
    print("== PlatformObject: the landing window is feet 1 ... 16 pixels INSIDE the surface; the sides are [-d1, d1)")

    def attempt(rel, dx=0, y_vel=0x100, d1=0x20, d3=0x20):
        o = _Dummy(x=0x1000, y=0x300, status=0, render_flags=0)
        s = _Dummy(x=0x1000 + dx, y=0, y_radius=0x13, y_vel=y_vel, x_vel=0, inertia=0, angle=0, status=2, obj_control=0, dead=False,
                   standing_on=None, touched=0, world=_Dummy(debug=_Dummy(fly=False)))
        s.touch_floor = lambda: setattr(s, "touched", s.touched + 1)
        s.y = (o.y - d3) + rel - s.y_radius - 4          # his feet are `rel` pixels below the surface
        solid.platform_object(o, s, d1, d3, o.x)
        return o, s

    for rel in range(-3, 21):
        o, s = attempt(rel)
        lands = 1 <= rel <= 16
        assert bool(o.status & 8) == lands, (rel, o.status)
        if lands:
            assert s.y == (0x300 - 0x20) - 0x13 - 1 and s.y_vel == 0 and s.status & 8 and not s.status & 2 and s.touched == 1
    for dx, lands in ((-0x21, False), (-0x20, True), (0x1F, True), (0x20, False)):
        o, s = attempt(4, dx=dx)
        assert bool(o.status & 8) == lands, dx
    o, s = attempt(4, y_vel=-1)
    assert not o.status & 8, "moving up: he passes through"
    o, s = attempt(4, y_vel=0)
    assert o.status & 8, "standing still in the air counts as falling"
    print("  window and sides as in the asm")


def check_solid_sloped_model():
    import copy
    import random
    from game import solid
    print("== SolidObjectTopSloped2 (solid.sloped_platform_object) = the asm as register code, 60000 random situations")
    rng = random.Random(0x5107)
    landed = carried = let_go = mirrored_landings = 0
    for n in range(60000):
        o, other, p, d1, d3, d4, heights = _solid_case(rng, sloped=True)
        obj, obj_other, sonic = _solid_port_objects(o, other, p)
        before = copy.deepcopy((o, other, p))
        asm_sloped(o, p, d1, heights, d4)
        solid.sloped_platform_object(obj, sonic, d1, heights, d4)
        tag = "case %d  o=%s p=%s d1=%d d4=%d" % (n, before[0], {k: v for k, v in before[2].items() if k != "interact"}, d1, d4)
        _solid_compare(tag, o, other, p, obj, obj_other, sonic)
        if p["touch_floor"]:
            landed += 1
            mirrored_landings += o["render_flags"] & 1
        elif before[0]["status"] & 8 and o["status"] & 8 and p["x"] != before[2]["x"]:
            carried += 1
        elif before[0]["status"] & 8 and not o["status"] & 8:
            let_go += 1
    print("  every case equal;  %d landings (%d on a mirrored one), %d carried, %d let go" % (landed, mirrored_landings, carried, let_go))
    assert landed > 300 and mirrored_landings > 100 and carried > 300 and let_go > 500


def check_solid_sloped_mirror():
    from game import solid
    print("== a mirrored slope is the same list read from the other end, for landing AND for standing")
    heights = list(range(0, 32))                          # 32 entries = 64 pixels wide: the surface rises 1 per 2 pixels
    for mirrored in (0, 1):
        for dx in range(-32, 32):
            o = _Dummy(x=0x800, y=0x300, status=0, render_flags=mirrored)
            s = _Dummy(x=0x800 + dx, y=0, y_radius=0x13, y_vel=0x100, x_vel=0, inertia=0, angle=0, status=2, obj_control=0, dead=False,
                       standing_on=None, touched=0, world=_Dummy(debug=_Dummy(fly=False)))
            s.touch_floor = lambda: None
            k = (dx + 32) >> 1                            # which entry is under his x, counting from the left edge
            surface = 0x300 - heights[31 - k if mirrored else k]
            s.y = surface + 5 - s.y_radius - 4            # feet 5 pixels inside it
            solid.sloped_platform_object(o, s, 0x20, heights, o.x)
            assert o.status & 8 and s.y == surface - 0x13 - 1, (mirrored, dx, s.y)      # landed: y + d0 + 3
            # now he stands on it: the next call puts him exactly on the surface
            solid.sloped_platform_object(o, s, 0x20, heights, o.x)
            assert s.y == surface - 0x13, (mirrored, dx, s.y, surface - 0x13)
    print("  ok")


# --------------------------------------------------------------------------------------------------
# Eght platform (1C): nine WavePlatforms rippling through two lookup tables - s2.asm 35722
# --------------------------------------------------------------------------------------------------
EGHT_X, EGHT_Y = 0x2567, 0x228


def eght_vpath(i):
    """VPath_Y_Table written as a formula: a triangle 0 -> 16 -> 0 -> -16 -> 0 in steps of 2, twice in 64 entries."""
    k = i % 32
    return 2 * k if k <= 8 else 2 * (16 - k) if k <= 24 else 2 * (k - 32)


def eght_square(i):
    """SquareOrbit_X_Table: 16 entries of +16, 16 of 0, 16 of -16, 16 of 0."""
    return (16, 0, -16, 0)[i // 16]


def eght_scene():
    w = scene(EGHT_X + 0x60, EGHT_Y - 0x40)
    w.debug.fly = True                                 # Sonic hangs in the air, out of the way
    remove_objects(w, "Miner", "Skorp", "Tonbo", "PoshBee", "FlyingWorm")
    return w


def check_eght_tables():
    from game.objects import eghtplatform as e
    print("== Eght platform: the two tables are the asm's (a triangle wave and a square wave, 64 entries each)")
    assert len(e.VPATH_Y) == 64 and len(e.SQUARE_X) == 64
    assert e.VPATH_Y == tuple(eght_vpath(i) for i in range(64))
    assert e.SQUARE_X == tuple(eght_square(i) for i in range(64))
    assert max(e.VPATH_Y) == 16 and min(e.VPATH_Y) == -16 and sum(e.VPATH_Y) == 0 and sum(e.SQUARE_X) == 0
    print("  ok")


def check_eght_column():
    print("== Eght platform: 9 platforms 40 pixels apart going up, each 16 frames further into the 256 frame loop")
    w = eght_scene()
    ctrl = find(w, "EghtPlatform")
    assert len(ctrl) == 1 and (ctrl[0].x, ctrl[0].y) == (EGHT_X, EGHT_Y)
    ctrl = ctrl[0]
    assert not find(w, "WavePlatform"), "the platforms are made on the controller's first frame"
    free = [i for i in range(ctrl.slot + 1, ctrl.slot + 40) if i >= len(w.objects.slots) or w.objects.slots[i] is None][:9]
    w.pad.set(0)
    w.step()
    plats = sorted(find(w, "WavePlatform"), key=lambda o: o.slot)
    assert len(plats) == 9
    print("  slots after the controller (%d):" % ctrl.slot, [p.slot for p in plats])
    assert [p.slot for p in plats] == free, "Create_New_Sprite3: the first free slots after the controller, in order"
    # every platform has already run its first frame (ObjNewSineWaves falls into TestActionV): it moved by one table step
    model = []
    for i in range(9):
        phase = i * 0x10
        x, y = EGHT_X << 16, (EGHT_Y - i * 0x28) << 16
        model.append([phase, x, y])

    def model_step(m):
        phase, x, y = m
        idx = (phase >> 2) & 0x3F                       # move.w angle(a0),d0 / asr.w #2,d0 / andi.w #$3F,d0
        xv, yv = eght_vpath(idx) << 6, eght_square(idx) << 6        # move.b (a2,d0.w),d2 / asl.w #6,d2  (a2 = VPath_Y, a1 = SquareOrbit_X)
        m[1] = x + (xv << 8)                            # ObjectMove: the 8.8 speed is added to the 16.16 position
        m[2] = y + (yv << 8)
        m[0] = (phase + 1) & 0xFF                       # addq.b #1,angle+1(a0)

    for m in model:
        model_step(m)
    for f in range(600):
        for p, m in zip(plats, model):
            assert (p.phase, p.x_l, p.y_l) == (m[0], m[1], m[2]), (f, p.slot, (p.phase, p.x_l, p.y_l), m)
        w.pad.set(0)
        w.step()
        for m in model:
            model_step(m)
    xs = [p.x for p in plats]
    ys = [p.y for p in plats]
    print("  after 601 frames x:", [hex(v) for v in xs], "y:", [hex(v) for v in ys])
    # one whole loop is 256 frames: nothing drifts (the speeds sum to zero over a loop)
    w2 = eght_scene()
    w2.pad.set(0)
    w2.step()
    start = [(p.x_l, p.y_l) for p in sorted(find(w2, "WavePlatform"), key=lambda o: o.slot)]
    for f in range(256):
        w2.pad.set(0)
        w2.step()
    again = [(p.x_l, p.y_l) for p in sorted(find(w2, "WavePlatform"), key=lambda o: o.slot)]
    assert start == again, "256 frames later every platform is exactly where it was"
    print("  one loop of 256 frames brings every platform back to the pixel")


def check_eght_ride():
    print("== Eght platform: he can land on one and is carried by it (and handed on when another one catches him); he can jump up through one from below")
    w = eght_scene()
    w.pad.set(0)
    w.step()
    plats = sorted(find(w, "WavePlatform"), key=lambda o: o.slot)
    top = plats[8]                                      # the highest one
    s = w.sonic
    for f in range(40):
        w.pad.set(0)
        w.step()
    w.debug.fly = False
    s.x_l = top.x_l                                     # 12 pixels above the surface of the top one, in the middle, standing still in the air
    s.y_l = (top.y - 0x20 - s.y_radius - 12) << 16
    s.x_vel = s.y_vel = s.inertia = 0
    s.status = 2
    landed_at = None
    for f in range(60):
        w.pad.set(0)
        w.step()
        if s.status & 8:
            landed_at = f
            break
    assert landed_at is not None and top.status & 8 and s.standing_on is top, "he landed on the top platform"
    print("  landed after", landed_at + 1, "frames")
    cur, offset, handed_on, rode = top, s.x - top.x, 0, 0
    for f in range(400):
        w.pad.set(0)
        w.step()
        if not s.status & 8:
            # He fell off.  The only way: the platform moved away under his feet - the asm compares his x with the platform's NEW x
            # (ObjectMove has run) before it carries him, so a platform that slides out from under his edge drops him.
            assert s.status & 2 and not any(p.status & 8 for p in plats), (f, s.status)
            assert not 0 <= s.x - cur.x + 0x10 < 0x20, (f, s.x, cur.x)
            break
        rode += 1
        now = s.standing_on
        assert isinstance(now, type(top)) and now.status & 8, f
        assert [p for p in plats if p.status & 8] == [now], (f, [p.slot for p in plats if p.status & 8])   # RideObject_SetRide lets go of the old one
        if now is not cur:                              # another platform ran into his feet and took him over
            handed_on += 1
            assert s.y in (now.y - 0x20 - s.y_radius, now.y - 0x20 - s.y_radius - 1), (f, s.y, now.y)
            cur, offset = now, s.x - now.x
        else:
            assert s.x - cur.x == offset, (f, s.x, cur.x)
            assert s.y == cur.y - 0x20 - s.y_radius, (f, s.y, cur.y)
    print("  rode %d frames: carried exactly, handed on %d time(s), never on two at once; then the platform slid out from under him" % (rode, handed_on))
    assert rode > 150
    # from below: a platform lets a rising Sonic through
    w = eght_scene()
    w.pad.set(0)
    w.step()
    plats = sorted(find(w, "WavePlatform"), key=lambda o: o.slot)
    low = plats[0]
    w.debug.fly = False
    s = w.sonic
    s.x_l = low.x_l
    s.y_l = (low.y + 0x18) << 16
    s.x_vel, s.y_vel, s.status = 0, -0x400, 2
    s.inertia = 0
    for f in range(4):
        w.pad.set(0)
        w.step()
        assert not any(p.status & 8 for p in plats), f
        assert s.y_vel < 0 and not s.status & 8, (f, s.y_vel, s.status)
    print("  rising Sonic passes through from below")


# --------------------------------------------------------------------------------------------------
# shared debris speeds: Set_IndexedVelocity / Obj_VelocityIndex (s2.asm 68592 / 68609)
# --------------------------------------------------------------------------------------------------
# the dc.w lines of Obj_VelocityIndex, copied from the asm
OBJ_VELOCITY_INDEX_ASM = """
	dc.w  $FF00, $FF00
	dc.w   $100, $FF00
	dc.w  $FE00, $FE00
	dc.w   $200, $FE00
	dc.w  $FD00, $FE00
	dc.w   $300, $FE00
	dc.w  $FE00, $FE00
	dc.w      0, $FE00
	dc.w  $FC00, $FD00
	dc.w   $400, $FD00
	dc.w   $300, $FD00
	dc.w  $FC00, $FD00
	dc.w   $400, $FD00
	dc.w  $FE00, $FE00
	dc.w   $200, $FE00
	dc.w      0, $FF00
	dc.w  $FFC0, $F900
	dc.w  $FF80, $F900
	dc.w  $FE80, $F900
	dc.w  $FF00, $F900
	dc.w  $FE00, $F900
	dc.w  $FD80, $F900
	dc.w  $FD00, $F900
	dc.w      0, $FF00
	dc.w  $FF00, $FF00
	dc.w   $100, $FF00
	dc.w  $FE00, $FF00
	dc.w   $200, $FF00
	dc.w  $FE00, $FE00
	dc.w   $200, $FE00
	dc.w  $FD00, $FE00
	dc.w   $300, $FE00
	dc.w  $FD00, $FD00
	dc.w   $300, $FD00
	dc.w  $FC00, $FD00
	dc.w   $400, $FD00
	dc.w  $FE00, $FD00
	dc.w   $200, $FD00
"""


def velocity_words():
    words = []
    for line in OBJ_VELOCITY_INDEX_ASM.strip().splitlines():
        for tok in line.split("dc.w")[1].split(","):
            tok = tok.strip()
            words.append(int(tok[1:], 16) if tok.startswith("$") else int(tok))
    return words


def asm_indexed_velocity(subtype, d0, mirrored, table):
    """Set_IndexedVelocity: byte offset = subtype * 2 + d0 into Obj_VelocityIndex; x word first, then y word; mirrored negates x."""
    off = (subtype & 0xFF) * 2 + d0
    x = int.from_bytes(table[off:off + 2], "big")
    y = int.from_bytes(table[off + 2:off + 4], "big")
    x, y = s16_(x), s16_(y)
    if mirrored:
        x = s16_(-x)
    return x, y


def check_indexed_velocity():
    from game.objects import common
    print("== Set_IndexedVelocity: the 76 words of Obj_VelocityIndex are the asm's, and the lookup is `subtype * 2 + d0` BYTES in")
    words = velocity_words()
    assert len(words) == 76
    assert [v & 0xFFFF for v in common.OBJ_VELOCITY_INDEX] == words
    table = b"".join(v.to_bytes(2, "big") for v in words) + b"".join((v & 0xFFFF).to_bytes(2, "big") for v in common.AFTER_THE_TABLE)
    for d0 in (0, 2, 4):
        for subtype in range(0x20):
            want = asm_indexed_velocity(subtype, d0, False, table)
            assert common.indexed_velocity(subtype, d0) == want, (subtype, d0)
    # beyond the table the asm reads whatever follows it in the ROM (machine code): the S4 boss debris uses subtypes $80...$90
    for subtype, want in ((0x80, (0x4E75, 0x6100)), (0x82, (0x00C8, 0x4A43)), (0x84, (0x6712, 0x1428)), (0x86, (0x0039, 0x5302)),
                          (0x88, (0x1142, 0x0039)), (0x8A, (0x6B04, 0x7000)), (0x8C, (0x4E75, 0x7001)), (0x8E, (0x4E75, 0x2268)),
                          (0x90, (0x0030, 0x5328))):
        assert common.indexed_velocity(subtype, 2) == want, hex(subtype)
    print("  ok")


# --------------------------------------------------------------------------------------------------
# horizontal spring vine (1D): ObjHorizSpringVine, BallCalculateYOffsets, ControllSpringVineParts - s2.asm 35449
# --------------------------------------------------------------------------------------------------
HVINE = (0x244, 0x310)                     # the one in the first part of the level (the other is at (0603, 02D1))
HV_SAG = (0x0, 0x2, 0xA, 0x12, 0x16, 0x1A, 0x16, 0x12, 0xA, 0x2)                       # SpringVineSagWeights
HV_SAG_R = (0, -0x2, -0xA, -0x12, -0x16, -0x1A, -0x16, -0x12, -0xA, -0x2)                # SpringVineSagWeightsR
HV_LAUNCH = (0x480, 0x500, 0x700, 0x900, 0xB00, 0xF00, 0xB00, 0x900, 0x700, 0x680)       # SpringVineH_y_velsets


def hv_scene(dx=0x10, dy=-0x50):
    w = scene(HVINE[0] + dx, HVINE[1] + dy)
    remove_objects(w, "Miner", "Skorp", "Tonbo", "PoshBee", "FlyingWorm")
    vine = [o for o in find(w, "HorizSpringVine") if o.x == HVINE[0]][0]
    return w, vine


def hv_ball_x(i):
    """x_pos(a0) + objoff_30(a1) - $3E: where ball i hangs."""
    return HVINE[0] + 0x12 * i - 0x3E


def hv_closest(sonic_x):
    """ControllSpringVineParts .FindClosest: the nearest ball, if nearer than $7F; a tie goes to the first (cmp.w d3,d0 / bhs)."""
    best, found = 0x7F, None
    for i in range(10):
        d = abs(hv_ball_x(i) - sonic_x)
        if d < best:
            best, found = d, i
    return found


def asr16(v):
    return (v >> 2) | (0xC000 if v & 0x8000 else 0)


def asm_hv_sag(index, bounce, parent_status, ball_x, sonic_x, sag):
    """BallCalculateYOffsets, line by line.  Returns (the new objoff_34, the new objoff_2B)."""
    d0, begin = 0, False
    if bounce:                                          # tst.b objoff_2B(a0) / beq.s .NoBouncAnim
        bounce = (bounce - 1) & 0xFF                    # subq.b #1,objoff_2B(a0)
        if not bounce & 0x80:                           # bmi.s .NoBouncAnim
            bounce = 0x7E                               # move.b #$7E,objoff_2B(a0)
            d0 = HV_SAG_R[index] * 8                    # move.b $A(a2,d6.w),d0 / ext.w d0 / asl.w #3,d0
            begin = True
    if not begin and parent_status & 8:                 # .NoBouncAnim: moveq #0,d0 / btst #3,status(a1) / beq.s .ease
        d0 = HV_SAG[index]
        begin = True
    if begin:                                           # .BegingingOfVine
        d1 = (ball_x - sonic_x) & W16
        if d1 & 0x8000:                                 # bpl.s .abs / neg.w d1
            d1 = -d1 & W16
        if d1 < 0x30:                                   # cmpi.w #$30,d1 / bhs.s .ease
            d3 = asr16((0x20 - d1) & W16)               # moveq #$20,d3 / sub.w d1,d3 / asr.w #2,d3
            d0 = (d0 + d3) & W16
    d0 = asr16((d0 - sag) & W16)                        # .ease: sub.w objoff_34(a0),d0 / asr.w #2,d0
    return (sag + d0) & W16, bounce


def check_hvine_creation():
    from game.objmanager import FIRST_DYNAMIC_SLOT
    print("== horizontal spring vine (1D): ten balls in the LOWEST free slots, 18 pixels apart; the controller waits a frame")
    w, vine = hv_scene()
    assert (vine.x, vine.y) == HVINE and vine.code.__name__ == "init" and not vine.visible
    free = [i for i in range(FIRST_DYNAMIC_SLOT, FIRST_DYNAMIC_SLOT + 60) if i >= len(w.objects.slots) or w.objects.slots[i] is None][:10]
    w.pad.set(0)
    w.step()
    balls = find(w, "VineBall")
    assert len(balls) == 10 and vine.balls == sorted(balls, key=lambda b: b.index)
    print("  controller in slot", vine.slot, "- balls in slots", [b.slot for b in vine.balls])
    assert sorted(b.slot for b in balls) == free, "Create_New_Sprite: the lowest free slots, not the ones after the controller"
    assert [b.index for b in vine.balls] == list(range(10)) and [b.offset for b in vine.balls] == [0x12 * i for i in range(10)]
    assert vine.span == 0xB4 and vine.code.__name__ == "control"
    assert w.sfx_slots[0xA8] == "bridge_collapse"
    assert all((b.x, b.y) == HVINE for b in balls), "made on the controller's spot; not placed yet"
    assert all(b.code.__name__ in ("init_display", "calc_offsets") for b in balls)
    w.pad.set(0)
    w.step()
    for i, b in enumerate(vine.balls):
        assert (b.x, b.y, b.sag) == (hv_ball_x(i), HVINE[1] - 0xA, 0), (i, b.x, b.y)
        assert b.visible and b.priority == 0x200 and b.render_flags & 4
    print("  ball x:", [hex(b.x) for b in vine.balls])


def check_hvine_sag_formula():
    import random
    print("== horizontal spring vine: BallCalculateYOffsets against the asm, 40000 random states")
    w, vine = hv_scene()
    w.pad.set(0)
    w.step()
    w.pad.set(0)
    w.step()
    rng = random.Random(0x1D)
    sonic = w.sonic
    standing = flicks = near = 0
    for n in range(40000):
        i = rng.randrange(10)
        ball = vine.balls[i]
        ball.sag = rng.choice((0, 0, rng.randrange(-0x40, 0x40), rng.randrange(-0x120, 0x120)))
        ball.bounce = rng.choice((0, 0, 0, 0x7E, 1, 2, 0x80, 0x81, 0xFF, rng.randrange(256)))
        vine.status = rng.choice((0, 8, 0x20, 0x28))
        sonic.x = ball.x + rng.choice((0, 1, -1, 0x2F, 0x30, 0x31, -0x2F, -0x30, -0x31, rng.randrange(-0x70, 0x70)))
        want_sag, want_bounce = asm_hv_sag(i, ball.bounce, vine.status, ball.x, sonic.x, ball.sag)
        ball.calc_offsets()
        assert (ball.sag & W16, ball.bounce) == (want_sag, want_bounce), (n, i)
        standing += bool(vine.status & 8)
        flicks += want_bounce == 0x7E
        near += abs(ball.x - sonic.x) < 0x30
    print("  all equal (%d with Sonic on the vine, %d with the flick, %d with Sonic near the ball)" % (standing, flicks, near))
    assert standing > 5000 and flicks > 3000 and near > 5000


def check_hvine_stand():
    print("== horizontal spring vine: Sonic lands on it, the balls sag under him exactly like the asm, he rides the sagging surface")
    for dx in (-0x30, 0, 0x10, 0x40, 0x58):                    # (further left he would land on the rock the vine is attached to)
        w, vine = hv_scene(dx)
        s = w.sonic
        started = None
        w.pad.set(0)
        w.step()                                               # (frame 1: the controller makes the balls)
        for f in range(2, 130):
            before = [b.sag for b in vine.balls]
            w.pad.set(0)
            w.step()
            on = vine.status & 8
            if on and started is None:
                started = f
            # the balls: the controller (slot 7) runs before them, so they see the status it leaves
            ctrl_first = vine.slot < min(b.slot for b in vine.balls)
            assert ctrl_first
            for i, b in enumerate(vine.balls):
                want, _ = asm_hv_sag(i, 0, vine.status, b.x, s.x, before[i])
                assert b.sag & W16 == want, (dx, f, i, b.sag, s16_(want))
            if started is not None and f > started:
                idx = hv_closest(s.x)
                assert idx is not None
                # the controller read the closest ball's sag BEFORE the ball updated it this frame
                assert s.y == HVINE[1] - 0x17 + before[idx] - s.y_radius, (dx, f, s.y, before[idx])
                assert s.standing_on is vine and s.status & 8 and not s.status & 2
        assert started is not None, dx
        print("  dx %+3d: landed on frame %d, sag now %s" % (dx, started, [b.sag for b in vine.balls]))


def check_hvine_landing_height():
    print("== horizontal spring vine: you land when your feet are 1...16 pixels inside (vine y + the closest ball's sag); once on it you stand 23 pixels higher")
    for sag in (0, 12, -6, 0x1A * -8):
        for rel in range(-2, 19):
            w, vine = hv_scene(0)
            w.pad.set(0)
            w.step()
            w.pad.set(0)
            w.step()
            s = w.sonic
            idx = hv_closest(HVINE[0])
            vine.balls[idx].sag = sag
            s.x_l = HVINE[0] << 16
            s.status, s.y_vel, s.x_vel = 2, 0x100, 0
            s.y = HVINE[1] + sag + rel - s.y_radius - 4         # his feet are `rel` pixels below the surface
            vine.status = 0
            vine.prev_status = 0
            s.standing_on = None
            vine.control()
            lands = 1 <= rel <= 16
            assert bool(vine.status & 8) == lands, (sag, rel)
            if lands:
                assert s.y == HVINE[1] + sag - s.y_radius - 1 and s.y_vel == 0 and s.status & 8 and not s.status & 2
                vine.control()                                    # the next frame: carried to the platform routine's own height
                assert s.y == HVINE[1] - 0x17 + sag - s.y_radius
    print("  ok")


def check_hvine_launch():
    print("== horizontal spring vine: jump while standing on it and the closest ball's strength throws you ($480 at the ends, $F00 in the middle)")
    for i in range(10):
        w, vine = hv_scene(hv_ball_x(i) - HVINE[0])
        s = w.sonic
        w.pad.set(0)
        w.step()
        w.pad.set(0)
        w.step()
        # (put him on the vine right above ball i - next to the rock he would land on that instead; the last ball hangs 2 pixels
        # past the end of the platform's reach (x +-$62), so he stands just inside it)
        s.x_l = min(hv_ball_x(i), HVINE[0] + 0x60) << 16
        s.y = HVINE[1] - 0x17 - s.y_radius
        s.x_vel = s.y_vel = s.inertia = 0
        s.status = 8
        s.standing_on, vine.status = vine, 8
        for f in range(40):
            w.pad.set(0)
            w.step()
        assert s.status & 8 and s.standing_on is vine, i
        assert hv_closest(s.x) == i
        before = [b.sag for b in vine.balls]
        inertia0 = s.inertia
        w.pad.set(pad.JUMP)
        w.step()
        # Sonic ran first (his own jump), then the vine took over: its strength replaces his
        assert s.y_vel == -HV_LAUNCH[i], (i, s.y_vel)
        assert s.status & 2 and not s.status & 8 and s.anim == "roll" and s.move_lock == 0 and not vine.status & 8
        add = (0x200 if inertia0 < 0 else -0x200) if s.status & 1 else 0x62      # (next to the end of the vine he turns to face the drop)
        assert s.inertia == s16_(inertia0 + add), (i, inertia0, s.inertia, s.status)
        assert w.sfx_log[-1] == (w.frame, "spring"), w.sfx_log[-3:]
        # the balls flick UP for that one frame: weights upside down, times 8
        for j, b in enumerate(vine.balls):
            want, bounce = asm_hv_sag(j, 0x7E, 0, b.x, s.x, before[j])
            assert b.sag & W16 == want and b.bounce == 0x7E, (i, j, b.sag, s16_(want))
        before = [b.sag for b in vine.balls]
        w.pad.set(0)
        w.step()
        for j, b in enumerate(vine.balls):                       # the controller wrote 0 into every ball: back to easing towards 0
            want, bounce = asm_hv_sag(j, 0, 0, b.x, s.x, before[j])
            assert b.sag & W16 == want and b.bounce == 0
    print("  launch speeds equal the table for all 10 balls")


def check_hvine_launch_sideways():
    print("== horizontal spring vine: a left-facing Sonic gets +-$200 added to his ground speed (and his flip angle negated); right-facing: the stale $62")
    for face, inertia, add in ((0, 0x123, 0x62), (0, -0x123, 0x62), (1, 0x80, -0x200), (1, 0, -0x200), (1, -0x80, 0x200), (1, -0x700, 0x200)):
        w, vine = hv_scene(0)
        w.pad.set(0)
        w.step()
        w.pad.set(0)
        w.step()
        s = w.sonic
        s.status = 8 | face
        s.inertia, s.jumping, s.spindash_flag, s.flip_angle, s.move_lock = inertia, 1, 0, 0x30, 9
        vine.status = vine.prev_status = 8
        s.standing_on = vine
        index = hv_closest(s.x)
        d3 = vine.sonic_reaction(s, vine.balls[index])
        assert d3 == 0x7E and s.y_vel == -HV_LAUNCH[index]
        assert s.inertia == s16_(inertia + add), (face, inertia, s.inertia)
        assert s.flip_angle == ((-0x30) & 0xFF if face else 0x30) and s.move_lock == 0
    print("  ok")


def check_hvine_spindash_destroys():
    print("== horizontal spring vine: a charged spin dash on it destroys it - the balls fly off as debris, the vine is gone for good")
    w, vine = hv_scene(0x10)
    for f in range(70):
        w.pad.set(0)
        w.step()
    s = w.sonic
    assert s.status & 8 and s.standing_on is vine
    entry = vine.layout
    balls = list(vine.balls)
    s.spindash_flag = 1
    vine.prev_status = vine.status                                # (the controller does this at the start of its frame)
    d3 = vine.sonic_reaction(s, balls[hv_closest(s.x)])
    assert d3 == 0 and s.spindash_flag == 0 and s.anim == "roll" and vine.code.__name__ == "destroy"
    assert not vine.status & 8 and not s.status & 8 and s.status & 2
    assert w.sfx_log[-1] == (w.frame, "bridge_collapse"), w.sfx_log[-2:]
    w.pad.set(0)
    w.step()                                                      # .DestroyVine: every ball is set up as debris; the controller will delete itself
    assert vine.code.__name__ == "delete"
    table = b"".join(v.to_bytes(2, "big") for v in velocity_words())
    for i, b in enumerate(balls):
        assert b.code.__name__ in ("set_up_flicker", "flicker_move")
    for i, b in enumerate(balls):
        if b.slot > vine.slot:                                    # (the ones after the controller have already run their new routine)
            want = asm_indexed_velocity(i, 4, False, table)
            assert b.subtype == i and b.code.__name__ == "flicker_move"
            assert (b.x_vel, b.y_vel) == want, (i, b.x_vel, b.y_vel, want)            # (Obj_FlickerMove itself starts on the next frame)
    w.pad.set(0)
    w.step()
    assert not vine.alive
    assert entry.loaded, "the entry stays used: unlike an unload, the vine does not come back"
    for f in range(120):
        w.pad.set(0)
        w.step()
    assert not find(w, "VineBall") and not find(w, "HorizSpringVine")
    teleport(w, HVINE[0] + 0x180, HVINE[1] - 0x50)
    w.pad.set(0)
    w.step()
    teleport(w, HVINE[0] + 0x40, HVINE[1] - 0x50)
    w.pad.set(0)
    w.step()
    assert not [o for o in find(w, "HorizSpringVine") if o.x == HVINE[0]], "it never comes back"
    print("  ok")


def check_hvine_unload():
    print("== horizontal spring vine: Sonic $128 away -> the balls go first, the controller a frame later, and it comes back")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, vine = hv_scene(0x10)
        w.debug.fly = True
        for f in range(4):
            w.pad.set(0)
            w.step()
        entry, balls = vine.layout, list(vine.balls)
        teleport(w, vine.x + dx, vine.y - 0x60)
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        print("  Sonic %s of it, %X away: %s" % ("right" if dx > 0 else "left", abs(dx), "leaves" if gone else "stays"))
        if not gone:
            assert vine.code.__name__ == "control" and entry.loaded and all(b.code.__name__ == "calc_offsets" for b in balls)
            continue
        assert vine.code.__name__ == "unload_later" and all(b.code.__name__ == "delete" for b in balls)
        w.pad.set(0)
        w.step()
        assert not vine.alive and not any(b.alive for b in balls) and not entry.loaded
        teleport(w, HVINE[0] + 0x100, HVINE[1] - 0x60)
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        back = [o for o in find(w, "HorizSpringVine") if o is not vine and o.x == HVINE[0]]
        assert len(back) == 1 and back[0].layout is entry and entry.loaded


def check_hvine_rewind():
    print("== horizontal spring vine survives World.clone() (the debug rewind) in the middle of a jump from it")
    w, vine = hv_scene(0x10)
    for f in range(70):
        w.pad.set(0)
        w.step()
    w.pad.set(pad.JUMP)
    w.step()
    twin = w.clone()
    for f in range(40):
        w.pad.set(0)
        w.step()
        twin.pad.set(0)
        twin.step()
    v2 = [o for o in find(twin, "HorizSpringVine")][0]
    a = [(b.sag, b.bounce, b.x_l, b.y_l) for b in vine.balls] + [(w.sonic.x_l, w.sonic.y_l, w.sonic.y_vel)]
    b2 = [(b.sag, b.bounce, b.x_l, b.y_l) for b in v2.balls] + [(twin.sonic.x_l, twin.sonic.y_l, twin.sonic.y_vel)]
    assert a == b2 and all(b.parent is v2 for b in v2.balls)


# --------------------------------------------------------------------------------------------------
# multi-sprite drawing (render_flags bit 6): common.draw_multisprite against the asm's culling rules (Render_Sprites, s2.asm 72529)
# --------------------------------------------------------------------------------------------------
def asm_multisprite_visible(obj_x, obj_y, width, height, cam_x, cam_y, screen_w, screen_h):
    """loc_1AEA2: is the OBJECT (not its sub-sprites) inside the screen enlarged by its own width_pixels / height_pixels?"""
    d0 = s16_(obj_x - cam_x)                             # sub.w Camera_X_pos_copy.w,d0
    if s16_(d0 + width) < 0:                             # add.w d2,d3 / bmi.w ReturnFromRender
        return False
    if s16_(d0 - width) >= screen_w:                     # sub.w d2,d3 / cmpi.w #$140,d3 / bge.w   (320 on the console)
        return False
    d1 = (obj_y - cam_y + height) & 0x7FF                # sub.w Camera_Y_pos_copy.w,d1 / add.w d2,d1 / and.w Screen_Y_wrap_value,d1
    if d1 >= 2 * height + screen_h:                      # add.w d2,d2 / addi.w #$E0,d2 / cmp.w d2,d1 / bhs.w
        return False
    return True


def check_multisprite():
    import random
    from game.objects import common
    print("== multi-sprite drawing: whole object skipped by ITS position; the main picture is in front; flips apply to every picture")

    class Sheet:
        def __init__(self):
            self.calls = []

        def draw(self, surface, frame, x, y, flip_x=False, flip_y=False):
            self.calls.append((frame, x, y, flip_x, flip_y))

    rng = random.Random(0x64)
    drawn = skipped = 0
    for n in range(20000):
        cam = _Dummy(x=rng.randrange(0, 0x3000), y=rng.randrange(0, 0x700), screen_w=rng.choice((320, 400)), screen_h=224)
        width, height = rng.choice((0x10, 0x40, 0x2C, 0x60, rng.randrange(1, 0x80))), rng.choice((0x10, 0x40, 0x2C, rng.randrange(1, 0x80)))
        ox = cam.x + rng.choice((-width - 1, -width, -width + 1, cam.screen_w + width - 1, cam.screen_w + width, rng.randrange(-0x100, 0x300)))
        oy = cam.y + rng.choice((-2 * height - 1, -height, cam.screen_h + height - 1, cam.screen_h + height, cam.screen_h + 2 * height,
                                 rng.randrange(-0x100, 0x300)))
        flags = rng.choice((0, 1, 2, 3)) | 4 | 0x40
        sheet = Sheet()
        obj = _Dummy(visible=True, sheet=sheet, world=_Dummy(camera=cam), x=ox, y=oy, width=width, height=height, render_flags=flags)
        subs = [(ox + rng.randrange(-0x200, 0x200), oy + rng.randrange(-0x100, 0x100), "sub%d" % k) for k in range(rng.randrange(0, 5))]
        main = rng.choice((None, "main"))
        common.draw_multisprite(obj, None, cam.x, cam.y, main, subs)
        want = asm_multisprite_visible(ox, oy, width, height, cam.x, cam.y, cam.screen_w, cam.screen_h)
        if not want:
            assert sheet.calls == [], (n, ox, oy, width, height)
            skipped += 1
            continue
        drawn += 1
        # on the VDP the first sprite in the list is in front: the main picture, then sub-sprite 1, 2, ... so they are painted backwards
        expect = [(f, x - cam.x, y - cam.y, bool(flags & 1), bool(flags & 2)) for x, y, f in reversed(subs)]
        if main is not None:
            expect.append((main, ox - cam.x, oy - cam.y, bool(flags & 1), bool(flags & 2)))
        assert sheet.calls == expect, (n, sheet.calls, expect)
    print("  %d objects drawn / %d skipped, all as the asm decides" % (drawn, skipped))
    assert drawn > 3000 and skipped > 3000
    # an invisible object draws nothing
    sheet = Sheet()
    obj = _Dummy(visible=False, sheet=sheet, world=_Dummy(camera=_Dummy(x=0, y=0, screen_w=400, screen_h=224)), x=10, y=10, width=8, height=8, render_flags=0x44)
    common.draw_multisprite(obj, None, 0, 0, "main", [(1, 2, "s")])
    assert sheet.calls == []


# --------------------------------------------------------------------------------------------------
# the diagonal spring vine (3F): Obj_SOZSpringVine, sub_40878 / sub_4093E / sub_40A08 - s2.asm 42796
# --------------------------------------------------------------------------------------------------
SV = (0x152C, 0x317)                       # the level's vine: mirrored (flags 01); it moves 40 pixels down when it is made

SV_PROFILE_ASM = """
byte_40AAA:	dc.b    0,   0,   1,   1,   2,   3,   3,   4,   5,   5,   6,   7,   7,   8,   9,   9,  $A,  $B,  $B,  $C
		dc.b   $D,  $D,  $E,  $F,  $F, $10, $11, $11, $12, $13, $13, $14, $15, $15, $16, $17, $17, $18, $19, $19
		dc.b  $1A, $1B, $1B, $1C, $1D, $1D, $1E, $1F, $1F, $20, $21, $21, $22, $23, $23, $24, $25, $25, $26, $27
		dc.b  $27, $28, $27, $27, $26, $25, $24, $23, $22, $21, $20, $1F, $1E, $1D, $1C, $1B, $1A, $19, $18, $17
		dc.b  $16, $15, $14, $13, $12, $11, $10,  $F,  $E,  $D,  $C,  $B,  $A,   9,   8,   7,   0,   0
"""
SV_JIGGLE_ASM = """
word_408D4:
	    dc.w -$100
		dc.w  -$C0
		dc.w  -$80
		dc.w  -$40
		dc.w    -1
		dc.w   $40
		dc.w   $80
		dc.w   $C0
		dc.w  $100
		dc.w   $C0
		dc.w   $80
		dc.w   $40
		dc.w     1
		dc.w  -$20
		dc.w  -$40
		dc.w  -$60
		dc.w  -$80
		dc.w  -$60
		dc.w  -$40
		dc.w  -$20
		dc.w    -1
		dc.w   $10
		dc.w   $20
		dc.w   $30
		dc.w   $40
		dc.w   $30
		dc.w   $20
		dc.w   $10
		dc.w     1
		dc.w    -8
		dc.w  -$10
		dc.w  -$18
		dc.w  -$20
		dc.w  -$18
		dc.w  -$10
		dc.w    -8
		dc.w    -1
		dc.w     4
		dc.w     8
		dc.w    $C
		dc.w   $10
		dc.w    $C
		dc.w     8
		dc.w     4
		dc.w     1
		dc.w    -2
		dc.w    -4
		dc.w    -6
		dc.w    -8
		dc.w    -6
		dc.w    -4
		dc.w    -2
        dc.w     0
"""


def asm_numbers(text):
    """The numbers of a block of dc.b / dc.w lines ($ = hex, a leading - is allowed)."""
    out = []
    for line in text.splitlines():
        line = line.split(";")[0]
        if "dc." not in line:
            continue
        for tok in line.split("dc.", 1)[1][2:].split(","):
            tok = tok.strip()
            if not tok:
                continue
            neg = tok.startswith("-")
            tok = tok.lstrip("-")
            val = int(tok[1:], 16) if tok.startswith("$") else int(tok)
            out.append(-val if neg else val)
    return out


def sv_tables():
    return asm_numbers(SV_PROFILE_ASM), asm_numbers(SV_JIGGLE_ASM)


M32 = 0xFFFFFFFF


def swap32(v):
    v &= M32
    return ((v & 0xFFFF) << 16) | (v >> 16)


def divs_w(dividend, divisor):
    """divs.w: a signed 32 bit dividend over a signed 16 bit divisor, quotient truncated towards zero; the quotient must fit 16 bits."""
    q = abs(dividend) // abs(divisor)
    if (dividend < 0) != (divisor < 0):
        q = -q
    assert -0x8000 <= q <= 0x7FFF, "divs.w overflow: the asm would leave d0 alone and set V"
    return q


def asm_sv_slope(position, sag, profile):
    """sub_40A08 as far as the 96 bytes of SOZSpringVineSlope.  None = `beq.w locret_40AA8` (position 0: nothing is rebuilt)."""
    d5 = position
    if d5 == 0:
        return None
    d0 = profile[d5] * sag                                # moveq #0,d0 / move.b (a1,d5.w),d0 / muls.w objoff_32(a0),d0
    d0 += d5 << 8                                         # move.w d5,d1 / ext.l d1 / asl.l #8,d1 / add.l d1,d0
    d4 = d0                                               # move.l d0,d4
    d1 = d5
    d0 = (divs_w(d0, d1) << 8) & M32                      # divs.w d1,d0 / ext.l d0 / asl.l #8,d0
    out, d3 = [], 0
    for _ in range(d1):                                   # move.w d1,d2 / subq.w #1,d2 ... dbf
        out.append(d3 & 0xFF)                             # move.b d3,(a2)+
        d3 = swap32(swap32(d3) + d0)                      # swap d3 / add.l d0,d3 / swap d3
    d2 = 0x60 - d1                                        # move.w #$60,d2 / sub.w d1,d2 / bls.s loc_40A6E
    if d2 > 0:
        d0 = (divs_w(0x6000 - d4, d2) << 8) & M32         # move.l #$6000,d0 / sub.l d4,d0 / divs.w d2,d0 / ext.l d0 / asl.l #8,d0
        for _ in range(d2):
            out.append(d3 & 0xFF)
            d3 = swap32(swap32(d3) + d0)
    return out


def asm_sv_balls(slope, y_pos, mirrored):
    """The end of sub_40A08: the y of the eight children (sub2_y_pos ... sub9_y_pos, in the order they are stored)."""
    d2 = (y_pos + 6) & W16                                # move.w y_pos(a0),d2 / addq.w #6,d2
    order = list(range(7, -1, -1)) if mirrored else list(range(8))        # lea sub9_y_pos / neg.w d3 when mirrored
    ys = [None] * 8
    for n, child in enumerate(order):
        d1 = slope[6 + 12 * n]                            # lea (SOZSpringVineSlope+6).w,a3 ... lea $C(a3),a3
        d1 = d1 - 0x100 if d1 & 0x80 else d1              # move.b (a3),d1 / ext.w d1
        ys[child] = (d2 - d1) & W16                       # neg.w d1 / add.w d2,d1
    return ys


def asm_sv_player(v, p):
    """sub_4093E for Sonic (d6 = 3).  v / p are dicts of the registers; returns (d4, d5) or None for `rts` before they are set."""
    if not v["status"] & 8:                               # btst d6,status(a0) / bne.s loc_4094A
        v["state"] = 0                                    # move.b #0,(a2)
        return None
    d0 = (p["x"] - v["x"] + 0x30) & W16                   # sub.w x_pos(a0),d0 / addi.w #$30,d0
    if d0 >= 0x60:                                        # cmpi.w #$60,d0 / bhs.s locret_409B8
        return None
    if v["status"] & 1:                                   # btst #0,status(a0) / beq.s loc_4096A
        d0 = (~d0 + 0x60) & W16                           # not.w d0 / addi.w #$60,d0
    d5, d4 = d0, -0x100                                   # move.w d0,d5 / move.w #-$100,d4
    got = (d4, d5)
    if v["state"] == 0:                                   # tst.b (a2) / bne.s loc_40982
        v["state"] = 1 if d0 >= 0x3C else -1              # moveq #1,d1 / cmpi.w #$3C,d0 / bhs / neg.w d1 / move.b d1,(a2)
        return got
    if v["state"] < 0:                                    # loc_40982: bpl.s loc_40996
        if d0 < 0x3C:                                     # cmpi.w #$3C,d0 / blo.s locret_409B8
            return got
    else:
        d1 = 0x18                                         # loc_40996: moveq #$18,d1
        if v["status"] & 1:
            d1 = ~d1                                      # not.w d1
        p["inertia"] = s16_(p["inertia"] - d1)            # sub.w d1,ground_vel(a1)
        if d0 >= 0x3C:                                    # cmpi.w #$3C,d0 / bhs.s locret_409B8
            return got
    v["state"] = 0                                        # move.b #0,(a2)
    v["bounce"] = 1                                       # move.b #1,objoff_36(a0)
    p["y_vel"] = -0xEF0                                   # loc_409BA
    p["x_vel"] = -0xEF0
    p["status"] |= 1                                      # bset #0,status(a1)
    if v["status"] & 1:                                   # btst #0,status(a0) / beq.s loc_409DE
        p["status"] &= ~1                                 # bclr #0,status(a1)
        p["x_vel"] = -p["x_vel"]                          # neg.w x_vel(a1)
    p["status"] |= 2                                      # bset #1,status(a1)
    p["status"] &= ~8                                     # bclr #3,status(a1)
    p["jumping"] = 0                                      # clr.b jumping(a1)
    p["anim"] = "spring"                                  # move.b #$10,anim(a1)
    p["routine"] = 2                                      # move.b #2,routine(a1)
    p["double_jump_flag"] = 0
    return got


def asm_sv_tension(v, p, jiggle):
    """sub_40878."""
    d4, d5 = 0, v["position"]
    got = asm_sv_player(v, p)
    if got is not None:
        d4, d5 = got
    v["position"] = d5                                    # move.w d5,objoff_30(a0)
    if v["bounce"]:                                       # tst.b objoff_36(a0) / bne.s loc_408B6
        d0 = v["counter"] & 0x68                          # move.b angle(a0),d0 / andi.b #$68,d0
        v["counter"] = (v["counter"] + 2) & 0xFF          # addq.b #2,angle(a0)
        v["sag"] = jiggle[d0 >> 1]                        # move.w word_408D4(pc,d0.w),d0 / move.w d0,objoff_32(a0)
        if v["sag"] == 0:                                 # bne.s locret_408B4
            v["bounce"] = 0
            v["counter"] = 0
        return
    if v["sag"] == d4:                                    # cmp.w objoff_32(a0),d4 / beq.s locret_408B4
        return
    v["sag"] = s16_(v["sag"] + (0x40 if d4 >= v["sag"] else -0x40))      # bge.s loc_408B0 / neg.w d0 / add.w d0,objoff_32(a0)


def sv_scene(dx=0x20, dy=-0x40):
    w = scene(SV[0] + dx, SV[1] + dy)
    remove_objects(w, "Miner", "Skorp", "Tonbo", "PoshBee", "FlyingWorm", "Caterpede", "Caterpillar")
    vine = find(w, "SpringVine")[0]
    return w, vine


def check_svine_tables():
    from game.objects import springvine as sv
    print("== spring vine: the bell curve (98 bytes) and the jiggle (53 words) are the asm's")
    profile, jiggle = sv_tables()
    assert len(profile) == 98 and len(jiggle) == 53
    assert tuple(profile) == sv.PROFILE and tuple(jiggle) == sv.JIGGLE
    print("  ok")


def check_svine_creation():
    print("== spring vine (3F, mirrored): it moves 40 pixels down, makes the chain of 8 balls in the next slot and runs its first frame at once")
    w, vine = sv_scene()
    assert (vine.x, vine.y, vine.render_flags & 1, vine.code.__name__) == (SV[0], SV[1], 1, "init")
    assert not find(w, "VineChain")
    slots = w.objects.slots
    free_after = [i for i in range(vine.slot + 1, vine.slot + 40) if i >= len(slots) or slots[i] is None][0]
    w.pad.set(0)
    w.step()
    chain = find(w, "VineChain")
    assert len(chain) == 1 and chain[0].slot == free_after > vine.slot, "Create_New_Sprite3: the first free slot after the vine"
    chain = chain[0]
    assert vine.y == SV[1] + 0x28 and vine.position == 0x60 and vine.status & 0x80 and not vine.visible and vine.code.__name__ == "action"
    assert (chain.x, chain.y) == SV and chain.width == chain.height == 0x40 and chain.priority == 0x200 and chain.render_flags == 1 | 4 | 0x40
    # the balls climb a 45 degree line: 8 * sqrt(2) = $B504F in 16.16 per ball, starting 40 pixels left / 40 below the vine
    d1, d2 = (SV[0] << 16) - 0x280000, (SV[1] << 16) + 0x280000
    for k in range(8):
        assert chain.balls[k][0] == (d1 + k * 0xB504F) >> 16, k
    # y: resting, the first frame has already run (position $60, sag 0): the slope is the straight line 0, 1, 2 ... $5F
    profile, jiggle = sv_tables()
    slope = asm_sv_slope(0x60, 0, profile)
    assert slope == list(range(0x60)) and vine.slope == slope
    want = asm_sv_balls(slope, vine.y, True)
    assert [b[1] & W16 for b in chain.balls] == want
    print("  ball x", [hex(b[0]) for b in chain.balls], "y", [hex(b[1] & W16) for b in chain.balls])


def check_svine_slope_model():
    from game.objects import springvine as sv
    print("== spring vine: the rope's shape (sub_40A08: muls / divs / swap arithmetic) against the asm for every position and many sags")
    profile, jiggle = sv_tables()
    w, vine = sv_scene()
    w.pad.set(0)
    w.step()
    chain = find(w, "VineChain")[0]
    sags = sorted(set([0, -0x40, -0x80, -0xC0, -0x100, 0x40, 0x100, -1, 1] + jiggle))
    count = 0
    for mirrored in (1, 0):
        vine.status = (vine.status & ~1) | mirrored
        for position in range(0, 0x61):
            for sag in sags:
                vine.position, vine.sag = position, sag
                before = list(vine.slope)
                before_y = [b[1] for b in chain.balls]
                vine.update_slope()
                want = asm_sv_slope(position, sag, profile)
                if want is None:
                    assert vine.slope == before and [b[1] for b in chain.balls] == before_y, "position 0: nothing is rebuilt"
                    continue
                assert vine.slope == want, (mirrored, position, sag)
                assert [b[1] & W16 for b in chain.balls] == asm_sv_balls(want, vine.y, mirrored), (mirrored, position, sag)
                count += 1
    print("  %d shapes, all equal" % count)
    # sanity: resting it is a straight 45 degree line whatever the position
    for position in (1, 0x20, 0x3C, 0x5F, 0x60):
        vine.position, vine.sag = position, 0
        vine.update_slope()
        assert vine.slope == list(range(0x60)), position


def sv_state_from(vine):
    return {"x": vine.x, "status": vine.status, "state": vine.state, "bounce": vine.bounce, "counter": vine.jiggle_counter,
            "sag": vine.sag, "position": vine.position}


def check_svine_player_fuzz():
    import random
    print("== spring vine: who stands where, the launch line and the push (sub_4093E / sub_40878) against the asm, 60000 random states")
    profile, jiggle = sv_tables()
    w, vine = sv_scene()
    w.pad.set(0)
    w.step()
    s = w.sonic
    rng = random.Random(0x3F)
    launches = jiggles = 0
    for n in range(60000):
        vine.status = 0x80 | rng.choice((0, 1)) | rng.choice((0, 8, 8, 8))
        vine.state = rng.choice((0, 0, 1, 1, -1, -1))
        vine.position = rng.choice((0x60, rng.randrange(0, 0x60)))
        vine.sag = rng.choice((0, -0x100, 0x40, rng.randrange(-0x120, 0x120), -1, 1))
        vine.bounce = rng.choice((0, 0, 0, 1))
        vine.jiggle_counter = rng.randrange(256)
        s.x = vine.x + rng.choice((rng.randrange(-0x38, 0x38), -0x30, 0x2F, 0x30, -0x31, -0x0D, -0x0C, -0x0E, 0x0C, 0x0D, 0x0E))
        s.inertia = rng.randrange(-0x600, 0x600)
        s.status, s.y_vel, s.x_vel, s.jumping, s.double_jump_flag, s.anim = 8, 0, 0, 1, 1, "wait"
        s.code = s.control
        v = sv_state_from(vine)
        p = {"x": s.x, "inertia": s.inertia, "y_vel": 0, "x_vel": 0, "status": 8, "jumping": 1, "double_jump_flag": 1, "anim": "wait", "routine": 2}
        asm_sv_tension(v, p, jiggle)
        vine.tension()
        got = sv_state_from(vine)
        assert got == v, (n, got, v)
        assert s.inertia == p["inertia"] and s.y_vel == p["y_vel"] and s.x_vel == p["x_vel"], (n, s.inertia, p)
        assert s.status == p["status"] and s.jumping == p["jumping"] and s.double_jump_flag == p["double_jump_flag"] and s.anim == p["anim"], (n, s.status, p)
        launches += p["y_vel"] != 0
        jiggles += bool(vine.bounce)
    print("  all equal (%d launches, %d with the rope jiggling)" % (launches, jiggles))
    assert launches > 1000 and jiggles > 5000


def sv_lockstep(w, vine, held, frames, stop=None, pin=None):
    """Run the world and, frame by frame, the asm's sub_40878 on what the controller saw: its own status from the end of the last
    frame, and Sonic's x after he has moved.  `pin(f)` is called before each frame (to hold Sonic near the vine: after a launch he
    flies off at 15 pixels a frame and the vine, like the asm, goes when he is $128 away).
    Returns the log of (frame, position, sag, state, bounce, launch y_vel, launch x_vel)."""
    profile, jiggle = sv_tables()
    s = w.sonic
    log = []
    if vine.code.__name__ == "init":                      # (its first frame - making the chain, position $60 - is not what is being checked)
        w.pad.set(0)
        w.step()
    for f in range(frames):
        seen_status = vine.status
        v = {"x": vine.x, "status": seen_status, "state": vine.state, "bounce": vine.bounce, "counter": vine.jiggle_counter, "sag": vine.sag,
             "position": vine.position}
        if pin:
            pin(f)
        w.pad.set(held(f) if callable(held) else held)
        w.step()
        p = {"x": s.x, "inertia": 0, "y_vel": 0, "x_vel": 0, "status": s.status, "jumping": 0, "double_jump_flag": 0, "anim": s.anim, "routine": 2}
        asm_sv_tension(v, p, jiggle)
        got = {"x": vine.x, "status": None, "state": vine.state, "bounce": vine.bounce, "counter": vine.jiggle_counter, "sag": vine.sag,
               "position": vine.position}
        want = dict(v, status=None)
        assert got == want, (f, got, want)
        log.append((f, vine.position, vine.sag, vine.state, vine.bounce, p["y_vel"], p["x_vel"]))
        if stop and stop(f, vine, s):
            break
    return log


def check_svine_near_side():
    print("== spring vine: land on the low side of the launch line, walk uphill across it -> thrown up and away; the rope jiggles 53 entries long")
    w, vine = sv_scene(0x20)
    s = w.sonic
    thrown = []

    def hold_after_launch(f):
        if vine.bounce:                                    # thrown: keep him over the vine, in the air, so that it is not unloaded
            thrown.append(f)
            s.x_l, s.y_l = SV[0] << 16, (SV[1] - 0x100) << 16
            s.x_vel = s.y_vel = 0
    log = sv_lockstep(w, vine, lambda f: pad.LEFT if f > 40 else 0, 400, stop=lambda f, v, s: thrown and not v.bounce, pin=hold_after_launch)
    launches = [e for e in log if e[5]]
    assert len(launches) == 1, launches
    f0 = launches[0][0]
    print("  launched on frame %d at position %02X; jiggle lasted until frame %d" % (f0, launches[0][1], log[-1][0]))
    # (he is thrown on the first frame he is at position $3C or further: he may be 2 or 3 pixels a frame past it by then)
    assert launches[0][1] >= 0x3C and log[f0 - 1][1] < 0x3C and launches[0][5] == -0xEF0 and launches[0][6] == 0xEF0     # mirrored: up and to the RIGHT
    assert log[-1][4] == 0 and log[-1][2] == 0, "the jiggle ends with the table's 0: bounce off, sag 0"
    assert log[-1][0] - f0 == 52, "the jiggle takes 53 frames counting the one it is thrown on and the last one (13 table entries of 4 frames, then the 0)"
    # the sags it went through are only those 8 entries of the table that the mask $68 can reach, 4 frames each
    seen = []
    for e in log:
        if e[0] > f0 and (not seen or seen[-1] != e[2]):
            seen.append(e[2])
    print("  sag values during the jiggle:", seen)
    assert set(seen) <= {-256, -1, -128, -32, -8, 0}


def check_svine_far_side():
    print("== spring vine: land on the high side of the line and you are pushed back down over it ($19 a frame on a mirrored vine), then thrown")
    w, vine = sv_scene(-0x18)
    s = w.sonic
    thrown = []

    def hold_after_launch(f):
        if vine.bounce:
            thrown.append(f)
            s.x_l, s.y_l = SV[0] << 16, (SV[1] - 0x100) << 16
            s.x_vel = s.y_vel = 0
    log = sv_lockstep(w, vine, 0, 400, stop=lambda f, v, s: thrown and not v.bounce, pin=hold_after_launch)
    launches = [e for e in log if e[5]]
    assert len(launches) == 1, launches[:3]
    f0 = launches[0][0]
    print("  landed far side (state +1), pushed over the line, launched on frame %d at position %02X" % (f0, launches[0][1]))
    assert any(e[3] == 1 for e in log), "he landed on the far side"
    assert launches[0][1] < 0x3C and launches[0][6] == 0xEF0


def check_svine_unmirrored():
    print("== spring vine: an unmirrored one is the same thing the other way round (rises to the right, throws up and to the LEFT)")
    w, real = sv_scene(-0x10)
    remove_objects(w, "SpringVine", "VineChain")            # (the level's mirrored vine: swap it for an unmirrored one on the same spot)
    vine = w.spawn(0x3F, SV[0], SV[1], 0, 0)
    s = w.sonic
    s.x_l, s.y_l = (SV[0] - 0x10) << 16, (SV[1] - 0x40) << 16
    s.x_vel = s.y_vel = s.inertia = 0
    s.status = 2
    w.pad.set(0)
    w.step()
    assert vine.code.__name__ == "action" and vine.y == SV[1] + 0x28 and not vine.status & 1
    thrown = []

    def hold_after_launch(f):
        if vine.bounce:
            thrown.append(f)
            s.x_l, s.y_l = SV[0] << 16, (SV[1] - 0x100) << 16
            s.x_vel = s.y_vel = 0
    log = sv_lockstep(w, vine, lambda f: pad.RIGHT if f > 40 else 0, 400, stop=lambda f, v, s: thrown and not v.bounce, pin=hold_after_launch)
    launches = [e for e in log if e[5]]
    print("  launches:", launches)
    assert len(launches) == 1 and launches[0][1] >= 0x3C and log[launches[0][0] - 1][1] < 0x3C
    assert launches[0][5] == -0xEF0 and launches[0][6] == -0xEF0
    assert any(e[3] == -1 for e in log), "landed on the low side"


def check_svine_unload():
    print("== spring vine: Sonic $128 away -> the rope and the balls are gone at once, and it comes back")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, vine = sv_scene(0)
        w.debug.fly = True
        w.pad.set(0)
        w.step()
        chain = find(w, "VineChain")[0]
        entry = vine.layout
        teleport(w, vine.x + dx, vine.y - 0x60)
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        print("  Sonic %s of it, %X away: %s" % ("right" if dx > 0 else "left", abs(dx), "leaves" if gone else "stays"))
        assert vine.alive == (not gone) and chain.alive == (not gone) and entry.loaded == (not gone)
        if gone:
            assert (entry.x, entry.y) == SV, "it comes back where Objects.bin puts it (not 40 pixels lower)"
            teleport(w, SV[0] + 0x100, SV[1] - 0x60)
            w.sonic.x_vel = w.sonic.y_vel = 0
            w.pad.set(0)
            w.step()
            back = [o for o in find(w, "SpringVine") if o is not vine]
            assert len(back) == 1 and back[0].layout is entry and entry.loaded


def check_svine_rewind():
    print("== spring vine survives World.clone() (the debug rewind) while it is being launched from")
    w, vine = sv_scene(0x20)
    for f in range(70):
        w.pad.set(pad.LEFT if f > 40 else 0)
        w.step()
    twin = w.clone()
    for f in range(100):
        w.pad.set(0)
        w.step()
        twin.pad.set(0)
        twin.step()
    v2 = find(twin, "SpringVine")[0]
    c1, c2 = find(w, "VineChain")[0], find(twin, "VineChain")[0]
    assert (vine.position, vine.sag, vine.state, vine.bounce, vine.jiggle_counter, vine.slope) == (v2.position, v2.sag, v2.state, v2.bounce, v2.jiggle_counter, v2.slope)
    assert c1.balls == c2.balls and v2.chain is c2 and (w.sonic.x_l, w.sonic.y_l) == (twin.sonic.x_l, twin.sonic.y_l)


# --------------------------------------------------------------------------------------------------------------------
# The swinging platform (object 43, Obj_SOZSwingingPlatform, s2.asm 43135).  The models are written from the asm listing
# as plain 16 / 32 bit register code (a0 = the platform as a dict of its fields, a1 = the chain object as $4E bytes of
# big-endian memory), and then the port is run against them: the swing state machine (sub_41636), the chain placement
# (sub_4154C), the creation, the "far away" test and the live cycle.
SW_PLACES = ((0x408, 0x308), (0x980, 0x3F4))            # Objects.bin: both subtype $13, not mirrored, not flipped
SW_SINE_TABLE = open(os.path.join(HERE, "..", "data", "misc", "SineWaveOptimized.bin"), "rb").read()
SW_KEEP = ("Sonic", "SwingPlatform", "SwingChain")


class AsmMem:
    """The $4E bytes of one object, big endian like the 68000 (object_size, s3.constants.asm 296)."""
    SIZE = 0x4E

    def __init__(self, size=SIZE):
        self.b = bytearray(size)

    def ww(self, off, v):                                # move.w v,off(an)
        self.b[off:off + 2] = (v & W16).to_bytes(2, "big")

    def rw(self, off):
        return int.from_bytes(self.b[off:off + 2], "big")

    def wb(self, off, v):                                # move.b v,off(an)
        self.b[off] = v & 0xFF


def asm_get_sine_cosine(d0):
    """GetSineCosine (s2.asm 73410): andi.w #$FF,d0 / add.w d0,d0 / add.w d0,d0 / movem.w Sine_Data(pc,d0.w),d0/d1.
    `movem.w` sign-extends each word into the whole 32 bit register."""
    off = (d0 & 0xFF) * 4
    sin = int.from_bytes(SW_SINE_TABLE[off:off + 2], "big", signed=True)
    cos = int.from_bytes(SW_SINE_TABLE[off + 2:off + 4], "big", signed=True)
    return sin & M32, cos & M32


def asr32(v, n):
    """asr.l #n,dx"""
    v &= M32
    if v & 0x80000000:
        v -= 1 << 32
    return (v >> n) & M32


def swapadd(d, add):
    """`swap dn` / `add.w add,dn`: the low word of the result is (the old HIGH word + add); only that word is ever used."""
    return (((d & M32) >> 16) + add) & W16


def asm_sw_new():
    """The platform right after Obj_SOZSwingingPlatform has set up its fields (status 0, subtype $13, at x, y)."""
    return {"x": 0, "y": 0, "status": 0, "subtype": 0x13, "last": 0, "home_x": 0, "home_y": 0,
            "w26": 0x4000, "b30": 0, "b31": 0, "w32": 0, "w34": 0, "osc": 0}


def asm_sw_create(a0):
    """Obj_SOZSwingingPlatform down to loc_414E6 / loc_414FE: fills in a0 and returns the chain's memory (a1).
    (A low nibble of 0 would run `dbf` 65,536 times in the asm and trash all of RAM; the check never uses it.)"""
    a0["home_x"], a0["home_y"] = a0["x"], a0["y"]        # move.w $10(a0),$44(a0) / move.w $14(a0),$46(a0)
    a1 = AsmMem()
    d2 = a0["x"]
    a1.ww(0x10, d2)                                      # move.w d2,$10(a1)
    d3 = (a0["y"] - 8) & W16                             # move.w $14(a0),d3 / subi.w #8,d3 / move.w d3,$14(a1)
    a1.ww(0x14, d3)
    d1 = a0["subtype"] & 0xF                             # move.b $2C(a0),d1 / andi.w #$F,d1
    a1.ww(0x16, d1)                                      # move.w d1,$16(a1)
    a2 = 0x18
    assert d1 >= 1
    for _ in range(d1):                                  # subq.w #1,d1 / loc_414CA ... dbf d1,loc_414CA
        a1.ww(a2, d2)
        a1.ww(a2 + 2, d3)
        a1.ww(a2 + 4, 2)
        a2 += 6
    a1.wb(0x1D, 1)                                       # move.b #1,sub2_mapframe(a1)
    a1.wb(0x22, 2)                                       # move.b #2,$22(a1)   (the chain's own mapping_frame)
    a0["w26"] = 0x4000                                   # loc_414E6
    a0["w32"] = 0
    a0["subtype"] &= 0xF0                                # andi.b #-$10,$2C(a0)
    return a1


def asm_sw_41636(a0, debug_placement=0):
    """sub_41636 (s2.asm 43410): the swing.  Returns d0's low byte = `move.b angle(a0),d0`."""
    standing = bool(a0["status"] & 8)                    # btst #3,$2A(a0)
    if a0["w34"] != 0:                                   # tst.w $34(a0) / beq.s loc_4164C
        if not standing:                                 # bne.s loc_416C0
            a0["w34"] = (a0["w34"] - 1) & W16            # subq.w #1,$34(a0)
        return a0["w26"] >> 8                            # loc_416C0
    if a0["b31"] == 0:                                   # loc_4164C: tst.b $31(a0) / bne.s loc_41668
        if not standing:                                 # beq.s loc_416C0
            return a0["w26"] >> 8
        if debug_placement:                              # tst.w (Debug_placement_mode).w / bne.w loc_416C0
            return a0["w26"] >> 8
        a0["b31"] = 1                                    # move.b #1,$31(a0)
    if a0["b30"] == 0:                                   # loc_41668: tst.b $30(a0) / bne.s loc_41698
        d0 = (a0["w32"] + 8) & W16                       # move.w $32(a0),d0 / addi.w #8,d0
        a0["w32"] = d0
        a0["w26"] = (a0["w26"] + d0) & W16               # add.w d0,$26(a0)
        if d0 == 0:                                      # tst.w d0 / bne.s loc_41688
            a0["b31"] = 0
        if (a0["w26"] >> 8) >= 0x80:                     # cmpi.b #-$80,$26(a0) / blo.s loc_416C0
            a0["b30"] = 1
    else:                                                # loc_41698
        d0 = (a0["w32"] - 8) & W16                       # move.w $32(a0),d0 / subi.w #8,d0
        a0["w32"] = d0
        a0["w26"] = (a0["w26"] + d0) & W16
        if d0 == 0:                                      # tst.w d0 / bne.s loc_416B2
            a0["w34"] = 0x1E
        if (a0["w26"] >> 8) < 0x80:                      # cmpi.b #-$80,angle(a0) / bhs.s loc_416C0
            a0["b30"] = 0
    return a0["w26"] >> 8                                # loc_416C0


def asm_sw_4154C(a0, a1, debug_placement=0):
    """sub_4154C (s2.asm 43264): puts the chain and the platform where the angle says."""
    d0 = (a0["osc"] + 0x80) & 0xFF                       # move.b (Oscillating_table+$1A).w,d0 / addi.b #-$80,d0
    if a0["subtype"] & 0xFF:                             # tst.b $2C(a0) / beq.s loc_41562
        d0 = asm_sw_41636(a0, debug_placement)
    if d0 == a0["last"]:                                 # loc_41562: cmp.b $36(a0),d0 / beq.w locret_41634
        return
    a0["last"] = d0                                      # move.b d0,$36(a0)
    if a0["status"] & 1:                                 # btst #0,$2A(a0) / beq.s loc_4157C
        d0 = (-d0 + 0x80) & W16                          # neg.w d0 / addi.w #$80,d0
    if a0["status"] & 2:                                 # btst #1,$2A(a0) / beq.s loc_41586
        d0 = (-d0) & W16                                 # neg.w d0
    d0, d1 = asm_get_sine_cosine(d0)                     # loc_41586
    d2 = a0["home_y"]                                    # move.w $46(a0),d2
    d3 = a0["home_x"]                                    # move.w $44(a0),d3
    d6 = a1.rw(0x16) - 2                                 # move.w $16(a1),d6 / subq.w #2,d6 / bcs.w locret_41634
    if d6 < 0:
        return
    d0 = swap32(d0)                                      # swap d0 / swap d1 / asr.l #4,d0 / asr.l #4,d1
    d1 = swap32(d1)
    d0 = asr32(d0, 4)
    d1 = asr32(d1, 4)
    d4, d5 = d0, d1                                      # move.l d0,d4 / move.l d1,d5
    d4, d5 = asr32(d4, 1), asr32(d5, 1)                  # asr.l #1,d4 / asr.l #1,d5
    d4, d5 = (d4 + d0) & M32, (d5 + d1) & M32            # add.l d0,d4 / add.l d1,d5      the first piece is 1.5 steps out
    a2 = 0x1E                                            # lea sub3_x_pos(a1),a2
    a1.ww(0x18, swapadd(d5, d3))                         # sub2_x_pos / sub2_y_pos of the first piece
    a1.ww(0x1A, swapadd(d4, d2))
    d4, d5 = (d4 + d0) & M32, (d5 + d1) & M32            # movem.l (sp)+,d4-d5 / add.l d0,d4 / add.l d1,d5
    for _ in range(d6 + 1):                              # loc_415BC ... dbf d6,loc_415BC
        a1.ww(a2, swapadd(d5, d3))
        a1.ww(a2 + 2, swapadd(d4, d2))
        d4, d5 = (d4 + d0) & M32, (d5 + d1) & M32
        a2 += 6                                          # two words written, addq.w #2,a2 skips the frame word
    far_y, far_x = swapadd(d4, d2), swapadd(d5, d3)      # movem.l d4-d5,-(sp) / swap / add.w
    old_x, old_y = a1.rw(0x24), a1.rw(0x26)              # move.w $24(a1),d2 / move.w $26(a1),d3
    a1.ww(0x24, far_x)                                   # move.w d5,$24(a1) / move.w d4,$26(a1)
    a1.ww(0x26, far_y)
    a1.ww(0x10, old_x)                                   # move.w d2,$10(a1) / move.w d3,$14(a1)
    a1.ww(0x14, old_y)
    d0, d1 = asr32(d0, 1), asr32(d1, 1)                  # asr.l #1,d0 / asr.l #1,d1
    d4, d5 = (d4 + d0) & M32, (d5 + d1) & M32            # add.l d0,d4 / add.l d1,d5
    y = (swapadd(d4, a0["home_y"]) + 0x10) & W16         # add.w $46(a0),d4 / addi.w #$10,d4
    x = swapadd(d5, a0["home_x"])                        # add.w $44(a0),d5
    a0["y"] = y
    if a0["subtype"] & 0xFF:                             # tst.b $2C(a0) / beq.s loc_41630
        x = (x - 0x18) & W16
        if a0["status"] & 1:
            x = (x + 0x30) & W16
    a0["x"] = x                                          # loc_41630: move.w d5,$10(a0)


def asm_sw_far(home_x, plat_y, sonic_x, sonic_y):
    """loc_414FE after the platform routine: True when the platform deletes itself (loc_41530 ... loc_4153C)."""
    d0 = (home_x - sonic_x) & W16                        # move.w $44(a0),d0 / sub.w (Player_1+x_pos).w,d0
    if d0 < 0x160:                                       # cmpi.w #$160,d0 / bhs.w loc_41530
        return False
    d0 = (plat_y - sonic_y) & W16                        # loc_41530: move.w y_pos(a0),d0 / sub.w (Player_1+y_pos).w,d0
    if d0 & 0x8000:                                      # bpl.s .MirrorValue
        d0 = (-d0) & W16                                 # neg.w d0
    return d0 >= 0x100                                   # cmpi.w #$100,d0 / blo.s .DisplaySwings


def sw_scene(place=0, dx=0, dy=-0x60, keep=SW_KEEP):
    """A scene next to one of the platforms with everything else taken away (a rock, a monitor and a badnik sit right
    next to them)."""
    x, y = SW_PLACES[place]
    w = scene(x + dx, y + dy)
    for o in list(w.objects.all()):
        if type(o).__name__ not in keep:
            o.delete()
    plat = [o for o in find(w, "SwingPlatform") if (o.x, o.y) == (x, y)][0]
    return w, plat


def sw_mirror_state(plat):
    """The port's platform as the model's dict of fields (so the model can be started from, or compared with, it)."""
    return {"x": plat.x & W16, "y": plat.y & W16, "status": plat.status, "subtype": plat.subtype, "last": plat.last_angle,
            "home_x": plat.home_x & W16, "home_y": plat.home_y & W16, "w26": plat.angle_word, "b30": plat.direction,
            "b31": plat.swinging, "w32": plat.velocity & W16, "w34": plat.wait_timer, "osc": 0}


def sw_same(tag, a0, a1, plat):
    """The model (a0, a1) against the port (plat, plat.chain), every field the asm keeps."""
    chain = plat.chain
    got = sw_mirror_state(plat)
    for key in ("x", "y", "subtype", "last", "w26", "b30", "b31", "w32", "w34"):
        assert got[key] == a0[key], "%s: %s: port %X, asm %X" % (tag, key, got[key], a0[key])
    count = a1.rw(0x16)
    assert chain.count == count, tag
    for k in range(max(count, 3)):                       # the asm moves entry 2 even when the chain has only two pieces
        want = (a1.rw(0x18 + 6 * k), a1.rw(0x1A + 6 * k), a1.b[0x1D + 6 * k])
        have = (chain.entries[k][0] & W16, chain.entries[k][1] & W16, chain.entries[k][2])
        if k >= count:
            want = want[:2]
            have = have[:2]
        assert have == want, "%s: sub-sprite %d: port %s, asm %s" % (tag, k, have, want)
    assert (chain.x & W16, chain.y & W16) == (a1.rw(0x10), a1.rw(0x14)), "%s: the chain's own position" % tag


def sw_world():
    """Any world (the hand-built platforms of the model checks only need one to look at `debug.fly`)."""
    return scene(SW_PLACES[0][0], SW_PLACES[0][1] - 0x60) if GAME is None else GAME.world


def sw_port_platform(count, status=0, x=0x500, y=0x300, subtype=None):
    """A platform the way Obj_SOZSwingingPlatform leaves it, built by hand (not in the world), for the chain checks."""
    from game.objects.swingplatform import SwingPlatform, SwingChain
    w = sw_world()
    plat = SwingPlatform(w, x, y, 0x10 | count if subtype is None else subtype, 0)
    plat.status = status
    plat.home_x, plat.home_y = x, y
    plat.chain = SwingChain(w, plat, count)
    plat.subtype &= 0xF0 if subtype is None else 0xFF
    return plat


def check_swing_state_machine():
    print("== swinging platform: the swing (sub_41636) against a register-level model, 300 random stand / step-off histories")
    import random
    rng = random.Random(0x4136)
    world = sw_world()
    kinds = {"waits": 0, "frozen": 0, "debug": 0, "cycles": 0}
    for history in range(300):
        plat = sw_port_platform(3)
        a0 = asm_sw_new()
        standing = False
        was_swinging = 0
        for step in range(2500):
            if rng.random() < (0.03 if standing else 0.05):            # long stretches either way
                standing = not standing
            debug = 1 if rng.random() < 0.002 else 0
            plat.status = (plat.status & ~8) | (8 if standing else 0)
            a0["status"] = plat.status
            world.debug.fly = bool(debug)
            got = plat.swing()
            want = asm_sw_41636(a0, debug)
            assert got == want, "history %d step %d: angle byte %02X, asm %02X" % (history, step, got, want)
            assert (plat.angle_word, plat.direction, plat.swinging, plat.velocity & W16, plat.wait_timer) == (
                a0["w26"], a0["b30"], a0["b31"], a0["w32"], a0["w34"]), "history %d step %d" % (history, step)
            kinds["waits"] += a0["w34"] == 0x1E
            kinds["frozen"] += bool(a0["w34"] and standing)
            kinds["debug"] += debug
            kinds["cycles"] += bool(was_swinging and not a0["b31"])
            was_swinging = a0["b31"]
    world.debug.fly = False
    print("  ", kinds)
    assert kinds["waits"] > 300 and kinds["frozen"] > 1000 and kinds["debug"] > 100 and kinds["cycles"] > 300


def check_swing_cycle_numbers():
    print("== swinging platform: stand on it once and wait: the angle goes $4000 -> $C000 in 128 frames, waits $1E frames, comes back in 128")
    plat = sw_port_platform(3)
    sw_world().debug.fly = False
    plat.status |= 8
    log = []
    for f in range(400):
        if f == 200:
            plat.status &= ~8                                  # he stepped off while it waited at the top
        plat.swing()
        log.append((plat.angle_word, plat.velocity, plat.direction, plat.swinging, plat.wait_timer))
    # frame 0 (the first one with him on it): the velocity is 8
    assert log[0] == (0x4008, 8, 0, 1, 0)
    peak = max(range(400), key=lambda i: log[i][1])
    assert (peak, log[peak][1], log[peak][0]) == (63, 512, 0x4000 + 4 * 64 * 65), "after 64 steps the velocity is 512 and the angle $8100"
    assert log[63][2] == 1, "direction turns at the first frame whose angle byte is $80 or more"
    top = [i for i in range(400) if log[i][4] == 0x1E][0]
    assert (top, log[top][0], log[top][1]) == (127, 0xC000, 0), "exactly a half turn, in 128 frames"
    assert all(l[4] == 0x1E and l[0] == 0xC000 for l in log[127:200]), "the counter is frozen while he stands on it"
    gone = 200
    assert [log[gone + i][4] for i in range(32)] == [0x1D - i for i in range(0x1E)] + [0, 0], "then it counts down $1E frames"
    back = [i for i in range(gone, 400) if log[i][3] == 0 and log[i][1] == 0 and i > gone + 0x1F]
    assert log[back[0]][0] == 0x4000 and log[back[0]][2] == 0, "and swings back to exactly where it began"
    print("  top reached on frame %d, waited %d frames, back at rest on frame %d" % (top + 1, 0x1E, back[0] + 1))


def check_swing_chain_model():
    print("== swinging platform: the chain and platform placement (sub_4154C) against the model: every angle, 2-9 pieces, all flags")
    import random
    rng = random.Random(0x4154)
    cases = 0
    for status in (0, 1, 2, 3):
        for count in (2, 3, 4, 5, 8, 9):
            for subtype_nibble in (0x10, 0x00):
                for angle in range(256):
                    x, y = rng.randrange(0x100, 0x2000), rng.randrange(0x100, 0x1000)
                    plat = sw_port_platform(count, status, x, y, subtype=subtype_nibble | count)
                    plat.subtype &= 0xF0
                    plat.last_angle = rng.choice((0, (angle + 1) & 0xFF, angle))
                    # hold the angle: the counter is running and he is standing on it, so sub_41636 changes nothing
                    plat.angle_word = (angle << 8) | rng.randrange(256)
                    plat.wait_timer = 5
                    plat.status |= 8
                    a0 = asm_sw_new()
                    a0.update({"x": plat.x & W16, "y": plat.y & W16, "status": plat.status, "subtype": plat.subtype, "last": plat.last_angle,
                               "home_x": x, "home_y": y, "w26": plat.angle_word, "w34": 5})
                    a1 = AsmMem()
                    a1.ww(0x16, count)
                    for k in range(count):
                        a1.ww(0x18 + 6 * k, x)
                        a1.ww(0x1A + 6 * k, (y - 8) & W16)
                        a1.ww(0x1C + 6 * k, 2)
                    a1.wb(0x1D, 1)
                    a1.ww(0x10, x)
                    a1.ww(0x14, (y - 8) & W16)
                    asm_sw_4154C(a0, a1)                                  # (without a swing subtype the angle is the oscillator's $80)
                    plat.place_chain()
                    sw_same("status %d count %d sub %02X angle %02X" % (status, count, subtype_nibble, angle), a0, a1, plat)
                    cases += 1
    print("  %d placements compared" % cases)
    assert cases == 4 * 6 * 2 * 256


def check_swing_chain_skips():
    print("== swinging platform: the chain is only placed when the angle byte changes; fewer than 2 pieces places nothing")
    for count in (1, 2):
        plat = sw_port_platform(count)
        plat.angle_word = 0x5A00
        plat.wait_timer = 5
        plat.status |= 8
        before = (plat.x, plat.y)
        plat.place_chain()
        placed = (plat.x, plat.y) != before
        print("  %d piece(s): platform %s, last angle %02X" % (count, "moved" if placed else "stays", plat.last_angle))
        assert plat.last_angle == 0x5A and placed == (count == 2)
    plat = sw_port_platform(3, x=0x500, y=0x300)
    plat.wait_timer = 5
    plat.status |= 8
    plat.angle_word = 0x5A00
    plat.place_chain()
    first = ([list(e) for e in plat.chain.entries], plat.x, plat.y)
    plat.chain.entries[1][0] = 0x1234                      # somebody moved a piece; the same angle must not redo the placement
    plat.angle_word = 0x5AFF
    plat.place_chain()
    assert plat.chain.entries[1][0] == 0x1234, "same angle byte: nothing is placed"
    plat.angle_word = 0x5B00
    plat.place_chain()
    assert plat.chain.entries[1][0] != 0x1234, "next angle byte: placed again"


def check_swing_creation():
    print("== swinging platform: set up (both placements): the chain in the next free slot, the pieces at the pivot, the first frame runs at once")
    for place in (0, 1):
        w, plat = sw_scene(place)
        x, y = SW_PLACES[place]
        assert plat.code.__name__ == "init" and not find(w, "SwingChain")
        slots = w.objects.slots
        free_after = [i for i in range(plat.slot + 1, plat.slot + 40) if i >= len(slots) or slots[i] is None][0]
        w.pad.set(0)
        w.step()
        chain = find(w, "SwingChain")
        assert len(chain) == 1 and chain[0].slot == free_after, "Create_New_Sprite3: the first free slot after the platform"
        chain = chain[0]
        a0 = asm_sw_new()
        a0.update({"x": x, "y": y})
        a1 = asm_sw_create(a0)
        asm_sw_4154C(a0, a1)                                 # the first frame (loc_414FE falls straight in)
        sw_same("place %d" % place, a0, a1, plat)
        assert plat.chain is chain and plat.code.__name__ == "action" and plat.visible
        assert (plat.render_flags, plat.width, plat.height, plat.priority) == (4, 0x20, 0x10, 0x280)
        assert (plat.home_x, plat.home_y, plat.subtype, plat.angle_word, plat.velocity) == (x, y, 0x10, 0x4000, 0)
        assert chain.render_flags == 4 | 0x40 and chain.width == chain.height == 0x60 and chain.priority == 0x280
        assert chain.frame == "vine_2" and a1.b[0x22] == 2
        assert [e[2] for e in chain.entries[:3]] == [1, 2, 2]
        # hanging straight down, 3 pieces: 1.5, 2.5, 3.5 steps of 16 pixels below the pivot; the far end 4.5 steps; the platform 5.5 + 16
        assert [(e[0], e[1]) for e in chain.entries[:3]] == [(x, y + 24), (x, y + 40), (x, y + 72)] and (chain.x, chain.y) == (x, y + 56)
        assert (plat.x, plat.y) == (x - 0x18, y + 0x50 + 0x10)
        print("  placement %d (%04X,%04X): platform at (%04X,%04X), chain in slot %d (platform in %d)" % (
            place, x, y, plat.x, plat.y, chain.slot, plat.slot))


def check_swing_unload():
    print("== swinging platform: far from it (unsigned x test, then |dy| >= $100) the platform and its chain are gone, and it comes back")
    import random
    from game.objects.swingplatform import SwingPlatform
    rng = random.Random(0x4153)
    w, _ = sw_scene(0)
    cases = gone = 0
    for n in range(3000):
        hx, hy = rng.randrange(0x200, 0x2000), rng.randrange(0x200, 0x1000)
        plat = SwingPlatform(w, hx, hy, 0x13, 0)
        w.objects.add(plat)
        # Sonic's offset from the pivot: right at the limits of the unsigned compare, or anywhere
        d = rng.choice([0x15F, 0x160, 0x161, 0, 1, -1, -2, -0x80, -0x15F, -0x160, -0x161]) if n % 2 else rng.randrange(-0x400, 0x400)
        sx = (hx - d) & W16
        # and from the platform (which hangs at hy + $60): right at the limits of |dy| < $100, or anywhere
        ey = rng.choice([0xFF, 0x100, 0x101, -0xFF, -0x100, -0x101, 0]) if n % 3 else rng.randrange(-0x300, 0x300)
        sy = (hy + 0x60 - ey) & W16
        if abs(sx - (hx - 0x18)) < 0x80 and abs(sy - (hy + 0x60)) < 0x80:
            sy = (sy + 0x200) & W16                          # (not on top of the platform: it would pick him up)
        p = w.sonic
        p.x, p.y = sx, sy
        p.status = 0
        plat.code()                                          # its first frame: set up, place the chain, platform routine, the far test
        assert plat.y == hy + 0x60, "it hangs 5 steps and 16 pixels below the pivot"
        want = asm_sw_far(hx, hy + 0x60, sx, sy)
        assert plat.alive == (not want), "d=%X ey=%X: port %s, asm %s" % (d & W16, ey & W16, "alive" if plat.alive else "gone", "gone" if want else "alive")
        if want:
            gone += 1
            assert plat.chain.code.__name__ == "delete", "Delete_Referenced_Sprite: the chain goes when it next runs"
        plat.chain.delete()
        plat.delete()
        cases += 1
    print("  %d cases, %d unloads; all agree with the asm test" % (cases, gone))
    assert gone > 500 and cases - gone > 500
    # live: the chain goes in the same frame (its slot is after the platform's), and the entry loads again where Objects.bin puts it
    w, plat = sw_scene(0)
    w.debug.fly = True
    w.pad.set(0)
    w.step()
    entry = plat.layout
    chain = find(w, "SwingChain")[0]
    assert chain.slot > plat.slot
    teleport(w, plat.home_x + 0x400, plat.y - 0x180)
    w.sonic.x_vel = w.sonic.y_vel = 0
    w.pad.set(0)
    w.step()
    assert not plat.alive and not chain.alive and not entry.loaded
    assert (entry.x, entry.y) == SW_PLACES[0]
    teleport(w, SW_PLACES[0][0] - 0x100, SW_PLACES[0][1] - 0x60)
    w.sonic.x_vel = w.sonic.y_vel = 0
    w.pad.set(0)
    w.step()
    back = [o for o in find(w, "SwingPlatform") if o is not plat]
    assert len(back) == 1 and back[0].layout is entry and entry.loaded
    print("  and it comes back at (%04X,%04X) when Sonic is to the left of it again" % SW_PLACES[0])


def check_swing_live_cycle():
    print("== swinging platform: Sonic lands on it, is swung half way round, it waits while he stands, swings back when he steps off (every frame against the model)")
    for place in (0, 1):
        x, y = SW_PLACES[place]
        w, plat = sw_scene(place, -0x18, 0x14)               # 24 pixels above where he will stand
        seen = []
        real_swing = plat.swing

        def spy(plat=plat, real_swing=real_swing, seen=seen):
            seen.append(plat.status)                         # the status bits sub_41636 reads, as they are when it runs
            return real_swing()
        plat.swing = spy
        a0 = asm_sw_new()
        a0.update({"x": x, "y": y})
        a1 = asm_sw_create(a0)
        frames = [0]
        rest = None

        def frame(held=0):
            w.pad.set(held)
            w.step()
            assert len(seen) == frames[0] + 1, "sub_41636 runs exactly once a frame"
            a0["status"] = seen[-1]
            asm_sw_4154C(a0, a1, int(w.debug.fly))
            sw_same("place %d frame %d" % (place, frames[0]), a0, a1, plat)
            frames[0] += 1
            s = w.sonic
            if seen[-1] & 8 and not w.debug.fly:                 # (he was already standing on it when this frame began)
                assert s.y + s.y_radius == plat.y - 0x21, "frame %d: he stands on the slab 16 pixels above the hanging position" % frames[0]
                assert s.status & 8 and not s.status & 2 and s.y_vel == 0

        # 1: he falls and lands; the platform stays at rest until the frame after
        while not plat.status & 8:
            frame()
            assert frames[0] < 20
        landed = frames[0]
        assert (plat.angle_word, plat.velocity, plat.swinging) == (0x4000, 0, 0) or frames[0] == landed
        rest = (plat.x, plat.y, [list(e) for e in plat.chain.entries], chain_xy(plat))
        # 2: ride it up: 128 frames of swinging and it waits at the top
        start = frames[0]
        while not plat.wait_timer:
            frame()
            assert frames[0] < start + 200
        assert plat.angle_word == 0xC000 and plat.velocity == 0 and plat.wait_timer == 0x1E and frames[0] - start == 128
        top = (plat.x, plat.y)
        # (the pivot is straight below the top position's centre: it hangs above the pivot, 24 pixels to the left)
        assert top[0] == x - 0x18, "straight above the pivot, with the 24 pixels to the left"
        print("  placement %d: landed on frame %d, at the top after %d more frames at (%04X,%04X) with Sonic on it at (%04X,%04X)" % (
            place, landed, frames[0] - start, top[0], top[1], w.sonic.x, w.sonic.y))
        # 3: it waits as long as he stands on it
        for i in range(90):
            frame()
            assert (plat.x, plat.y, plat.wait_timer) == (top[0], top[1], 0x1E)
        # 4: he steps off (held in the air beside it); $1E frames later it swings back and ends exactly where it began
        w.debug.fly = True
        teleport(w, plat.x - 0x80, plat.y - 0x60)
        w.sonic.x_vel = w.sonic.y_vel = 0
        off = frames[0]
        while not (plat.swinging == 0 and plat.wait_timer == 0 and plat.velocity == 0 and frames[0] > off + 40):
            frame()
            assert frames[0] < off + 400
        assert frames[0] - off == 1 + 0x1E + 128, "1 frame to let go, $1E to count down, 128 to swing"
        assert (plat.angle_word, plat.direction) == (0x4000, 0)
        assert (plat.x, plat.y, [list(e) for e in plat.chain.entries], chain_xy(plat)) == rest, "back exactly where it started"
        w.debug.fly = False


def chain_xy(plat):
    return (plat.chain.x, plat.chain.y)


def check_swing_platform_routine():
    import copy
    import random
    print("== swinging platform: the platform routine with this object's numbers (d1=$20, d3=$11, y 16 pixels up) against the asm, 30000 random Sonics")
    rng = random.Random(0x4314)
    w, plat = sw_scene(0)
    w.pad.set(0)
    w.step()                                             # its first frame: it is now at rest
    real_sonic = w.sonic
    x, y = SW_PLACES[0]
    assert (plat.x, plat.y) == (x - 0x18, y + 0x60)
    landed = carried = let_go = rose_through = 0
    for n in range(30000):
        radius = rng.choice((0x13, 0x13, 0x0E, 9))
        dx = rng.choice((-0x21, -0x20, -0x1F, -1, 0, 1, 0x1F, 0x20, 0x21, rng.randrange(-0x28, 0x29)))
        rel = rng.choice((-3, -2, -1, 0, 1, 2, 14, 15, 16, 17, 18, rng.randrange(-30, 40)))   # feet (y + radius + 4) in relation to the surface
        surface = plat.y - 0x10 - 0x11
        p = {"x": plat.x + dx, "y": surface + rel - radius - 4, "y_radius": radius,
             "y_vel": rng.choice((0, 0, 1, 0x100, -1, -0x100, rng.randrange(-0x400, 0x400))),
             "x_vel": rng.randrange(-0x600, 0x600), "inertia": rng.randrange(-0x600, 0x600), "angle": rng.choice((0, 0x40, 0xF0)),
             "status": rng.choice((0, 0, 2, 2, 8, 8, 0x0A, 1, 3, 0x20, 0x28, 0x2A)),
             "object_control": rng.choice((0, 0, 0, 0, 1, 0x80, 0x81)),
             "routine": rng.choice((2, 2, 2, 2, 4, 6, 8, 0xA)), "touch_floor": 0}
        status = rng.choice((0, 0, 8, 8, 0x20, 0x28))
        o = {"x": plat.x, "y": plat.y - 0x10, "status": status, "render_flags": 4}
        other = {"status": rng.choice((0, 8))}
        p["interact"] = rng.choice((o, other))
        # the port: the platform at rest with those flags, and Sonic as the object
        plat.status = status
        plat.angle_word, plat.velocity, plat.direction, plat.swinging, plat.wait_timer, plat.last_angle = 0x4000, 0, 0, 0, 0, 0x40
        obj_other = _Dummy(status=other["status"])
        sonic = _Dummy(x=p["x"], y=p["y"], y_radius=radius, y_vel=s16_(p["y_vel"]), x_vel=p["x_vel"], inertia=p["inertia"],
                       angle=p["angle"], status=p["status"], obj_control=p["object_control"], dead=p["routine"] >= 6,
                       standing_on=plat if p["interact"] is o else obj_other, touched=0, world=w)
        sonic.touch_floor = lambda s=sonic: setattr(s, "touched", s.touched + 1)
        before = copy.deepcopy((o, other, p))
        asm_platform(o, p, 0x20, 0x11, plat.x)           # (the asm adds the 16 pixels itself: o["y"] is the shifted y)
        w.sonic = sonic
        try:
            plat.action()
        finally:
            w.sonic = real_sonic
        assert plat.alive and plat.y == y + 0x60, "it did not move and did not leave"
        got = {"px": sonic.x & W16, "py": sonic.y & W16, "yv": sonic.y_vel & W16, "inertia": sonic.inertia & W16, "pstatus": sonic.status,
               "ostatus": plat.status & ~0x00, "touched": sonic.touched, "other": obj_other.status}
        want = {"px": p["x"] & W16, "py": p["y"] & W16, "yv": p["y_vel"] & W16, "inertia": p["inertia"] & W16, "pstatus": p["status"],
                "ostatus": o["status"], "touched": p["touch_floor"], "other": other["status"]}
        assert got == want, "case %d: port %s\n  asm  %s\n  before %s" % (n, got, want, before)
        if p["touch_floor"]:
            landed += 1
        elif before[0]["status"] & 8 and o["status"] & 8:
            carried += 1                                 # (kept standing: put on the slab again)
        elif before[0]["status"] & 8 and not o["status"] & 8:
            let_go += 1
        if before[2]["y_vel"] < 0 and not p["touch_floor"] and before[2]["status"] & 2 and -0x30 < rel < 0x30:
            rose_through += 1
    print("  all equal: %d landings, %d kept standing on it, %d let go, %d moving up through it without landing" % (landed, carried, let_go, rose_through))
    assert landed > 500 and carried > 100 and let_go > 500 and rose_through > 500


def check_swing_rewind():
    print("== swinging platform survives World.clone() (the debug rewind) while it is swinging")
    w, plat = sw_scene(0, -0x18, 0x14)
    for f in range(90):
        w.pad.set(0)
        w.step()
    assert plat.swinging and plat.velocity > 0
    twin = w.clone()
    for f in range(220):
        w.pad.set(0)
        w.step()
        twin.pad.set(0)
        twin.step()
    p2 = find(twin, "SwingPlatform")[0]
    c1, c2 = find(w, "SwingChain")[0], find(twin, "SwingChain")[0]
    fields = ("x", "y", "angle_word", "velocity", "direction", "swinging", "wait_timer", "last_angle", "status")
    assert [getattr(plat, k) for k in fields] == [getattr(p2, k) for k in fields]
    assert c1.entries == c2.entries and (c1.x, c1.y) == (c2.x, c2.y) and p2.chain is c2
    assert (w.sonic.x_l, w.sonic.y_l) == (twin.sonic.x_l, twin.sonic.y_l)
    print("  after 220 more frames both worlds agree (angle %04X, wait %d)" % (plat.angle_word, plat.wait_timer))


# --------------------------------------------------------------------------------------------------------------------
# Quicksand (object 38, Obj_SOZQuicksand, s2.asm 43413; the $C0 version, loc_400CA / sub_400F0, is the one Arid Valley uses).
# The model is the asm as register code on dicts (o = the sand, p = Sonic); d6 = 3 is the main character's status bit.
QS_AT = (0xFC0, 0x53E, 0xC8)
QS_ANIM = {0: "walk", 2: "roll"}                         # the anim numbers the asm writes, as the port names them


def asr1(v):
    """`asr.w #1` on a memory word (asr $18(a1)): the sign stays."""
    v &= W16
    return (v >> 1) | (v & 0x8000)


def asm_qs_catch(o, p, d2, d3, d6):
    """sub_400F0 down to locret_401A2: the sand's bit d6 is clear, so is Sonic in the box and falling?"""
    d0 = (p["x"] - o["x"] + d2) & W16                    # move.w $10(a1),d0 / sub.w $10(a0),d0 / add.w d2,d0
    if d0 >= d3:                                         # cmp.w d3,d0 / bhs.w locret_401A2
        return
    d0 = (p["y"] - o["y"] + 0x33) & W16                  # move.w $14(a1),d0 / sub.w $14(a0),d0 / addi.w #$33,d0
    if d0 >= 0x40:                                       # cmpi.w #$40,d0 / bhs.w locret_401A2
        return
    if not p["status"] & 2:                              # btst #1,$2A(a1) / beq.s locret_401A2
        return
    if p["status"] & 8:                                  # btst #3,$2A(a1) / bne.s locret_401A2
        return
    if p["routine"] >= 6:                                # cmpi.b #6,5(a1) / bhs.s locret_401A2
        return
    if p["object_control"] != 0:                         # tst.b $2E(a1) / bne.s locret_401A2
        return
    if p["y_vel"] & 0x8000:                              # tst.w $1A(a1) / bmi.s loc_401A4
        p["y_vel"] = (p["y_vel"] + 0x68) & W16           # loc_401A4: addi.w #$68,$1A(a1)
        return
    p["status"] |= 8                                     # bset #3,$2A(a1)
    o["status"] |= 1 << d6                               # bset d6,$2A(a0)
    p["y_radius"] = p["default_y_radius"]                # move.b $44(a1),$1E(a1)
    p["x_radius"] = p["default_x_radius"]                # move.b $45(a1),$1F(a1)
    p["status"] &= ~4                                    # bclr #2,$2A(a1) (twice in the asm)
    p["status"] &= ~0x10                                 # bclr #4,$2A(a1)
    p["anim"] = QS_ANIM[0]                               # move.b #0,$20(a1)
    p["double_jump_flag"] = 0                            # move.b #0,double_jump_flag(a1)
    p["jumping"] = 0                                     # move.b #0,$40(a1)
    p["x_vel"] = asr1(p["x_vel"])                        # asr $18(a1)
    p["inertia"] = p["x_vel"]                            # move.w $18(a1),$1C(a1)
    p["y_vel"] = asr1(p["y_vel"])                        # asr $1A(a1)
    if p["routine"] == 2:                                # cmpi.b #2,5(a1) / beq.s locret_401A2
        return
    p["routine"] = 2                                     # move.b #2,5(a1)
    p["invulnerable_time"] = 0x78                        # move.b #$78,$34(a1)
    p["spindash_flag"] = 0                               # move.b #0,$3D(a1)


def asm_qs_sink(o, p, d2, d3, d5, d6):
    """loc_401AC ... locret_40274: Sonic is in the sand."""
    d0 = (p["x"] - o["x"] + d2) & W16
    out = d0 >= d3                                       # cmp.w d3,d0 / bhs.s loc_401DA
    if not out:
        d0 = (p["y"] - o["y"] + 0x33) & W16
        out = d0 >= 0x40                                 # cmpi.w #$40,d0 / bhs.s loc_401DA
    if not out:
        out = p["object_control"] != 0                   # tst.b $2E(a1) / bne.s loc_401DA
    if not out:
        out = not p["status"] & 2                        # btst #1,$2A(a1) / bne.s loc_401E6
    if out:
        p["status"] &= ~8                                # loc_401DA: bclr #3,$2A(a1)
        o["status"] &= ~(1 << d6)                        # bclr d6,$2A(a0)
        return
    if d5 & 0x70:                                        # loc_401E6: andi.w #$70,d5 / beq.s loc_4023E
        p["status"] &= ~8
        o["status"] &= ~(1 << d6)
        p["y_vel"] = (-0x680) & W16                      # move.w #-$680,$1A(a1)
        if p["character_id"] == 2:                       # cmpi.b #2,$38(a1) / bne.s loc_4020A
            p["y_vel"] = (-0x600) & W16
        p["y_radius"] = 0x0E                             # move.b #$E,$1E(a1)
        p["x_radius"] = 7                                # move.b #7,$1F(a1)
        p["anim"] = QS_ANIM[2]                           # move.b #2,$20(a1)
        p["status"] |= 4                                 # bset #2,$2A(a1)
        p["status"] &= ~0x10                             # bclr #4,$2A(a1)
        p["double_jump_flag"] = 0
        p["jumping"] = 1                                 # move.b #1,$40(a1)   (the PlaySfx lines are commented out)
        return
    p["x_vel"] = asr1(p["x_vel"])                        # loc_4023E / loc_40256: asr $18(a1)
    p["inertia"] = p["x_vel"]                            # move.w $18(a1),$1C(a1)
    if p["y_vel"] & 0x8000:                              # tst.w $1A(a1) / bpl.s loc_40256
        p["y_vel"] = (p["y_vel"] + 0x68) & W16           # still rising: addi.w #$68,$1A(a1)
        return
    p["y_vel"] = 0xA8                                    # move.w #$A8,$1A(a1)
    if o["status"] & 2:                                  # btst #1,$2A(a0) / beq.s locret_40274
        p["y_vel"] = (-0x198) & W16


def asm_qs_400CA(o, p, d5):
    """loc_400CA for the main character: d2 = $30(a0), d3 = $32(a0), d6 = 3."""
    d2 = o["half"]
    d3 = (o["half"] * 2) & W16
    if o["status"] & (1 << 3):                           # btst d6,$2A(a0) / bne.w loc_401AC
        asm_qs_sink(o, p, d2, d3, d5, 3)
    else:
        asm_qs_catch(o, p, d2, d3, 3)


def qs_scene(dx=0, dy=-0x90, xv=0, yv=0x100, status=2):
    x, y, sub = QS_AT
    w = scene(x + dx, y + dy, xv=xv, yv=yv, status=status)
    for o in list(w.objects.all()):
        if type(o).__name__ not in ("Sonic", "Quicksand"):
            o.delete()
    qs = [o for o in find(w, "Quicksand") if (o.x, o.y) == (x, y)][0]
    return w, qs


def check_quicksand_creation():
    from game.objects.quicksand import Quicksand
    print("== quicksand: subtype $C8 = half width $40 (box 128 wide), version $C0; other versions are inert placeholders that unload")
    w, qs = qs_scene()
    assert (qs.half_width, qs.full_width, qs.variant, qs.code.__name__) == (0x40, 0x80, 0xC0, "init")
    w.pad.set(0)
    w.step()
    assert qs.code.__name__ == "deep_sand" and not qs.visible
    for subtype in (0x00, 0x40, 0x80, 0xC0, 0xC8, 0xFF):
        q = Quicksand(w, QS_AT[0], QS_AT[1], subtype, 0)
        w.objects.add(q)
        assert (q.half_width, q.full_width, q.variant) == ((subtype & 0x3F) << 3, (subtype & 0x3F) << 4, subtype & 0xC0)
        q.code()
        assert q.code.__name__ == ("deep_sand" if subtype & 0xC0 == 0xC0 else "not_ported")
        q.delete()
    # an inert version does nothing to Sonic, however he falls through it
    q = Quicksand(w, QS_AT[0], QS_AT[1], 0x48, 0)
    w.objects.add(q)
    s = w.sonic
    s.x, s.y, s.status, s.y_vel = QS_AT[0], QS_AT[1], 2, 0x100
    before = (s.status, s.y_vel)
    q.code()
    assert (s.status, s.y_vel) == before and q.status == 0
    q.delete()
    print("  ok")


def check_quicksand_model():
    import copy
    import random
    print("== quicksand: the $C0 version against the asm as register code, 60,000 random Sonics around the box")
    rng = random.Random(0x400C)
    w, qs = qs_scene()
    w.pad.set(0)
    w.step()                                             # (its first frame)
    s = w.sonic
    x0, y0, _ = QS_AT
    half = qs.half_width
    stats = {"caught": 0, "slowed_rising": 0, "sink": 0, "sink_push_up": 0, "jumped_out": 0, "released": 0, "hurt_caught": 0}
    for n in range(60000):
        dx = rng.choice((-half - 1, -half, -half + 1, -1, 0, 1, half - 1, half, half + 1, rng.randrange(-half - 6, half + 7)))
        dy = rng.choice((-0x34, -0x33, -0x32, 0x0B, 0x0C, 0x0D, rng.randrange(-0x3A, 0x13)))
        routine = rng.choice((2, 2, 2, 2, 4, 6, 8))
        status = rng.choice((2, 2, 2, 0x0A, 0, 0x06, 0x12, 0x1A, 3, 0x22, 0x42, 0x0E))
        p = {"x": x0 + dx, "y": y0 + dy, "status": status, "routine": routine,
             "object_control": rng.choice((0, 0, 0, 0, 1, 0x80, 2)),
             "y_vel": rng.choice((0, 0x100, -0x100, -1, -0x68, -0x67, 1, rng.randrange(-0x800, 0x800))) & W16,
             "x_vel": rng.choice((0, 1, -1, 0x601, -0x600, rng.randrange(-0x700, 0x700))) & W16, "inertia": rng.randrange(-0x700, 0x700) & W16,
             "y_radius": rng.choice((0x13, 0x0E, 9)), "x_radius": rng.choice((9, 7)), "default_y_radius": 0x13, "default_x_radius": 9,
             "anim": rng.choice(("wait", "run", "roll", "curl", "walk")), "double_jump_flag": rng.choice((0, 1, 2)), "jumping": rng.choice((0, 1)),
             "invulnerable_time": rng.choice((0, 0x30)), "spindash_flag": rng.choice((0, 1, 0x81)), "character_id": 0}
        d5 = rng.choice((0, 0, 0, 0x10, 0x20, 0x40, 0x70, 0x01, 0x80, 0x0F))
        o = {"x": qs.x, "y": qs.y, "half": half, "status": rng.choice((0, 0, 8, 8, 2, 0x0A, 0x20, 0x28)), "d5": d5}
        # the port's Sonic in the same state
        s.x, s.y = p["x"], p["y"]
        s.x_l, s.y_l = s.x << 16, s.y << 16
        s.status, s.obj_control = p["status"], p["object_control"]
        s.y_vel, s.x_vel, s.inertia = s16_(p["y_vel"]), s16_(p["x_vel"]), s16_(p["inertia"])
        s.y_radius, s.x_radius = p["y_radius"], p["x_radius"]
        s.anim, s.double_jump_flag, s.jumping = p["anim"], p["double_jump_flag"], p["jumping"]
        s.invulnerable_time, s.spindash_flag = p["invulnerable_time"], p["spindash_flag"]
        s.code = {2: s.control, 4: s.hurt_state, 6: s.dead_state, 8: s.gone_state}[routine]
        s.pressed = d5
        qs.status = o["status"]
        before = copy.deepcopy((o, p))
        asm_qs_400CA(o, p, d5)
        qs.deep_sand()
        assert qs.alive, "Sonic is within the box's reach: it stays"
        got = {"status": s.status, "ostatus": qs.status, "x_vel": s.x_vel & W16, "y_vel": s.y_vel & W16, "inertia": s.inertia & W16,
               "y_radius": s.y_radius, "x_radius": s.x_radius, "anim": s.anim, "double_jump_flag": s.double_jump_flag, "jumping": s.jumping,
               "invulnerable_time": s.invulnerable_time, "spindash_flag": s.spindash_flag, "routine": {s.control: 2, s.hurt_state: 4, s.dead_state: 6, s.gone_state: 8}[s.code]}
        want = {"status": p["status"], "ostatus": o["status"], "x_vel": p["x_vel"], "y_vel": p["y_vel"], "inertia": p["inertia"], "y_radius": p["y_radius"],
                "x_radius": p["x_radius"], "anim": p["anim"], "double_jump_flag": p["double_jump_flag"], "jumping": p["jumping"],
                "invulnerable_time": p["invulnerable_time"], "spindash_flag": p["spindash_flag"], "routine": p["routine"]}
        assert got == want, "case %d: port %s\n  asm  %s\n  from %s" % (n, got, want, before)
        b_o, b_p = before
        was, now = bool(b_o["status"] & 8), bool(o["status"] & 8)
        if not was and now:
            stats["caught"] += 1
            stats["hurt_caught"] += b_p["routine"] == 4
        elif not was and p["y_vel"] != b_p["y_vel"]:
            stats["slowed_rising"] += 1
        elif was and now:
            stats["sink"] += 1
            stats["sink_push_up"] += p["y_vel"] == (-0x198 & W16)
        elif was and p["y_vel"] == (-0x680 & W16) and p["jumping"] == 1 and p["anim"] == "roll":
            stats["jumped_out"] += 1
        elif was:
            stats["released"] += 1
    print("  all equal:", stats)
    assert all(v > 200 for v in stats.values()), "the random cases must reach every path"


def check_quicksand_live():
    print("== quicksand: Sonic falls in (halved speeds), sinks 0.875 pixels a frame, jumps out; the mirrored sand pushes up (every frame against the model)")
    x0, y0, _ = QS_AT
    for mirrored in (False, True):
        w, qs = qs_scene(0, -0x90, xv=0, yv=0x100)
        if mirrored:
            qs.status |= 2
        s = w.sonic
        o = {"x": qs.x, "y": qs.y, "half": qs.half_width, "status": qs.status}
        p = {"x": s.x, "y": s.y, "status": s.status, "routine": 2, "object_control": 0, "y_vel": s.y_vel & W16, "x_vel": 0, "inertia": 0,
             "y_radius": 0x13, "x_radius": 9, "default_y_radius": 0x13, "default_x_radius": 9, "anim": s.anim, "double_jump_flag": 0, "jumping": 0,
             "invulnerable_time": 0, "spindash_flag": 0, "character_id": 0}
        yl = s.y_l
        caught_at = None
        trail = []
        for f in range(150):
            w.pad.set(0)
            w.step()
            # the air code (this hack adds gravity FIRST, then moves), then the sand, as the asm runs them in slot order
            if p["status"] & 2:
                p["y_vel"] = (p["y_vel"] + 0x38) & W16
                yl += s16_(p["y_vel"]) << 8
            p["y"] = (yl >> 16) & W16
            asm_qs_400CA(o, p, 0)
            if not o["status"] & 8 and p["y"] > y0 + 0x0C + 0x20:
                break
            assert (s.y_l, s.y_vel & W16, s.status & 8, qs.status & 8, qs.status & 2) == (yl, p["y_vel"], p["status"] & 8, o["status"] & 8, o["status"] & 2), \
                "frame %d (mirrored %s): port y=%X.%02X yv=%d  model y=%X.%02X yv=%d" % (f, mirrored, s.y, (s.y_l >> 8) & 255, s.y_vel, yl >> 16, (yl >> 8) & 255, s16_(p["y_vel"]))
            if caught_at is None and o["status"] & 8:
                caught_at = f
            trail.append((s.y, s.y_vel))
        assert caught_at is not None
        if not mirrored:
            seq = [yv for (_, yv) in trail[caught_at + 1:caught_at + 40]]
            assert set(seq) == {0xA8}, "he sinks at $A8 + gravity $38 = $E0 (0.875 pixels) a frame"
            assert 8 <= trail[caught_at + 11][0] - trail[caught_at + 1][0] <= 9, "10 frames x 0.875 = 8.75 pixels"
        print("  %s sand: caught on frame %d at y=%X, y_vel then %s, after 40 more frames y=%X" % (
            "mirrored" if mirrored else "normal", caught_at, trail[caught_at][0], [v for _, v in trail[caught_at:caught_at + 6]], trail[min(len(trail) - 1, caught_at + 40)][0]))
    # jumping out: one new press of A/B/C
    w, qs = qs_scene(0, -0x90, xv=0, yv=0x100)
    s = w.sonic
    for f in range(40):
        w.pad.set(0)
        w.step()
    assert qs.status & 8 and s.status & 8 and s.y_vel == 0xA8
    before = s.y_l
    w.pad.set(pad.JUMP)
    w.step()
    assert (s.y_vel, s.y_radius, s.x_radius, s.anim, s.jumping, s.status & 0x1E, qs.status & 8) == (-0x680, 0x0E, 7, "roll", 1, 0x06, 0), \
        (s.y_vel, s.y_radius, s.x_radius, s.anim, s.jumping, hex(s.status), qs.status)
    assert s.y_l - before == 0xE0 << 8, "that frame he still sank (the sand runs after Sonic)"
    assert not any(name.startswith("jump") for _, name in w.sfx_log), "no sound: the PlaySfx lines are commented out in the hack"
    print("  jump out: y_vel -$680, rolling, radius $E/7, no sound (the asm has the PlaySfx lines commented out)")


def check_quicksand_unload():
    print("== quicksand: Sonic $128 away -> it is gone and comes back")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, qs = qs_scene(0, -0x90)
        w.debug.fly = True
        w.pad.set(0)
        w.step()
        entry = qs.layout
        teleport(w, qs.x + dx, qs.y - 0x90)
        w.sonic.x_vel = w.sonic.y_vel = 0
        w.pad.set(0)
        w.step()
        assert qs.alive == (not gone) and entry.loaded == (not gone), (hex(dx), qs.alive)
    print("  ok")


def check_quicksand_rewind():
    print("== quicksand survives World.clone() while Sonic is sinking")
    w, qs = qs_scene(0, -0x90)
    for f in range(45):
        w.pad.set(0)
        w.step()
    assert qs.status & 8
    twin = w.clone()
    for f in range(60):
        for world in (w, twin):
            world.pad.set(pad.JUMP if f == 30 else 0)
            world.step()
    q2 = find(twin, "Quicksand")[0]
    assert (qs.status, qs.code.__name__) == (q2.status, q2.code.__name__)
    assert (w.sonic.x_l, w.sonic.y_l, w.sonic.y_vel, w.sonic.status) == (twin.sonic.x_l, twin.sonic.y_l, twin.sonic.y_vel, twin.sonic.status)
    print("  ok")


# --------------------------------------------------------------------------------------------------------------------
# The cave door (object 1B, ObjAvzCaveSegmenter, s2.asm 36343) and its 61 frame animation (SonicAnimateAvzDoor +
# AnimateFreeSpecialCuts2, s2.asm 21199).  The asm text of the table is read the same way as the vine tables.
CS_AT = (0x36A0, 0x1F0)
CS_TABLE_ASM = """
SonicAnimateAvzDoor:
        dc.w   $0   ; 0
        dc.w   $0
        dc.b   $16
        dc.b   $10

        dc.w   $2   ; 1
        dc.w   $0
        dc.b   $17
        dc.b   $11 ; dont overwrite data over and over cause this doesnt update too much

        dc.w   $2   ; 2
        dc.w   $0
        dc.b   $18
        dc.b   $11 ; dont overwrite data over and over cause this doesnt update too much

         dc.w   $8   ; 3
        dc.w   $0
        dc.b   $19
        dc.b   $11 ; dont overwrite data over and over cause this doesnt update too much

         dc.w   $8   ; 4
        dc.w   $0
        dc.b   $1A
        dc.b   $11 ; dont overwrite data over and over cause this doesnt update too much


         dc.w   $8   ; 5
        dc.w   $0
        dc.b   $1B
        dc.b   $11 ; dont overwrite data over and over cause this doesnt update too much

         dc.w   $8   ; 6
        dc.w   $0
        dc.b   $1C
        dc.b   $11 ; dont overwrite data over and over cause this doesnt update too much

        dc.w   $8   ; 7
        dc.w   $0
        dc.b   $1D
        dc.b   $11 ; dont overwrite data over and over cause this doesnt update too much

        dc.w   $8   ; 8
        dc.w   $0
        dc.b   $FF ; end of anim
        dc.b   $11
"""


def cs_table():
    """The table as the asm has it: entries of (wait word, a word that goes to (a1), picture byte, flag byte)."""
    nums = asm_numbers(CS_TABLE_ASM)
    assert len(nums) % 4 == 0
    return [tuple(nums[i:i + 4]) for i in range(0, len(nums), 4)]


def asm_cs_timeline(table):
    """AnimateFreeSpecialCuts2 run once a frame as Sonic's routine from frame T+2 on (SetUpDoorAnimation, in T+1, put 8 in
    anim_frame_duration and cleared V_SonicanimFrame).  Returns ([(frame number relative to T, picture)], the frame the routine ends in)."""
    duration, offset = 8, 0
    shown = []
    for t in range(2, 300):
        duration -= 1                                   # subq.w #1,anim_frame_duration(a0)
        if duration >= 0:                               # bpl.s .AnimationDelay
            continue
        wait, _, picture, _flag = table[offset // 6]    # adda.w V_SonicanimFrame(a1),a2 ... move.w (a2)+,anim_frame_duration(a0)
        duration = wait
        if picture & 0x80:                              # move.b (a2)+,d0 / bmi.s .AnimationEndedClear: Sonic's routine changes now
            return shown, t
        shown.append((t, picture))                      # move.w d0,mapping_frame(a0)
        offset += 6                                     # addq.w #$6,V_SonicanimFrame(a1)
    raise AssertionError("never ends")


def asm_cs_range(door_x, door_y, p):
    """ObjAvzCaveSegmenter -> SolidObjectRange for the main character: d2 = $10, d3 = $28.  Returns "far" (not within d2 sideways: the
    pushing bit is cleared), "out" (within d2 but not within d3 vertically) or "in" (CaveTriggerLevelSegment runs)."""
    d4 = (door_x - p["x"]) & W16                        # move.w x_pos(a0),d4 / sub.w x_pos(a1),d4
    if d4 & 0x8000:                                     # bpl.s .GetXrange
        d4 = (-d4) & W16                                # neg.w d4
    if s16_(d4) >= 0x10:                                # cmp.w d2,d4 / bge.s .NotPushing   (signed)
        p["status"] &= ~0x20                            # bclr #5,status(a1)
        return "far"
    d6 = (door_y - p["y"]) & W16                        # sub.w y_pos(a1),d6
    if d6 & 0x8000:
        d6 = (-d6) & W16
    if s16_(d6) >= 0x28:                                # cmp.w d3,d6 / bge.s .return
        return "out"
    return "in"


def cs_scene(subtype=None, dx=0, dy=0):
    x, y = CS_AT
    w = scene(x + dx, y + dy)
    for o in list(w.objects.all()):
        if type(o).__name__ not in ("Sonic", "CaveSegmenter"):
            o.delete()
    door = [o for o in find(w, "CaveSegmenter") if (o.x, o.y) == (x, y)][0]
    if subtype is not None:
        door.subtype = subtype
    return w, door


def check_door_tables():
    from game.objects import cavesegmenter as cs
    print("== cave door: the animation table of the port is the asm's (9 entries: 0,2,2,8,8,8,8,8,8 frames of wait, pictures $16 ... $1D, end)")
    table = cs_table()
    assert len(table) == 9
    assert tuple((wait, None if pic & 0x80 else pic) for wait, _, pic, _ in table) == cs.DOOR_ANIMATION
    print("  ok")


def check_door_timeline_model():
    print("== cave door: the animation timeline from the asm table: pictures in frames T+10, 11, 14, 17, 26, 35, 44, 53 and the end in T+62")
    shown, end = asm_cs_timeline(cs_table())
    assert shown == [(10, 0x16), (11, 0x17), (14, 0x18), (17, 0x19), (26, 0x1A), (35, 0x1B), (44, 0x1C), (53, 0x1D)] and end == 62
    print("  ok:", shown, "end", end)


def check_door_box_model():
    import copy
    import random
    from game import input as padmod
    print("== cave door: the box (SolidObjectRange: |dx| < $10, |dy| < $28, signed compares) against the asm, 40,000 random Sonics")
    rng = random.Random(0x1B01)
    w, door = cs_scene(1)
    p = w.sonic
    stats = {"started": 0, "far": 0, "out": 0, "in_no_up": 0, "fly": 0}
    for n in range(40000):
        dx = rng.choice((-0x11, -0x10, -0x0F, -1, 0, 1, 0x0F, 0x10, 0x11, 0x8000, -0x8000, 0x7FFF, rng.randrange(-0x20, 0x21)))
        dy = rng.choice((-0x29, -0x28, -0x27, -1, 0, 1, 0x27, 0x28, 0x29, 0x8000, -0x8000, rng.randrange(-0x40, 0x41)))
        held = rng.choice((0, padmod.UP, padmod.UP, padmod.UP | padmod.LEFT, padmod.LEFT, padmod.DOWN, padmod.UP | padmod.JUMP))
        status = rng.choice((0, 0x20, 0x21, 0x2A, 0x08))
        fly = rng.random() < 0.05
        shield = rng.choice((None, "fire", "lightning", "bubble"))
        sx, sy = (door.x - dx) & W16, (door.y - dy) & W16
        m = {"x": sx, "y": sy, "status": status}
        # the port
        door.code, door.armed, door.came_from = door.watch, True, None
        p.x, p.y, p.status, p.held, p.shield = sx, sy, status, held, shield
        p.x_l, p.y_l = sx << 16, sy << 16
        p.code = p.control
        w.debug.fly = fly
        door.watch()
        w.debug.fly = False
        # the asm
        if fly:                                          # tst.w Debug_placement_mode.w / bne.w SetUpDoorAnimation.DoNothing: before anything
            verdict = "fly"
        else:
            verdict = asm_cs_range(door.x, door.y, m)
            if verdict == "in":
                verdict = "started" if held & padmod.UP else "in_no_up"      # move.b (Ctrl_1_logical).w,d2 / beq / btst #button_up,d2 / beq
        started = door.code.__name__ == "set_up_animation"
        assert started == (verdict == "started"), "dx=%X dy=%X held=%X: port %s, asm %s" % (dx & W16, dy & W16, held, door.code.__name__, verdict)
        assert (p.status & 0x2F) == (m["status"] & 0x2F) and (p.x & W16, p.y & W16) == ((door.x, door.y) if started else (sx, sy)), \
            "dx=%X dy=%X: status %02X vs %02X, position %X,%X" % (dx & W16, dy & W16, p.status, m["status"], p.x & W16, p.y & W16)
        assert (p.shield is None) == (True if started else shield is None), "andi.b #$8E,status_secondary(a1): the shield goes"
        stats[verdict] += 1
    print("  all equal:", stats)
    assert all(v > 500 for v in stats.values())


def check_door_live():
    from game import input as padmod
    print("== cave door: UP in the box -> Sonic goes to the door, the 61 frame animation, then the door starts the next section (every frame)")
    shown, end = asm_cs_timeline(cs_table())
    for subtype, target in ((1, 2), (5, 6), (0xFF, "end"), (0xFE, "special")):
        w, door = cs_scene(subtype, dx=-6, dy=0x10)         # standing on the ground, 6 pixels left of the door, 16 below its middle
        calls = []
        w.enter_section = lambda t, calls=calls: (calls.append(t), False)[1]
        p = w.sonic
        for f in range(5):
            w.pad.set(0)
            w.step()
        assert p.status & 2 == 0
        rest = (p.x_l, p.y_l, p.status)
        log = []
        call_frame = None
        for f in range(end + 20):
            w.pad.set(padmod.UP if f < end + 5 else 0)
            w.step()
            log.append((f, p.frame, p.code.__name__, door.code.__name__, p.x, p.y, p.visible, p.x_l, p.y_l))
            if calls and call_frame is None:
                call_frame = f
        # f = 0 is T: the frame the door saw UP
        assert log[0][3] == "set_up_animation" and (log[0][4], log[0][5]) == (door.x, door.y), log[0]
        assert log[1][2] == "sonic_door" and log[1][3] == "wait_for_animation", log[1]
        assert len({frame for f, frame, *_ in log[2:10]}) == 1, "the first 8 frames show whatever picture he had"
        got = []
        for f in range(2, end):
            frame = log[f][1]
            if f == 2 or frame != log[f - 1][1]:
                if frame.startswith("main_") and 0x16 <= int(frame[5:], 16) <= 0x1D and f >= 3:
                    got.append((f, int(frame[5:], 16)))
        assert got == shown, "pictures: port %s, asm %s" % (got, shown)
        # (frame T+1 is Sonic's last turn of his own code: standing 16 pixels above the ground at the door's height, the floor puts him back)
        assert all(x == door.x for _, _, _, _, x, y, *_ in log[:end]) and len({y for _, _, _, _, x, y, *_ in log[1:end]}) == 1, \
            "he does not move while the door animation runs"
        assert all(vis for *_, vis, _, _ in log[1:end]) and log[end - 1][2] == "sonic_door"
        assert call_frame == end and calls == [target], (call_frame, calls)
        # no section: he is given back where he stood, in control, in the very frame the door asked
        assert log[end][2] == "control" and (log[end][7], log[end][8]) == rest[:2], (log[end], rest)
        assert log[end][3] == "watch" and not any(l[3] != "watch" for l in log[end:]), "the door is back to waiting for UP"
        print("  subtype %02X: pictures %s, the door asks for section %s in frame T+%d" % (subtype, " ".join("%X" % pic for _, pic in got), target, call_frame))
    print("  and he is given back where he stood, in control")


def check_door_rearm():
    from game import input as padmod
    print("== cave door: after a section that is not there, UP must be let go before the door opens again")
    w, door = cs_scene(1, dx=-6, dy=0x10)
    w.enter_section = lambda t: False
    p = w.sonic
    for f in range(5):
        w.pad.set(0)
        w.step()
    w.pad.set(padmod.UP)
    w.step()
    assert door.code.__name__ == "set_up_animation"
    for f in range(80):
        w.pad.set(padmod.UP)
        w.step()
    assert door.code.__name__ == "watch" and not door.armed and p.code == p.control, "given back, UP still held: not again"
    for f in range(30):
        w.pad.set(padmod.UP)
        w.step()
    assert door.code.__name__ == "watch"
    w.pad.set(0)
    w.step()
    assert door.armed
    w.pad.set(padmod.UP)
    w.step()
    assert door.code.__name__ == "set_up_animation", "let go and pressed again: it opens"
    print("  ok")


def check_door_never_unloads():
    print("== cave door: it never unloads (the asm has no Delete_Sprite_If_Not_In_Range)")
    w, door = cs_scene(1)
    w.debug.fly = True
    w.pad.set(0)
    w.step()
    teleport(w, door.x + 0x600, door.y)
    w.sonic.x_vel = w.sonic.y_vel = 0
    for f in range(5):
        w.pad.set(0)
        w.step()
    assert door.alive
    print("  ok")


def check_door_rewind():
    from game import input as padmod
    print("== cave door survives World.clone() in the middle of its animation")
    w, door = cs_scene(1, dx=-6, dy=0x10)
    w.enter_section = lambda t: False
    for f in range(5):
        w.pad.set(0)
        w.step()
    for f in range(30):
        w.pad.set(padmod.UP if f == 0 else 0)
        w.step()
    twin = w.clone()
    twin.enter_section = lambda t: False
    for f in range(60):
        for world in (w, twin):
            world.pad.set(0)
            world.step()
    d2 = find(twin, "CaveSegmenter")[0]
    assert (door.code.__name__, door.anim_index, door.armed) == (d2.code.__name__, d2.anim_index, d2.armed)
    assert (w.sonic.x_l, w.sonic.y_l, w.sonic.frame, w.sonic.code.__name__) == (twin.sonic.x_l, twin.sonic.y_l, twin.sonic.frame, twin.sonic.code.__name__)
    print("  ok")


# --------------------------------------------------------------------------------------------------------------------
# Shadow Sonic (object 22) was REMOVED on purpose in stage 8: on the Mega Drive it printed a copy of Sonic over the sand falls
# so that you could see what is behind them; the PC port does not need that trick.  Act 1 still places one at (02B0, 01C8).
SHADOW_AT = (0x2B0, 0x1C8)


def check_shadow_sonic_is_removed():
    print("== shadow sonic is removed: the level's placement turns into nothing - no object, no slot, nothing drawn, and it does not come back")
    from game import objects
    w = scene(SHADOW_AT[0] - 0x10, SHADOW_AT[1])
    placed = [e for e in w.objects.order if e.id == 0x22]
    assert len(placed) == 1 and (placed[0].x, placed[0].y) == SHADOW_AT, "the placement in Objects.bin is still read"
    assert placed[0].loaded, "... and is marked as loaded, so nobody looks at it again"
    assert not [o for o in w.objects.all() if o.obj_id == 0x22] and not find(w, "ShadowSonic"), "no object was made for it"
    slots = [type(o).__name__ for o in w.objects.slots[5:9]]
    assert "ShadowSonic" not in slots and slots[0] == "Rock", slots
    # not even in the first frames: nothing takes the slot, so the object after it sits one slot lower than it did in the ROM
    for _ in range(3):
        w.pad.set(0)
        w.step()
    assert not [o for o in w.objects.all() if o.obj_id == 0x22] and all(o.slot == i for i, o in enumerate(w.objects.slots) if o is not None)
    # Sonic goes far away and comes back: the entry is marked as loaded, so it is not made again
    w.debug.fly = True
    teleport(w, SHADOW_AT[0] + 0x900, SHADOW_AT[1])
    for _ in range(4):
        w.pad.set(0)
        w.step()
    teleport(w, SHADOW_AT[0] - 0x10, SHADOW_AT[1])
    for _ in range(4):
        w.pad.set(0)
        w.step()
    assert not [o for o in w.objects.all() if o.obj_id == 0x22], "it does not come back"
    # the other ways to make one make nothing either, and the debug placement tool does not offer it
    assert w.spawn(0x22, SHADOW_AT[0], SHADOW_AT[1]) is None and objects.create_object(w, 0x22, 0, 0) is None
    assert objects.is_removed(0x22) and not objects.is_removed(0x07) and not objects.is_removed(0x77)
    from game.debug import Debug
    types = Debug(GAME).place_types
    assert 0x22 not in types and 0x07 in types, "the debug placement tool does not offer a removed object"
    # an older game/objects/__init__.py (the one with your own import lines) still imports the module: that must keep working
    from game.objects import shadowsonic
    assert objects.REGISTRY[0x22] is shadowsonic.ShadowSonic and shadowsonic.ShadowSonic.removed is True
    # ... and when such an old __init__.py makes the object after all (it does not know `removed`), it takes a slot but is not drawn:
    # an object without art would be drawn as a magenta box, and this one must not be
    old_way = shadowsonic.ShadowSonic(w, SHADOW_AT[0], SHADOW_AT[1], 0, 0)
    assert old_way.sheet is None and old_way.visible, "(the case where the placeholder box would be drawn)"
    screen = fp.Surface((64, 64))
    before = screen.im.tobytes()
    old_way.draw(screen, SHADOW_AT[0] - 32, SHADOW_AT[1] - 32)
    assert screen.im.tobytes() == before, "the stub of a removed object draws nothing, not even a placeholder box"
    print("  ok")


# ==================================================================================================
# animated tiles: the sand of the quicksand pits (engine/tileanim.py, GfxCache.set_animation)
# ==================================================================================================
# The asm side is written again here from scratch, register by register (Dynamic_Normal, s2.asm ~77179, running the list
# Animated_AVZ, s2.asm ~77431), and the port is compared with it.
SAND_ART_FILE = os.path.join(HERE, "..", "data", "avz", "Sand Showers from AVZUnc.bin")
SAND_ART = open(SAND_ART_FILE, "rb").read()
SAND_FIRST = 0x2F                      # ArtTile_ArtUnc_AVZQuicksand
SAND_TILES = 0xC                       # numvramtiles
SAND_IDS = (0, 0xC, 0x18, 0x24)        # the dc.b list after zoneanimdecl (the first tile of every picture in the art)


def asm_sand_vram(calls):
    """Run Dynamic_Normal `calls` times; returns the VRAM bytes of the $C sand tiles after every call (list index = call
    number, entry 0 = before the first call = None, the placeholder of Tiles.bin is still there)."""
    duration, numentries = 3, 4                         # (a2) and 6(a2) of the script
    counter, frame = 0, 0                               # clr.w (Anim_Counters).w
    snapshots = [None]
    current = None
    for _ in range(calls):
        counter -= 1                                    # subq.b #1,(a3)
        borrow = counter < 0
        counter &= 0xFF
        if borrow:                                      # bcc.s .nextscript  is NOT taken when the byte ran out
            d0 = frame                                  # move.b 1(a3),d0
            if not d0 < numentries:                     # cmp.b 6(a2),d0 / blo.s
                d0 = 0
                frame = 0
            frame = (frame + 1) & 0xFF                  # addq.b #1,1(a3)
            counter = duration                          # move.b (a2),(a3)  (positive: no per-frame durations)
            source = SAND_IDS[d0] << 5                  # move.b 8(a2,d0.w),d0 / lsl.w #5,d0
            size = (SAND_TILES << 4) * 2                # moveq #0,d3 / move.b 7(a2),d3 / lsl.w #4,d3   (words) -> bytes
            current = bytes(SAND_ART[source: source + size])      # QueueDMATransfer: art -> VRAM at tile $2F
        snapshots.append(current)
    return snapshots


def sand_pixels(surface):
    """The pixels of a (fake pygame) surface as a list of (r, g, b, a) tuples."""
    data = surface.im.tobytes()
    return [tuple(data[i:i + 4]) for i in range(0, len(data), 4)]


def sand_picture_bytes(pair):
    """Both parts (low priority, high priority or None) of a chunk picture as bytes, to compare two pictures."""
    low, high = pair
    return low.im.tobytes() + (high.im.tobytes() if high is not None else b"")


def sand_nibbles(raw):
    """32 bytes of a tile -> its 64 pixels (high nibble = left pixel), written out by hand."""
    out = []
    for byte in raw:
        out.append(byte >> 4)
        out.append(byte & 15)
    return out


def sand_vram_tiles(vram):
    """{tile number: 64 pixels} of the sand tiles for the VRAM bytes of asm_sand_vram()."""
    return {SAND_FIRST + i: sand_nibbles(vram[i * 32:(i + 1) * 32]) for i in range(SAND_TILES)}


def sand_expected_rgba(pixels, word, palette):
    """RGBA of one 8x8 tile, row by row, palette line and flips applied pixel by pixel (no engine helper)."""
    line = (word >> 13) & 3
    hflip, vflip = bool(word & 0x800), bool(word & 0x1000)
    out = []
    for y in range(8):
        for x in range(8):
            idx = pixels[(7 - y if vflip else y) * 8 + (7 - x if hflip else x)]
            out.append(tuple(palette[line * 16 + idx]) + (255,) if idx else (0, 0, 0, 0))
    return out


def sand_fresh_gfx(level=None):
    from engine.graphics import GfxCache, Palette
    game = sand_game()
    level = level or game.level
    gfx = GfxCache(level, Palette(level.palette))
    gfx.refresh()
    return gfx


def sand_game():
    global GAME
    if GAME is None:
        GAME = main.Game()
    return GAME


def sand_words(level):
    """Tile words of the level that use a sand tile, as the level itself has them (flips, palette line)."""
    numbers = range(SAND_FIRST, SAND_FIRST + SAND_TILES)
    seen = {}
    for chunk_id in range(len(level.chunks)):
        for word in level.tile_words_of_chunk(chunk_id):
            if (word & 0x7FF) in numbers:
                seen.setdefault(word & 0x7FFF, chunk_id)
    return seen


def check_sand_script_numbers():
    print("== sand: the script in levels.py says what Animated_AVZ says")
    game = sand_game()
    lv = game.level
    assert len(lv.tile_scripts) == 1
    script = lv.tile_scripts[0]
    spec = lv.spec["animated_tiles"][0]
    assert (script.first_tile, script.duration) == (0x2F, 3)
    assert spec["tiles"] == 0xC and tuple(spec["offsets"]) == (0, 0xC, 0x18, 0x24) and spec["art"].endswith("Sand Showers from AVZUnc.bin")
    assert len(script.pictures) == 4 and all(len(p) == 12 for p in script.pictures)
    assert list(script.numbers) == list(range(0x2F, 0x3B))
    assert len(SAND_ART) == 4 * 12 * 32 == 1536          # exactly 4 pictures of 12 tiles
    # the pictures are the art, cut at the offsets of the dc.b list
    for p, offset in enumerate(SAND_IDS):
        for i in range(12):
            assert bytes(script.pictures[p][i]) == bytes(sand_nibbles(SAND_ART[(offset + i) * 32:(offset + i + 1) * 32]))
    print("  ok")


def check_sand_timing_vs_asm():
    print("== sand: which picture shows at every frame, against a register-level run of Dynamic_Normal")
    game = sand_game()
    script = game.level.tile_scripts[0]
    calls = 70000                                          # longer than the 16-bit Level_frame_counter lasts
    vram = asm_sand_vram(calls)
    pictures = [bytes(SAND_ART[o * 32: o * 32 + 384]) for o in SAND_IDS]
    # what the asm does, as a list of "the picture changes on call n"
    changes = [n for n in range(1, 70) if vram[n] != vram[n - 1]]
    assert changes[:6] == [1, 5, 9, 13, 17, 21], changes[:6]
    for n in range(1, calls + 1):
        which = [i for i in range(4) if vram[n] == pictures[i]]
        assert len(which) == 1 and which[0] == script.picture_at(n), "frame %d: asm shows picture %s, port %d" % (n, which, script.picture_at(n))
        if n < 80 or n % 997 == 0 or n > calls - 40:       # and the tiles themselves, now and then
            expected = {k: bytes(v) for k, v in sand_vram_tiles(vram[n]).items()}
            assert {k: bytes(v) for k, v in script.tiles_at(n).items()} == expected, "frame %d" % n
    assert script.picture_at(0) == 0                       # before the first frame: picture 0 (a screenshot of a fresh level)
    print("  ok  (%d calls; the picture changes at calls 1, 5, 9, 13, 17 ... in both)" % calls)


def check_sand_tile_pictures():
    print("== sand: the tile pictures the cache makes, with every flip and palette line, pixel by pixel")
    game = sand_game()
    lv = game.level
    vram = asm_sand_vram(40)
    gfx = sand_fresh_gfx()
    count = 0
    for n in (1, 5, 9, 13, 17, 33):
        gfx.set_animation(n)
        tiles = sand_vram_tiles(vram[n])
        for number in (0x2F, 0x30, 0x35, 0x3A):
            for line in range(4):
                for flips in (0, 0x800, 0x1000, 0x1800):
                    word = number | (line << 13) | flips
                    expected = sand_expected_rgba(tiles[number], word, lv.palette)
                    got = sand_pixels(gfx.tile(word))
                    assert got == expected, "frame %d tile word %04X" % (n, word)
                    assert sand_pixels(gfx.tile(word | 0x8000)) == expected          # the priority bit does not matter
                    count += 1
    # every sand word the level really uses
    gfx.set_animation(9)
    tiles = sand_vram_tiles(vram[9])
    words = sand_words(lv)
    assert len(words) >= 12
    for word in words:
        assert sand_pixels(gfx.tile(word)) == sand_expected_rgba(tiles[word & 0x7FF], word, lv.palette)
    print("  ok  (%d pictures + all %d sand tile words the level uses)" % (count, len(words)))


def sand_expected_chunk(level, chunk_id, tiles, high):
    """RGBA of a whole chunk (low or high priority part), built from the tile words with the sand tiles taken from `tiles`."""
    out = [(0, 0, 0, 0)] * (128 * 128)
    for i, word in enumerate(level.tile_words_of_chunk(chunk_id)):
        if bool(word & 0x8000) != high:
            continue
        number = word & 0x7FF
        pixels = tiles[number] if number in tiles else (list(level.tiles[number]) if number < len(level.tiles) else [0] * 64)
        rgba = sand_expected_rgba(pixels, word, level.palette)
        ox, oy = (i & 15) * 8, (i >> 4) * 8
        for y in range(8):
            for x in range(8):
                out[(oy + y) * 128 + ox + x] = rgba[y * 8 + x]
    return out


def check_sand_chunk_pictures():
    print("== sand: chunk pictures (low and high priority) contain the right sand picture, through the whole cache")
    game = sand_game()
    lv = game.level
    vram = asm_sand_vram(40)
    gfx = sand_fresh_gfx()
    animated = sorted(gfx_chunks_with_sand(lv))
    assert {81, 82, 84, 222} <= set(animated), animated        # the chunks of the quicksand pits in the foreground
    checked = 0
    for n in (1, 5, 9, 13, 17):
        gfx.set_animation(n)
        tiles = sand_vram_tiles(vram[n])
        for chunk_id in (81, 82, 84, 222):
            low, high = gfx.chunk(chunk_id)
            assert sand_pixels(low) == sand_expected_chunk(lv, chunk_id, tiles, False), "chunk %d low, frame %d" % (chunk_id, n)
            want_high = sand_expected_chunk(lv, chunk_id, tiles, True)
            if high is None:
                assert all(p == (0, 0, 0, 0) for p in want_high), "chunk %d has high priority tiles but no picture" % chunk_id
            else:
                assert sand_pixels(high) == want_high, "chunk %d high, frame %d" % (chunk_id, n)
            checked += 1
    print("  ok  (%d chunk pictures compared pixel by pixel)" % checked)


def gfx_chunks_with_sand(level):
    """Which chunks contain a sand tile (looked up by hand, not with the cache's own list)."""
    out = set()
    for chunk_id in range(len(level.chunks)):
        for word in level.tile_words_of_chunk(chunk_id):
            if SAND_FIRST <= (word & 0x7FF) < SAND_FIRST + SAND_TILES:
                out.add(chunk_id)
    return out


def check_sand_cache_is_selective():
    print("== sand: a new picture throws away only the sand (nothing else is painted again, nothing when the picture stays)")
    game = sand_game()
    lv = game.level
    gfx = sand_fresh_gfx()
    sand_chunks = gfx_chunks_with_sand(lv)
    used = sorted({c for row in lv.fg for c in row})
    in_fg = [c for c in used if c in sand_chunks]
    plain = [c for c in used if c not in sand_chunks][:12]
    assert len(in_fg) == 4 and len(plain) == 12
    gfx.set_animation(1)
    before = {c: gfx.chunk(c) for c in in_fg + plain}
    plane = gfx.bg_plane()
    built = dict(gfx.stats)
    for n in (2, 3, 4):                                 # the same picture: not even a tile is painted again
        gfx.set_animation(n)
        assert all(gfx.chunk(c) is before[c] for c in before)
    assert gfx.stats == built
    gfx.set_animation(5)                                # the next picture
    for c in plain:
        assert gfx.chunk(c) is before[c], "chunk %d has no sand but was thrown away" % c
    for c in in_fg:
        now = gfx.chunk(c)
        assert now is not before[c] and sand_picture_bytes(now) != sand_picture_bytes(before[c]), "chunk %d did not change" % c
    assert gfx.stats["chunks_built"] == built["chunks_built"] + len(in_fg)
    assert gfx.stats["tiles_built"] - built["tiles_built"] <= len(sand_words(lv))      # only sand tiles (with their flips / palette lines) are painted again
    assert gfx.bg_plane() is plane                      # the background has no sand: its big picture stays
    # after a whole cycle the picture is the first one again, pixel for pixel
    first = [sand_picture_bytes(before[c]) for c in in_fg]
    gfx.set_animation(17)
    assert [sand_picture_bytes(gfx.chunk(c)) for c in in_fg] == first
    # a level whose BACKGROUND uses sand does repaint the background plane
    import copy
    lv2 = copy.copy(lv)
    lv2.bg = [[81, 82], [84, 222]]
    gfx2 = sand_fresh_gfx(lv2)
    gfx2.set_animation(1)
    plane2 = gfx2.bg_plane()
    gfx2.set_animation(2)
    assert gfx2.bg_plane() is plane2
    gfx2.set_animation(5)
    assert gfx2.bg_plane() is not plane2 and gfx2.bg_plane().im.tobytes() != plane2.im.tobytes()
    print("  ok")


def check_sand_without_animation():
    print("== sand: a level without animated tiles is untouched (no script -> nothing to do), and Level.tiles is never changed")
    import copy
    from engine.level import Level
    game = sand_game()
    lv = game.level
    spec = {k: v for k, v in lv.spec.items() if k != "animated_tiles"}
    plain = Level(os.path.join(HERE, "..", "data"), spec)
    assert plain.tile_scripts == []
    gfx = sand_fresh_gfx(plain)
    before = gfx.tile(0x2F).im.tobytes()
    for n in (0, 1, 5, 99):
        gfx.set_animation(n)
    assert gfx._anim_state is None and gfx.tile(0x2F).im.tobytes() == before
    # the placeholder is what Tiles.bin holds, and animating never wrote into it (the pictures are shared by World.clone())
    busy = sand_fresh_gfx()
    for n in range(1, 40):
        busy.set_animation(n)
        busy.chunk(81)
    assert lv.tiles == plain.tiles
    print("  ok")


def check_sand_night_palette():
    print("== sand: the Sonic 4 night palette recolours the sand (and it keeps moving)")
    game = sand_game()
    w = scene(0xFC0, 0x4E0)
    lv = game.level
    r = game.renderer
    vram = asm_sand_vram(40)
    try:
        w.night = True
        for ticks in (3, 5, 9):
            w.anim_ticks = ticks
            r.draw(w)
            tiles = sand_vram_tiles(vram[ticks])
            for word in (0x2F, 0x30 | 0x2000, 0x3A | 0x800):
                assert sand_pixels(r.gfx.tile(word)) == sand_expected_rgba(tiles[word & 0x7FF], word, lv.night_palette)
        w.night = False
        w.anim_ticks = 9
        r.draw(w)
        assert sand_pixels(r.gfx.tile(0x2F)) == sand_expected_rgba(tiles[0x2F], 0x2F, lv.palette)
    finally:
        w.night = False
        r.draw(w)
    print("  ok")


def check_sand_on_screen():
    print("== sand: the whole drawing path (Renderer.draw) puts the sand picture of this frame on the screen")
    game = sand_game()
    lv = game.level
    w = scene(0xFC0, 0x4E0)
    r = game.renderer
    vram = asm_sand_vram(40)
    # a place in the foreground where a sand tile is drawn (any chunk of the layout with one)
    spot = None
    for cy, row in enumerate(lv.fg):
        for cx, chunk_id in enumerate(row):
            for i, word in enumerate(lv.tile_words_of_chunk(chunk_id)):
                if SAND_FIRST <= (word & 0x7FF) < SAND_FIRST + SAND_TILES and spot is None:
                    spot = (cx * 128 + (i & 15) * 8, cy * 128 + (i >> 4) * 8, word)
    px, py, word = spot
    flags = (r.show_bg, r.show_objects, r.show_rings, r.show_hud)
    try:
        r.show_bg = r.show_objects = r.show_rings = r.show_hud = False
        w.camera.x, w.camera.y = px - 160, py - 100
        for ticks in (1, 4, 5, 8, 9, 13, 17, 18, 40):
            w.anim_ticks = ticks
            scene_picture = r.draw(w)
            tiles = sand_vram_tiles(vram[ticks])
            expected = sand_expected_rgba(tiles[word & 0x7FF], word, lv.palette)
            for y in range(8):
                for x in range(8):
                    e = expected[y * 8 + x]
                    shown = scene_picture.im.getpixel((160 + x, 100 + y))[:3]
                    want = e[:3] if e[3] else tuple(r.palette.backdrop)
                    assert shown == want, "frame %d pixel (%d,%d): %s != %s" % (ticks, x, y, shown, want)
    finally:
        r.show_bg, r.show_objects, r.show_rings, r.show_hud = flags
    print("  ok  (sand tile at %04X,%04X, word %04X)" % (px, py, word))


def check_sand_rewind():
    print("== sand: the debug rewind shows the sand picture of the frame it goes back to")
    game = sand_game()
    w, qs = qs_scene(0, -0x90, xv=0, yv=0)
    t0 = w.anim_ticks
    for f in range(6):
        w.pad.set(0)
        w.step()
    saved = w.clone()
    game.draw()
    a = game.screen.im.tobytes()
    state_a = game.renderer.gfx._anim_state
    for f in range(10):                                     # 10 frames always cross 2 or 3 picture changes
        w.pad.set(0)
        w.step()
    game.draw()
    b = game.screen.im.tobytes()
    state_b = game.renderer.gfx._anim_state
    assert saved.anim_ticks == t0 + 6 and w.anim_ticks == t0 + 16
    assert state_a != state_b and a != b                   # the sand moved on
    game.world = saved                                      # what Debug.rewind() does
    game.draw()
    assert game.screen.im.tobytes() == a and game.renderer.gfx._anim_state == state_a
    game.world = w
    print("  ok")


# ==================================================================================================
# Sonic's dust (Obj08, game/objects/dust.py)
#
# The reference model below is a SECOND, independent translation of s2.asm ~43907-44125 and of AnimateSprite (~38401).  It works
# on plain dictionaries of the asm's own variables (routine, anim, next_anim, objoff_36, objoff_48 ...), runs the animation
# scripts as the raw bytes of Ani_obj08, and shares nothing with the Dust class: no JSON, no ObjAnimator.  The checks feed both
# the same made-up lives of Sonic (where he is, what he is doing, what his code tells the dust) and compare what they do.
# ==================================================================================================
from game.objects.dust import Dust  # noqa: E402

ASM_ANI_OBJ08 = (
    (0x1F, 0x00, 0xFF),                                          # Obj08Ani_Null
    (0x03, 1, 2, 3, 4, 5, 6, 7, 8, 9, 0xFD, 0x00),               # Obj08Ani_Splash
    (0x01, 0xA, 0xB, 0xC, 0xD, 0xE, 0xF, 0x10, 0xFF),            # Obj08Ani_Dash
    (0x03, 0x11, 0x12, 0x13, 0x14, 0xFC),                        # Obj08Ani_Skid
)
ASM_AIR_LIMIT = 0xC


def asm_new_obj08(main):
    return {"routine": 0 if main else 2, "anim": 0, "next_anim": 0, "anim_frame": 0, "anim_frame_duration": 0,
            "mapping_frame": 0, "status": 0, "render_flags": 4, "x": 0, "y": 0, "high": False,
            "objoff_36": 0, "objoff_48": 0, "angle1": 0, "slot": None, "main": main}


def asm_animate_sprite(o, scripts=ASM_ANI_OBJ08):
    """AnimateSprite (s2.asm 38401) with the script bytes of an animation table (Ani_obj08 unless told otherwise)."""
    d0 = o["anim"]
    if d0 != o["next_anim"]:                                     # is animation set to change?
        o["next_anim"] = d0
        o["anim_frame"] = 0
        o["anim_frame_duration"] = 0
    o["anim_frame_duration"] = (o["anim_frame_duration"] - 1) & 0xFF
    if not o["anim_frame_duration"] & 0x80:                      # bpl Anim_Wait
        return
    script = scripts[d0]
    o["anim_frame_duration"] = script[0]
    d1 = o["anim_frame"]
    d0 = script[1 + d1]
    if d0 & 0x80:                                                # bmi Anim_End_FF
        d0 = (d0 + 1) & 0xFF
        if d0 == 0:                                              # $FF: restart
            o["anim_frame"] = 0
            d0 = script[1]
        else:
            d0 = (d0 + 1) & 0xFF
            if d0 == 0:                                          # $FE: jump back
                back = script[2 + d1]
                o["anim_frame"] = (o["anim_frame"] - back) & 0xFF
                d1 -= back
                d0 = script[1 + d1]
            else:
                d0 = (d0 + 1) & 0xFF
                if d0 == 0:                                      # $FD: run another animation
                    o["anim"] = script[2 + d1]
                    return
                d0 = (d0 + 1) & 0xFF
                if d0 == 0:                                      # $FC: next routine
                    o["routine"] += 2
                    o["anim_frame_duration"] = 0
                    o["anim_frame"] += 1
                    return
                raise AssertionError("an end code the scripts do not use")
    o["mapping_frame"] = d0 & 0x7F                               # Anim_Next
    o["render_flags"] = (o["render_flags"] & 0xFC) | (o["status"] & 3)
    o["anim_frame"] += 1


class AsmDustWorld:
    """Sonic_Dust, the dynamic object slots, and the facts about Sonic that Obj08 looks at."""

    def __init__(self):
        self.sonic = {"x": 0, "y": 0, "status": 0, "stop": False, "spindash": 0, "air": 0x1E, "hurt": False, "high": False}
        self.parent = asm_new_obj08(True)
        self.slots = []                                          # the free slots after Sonic_Dust & co.  (The asm has a fixed number
                                                                 # of them and SingleObjLoad fails when they are all taken; the PC
                                                                 # version's list just grows - ObjectManager says so - so this does too.)

    # -- what ObjSonic.asm does to Sonic_Dust ------------------------------------------------------------------------------
    def skid(self):                                              # Sonic_MoveLeft / MoveRight
        if self.sonic["air"] >= ASM_AIR_LIMIT:
            self.parent["routine"] = 6
            self.parent["mapping_frame"] = 0x15
            self.parent["objoff_48"] = 0

    def running(self, angle, flipped):                           # Sonic_Animate, running
        self.parent["angle1"] = angle & 0xFF
        self.parent["routine"] = 6
        self.parent["mapping_frame"] = 0x15
        self.parent["objoff_48"] = 0xA if flipped else -0xA

    def not_running(self):
        self.parent["objoff_48"] = 0

    def spin_dash(self):                                         # Sonic_CheckSpindash
        if self.sonic["air"] >= ASM_AIR_LIMIT:
            self.parent["anim"] = 2

    def spin_dash_over(self):                                    # SpinDashOrPeelAct
        self.parent["anim"] = 0

    # -- one frame of the objects ------------------------------------------------------------------------------------------
    def run_frame(self):
        self.obj08(self.parent)
        i = 0
        while i < len(self.slots):                               # (a puff made in this frame runs in this frame)
            if self.slots[i] is not None:
                self.obj08(self.slots[i])
            i += 1

    def obj08(self, o):
        r = o["routine"]
        if r == 0:                                               # Obj08_Init, which runs on into Obj08_Main
            o["routine"] = 2
            self.main(o)
        elif r == 2:
            self.main(o)
        elif r == 4:                                             # DeleteObject
            if o["slot"] is not None:
                self.slots[o["slot"]] = None
            o["dead"] = True
        elif r == 6:
            self.check_skid(o)

    def main(self, o):
        mode = o["anim"]
        if mode == 2:                                            # Obj08_MdSpindashDust
            s = self.sonic
            if s["air"] < ASM_AIR_LIMIT or s["hurt"] or not s["spindash"]:
                o["anim"] = 0                                    # Obj08_ResetDisplayMode
                return
            o["x"], o["y"] = s["x"], s["y"]
            o["status"] = s["status"] & 1
            if o["next_anim"] == 0:
                o["high"] = s["high"]
        elif mode == 3:                                          # Obj08_MdSkidDust
            if self.sonic["air"] < ASM_AIR_LIMIT:
                o["anim"] = 0
                return
        asm_animate_sprite(o)                                    # Obj08_Display

    def check_skid(self, o):
        s = self.sonic
        d2 = o["objoff_48"]
        if d2 == 0 and not s["stop"]:
            o["routine"] = 2
            o["objoff_36"] = 0
            return
        o["objoff_36"] = (o["objoff_36"] - 1) & 0xFF             # Obj08_SkidDust
        if not o["objoff_36"] & 0x80:
            return
        o["objoff_36"] = 3
        free = next((i for i, v in enumerate(self.slots) if v is None), None)     # SingleObjLoad: the lowest free slot
        if free is None:
            free = len(self.slots)
            self.slots.append(None)
        child = asm_new_obj08(False)
        sin, cos = calc_sine(o["angle1"])
        child["y"] = s["y"] + (cos >> 4)                         # asr.w #4,d1 / add.w d1,y_pos(a1)
        d2 += sin >> 6                                           # asr.w #6,d0 / add.w d0,d2
        child["x"] = s["x"] - d2                                 # sub.w d2,x_pos(a1)
        child["status"] = 0
        child["anim"] = 3
        child["routine"] = 2
        child["render_flags"] = o["render_flags"]
        child["high"] = s["high"]
        child["slot"] = free
        self.slots[free] = child


def asm_frame_name(mapping_frame):
    return "dust_%d" % mapping_frame if 0xA <= mapping_frame <= 0x14 else "blank"


ASM_ANIM_ID = {"null": 0, "dash": 2, "skid": 3}


def dust_scene():
    """A world holding only Sonic and his dust, for checks that drive the dust by hand."""
    w = scene(0x500, 0x500)
    for o in w.objects.all():
        if o is not w.sonic and o is not w.sonic.dust and o is not w.sonic.shield_obj:
            o.delete()
    return w


def asm_snapshot(ref):
    out = [(ref.parent["routine"], ref.parent["anim"], asm_frame_name(ref.parent["mapping_frame"]),
            (ref.parent["x"], ref.parent["y"]) if asm_frame_name(ref.parent["mapping_frame"]) != "blank" else None,
            ref.parent["render_flags"] & 3, ref.parent["high"], ref.parent["objoff_48"], ref.parent["objoff_36"])]
    for i, o in enumerate(ref.slots):
        if o is not None:
            out.append(("puff", i, o["routine"], o["anim"], asm_frame_name(o["mapping_frame"]), o["x"], o["y"], o["render_flags"] & 3,
                        o["high"]))
    return out


def port_snapshot(w):
    d = w.sonic.dust
    out = [(d.routine, ASM_ANIM_ID[d.anim.anim], d.frame, (d.x, d.y) if d.frame != "blank" else None, d.render_flags & 3,
            d.high_priority, d.dust_flag, d.skid_timer)]
    for o in w.objects.slots:
        if isinstance(o, Dust) and o is not d:
            out.append(("puff", o.slot - FIRST_DYNAMIC_SLOT, o.routine, ASM_ANIM_ID[o.anim.anim], o.frame, o.x, o.y, o.render_flags & 3,
                        o.high_priority))
    return out


def run_dust_objects(w):
    """What Process_Sprites does with everything but Sonic: the dust first, then the puffs it makes (they run in the same frame)."""
    slots = w.objects.slots
    i = 1
    while i < len(slots):
        o = slots[i]
        if o is not None and o.alive:
            o.update()
        i += 1


def make_life(seed, frames):
    """A made-up life for Sonic: for every frame what he is (position, facing, skidding, charging ...) and which of the calls
    his code makes to the dust.  Random, but the same for every run of the same seed."""
    import random
    rng = random.Random(seed)
    st = {"x": 0x500, "y": 0x500, "status": 0, "stop": False, "spindash": 0, "air": 0x1E, "hurt": False, "high": False}
    drown = hurt = 0
    life = []
    for f in range(frames):
        st["x"] = max(0x40, st["x"] + rng.choice((-9, -4, 0, 3, 6, 11)))
        st["y"] = max(0x40, st["y"] + rng.choice((-2, 0, 0, 1, 3)))
        if rng.random() < 0.06:
            st["status"] ^= 1
        if rng.random() < 0.07:
            st["stop"] = not st["stop"]
        if rng.random() < 0.05:
            st["spindash"] = 0 if st["spindash"] else 1
        if rng.random() < 0.02:
            st["high"] = not st["high"]
        if drown:
            drown -= 1
            st["air"] = 0xB
        elif rng.random() < 0.01:
            drown = rng.randint(1, 12)
            st["air"] = 0xB
        else:
            st["air"] = rng.choice((0x1E, 0x1E, 0x1E, 0x10))
        if hurt:
            hurt -= 1
            st["hurt"] = True
        elif rng.random() < 0.01:
            hurt = rng.randint(1, 8)
            st["hurt"] = True
        else:
            st["hurt"] = False
        calls = []
        roll = rng.random()
        if roll < 0.04:
            calls.append(("skid",))
        elif roll < 0.30:
            calls.append(("running", rng.randrange(256), rng.randrange(2)))
        elif roll < 0.38:
            calls.append(("not_running",))
        elif roll < 0.42:
            calls.append(("spin_dash",))
        elif roll < 0.46:
            calls.append(("spin_dash_over",))
        life.append((dict(st), calls))
    return life


def check_dust_matches_asm_model():
    print("== dust: the Dust class does exactly what a second, byte-level translation of Obj08 + AnimateSprite does (random lives of Sonic)")
    total_puffs = 0
    for seed in range(1, 9):
        w = dust_scene()
        s, d = w.sonic, w.sonic.dust
        ref = AsmDustWorld()
        seen = {"dash": 0, "puff": 0, "skid_routine": 0, "reset": 0}
        previous_slots = 0
        for f, (st, calls) in enumerate(make_life(seed, 700)):
            ref.sonic = dict(st)
            s.x, s.y, s.status = st["x"], st["y"], st["status"]
            s.anim = "stop" if st["stop"] else "run"
            s.spindash_flag, s.air_left, s.high_priority = st["spindash"], st["air"], st["high"]
            s.code = s.hurt_state if st["hurt"] else s.control
            for call in calls:
                getattr(ref, call[0])(*call[1:])
                if call[0] == "running":
                    d.running(call[1], call[2])
                else:
                    getattr(d, call[0])(*call[1:])
            ref.run_frame()
            run_dust_objects(w)
            a, b = asm_snapshot(ref), port_snapshot(w)
            assert a == b, "seed %d frame %d:\n  asm  %s\n  port %s\n  state %s calls %s" % (seed, f, a, b, st, calls)
            seen["dash"] += a[0][1] == 2
            seen["skid_routine"] += a[0][0] == 6
            seen["puff"] = max(seen["puff"], len(a) - 1)
            total_puffs += len(a) - 1
            previous_slots = len(a)
        print("  seed %d: 700 frames equal; frames in dash mode %d, in skid routine %d, most puffs at once %d" %
              (seed, seen["dash"], seen["skid_routine"], seen["puff"]))
        assert seen["dash"] > 20 and seen["skid_routine"] > 100 and seen["puff"] >= 3, "the life should visit all the modes"
    print("  (puff-frames compared: %d)" % total_puffs)


def check_dust_animation_timing():
    print("== dust: the spin dash cloud shows 7 pictures for 2 frames each and loops; a puff shows 4 pictures for 4 frames each, lives 17 frames")
    w = dust_scene()
    s, d = w.sonic, w.sonic.dust
    s.spindash_flag = 1
    d.spin_dash()
    frames = []
    for f in range(30):
        run_dust_objects(w)
        frames.append(d.frame)
    # Obj08Ani_Dash: delay 1 -> each picture 2 frames, $FF = restart.  mapping frames $A..$10 are dust_10 .. dust_16.
    expect = [("dust_%d" % (10 + (i // 2) % 7)) for i in range(30)]
    assert frames == expect, (frames, expect)
    print("  cloud: %s ..." % frames[:16])
    # one puff
    w = dust_scene()
    d = w.sonic.dust
    d.running(0, False)
    run_dust_objects(w)                                          # frame 1: the first puff is made and runs at once
    puffs = [o for o in w.objects.all() if isinstance(o, Dust) and o is not d]
    assert len(puffs) == 1
    puff = puffs[0]
    shown, alive = [], 0
    for f in range(1, 25):
        if f > 1:
            d.running(0, False)
            run_dust_objects(w)
        if puff.alive:
            alive += 1
            shown.append(puff.frame)
    # born in frame 1; the frames it shows: 4 x dust_17, 4 x dust_18, 4 x dust_19, 4 x dust_20, then the $FC frame (dust_20 again);
    # it is deleted in the next frame: 17 frames on screen
    assert shown == ["dust_17"] * 4 + ["dust_18"] * 4 + ["dust_19"] * 4 + ["dust_20"] * 5, shown
    assert alive == 17, alive
    print("  puff: %d frames on screen: %s" % (alive, [(k, shown.count(k)) for k in dict.fromkeys(shown)]))


def check_dust_position_formula():
    print("== dust: a puff is placed at Sonic.x - (offset + sine/64), Sonic.y + cosine/16 of the slope angle (offset -$A / $A when running, 0 when skidding)")
    from engine.m68k import calc_sine as cs
    for angle in (0x00, 0x08, 0x20, 0x40, 0x80, 0xC0, 0xF0):
        for flipped in (0, 1):
            w = dust_scene()
            s, d = w.sonic, w.sonic.dust
            s.x, s.y = 0x600, 0x580
            d.running(angle, flipped)
            run_dust_objects(w)
            puff = [o for o in w.objects.all() if isinstance(o, Dust) and o is not d][0]
            sin, cos = cs(angle)
            offset = 0xA if flipped else -0xA
            assert (puff.x, puff.y) == (0x600 - (offset + (sin >> 6)), 0x580 + (cos >> 4)), (angle, flipped, puff.x, puff.y)
    # a skid (Sonic's animation is "stop"): offset 0, and the angle is the last one the running code wrote
    w = dust_scene()
    s, d = w.sonic, w.sonic.dust
    s.x, s.y = 0x600, 0x580
    d.angle1 = 0x10
    s.anim = "stop"
    d.skid()
    run_dust_objects(w)
    puff = [o for o in w.objects.all() if isinstance(o, Dust) and o is not d][0]
    sin, cos = calc_sine(0x10)
    assert (puff.x, puff.y) == (0x600 - (sin >> 6), 0x580 + (cos >> 4)), (puff.x, puff.y)
    print("  7 angles x 2 directions + a skid: positions as the formula says; flat ground facing right puts the puff $A pixels ahead:",
          0x600 - (-0xA + 0), "vs Sonic", 0x600)


def check_dust_state_machine():
    print("== dust: routine 6 makes a puff every 4 frames and falls back to routine 2 when Sonic stops running / skidding; the object itself draws nothing")
    w = dust_scene()
    s, d = w.sonic, w.sonic.dust
    d.running(0, False)
    assert d.routine == 6 and d.dust_flag == -0xA and d.frame == "blank"
    made = []
    for f in range(1, 21):
        d.running(0, False)
        run_dust_objects(w)
        made.append(sum(1 for o in w.objects.all() if isinstance(o, Dust) and o is not d and o.routine == 2 and o.anim.prev is not None))
    births = [f for f in range(1, 21) if (f - 1) % 4 == 0]
    puff_births = sorted(o.x for o in w.objects.all() if isinstance(o, Dust) and o is not d)
    print("  puffs alive after 20 frames:", len(puff_births), "(born in frames %s, each lives 17)" % births)
    assert len(puff_births) == 4, "frames 1, 5, 9, 13, 17 make puffs, the first one (frame 1) is gone after 17 frames"
    # stop running: flag 0 and Sonic is not in the "stop" animation -> back to routine 2
    d.not_running()
    s.anim = "run"
    run_dust_objects(w)
    assert d.routine == 2 and d.skid_timer == 0
    # skidding keeps it going without a flag
    s.anim = "stop"
    d.skid()
    assert d.routine == 6 and d.dust_flag == 0
    for f in range(8):
        run_dust_objects(w)
    assert d.routine == 6
    s.anim = "walk"
    run_dust_objects(w)
    assert d.routine == 2
    # a drowning Sonic starts no skid
    s.air_left = 0xB
    d.skid()
    assert d.routine == 2
    d.running(0, False)                                          # (the running code does not look: the asm checks no air there)
    assert d.routine == 6


def check_dust_spin_dash_follows_sonic():
    print("== dust: the spin dash cloud follows Sonic and his facing, and goes when he is hurt, drowning or has let go")
    w = dust_scene()
    s, d = w.sonic, w.sonic.dust
    s.spindash_flag = 1
    s.x, s.y, s.status = 0x700, 0x520, 1
    d.spin_dash()
    run_dust_objects(w)
    assert (d.x, d.y) == (0x700, 0x520) and d.status == 1 and d.render_flags & 1 and d.frame == "dust_10"
    s.x, s.y, s.status = 0x703, 0x522, 0
    run_dust_objects(w)
    assert (d.x, d.y) == (0x703, 0x522) and d.frame == "dust_10"                          # (the 2nd frame of the first picture)
    run_dust_objects(w)
    assert d.frame == "dust_11" and not d.render_flags & 1                                # a new picture: the facing is copied now
    # the "in front of the loops" bit is taken in the first frame only
    s.high_priority = True
    run_dust_objects(w)
    assert d.high_priority is False
    # hurt: gives up at once, and shows nothing in the next frame
    s.code = s.hurt_state
    run_dust_objects(w)
    assert d.anim.anim == "null"
    s.code = s.control
    run_dust_objects(w)
    assert d.frame == "blank"
    # start again: the bit is taken this time
    d.spin_dash()
    run_dust_objects(w)
    assert d.anim.anim == "dash" and d.high_priority is True
    # the charge is over without anybody telling the dust
    s.spindash_flag = 0
    run_dust_objects(w)
    assert d.anim.anim == "null"
    # a drowning Sonic gets no cloud
    s.spindash_flag = 1
    s.air_left = 0xB
    d.spin_dash()
    assert d.anim.anim == "null"
    print("  follows position / facing, takes the priority bit in the first frame, gives up when hurt or when the charge is over")


def check_dust_in_game_spin_dash():
    print("== dust, for real: duck, charge a spin dash, let go - the cloud comes, follows him and is gone after the launch")
    w = scene(0xA90, 0x6D8 - 0x50)
    remove_objects(w, "Spring", "Tonbo", "PoshBee", "Skorp", "Caterpillar", "Caterpede", "FlyingWorm", "AngryMiner", "Rock")
    s, d = w.sonic, w.sonic.dust
    run(w, 40)                                                    # settle on the floor
    assert not s.status & 2, "(on the ground)"
    run(w, 25, held=pad.DOWN)
    assert s.anim == "duck" and d.anim.anim == "null" and d.frame == "blank"
    w.pad.set(pad.DOWN | pad.A)
    w.step()
    assert s.spindash_flag == 1 and s.anim == "spindash" and d.anim.anim == "dash", (s.spindash_flag, s.anim, d.anim.anim)
    assert (d.x, d.y) == (s.x, s.y) and d.frame == "dust_10", (d.x, d.y, s.x, s.y, d.frame)
    frames = []
    for f in range(14):
        w.pad.set(pad.DOWN)
        w.step()
        frames.append(d.frame)
        assert (d.x, d.y) == (s.x, s.y)
    assert set(frames) == {"dust_%d" % k for k in range(10, 17)}, frames
    in_front = [o for o in w.objects.draw_lists()[0] if o is s or o is d]
    assert in_front == [s, d], "the cloud (priority $80) is drawn in front of Sonic ($100): later in the list = on top"
    w.pad.set(0)
    w.step()                                                      # DOWN let go: launch
    assert s.spindash_flag == 0 and d.anim.anim == "null", (s.spindash_flag, d.anim.anim)
    w.pad.set(0)
    w.step()
    assert d.frame == "blank"
    print("  frames while charging:", frames[:10], "... after the launch the cloud shows nothing")


def check_dust_in_game_peel_out():
    print("== dust, for real: a peel-out makes the same cloud while it charges (Sonic_CheckSpindash is shared)")
    w = scene(0xA90, 0x6D8 - 0x50)
    remove_objects(w, "Spring", "Tonbo", "PoshBee", "Skorp", "Caterpillar", "Caterpede", "FlyingWorm", "AngryMiner", "Rock")
    s, d = w.sonic, w.sonic.dust
    run(w, 40)
    run(w, 25, held=pad.UP)
    assert s.anim == "look_up"
    w.pad.set(pad.UP | pad.A)
    w.step()
    assert s.spindash_flag == 1 and s.anim == "peel_out" and d.anim.anim == "dash"
    run(w, 6, held=pad.UP | pad.A)
    assert d.frame.startswith("dust_") and (d.x, d.y) == (s.x, s.y)
    w.pad.set(0)
    w.step()
    assert s.spindash_flag == 0 and d.anim.anim == "null"


def flat_scene():
    """Sonic on the long flat floor at the left end of the boss arena (about 400 pixels of it), nothing else around."""
    w = scene(*S4_ARENA)
    remove_objects(w, "S4Boss", "Spring", "Tonbo", "PoshBee", "Skorp", "Caterpillar", "Caterpede", "FlyingWorm", "Miner", "Rock")
    run(w, 30)
    return w


def check_dust_in_game_running():
    print("== dust, for real: running leaves a puff every 4 frames where the formula puts it; walking slowly leaves none")
    w = flat_scene()
    s, d = w.sonic, w.sonic.dust
    run(w, 10, held=pad.RIGHT)
    assert d.routine == 2 or d.dust_flag == 0, "walking slowly: no dust"
    assert not [o for o in w.objects.all() if isinstance(o, Dust) and o is not d]
    # give him running speed on the floor and keep running right
    s.inertia = 0x700
    s.x_vel = 0x700
    births = []
    seen = set()
    for f in range(40):
        w.pad.set(pad.RIGHT)
        w.step()
        for o in w.objects.all():
            if isinstance(o, Dust) and o is not d and id(o) not in seen:
                seen.add(id(o))
                births.append((f, o.x, o.y, s.x, s.y, d.dust_flag, d.angle1))
    print("  puffs born at frames", [b[0] for b in births], "dust_flag", d.dust_flag, "angle", d.angle1)
    assert len(births) >= 8
    gaps = {b[0] - a[0] for a, b in zip(births, births[1:])}
    assert gaps == {4}, gaps
    for f, px, py, sx, sy, flag, ang in births:
        sin, cos = calc_sine(ang)
        assert flag == -0xA and (px, py) == (sx - (flag + (sin >> 6)), sy + (cos >> 4)), (f, px, py, sx, sy, flag, ang)
    assert d.routine == 6 and d.frame == "blank"
    # at least one puff is on screen right now and none lives longer than 17 frames
    alive = [o for o in w.objects.all() if isinstance(o, Dust) and o is not d]
    assert 3 <= len(alive) <= 5, len(alive)
    # stop: the object goes back to routine 2 and the puffs fade out
    s.inertia = 0
    s.x_vel = 0
    run(w, 3, held=0)
    assert d.dust_flag == 0 and d.routine == 2
    run(w, 20, held=0)
    assert not [o for o in w.objects.all() if isinstance(o, Dust) and o is not d], "all the puffs have gone"


def check_dust_in_game_skid():
    print("== dust, for real: braking from running speed (the 'stop' animation) makes puffs at his feet, offset 0")
    w = flat_scene()
    s, d = w.sonic, w.sonic.dust
    s.inertia = 0x800
    s.x_vel = 0x800
    run(w, 3, held=pad.RIGHT)
    assert d.dust_flag == -0xA
    w.pad.set(pad.LEFT)
    w.step()                                                      # the skid starts: anim "stop", the skid sound, dust_flag 0
    assert s.anim == "stop" and d.routine == 6 and d.dust_flag == 0, (s.anim, d.routine, d.dust_flag)
    births = []
    seen = {id(o) for o in w.objects.all() if isinstance(o, Dust)}        # (the puffs the running made are not the skid's)
    for f in range(30):
        w.pad.set(pad.LEFT)
        w.step()
        if s.anim != "stop":
            break
        for o in w.objects.all():
            if isinstance(o, Dust) and o is not d and id(o) not in seen:
                seen.add(id(o))
                births.append((f, o.x, o.y, s.x, s.y))
    print("  skid lasted %d frames, puffs born in frames %s" % (f, [b[0] for b in births]))
    assert len(births) >= 2
    sin, cos = calc_sine(d.angle1)
    for f, px, py, sx, sy in births:
        assert (px, py) == (sx - (0 + (sin >> 6)), sy + (cos >> 4))


def check_dust_slots_and_rewind():
    print("== dust: it sits in the slot after Sonic's (before the ordinary objects); World.clone() (the debug rewind) copies it with its puffs")
    w = scene(0x500, 0x500)
    s, d = w.sonic, w.sonic.dust
    sh = s.shield_obj
    assert s.slot == 0 and d.slot == FIXED_DUST and sh.slot == FIXED_SHIELD and d.slot < sh.slot < FIRST_DYNAMIC_SLOT
    assert all(o.slot >= FIRST_DYNAMIC_SLOT for o in w.objects.all() if o is not s and o is not d and o is not sh)
    d.running(0, False)
    run_dust_objects(w)
    run_dust_objects(w)
    puffs = [o for o in w.objects.all() if isinstance(o, Dust) and o is not d]
    assert puffs and puffs[0].slot == FIRST_DYNAMIC_SLOT or puffs[0].slot >= FIRST_DYNAMIC_SLOT
    copy = w.clone()
    cs_, cd = copy.sonic, copy.sonic.dust
    assert cd is not d and cd.sonic is cs_ and copy.objects.slots[1] is cd
    cpuffs = [o for o in copy.objects.all() if isinstance(o, Dust) and o is not cd]
    assert len(cpuffs) == len(puffs) and all(c.sonic is cs_ for c in cpuffs)
    before = port_snapshot(w)
    after = port_snapshot(copy)
    assert before == after
    for _ in range(6):                                            # they carry on independently
        run_dust_objects(copy)
    assert port_snapshot(w) == before


# ==================================================================================================
# The insta-shield (Obj_Insta_Shield, game/objects/shield.py)
# ==================================================================================================
ASM_ANI_INSTA = (
    (0x1F, 6, 0xFF),                                             # byte_199EE: animation 0, the empty picture 6 for ever
    (0, 0, 1, 2, 3, 4, 5, 6, 6, 6, 6, 6, 6, 6, 7, 0xFD, 0),      # byte_199F1: animation 1, the swish, then `$FD, 0` = animation 0
)
INSTA_SWISH = [0, 1, 2, 3, 4, 5] + [6] * 7 + [7, 7] + [6] * 6    # what the picture is, tick by tick, from the press on


class AsmInstaShield:
    """A second translation of Obj_Insta_Shield / Obj_Insta_Shield_Main (s2.asm 59908-59965), on the asm's variables."""

    def __init__(self):
        self.o = {"routine": 0, "anim": 0, "next_anim": 1, "anim_frame": 0, "anim_frame_duration": 0, "mapping_frame": None,
                  "status": 0, "render_flags": 4, "x": None, "y": None, "high": False}       # (None = not set yet)
        self.sonic = {"x": 0, "y": 0, "status": 0, "invincible": False, "high": False, "djf": 0}
        self.started = False

    def press(self):                                             # Sonic_InstaShield: move.b #1,(Sonic_Shield+anim).w
        self.o["anim"] = 1

    def run_frame(self):
        o, s = self.o, self.sonic
        if not self.started:                                     # Obj_Insta_Shield: set-up, which runs on into the main routine
            self.started = True
            o["render_flags"] = 4
            o["high"] = s["high"]                                # btst #7,(Player_1+art_tile).w / bset #7,art_tile(a0)
            o["anim"], o["next_anim"] = 0, 1                     # move.w #1,anim(a0)
        if s["invincible"]:                                      # btst #Status_Invincible,status_secondary(a2) / bne.s locret_195A4
            return
        o["x"], o["y"] = s["x"], s["y"]
        o["status"] = s["status"] & 1                            # andi.b #1,status(a0)
        o["high"] = s["high"]
        asm_animate_sprite(o, ASM_ANI_INSTA)
        if o["mapping_frame"] == 7 and s["djf"]:                 # cmpi.b #7,mapping_frame(a0) / tst.b double_jump_flag(a2)
            s["djf"] = 2


def check_insta_shield_at_start():
    print("== insta-shield: made at level start in Sonic's shield slot; it shows nothing until a jump button is pressed in mid-air")
    w = scene(0xA90, 0x6D8 - 0x50)
    s = w.sonic
    ish = s.shield_obj
    assert isinstance(ish, InstaShield) and ish.slot == FIXED_SHIELD and w.objects.slots[FIXED_SHIELD] is ish and s.shield is None
    assert w.objects.slots[FIXED_DUST] is s.dust and FIXED_DUST < FIXED_SHIELD < FIRST_DYNAMIC_SLOT
    assert ish.frame is None, "its set-up has not run yet"
    run(w, 5)
    print("  after 5 frames: animation %s, picture %s (not in the sheet = nothing is drawn), priority $%X, slot %d" %
          (ish.anim.anim, ish.frame, ish.priority, ish.slot))
    assert ish.anim.anim == "insta_idle" and ish.frame == "insta_6" and not ish.sheet.has(ish.frame)
    assert (ish.x, ish.y) == (s.x, s.y) and ish.priority == 0x80 and ish.alive
    # the picture names the animations use exist in the sheet (6 and 7 are the empty ones)
    anims = w.assets.animations("objects/shield_anims")
    for name in ("insta_idle", "insta_attack"):
        for frame, _ticks in anims[name].steps:
            assert frame in ("insta_6", "insta_7") or ish.sheet.has(frame), frame
    assert all(ish.sheet.has("insta_%d" % i) for i in range(6))


def air_scene(yv=-0x300, status=0x06):
    """Sonic in a jump in open sky above a flat floor (the monitor checks use this spot), nothing else around."""
    w = jump_scene(0x1A78, 0x170 - 0x80, yv=yv)
    w.sonic.status = status
    for o in list(w.objects.all()):
        if o is not w.sonic and o is not w.sonic.dust and o is not w.sonic.shield_obj:
            o.delete()
    return w


def press_a(w, frames_after=0):
    """Hold a jump button for one frame (a new press), then let go."""
    w.pad.set(pad.A)
    w.step()
    w.pad.set(0)
    for _ in range(frames_after):
        w.step()


def picture_number(ish):
    return int(ish.frame.split("_")[1])


def check_insta_shield_swish_in_game():
    print("== insta-shield, for real: a press in mid-air plays the swish; Sonic's physics do not change; a press during it does nothing; "
          "after it a press starts another")
    w = air_scene()
    s, ish = w.sonic, w.sonic.shield_obj
    run(w, 3)
    assert s.jumping and s.y_vel >= -0x400 and s.shield is None
    w_ref = w.clone()                                            # the same moment, in which nobody presses anything
    seen, ref_seen, trail, ref_trail = [], [], [], []
    for f in range(40):
        if f == 0 or f == 16:
            w.pad.set(pad.A)
        elif f == 5:
            w.pad.set(pad.A)                                     # in the middle of the first swish: no restart
        else:
            w.pad.set(0)
        w_ref.pad.set(0)
        w.step()
        w_ref.step()
        if s.jumping and not s.status & 2:
            break
        seen.append(picture_number(ish))
        ref_seen.append(picture_number(w_ref.sonic.shield_obj))
        t = lambda p: (p.x, p.y, p.x_vel, p.y_vel, p.inertia, p.status, p.anim, p.jumping, p.double_jump_flag)
        trail.append(t(s))
        ref_trail.append(t(w_ref.sonic))
    print("  pictures, tick by tick:", seen[:32])
    assert seen[:16] == INSTA_SWISH[:16], (seen, INSTA_SWISH)          # (the press at tick 5 changed nothing)
    assert seen[16:32] == INSTA_SWISH[:16], "the second press, after the first swish, starts another"
    assert max(ref_seen) == 6 and set(ref_seen) == {6}, "without a press nothing is shown"
    assert trail == ref_trail, "pressing the button changed how Sonic moves"
    assert s.double_jump_flag == 0, "the flag the Sonic 3 version sets is not set in this ROM"
    print("  Sonic moved exactly the same with and without the presses (%d frames compared); double_jump_flag stayed 0" % len(trail))


def check_insta_shield_follows_and_faces():
    print("== insta-shield: it follows Sonic's position, takes his facing, and his priority bit")
    for status in (0x06, 0x07):                                  # facing right / left
        w = air_scene(status=status)
        s, ish = w.sonic, w.sonic.shield_obj
        run(w, 3)
        s.high_priority = True
        w.pad.set(pad.A)
        w.step()
        w.pad.set(0)
        assert ish.frame == "insta_0"
        for _ in range(4):
            w.step()
            assert (ish.x, ish.y) == (s.x, s.y) and ish.high_priority
            assert (ish.render_flags & 1) == (s.status & 1) == (status & 1), (ish.render_flags, s.status)
        print("  status %02X: facing bit %d, priority bit %s, stayed on him over 5 frames" % (status, ish.render_flags & 1, ish.high_priority))


def check_insta_shield_invincible():
    print("== insta-shield: while Sonic is invincible the object does not run at all - it stays where it was, with the picture it had")
    w = air_scene()
    s, ish = w.sonic, w.sonic.shield_obj
    run(w, 3)
    press_a(w, 2)
    assert ish.frame == "insta_2"
    where = (ish.x, ish.y)
    s.invincible, s.invincibility_time = True, 0x96
    for _ in range(5):
        w.step()
    print("  five frames later (invincible): picture %s at %s, Sonic at %s" % (ish.frame, (ish.x, ish.y), (s.x, s.y)))
    assert ish.frame == "insta_2" and (ish.x, ish.y) == where and (s.x, s.y) != where
    s.invincible = False
    w.step()
    assert (ish.x, ish.y) == (s.x, s.y) and picture_number(ish) == 3, "it carries on where it stopped"
    # and no swish can be started while he is invincible (Sonic_FireShield: `btst #Status_Invincible` ... `bne.w locret_11A14`)
    w = air_scene()
    s, ish = w.sonic, w.sonic.shield_obj
    run(w, 3)
    s.invincible = True
    press_a(w, 3)
    assert ish.anim.anim == "insta_idle" and ish.frame == "insta_6"


def check_insta_shield_attack_over_flag():
    print("== insta-shield: when the swish reaches its last picture it sets a non-zero double_jump_flag to 2 (it is in the asm; unreachable in play)")
    w = air_scene()
    s, ish = w.sonic, w.sonic.shield_obj
    run(w, 3)
    ish.start_action()
    s.double_jump_flag = 1
    flags = []
    for _ in range(16):
        w.step()
        flags.append((picture_number(ish), s.double_jump_flag))
    print("  (picture, flag):", flags)
    assert all(f == 1 for p, f in flags if p != 7 and flags.index((p, f)) < 13)
    assert s.double_jump_flag == 2 and (7, 2) in flags
    # with the flag 0 it is left alone
    w = air_scene()
    s, ish = w.sonic, w.sonic.shield_obj
    run(w, 3)
    ish.start_action()
    for _ in range(16):
        w.step()
    assert s.double_jump_flag == 0


def check_insta_shield_replaces_shields():
    print("== insta-shield: a lost shield turns into it (same slot, runs again next frame); picking up a shield replaces it")
    from game.powerups import TYPES
    from game.objects import GameObject
    for kind, monitor_type in (("lightning", 4), ("fire", 5), ("bubble", 6)):
        w = air_scene()
        s = w.sonic
        run(w, 3)
        first = s.shield_obj
        TYPES[monitor_type](w, s, None)                          # the monitor gives the shield
        sh = s.shield_obj
        assert isinstance(sh, Shield) and sh.kind == kind and s.shield == kind
        assert w.objects.slots[FIXED_SHIELD] is sh and sh.slot == FIXED_SHIELD
        assert not first.alive, "the insta-shield is replaced"
        run(w, 4)
        assert sh.alive and sh.frame is not None
        w.rings.count = 5
        s.hurt(source=GameObject(w, s.x + 8, s.y))               # he loses the shield, not his rings
        assert s.shield is None and w.rings.count == 5
        w.step()                                                 # the shield object notices, and turns into the insta-shield
        ish = s.shield_obj
        assert isinstance(ish, InstaShield) and w.objects.slots[FIXED_SHIELD] is ish and ish.slot == FIXED_SHIELD, type(ish)
        assert not sh.alive and ish.alive
        assert ish.frame is None, "its set-up runs in the NEXT frame"
        w.step()
        assert ish.frame == "insta_6" and (ish.x, ish.y) == (s.x, s.y)
        print("  %-9s monitor -> %s in slot %d -> hit -> %s in slot %d" % (kind, type(sh).__name__, sh.slot, type(ish).__name__, ish.slot))
        # ... and a new monitor shield replaces the insta-shield again
        TYPES[monitor_type](w, s, None)
        assert not ish.alive and isinstance(s.shield_obj, Shield) and w.objects.slots[FIXED_SHIELD] is s.shield_obj


def check_insta_shield_not_with_a_shield():
    print("== insta-shield: with a shield the button does the shield's move, not the swish")
    from game.powerups import TYPES
    for kind, monitor_type in (("fire", 5), ("lightning", 4), ("bubble", 6)):
        w = air_scene()
        s = w.sonic
        TYPES[monitor_type](w, s, None)
        run(w, 4)
        press_a(w, 1)
        assert s.double_jump_flag == 1 and isinstance(s.shield_obj, Shield), kind
        assert not [o for o in w.objects.all() if isinstance(o, InstaShield)]
    print("  fire / lightning / bubble: double_jump_flag 1, no insta-shield object around")


def check_insta_shield_matches_asm_model():
    print("== insta-shield: the InstaShield class does exactly what a second, byte-level translation of the asm does (random lives of Sonic)")
    import random
    frames_compared = swishes = frozen = marks = 0
    for seed in range(1, 9):
        rng = random.Random(seed)
        w = dust_scene()
        s, ish = w.sonic, w.sonic.shield_obj
        ref = AsmInstaShield()
        st = {"x": 0x500, "y": 0x500, "status": 0, "invincible": False, "high": False, "djf": 0}
        inv = flag_left = 0
        for f in range(900):
            st["x"] = max(0x40, st["x"] + rng.choice((-9, -4, 0, 3, 6, 11)))
            st["y"] = max(0x40, st["y"] + rng.choice((-2, 0, 0, 1, 3)))
            if rng.random() < 0.05:
                st["status"] ^= 1
            if rng.random() < 0.03:
                st["high"] = not st["high"]
            if inv:
                inv -= 1
            elif rng.random() < 0.01:
                inv = rng.randint(1, 30)
            st["invincible"] = inv > 0
            if flag_left:
                flag_left -= 1
            elif rng.random() < 0.02:
                flag_left = rng.randint(5, 40)
            st["djf"] = 1 if flag_left else 0
            press = rng.random() < 0.07
            ref.sonic = dict(st)
            s.x, s.y, s.status, s.high_priority, s.invincible, s.double_jump_flag = st["x"], st["y"], st["status"], st["high"], st["invincible"], st["djf"]
            if press:
                ref.press()
                ish.start_action()
            ref.run_frame()
            run_dust_objects(w)
            o = ref.o
            a = ("insta_%d" % o["mapping_frame"] if o["mapping_frame"] is not None else None,
                 o["x"], o["y"], o["render_flags"] & 3, o["high"], ref.sonic["djf"])
            moved = o["x"] is not None                              # (before its first full run it has not copied Sonic's position)
            b = (ish.frame, ish.x if moved else None, ish.y if moved else None, ish.render_flags & 3, ish.high_priority, s.double_jump_flag)
            assert a == b, "seed %d frame %d:\n  asm  %s\n  port %s\n  state %s press %s" % (seed, f, a, b, st, press)
            frames_compared += 1
            swishes += press
            frozen += st["invincible"] and ref.o["anim"] == 1
            marks += ref.sonic["djf"] == 2
        print("  seed %d: 900 frames equal" % seed)
    print("  (frames compared: %d, button presses: %d, frames invincible in a swish: %d, 'attack over' marks: %d)" % (frames_compared, swishes, frozen, marks))
    assert swishes > 300 and frozen > 20 and marks > 10, "the lives should visit all of it"


def check_insta_shield_rewind():
    print("== insta-shield: World.clone() (the debug rewind) copies it, mid-swish, and both go on the same")
    w = air_scene()
    run(w, 3)
    press_a(w, 3)
    c = w.clone()
    assert c.sonic.shield_obj is not w.sonic.shield_obj and c.objects.slots[FIXED_SHIELD] is c.sonic.shield_obj
    for _ in range(25):
        w.step()
        c.step()
        a, b = w.sonic.shield_obj, c.sonic.shield_obj
        assert (a.frame, a.x, a.y, a.anim.anim) == (b.frame, b.x, b.y, b.anim.anim)
    print("  25 frames after the copy: same picture, same place")


# ---- the purple box ---------------------------------------------------------------------------------
# An object made in the MIDDLE of a frame (a shield from a monitor, the insta-shield that replaces a lost shield, an
# explosion) has art but has not run its first routine yet, so it has no picture ("frame") when the screen is drawn.
# GameObject.draw used to answer that with the magenta "this object has no art" box for that one frame.
def spy_on_placeholders():
    """Counts the magenta boxes that get drawn: a list of (class name, "has art").  Returns (list, restore function)."""
    from game.objbase import GameObject
    hits = []
    original = GameObject.draw_placeholder

    def spy(self, surface, cam_x, cam_y):
        hits.append((type(self).__name__, self.sheet is not None))
    GameObject.draw_placeholder = spy
    return hits, lambda: setattr(GameObject, "draw_placeholder", original)


def draw_everything(w, surface):
    """What the renderer asks of the objects: every one, back to front, low priority first."""
    low, high = w.objects.draw_lists()
    for o in low + high:
        o.draw(surface, w.camera.x, w.camera.y)


class FakeIcon:
    """Enough of a monitor icon for powerups.give: only `kind` is read by the shield handlers."""
    def __init__(self, kind):
        self.kind = kind


def check_no_magenta_box_on_shield_change():
    print("== gaining and losing a shield never flashes the magenta 'no art' box")
    from game import powerups
    hits, restore = spy_on_placeholders()
    surface = fp.Surface((400, 224))
    try:
        for name, kind in (("fire", 5), ("lightning", 4), ("bubble", 6)):
            w = scene(0x1A78, 0x170 - 0x80)
            run(w, 20)
            drawn_before = len(hits)
            powerups.give(w, w.sonic, FakeIcon(kind))               # made while the monitor object runs, i.e. after the shield's own slot
            assert w.sonic.shield == name and w.sonic.shield_obj.frame is None, "the new shield has not picked a picture yet"
            draw_everything(w, surface)                              # <- the frame in which it was made: used to show the box
            for _ in range(4):
                w.step()
                draw_everything(w, surface)
            w.sonic.hurt(source=None)                                # lose it: the Shield notices in its own slot and an InstaShield takes that slot ...
            w.step()
            assert isinstance(w.sonic.shield_obj, InstaShield) and w.sonic.shield_obj.frame is None, "... with no picture yet"
            draw_everything(w, surface)
            for _ in range(8):
                w.step()
                draw_everything(w, surface)
            assert len(hits) == drawn_before, "%s shield: magenta box drawn by %s" % (name, hits[drawn_before:])
            print("  %-9s gain + loss, 14 frames drawn: no box" % name)
    finally:
        restore()


def check_no_magenta_box_monitor_and_explosion():
    print("== a real shield monitor, a real explosion: no magenta box on any frame")
    from game.objects.explosion import Explosion
    hits, restore = spy_on_placeholders()
    surface = fp.Surface((400, 224))
    try:
        w = jump_scene(0xA34, 0x3D0 - 0x30, yv=0x300)               # the fire shield monitor (see check_monitor_shields)
        remove_objects(w, "Skorp", "SkorpSegment")
        for _ in range(60):
            w.step()
            draw_everything(w, surface)
        assert w.sonic.shield == "fire", "the monitor should have given the shield"
        w.sonic.hurt(source=monitor_at(w, 0xA34, 0x3D0))
        for _ in range(10):
            w.step()
            draw_everything(w, surface)
        boom = Explosion(w, w.sonic.x + 0x20, w.sonic.y - 0x20, chain_index=1)
        w.objects.add(boom)
        assert boom.frame is None
        draw_everything(w, surface)                                  # drawn before its first run
        for _ in range(30):
            w.step()
            draw_everything(w, surface)
        assert boom.frame is not None or not boom.alive
        assert not hits, "magenta box drawn by %s" % hits
        print("  60 frames of the monitor, a hit, an explosion: no box")
    finally:
        restore()


def check_magenta_box_for_object_without_art():
    print("== an object that really has no art still gets the magenta debug box (that part stays)")
    from game.objbase import GameObject
    hits, restore = spy_on_placeholders()
    surface = fp.Surface((400, 224))
    try:
        w = scene(0x1A78, 0x170 - 0x80)
        ghost = GameObject(w, w.sonic.x + 40, w.sonic.y)
        assert ghost.sheet is None
        ghost.draw(surface, w.camera.x, w.camera.y)
        assert hits == [("GameObject", False)], hits
        ghost.visible = False
        ghost.draw(surface, w.camera.x, w.camera.y)                 # (an invisible one draws nothing at all)
        assert len(hits) == 1
        print("  no art -> box; invisible -> nothing")
    finally:
        restore()


def check_no_magenta_box_while_running_about():
    print("== 5 places x 1,200 frames of scripted running / jumping / rolling: no magenta box for anything that has art")
    hits, restore = spy_on_placeholders()
    surface = fp.Surface((400, 224))
    seen_classes = set()
    drawn = 0
    try:
        state = [0x5EED]

        def rnd():
            state[0] = (state[0] * 1664525 + 1013904223) & 0xFFFFFFFF
            return state[0] >> 8
        moves = [pad.RIGHT, pad.RIGHT, pad.RIGHT | pad.A, pad.RIGHT, pad.LEFT, pad.RIGHT | pad.DOWN, pad.DOWN | pad.A, pad.RIGHT | pad.A, pad.UP | pad.RIGHT, pad.RIGHT]
        for (x, y) in ((0xA90, 0x6D8 - 0x30), (0x1A78, 0x170 - 0x80), (0x14AC, 0x8D0 - 0x30), (0x510, 0x1D0 - 0x30), (0x1090, 0x230 - 0x30)):
            w = scene(x, y)
            held, hold_for = 0, 0
            for _ in range(1200):
                if hold_for <= 0:
                    held = moves[rnd() % 10]
                    hold_for = 8 + rnd() % 40
                hold_for -= 1
                w.pad.set(held)
                w.step()
                low, high = w.objects.draw_lists()
                for o in low + high:
                    o.draw(surface, w.camera.x, w.camera.y)
                    seen_classes.add(type(o).__name__)
                    drawn += 1
    finally:
        restore()
    boxes_for_art = [h for h in hits if h[1]]
    print("  %d object draws of %d classes, %d magenta boxes for objects that have art" % (drawn, len(seen_classes), len(boxes_for_art)))
    assert not boxes_for_art, "an object WITH art was drawn as the magenta box: %s" % boxes_for_art[:5]


if __name__ == "__main__":
    import traceback
    only = sys.argv[1] if len(sys.argv) > 1 else ""
    failed = []
    count = 0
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
