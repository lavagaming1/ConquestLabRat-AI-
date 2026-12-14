"""The shield around Sonic (s2.asm: Obj_Lightning_Shield ~59643, Obj_Fire_Shield ~59828, Obj_Bubble_Shield ~85484).

A monitor gives the shield (game/powerups.py) and puts one of these objects into the shield's own object slot.  It
copies Sonic's position every frame and plays its animation.  What the shield DOES (the fire dash, the lightning
double jump, the bubble bounce) is in Sonic's code (game/sonic_air.py); this object only has to look right.

Per kind (the numbers are the asm's):

    kind        drawn         extra
    lightning   BEHIND Sonic  the double jump throws four sparks (the `Spark` object below)
    fire        in front      the dash plays its own animation, then the idle one again
    bubble      in front      slam / bounce animations

When Sonic loses the shield (a hit) this object turns into the Insta-Shield (the `InstaShield` class below) in the same slot,
the way the original does: `move.l #Obj_Insta_Shield,(a0)`.

A detail copied from the asm that looks like a bug: the FIRE shield copies Sonic's whole `status` byte, not only the
facing bit (the lightning and bubble shields mask it with `andi.b #1`), so while Sonic is in the air - status bit 1 -
the fire shield is drawn upside down.  `FIRE_COPIES_AIR_BIT = False` below gives it the lightning shield's behaviour.
"""
from engine.sprites import ObjAnimator
from game.objbase import GameObject

FIRE_COPIES_AIR_BIT = True
SHIELD_DRAW_SLOT = 128                # where the shield counts as being when something else has the same priority: behind it

PRIORITY = {"lightning": 0x200, "fire": 0x80, "bubble": 0x80}
INSTA_PRIORITY = 0x80                 # MacroSetDisplayOb 0,$80 in Obj_Insta_Shield
SPARK_VELOCITIES = ((-0x200, -0x200), (0x200, -0x200), (-0x200, 0x200), (0x200, 0x200))     # SparkVelocities


class Shield(GameObject):
    name = "Shield"

    def __init__(self, world, sonic, kind):
        GameObject.__init__(self, world, sonic.x, sonic.y)
        self.kind = kind
        self.sonic = sonic
        self.priority = PRIORITY[kind]
        self.draw_slot = SHIELD_DRAW_SLOT                 # (it is made when the monitor breaks, late: behind the others of its priority)
        self.width = self.height = 0x18
        self.sheet = world.assets.sheet("objects/shield_" + kind)
        self.anims = world.assets.animations("objects/shield_anims")
        self.anim = ObjAnimator(self.anims, kind + "_idle" if kind != "lightning" else "lightning")
        self.action = 0                           # what `move.b #1,(Sonic_Shield+anim).w` sets
        self.code = self.main

    def start_action(self, which=1):
        """Sonic used the shield's move (1) - or, for the bubble shield, bounced (2)."""
        if self.kind == "lightning":
            self.action = which                   # the main routine makes the sparks next time it runs
        elif self.kind == "fire":
            self.anim.play("fire_dash")
        else:
            self.anim.play("bubble_slam" if which == 1 else "bubble_bounce")

    def main(self):
        s = self.sonic
        if s.shield != self.kind or not s.alive:  # the shield was lost
            return self.turn_into_insta_shield()  # (Obj_Lightning_Shield_Destroy / JmpTo7_DeleteObject / the bubble shield's twin)
        self.x, self.y = s.x, s.y
        if self.kind == "fire" and FIRE_COPIES_AIR_BIT:
            self.status = s.status & 0xFF
        else:
            self.status = s.status & 1
        self.high_priority = s.high_priority
        if self.kind == "lightning" and self.action:
            self.spawn_sparks()
            self.action = 0
        self.anim.step()
        if self.anim.advanced:                    # AnimateSprite: a new picture takes over the object's flip bits
            self.render_flags = self.status & 3
        self.frame = self.anim.frame

    def turn_into_insta_shield(self):
        """`andi.b #$8E,status_secondary(a2)` / `move.l #Obj_Insta_Shield,(a0)`: this object is Sonic's shield object, so now it
        becomes the Insta-Shield.  It keeps its slot, and the new routine runs from the next frame on."""
        s = self.sonic
        if s.shield_obj is not self:                  # (another shield has taken the slot: nothing to turn into)
            return self.delete()
        new = InstaShield(self.world, s)
        s.shield_obj = new
        self.world.objects.replace(self, new)

    def spawn_sparks(self):
        """Obj_Lightning_Shield_Create_Spark: four sparks fly off diagonally."""
        for vx, vy in SPARK_VELOCITIES:
            self.world.objects.add(Spark(self.world, self.x, self.y, vx, vy, self.sheet, self.anims))


class InstaShield(GameObject):
    """Obj_Insta_Shield (s2.asm ~59908): what Sonic's shield slot holds while he has no shield.

    It is made when the level starts, and again whenever a shield is lost.  Most of the time it shows nothing.  Pressing a jump
    button in mid-air (Sonic_InstaShield in ObjSonic.asm) tells it to play its swish: `move.b #1,(Sonic_Shield+anim).w`.

    In THIS ROM that is all the insta-shield is: a picture.  The Sonic 3 version also sets `double_jump_flag` (which makes Sonic's
    hitbox bigger and hurts enemies), and plays a sound; both of those lines are missing or commented out in your source, so the
    move changes nothing about how Sonic plays - he can even press the button again and again (each press during a swish does
    nothing, after it ends it starts another).  The touch-response code for the big hitbox is still in the asm, but nothing ever
    switches it on, so it is not here.

    Copied from the asm:
      * while Sonic is invincible (the monitor) the object does not run at all: it stays where it was and keeps whatever picture it had;
      * when the swish reaches its last picture (7) it sets Sonic's `double_jump_flag` to 2 if that is not 0 ("attack over").
        (It can not be anything but 0 while a swish plays, so this never happens in Arid Valley; it is here because it is in the asm.)
    """
    name = "InstaShield"
    kind = "insta"

    def __init__(self, world, sonic):
        GameObject.__init__(self, world, sonic.x, sonic.y)
        self.sonic = sonic                                # parent(a0) = MainCharacter
        self.priority = INSTA_PRIORITY
        self.draw_slot = SHIELD_DRAW_SLOT
        self.width = self.height = 0x18
        self.sheet = world.assets.sheet("objects/shield_insta")
        self.anim = ObjAnimator(world.assets.animations("objects/shield_anims"), "insta_idle")    # (`move.w #1,anim(a0)`: the first
        self.code = self.init                                                                     #  AnimateSprite starts animation 0)

    def init(self):
        """Obj_Insta_Shield: set-up, then straight on with the main routine in the same frame."""
        self.high_priority = self.sonic.high_priority     # `btst #7,(Player_1+art_tile).w` / `bset #7,art_tile(a0)`
        self.anim.anim, self.anim.prev = "insta_idle", "insta_attack"     # move.w #1,anim(a0): anim 0, prev_anim 1 - so the first
        self.code = self.main                                             # AnimateSprite starts animation 0 (a press made before this runs is lost)
        self.main()

    def start_action(self, which=1):
        """Sonic pressed a jump button in mid-air: `move.b #1,(Sonic_Shield+anim).w`."""
        self.anim.play("insta_attack")

    def main(self):
        """Obj_Insta_Shield_Main"""
        s = self.sonic
        if s.invincible:                                  # `btst #Status_Invincible,status_secondary(a2)` / `bne.s locret_195A4`
            return
        self.x, self.y = s.x, s.y                         # inherit Sonic's position ...
        self.status = s.status & 1                        # ... and which way he faces (nothing else of `status`)
        self.high_priority = s.high_priority              # ... and the priority bit of his art_tile
        a = self.anim
        a.step()
        if a.advanced:                                    # AnimateSprite: a new picture takes the facing over into render_flags
            self.frame = a.frame
            self.render_flags = (self.render_flags & ~3) | (self.status & 3)
        if self.frame == "insta_7" and s.double_jump_flag:   # cmpi.b #7,mapping_frame(a0) / tst.b double_jump_flag(a2)
            s.double_jump_flag = 2                           # "mark attack as over"

    def debug_text(self):
        return "InstaShield %s %s (%04X,%04X)" % (self.anim.anim, self.frame, self.x & 0xFFFF, self.y & 0xFFFF)


class Spark(GameObject):
    """Obj_Lightning_Shield_Spark: flies in a small arc (gravity $18) and flickers for 20 frames."""
    name = "Spark"

    def __init__(self, world, x, y, x_vel, y_vel, sheet, anims):
        GameObject.__init__(self, world, x, y)
        self.sheet = sheet
        self.priority = 0x80
        self.width = self.height = 8
        self.x_vel, self.y_vel = x_vel, y_vel
        self.render_flags = 0
        self.anim = ObjAnimator(anims, "lightning_spark")
        self.code = self.main

    def main(self):
        self.move()                               # MoveSprite2: no gravity inside the move ...
        self.y_vel += 0x18                        # ... it is added afterwards
        self.anim.step()
        if self.anim.finished:                    # the $FC end code: "next routine" = delete
            return self.delete()
        self.frame = self.anim.frame
