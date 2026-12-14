"""Rings: the ones lying in the level, the ones Sonic drops when he is hurt, and the ring counter.

Port of the S3K-style ring manager in s2.asm (RingsManager ~38576, Test_Ring_Collisions ~38801, BuildRings ~38997,
CollectRing ~28651, ChangeRingFrame ~7333) and of this hack's own lost-ring objects (InitLostRings ~28831).

Rings.bin is a list of (x, y) word pairs sorted by x.  The first pair is a dummy (0, 0) and the list ends with
(-1, -1).  Every ring has a small state:

    waiting    nothing happened to it
    sparkling  Sonic took it: it plays 4 sparkle frames, 6 ticks each (the asm stores the word $0604 in the
               status table: "timer 6, frame 4", and counts the timer down every frame)
    gone       the sparkle is over, never shown again (until the level restarts)
"""
import bisect
import struct

from engine.m68k import s8, s16
from game.objbase import GameObject

RING_BOX = (6, 0xC)          # half width of a ring's collision box and its full width (d1 / d6 in the asm)
SPARKLE_TICKS = 6
MAX_LOST_RINGS = 0x16        # $20-$A


class Rings:
    def __init__(self, world):
        self.world = world
        raw = world.level.rings_raw
        self.x, self.y = [], []
        for off in range(4, len(raw) - 3, 4):                # skip the dummy first entry
            x, y = struct.unpack(">HH", raw[off:off + 4])
            if x >= 0x8000:                                  # the (-1, -1) terminator
                break
            self.x.append(x)
            self.y.append(y)
        n = len(self.x)
        self.state = [0] * n         # 0 waiting, 1 sparkling, 2 gone
        self.timer = [0] * n
        self.frame = [0] * n         # sparkle frame (4..7)
        self.sparkling = []          # indices of rings that are sparkling (the asm's Ring_consumption_table)
        self.perfect_left = n        # Perfect_rings_left: rings not yet collected

        self.count = 0               # Ring_count
        self.collected_total = 0     # Rings_Collected
        self.extra_life_flags = 0
        self.anim_counter = 0        # Rings_anim_counter / frame: the spin of the rings in the level
        self.anim_frame = 0
        self.spill_counter = 0       # Ring_spill_anim_counter: frames until the scattered rings vanish
        self.spill_accum = 0
        self.spill_frame = 0         # the spin frame of scattered rings
        self.loss_data = _load_loss_data()

    # ------------------------------------------------------------------------------------------
    # Test_Ring_Collisions  (called from Sonic's touch response)
    # ------------------------------------------------------------------------------------------
    def test_collisions(self, p):
        if p.invulnerable_time >= 0x5A:                      # `cmpi.b #$5A,$34(a0)`: not while he just got hurt
            return
        left = p.x - 8
        h = (p.y_radius - 3) & 0xFF
        top = p.y - h
        width, height = 0x10, h * 2
        # candidates: rings whose box can touch [left, left + width] - a ring's box is 12 wide, starts 6 left of x
        lo = bisect.bisect_left(self.x, left - 6 - 0xC)
        hi = bisect.bisect_right(self.x, left + width + 6 + 1)
        xs, ys, state = self.x, self.y, self.state
        for i in range(lo, hi):
            if state[i]:
                continue
            if not _hit(xs[i] - RING_BOX[0] - left, RING_BOX[1], width):
                continue
            if not _hit(ys[i] - RING_BOX[0] - top, RING_BOX[1], height):
                continue
            state[i] = 1                                     # status word := $0604
            self.timer[i] = SPARKLE_TICKS
            self.frame[i] = 4
            self.sparkling.append(i)
            self.perfect_left -= 1
            self.collect()

    # ------------------------------------------------------------------------------------------
    # CollectRing
    # ------------------------------------------------------------------------------------------
    def collect(self):
        w = self.world
        if self.collected_total < 999:
            self.collected_total += 1
        if self.count < 999:
            self.count += 1
        sfx = "ring"
        if self.count >= 100:
            first = not self.extra_life_flags & 2
            self.extra_life_flags |= 2
            if first or (self.count >= 200 and not self.extra_life_flags & 4):
                if not first:
                    self.extra_life_flags |= 4
                w.lives += 1
                sfx = "extra_life"
        w.play_sfx(sfx)

    def add(self, n):
        """super_ring (s2.asm ~29718): the Super Ring monitor gives `n` rings at once.

        Same extra-life rules as CollectRing - the first 1UP at 100 rings, the second at 200 - but with several rings
        in one go the count can jump over 100 or 200, so the flags are tested against the new total.
        Returns True when a life was earned (the caller then plays the 1UP jingle instead of the ring sound)."""
        self.collected_total = min(self.collected_total + n, 999)
        self.count = min(self.count + n, 999)
        if self.count >= 100:
            first = not self.extra_life_flags & 2
            self.extra_life_flags |= 2
            if first:
                return True
            if self.count >= 200:
                second = not self.extra_life_flags & 4
                self.extra_life_flags |= 4
                if second:
                    return True
        return False

    # ------------------------------------------------------------------------------------------
    # every frame (RingsManager's sparkle part + ChangeRingFrame)
    # ------------------------------------------------------------------------------------------
    def update(self):
        # sub_E994: count down the sparkles
        keep = []
        for i in self.sparkling:
            self.timer[i] -= 1
            if self.timer[i] == 0:
                self.timer[i] = SPARKLE_TICKS
                self.frame[i] += 1
                if self.frame[i] == 8:
                    self.state[i] = 2                        # status := -1
                    continue
            keep.append(i)
        self.sparkling = keep
        # ChangeRingFrame
        self.anim_counter -= 1
        if self.anim_counter < 0:
            self.anim_counter = 7
            self.anim_frame = (self.anim_frame + 1) & 3
        if self.spill_counter:
            d0 = (self.spill_counter + self.spill_accum) & 0xFFFF
            self.spill_accum = d0
            self.spill_frame = (d0 >> 9) & 3                 # rol.w #7 / andi #3
            self.spill_counter -= 1

    # ------------------------------------------------------------------------------------------
    # HurtCharacter's ring part: lose the rings and scatter them
    # ------------------------------------------------------------------------------------------
    def lose_rings(self, sonic):
        n = min(self.count, MAX_LOST_RINGS)
        self.count = 0
        self.extra_life_flags = 0
        self.spill_counter = 255                              # move.b #-1,(Ring_spill_anim_counter)
        for i in range(n):
            vx, vy = self.loss_data[i]
            ring = LostRing(self.world, sonic.x, sonic.y, vx, vy)
            self.world.objects.add(ring)

    # ------------------------------------------------------------------------------------------
    # drawing (BuildRings): yields (x, y, frame name) of the visible rings
    # ------------------------------------------------------------------------------------------
    def visible(self, cam_x, cam_y, screen_w, screen_h):
        """The rings to draw, as (x, y, frame name).  The y is the one to draw at as if the camera stood at `cam_y`: in a level that loops
        vertically (levels.py wrap_height) a ring just above the camera that lives at the bottom of the loop comes out as a y above the
        top of the screen - BuildRings does `(y - Camera_Y + 8) and Screen_Y_wrap_value` and shows what is left under $F0."""
        wrap = self.world.level.y_wrap
        lo = bisect.bisect_left(self.x, cam_x - 0x10)
        hi = bisect.bisect_right(self.x, cam_x + screen_w + 0x10)
        for i in range(lo, hi):
            if self.state[i] == 2:
                continue
            y = self.y[i]
            if wrap != 0xFFFF:
                rel = (y - cam_y + 0x10) & wrap
                if rel >= screen_h + 0x20:
                    continue
                y = cam_y + rel - 0x10
            elif not (cam_y - 0x10 <= y < cam_y + screen_h + 0x10):
                continue
            if self.state[i] == 1:
                yield self.x[i], y, "sparkle_%d" % (self.frame[i] - 4)
            else:
                yield self.x[i], y, "ring_%d" % self.anim_frame


def _hit(d, size, length):
    """One axis of the ring box test (the carry-flag dance in Test_Ring_Collisions_NextRing).
    d = ring left edge - player start; the ring is `size` wide, the player `length` long."""
    if d >= 0:
        return d <= length
    return d + size >= 0


def _load_loss_data():
    import os
    path = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data", "misc", "RingLossData.bin")
    raw = open(path, "rb").read()
    return [struct.unpack(">hh", raw[i:i + 4]) for i in range(0, len(raw) - 3, 4)]


# ----------------------------------------------------------------------------------------------
class LostRing(GameObject):
    """One scattered ring: LostRingsInitDisplay / LostRingsAction in the asm."""
    name = "LostRing"
    obj_id = -1

    def __init__(self, world, x, y, x_vel, y_vel):
        GameObject.__init__(self, world, x, y)
        self.x_vel, self.y_vel = x_vel, y_vel
        self.x_step = s16(x_vel) << 8                         # LostRingAccele: x moves by this every frame, never changes
        self.priority = 0x180
        self.width = 0x10
        self.height = 8
        self.collision_flags = 0x47                           # item, size 7
        self.routine = 0                                      # set to 4 by Sonic's touch
        self.row_limit = ((world.sonic.y >> 8) + 1) & 0xFF    # falls out of the world a few rows below where it began
        self.sheet = world.assets.sheet("objects/rings")
        self.frame = "ring_0"
        self.wait = 1                                         # the spawner only runs the rings from the next frame on
        self.code = self.action

    def touched_item(self, sonic):
        self.routine = 4

    def update(self):
        if self.world.rings.spill_counter == 0:               # ExecuteLostRings: the "ring lost" time is up, all vanish
            return self.delete()
        if self.wait:
            self.wait = 0
            return
        self.code()

    def action(self):
        """LostRingsAction"""
        w = self.world
        self.frame = "ring_%d" % w.rings.spill_frame
        self.y_l += s16(self.y_vel) << 8
        self.x_l += self.x_step
        self.y_vel = s16(self.y_vel + 0x18)
        if self.y_vel >= 0 and (w.frame & 0xB) == 0 and w.is_on_screen(self):
            d1 = w.collision.ring_floor(self.x, self.y, 0x10)
            if d1 < 0:                                        # hit the ground: bounce with a bit less speed
                self.y += d1
                self.y_vel = s16(-(self.y_vel - (self.y_vel >> 2)))
        if self.routine:                                      # Sonic touched it
            return self.collect()
        if s8(self.row_limit - (self.y >> 8)) < 0:            # fell too far below where it started
            return self.delete()

    def collect(self):
        """LostRingsLinkedCollect: take the ring, then play the sparkle and disappear."""
        self.collision_flags = 0
        self.routine = 0
        self.priority = 0x80
        self.anim = 0
        self.timer = 0
        self.finished = False
        self.world.rings.collect()
        self.code = self.sparkle
        self.sparkle()                                        # (the asm falls straight through into the sparkle code)

    def sparkle(self):
        """Ani_Ring: frames 4..7, 6 ticks each, then one more tick and the object is gone."""
        if self.finished:
            return self.delete()
        self.timer -= 1
        if self.timer >= 0:
            return
        if self.anim >= 4:
            self.finished = True
            return
        self.frame = "sparkle_%d" % self.anim
        self.anim += 1
        self.timer = SPARKLE_TICKS - 1
