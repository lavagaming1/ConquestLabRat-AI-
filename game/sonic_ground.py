"""Sonic on the ground: walking, running, turning, rolling, jumping, the spindash and the peel-out.

This is `Obj01_MdNormal` and `Obj01_MdRoll` of _inc/MainCodes/ObjSonic.asm with all the helper
routines they call.  Every function says which asm label it comes from, so you can read the two
side by side.

A few conventions used in this file
    self.inertia      the asm's "inertia" / "ground_vel": Sonic's speed along the ground, 8.8 fixed point
                      (256 = 1 pixel per frame)
    self.held         buttons held this frame      (Ctrl_1_Held_Logical)
    self.pressed      buttons pressed this frame   (Ctrl_1_Press_Logical)
    "return True"     in a few places the asm does `addq.l #4,sp` to skip the rest of the frame's movement.
                      Those functions return True and the caller stops there.
"""
from engine.m68k import calc_sine, s16, s8, u8
from engine.collision import ST_AIR, ST_ROLL, ST_PUSH, ST_ON_OBJECT, ST_ROLLJUMP
from game import input as pad

SPINDASH_SPEEDS = (0x800, 0x880, 0x900, 0x980, 0xA00, 0xA80, 0xB00, 0xB80, 0xC00, 0xD00)   # SpindashSpeeds
CAMERA_NORMAL_BIAS = 0x60          # (224/2)-16 : where on the screen Sonic normally stands


class GroundMixin:

    # ------------------------------------------------------------------------------------------
    # small helpers
    # ------------------------------------------------------------------------------------------
    def _bias_towards_normal(self):
        """The camera-height reset that appears at the end of most movement routines:
            cmpi.w #(224/2)-16,(Camera_Y_pos_bias) / beq / bhs / addq #4 / subq #2
        i.e. move the bias 2 closer to $60."""
        cam = self.world.camera
        if cam.bias < CAMERA_NORMAL_BIAS:
            cam.bias += 2
        elif cam.bias > CAMERA_NORMAL_BIAS:
            cam.bias -= 2

    # ------------------------------------------------------------------------------------------
    # Obj01_MdNormal / Obj01_MdRoll
    # ------------------------------------------------------------------------------------------
    def mode_normal(self):
        """Obj01_MdNormal: not in the air and not rolling."""
        if self.check_spindash():
            return
        if self.jump():
            return
        self.slope_resist()
        self.sonic_move()
        self.roll()
        self.level_bound()
        self.object_move()
        self.world.collision.angle_pos(self)
        self.slope_repel()

    def mode_roll(self):
        """Obj01_MdRoll: rolling on the ground."""
        if not self.pinball_mode:
            if self.jump():
                return
        self.roll_repel()
        self.roll_speed()
        self.level_bound()
        self.object_move()
        self.world.collision.angle_pos(self)
        self.slope_repel()

    def object_move(self):
        """ObjectMove (Sonic's x_vel / y_vel are 8.8 fixed point, the position is 16.16)."""
        self.x_l += s16(self.x_vel) << 8
        self.y_l += s16(self.y_vel) << 8

    # ------------------------------------------------------------------------------------------
    # Sonic_Move: walking and running
    # ------------------------------------------------------------------------------------------
    def sonic_move(self):
        """Sonic_Move (loc_1A35A): read left / right, accelerate, look up / duck / balance when standing.

        (Named sonic_move on purpose: `move()` is GameObject's ObjectMove - move_and_fall() calls it, and
        a method called `move` here would silently replace it.)"""
        d6, d5, d4 = self.top_speed, self.acceleration, self.deceleration
        if self.move_lock:
            return self._ground_tail("reset")
        if self.held & pad.LEFT:
            self._move_left(d4, d5, d6)
        if self.held & pad.RIGHT:
            self._move_right(d4, d5, d6)
        if ((self.angle + 0x20) & 0xC0) or self.inertia != 0:     # on a slope, or moving
            return self._ground_tail("reset")

        # --- standing still on flat ground ---
        self.status &= ~ST_PUSH
        self.set_anim("wait")
        if self.status & ST_ON_OBJECT:
            return self._balance_on_object()
        return self._balance_on_ground()

    def _ground_tail(self, entry):
        """The three entry points loc_112EA / loc_112F0 / loc_112FC at the end of Sonic_Move.

            "reset"   loc_112EA: scroll_delay_counter = 0, then the next step
            "bias"    loc_112F0: move the camera bias back to $60, then the next step
            "friction" loc_112FC: slow down when no direction is held, set x_vel / y_vel, check walls"""
        if entry == "reset":
            self.scroll_delay_counter = 0
            entry = "bias"
        if entry == "bias":
            self._bias_towards_normal()
        self._update_speed_on_ground()

    def _update_speed_on_ground(self):
        """Obj01_UpdateSpeedOnGround / Obj01_Traction / Obj01_CheckWallsOnGround."""
        d5 = self.acceleration
        if not (self.held & (pad.LEFT | pad.RIGHT)):
            d0 = self.inertia
            if d0 > 0:                                  # Obj01_SettleRight
                d0 -= d5
                self.inertia = d0 if d0 >= 0 else 0
            elif d0 < 0:                                # Obj01_SettleLeft
                d0 += d5
                self.inertia = d0 if d0 < 0 else 0
        self.apply_ground_velocity()
        self.check_walls_on_ground()

    def apply_ground_velocity(self):
        """Obj01_Traction: turn the ground speed into x / y speed along the slope."""
        sin, cos = calc_sine(self.angle)
        self.x_vel = s16((self.inertia * cos) >> 8)
        self.y_vel = s16((self.inertia * sin) >> 8)

    def check_walls_on_ground(self):
        """Obj01_CheckWallsOnGround: stop Sonic running through a wall that meets the floor."""
        if (self.angle + 0x40) & 0x80:                  # on a wall or ceiling: not checked here
            return
        if self.inertia == 0:
            return
        d1 = -0x40 if self.inertia > 0 else 0x40
        d0 = (self.angle + d1) & 0xFF
        dist, _ang = self.world.collision.room_in_front(self, d0)
        if dist >= 0:
            return
        push = s16(dist << 8)
        q = (d0 + 0x20) & 0xC0
        if q == 0:
            self.y_vel = s16(self.y_vel + push)
        elif q == 0x40:
            self.x_vel = s16(self.x_vel - push)
            self.status |= ST_PUSH
            self.inertia = 0
        elif q == 0x80:
            self.y_vel = s16(self.y_vel - push)
        else:
            self.x_vel = s16(self.x_vel + push)
            self.status |= ST_PUSH
            self.inertia = 0

    # --- left / right -------------------------------------------------------------------------
    def _move_left(self, d4, d5, d6):
        """Sonic_MoveLeft (sub_113F6)."""
        d0 = self.inertia
        if d0 > 0:                                      # Sonic_TurnLeft: braking while moving right
            d0 -= d4
            if d0 < 0:
                d0 = -0x80
            self.inertia = d0
            # The skid test.  The asm reuses d0 after `move.b angle,d0`, so what it compares is the HIGH
            # byte of the new speed: skid when that is >= 4, i.e. speed >= $400.
            if ((self.angle + 0x20) & 0xC0) == 0 and s16(d0 & 0xFF00) >= 0x400:
                self.set_anim("stop")
                self.status &= ~0x01                    # he skids facing right
                self.world.play_sfx("skid")
                self.dust.skid()                        # (the dust makes little puffs while he skids)
            return
        if not self.status & 0x01:                      # was facing right: turn around
            self.status |= 0x01
            self.status &= ~ST_PUSH
            self.next_anim = "run"
        d0 -= d5
        d1 = -d6
        if d0 <= d1:                                    # over the top speed: keep what we had, never add
            d0 += d5
            if d0 > d1:
                d0 = d1
        self.inertia = d0
        self.set_anim("walk")

    def _move_right(self, d4, d5, d6):
        """Sonic_MoveRight (sub_11482)."""
        d0 = self.inertia
        if d0 < 0:                                      # Sonic_TurnRight: braking while moving left
            d0 += d4
            if d0 >= 0:
                d0 = 0x80
            self.inertia = d0
            if ((self.angle + 0x20) & 0xC0) == 0 and s16(d0 & 0xFF00) <= -0x400:
                self.set_anim("stop")
                self.status |= 0x01
                self.world.play_sfx("skid")
                self.dust.skid()
            return
        if self.status & 0x01:                          # was facing left: turn around
            self.status &= ~0x01
            self.status &= ~ST_PUSH
            self.next_anim = "run"
        d0 += d5
        if d0 >= d6:
            d0 -= d5
            if d0 < d6:
                d0 = d6
        self.inertia = d0
        self.set_anim("walk")

    # --- standing: balance, look up, duck -----------------------------------------------------
    def _balance_on_ground(self):
        """Sonic_Balance: is Sonic standing at the edge of a ledge?"""
        coll = self.world.collision
        dist, _ = coll.floor_edge(self, self.x)
        if dist < 0xC:                                   # floor right under him: not balancing
            return self._look_up_or_duck()
        facing_left = bool(self.status & 0x01)
        if self.next_tilt == 3:                          # right foot is over the edge
            if facing_left:
                self.status &= ~0x01                     # (the asm turns him to face the drop)
            self.set_anim("balance")
            d, _ = coll.floor_edge(self, self.x - 6)
            if d >= 0xC:
                self.set_anim("balance2")
            return self._ground_tail("reset")
        if self.tilt == 3:                               # left foot is over the edge
            if not facing_left:
                self.status |= 0x01
            self.set_anim("balance")
            d, _ = coll.floor_edge(self, self.x + 6)
            if d >= 0xC:
                self.set_anim("balance2")
            return self._ground_tail("reset")
        return self._look_up_or_duck()

    def _balance_on_object(self):
        """The balance code for standing on an object (platforms, rocks ...): uses the object's width."""
        obj = self.standing_on
        if obj is None or getattr(obj, "no_balance", False):
            return self._look_up_or_duck()
        d1 = obj.width
        d2 = d1 * 2 - 2
        d1 = d1 + self.x - obj.x                         # Sonic's distance from the object's left edge
        if d1 < 2:                                       # Sonic_BalanceOnObjLeft
            self.status |= 0x01
            self.set_anim("balance")
            if d1 < -4:
                self.set_anim("balance2")
            return self._ground_tail("reset")
        if d1 >= d2:                                     # Sonic_BalanceOnObjRight
            self.status &= ~0x01
            self.set_anim("balance")
            if d1 >= d2 + 6:
                self.set_anim("balance2")
            return self._ground_tail("reset")
        return self._look_up_or_duck()

    def _look_up_or_duck(self):
        """loc_11276: holding up looks up, holding down ducks; the camera follows after 120 frames."""
        cam = self.world.camera
        if self.held & pad.DOWN:
            self.set_anim("duck")
            self.scroll_delay_counter += 1
            if self.scroll_delay_counter < 0x78:
                return self._ground_tail("bias")
            self.scroll_delay_counter = 0x78
            if cam.bias != 8:
                cam.bias -= 2
            return self._ground_tail("friction")
        if self.held & pad.UP:
            self.set_anim("look_up")
            self.scroll_delay_counter += 1
            if self.scroll_delay_counter < 0x78:
                return self._ground_tail("bias")
            self.scroll_delay_counter = 0x78
            if cam.bias != 0xC8:
                cam.bias += 2
            return self._ground_tail("friction")
        return self._ground_tail("reset")

    # ------------------------------------------------------------------------------------------
    # slopes
    # ------------------------------------------------------------------------------------------
    def slope_resist(self):
        """Sonic_SlopeResist: walking uphill slows you down, downhill speeds you up."""
        if ((self.angle + 0x60) & 0xFF) >= 0xC0:
            return
        sin, _ = calc_sine(self.angle)
        d0 = (sin * 0x20) >> 8
        if self.inertia != 0:
            if self.inertia > 0 and d0 == 0:
                return
            self.inertia = s16(self.inertia + d0)

    def roll_repel(self):
        """Sonic_RollRepel: slopes pull a rolling Sonic harder (uphill resists only a quarter as much)."""
        if ((self.angle + 0x60) & 0xFF) >= 0xC0:
            return
        sin, _ = calc_sine(self.angle)
        d0 = (sin * 0x50) >> 8
        if self.inertia >= 0:
            if d0 < 0:
                d0 >>= 2
        else:
            if d0 >= 0:
                d0 >>= 2
        self.inertia = s16(self.inertia + d0)

    def slope_repel(self):
        """Sonic_SlopeRepel: too slow on a steep slope -> fall off, and lose control for half a second."""
        if self.stick_to_convex:
            return
        if self.move_lock:
            self.move_lock -= 1
            return
        if ((self.angle + 0x20) & 0xC0) == 0:
            return
        if abs(self.inertia) >= 0x280:
            return
        self.inertia = 0
        self.status |= ST_AIR
        self.move_lock = 0x1E

    # ------------------------------------------------------------------------------------------
    # rolling
    # ------------------------------------------------------------------------------------------
    def roll(self):
        """Sonic_Roll: press down while moving to curl into a ball."""
        if abs(self.inertia) < 0x80:
            return
        if self.held & (pad.LEFT | pad.RIGHT):
            return
        if not self.held & pad.DOWN:
            return
        if self.status & ST_ROLL:
            return
        self.status |= ST_ROLL
        self.y_radius, self.x_radius = 0xE, 7
        self.set_anim("roll", attack=True)
        self.y += 5
        self.world.play_sfx("roll")
        if self.inertia == 0:
            self.inertia = 0x200

    def roll_speed(self):
        """Sonic_RollSpeed: speed changes while rolling (you can only brake, not accelerate)."""
        d5 = self.acceleration >> 1                       # natural deceleration while rolling
        d4 = 0x20                                         # braking against the roll with the d-pad
        if not self.move_lock:
            if self.held & pad.LEFT:
                self._roll_left(d4)
            if self.held & pad.RIGHT:
                self._roll_right(d4)
        d0 = self.inertia                                 # Sonic_ApplyRollSpeed
        if d0 > 0:
            d0 -= d5
            self.inertia = d0 if d0 >= 0 else 0
        elif d0 < 0:
            d0 += d5
            self.inertia = d0 if d0 < 0 else 0
        if self.inertia == 0:                             # Sonic_CheckRollStop
            if self.pinball_mode:                         # Sonic_KeepRolling: not allowed to stop
                self.inertia = -0x400 if self.status & 0x01 else 0x400
            else:
                self.status &= ~ST_ROLL
                self.y_radius, self.x_radius = 0x13, 9
                self.set_anim("wait")
                self.y -= 5
        self._bias_towards_normal()                       # Obj01_Roll_ResetScr
        sin, cos = calc_sine(self.angle)                  # Sonic_SetRollSpeeds
        self.y_vel = s16((self.inertia * sin) >> 8)
        d1 = (self.inertia * cos) >> 8
        self.x_vel = max(-0x1000, min(0x1000, d1))
        self.check_walls_on_ground()

    def _roll_left(self, d4):
        d0 = self.inertia
        if d0 > 0:                                        # Sonic_BrakeRollingRight
            d0 -= d4
            self.inertia = d0 if d0 >= 0 else -0x80
            return
        self.status |= 0x01
        self.set_anim("roll", attack=True)

    def _roll_right(self, d4):
        d0 = self.inertia
        if d0 < 0:                                        # Sonic_BrakeRollingLeft
            d0 += d4
            self.inertia = d0 if d0 < 0 else 0x80
            return
        self.status &= ~0x01
        self.set_anim("roll", attack=True)

    # ------------------------------------------------------------------------------------------
    # jumping
    # ------------------------------------------------------------------------------------------
    def jump(self):
        """Sonic_Jump.  Returns True when Sonic jumped (the asm then skips the rest of the frame)."""
        if not self.pressed & pad.JUMP:
            return False
        room, _ = self.world.collision.room_overhead(self, (self.angle + 0x80) & 0xFF)
        if room < 6:                                      # a ceiling right above: no room to jump
            return False
        power = 0x680
        if self.status & 0x40:                            # underwater
            power = 0x380
        if self.high_jump:                                # the monitor
            power = 0x1000
        self.dust.not_running()                           # move.w d0,(Sonic_Dust+objoff_48).w
        sin, cos = calc_sine((self.angle - 0x40) & 0xFF)
        self.x_vel = s16(self.x_vel + ((power * cos) >> 8))
        self.y_vel = s16(self.y_vel + ((power * sin) >> 8))
        self.status |= ST_AIR
        self.status &= ~ST_PUSH
        self.jumping = 1
        self.stick_to_convex = 0
        self.world.play_sfx("jump")
        self.world.sound.clear_pitch()                    # clr.l DefaultSoundPitch.w   (right after the jump sound)
        self.y_radius, self.x_radius = 0x13, 9
        if self.status & ST_ROLL:                         # jumping out of a roll: no air control
            self.status |= ST_ROLLJUMP
            return True
        self.y_radius, self.x_radius = 0xE, 7
        self.set_anim("curl")
        self.status |= ST_ROLL
        self.y += 5
        return True

    # ------------------------------------------------------------------------------------------
    # level edge
    # ------------------------------------------------------------------------------------------
    def level_bound(self):
        """Sonic_LevelBound: the left wall of the level, and falling out of the bottom."""
        cam = self.world.camera
        left = cam.min_x + 0x10
        if self.x < left:                                 # Sonic_Boundary_Sides
            self.x_l = left << 16
            self.x_vel = 0
            self.inertia = 0
        if self.world.player_max_y < self.y:              # Sonic_Boundary_Bottom
            self.kill()

    # ------------------------------------------------------------------------------------------
    # spin dash and peel-out
    # ------------------------------------------------------------------------------------------
    # Both moves share one set of routines in the asm (Sonic_CheckSpindash, Sonic_UpdateSpindash,
    # SonicUnleashForSonicHoldingUp and SpinDashOrPeelAct) and one flag (spindash_flag = "charging").
    #
    #   spin dash   hold DOWN (ducking), press A/B/C.  Every press adds $200 to the charge (max $800),
    #               the charge leaks away by 1/32 per frame, the high byte of the charge picks the speed.
    #               Letting go of DOWN launches: the frame is over (the asm pops the return address).
    #   peel-out    hold UP (looking up), press A/B/C.  The charge animation speeds up on its own and
    #               when it has run out - or UP is let go - Sonic always launches at the top speed.
    #               THE FRAME IS NOT OVER after a peel-out launch: the rest of Obj01_MdNormal still runs
    #               (the asm's `addq.l #4,sp` pops the helper's return address, not MdNormal's).
    def check_spindash(self):
        """Sonic_CheckSpindash.  Returns True when it used up the frame (the asm's `addq.l #4,sp`)."""
        if self.spindash_flag:
            return self._update_spindash()
        if self.anim == "look_up":
            target = "peel_out"
        elif self.anim in ("duck", "spindash"):
            target = "spindash"
        else:
            return False
        if not self.pressed & pad.JUMP:
            return False
        self.set_anim(target)
        if target == "spindash":
            self.world.play_sfx("spindash")
            self.peel_dash_id = 0
        self.peel_last_duration = 0xE                     # (the peel-out's animation speed counter)
        self.spindash_flag = 1
        self.dust.spin_dash()                             # the cloud under him (a peel-out makes it too)
        self.level_bound()
        self.world.collision.angle_pos(self)
        return True

    def _update_spindash(self):
        """Sonic_UpdateSpindash: already charging.  Returns True when the frame is over."""
        if self.peel_dash_id:                             # the charge leaks away: id -= id / 32
            self.peel_dash_id -= self.peel_dash_id >> 5
        if not self.held & (pad.UP | pad.DOWN):          # up / down let go: launch
            return self._unleash()
        spindash = self.anim == "spindash"
        pressed_again = False
        if spindash and self.pressed:                     # any new button press restarts the spin animation
            self.animator.restart()                       # (the asm compares the press byte with an always-0 variable)
            pressed_again = True
        if not pressed_again and s8(self.peel_last_duration) < 0:
            return self._unleash()                        # the peel-out's animation has run out: launch
        # the spin dash counts NEW presses (Ctrl_1_Press), the peel-out counts the HELD buttons
        buttons = self.pressed if spindash else self.held
        if buttons & pad.JUMP:
            self.world.play_sfx("spindash")
            self.peel_dash_id = min(self.peel_dash_id + 0x200, 0x800)
        self.level_bound()
        self.world.collision.angle_pos(self)
        self._reset_scr()                                 # Obj01_Spindash_ResetScr (also runs LevelBound + AnglePos)
        return True

    def _unleash(self):
        """SonicUnleashForSonicHoldingUp.  Returns True when the frame is over (spin dash) and False when it
        carries on (peel-out)."""
        if self.anim != "peel_out":
            self._spin_or_peel_act("roll2")
            return True
        # move.b #9,PeelDashSpeedId: that is the HIGH byte of the word, the low byte stays (and is never cleared:
        # the `clr.w` after the call in the asm is skipped by the stack trick)
        self.peel_dash_id = (self.peel_dash_id & 0x00FF) | 0x0900
        self._spin_or_peel_act("run")
        return False

    def _spin_or_peel_act(self, new_anim):
        """SpinDashOrPeelAct: shoot off at SpindashSpeeds[high byte of the charge]."""
        self.set_anim(new_anim)
        self.spindash_flag = 0
        self.dust.spin_dash_over()                        # move.b #0,(Sonic_Dust+anim).w
        if new_anim == "roll2":                           # a spin dash ends curled up
            self.y_radius, self.x_radius = 0xE, 7
            self.y += 5                                   # (the difference between standing and rolling height)
            self.status |= ST_ROLL
        index = min((self.peel_dash_id >> 8) & 0xFF, len(SPINDASH_SPEEDS) - 1)
        self.inertia = SPINDASH_SPEEDS[index]
        # the camera lags behind for a moment: the faster the launch, the shorter the delay
        d0 = ((self.inertia - 0x800) * 2) & 0x1F00
        self.world.camera.h_delay = (0x2000 - d0) & 0xFFFF
        if self.status & 0x01:                            # facing left
            self.inertia = -self.inertia
        sin, cos = calc_sine(self.angle)
        self.x_vel = s16((self.inertia * cos) >> 8)
        self.y_vel = s16((self.inertia * sin) >> 8)
        self._reset_scr()

    def _reset_scr(self):
        """Obj01_Spindash_ResetScr: ease the camera height back to normal, then LevelBound + AnglePos."""
        self._bias_towards_normal()
        self.level_bound()
        self.world.collision.angle_pos(self)
