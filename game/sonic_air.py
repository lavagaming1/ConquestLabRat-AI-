"""Sonic in the air: jumping, falling, and landing.

`Obj01_MdAir` / `Obj01_MdJump` (they are identical in the asm) plus Sonic_JumpHeight, Sonic_ChgJumpDir,
Sonic_JumpAngle, Sonic_DoLevelCollision and Player_TouchFloor.
"""
from engine.m68k import calc_angle, calc_sine, s8, s16
from engine.collision import ST_AIR, ST_ROLL, ST_PUSH, ST_ROLLJUMP, ST_UNDERWATER
from game import input as pad


class AirMixin:

    # ------------------------------------------------------------------------------------------
    # Obj01_MdAir / Obj01_MdJump
    # ------------------------------------------------------------------------------------------
    def mode_air(self):
        self.jump_height()
        self.chg_jump_dir()
        self.level_bound()
        self.move_and_fall()                              # gravity ($38) first, then move - ObjectMoveAndFall
        if self.status & ST_UNDERWATER:
            self.y_vel = s16(self.y_vel - 0x28)           # water makes gravity weaker
        self.jump_angle()
        self.do_level_collision()

    # ------------------------------------------------------------------------------------------
    # Sonic_JumpHeight: let go of the button early = a shorter jump
    # ------------------------------------------------------------------------------------------
    def jump_height(self):
        if self.jumping:
            limit = -0x200 if self.status & ST_UNDERWATER else -0x400
            if limit <= self.y_vel:                       # already slower than that
                return self._air_button_moves()
            if not self.held & 0x70:                      # no A/B/C held: cut the jump short
                self.y_vel = limit
            return
        # Sonic_UpVelCap: never faster upwards than -$FC0 (unless charging a spin dash)
        if not self.spindash_flag and self.y_vel < -0xFC0:
            self.y_vel = -0xFC0

    def _air_button_moves(self):
        """Sonic_InstaAndShieldMoves (ObjSonic.asm ~1517): once per jump, at the top of it, a button press does
        whatever the shield allows.  Super / Hyper Sonic are not part of Arid Valley.

            fire shield       dash forward at $800 and hang in the air (y speed 0); the camera lags behind
            lightning shield  a second jump: y speed -$580 (and the jump can not be cut short again)
            bubble shield     stop dead and slam down at $800; the landing bounces (BubbleShield_Bounce)
            no shield         the insta-shield swish (Sonic_InstaShield) - a picture only in this hack, see InstaShield
        """
        if self.double_jump_flag:
            return
        if not self.pressed & 0x70:
            return
        self.status &= ~ST_ROLLJUMP
        if self.invincible:                               # "first, does Sonic have invincibility? if yes: nothing"
            return
        kind = self.shield
        if kind is None:
            # Sonic_InstaShield: `move.b #1,(Sonic_Shield+anim).w` and nothing else.  (The Sonic 3 move also sets double_jump_flag
            # and plays a sound; in your source the flag line is gone and the sound is commented out - so no flag, no sound,
            # and the button can be pressed again later in the same jump.)
            if self.shield_obj is not None:
                self.shield_obj.start_action()
            return
        if self.shield_obj is not None:
            self.shield_obj.start_action()                # move.b #1,(Sonic_Shield+anim).w
        self.double_jump_flag = 1
        if kind == "fire":
            v = -0x800 if self.status & 1 else 0x800
            self.x_vel = self.inertia = v
            self.y_vel = 0
            self.world.camera.h_delay = 0x2000            # 32 frames of camera lag ...
            self.reset_position_history()                 # ... measured from now
            self.world.play_sfx("fire_dash")
        elif kind == "lightning":
            self.y_vel = -0x580
            self.jumping = 0
            self.world.play_sfx("lightning_jump")
        elif kind == "bubble":
            self.x_vel = self.inertia = 0
            self.y_vel = 0x800
            self.world.play_sfx("bubble_slam")

    def bubble_bounce(self):
        """BubbleShield_Bounce: landing after the slam throws Sonic back up, along the slope's normal."""
        d2 = 0x400 if self.status & ST_UNDERWATER else 0x780
        sin, cos = calc_sine((self.angle - 0x40) & 0xFF)
        self.x_vel = s16(self.x_vel + ((cos * d2) >> 8))
        self.y_vel = s16(self.y_vel + ((sin * d2) >> 8))
        self.status |= ST_AIR
        self.status &= ~ST_PUSH
        self.jumping = 1
        self.stick_to_convex = 0
        self.y_radius, self.x_radius = 0xE, 7             # curled up again
        self.set_anim("roll")
        self.status |= ST_ROLL
        self.y = self.y - s8(self.y_radius - self.default_y_radius)   # (+5: the ball is smaller, the feet stay put)
        if self.shield_obj is not None:
            self.shield_obj.start_action(2)               # the squash-and-stretch frames
        self.world.play_sfx("bubble_bounce")

    # ------------------------------------------------------------------------------------------
    # Sonic_ChgJumpDir: steering in the air
    # ------------------------------------------------------------------------------------------
    def chg_jump_dir(self):
        d6 = self.top_speed
        d5 = self.acceleration * 2                        # air acceleration is double
        if not self.status & ST_ROLLJUMP:                 # (a rolling jump has no air control)
            d0 = self.x_vel
            if self.held & pad.LEFT:
                self.status |= 0x01
                d0 -= d5
                d1 = -d6
                if d0 <= d1:                              # over the limit: only ever cap, never add
                    d0 += d5
                    if d0 > d1:
                        d0 = d1
            if self.held & pad.RIGHT:
                self.status &= ~0x01
                d0 += d5
                if d0 >= d6:
                    d0 -= d5
                    if d0 < d6:
                        d0 = d6
            self.x_vel = s16(d0)
        self._bias_towards_normal()                       # Obj01_Jump_ResetScr
        # Sonic_JumpPeakDecelerate: near the top of a jump the horizontal speed bleeds off (x_vel -= x_vel/32)
        if not (-0x400 <= self.y_vel < 0):
            return
        d1 = self.x_vel >> 5
        if d1 != 0:
            self.x_vel = s16(self.x_vel - d1)

    # ------------------------------------------------------------------------------------------
    # Sonic_JumpAngle / Sonic_JumpFlip: the ground angle eases back to 0 in the air
    # ------------------------------------------------------------------------------------------
    def jump_angle(self):
        d0 = self.angle
        if d0:
            if d0 & 0x80:                                 # "negative" angle: count up to 0 (=$100)
                d0 += 2
                if d0 > 0xFF:
                    d0 = 0
            else:
                d0 = max(d0 - 2, 0)
            self.angle = d0
        self._jump_flip()

    def _jump_flip(self):
        d0 = self.flip_angle
        if d0 == 0:
            return
        if self.inertia < 0 and not self.flip_turned:     # Sonic_JumpLeftFlip
            d0 -= self.flip_speed
            if d0 >= 0:
                self.flip_angle = d0
                return
            d0 &= 0xFF
        else:                                             # Sonic_JumpRightFlip
            d0 += self.flip_speed
            if d0 <= 0xFF:
                self.flip_angle = d0
                return
            d0 &= 0xFF
        self.flips_remaining -= 1                         # a full turn is done
        if self.flips_remaining < 0:
            self.flips_remaining = 0
            d0 = 0
        self.flip_angle = d0

    # ------------------------------------------------------------------------------------------
    # Sonic_DoLevelCollision: walls, ceiling and floor while moving through the air
    # ------------------------------------------------------------------------------------------
    def do_level_collision(self):
        """Which probes to use depends on which way Sonic is moving (the direction of his velocity)."""
        q = (calc_angle(self.x_vel, self.y_vel) - 0x20) & 0xC0
        coll = self.world.collision
        if q == 0x40:                                     # moving left
            self._hit_left_wall(coll)
        elif q == 0x80:                                   # moving up
            self._hit_ceiling_and_walls(coll)
        elif q == 0xC0:                                   # moving right
            self._hit_right_wall(coll)
        else:                                             # moving down (or mostly down)
            self._hit_walls_then_floor(coll)

    def _hit_walls_then_floor(self, coll):
        dist, _ = coll.left_wall_dist(self)
        if dist < 0:
            self.x = self.x - dist
            self.x_vel = 0                                # stop Sonic: he hit a wall
        dist, _ = coll.right_wall_dist(self)
        if dist < 0:
            self.x = self.x + dist
            self.x_vel = 0
        d1, d0, d3 = coll.check_floor(self)               # d1 = nearest foot, d0 = other foot, d3 = angle
        if d1 >= 0:
            return
        # Only land when we are no deeper than the speed explains (a fast fall may sink further):
        d2 = s8(-(s8(((self.y_vel >> 8) & 0xFF) + 8)))    # asm: move.b y_vel,d2 / addq.b #8 / neg.b (byte maths!)
        if s8(d1) < d2 and s8(d0) < d2:
            return
        self.y = self.y + d1
        self.angle = d3
        a = d3 & 0xFF
        if ((a + 0x20) & 0x40) == 0:                      # not a steep slope
            if ((a + 0x10) & 0x20) == 0:                  # (nearly) flat: loc_1AF5A
                self.y_vel = 0
                self.inertia = self.x_vel
                self.touch_floor_check_spindash()
                return
            self.y_vel >>= 1                              # gentle slope: half the fall speed goes into the run
        else:                                             # steep slope: loc_1AF68
            self.x_vel = 0
            if self.y_vel > 0xFC0:
                self.y_vel = 0xFC0
        self.touch_floor_check_spindash()                 # loc_1AF7C
        self.inertia = self.y_vel
        if a & 0x80:
            self.inertia = -self.inertia

    def _hit_left_wall(self, coll):
        dist, _ = coll.left_wall_dist(self)
        if dist < 0:
            self.x = self.x - dist
            self.x_vel = 0
            self.inertia = self.y_vel
            return
        self._hit_ceiling_then_floor(coll)

    def _hit_right_wall(self, coll):
        dist, _ = coll.right_wall_dist(self)
        if dist < 0:
            self.x = self.x + dist
            self.x_vel = 0
            self.inertia = self.y_vel
            return
        self._hit_ceiling_then_floor(coll)

    def _hit_ceiling_then_floor(self, coll):
        """Sonic_HitCeiling -> Sonic_HitFloor"""
        d1, _d0, _d3 = coll.check_ceiling(self)
        if d1 < 0:
            self.y = self.y - d1
            if self.y_vel < 0:
                self.y_vel = 0                            # bumped his head
            return
        if self.y_vel < 0:                                # Sonic_HitFloor: only while moving down
            return
        d1, _d0, d3 = coll.check_floor(self)
        if d1 >= 0:
            return
        self.y = self.y + d1
        self.angle = d3
        self.y_vel = 0
        self.inertia = self.x_vel
        self.touch_floor_check_spindash()

    def _hit_ceiling_and_walls(self, coll):
        """Sonic_HitCeilingAndWalls: moving up."""
        dist, _ = coll.left_wall_dist(self)
        if dist < 0:
            self.x = self.x - dist
            self.x_vel = 0
        dist, _ = coll.right_wall_dist(self)
        if dist < 0:
            self.x = self.x + dist
            self.x_vel = 0
        d1, _d0, d3 = coll.check_ceiling(self)
        if d1 >= 0:
            return
        self.y = self.y - d1
        if ((d3 + 0x20) & 0x40) == 0:                     # a flat ceiling: just bonk
            self.y_vel = 0
            return
        self.angle = d3                                   # a steep ceiling: stick to it and run along it
        self.touch_floor_check_spindash()
        self.inertia = self.y_vel
        if d3 & 0x80:
            self.inertia = -self.inertia

    # ------------------------------------------------------------------------------------------
    # landing
    # ------------------------------------------------------------------------------------------
    def touch_floor_check_spindash(self):
        """Player_TouchFloor_Check_Spindash: a charging spin dash keeps its radii and animation."""
        if self.spindash_flag:
            self._touch_floor_common()
        else:
            self.touch_floor()

    def touch_floor(self):
        """Player_TouchFloor: back to standing size, uncurl, forget the jump."""
        old_y_radius = self.y_radius
        self.y_radius, self.x_radius = self.default_y_radius, self.default_x_radius
        self.set_anim("walk")
        if self.status & ST_ROLL:
            self.status &= ~ST_ROLL
            d0 = s8(old_y_radius - self.default_y_radius)  # -5 after curling up for a jump
            if (self.angle + 0x40) & 0x80:                 # on a ceiling-ish angle the correction points the other way
                d0 = -d0
            self.y = self.y + d0
        self._touch_floor_common()

    def _touch_floor_common(self):
        """loc_121D8"""
        self.status &= ~(ST_AIR | ST_PUSH | ST_ROLLJUMP)
        self.jumping = 0
        self.world.chain_bonus = 0
        self.flip_angle = 0
        self.flip_turned = 0
        self.flips_remaining = 0
        self.scroll_delay_counter = 0
        if self.double_jump_flag:                         # he had used his shield move: the bubble shield bounces
            if self.shield == "bubble":
                self.bubble_bounce()
            self.double_jump_flag = 0
