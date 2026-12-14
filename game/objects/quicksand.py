"""Object 38 - quicksand (Obj_SOZQuicksand, s2.asm 43413).  Arid Valley places one, subtype $C8.

An invisible box over the quicksand tiles.  Fall into it and Sonic is caught: he stops falling and slowly sinks (0.66 pixels
a frame), and what he had of sideways speed is halved every frame.  Press jump and he jumps out (a hop of $680, no sound).

The subtype
-----------
    bits 0-5  the half width of the box in 8 pixel units: `subtype & $3F` x 8 ($C8 -> $40 = 64 pixels each way, 128 wide)
    bits 6-7  which of four versions of the quicksand it is:
                $00   the old S2 sand: sinks Sonic and lets him jump out         (not placed in Arid Valley - not ported)
                $40   sand that holds you up like a floor                        (not placed - not ported)
                $80   a wide slab                                                (not placed - not ported)
                $C0   this one: deep sand that catches a falling Sonic          <- ported
              An object with one of the other versions does nothing but stay loaded and leave when Sonic is far away.
    bit 1 of the status (mirror vertically)  makes the sand push UP ($198) instead of sinking.

The box is x: from -half width to +half width, y: from 51 pixels above the object to 13 pixels below it.

Things copied from the asm that look odd:
  * the jump out has no sound (the PlaySfx lines are commented out in the hack);
  * Sonic keeps the "in the air" status, so the normal air code (gravity, then this object putting his speed back to $A8)
    moves him: he really sinks 0.875 pixels a frame, not 0.66, because gravity is added before this object runs;
  * a Sonic who was hurt (routine 4) when he falls in gets his control back and $78 frames of blinking;
  * the second pass for the Sidekick does not exist in this port (there is no Tails).
"""
from engine.m68k import s16
from game.objbase import GameObject
from game.objects import register

ST_AIR, ST_ROLL, ST_ON_OBJECT, ST_ROLL_JUMP = 0x02, 0x04, 0x08, 0x10
STANDING = 0x08                                    # the sand's status bit 3: Sonic is in it
JUMP_BUTTONS = 0x70                                # A, B and C (a NEW press: the low byte of Ctrl_1_logical)
SINK_SPEED = 0xA8
JUMP_OUT_SPEED = 0x680


@register(0x38)
class Quicksand(GameObject):
    name = "Quicksand"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False
        self.half_width = (subtype & 0x3F) << 3                    # objoff_30
        self.full_width = (self.half_width * 2) & 0xFFFF           # objoff_32
        self.variant = subtype & 0xC0
        self.code = self.init

    def init(self):
        if self.variant == 0xC0:
            self.code = self.deep_sand
        else:
            self.code = self.not_ported
        self.code()

    def not_ported(self):
        self.check_onscreen()                                      # Delete_Sprite_If_Not_In_Range

    # ------------------------------------------------------------------------------------------
    def deep_sand(self):
        """loc_400CA"""
        p = self.world.sonic
        if not self.status & STANDING:
            self.catch(p)
        else:
            self.sink(p, p.pressed)
        self.check_onscreen()                                      # Delete_Sprite_If_Not_In_Range

    def inside(self, p):
        """The two range tests both parts of the routine use."""
        return (((p.x - self.x + self.half_width) & 0xFFFF) < self.full_width
                and ((p.y - self.y + 0x33) & 0xFFFF) < 0x40)

    def catch(self, p):
        """sub_400F0, first half: is a falling Sonic inside the box?  Then he is caught."""
        if not self.inside(p):
            return
        if not p.status & ST_AIR or p.status & ST_ON_OBJECT:
            return
        if p.dead or p.obj_control:
            return
        if s16(p.y_vel) < 0:                                       # still going up: slowed down
            p.y_vel = s16(p.y_vel + 0x68)
            return
        p.status |= ST_ON_OBJECT
        self.status |= STANDING
        p.y_radius, p.x_radius = p.default_y_radius, p.default_x_radius
        p.status &= ~(ST_ROLL | ST_ROLL_JUMP)
        p.set_anim("walk")
        p.double_jump_flag = 0
        p.jumping = 0
        p.x_vel = s16(p.x_vel) >> 1
        p.inertia = p.x_vel
        p.y_vel = s16(p.y_vel) >> 1
        if p.code != p.control:                                    # hurt: get control back, blinking
            p.code = p.control
            p.invulnerable_time = 0x78
            p.spindash_flag = 0

    def sink(self, p, buttons):
        """loc_401AC: Sonic is in the sand."""
        if not self.inside(p) or p.obj_control or not p.status & ST_AIR:
            return self.release(p)
        if buttons & JUMP_BUTTONS:                                 # jump out
            self.release(p)
            p.y_vel = -JUMP_OUT_SPEED
            p.y_radius, p.x_radius = 0x0E, 7
            p.set_anim("roll")
            p.status |= ST_ROLL
            p.status &= ~ST_ROLL_JUMP
            p.double_jump_flag = 0
            p.jumping = 1
            return
        p.x_vel = s16(p.x_vel) >> 1
        p.inertia = p.x_vel
        if s16(p.y_vel) < 0:                                       # still rising: slowed down
            p.y_vel = s16(p.y_vel + 0x68)
            return
        p.y_vel = SINK_SPEED
        if self.status & 2:                                        # mirrored vertically: pushes up
            p.y_vel = -0x198

    def release(self, p):
        """loc_401DA"""
        p.status &= ~ST_ON_OBJECT
        self.status &= ~STANDING

    def debug_text(self):
        return "Quicksand %02X (%04X,%04X) %s" % (
            self.subtype, self.x & 0xFFFF, self.y & 0xFFFF, "Sonic in it" if self.status & STANDING else "empty")
