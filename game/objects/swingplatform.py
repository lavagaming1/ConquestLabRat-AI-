"""Object 43 - the swinging platform (Obj_SOZSwingingPlatform, s2.asm 43135).  Arid Valley places two of them.

A platform that hangs from a pivot on a short chain.  It is a lift: stand on it and it swings you half way round the pivot,
from straight BELOW it, through the left side, to straight ABOVE it, then waits there for as long as you stand on it.  Step
off and half a second later it swings back down.

    SwingPlatform   the platform (a slab you can stand on and jump up through) and all of the thinking.
    SwingChain      one object that draws the chain: a ball next to the pivot and the links.  It does nothing on its own - the
                    platform moves its sub-sprites.  ("multi-sprite": see common.draw_multisprite.)

The subtype
-----------
    low nibble    how many chain pieces (sub-sprites) there are.  The platform hangs (pieces + 2) steps from the pivot.
    high nibble   0 = the platform does not swing by itself and just follows the oscillator (which this hack never updates, so
                  it stays at one angle); anything else = it swings when stood on.  Both placements use $13.

How the swing works (sub_41636)
-------------------------------
The angle is a 8.8 fixed point word ($4000 = angle $40 = hanging straight down).  `velocity` changes by 8 every frame, in one
direction until the angle byte reaches $80 and then the other way until the velocity is back at 0.  That is a half turn:
$40 -> $C0.  When the velocity gets back to 0 the platform waits $1E frames (a counter that is frozen while Sonic stands on
it), then goes the other way.  When the swing back down is finished the platform rests again.

The chain (sub_4154C)
---------------------
The angle byte decides a step: (cos, sin) * 16 pixels.  The pieces are placed 1.5, 2.5, 3.5 ... steps from the pivot, with
32 bit maths that has two quirks, both copied:
  * the sine / cosine are loaded with `movem.w`, which sign-extends them, and then the two halves of the register are swapped,
    so a NEGATIVE sine becomes `sine << 16 | $FFFF` (a hair less than a whole number of steps);
  * after the loop the asm swaps the third sub-sprite with the main picture of the chain: the main picture takes the third
    position and the third sub-sprite goes to the far end.  That is how the chain gets one more piece than the subtype says.
The platform itself hangs (pieces + 2) steps out, plus 16 pixels down; with a swing subtype it is also 24 pixels to the left
(48 more when mirrored).

Things copied from the asm that look odd:
  * the "far away" test is an UNSIGNED compare of (pivot x - Sonic x) with $160: when Sonic is anywhere to the right of the
    pivot that is a huge number, so then the platform goes as soon as he is $100 pixels above or below it;
  * the platform runs the platform routine with its y moved 16 pixels up (and puts it back afterwards);
  * the second "Sidekick" pass of the platform routine does not exist in this port (there is no Tails);
  * a subtype with fewer than 2 pieces never places the chain.  With 0 pieces the asm's set-up loop would run 65,536 times
    and wreck RAM, and with more than 9 pieces it would write over the next object's memory (neither is reproduced; the
    list simply gets longer here).  The game only uses 3.
"""
from engine.m68k import calc_sine, s16, s32
from game.objbase import GameObject
from game.objects import register, common
from game.solid import platform_object

# Oscillating_table+$1A: this hack never calls OscillateNumDo (it is commented out in the level loop), so every oscillator
# keeps the value OscillateNumInit gave it.  Oscillator 6 starts as $0080, whose high byte is 0.
OSCILLATOR_1A = 0x00

STANDING = 0x08                                    # status bit 3: Sonic is standing on it
SWING_END = 0x80                                   # the angle byte where the swing turns round
WAIT_FRAMES = 0x1E


def _swap(value):
    """`swap dn`: exchange the two words of a 32 bit register."""
    value &= 0xFFFFFFFF
    return s32(((value & 0xFFFF) << 16) | (value >> 16))


def _whole(value):
    """`swap dn` and then use the low word: the whole pixels of a 16.16 number (rounded down)."""
    return (value >> 16) & 0xFFFF


@register(0x43)
class SwingPlatform(GameObject):
    name = "SwingPlatform"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/springvine")
        self.frame = "vine_3"                      # mapping_frame 3: the orange slab, palette line 0
        self.visible = False                       # it joins the draw list in its first frame
        self.home_x = x                            # objoff_44 / objoff_46: the pivot
        self.home_y = y
        self.chain = None                          # objoff_3C
        self.angle_word = 0x4000                   # $26: the angle byte and a fraction byte
        self.velocity = 0                          # $32
        self.direction = 0                         # $30: 0 = the first half of the swing, 1 = the second
        self.swinging = 0                          # $31
        self.wait_timer = 0                        # $34
        self.last_angle = 0                        # $36: the angle the chain was last placed for
        self.code = self.init

    # ------------------------------------------------------------------------------------------
    def init(self):
        """Obj_SOZSwingingPlatform: set up, make the chain, and carry on with the first frame."""
        w = self.world
        self.render_flags = 4                      # (this also clears the mirror bit; `status` keeps it)
        self.width, self.height = 0x20, 0x10
        self.priority = 0x280
        self.visible = True
        self.home_x, self.home_y = self.x, self.y
        count = self.subtype & 0x0F
        self.chain = SwingChain(w, self, count)
        w.objects.add(self.chain, after=self)      # Create_New_Sprite3
        self.angle_word = 0x4000
        self.velocity = 0
        self.subtype &= 0xF0
        self.code = self.action
        self.action()

    # ------------------------------------------------------------------------------------------
    def action(self):
        """loc_414FE: place the chain and the platform, be a platform, and leave when Sonic is far away."""
        p = self.world.sonic
        old_x = self.x
        self.place_chain()
        saved_y = self.y
        self.y = self.y - 0x10                     # the surface is measured from 16 pixels higher
        platform_object(self, p, 0x20, 0x11, old_x)
        self.y = saved_y
        # unsigned compare: Sonic to the right of the pivot counts as "far" (see the notes at the top)
        if ((self.home_x - p.x) & 0xFFFF) < 0x160:
            return
        dy = s16(self.y - p.y)
        if dy < 0:
            dy = s16(-dy)
        if (dy & 0xFFFF) < 0x100:
            return
        self.chain.code = self.chain.delete        # Delete_Referenced_Sprite: it goes when it next runs
        self.unload(remember_position=False)       # ObjLoadFlag := 0 (the layout entry may load it again), then delete

    # ------------------------------------------------------------------------------------------
    def swing(self):
        """sub_41636: the swing itself.  Returns the angle byte."""
        if self.wait_timer:
            if not self.status & STANDING:         # (the counter waits while Sonic stands on it)
                self.wait_timer -= 1
            return self.angle_word >> 8
        if not self.swinging:
            if not self.status & STANDING:
                return self.angle_word >> 8
            if self.world.debug.fly:               # Debug_placement_mode
                return self.angle_word >> 8
            self.swinging = 1
        if not self.direction:
            self.velocity = s16(self.velocity + 8)
            self.angle_word = (self.angle_word + self.velocity) & 0xFFFF
            if self.velocity == 0:
                self.swinging = 0
            if (self.angle_word >> 8) >= SWING_END:
                self.direction = 1
        else:
            self.velocity = s16(self.velocity - 8)
            self.angle_word = (self.angle_word + self.velocity) & 0xFFFF
            if self.velocity == 0:
                self.wait_timer = WAIT_FRAMES
            if (self.angle_word >> 8) < SWING_END:
                self.direction = 0
        return self.angle_word >> 8

    def place_chain(self):
        """sub_4154C: put the chain pieces and the platform where the angle says."""
        angle = (OSCILLATOR_1A + 0x80) & 0xFF
        if self.subtype & 0xFF:
            angle = self.swing()
        if angle == self.last_angle:               # nothing changed since the last time
            return
        self.last_angle = angle
        if self.status & 1:                        # mirrored: the angle goes the other way round
            angle = (0x80 - angle) & 0xFF
        if self.status & 2:
            angle = (-angle) & 0xFF
        chain = self.chain
        count = chain.count
        if count < 2:                              # subq.w #2,d6 / bcs: not even two pieces: nothing to place
            return
        sin, cos = calc_sine(angle)
        d0 = _swap(sin) >> 4                       # one step, 16.16: the sine goes with y ...
        d1 = _swap(cos) >> 4                       # ... and the cosine with x
        d4 = (d0 >> 1) + d0                        # the first piece is 1.5 steps from the pivot
        d5 = (d1 >> 1) + d1
        entries = chain.entries
        entries[0][0] = s16(_whole(d5) + self.home_x)
        entries[0][1] = s16(_whole(d4) + self.home_y)
        d4 += d0
        d5 += d1
        for i in range(1, count):                  # pieces 2 ... count, one more step each
            entries[i][0] = s16(_whole(d5) + self.home_x)
            entries[i][1] = s16(_whole(d4) + self.home_y)
            d4 += d0
            d5 += d1
        # the far end goes into the third piece's place, and the third piece's old place becomes the chain object's own
        far_x = s16(_whole(d5) + self.home_x)
        far_y = s16(_whole(d4) + self.home_y)
        chain.x, chain.y = entries[2][0], entries[2][1]
        entries[2][0], entries[2][1] = far_x, far_y
        # the platform: half a step further, and 16 pixels lower
        d4 += d0 >> 1
        d5 += d1 >> 1
        self.y = s16(_whole(d4) + self.home_y + 0x10)
        x = _whole(d5) + self.home_x
        if self.subtype & 0xFF:
            x -= 0x18
            if self.status & 1:
                x += 0x30
        self.x = s16(x)

    def debug_text(self):
        return "SwingPlatform (%04X,%04X) angle %02X v=%d %s" % (
            self.x & 0xFFFF, self.y & 0xFFFF, self.angle_word >> 8, self.velocity,
            "waiting %d" % self.wait_timer if self.wait_timer else ("swinging" if self.swinging else "resting"))


class SwingChain(GameObject):
    """The chain: a main picture (a link) at the object's own position and `count` sub-sprites, all placed by the platform."""
    name = "SwingChain"

    def __init__(self, world, platform, count):
        GameObject.__init__(self, world, platform.x, platform.y - 8)
        self.sheet = platform.sheet
        self.frame = "vine_2"                      # mapping_frame 2 (the asm: move.b #2,$22(a1)): a link
        self.render_flags = 4 | 0x40               # bit 6: draws sub-sprites
        self.width = self.height = 0x60            # what the sprite builder culls with
        self.priority = 0x280
        self.count = count                         # mainspr_childsprites
        # sub-sprites: [x, y, frame].  At first all of them sit at the pivot (8 pixels up); the first is the ball.  The list is
        # at least 3 long because the asm always moves the third entry, whether it is used or not (its memory is zero then).
        self.entries = [[platform.x, platform.y - 8, 1 if i == 0 else 2] for i in range(count)]
        while len(self.entries) < 3:
            self.entries.append([0, 0, 0])
        self.code = self.rest

    def rest(self):
        """Draw_Sprite: this object only exists to be drawn."""

    def draw(self, surface, cam_x, cam_y):
        common.draw_multisprite(self, surface, cam_x, cam_y, self.frame,
                                [(x, y, "vine_%d" % frame) for x, y, frame in self.entries[:self.count]])

    def debug_text(self):
        return "SwingChain (%04X,%04X) x%d" % (self.x & 0xFFFF, self.y & 0xFFFF, self.count)
