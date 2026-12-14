"""Object 9E - the Caterpede (Obj_Caterpede in s2.asm 70835).  Arid Valley places 4 of them (all subtype $22).

A sandworm head with a string of seven balls behind it.  It sits still, closed-jawed, until Sonic comes within 128 pixels
in both directions.  Then it opens its jaw, waits a moment, and lunges most of the way to where Sonic WAS - 27 frames at a
speed worked out from the distance - stops for a while, and comes back the same way:

    search -> windup (17 frames, jaw open) -> move out (27 frames) -> pause (32 frames) -> move back (27 frames) -> search

It is an ordinary badnik: jump or roll into the head and it pops (the body falls apart into seven bits of debris); touch it
any other way and it hurts.

Three objects make it:

    Caterpede       the head.  Does all the thinking.
    CaterpedeBody   one object that draws the eight balls ("multi-sprite": a main ball on the head and seven sub-sprites whose
                    positions it keeps in a list of its own).  The balls only move while the head does: each ball starts to
                    follow later than the one before it, so the string stretches out behind the head and then catches up.
    CaterpedePiece  a bit of debris (when the head is destroyed or leaves, the body turns into seven of these).

Things copied from the asm that look odd:
  * the balls are not moved at all while the head is waiting, so after a lunge the string stays stretched out until the head
    moves again;
  * the sprites of the body are only drawn while the HEAD is on the screen vertically (a multi-sprite object is culled by its
    own position and size, and the body's height is 0);
  * when the head unloads (Sonic is far away) the body still "falls apart" - invisibly, off to the side.
"""
from engine.m68k import s16
from game.objbase import GameObject
from game.objects import register, common

COLLISION = 0x0B                         # enemy, hit box index $B (16 x 16)
SIGHT = 0x80                             # it lunges when |dx| and |dy| are both below this
WINDUP_TIME = 0x10
MOVE_TIME = 0x1C
PAUSE_TIME = 0x20
BALLS = 7
# the head's countdown has to be below this for ball number n to move along with the head (d1 in loc_37F2C: $18, $14 ... 0)
BALL_START = (0x18, 0x14, 0x10, 0x0C, 0x08, 0x04, 0x00)


@register(0x9E)
class Caterpede(GameObject):
    name = "Caterpede"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/sandworm")
        self.map_frame = 0
        self.frame = "sandworm_0"
        self.priority = 0x180
        self.width, self.height = 8, 0xC
        self.render_flags |= 4                  # (SetUp_ObjAttributes3: positioned by the level)
        self.y_radius = 0x80
        self.timer = 0                          # objoff_3E: counts the frames of the windup / the lunge / the pause
        self.wait_code = self.search            # CaterPedeWaitPointer ($30): what comes after the lunge
        self.body = None
        self.code = self.init

    # ------------------------------------------------------------------------------------------
    def init(self):
        """Obj_Caterpede + loc_37F74: set up and make the body."""
        self.code = self.search
        self.collision_flags = COLLISION
        self.routine = 0                        # 0 = standing, 6 = moving: the body looks at it
        self.body = CaterpedeBody(self.world, self)
        self.world.objects.add(self.body)       # SingleObjLoad: the lowest free slot
        self.body.draw_slot = self.slot + 0.5   # (in the asm's draw list the head was set up first, so it is in front)

    def search(self):
        """loc_37E42: is Sonic within 128 pixels (a 256 x 256 square around the head)?  Then lunge."""
        self.routine = 0
        side, _, dx, dy = common.orientation_to_player(self)
        if ((dx + 0x80) & 0xFFFF) < 0x100 and ((dy + 0x80) & 0xFFFF) < 0x100:
            self.lunge(side, dx, dy)
        common.check_offscreen_no_control(self)

    def lunge(self, side, dx, dy):
        """loc_37E62: open the jaw, face Sonic and work out the speed: -8 * the distance, a whole number of pixels a frame."""
        self.code = self.windup
        self.map_frame = 2
        self.frame = "sandworm_2"
        self.timer = WINDUP_TIME
        self.render_flags = (self.render_flags & ~1) | (1 if side else 0)
        self.x_vel = s16(((((-dx) & 0xFFFF) << 3) & 0xFFFF) & 0xFF00)
        self.y_vel = s16(((((-dy) & 0xFFFF) << 3) & 0xFFFF) & 0xFF00)

    def windup(self):
        """loc_37E98: 17 frames with the jaw open."""
        self.routine = 0
        self.timer = (self.timer - 1) & 0xFF
        if self.timer & 0x80:                   # bmi
            self.code = self.move_out
            self.wait_code = self.pause
            self.timer = MOVE_TIME
        common.check_offscreen_no_control(self)

    def move_out(self):
        """loc_37EB6 (used both ways): move for 27 frames, then do whatever `wait_code` says."""
        self.routine = 6
        self.timer = (self.timer - 1) & 0xFF
        if self.timer == 0:
            self.code = self.wait_code
            self.timer = PAUSE_TIME
        else:
            self.move()                         # ObjectMove
        common.check_offscreen_no_control(self)

    def pause(self):
        """loc_37ED4: 32 frames out there, then close the jaw and go back with the speed turned round."""
        self.routine = 0
        self.timer = (self.timer - 1) & 0xFF
        if self.timer == 0:
            self.wait_code = self.search
            self.code = self.move_out
            self.map_frame = 0
            self.frame = "sandworm_0"
            self.timer = MOVE_TIME
            self.x_vel = s16(-self.x_vel)
            self.y_vel = s16(-self.y_vel)
        common.check_offscreen_no_control(self)

    def debug_text(self):
        return "Caterpede (%04X,%04X) %s" % (self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)


# ----------------------------------------------------------------------------------------------------
class CaterpedeBody(GameObject):
    """Obj_CaterpedeBodyAction: the balls."""
    name = "CaterpedeBody"

    def __init__(self, world, head):
        GameObject.__init__(self, world, head.x, head.y)
        self.head = head                                  # parent
        self.sheet = head.sheet
        self.frame = "sandworm_1"                         # mapping_frame 1: the main ball, on the head
        self.render_flags = head.render_flags | 0x40 | 0x10   # bit 6: draws sub-sprites
        self.priority = 0x180
        self.width = 0x80                                 # (what the sprite builder culls with)
        self.height = 0
        self.subs = [[head.x, head.y, 1] for _ in range(BALLS)]       # sub2_x_pos..: x, y, mapping frame
        self.code = self.run

    def run(self):
        head = self.head
        if head.status & 0x80:                            # destroyed - or unloaded: the head marks itself either way
            return self.break_apart()
        self.render_flags = (self.render_flags & ~1) | (head.render_flags & 1)
        self.x, self.y = head.x, head.y
        if head.routine == 0:                             # standing / winding up / pausing: the balls stay where they are
            return
        dx, dy = s16(head.x_vel) >> 8, s16(head.y_vel) >> 8          # whole pixels a frame
        timer = head.timer & 0xFF
        for ball, start in zip(self.subs, BALL_START):
            if timer < start:                             # (unsigned byte compare)
                ball[0] += dx
                ball[1] += dy

    def break_apart(self):
        """CrawltonFallBreakApart: one piece of debris at every sub-sprite, then the body deletes itself."""
        w = self.world
        for i, (x, y, frame) in enumerate(self.subs):
            w.objects.add(CaterpedePiece(w, self, x, y, 2 * (i + 1), frame))
        self.delete()

    def draw(self, surface, cam_x, cam_y):
        """The multi-sprite renderer: the whole thing is skipped unless the body's own position is on the picture (the width
        is $80 and the height 0); then the main ball is drawn on top and the seven others behind it, each one behind the
        one before (see common.draw_multisprite)."""
        common.draw_multisprite(self, surface, cam_x, cam_y, self.frame,
                                [(x, y, "sandworm_%d" % frame) for x, y, frame in self.subs])

    def debug_text(self):
        return "CaterpedeBody (%04X,%04X)" % (self.x & 0xFFFF, self.y & 0xFFFF)


class CaterpedePiece(GameObject):
    """CrawlTonSetVels + DisplayAndFall: a ball that flies away, flickering, until it has fallen below Sonic's row."""
    name = "CaterpedePiece"

    def __init__(self, world, body, x, y, subtype, frame):
        GameObject.__init__(self, world, x, y, subtype)
        self.sheet = body.sheet
        self.frame = "sandworm_%d" % frame
        self.render_flags = 4                             # (not the head's mirror flag: the asm only ORs in 4)
        self.priority = 0x200
        self.row_limit = 0                                # the asm's `anim`
        self.visible = False                              # not in the draw list until it has run once
        self.code = self.set_velocity

    def set_velocity(self):
        self.visible = True
        self.x_vel, self.y_vel = common.indexed_velocity(self.subtype, 0)
        if self.render_flags & 1:
            self.x_vel = s16(-self.x_vel)
        self.row_limit = ((self.world.sonic.y >> 8) + 1) & 0xFF        # `move.b Player_1+y_pos,anim` then `addq.b #1`
        self.code = self.fall
        self.fall()

    def fall(self):
        common.display_and_fall(self)
