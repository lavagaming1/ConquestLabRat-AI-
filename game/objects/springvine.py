"""Object 3F - the spring vine (Obj_SOZSpringVine, s2.asm 42796).  Arid Valley places one (mirrored).

A diagonal rope of eight balls, 96 pixels wide, that you can stand on.  It is a slingshot:

  * stand on it and it sags under you - the dip follows your feet along the rope;
  * the rope has a "launch line" 60 pixels along it ($3C).  Land on the near side of the line and walk across it, or land on
    the far side and be pushed back over it (the vine shoves you along the ground, $18 a frame), and you are thrown
    up and away at 15 pixels a frame: up-left, or up-right when the vine is mirrored;
  * after the launch the rope jiggles for 53 frames.

The objects
-----------
    SpringVine   the controller.  It is not drawn; it keeps the shape of the rope in a list of heights (`slope`), moves the
                 eight balls up and down to match, and is the platform Sonic stands on.
    VineChain    the picture: eight sub-sprites (see common.draw_multisprite).  It only draws; the controller moves it.

How the rope bends  (sub_40A08)
-------------------------------
`position` (objoff_30) is where along the rope the weight is, 0 ... $5F, and `sag` (objoff_32) is how strongly the rope is
pulled down, from 0 (resting) to -$100.  `PROFILE` is a bell curve (0 ... $28 ... 0).  The shape is two straight lines that
meet at the weight: the first goes up by (position - dip) over `position` pixels, the second carries on to a total of $60,
where `dip` = PROFILE[position] * sag / 256.  Resting (sag 0) it is one straight line at 45 degrees.  The heights are stored,
one byte per pixel, in `slope`.

Things copied from the asm that look odd:
  * the platform routine reads `slope` with the position HALVED (one byte per two pixels), so the surface Sonic walks on uses
    only the first half of the list and is half as steep as the line of balls that is drawn;
  * the controller moves 40 pixels DOWN when it is made (y + $28), the balls are placed around the old position;
  * the launch pushes with `ground_vel`: $18 a frame, $19 the other way when mirrored (a `not.w` of $18 is -$19);
  * the jiggle table is read through a mask of $68, so only 8 of its 53 entries are used, in a pattern of 4 frames each;
  * the slope list is one buffer in RAM for every vine on the Mega Drive; here each vine has its own (only matters when two
    vines are on the screen and Sonic is on neither of them);
  * the second pass for the Sidekick does not exist in this port (there is no Tails).
"""
from engine.m68k import s16, s32
from game.objbase import GameObject
from game.objects import register, common
from game.solid import sloped_platform_object

BALLS = 8
HALF_WIDTH = 0x30
SPAN = 0x60
LAUNCH_LINE = 0x3C
LAUNCH_SPEED = 0xEF0
PUSH = 0x18
STANDING = 0x08                                    # status bit 3

# byte_40AAA: the bell curve (98 entries), read straight from the asm
PROFILE = (0, 0, 1, 1, 2, 3, 3, 4, 5, 5, 6, 7, 7, 8, 9, 9, 10, 11, 11, 12, 13, 13, 14, 15, 15, 16, 17, 17, 18, 19, 19, 20, 21,
           21, 22, 23, 23, 24, 25, 25, 26, 27, 27, 28, 29, 29, 30, 31, 31, 32, 33, 33, 34, 35, 35, 36, 37, 37, 38, 39, 39, 40,
           39, 39, 38, 37, 36, 35, 34, 33, 32, 31, 30, 29, 28, 27, 26, 25, 24, 23, 22, 21, 20, 19, 18, 17, 16, 15, 14, 13, 12,
           11, 10, 9, 8, 7, 0, 0)
# word_408D4: how the rope jiggles after a launch (53 words; the last, 0, ends it)
JIGGLE = (-256, -192, -128, -64, -1, 64, 128, 192, 256, 192, 128, 64, 1, -32, -64, -96, -128, -96, -64, -32, -1, 16, 32, 48, 64,
          48, 32, 16, 1, -8, -16, -24, -32, -24, -16, -8, -1, 4, 8, 12, 16, 12, 8, 4, 1, -2, -4, -6, -8, -6, -4, -2, 0)
JIGGLE_MASK = 0x68                                 # "cap": the counter is masked before it is used


def _swap(value):
    """`swap dn`: exchange the two words of a 32 bit register."""
    value &= 0xFFFFFFFF
    return s32(((value & 0xFFFF) << 16) | (value >> 16))


def _divs(dividend, divisor):
    """`divs.w`: 32 bit / 16 bit, rounded towards zero."""
    q = abs(dividend) // abs(divisor)
    return q if (dividend < 0) == (divisor < 0) else -q


@register(0x3F)
class SpringVine(GameObject):
    name = "SpringVine"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/springvine")
        self.visible = False                       # the controller itself is never drawn
        self.chain = None                          # objoff_3C
        self.position = 0                          # objoff_30
        self.sag = 0                               # objoff_32
        self.state = 0                             # objoff_34: where Sonic landed (-1 near end, +1 far end, 0 not on it)
        self.bounce = 0                            # objoff_36: the rope is jiggling
        self.jiggle_counter = 0                    # angle: counts the jiggle in steps of 2
        self.slope = [0] * SPAN                    # SOZSpringVineSlope
        self.weight_pos = 0                        # d5 / d4 of sub_40878: set by the player check
        self.weight_pull = 0
        self.code = self.init

    # ------------------------------------------------------------------------------------------
    def init(self):
        """Obj_SOZSpringVine: make the chain, move 40 pixels down, and go on with the first frame."""
        w = self.world
        self.render_flags |= 4
        self.height = self.width = 0x2C
        self.status |= 0x80                        # (nothing looks at it)
        self.chain = VineChain(w, self)
        w.objects.add(self.chain, after=self)      # Create_New_Sprite3
        self.y = self.y + 0x28
        self.position = 0x60
        self.code = self.action
        self.action()

    def action(self):
        """loc_40852"""
        old_x = self.x
        self.tension()
        self.update_slope()
        sloped_platform_object(self, self.world.sonic, HALF_WIDTH, self.slope, old_x)
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128:         # DeleteNotInRangeNoUpdate
            self.unload(remember_position=False)

    # ------------------------------------------------------------------------------------------
    def tension(self):
        """sub_40878: find where Sonic stands, and work out `sag`."""
        self.weight_pos = self.position
        self.weight_pull = 0
        self.check_player(self.world.sonic)
        self.position = self.weight_pos
        if self.bounce:
            self.jiggle()
            return
        if self.sag == self.weight_pull:
            return
        step = 0x40 if self.weight_pull >= self.sag else -0x40
        self.sag = s16(self.sag + step)

    def jiggle(self):
        """loc_408B6: after a launch `sag` follows the jiggle table, 4 frames to an entry (only 8 entries are reachable)."""
        index = (self.jiggle_counter & JIGGLE_MASK) >> 1
        self.jiggle_counter = (self.jiggle_counter + 2) & 0xFF
        self.sag = JIGGLE[index]
        if self.sag == 0:
            self.bounce = 0
            self.jiggle_counter = 0

    def check_player(self, p):
        """sub_4093E for Sonic: standing on the rope?  Where along it, and has he crossed the launch line?"""
        if not self.status & STANDING:
            self.state = 0
            return
        d0 = (p.x - self.x + 0x30) & 0xFFFF
        if d0 >= SPAN:                                 # beyond the rope
            return
        mirrored = self.status & 1
        if mirrored:
            d0 = (~d0 + SPAN) & 0xFFFF
        self.weight_pos = d0
        self.weight_pull = -0x100
        if self.state == 0:                            # the first frame on it: which side of the line is he on?
            self.state = 1 if d0 >= LAUNCH_LINE else -1
            return
        if self.state < 0:                             # landed on the near side: launched when he gets across the line
            if d0 < LAUNCH_LINE:
                return
        else:                                          # landed on the far side: pushed back over the line
            p.inertia = s16(p.inertia - (-PUSH - 1 if mirrored else PUSH))
            if d0 >= LAUNCH_LINE:
                return
        self.state = 0
        self.bounce = 1
        self.launch(p, mirrored)

    def launch(self, p, mirrored):
        """loc_409BA: throw Sonic up and away."""
        p.y_vel = -LAUNCH_SPEED
        p.x_vel = -LAUNCH_SPEED
        p.status |= 1                                  # facing left
        if mirrored:
            p.status &= ~1
            p.x_vel = s16(-p.x_vel)
        p.status |= 2                                  # in the air
        p.status &= ~STANDING                          # (the vine's own bit is cleared by the platform routine)
        p.jumping = 0
        p.set_anim("spring")
        p.code = p.control                             # routine 2
        p.double_jump_flag = 0

    # ------------------------------------------------------------------------------------------
    def update_slope(self):
        """sub_40A08: rebuild the list of heights from `position` and `sag`, and move the balls to match."""
        d5 = self.position
        if d5 == 0:
            return
        d0 = PROFILE[d5] * self.sag
        d0 = s32(d0 + (d5 << 8))
        d4 = d0
        step = s32(s16(_divs(d0, d5)) << 8)                      # divs.w, ext.l, asl.l #8
        d3 = 0
        slope = self.slope
        index = 0
        for _ in range(d5):                                      # the first line: `position` entries
            slope[index] = d3 & 0xFF
            index += 1
            d3 = _swap(_swap(d3) + step)
        rest = SPAN - d5
        if rest > 0:                                             # the second line carries on up to a total of $60
            d0 = s32(0x6000 - d4)
            step = s32(s16(_divs(d0, rest)) << 8)
            for _ in range(rest):
                slope[index] = d3 & 0xFF
                index += 1
                d3 = _swap(_swap(d3) + step)
        # the balls: every 12th entry, starting at 6; a mirrored vine fills them from the last ball backwards
        base = (self.y + 6) & 0xFFFF
        balls = self.chain.balls
        for i in range(BALLS):
            height = slope[6 + 12 * i]
            height = height - 0x100 if height & 0x80 else height
            y = s16(base - height)
            balls[BALLS - 1 - i if self.status & 1 else i][1] = y

    def debug_text(self):
        return "SpringVine (%04X,%04X) pos=%02X sag=%d state=%d%s" % (
            self.x & 0xFFFF, self.y & 0xFFFF, self.position, self.sag, self.state, " jiggle" if self.bounce else "")


class VineChain(GameObject):
    """The eight balls.  Only the y of each ball ever changes: the controller does that."""
    name = "VineChain"

    def __init__(self, world, vine):
        GameObject.__init__(self, world, vine.x, vine.y)
        self.sheet = vine.sheet
        self.render_flags = vine.render_flags | 0x40               # the vine's mirror flag, "positioned by the level", sub-sprites
        self.width = self.height = 0x40
        self.priority = 0x200
        # the balls go up a 45 degree line: from 40 pixels left / 40 below to the right, 8*sqrt(2) pixels at a time
        self.balls = []
        d1, d2 = vine.x_l - 0x280000, vine.y_l + 0x280000
        for _ in range(BALLS):
            self.balls.append([s16(d1 >> 16), s16(d2 >> 16)])
            d1 += 0xB504F
            d2 -= 0xB504F
        self.code = self.check

    def check(self):
        """loc_40872: SpriteTestOnScreenNoUpdate - gone when Sonic is $128 pixels away."""
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128:
            self.delete()

    def draw(self, surface, cam_x, cam_y):
        common.draw_multisprite(self, surface, cam_x, cam_y, None, [(x, y, "vine_0@2") for x, y in self.balls])

    def debug_text(self):
        return "VineChain (%04X,%04X)" % (self.x & 0xFFFF, self.y & 0xFFFF)
