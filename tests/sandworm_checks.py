"""Checks of the sandworm (object $95, game/objects/sandworm.py): the jump program of the head and its five balls, the sand puffs and
splashes, what touches it and what happens when it leaves.

    python tests/sandworm_checks.py            (runs every check)
    python tests/sandworm_checks.py splash     (only the checks whose name contains "splash")

No window is needed: pygame is replaced by tests/fake_pygame.py, like in the other checks.  The numbers come from the asm
(s2.asm 69633 - 69990); each check says which ones.
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)

import levelselect_checks as lc  # noqa: E402   (installs the fake pygame)
import object_checks as oc  # noqa: E402

WORM_X, WORM_Y = 0xB50, 0x6AB          # the first of the four worms of the cave (Objects1.1.bin): mirrored, so it jumps to the right
OTHER_X = 0xBFD                        # the second one (not mirrored), 173 pixels further on


def kinds(w, name):
    return [o for o in w.objects.all() if type(o).__name__ == name]


class Pin:
    """Holds Sonic in the air at (x, y) - call it before every frame.  A test moves him by changing `x` / `y` (and calling `oc.teleport` if it wants
    the objects around the new place to be loaded)."""

    def __init__(self, w, x, y):
        self.w, self.x, self.y = w, x, y

    def __call__(self):
        s = self.w.sonic
        s.x_l, s.y_l = self.x << 16, self.y << 16
        s.x_vel = s.y_vel = 0
        s.invulnerable_time = 0


def scene(sonic_x=WORM_X - 0x40, sonic_y=WORM_Y - 0x90):
    """The cave (section 2 of Arid Valley act 1), Sonic held in the air at (sonic_x, sonic_y) by `pin()` so that nothing hurts him; the
    first worm is loaded.  Returns (world, head, pin)."""
    g = lc.new_game("avz1s2")
    lc.frames(g, 3)
    w = g.world
    w.debug.god_mode = False
    oc.teleport(w, sonic_x, sonic_y)
    pin = Pin(w, sonic_x, sonic_y)
    pin.game = g                                           # (the picture checks draw it)
    pin()
    w.step()
    heads = [h for h in kinds(w, "Sandworm") if h.layout is not None and h.layout.x == WORM_X]
    assert len(heads) == 1, heads
    return w, heads[0], pin


def balls_of(w, head):
    return sorted((b for b in kinds(w, "WormBall") if b.parent is head), key=lambda b: b.subtype)


def run(w, pin, count, each=None):
    for i in range(count):
        pin()
        w.pad.set(0)
        w.step()
        if each:
            each(i)


# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_cave_has_four_worms_and_a_head_makes_five_balls_and_eight_puffs():
    print("== the cave places four sandworms (Objects1.1.bin); a head makes 5 balls (CreateChild6_Simple) and 8 puffs (CreateChild3_NormalRepeated) at once")
    g = lc.new_game("avz1s2")
    lc.frames(g, 3)
    w = g.world
    worms = [(e.x, e.y, e.render_flags & 1) for e in w.level.objects if e.id == 0x95]
    print("  entries:", [(hex(x), hex(y), f) for x, y, f in worms])
    assert sorted(x for x, _, _ in worms) == [0xB50, 0xBFD, 0xCC6, 0xDB4]
    w2, head, pin = scene()
    assert head.render_flags & 1, "the first one is mirrored in the file"
    run(w2, pin, 2)                                        # (a ball made in a slot before the head's runs for the first time one frame later)
    balls = balls_of(w2, head)
    puffs = [p for p in kinds(w2, "SandPuff") if p.parent is head]
    print("  balls: %d, subtypes %s; puffs: %d, subtypes %s" % (len(balls), [b.subtype for b in balls], len(puffs), sorted(p.subtype for p in puffs)))
    assert [b.subtype for b in balls] == [0, 2, 4, 6, 8]
    assert sorted(p.subtype for p in puffs) == [0, 2, 4, 6, 8, 10, 12, 14]
    assert all((b.x, b.y) == (WORM_X, WORM_Y) for b in balls), "the balls are made at the head"
    assert all(b.render_flags & 1 for b in balls), "Change_FlipXUseParent: they copy the head's mirror flag"
    assert head.layout.loaded and head.alive


def check_the_head_and_the_balls_keep_the_timetable_of_the_asm():
    print("== wait 128 frames, jump (65 frames, 130 pixels), wait 64, turn round, wait 128 ...; ball n starts 6 * (n + 1) frames after the head")
    w, head, pin = scene()
    balls = balls_of(w, head)
    jumped = {}
    landed = {}
    turned = {}
    state = {}
    parts = {"head": head, **{"b%d" % b.subtype: b for b in balls}}

    def watch(i):
        frame = i + 1
        for name, o in parts.items():
            code = o.code.__name__
            if state.get(name) != code:
                state[name] = code
                if code == "jump":
                    jumped.setdefault(name, []).append(frame)
                elif code == "wait" and name in jumped and len(jumped[name]) > len(landed.get(name, [])):
                    landed.setdefault(name, []).append(frame)
            f = o.render_flags & 1
            if turned.get(name) != f:
                turned[name] = f

    run(w, pin, 520, watch)
    print("  head jumps at", jumped["head"], "lands at", landed["head"])
    h = jumped["head"][0]
    assert 126 <= h <= 130, "the first jump comes after the first 128-frame wait"
    # a ball made in a slot BEFORE the head's runs one frame later (it is made while the head runs: Create_New_Sprite takes the lowest free slot)
    for b in balls:
        late = 1 if b.slot < head.slot else 0
        want = h + 6 * (b.subtype // 2 + 1) + late
        got = jumped["b%d" % b.subtype][0]
        print("  ball %d (slot %d, head %d): jumps at %d (want %d)" % (b.subtype // 2, b.slot, head.slot, got, want))
        assert got == want
    assert landed["head"][0] - jumped["head"][0] == 65, "65 frames in the air"
    assert jumped["head"][1] - landed["head"][0] == 64 + 128, "64 frames on the ground, then 128 more"
    assert len(jumped["head"]) == 2 and len(landed["head"]) == 2


def check_the_jump_pops_96_pixels_sideways_then_flies_130_and_comes_down_to_the_same_height():
    print("== jump: x + $60 at once (mirrored: right), then 2 pixels a frame; y up 4 pixels a frame with gravity $20; lands on exactly the old y; then it turns round")
    w, head, pin = scene()
    trace = []
    run(w, pin, 330, lambda i: trace.append((head.code.__name__, head.x, head.y, head.x_vel, head.y_vel, head.render_flags & 1)))
    jump_i = next(i for i, t in enumerate(trace) if t[0] == "jump")
    first = trace[jump_i]
    print("  first frame of the jump:", [hex(v & 0xFFFF) for v in first[1:5]])
    assert first[1] == WORM_X + 0x60 and first[2] == WORM_Y, "popped 96 pixels to the right at once"
    assert first[3] == 0x200 and first[4] == -0x400, "2 pixels a frame sideways, 4 up"
    after = trace[jump_i + 1]
    assert after[1] == WORM_X + 0x60 + 2 and after[2] == WORM_Y - 4 and after[4] == -0x400 + 0x20, "position moves with the OLD speed, then gravity"
    land_i = next(i for i, t in enumerate(trace) if i > jump_i and t[0] == "wait")
    last = trace[land_i]
    print("  landed after %d frames at x=%X y=%X, mirror flag %d" % (land_i - jump_i, last[1], last[2], last[5]))
    assert land_i - jump_i == 65
    assert last[2] == WORM_Y and last[1] == WORM_X + 0x60 + 2 * 65
    assert min(t[2] for t in trace[jump_i:land_i]) < WORM_Y - 60, "it rises more than 60 pixels"
    # 64 frames later it turns round: the flag changes, and the next jump goes the other way (left)
    turn_i = next(i for i, t in enumerate(trace) if i > land_i and t[5] != last[5])
    assert turn_i - land_i == 64 and trace[turn_i][5] == 0
    print("  turned round %d frames after landing" % (turn_i - land_i))


def check_only_the_flying_head_and_balls_have_a_collision_box():
    print("== collision: the head is an enemy ($0B) and a ball hurts ($8B) - only from the jump to the landing; while it waits nothing can touch it")
    w, head, pin = scene()
    balls = balls_of(w, head)
    seen = {"head": set(), "ball": set()}

    def watch(i):
        seen["head"].add((head.code.__name__, head.collision_flags))
        for b in balls:
            seen["ball"].add((b.code.__name__, b.collision_flags))

    run(w, pin, 400, watch)
    print("  head:", sorted(seen["head"]), " balls:", sorted(seen["ball"]))
    assert seen["head"] == {("wait", 0), ("jump", 0x0B)}
    assert seen["ball"] == {("wait", 0), ("jump", 0x8B)}
    assert head in w.objects.touchables() or head.collision_flags == 0


def check_the_head_pops_when_rolled_into_and_the_balls_fall_apart():
    print("== roll into the head in the air: 100 points, explosion in its slot, an animal; the five balls become flickering debris (no collision)")
    w, head, pin = scene()
    balls = balls_of(w, head)
    run(w, pin, 140)
    assert head.code.__name__ == "jump" and head.collision_flags == 0x0B
    slot, entry, score0 = head.slot, head.layout, w.score
    oc.roll_into(w, head.x, head.y - 0x14)
    boom = kinds(w, "Explosion")
    print("  head alive:", head.alive, "status %02X" % head.status, "score %d -> %d" % (score0, w.score), "explosion in slot:", bool(boom) and boom[0].slot == slot)
    assert not head.alive and head.status & 0x80 and boom and boom[0].slot == slot and w.score == score0 + 100
    # (the balls run after Sonic in the frame of the kill: they have seen it and taken their speed already)
    from game.objects import common
    table = []
    for b in balls:
        want = common.indexed_velocity(b.subtype, 0)       # Set_IndexedVelocity with d0 = 0: the first row of the debris table, by subtype
        table.append((-want[0] if b.render_flags & 1 else want[0], want[1]))        # ... mirrored with the ball
    print("  balls:", [(b.code.__name__, b.collision_flags, (b.x_vel, b.y_vel)) for b in balls])
    assert all(b.status & 0x80 and b.collision_flags == 0 and b.code.__name__ == "flicker_move" for b in balls)
    assert [(b.x_vel, b.y_vel) for b in balls] == table and len({t for t in table}) == 5, (table, "five different speeds")
    pin()
    w.step()                                               # the next frame: Obj_FlickerMove moves them and gravity ($38) pulls
    assert [(b.x_vel, b.y_vel) for b in balls] == [(x, y + 0x38) for x, y in table]
    w.step()
    flying = [b for b in balls if b.alive]
    vis = []
    for i in range(10):
        pin()
        w.step()
        vis.append(flying[0].visible)
    assert any(vis) and not all(vis), "they flicker"
    for i in range(200):
        pin()
        w.step()
    assert not any(b.alive for b in balls), "and are gone"
    assert entry.loaded, "a destroyed head does not come back"


def check_a_ball_hurts_even_when_rolled_into_and_the_head_hurts_when_walked_into():
    print("== a ball ($8B) hurts a rolling Sonic and cannot be destroyed; walking into the head ($0B) hurts too")
    for what in ("ball", "head"):
        w, head, pin = scene()
        balls = balls_of(w, head)
        run(w, pin, 150)                                   # the head is flying, ball 0 has been in the air for 15 frames
        part = balls[0] if what == "ball" else head
        assert part.collision_flags in (0x0B, 0x8B), part.collision_flags
        w.rings.count = 5
        s = w.sonic
        oc.teleport(w, part.x, part.y)
        s.invulnerable_time = 0
        if what == "ball":
            s.status, s.anim = 0x06, "roll"
            s.y_radius, s.x_radius = 0xE, 7
        else:
            s.status, s.anim = 0, "stand"
        s.x_vel = s.y_vel = 0
        w.pad.set(0)
        w.step()
        print("  %s: Sonic %s, rings %d, part alive %s" % (what, s.code.__name__, w.rings.count, part.alive))
        assert s.code.__name__ == "hurt_state" and w.rings.count == 0 and part.alive and not part.status & 0x80


def check_the_worm_cannot_be_touched_while_it_waits():
    print("== walking into the sleeping worm (head and balls on the sand, no collision box) does nothing")
    w, head, pin = scene()
    run(w, pin, 20)
    assert head.collision_flags == 0
    w.rings.count = 5
    s = w.sonic
    oc.teleport(w, head.x, head.y - 4)
    s.invulnerable_time = 0
    s.x_vel = s.y_vel = 0
    w.pad.set(0)
    w.step()
    print("  Sonic:", s.code.__name__, "rings", w.rings.count)
    assert s.code.__name__ != "hurt_state" and w.rings.count == 5 and head.alive


def check_the_worm_leaves_when_sonic_is_128_pixels_away_and_comes_back_waiting_at_its_start():
    print("== $128 pixels away sideways: the head marks itself, the entry may make it again at the place the FILE says, the balls become debris")
    for dx, gone in ((0x127, False), (0x128, True), (-0x127, False), (-0x128, True)):
        w, head, pin = scene()
        run(w, pin, 10)
        entry = head.layout
        balls = balls_of(w, head)
        pin.x, pin.y = head.x + dx, head.y - 0x90
        pin()
        w.step()
        print("  Sonic %s%X pixels away: head alive %s, status %02X, entry loaded %s" % ("-" if dx < 0 else "", abs(dx), head.alive, head.status, entry.loaded))
        if not gone:
            assert head.alive and not head.status & 0x80 and entry.loaded
            continue
        assert head.status & 0x80 and not entry.loaded, "marked, and the entry may load it again"
        assert head.code.__name__ == "delete"
        run(w, pin, 100)
        assert not head.alive and not any(b.alive for b in balls), "head and balls are gone"
    # back near it: a fresh worm with the position and the mirror flag of the FILE, waiting, with its five balls
    w, head, pin = scene()
    run(w, pin, 140)                                       # in the air: its position is not the one in the file
    assert head.x != WORM_X
    pin.x, pin.y = WORM_X + 0x400, WORM_Y - 0x90           # (far away at once)
    oc.teleport(w, pin.x, pin.y)
    run(w, pin, 5)
    assert not head.alive
    pin.x, pin.y = WORM_X - 0x40, WORM_Y - 0x90
    oc.teleport(w, pin.x, pin.y)
    run(w, pin, 4)
    new = [h for h in kinds(w, "Sandworm") if h.layout is not None and h.layout.x == WORM_X]
    assert len(new) == 1 and new[0] is not head
    print("  a new head at (%X, %X), mirror %d, code %s, balls %d" % (new[0].x, new[0].y, new[0].render_flags & 1, new[0].code.__name__, len(balls_of(w, new[0]))))
    assert (new[0].x, new[0].y) == (WORM_X, WORM_Y) and new[0].render_flags & 1 and new[0].code.__name__ == "wait"
    assert len(balls_of(w, new[0])) == 5


def check_sand_puffs_wait_as_many_frames_as_they_are_pixels_away_then_rise_8_and_sink_8():
    print("== puffs: made 8 pixels above the head, put 4 * subtype pixels toward the jump, wait that many frames, rise 16 frames at half a pixel, sink 32 at a quarter, vanish")
    w, head, pin = scene()
    puffs = {p.subtype: p for p in kinds(w, "SandPuff") if p.parent is head}
    log = {st: [] for st in puffs}

    def watch(i):
        for st, p in puffs.items():
            log[st].append((p.alive, p.code.__name__, p.x, p.y, p.frame))

    watch(-1)
    run(w, pin, 110, watch)
    for st, p in sorted(puffs.items()):
        trace = log[st]
        rise_at = next(i for i, t in enumerate(trace) if t[1] == "rise")
        gone_at = next(i for i, t in enumerate(trace) if not t[0])
        ys = [t[3] for t in trace[rise_at:gone_at]]
        print("  puff %2d: x=%X  starts rising at frame %3d, gone at %3d, highest %d pixels above its start" % (st, trace[0][2], rise_at, gone_at, (WORM_Y - 8) - min(ys)))
        assert trace[0][2] == WORM_X + 4 * st, "mirrored head: the puffs go to the right"
        assert trace[0][3] == WORM_Y - 8
        assert gone_at - rise_at == 0x10 + 0x20 + 1, "16 frames up, 32 frames down, then it deletes itself the next frame"
        assert (WORM_Y - 8) - min(ys) in (7, 8) and ys[-1] in (WORM_Y - 8, WORM_Y - 9, WORM_Y - 7)
        late = 1 if p.slot < head.slot else 0              # a puff in a slot before the head's runs for the first time one frame later
        assert rise_at == max(4 * st - 1, 0) + late, "Obj_Wait: the timer starts at 4 * subtype - 1 and the first call is made at once (%d, %d)" % (st, rise_at)
    assert [log[st][-1][0] for st in puffs] == [False] * 8


def check_the_head_makes_three_splashes_at_the_start_and_at_the_end_of_the_jump():
    print("== splashes: 3 columns 4 pixels below the head at x-4, x, x+4 at the jump AND at the landing; shoot up 8 frames, shake 24, two last pictures, gone")
    w, head, pin = scene()
    seen_at = {}
    made = []

    def watch(i):
        for s in kinds(w, "SandSplash"):
            if s.parent is head and s not in made:
                made.append(s)
                seen_at[s] = i

    run(w, pin, 330, watch)
    print("  splashes made:", len(made), "at frames", sorted(set(seen_at.values())))
    assert len(made) == 6, "3 at the start of the jump, 3 at the landing"
    first = made[:3]
    starts = sorted(set(seen_at.values()))
    assert starts[1] - starts[0] == 65, "the second set is made when the head lands, 65 frames later"
    # follow a fresh one in detail
    w, head, pin = scene()
    run(w, pin, 128)
    group = [s for s in kinds(w, "SandSplash") if s.parent is head]
    assert len(group) == 3
    group.sort(key=lambda s: s.subtype)
    assert [s.x for s in group] == [WORM_X + 0x60, WORM_X + 0x60 - 4, WORM_X + 0x60 + 4]
    assert all(s.y == WORM_Y + 4 for s in group)
    trace = {s.subtype: [] for s in group}

    def watch2(i):
        for s in group:
            trace[s.subtype].append((s.alive, s.code.__name__, s.y, s.frame))

    watch2(-1)
    run(w, pin, 60, watch2)
    for st, tr in sorted(trace.items()):
        rise = next(i for i, t in enumerate(tr) if t[1] == "rise")
        shake = next(i for i, t in enumerate(tr) if t[1] == "shake")
        fade = next(i for i, t in enumerate(tr) if t[1] == "fade")
        gone = next(i for i, t in enumerate(tr) if not t[0])
        print("  splash %d: rises at %2d, shakes at %2d (%d later), fades at %2d (%d later), gone at %2d (%d later)" % (st, rise, shake, shake - rise, fade, fade - shake, gone, gone - fade))
        late = 1 if next(s for s in group if s.subtype == st).slot < head.slot else 0
        assert rise == 2 * st + late, "waits 0, 4 and 8 frames (subtype * 2)"
        assert shake - rise == 8 and fade - shake == 24
        assert gone - fade == 12, "frame 7 for 4 frames, frame 8 for 6, then the delete code (Go_Delete_Sprite) and one more frame"
        assert tr[shake][2] == WORM_Y + 4 - 8 * 4, "8 frames at 4 pixels a frame up"
        ys = [t[2] for t in tr[shake:fade]]
        assert all(abs(a - b) == 8 for a, b in zip(ys, ys[1:])), "shakes by 8 pixels every frame"
        frames_seen = [t[3] for t in tr[fade:gone]]
        assert frames_seen[1:5] == ["sandworm_7@2"] * 4 and frames_seen[5:11] == ["sandworm_8@2"] * 6, frames_seen
        spout = {t[3] for t in tr[rise:fade]}
        assert spout == {"sandworm_5@2", "sandworm_6@2"}, spout


def check_every_picture_the_worm_uses_is_in_the_day_the_night_and_the_cave_sheet():
    print("== the sheet has sandworm_0..8 in palette line 0 and sandworm_3..8@2 (sand) - day, night and cave")
    import json
    import config
    from PIL import Image
    root = os.path.join(HERE, "..", "assets", "objects")
    meta = json.load(open(os.path.join(root, "sandworm.json")))
    names = set(meta["frames"])
    for n in range(9):
        assert "sandworm_%d" % n in names
    for n in range(3, 9):
        assert "sandworm_%d@2" % n in names
    for suffix in ("", ".night", ".cave"):
        im = Image.open(os.path.join(root, "sandworm%s.png" % suffix)).convert("RGBA")
        for n in ("sandworm_0", "sandworm_3@2", "sandworm_5@2"):
            f = meta["frames"][n]
            crop = im.crop((f["x"], f["y"], f["x"] + f["w"], f["y"] + f["h"]))
            assert crop.getbbox() is not None, (suffix, n)
    day = Image.open(os.path.join(root, "sandworm.png")).convert("RGBA")
    cave = Image.open(os.path.join(root, "sandworm.cave.png")).convert("RGBA")
    f = meta["frames"]["sandworm_5@2"]
    box = (f["x"], f["y"], f["x"] + f["w"], f["y"] + f["h"])
    assert day.crop(box).tobytes() != cave.crop(box).tobytes(), "the sand of the cave has the cave's colours"
    print("  ok")


def check_the_parts_have_the_priorities_of_the_asm_so_puffs_are_in_front_and_splashes_behind():
    print("== priority (the lower number is in front): puffs $100 (word_8ED50), the head and the balls $180 (ObjDat3_8ED44, word_8ED60), splashes $200 (word_8ED58)")
    w, head, pin = scene()
    seen = {}

    def watch(i):
        for o in w.objects.all():
            name = type(o).__name__
            if name in ("Sandworm", "WormBall", "SandPuff", "SandSplash") and (name in ("SandPuff", "SandSplash") and o.parent is head or o is head or getattr(o, "parent", None) is head):
                seen.setdefault(name, set()).add(o.priority)
    run(w, pin, 140, watch)
    print("  priorities seen:", {k: sorted(hex(v) for v in vs) for k, vs in sorted(seen.items())})
    assert seen == {"Sandworm": {0x180}, "WormBall": {0x180}, "SandPuff": {0x100}, "SandSplash": {0x200}}, seen
    assert 0x100 < 0x180 < 0x200
    # and the picture really is built in that order: the manager hands the objects back to front
    def back_to_front(frames):
        w, head, pin = scene()
        run(w, pin, frames)
        low, high = w.objects.draw_lists()
        names = [type(o).__name__ for o in low if o is head or getattr(o, "parent", None) is head]
        print("  after %3d frames, back to front: %s" % (frames, names))
        return names
    names = back_to_front(3)                               # the worm has just made its puffs
    worm_at = [i for i, n in enumerate(names) if n in ("Sandworm", "WormBall")]
    puffs_at = [i for i, n in enumerate(names) if n == "SandPuff"]
    assert puffs_at and worm_at and worm_at[-1] < puffs_at[0], "puffs are drawn last: in front of the worm"
    names = back_to_front(131)                             # it has just jumped, and made its splashes
    worm_at = [i for i, n in enumerate(names) if n in ("Sandworm", "WormBall")]
    splashes_at = [i for i, n in enumerate(names) if n == "SandSplash"]
    assert splashes_at and worm_at and splashes_at[-1] < worm_at[0], "splashes are drawn first: behind the worm"


def check_nothing_of_the_worm_is_drawn_as_a_white_shape_behind_the_sand():
    print("== the port's white-shape effect (an object behind a high-priority tile is drawn white) is off for every part of the worm: it lives behind the sand, and is simply hidden there")
    import numpy as np
    for frames in (0, 40, 130):                            # asleep, asleep, and just after the first jump began (splashes and puffs are there)
        w, head, pin = scene()
        run(w, pin, frames)
        g = pin.game
        w.camera.x, w.camera.y = head.x - 200, head.y - 120
        g.draw()
        picture = np.array(g.screen.im.convert("RGB"))
        sx, sy = (head.x - w.camera.x) * 3, (head.y - w.camera.y) * 3                       # (the test screen is 400 x 224 drawn 3 times as big)
        box = picture[max(sy - 150, 0):sy + 120, max(sx - 180, 0):sx + 180]
        white = int(((box[..., 0] == 255) & (box[..., 1] == 255) & (box[..., 2] == 255)).sum())
        parts = [o for o in w.objects.all() if type(o).__name__ in ("Sandworm", "WormBall", "SandPuff", "SandSplash")]
        print("  after %3d frames: %d parts alive, %d pure white pixels around the head" % (frames, len(parts), white))
        assert parts and all(o.silhouette is False for o in parts), "every part says so"
        assert white == 0, "a white blob: a part is being drawn as a silhouette"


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
