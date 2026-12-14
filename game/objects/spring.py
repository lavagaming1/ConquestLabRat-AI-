"""Object 07 - Spring (Obj41 in s2.asm ~39310).

Three kinds are used in Arid Valley, picked by the subtype's bits 4-5 (`lsr #3 / andi #$E` in the asm):

    subtype $00   up spring      (an up spring that is flipped upside down in the editor becomes a down spring)
    subtype $10   horizontal     (not flipped: Sonic is thrown to the RIGHT, so Sonic has to be on its right side;
                                  flipped: thrown to the left)
    subtype $20   down spring    (hit it from below)
    $30 / $40     diagonal springs - the original has them, Arid Valley has none, they are not ported.

The other bits of the subtype:
    bit 1  ($02)   the weaker spring: -$A00 instead of -$1000, and the colours of palette line 1
    bit 0  ($01)   Sonic is thrown into a tumble (a front flip) as well
    bit 7  ($80)   Sonic's horizontal speed is cleared (up / down), or he gets a small extra push (horizontal)
    bits 2-3       switch Sonic to the other collision path: $04 -> path 1 ($0C / $0D), $08 -> path 2 ($0E / $0F)

Everything Sonic does is set directly on him (his speed, his animation, "in the air"); the solid part - standing on
it, being pushed sideways - is game/solid.py.
"""
from game.objbase import GameObject
from game.objects import register
from game.solid import solid_always, STAND_BIT, SIDE, PUSH_BIT
from engine.m68k import s16
from engine.sprites import ObjAnimator
from engine.collision import ST_AIR, ST_ROLL

STRENGTHS = (-0x1000, -0xA00)          # Obj41_Strengths: the normal spring and the weaker one (subtype bit 1)
UP, HORIZONTAL, DOWN = 0, 1, 2


@register(0x07)
class Spring(GameObject):
    name = "Spring"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.priority = 0x200
        self.width = 0x10
        self.kind = (subtype >> 3) & 0xE
        self.kind = {0: UP, 2: HORIZONTAL, 4: DOWN}.get(self.kind, UP)     # diagonals are not ported
        self.strength = STRENGTHS[(subtype >> 1) & 1]
        self.suffix = "@1" if subtype & 2 else ""                           # palette line 1 for the weaker spring
        self.prefix = "up"
        if self.kind == UP and self.render_flags & 2:                       # "has the level edit made an error?"
            self.kind = DOWN                                                #  -> an up spring flipped upside down is a down spring
        if self.kind == DOWN:
            self.status |= 2                                                # draw it upside down
        if self.kind == HORIZONTAL:
            self.width = 8
            self.prefix = "horiz"
            self.sheet = world.assets.sheet("objects/spring_h")
        else:
            self.sheet = world.assets.sheet("objects/spring")
        self.anim = ObjAnimator(world.assets.animations("objects/spring_anims"), self.prefix + "_idle")
        self.code = {UP: self.up, DOWN: self.down, HORIZONTAL: self.horizontal}[self.kind]
        self.animate()

    # ---- the three routines -----------------------------------------------------------------------
    def up(self):
        """Obj41_UpInit's .SpringUpDone: stand on it and you get thrown up."""
        if not self.check_onscreen():
            return
        sonic = self.world.sonic
        solid_always(self, sonic, 0x1B, 8, 0x10, self.x)
        if self.status & (1 << STAND_BIT):                    # Sonic is standing on it (the solid code just landed him)
            self.launch_vertical(sonic, 1)
        self.animate()

    def down(self):
        """Obj41_Down: jump into it from below and you get thrown down."""
        if not self.check_onscreen():
            return
        sonic = self.world.sonic
        result, _ = solid_always(self, sonic, 0x1B, 8, 0x10, self.x)
        if result == -2:                                      # he hit the underside
            self.launch_vertical(sonic, -1)
        self.animate()

    def horizontal(self):
        """Obj41_Horizontal: touch the face of the spring, or run towards it from near, and you get thrown sideways."""
        if not self.check_onscreen():
            return
        sonic = self.world.sonic
        _, touched = solid_always(self, sonic, 0x13, 0xE, 0xF, self.x)
        if touched & SIDE:
            # which side did he touch?  The spring only works from its face (right side when not flipped)
            on_right = self.x < sonic.x
            facing_left = bool(self.status & 1)
            if on_right != facing_left:
                self.launch_horizontal(sonic)
        self.near_trigger(sonic)                              # loc_18BC6
        self.animate()

    # ---- throwing Sonic ----------------------------------------------------------------------------
    def launch_vertical(self, p, direction):
        """loc_189CA (up, direction 1) / loc_18CC6 (down, direction -1)"""
        self.anim.play(self.prefix + "_bounce", restart=True)
        if direction > 0:
            p.y += 8
            p.y_vel = self.strength
            p.status |= ST_AIR
            p.status &= ~0x08
            p.set_anim("spring")
            p.code = p.control                                # routine 2: normal control
        else:
            p.y -= 8
            p.y_vel = -self.strength
        if self.subtype & 0x80:
            p.x_vel = 0
        self._tumble_and_path(p, 1, 0, speed=4)
        if direction < 0:
            p.status |= ST_AIR
            p.status &= ~0x08
            p.code = p.control
        self.world.play_sfx("spring")

    def launch_horizontal(self, p):
        """loc_18AEE: push Sonic away from the face of the spring."""
        self.anim.play("horiz_bounce", restart=True)
        p.x_vel = self.strength
        p.x += 8
        p.status |= 1                                         # facing left
        if not self.status & 1:                               # an unflipped spring throws him to the right
            p.status &= ~1
            p.x -= 0x10
            p.x_vel = -p.x_vel
        p.move_lock = 0xF                                     # the d-pad is ignored for 15 frames
        p.inertia = p.x_vel
        if not p.status & ST_ROLL:
            p.set_anim("walk")
        if self.subtype & 0x80:                               # a small extra shove (custom to the hack)
            p.y_vel = 0
            p.y_l &= ~0xFFFF
            p.x += 0x12
            p.x_vel += 0x100
            p.y_vel -= 8
        self._tumble_and_path(p, 3, 1, speed=8)
        self.status &= ~(1 << PUSH_BIT)                       # (the asm clears p1/p2 pushing bits of the SPRING and Sonic's)
        p.status &= ~0x20
        self.world.play_sfx("spring")

    def _tumble_and_path(self, p, flips_strong, flips_weak, speed):
        """The tail both launch routines share: subtype bit 0 = front flip(s), bits 2-3 = collision path.
        Up / down springs: 1 flip (0 for the weak spring), speed 4.  Horizontal: 3 flips (1 for the weak one), speed 8."""
        sub = self.subtype
        if sub & 1:
            p.inertia = 1
            p.flip_angle = 1
            p.set_anim("walk")
            p.flip_speed = speed
            p.flips_remaining = flips_weak if sub & 2 else flips_strong
            if p.status & 1:                                  # facing left: tumble the other way
                p.flip_angle = (-p.flip_angle) & 0xFF
                p.inertia = -p.inertia
        path = sub & 0xC
        if path == 4:
            p.top_solid_bit, p.lrb_solid_bit = 0x0C, 0x0D
        elif path == 8:
            p.top_solid_bit, p.lrb_solid_bit = 0x0E, 0x0F

    def near_trigger(self, p):
        """loc_18BC6: a grounded Sonic running (or standing) in the 40 pixels in front of the spring is thrown at once,
        so he can not get stuck against the solid side."""
        if self.anim.anim == "horiz_bounce":                  # (the asm: anim 3 = already bouncing)
            return
        x0, x1 = self.x, self.x + 0x28
        if self.status & 1:
            x0, x1 = self.x - 0x28, self.x
        y0, y1 = self.y - 0x18, self.y + 0x18
        if p.status & ST_AIR:
            return
        d4 = p.inertia
        if self.status & 1:
            d4 = -d4
        if s16(d4) < 0:                                       # moving towards the spring: the solid side handles it
            return
        if x0 <= p.x < x1 and y0 <= p.y < y1:
            self.launch_horizontal(p)

    # ---- drawing -----------------------------------------------------------------------------------
    def animate(self):
        """jsr AnimateSprite - plus the part of it that copies the object's flip bits into what is drawn."""
        self.anim.step()
        self.frame = self.anim.frame + self.suffix
        self.render_flags = self.status & 3
