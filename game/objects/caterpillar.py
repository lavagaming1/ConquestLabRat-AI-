"""Object A0 - the Caterpillar (ObjAvzCaterpillar in s2.asm 70466).  Arid Valley places 6 of them.

A sandworm head followed by four balls.  The balls bob up and down in a travelling wave (a sine with a different delay for
each ball, all driven by one angle on the head), and the head only crawls forward while its jaw is open - which it is while
the body is bouncing high enough.  At a wall or the edge of a ledge it turns round.

    Caterpillar          the head.  Falls (invisible) until it lands, makes the four segments, then crawls.
    CaterpillarSegment   one ball.  Follows the head with a spring-like pull on x, stays on the ground, and bounces by
                         adding a sine to its height.  The subtype of the HEAD picks the size of the bounce:
                         0 = small hops, $80+ = medium, anything else = big.

How it dies
  * jump on the HEAD: an ordinary badnik, it pops; the balls fly apart (and, see below, vanish);
  * hit a BALL while rolling or jumping: the balls count hits like a boss's weak spot (one hit).  The whole Caterpillar
    scatters - and Sonic is hurt, unless he is going faster than $A00 (rolling flat out): then he gets through;
  * touch it any other way: hurts, as for any badnik.

Things copied from the asm that look odd:
  * The scattered balls run DisplayAndFall, which deletes a piece once it has fallen below the row in its `anim` byte.
    Nothing ever sets that byte for the Caterpillar (the Caterpede sets it, and borrows the same routine), so in the original
    the balls are deleted on their first frame: they vanish with the head instead of flying apart.  config.CATERPILLAR_DEBRIS_FIX
    = True gives them a row like the Caterpede's, so you can see them fly.
  * the head is not unloaded while it is still falling (only `PillarMarkGone`, in its normal routine, does that);
  * PillarMarkGone tells the balls to delete themselves with `move.l #DeleteObject,(a1)`, which only takes effect when each
    ball next runs, and the head goes on with the rest of its frame.
"""
import config
from engine.m68k import calc_sine, s16
from game.objbase import GameObject
from game.objects import register, common
from game.objects.explosion import Explosion

COLLISION = 0x0B
SEGMENTS = 4
# where each ball's sine starts and how much it lags behind the head's angle (a small jump uses the first four, a big jump the others)
SINE_START = (0x224, 0x446, 0x768, 0x98C, 0x220, 0x440, 0x760, 0x980)
SINE_DELAY = (0x40E0, 0x38D0, 0x30C0, 0x28B0, 0x20E0, 0x18D0, 0x10C0, 0x08B0)
ANGLE_STEP = 0x278                           # the head's wave angle moves on by this every frame
CHOMP_WAIT = 8                               # frames of big bounce it takes before the jaw opens
CRAWL_SPEED = 0x100


def _hi(long):
    """The word at the top of a long: the whole-pixel part of a 16.16 value (the asm adds to it with add.w)."""
    return s16(long >> 16)


def _set_hi(long, word):
    return ((word & 0xFFFF) << 16) | (long & 0xFFFF)


@register(0xA0)
class Caterpillar(GameObject):
    name = "Caterpillar"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/sandworm")
        self.map_frame = 0
        self.frame = "sandworm_0"
        self.visible = False                    # no mappings yet: invisible, harmless, falling
        self.y_radius = 0
        self.segments = []                      # ChildAddr1..4 ($2E..$34)
        self.body_angle = 0                     # AVZGlobalBodyAnlge ($38): the wave
        self.floor_l = 0                        # SegmentFloory_pos ($40, a long): where the ground is under it
        self.last_floor = 0                     # CaterPillarLastCollision ($3C)
        self.prev_floor = 0                     # SegmentPreviousFloor ($44)
        self.orig_x = 0                         # CaterPillarOriginalX ($3E)
        self.flick = False                      # objoff_2B bit 0: looks for walls every second frame only
        self.chomp = 0                          # anim_frame_duration: counts the frames to the open jaw
        self.code = self.fall

    # ---- falling to the ground ------------------------------------------------------------------
    def fall(self):
        """ObjAvzCaterpillar: ObjectMoveAndFall until the floor; nothing is set up yet."""
        self.move_and_fall()
        d1, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        if d1 >= 0:
            return
        self.y += d1
        self.code = self.insert_to_body

    def insert_to_body(self):
        """.InsertToBody: the art, the hit box and the four balls - and straight on into the landing code."""
        self.visible = True
        self.priority = 0x180
        self.width, self.height = 8, 0xC
        self.render_flags |= 4
        self.code = self.fall_ground
        self.orig_x = self.x
        self.collision_flags = COLLISION
        self.y_radius, self.x_radius = 6, 0x50
        first = 4 if self.subtype else 0                  # a big-jump Caterpillar starts 8 bytes (4 words) into the tables
        for i in range(SEGMENTS):
            seg = CaterpillarSegment(self.world, self, i, SINE_START[first + i], SINE_DELAY[first + i])
            self.world.objects.add(seg)                   # Create_New_Sprite: the lowest free slot
            seg.draw_slot = self.slot + 0.5 + i * 0.01    # (the asm's draw list is in set-up order: head first, then 1, 2, 3, 4)
            self.segments.append(seg)
        self.fall_ground()

    def fall_ground(self):
        """.CaterPillarFallGround: land with the real size, then face Sonic and start to crawl."""
        self.move_and_fall()
        d1, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        if d1 >= 0:
            return
        self.y += d1
        self.prev_floor = d1
        self.y_vel = 0
        self.code = self.action
        self.floor_l = _set_hi(self.floor_l, self.y)
        side = common.align_to_player(self)
        self.x_vel = CRAWL_SPEED if side else -CRAWL_SPEED          # (toward Sonic)

    # ---- the crawl ----------------------------------------------------------------------------------
    def action(self):
        """AVZCaterPillarAction"""
        c = self.world.collision
        self.body_angle = (self.body_angle + ANGLE_STEP) & 0xFFFF
        self.pillar_mark_gone()
        if self.map_frame == 2:                                       # only crawls with the jaw open
            self.x_l += s16(self.x_vel) << 8                          # Do_xmove
        self.y_vel = s16(self.y_vel + 0x10)
        self.floor_l = (self.floor_l + (self.y_vel << 8)) & 0xFFFFFFFF
        floor_y = _hi(self.floor_l)
        d1, _ = c.obj_floor(self.x, floor_y, self.y_radius)
        self.last_floor = d1
        if self.subtype == 0:                                         # .TypeSmallJump
            if d1 < -0xA or d1 >= 0xE:
                return self.on_edge()
            self.land(d1)
        else:
            was_set = self.flick
            self.flick = not self.flick                               # bchg #0,objoff_2B(a0)
            if was_set:                                               # every second frame: look for walls (the asm's `beq`)
                if c.obj_left_wall_part3(self.x - 0xC, floor_y)[0] < 0:
                    return self.on_edge()
                if c.obj_right_wall(self.x + 0xC, floor_y, 0)[0] < 0:
                    return self.on_edge()
                d1 = self.last_floor
            if d1 < 0:                                                # .CollsionDetectHead
                self.land(d1)
        self.swing_main_head()

    def land(self, d1):
        """.CollsionDetectHead: stand on the ground."""
        self.floor_l = _set_hi(self.floor_l, _hi(self.floor_l) + d1)
        self.y_vel = 0

    def on_edge(self):
        """.CaterPillarOnEdge: turn round (the other way from the way it was going), and step back off the edge."""
        common.align_to_player(self)                                  # (the asm calls it, then overrides both flags)
        old = s16(self.x_vel)
        self.x_vel = CRAWL_SPEED
        self.render_flags |= 1
        self.status |= 1
        step = 0x10
        if old >= 0:
            step = -0x10
            self.x_vel = -CRAWL_SPEED
            self.render_flags &= ~1
            self.status &= ~1
        if self.subtype == 0:
            self.x = self.x + step
        self.swing_main_head()

    def swing_main_head(self):
        """.CaterPillarSwingMainHead: put the head on the ground, then a little above the first ball; open the jaw while the
        balls are up high, close it when they are low."""
        self.y = _hi(self.floor_l)
        first = self.segments[0]
        d0 = s16(self.y - first.y)
        if first.status_word >= 0:                                    # (`bpl .IsJumping`: the ball is not going up)
            d0 = (d0 >> 1) + 2
        else:
            d0 += 2
        self.y = s16(self.y - d0)
        if d0 < 4:                                                    # .ResetAnimation
            self.chomp = CHOMP_WAIT
            self.map_frame = 0
            self.frame = "sandworm_0"
            return
        if self.map_frame == 2:
            return
        self.chomp = (self.chomp - 1) & 0xFF
        if self.chomp:
            return
        self.map_frame = 2
        self.frame = "sandworm_2"
        self.chomp = 6

    def pillar_mark_gone(self):
        """PillarMarkGone: stay while Sonic is within $128 of the head or of where it was made; otherwise let the entry load
        again (at its original place) and tell everyone to delete themselves."""
        sonic_x = self.world.sonic.x
        if abs(s16(self.x - sonic_x)) < 0x128 or abs(s16(self.orig_x - sonic_x)) < 0x128:
            return
        if self.layout is not None:
            self.layout.loaded = False
        for seg in self.segments:
            seg.code = seg.delete                                     # (the asm only changes their code pointer)
        self.code = self.delete                                       # ... and so for itself: the frame carries on

    def debug_text(self):
        return "Caterpillar %02X (%04X,%04X) %s" % (self.subtype, self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)


# ----------------------------------------------------------------------------------------------------
class CaterpillarSegment(GameObject):
    """SegmentFollowHead / SegmentFollowAction: one ball."""
    name = "CaterpillarSegment"

    def __init__(self, world, head, index, angle, delay):
        GameObject.__init__(self, world, head.x, head.y)
        self.head = head                                  # parent3
        self.sheet = head.sheet
        self.frame = "sandworm_1"
        self.map_frame = 1
        self.visible = False                              # (it has no mappings until it has run once)
        self.floor_l = head.y << 16                       # SegmentFloory_pos
        self.y_radius = 6
        self.child_dx = 0x10 * (index + 1)                # SegmentChild_dx: how far behind the head
        self.angle_word = angle                           # the high byte is the angle used, the low byte stays as started
        self.sine_delay = delay                           # AvzCaterpillarSineDelay
        self.subtype = 6 * (index + 1)                    # (only used to pick the debris speed)
        self.status_word = 0                              # SegmentStatus ($3A): how far the ball is lifted (<0 = up)
        self.prev_floor = 0                               # SegmentPreviousFloor
        self.row_limit = 0                                # the asm's `anim`: never set
        self.code = self.init

    def init(self):
        """SegmentFollowHead: art, hit box, one hit (it acts like a boss), then straight into the action."""
        self.visible = True
        self.priority = 0x180
        self.width, self.height = 8, 0xC
        self.render_flags |= 4
        self.collision_flags = COLLISION
        self.boss_hitcount = 1
        self.code = self.action
        self.action()

    def action(self):
        head = self.head
        if self.boss_hitcount == 0:                       # a hit was counted: hurt Sonic (maybe) and scatter everything
            return self.hurt_sonic_scatter_all()
        self.y_vel = s16(self.y_vel + 0x10)
        self.floor_l = (self.floor_l + (self.y_vel << 8)) & 0xFFFFFFFF
        d1, _ = self.world.collision.obj_floor(self.x, _hi(self.floor_l), self.y_radius)
        if d1 < 0:
            self.y_vel = 0
            self.floor_l = _set_hi(self.floor_l, _hi(self.floor_l) + d1)
            self.prev_floor = _hi(self.floor_l)
        if head.status & 0x80:                            # the head was destroyed (or has left)
            return self.body_scatter()
        self.render_flags = head.render_flags
        behind = 0x3C if head.map_frame == 2 else 0x10    # how far from its slot the ball is pulled: more when the head is lunging
        dx = self.child_dx
        if head.render_flags & 1:
            dx, behind = -dx, -behind
        pull = (self.x + behind - dx - head.x) & 0xFFFF
        self.x_vel = s16(((-pull) & 0xFFFF) << 2)         # a speed proportional to how far off it is
        self.x_l += s16(self.x_vel) << 8                  # Do_xmove
        floor_y = _hi(self.floor_l)
        self.y = floor_y
        _, cos = calc_sine((self.angle_word >> 8) & 0xFF)
        sub = head.subtype & 0xFF
        if sub & 0x80:
            lift = cos >> 3                               # .MediumWormJump
        elif sub == 0:
            lift = cos >> 5                               # .RegularShortJump
        else:
            lift = cos >> 2
        self.status_word = lift
        self.y = s16(self.y + lift)
        if floor_y - self.y < 0:                          # never below the ground
            self.y = floor_y
        self.angle_word = (head.body_angle + self.sine_delay) & 0xFFFF

    # ---- being hit / the head dying -----------------------------------------------------------------
    def hurt_sonic_scatter_all(self):
        """PillarMarkGone.HurtSonicScatterAll: a ball was hit.  Sonic is hurt unless he is rolling faster than $A00; the head
        turns into an explosion (no animal: Obj27 routine 2) and all four balls scatter."""
        from game import touch
        w = self.world
        sonic = w.sonic
        if abs(s16(sonic.inertia)) < 0xA00:
            touch._chk_hurt(w, sonic, self)
        head = self.head
        w.objects.replace(head, Explosion(w, head.x, head.y, 0, animal=False))
        for seg in head.segments:
            seg.code = seg.body_scatter
            seg.collision_flags = 0

    def body_scatter(self):
        """.BodyScatter: a speed from the table (picked by the subtype), then DisplayAndFall from the next frame on."""
        self.collision_flags = 0                          # (it is not added to the touch list any more)
        self.x_vel, self.y_vel = common.indexed_velocity(self.subtype, 0)
        if self.render_flags & 1:
            self.x_vel = s16(-self.x_vel)
        if config.CATERPILLAR_DEBRIS_FIX:
            self.row_limit = ((self.world.sonic.y >> 8) + 1) & 0xFF
        self.code = self.fall

    def fall(self):
        common.display_and_fall(self)
