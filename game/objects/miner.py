"""Object 13 - the Angry Miner (ObjAVZAngryMiner in s2.asm ~34150).  Arid Valley places 10 of them.

What it does
------------
    1. It drops from where it was placed until it touches the floor (`fall`), makes its wheel and a noise, and turns
       to face Sonic's side.
    2. It rolls along the ground at 2 pixels a frame and turns round whenever the floor ahead is a wall or a ledge
       (`walk` / `pattern`).  It follows slopes and steps: the floor may be 8 pixels higher or 11 lower than its feet.
    3. As soon as Sonic is closer than $60 pixels sideways it STOPS for good (`throw`) and throws a stick of dynamite
       every 64 frames, always turned towards Sonic.  The stick flies in an arc aimed at where Sonic stood when it was
       thrown and blows up when it lands (or when Sonic hits it first).
    4. The 8th time it wants to throw, it blows itself up instead.  So Sonic has to deal with 7 sticks at most.
    5. One hit kills it.  Jump on it, roll into it ... it needs no score and gives no animal: its body, a copy of its
       body and its wheel just fly off as three small puffs (the same puff the fire shield leaves).

Compared with the asm
---------------------
* The asm uses one SST for everything; here the miner, its wheel (`MinerWheel`), the thrown stick (`Dynamite`) and the
  puffs (`Puff`) are separate small classes.
* The subtype does nothing in this version of the code (a comment in the asm talks about a second, blue miner, but
  nothing reads the subtype), so all ten are the yellow-hat one.
* The asm adds the miner to the collision list only on frames that get as far as `Add_SpriteToCollisionResponseList`
  (not on the frame it turns round).  `collision_flags` is set and cleared the same way here.
* After the 8th throw the asm's code keeps running on the miner's slot for the rest of that frame, which messes with the
  explosion art in VRAM ("garbled sprite").  There is no VRAM here, so that is left out.

Switches (module level): `DYNAMITE_FREES_AN_ANIMAL`.
"""
from engine.m68k import s16
from engine.sprites import ObjAnimator
from game.objbase import GameObject
from game.objects import register

WALK_SPEED = 0x200
DETECT_DISTANCE = 0x60                # |dx| below this and the miner stops to throw
THROW_DELAY = 0x3F                    # frames between two throws (minus one)
THROW_COUNT_STEP = 0x10               # objoff_2B counts up by $10 per throw; when bit 7 turns on it blows up
COLLISION = 0x0B                      # enemy, hit box size index $B

# The thrown stick is turned into Obj27 when it lands - and Obj27 lets an animal out and floats a "100" up (the score is
# NOT added: that comes from Touch_EnemyNormal).  That is a side effect of the hack reusing Obj27 as its explosion, but it
# is what the ROM does, so it is on by default.  Set it to False for a plain puff of smoke.
DYNAMITE_FREES_AN_ANIMAL = True


@register(0x13)
class Miner(GameObject):
    name = "Miner"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/miner")
        self.frame = "miner_0"
        self.priority = 0x100
        self.width = self.height = 0x14                       # ObjDat_AvzMiners: dc.w $1414
        self.y_radius = 0x18
        self.boss_hitcount = 1                                # "act like a boss": one hit and it is gone
        self.anim = ObjAnimator(world.assets.animations("objects/miner_anims"), "walk")
        self.timer = 0                                        # ObjTimer
        self.throws = 0                                       # objoff_2B
        self.wheel = None                                     # ChildAddr1
        self.code = self.fall

    # ---- 1. falling to the floor -----------------------------------------------------------------------------------
    def fall(self):
        self.move_and_fall()                                  # ObjectMoveAndFall
        d, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        if d >= 0:                                            # still in the air
            return
        self.y += d
        self.y_vel = 0
        self.code = self.walk
        self.wheel = MinerWheel(self.world, self)
        self.world.objects.add(self.wheel)                    # Create_New_Sprite: the lowest free slot
        self.x_vel = -WALK_SPEED
        self.world.set_sfx_slot(0xA2, "mecha_transform")      # move.l #sfx_MechaTransform,SndDriverSndA2.w   (it only points the slot)
        if s16(self.x - self.world.sonic.x) >= 0:             # Sonic is on its left (or level with it): go and get him
            return self.walk()
        self.x_vel = WALK_SPEED                               # he is on the right: turn round (the asm TOGGLES the flag)
        self.status ^= 1

    # ---- 2. walking up and down (ObjAVZAngryMinerAction) -------------------------------------------------------------
    def walk(self):
        self.detect_sonic()
        self.pattern()

    def detect_sonic(self):
        """MinersDetectSonic: Sonic within $60 pixels sideways -> stop and start throwing."""
        if abs(s16(self.x - self.world.sonic.x)) < DETECT_DISTANCE:
            self.x_vel = 0
            self.timer = THROW_DELAY
            self.code = self.throw

    def pattern(self):
        """ObjAVZMinerRegularPattren: runs every frame, walking or throwing."""
        self.collision_flags = 0                              # (the collision list is rebuilt every frame)
        if self.boss_hitcount == 0:                           # Sonic hit it last frame
            return self.hit()
        self.move()                                           # MoveSprite2
        d, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        if d < -8 or d >= 0x0C:                               # a wall or a ledge ahead
            return self.turn_around()
        self.y += d                                           # follow the floor
        self.anim.step()
        self.frame = self.anim.frame
        if self.anim.advanced:                                # (Animate_Sprite copies status -> render_flags)
            self.render_flags = (self.render_flags & ~3) | (self.status & 3)
        if self.too_far():
            return self.go_away()
        self.collision_flags = COLLISION                      # Add_SpriteToCollisionResponseList

    def turn_around(self):
        """.TurnAround - it has already moved this frame, and it is not touchable on this frame."""
        self.status |= 1
        self.render_flags |= 1
        if self.x_vel < 0:                                    # was going left: now right
            self.x_vel = WALK_SPEED
            return
        self.status &= ~1
        self.render_flags &= ~1
        self.x_vel = -WALK_SPEED

    def too_far(self):
        """MarkOGoneCustomWithY: gone when Sonic is $128 pixels to the left of it, $1D8 to the right (!), or
        $E0 above / below.  (The two sides are not the same in the asm.)"""
        sonic = self.world.sonic
        dx = s16(self.x - sonic.x)
        if not -0x1D8 <= dx <= 0x127:
            return True
        return abs(s16(self.y - sonic.y)) >= 0xE0

    def go_away(self):
        """.DeleteMinerEntierly: the wheel is told to delete itself, the miner leaves and will come back at the place
        it was put in Objects.bin (DeleteStateWithRespawn does not store the new position)."""
        if self.wheel is not None:
            self.wheel.code = self.wheel.delete
        self.unload(remember_position=False)

    # ---- 3. throwing dynamite (MinerThrowObjectsAtSonic) -----------------------------------------------------------
    def throw(self):
        self.timer -= 1
        if self.timer < 0:
            self.timer = THROW_DELAY
            self.world.play_sfx("giant_ring")
            self.world.play_sfx_slot(0xA2)                    # PlaySfxSpecial sfx_A2: whatever slot $A2 points at
            # the stick starts 8 pixels in front of the miner, 4 below its middle
            x = self.x + (8 if self.render_flags & 1 else -8)
            y = self.y + 4
            self.throws = (self.throws + THROW_COUNT_STEP) & 0xFF
            if self.throws & 0x80:                            # the 8th: the stick turns into a puff and so does the miner
                stick = Puff(self.world, x, y, 0x200, -0x200)
                self.world.objects.add(stick, after=self)
                return self.blow_up(stick)
            self.world.objects.add(Dynamite(self.world, x, y), after=self)
        self.face_sonic()
        self.pattern()

    def face_sonic(self):
        """ObjectAlignToPlayer: face Sonic (the art looks left; mirrored it looks right)."""
        if s16(self.x - self.world.sonic.x) < 0:              # Sonic is on the right
            self.render_flags |= 1
            self.status |= 1
        else:
            self.render_flags &= ~1
            self.status &= ~1

    # ---- 4. dying ---------------------------------------------------------------------------------------------------
    def hit(self):
        """.SelfDestructFromHit: a copy of the miner's position is made first, then everything blows up."""
        clone = Puff(self.world, self.x, self.y, 0x200, -0x200)
        self.world.objects.add(clone, after=self)
        self.blow_up(clone)

    def blow_up(self, clone):
        """.SelfDestruct: the miner becomes a puff that flies up and to the left, `clone` (already a puff) flies up
        and to the right and the wheel shoots straight up."""
        world = self.world
        puff = Puff(world, self.x, self.y, -0x200, -0x200)
        world.objects.replace(self, puff)
        puff.update()                                         # `jsr Obj_FireShield_Dissipate`: its first frame runs at once
        wheel = self.wheel
        if wheel is not None and wheel.alive:
            world.objects.replace(wheel, Puff(world, wheel.x, wheel.y, 0, -0x500))
        world.play_sfx("ss_goal")


class MinerWheel(GameObject):
    """InitMinerWheelFollow / MinerWheelAnimate: sits under the miner and spins while it moves."""
    name = "MinerWheel"

    def __init__(self, world, miner):
        GameObject.__init__(self, world, miner.x, miner.y + 0x18)
        self.miner = miner
        self.sheet = miner.sheet
        self.frame = "miner_5"
        self.priority = 0x100
        self.width = self.height = 0x14
        self.anim = ObjAnimator(world.assets.animations("objects/miner_anims"), "wheel")
        self.code = self.follow                               # (the asm's init falls straight into this)

    def follow(self):
        miner = self.miner
        if not miner.alive:
            return self.delete()
        self.render_flags = miner.render_flags
        self.status = miner.status
        self.x = miner.x + (-4 if self.render_flags & 1 else 4)
        self.y = miner.y + 0x18
        if miner.x_vel == 0:                                  # standing still: the wheel stops with the odd picture
            self.frame = "miner_5"
            return
        self.anim.step()
        self.frame = self.anim.frame
        if self.anim.advanced:
            self.render_flags = (self.render_flags & ~3) | (self.status & 3)


class Dynamite(GameObject):
    """InitDynamyteObj / ThrownDynmiteMove: a stick of dynamite in a lazy arc towards Sonic."""
    name = "Dynamite"

    def __init__(self, world, x, y):
        GameObject.__init__(self, world, x, y)
        self.sheet = world.assets.sheet("objects/miner")
        self.frame = "miner_27"
        self.priority = 0x80
        self.y_radius = 0                                     # (a fresh SST: the floor test uses its centre)
        self.anim = ObjAnimator(world.assets.animations("objects/miner_anims"), "dynamite")
        self.code = self.init

    def init(self):
        """The speed is 4 times the distance to Sonic (in 1/256 pixels), so it ends up a bit beyond him."""
        dx = s16(self.x - self.world.sonic.x)
        self.x_vel = s16(-s16(dx * 4))
        self.y_vel = -0x100
        self.code = self.fly
        self.fly()                                            # (no rts in the asm: it flies on this very frame)

    def fly(self):
        self.anim.step()
        self.frame = self.anim.frame
        self.collision_flags = COLLISION                      # Add_SpriteToCollisionResponseList
        self.move()                                           # ObjectMove ...
        self.y_vel = s16(self.y_vel + 8)                      # ... and gravity afterwards
        if abs(s16(self.x_vel)) >= 0x2E0:                     # absurdly fast: blow up at once
            return self.explode()
        d, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        if d >= 0:                                            # still flying
            return
        self.y += d
        self.explode()

    def explode(self):
        """`move.l #Obj27,(a0)`: from the next frame on it is an explosion."""
        from game.objects.explosion import Explosion
        self.collision_flags = 0
        boom = Explosion(self.world, self.x, self.y, 0, animal=DYNAMITE_FREES_AN_ANIMAL)
        self.world.objects.replace(self, boom)


class Puff(GameObject):
    """Obj_FireShield_Dissipate (s2.asm ~30093) the way the miner uses it: one explosion picture after another (4 frames
    each), thrown up and falling with gravity.  Gone after the fifth picture."""
    name = "Puff"

    def __init__(self, world, x, y, x_vel, y_vel):
        GameObject.__init__(self, world, x, y)
        self.x_vel, self.y_vel = x_vel, y_vel
        self.sheet = world.assets.sheet("objects/explosion")
        self.frame = "boom_0"
        self.priority = 0x280
        self.width = self.height = 0x0C
        self.picture = 0                                      # mapping_frame
        self.timer = 3                                        # anim_frame_timer
        self.code = self.start

    def start(self):
        self.timer = 3
        self.code = self.fly
        self.fly()

    def fly(self):
        self.move_and_fall()
        self.timer -= 1
        if self.timer < 0:
            self.timer = 3
            self.picture += 1
            if self.picture == 5:
                return self.delete()
            self.frame = "boom_%d" % self.picture
