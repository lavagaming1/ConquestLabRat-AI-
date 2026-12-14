"""Object 12 - the Flying Worm (Obj_FlayinWorm in s2.asm ~48397).  Arid Valley places 7 of them, all subtype 0 and facing left.

A purple head and three balls that trail behind it, each with a small flame underneath.  Four objects work together:

    FlyingWorm   the head.  Flies 255 frames one way, turns (the balls slide to the other side of it), flies 255 frames
                 back, snaps home, and so on.  It bobs up and down by following the first ball's wave.
    WormBall     three of them (`ObjFlyingWormBall`).  Each keeps an OFFSET from the head, and the offset's height follows
                 a sine wave with a different delay per ball, which makes the body ripple.
    WormFlames   an invisible helper (`LoadSubSpriteObj`) that only exists to draw the flames: the asm's "multi-sprite"
                 object.  The head copies the ball positions into it every frame.
    ThrownRing   the ring the head drops when it lands (Obj37_Main).

How it can be killed
  * Jump or roll into the HEAD: an ordinary badnik - explosion, animal, 100 points, and all the balls fly apart.
  * Jump or roll into a BALL: the balls count hits like a boss does (one hit).  That ball flies apart; the next ball to
    run sees the "everyone dies" flag, swaps the head for the broken head (it falls, lands, explodes and drops a ring),
    and itself flies apart a frame later.  The third ball keeps following the falling head until the head is gone.
  * Touching any of it without rolling hurts.

Things copied from the asm that look odd but are what the ROM does
  * the flames use the helper's position for the "main sprite": a flame is drawn at the spot where the worm was created
    (frame 4/5/6 like the others), for as long as that spot is near the screen;
  * `IncludeSyncedSubSprites` copies the ball positions BEFORE the balls move on a frame where they run after the head,
    so the flames are one frame behind the balls;
  * a ball that has been turned into debris is still in the touch list for one more frame (it was added to the list before
    it died), so Sonic can touch it once more.
"""
import config
from engine.m68k import s16, calc_sine
from game.objbase import GameObject
from game.objects import register
from game.objects import common
from game.objects.explosion import Explosion
from game.rings import LostRing

COLLISION = 0x0B                         # enemy, hit box size index $B (16 x 16)
TURN_TIME = 0x100                        # FlyingWormTimer
SPEED = 0x100
GLOBAL_ANGLE_STEP = 0x178                # the wave's angle goes back by this every frame (a full wave = 174 frames)

# FlyingWormParts_Data: what CreateChildComplexPositons4 gives each ball: (ObjTimer = which ball, child_dx)
BALLS = ((2, -0x10), (4, -0x26), (6, -0x34))
# the delay each ball's wave has, by its subtype (RunFlyingWormBall_2 / _3 / _4):  subi.w #$38D0 / #$30C0 / #$28B0
WAVE_DELAY = {2: 0x38D0, 4: 0x30C0, 6: 0x28B0}
# how far the ball slides when the head turns, by subtype (HeadStoppedRunNewSubtype)
SLIDE_SPEED = {2: 0x140, 4: 0x2A0, 6: 0x3C0}
SLIDE_TIME = 0x1C
BALL_FRAME = {2: "worm_3", 4: "worm_1", 6: "worm_2"}          # Balls_FramesSettings
FLIPPED_DX = {2: -0x14, 4: -0x24, 6: -0x34}                   # GetXisSettings: where the balls start for a flipped worm
FIRE_SCRIPT = (4, 5, 6, 0xFF)                                 # AnimateSmallFireThings
FIRE_EXTRA = {0: 2, 2: 4, 4: 5, 6: 0}                         # AdditionsIndex, by the ball's subtype


@register(0x12)
class FlyingWorm(GameObject):
    name = "FlyingWorm"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/flyingworm")
        self.frame = "worm_0"
        self.y_radius, self.x_radius = 7, 8
        self.render_flags |= 4                                # (bit 2: "positioned by the level", the asm's renderer wants it)
        self.status = self.render_flags                       # move.b render_flags(a0),status(a0): bit 0 never changes again
        self.priority = 0x200
        self.width = 8
        self.collision_flags = COLLISION
        self.start_x, self.start_y = x, y                     # $38 / $3C: where it goes back to after every round trip
        self.timer = TURN_TIME                                # FlyingWormTimer ($36)
        self.angle_word = 0                                   # FlyingWormGlobalAngle ($30)
        self.signal = 0                                       # objoff_34: 1 = just turned, 2 = turned back
        self.death = 0                                        # SetEveryoneDeath ($35)
        self.helper = None                                    # parent3: the flame helper
        self.balls = []                                       # ChildAddr1..3
        self.fire_wait = 0                                    # anim_frame_timer+1: counts down the flame animation
        self.fire_index = 0                                   # anim_frame
        self.fire_frame = 0                                   # anim_frame_timer: the flame picture (4, 5 or 6)
        self.cleared = False                                  # the asm wipes a deleted object: its code and status read 0
        self.code = self.init

    # ---- creation ----------------------------------------------------------------------------------
    def init(self):
        """Obj_FlayinWorm.  (The first frame only sets up: the head starts to move on the next one.)"""
        w = self.world
        w.set_sfx_slot(0xA5, "missile_throw")                 # move.l #sfx_ThrownMisstle,SndDriverSndA5.w
        self.x_vel = -SPEED
        self.helper = WormFlames(w, self)                     # LoadSubSpriteObj (before the balls: it gets the lower slot)
        w.objects.add(self.helper)
        if self.status & 1:
            self.x_vel = -self.x_vel
        for which, dx in BALLS:                               # CreateChildComplexPositons4
            ball = WormBall(w, self, which, dx)
            w.objects.add(ball)
            self.balls.append(ball)
        self.code = self.patrol

    def delete(self):
        self.cleared = True
        GameObject.delete(self)

    # ---- flying ------------------------------------------------------------------------------------
    def patrol(self):
        """MoveMZWormHead: fly one way; when the timer runs out, turn."""
        self.timer = (self.timer - 1) & 0xFFFF
        if self.timer:
            return self.wave()
        self.x_vel = 0
        self.render_flags ^= 1                                # the picture turns round
        self.signal = 1                                       # tells the balls to slide to the other side
        self.timer = TURN_TIME
        self.code = self.patrol_back
        self.patrol_back()                                    # (the asm falls straight into the next routine)

    def patrol_back(self):
        """.FlyingWormHeadLeftTime: fly the other way; when the timer runs out, snap home and start again."""
        self.x_vel = -SPEED if self.status & 1 else SPEED
        self.timer = (self.timer - 1) & 0xFFFF
        if self.timer:
            return self.wave()
        self.x_vel = SPEED if self.status & 1 else -SPEED
        self.render_flags ^= 1
        self.timer = TURN_TIME
        self.signal = 2
        self.frame = "worm_0"
        self.x = self.start_x
        self.y = self.start_y
        self.code = self.patrol
        self.wave()

    def wave(self):
        """.ClacFlyingWormSine: the head's height is the OPPOSITE of the first ball's wave."""
        self.y_vel = s16(-self.balls[0].y_vel)
        self.move()
        self.angle_word = (self.angle_word - GLOBAL_ANGLE_STEP) & 0xFFFF
        self.update_flames()                                  # IncludeSyncedSubSprites
        self.mark_gone()                                      # MarkObjGone_IncludeChild

    def update_flames(self):
        """IncludeSyncedSubSprites: animate the flame (4, 5, 6, 6 - a new picture every 3 frames) and copy the ball
        positions into the helper."""
        self.fire_wait = (self.fire_wait - 1) & 0xFF          # AnimateSubSprite with d4 = 2
        if self.fire_wait & 0x80:
            self.fire_wait = 2
            value = FIRE_SCRIPT[self.fire_index]
            if value >= 0xF0:
                if value == 0xFF:
                    self.fire_index = 0
            else:
                self.fire_frame = value
                self.fire_index += 1
        helper = self.helper
        if helper is None or not helper.alive:
            return
        frame = "worm_%d" % self.fire_frame
        helper.main_frame = frame                             # the helper's own picture, drawn where the worm was made
        helper.flames = [(b.x, (b.y + 0xA + FIRE_EXTRA.get(b.subtype, 0)) & 0xFFFF, frame) for b in self.balls]

    def mark_gone(self):
        """MarkObjGone_IncludeChild: too far from Sonic -> the balls and the helper are deleted too."""
        if abs(s16(self.x - self.world.sonic.x)) < 0x128:
            return
        for ball in self.balls:
            if ball.alive:
                ball.code = ball.delete                       # move.l #DeleteObject,(a1)
        if self.helper is not None and self.helper.alive:
            self.helper.code = self.helper.delete
        self.unload()

    # ---- after a ball was hit ----------------------------------------------------------------------
    def break_head(self):
        """What the first ball to notice the flag does to the head (CheckChildCollsions): the broken head, the flames
        gone, and from now on it is thrown into the air and falls."""
        self.sheet = self.world.assets.sheet("objects/flyingworm_broken")
        self.frame = "brokenworm"                             # Head_Tiles_Sets: Map_FlyingWormBroken, art tile $3B4
        if self.helper is not None and self.helper.alive:
            self.helper.code = self.helper.delete             # DeleteObject3
        self.death = 0
        self.code = self.thrown

    def thrown(self):
        """ParentHeadThrown_Flicker_RingOnGround: fall (still drifting sideways) until the floor, then explode and
        drop a ring."""
        self.collision_flags = 0                              # (it is not added to the touch list any more)
        self.move_and_fall()
        d, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        if d >= 0:
            return
        self.y += d
        self.y_vel = 0
        self.world.objects.add(Explosion(self.world, self.x, self.y, 0, animal=False))     # Obj27, routine 2: no animal
        self.code = self.thrown_ring
        self.thrown_ring()

    def thrown_ring(self):
        """Thrown_Ring: make the ring (an Obj37_Main), start the ring timer, and go."""
        w = self.world
        w.objects.add(ThrownRing(w, self.x, self.y))
        w.rings.spill_counter = 255                           # move.b #-1,(Ring_spill_anim_counter).w
        self.code = self.delete


# ----------------------------------------------------------------------------------------------------
class WormBall(GameObject):
    """ObjFlyingWormBall.  `which` is ObjTimer in the data: 2, 4 or 6 = first, second, third ball."""
    name = "WormBall"

    def __init__(self, world, head, which, dx):
        GameObject.__init__(self, world, head.x, head.y)
        self.head = head                                      # parent3
        self.sheet = head.sheet
        self.which = which
        self.dx_l = (dx & 0xFFFF) << 16                       # child_dx (a long: the low word is the sub-pixel part)
        self.ty_l = 0                                         # ChildTrackedY: how far BELOW... (head.y - ty = ball.y)
        self.saved_ty = 0                                     # SavedYTrackForFlyingWorm ($40)
        self.secondary = 0                                    # secondary_subtype
        self.angle_word = 0                                   # angle ($26): the high byte is the wave angle
        self.sliding = False                                  # objoff_35
        self.slide_timer = 0                                  # anim_frame_timer, a word
        self.visible = False                                  # not in the draw list until Init_BallObject has run
        self.routine = 0
        self.code = self.run

    # ---- the main routine ----------------------------------------------------------------------------
    def run(self):
        if self.routine == 0:
            self.setup()                                      # Init_BallObject (falls into the routine below)
        self.swing()                                          # SwingitLikeAboss
        self.check_hit()                                      # (Add_SpriteToCollisionResponseList happens by itself)

    def setup(self):
        """Init_BallObject"""
        head = self.head
        self.priority = 0x200
        self.width = 8
        self.collision_flags = COLLISION
        self.visible = True
        self.secondary = self.which & 0xFF
        self.status = head.status                             # XToFrameNoFliiping
        if self.status & 1:                                   # a worm that starts out flipped has its balls on the other side
            self.dx_l = (FLIPPED_DX[self.secondary] & 0xFFFF) << 16 | (self.dx_l & 0xFFFF)
        self.subtype = 0
        self.frame = BALL_FRAME[self.secondary]
        self.saved_ty = (self.ty_l >> 16) & 0xFFFF
        self.boss_hitcount = 1                                # "set number of hits to 1": it counts hits like a boss
        self.routine = 2

    def swing(self):
        k = self.subtype
        if k == 0:                                            # CheckSpwn_index: the first frame only learns which ball it is
            self.subtype = self.secondary
        elif k in WAVE_DELAY:                                 # RunFlyingWormBall_2 / _3 / _4
            self.start_slide()                                # bsr.s HeadStoppedRunNewSubtype
            sin, _ = calc_sine((self.angle_word >> 8) & 0xFF)
            self.y_vel = sin >> 2
            self.angle_word = (self.head.angle_word - WAVE_DELAY[k]) & 0xFFFF
        self.follow_head()                                    # ChildGetSavedFromParentDistance (with d4 = 1)
        head = self.head                                      # the end of SwingitLikeAboss: never sit above the head
        head_y = 0 if head.cleared else head.y
        d1 = s16(self.y - head_y)
        if d1 < 0:
            self.y = head_y
            self.y = self.y + d1 + 1

    # ---- sliding to the other side when the head turns -------------------------------------------------
    def start_slide(self):
        """HeadStoppedRunNewSubtype"""
        if self.sliding:                                      # Balls_FlippingTime
            return self.slide_step()
        head = self.head
        if not head.signal:
            return
        speed = SLIDE_SPEED.get(self.subtype, 0x3C0)
        self.x_vel = -speed if head.signal == 2 else speed
        self.sliding = True
        self.slide_timer = SLIDE_TIME

    def slide_step(self):
        self.slide_timer = (self.slide_timer - 1) & 0xFFFF
        if self.slide_timer:
            return
        head = self.head
        self.x_vel = 0
        head.signal = 0                                       # clr.b objoff_34(a1)
        self.sliding = False
        d0 = (self.ty_l >> 16) & 0xFFFF                       # if the wave left it displaced, bring it back
        d1 = self.saved_ty
        if d0 == d1:
            return
        snap = d0 < d1                                        # blo: instantly
        if not snap:
            half = s16(d0 - d1) >> 1                          # sub.w d1,d0 / asr.w d0
            if half == 0:
                snap = True
            else:
                self.ty_l = (((d0 - half) & 0xFFFF) << 16) | (self.ty_l & 0xFFFF)
        if snap:
            self.ty_l = (d1 << 16) | (self.ty_l & 0xFFFF)
            self.y = 0 if head.cleared else head.y

    # ---- staying at the right place relative to the head ------------------------------------------------
    def follow_head(self):
        """ChildGetSavedFromParentDistance: move the offset (ChildObjectMove), then put the ball there.  If the head
        has gone or was destroyed, the ball falls apart instead."""
        self.dx_l = (self.dx_l + (s16(self.x_vel) << 8)) & 0xFFFFFFFF
        self.ty_l = (self.ty_l + (s16(self.y_vel) << 8)) & 0xFFFFFFFF
        head = self.head
        if head.cleared:                                      # tst.l (a1) / beq.s MainObjectDead
            return self.die(None)
        if head.status & 0x80:                                # btst #7,status(a1)
            return self.die(head)
        self.status = head.status
        dx = s16(self.dx_l >> 16)
        ty = s16(self.ty_l >> 16)
        self.x = head.x + dx if self.status & 1 else head.x - dx
        self.y = head.y - ty

    def die(self, via):
        """MainObjectDead (d4 = 1): delete the head's flame helper (if the head still exists), then Destroyed_PoshBee."""
        if via is not None and not via.cleared and via.helper is not None and via.helper.alive:
            via.helper.code = via.helper.delete
        common.become_debris(self)

    def death_no_check(self):
        """MainObjectDeathNoCheck: (a1 is garbage here - the ROM writes to its own code area, which does nothing)."""
        self.die(None)

    def flicker_move(self):
        self.collision_flags = 0                              # it was in the touch list one last time; no more
        common.flicker_move(self)

    # ---- being hit ----------------------------------------------------------------------------------------
    def check_hit(self):
        """CheckChildCollsions"""
        head = self.head
        if self.boss_hitcount == 0:                           # Sonic hit this ball (Touch_Enemy counted it down)
            head.death = 1                                    # tells the other balls
            self.world.play_sfx_slot(0xA5)
            return self.die(head)
        if head.death and not head.cleared:                   # somebody else was hit: break the head, fall apart
            head.break_head()
            self.code = self.death_no_check


# ----------------------------------------------------------------------------------------------------
class WormFlames(GameObject):
    """The helper that draws the flames (LoadSubSpriteObj).  It never moves: it stays where the worm was created."""
    name = "WormFlames"

    def __init__(self, world, head):
        GameObject.__init__(self, world, head.x, head.y)
        self.sheet = head.sheet
        self.render_flags = 0x44                              # %01000100: sub-sprites, positioned by the level
        self.priority = 0                                     # MacroSetDisplayOb $8, $0: in front of everything
        self.width = self.height = 0x30
        self.main_frame = None                                # mapping_frame: drawn at the helper's own position
        self.flames = []                                      # the sub-sprites: (x, y, frame)
        self.visible = False
        self.code = self.init

    def init(self):
        self.visible = True                                   # (MacroSetDisplayOb)
        self.code = self.idle

    def idle(self):
        pass

    def on_screen(self, cam):
        """loc_1AEA2: the whole multi-sprite object is skipped when its own position (not the flames') is more than
        $30 pixels outside the picture."""
        dx = self.x - cam.x
        if dx + 0x30 < 0 or dx - 0x30 >= cam.screen_w:
            return False
        return ((self.y - cam.y + 0x30) & 0x7FF) < cam.screen_h + 0x60

    def draw(self, surface, cam_x, cam_y):
        if not self.visible or self.sheet is None:
            return
        cam = self.world.camera
        if not self.on_screen(cam):
            return
        if self.main_frame and config.WORM_SPAWN_FLAME:
            self.sheet.draw(surface, self.main_frame, self.x - cam_x, self.y - cam_y, False, False)
        for x, y, frame in self.flames:
            self.sheet.draw(surface, frame, x - cam_x, y - cam_y, False, False)


# ----------------------------------------------------------------------------------------------------
class ThrownRing(LostRing):
    """The ring a worm drops (Thrown_Ring makes an Obj37_Main).  A scattered ring like the ones Sonic loses, but it
    starts without speed, and the old Obj37 rules apply: it checks the floor every 8th frame, and vanishes when the ring
    timer (Ring_spill_anim_counter) runs out or it falls below the level."""
    name = "ThrownRing"

    def __init__(self, world, x, y):
        LostRing.__init__(self, world, x, y, 0, 0)
        self.wait = 0                                         # (it runs on the frame it is made, if its slot is later)

    def update(self):
        self.code()

    def action(self):
        """Obj37_Main"""
        w = self.world
        self.frame = "ring_%d" % w.rings.spill_frame
        self.move()
        self.y_vel = s16(self.y_vel + 0x18)
        # `(Vint_runcount + d7) & 7`: d7 counts the object slots that are left in the loop - about 69 - our slot number
        if self.y_vel >= 0 and ((w.frame + 69 - self.slot) & 7) == 0 and w.is_on_screen(self):
            d1 = w.collision.ring_floor(self.x, self.y, 0x10)
            if d1 < 0:                                        # hit the ground: bounce with a bit less speed
                self.y += d1
                self.y_vel = s16(-(self.y_vel - (self.y_vel >> 2)))
        if self.routine:                                      # Sonic touched it
            return self.collect()
        if w.rings.spill_counter == 0:
            return self.delete()
        if self.y > w.camera.max_y + 0xE0:
            return self.delete()
