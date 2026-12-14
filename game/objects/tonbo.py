"""Object 1A - the Tonbo, a flying buzzer (Obj_TTZ_Buzz in s2.asm ~50521).  Arid Valley places 5 of them, all subtype 0.

It flies to and fro on the spot: left for 40 frames, then right for 41, and so on at 1.3 pixels a frame, while
bobbing up and down (a vertical wave of +-$A0, one up-and-down every 42 frames).  It is an ordinary enemy: roll or jump
into it and it pops (100 points, an animal); touch it any other way and it hurts.

Its wings are an object of their own (`TonBoWings`) that sits 1 pixel behind and 4 above its middle and flaps.  When
the Tonbo is destroyed the wings do not vanish: they tumble away (a falling, flickering piece of debris).

The subtype: 0 = the standard Tonbo (turn after $28 frames, wave +-$B0).  Any other number makes both longer:
(subtype * 64) - 1 for the turn time and for the wave size.  (Arid Valley only uses 0.)
"""
from engine.m68k import s16
from engine.sprites import ObjAnimator
from game.objbase import GameObject
from game.objects import register

SPEED = 0x150
COLLISION = 0x0A                          # enemy, hit box size index $A
WING_OFFSET = (-1, -4)                    # Child1_Give_Wings_Tonbon: dc.w -$4 = bytes $FF, $FC


@register(0x1A)
class TonBo(GameObject):
    name = "TonBo"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/tonbo")
        self.frame = "tonbo_1@1"                              # (palette line 1: make_art_tile(ArtTile_ArtKosM_PoshBee,1,0))
        self.priority = 0x200
        self.width = 0x10
        self.collision_flags = COLLISION
        self.anim = ObjAnimator(world.assets.animations("objects/tonbo_anims"), "body")
        self.wings = None
        self.turn_delay = self.turn_timer = 0                 # objoff_36 / objoff_34
        self.code = self.init

    def init(self):
        """Obj_TTZ_Buzz: make the wings, then set up the wave and the speed - and carry on with the first frame."""
        self.wings = TonBoWings(self.world, self)
        self.world.objects.add(self.wings)                    # Create_New_Sprite: the lowest free slot
        if self.subtype == 0:
            wave = 0xB0
            self.turn_delay = 0x28
        else:
            wave = (self.subtype << 6) - 1
            self.turn_delay = wave
        self.turn_timer = self.turn_delay
        self.swing_limit = wave                               # Init_Swing_TTZ_Enemy_Wave ($3E)
        self.y_vel = wave                                     # ... and it starts out going down at that speed
        self.swing_accel = 0x10
        self.swing_down = False
        self.x_vel = SPEED if self.status & 1 else -SPEED     # flipped: flies right
        self.code = self.fly
        self.fly()

    def fly(self):
        self.turn_timer -= 1
        if self.turn_timer < 0:                               # time to turn round
            self.turn_timer = self.turn_delay
            self.x_vel = s16(-self.x_vel)
            self.status ^= 1
            self.anim.play("body", restart=True)              # `move.b #1,next_anim(a0)`
        self.anim.step()
        self.frame = self.anim.frame
        if self.anim.advanced:                                # (AnimateSprite copies status -> render_flags)
            self.render_flags = (self.render_flags & ~3) | (self.status & 3)
        self.swing_up_and_down()
        self.move()
        self.check_onscreen()                                 # MarkObjGone


class TonBoWings(GameObject):
    """Obj_TonBo_Wings_Child / Obj_TonBo_Wings_Applied."""
    name = "TonBoWings"

    def __init__(self, world, parent, offset=WING_OFFSET):
        dx, dy = offset                                       # (the PoshBee uses the same wings, 6 pixels higher)
        GameObject.__init__(self, world, parent.x + dx, parent.y + dy)
        self.offset = offset
        self.parent = parent
        self.sheet = parent.sheet
        self.frame = "tonbo_2"
        self.priority = 0x280
        self.width = self.height = 0x18
        self.anim = ObjAnimator(world.assets.animations("objects/tonbo_anims"), "wings")
        self.code = self.follow                               # (the asm's first routine falls straight into this one)

    def follow(self):
        parent = self.parent
        flip = parent.render_flags & 1                        # Refresh_ChildPositionAdjusted: mirror the offsets with it
        dx, dy = self.offset
        self.x = parent.x + (-dx if flip else dx)
        self.y = parent.y + (-dy if parent.render_flags & 2 else dy)
        self.render_flags = (self.render_flags & ~3) | (parent.render_flags & 3)
        self.status = parent.status
        self.anim.step()
        self.frame = self.anim.frame
        if self.anim.advanced:
            self.render_flags = (self.render_flags & ~3) | (self.status & 3)
        if parent.status & 0x80:                              # Destroyed_PoshBee: the wings fly off
            self.status |= 0x80
            self.x_vel = 0x100 if self.render_flags & 1 else -0x100       # (Set_IndexedVelocity with d0 = 2 reads the table
            self.y_vel = 0x100                                            #  one word late: that is what the ROM does)
            self.code = self.tumble
            return
        if not parent.alive:                                  # the Tonbo went away: so do the wings, next frame
            self.code = self.delete
            return
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128:    # Sprite_CheckDelete
            self.code = self.delete

    def tumble(self):
        """Obj_FlickerMove: fall with gravity, flickering, until off the screen."""
        self.move_and_fall()
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128 or ((self.y - self.world.camera.y + 0x80) & 0xFFFF) > 0x200:
            self.code = self.delete                           # Go_Delete_Sprite_3: it is deleted when it next runs
            return
        self.visible = not self.visible                       # ObjDisplayFlickered: drawn every other frame
