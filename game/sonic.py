"""Sonic - the player object (Obj01, _inc/MainCodes/ObjSonic.asm).

The class is split over five files so every one stays readable:

    sonic.py          this file: the object itself - state, the per-frame order of things, hurt / death
    sonic_ground.py   walking, running, braking, rolling, jumping, spin dash, peel-out
    sonic_air.py      jumping physics, steering, landing, hitting walls and ceilings
    sonic_anim.py     picking the frame to draw
    sonic_tunnel.py   the tunnel Sonic of Arid Valley act 2 (levels.py tunnel_start=): rises by himself and sticks to a wall

The order of a frame is the one from `Obj01_Control` in the asm:

    1. read the pad
    2. run ONE of the four movement modes (on the ground / in the air / rolling / jumping)
    3. remember the position (the camera and the spin-dash delay use that history)
    4. touch response: rings, then the first object overlapping Sonic (enemy, monitor, hurt box ...)
    5. `Sonic_Display`: timers (invincibility, speed shoes ...) and the animation

`self.code` always points at the routine that runs this frame - exactly the asm's "routine" byte, but as a
function reference: control / hurt_state / dead_state / gone_state.
"""
import config
from engine.m68k import s16
from engine.collision import ST_AIR, ST_ROLL, ST_UNDERWATER
from engine.sprites import Animator
from game.objbase import GameObject
from game.sonic_ground import GroundMixin
from game.sonic_air import AirMixin
from game.sonic_anim import AnimMixin
from game.sonic_tunnel import TunnelMixin
from game import input as pad


class Sonic(TunnelMixin, GroundMixin, AirMixin, AnimMixin, GameObject):
    name = "Sonic"
    obj_id = 0x01

    def __init__(self, world, x, y, sheet, anims):
        GameObject.__init__(self, world, x, y)
        self.sheet = sheet
        self.anims = anims
        self.animator = Animator(anims)
        self.priority = 0x100
        self.width, self.height = 0x18, 0x30            # width_pixels / height (used for drawing & on-screen tests)

        # --- collision size ---
        self.x_radius, self.y_radius = 9, 0x13
        self.default_x_radius, self.default_y_radius = 9, 0x13
        self.top_solid_bit, self.lrb_solid_bit = 0x0C, 0x0D      # which of the two collision paths he is on
        # --- motion ---
        self.inertia = 0                    # speed along the ground (8.8)   (the asm calls it inertia / ground_vel)
        self.angle = 0                      # ground angle, 256 = full turn, 0 = flat
        self.status = 0                     # bit0 face left, 1 air, 2 ball, 3 on object, 4 roll-jump, 5 pushing, 6 underwater
        self.stick_to_convex = 0
        self.move_lock = 0                  # frames the d-pad is ignored after slipping down a steep slope
        self.jumping = 0
        self.double_jump_flag = 0
        self.pinball_mode = 0               # "not allowed to stop rolling" (set by some tubes / loops)
        self.standing_on = None             # the object Sonic stands on (interact)
        self.next_tilt = 0                  # sensor results used by the balance animation
        self.tilt = 0
        # --- speed settings (change with speed shoes / water) ---
        self.top_speed, self.acceleration, self.deceleration = 0x700, 0xC, 0x80
        # --- spin dash / peel-out ---
        self.spindash_flag = 0
        self.peel_dash_id = 0               # PeelDashSpeedId: high byte picks the launch speed
        self.peel_last_duration = 0         # SonicLastAnimationDurration: the peel-out's speed-up counter
        self.scroll_delay_counter = 0       # how long up / down has been held (the camera looks after 120 frames)
        # --- tumbling (set by some objects) ---
        self.flip_angle = 0
        self.flip_speed = 4
        self.flips_remaining = 0
        self.flip_turned = 0
        # --- control ---
        self.held = 0                       # buttons held     (Ctrl_1_Held_Logical)
        self.pressed = 0                    # buttons pressed  (Ctrl_1_Press_Logical)
        self.obj_control = 0                # bit 0 = an object runs Sonic, bit 7 = no touch response
        self.no_animation = False           # SonicNoDisplay: his animation is not run (an object sets his picture itself: the hanger zip)
        # --- power-ups & damage ---
        self.invulnerable_time = 0          # frames of blinking after being hurt
        self.invincible = False
        self.invincibility_time = 0
        self.air_left = 0x1E            # (the air under water: there is no water in this port yet, so it stays full)
        self.speed_shoes = False
        self.speedshoes_time = 0
        self.shield_obj = None              # Sonic_Shield: the object in his shield slot - the Insta-Shield, or a Shield (game/objects/shield.py)
        self.dust = None                    # his dust (Sonic_Dust: game/objects/dust.py); the World makes it at level start
        self.shield = None                  # None, "lightning", "fire" or "bubble" (status_secondary bits 0-3 in the asm)
        self.high_jump = False
        self.high_jump_time = 0
        self.restart_countdown = 0
        self.fly_speed = 0x10000            # debug free-fly: pixels per frame in 16.16 (grows while a direction is held)
        self.teleporting = False
        self.dead_y = 0
        # --- animation state ---
        self.anim = "wait"
        self.next_anim = None               # "the animation that was shown last" - None forces a restart
        self.anim_timer = 0                 # anim_frame_duration
        self.cycle = 0                      # SpriteFrameCount: position inside the walk / run cycle
        self.script_index = 0
        self.push_started = False
        self.frame = "main_00"
        self.render_flags = 0
        # --- history for the camera ---
        self._pos_buf = [(x, y)] * 32
        self._pos_idx = 0
        self.code = self.control

    # ------------------------------------------------------------------------------------------
    # aliases the rest of the game uses
    # ------------------------------------------------------------------------------------------
    @property
    def ground_vel(self):
        return self.inertia

    @ground_vel.setter
    def ground_vel(self, v):
        self.inertia = v

    @property
    def invulnerable(self):
        return self.invulnerable_time != 0

    @property
    def in_air(self):
        return bool(self.status & ST_AIR)

    @property
    def rolling(self):
        return bool(self.status & ST_ROLL)

    @property
    def dead(self):
        return self.code in (self.dead_state, self.gone_state)

    @property
    def hurt_or_dead(self):
        """`routine >= 4` in the asm: hurt (4), dying (6) or gone (8)."""
        return self.code in (self.hurt_state, self.dead_state, self.gone_state)

    # ------------------------------------------------------------------------------------------
    # position history (Sonic_Pos_Record_Buf): 32 entries, the newest one is "1 frame back"
    # ------------------------------------------------------------------------------------------
    def record_pos(self):
        self._pos_buf[self._pos_idx] = (self.x, self.y)
        self._pos_idx = (self._pos_idx + 1) & 31

    def position_history(self, frames_back):
        return self._pos_buf[(self._pos_idx - frames_back) & 31]

    def reset_position_history(self):
        """Reset_Player_Position_Array"""
        self._pos_buf = [(self.x, self.y)] * 32

    # ------------------------------------------------------------------------------------------
    # one frame
    # ------------------------------------------------------------------------------------------
    def update(self):
        self.code()

    def control(self):
        """Obj01_Control"""
        w = self.world
        if not w.control_locked:
            self.held, self.pressed = w.pad.held, w.pad.pressed
        if w.debug.fly:
            return self.fly_move()
        if not self.obj_control & 1:
            mode = self.status & 6
            if mode == 0:
                self.mode_normal()
            elif mode == 2:
                self.mode_air()
            elif mode == 4:
                self.mode_roll()
            else:
                self.mode_air()                       # in the air and curled up (a jump)
        self.record_pos()
        self.next_tilt = w.collision.primary_angle
        self.tilt = w.collision.secondary_angle
        if not self.obj_control & 0x80:
            from game.touch import touch_response
            touch_response(w, self)
        self.display()

    def fly_move(self):
        """Debug free-fly (toggled in game/debug.py): the d-pad moves Sonic through everything, faster the longer a
        direction is held.  No physics, no touch response - like the classic debug mode, but the camera follows."""
        held = self.held
        dx = (1 if held & pad.RIGHT else 0) - (1 if held & pad.LEFT else 0)
        dy = (1 if held & pad.DOWN else 0) - (1 if held & pad.UP else 0)
        if dx or dy:
            self.fly_speed = min(self.fly_speed + 0x2000, 0x100000)
        else:
            self.fly_speed = 0x10000
        self.x_l += dx * self.fly_speed
        self.y_l += dy * self.fly_speed
        self.x_vel = self.y_vel = self.inertia = 0
        self.status |= ST_AIR
        self.visible = True
        self.record_pos()
        self.animate()

    def display(self):
        """Sonic_Display: blinking while invulnerable, then the power-up timers."""
        show = True
        if self.invulnerable_time:
            t = self.invulnerable_time
            self.invulnerable_time -= 1
            show = bool((t >> 2) & 1)                 # on for 4 frames, off for 4 (bit 2 of the old value)
        if show and not self.no_animation:            # (Obj01_Display: `tst.b SonicNoDisplay / bne` skips Sonic_Animate and Sonic_Load_PLC)
            self.animate()
        # The asm only skips the ANIMATION on the blink's "off" frames (the sprite builder still draws him);
        # flashing like Sonic 2 is what a player expects, so by default the sprite is hidden as well.
        self.visible = show or not config.BLINK_HIDES_SONIC
        self._powerup_timers()

    def _powerup_timers(self):
        """Obj01_ChkInvin / ChkShoes / ChkHighJump: they count down every 8th frame (invincibility, shoes)."""
        w = self.world
        tick8 = (w.frame & 7) == 0
        if self.invincible and self.invincibility_time and tick8:
            self.invincibility_time -= 1
            if self.invincibility_time == 0:
                self.invincible = False
                # the level song comes back - but not during a boss fight, and not while he is drowning
                if w.boss_id == 0 and self.air_left >= 0xC:
                    w.play_music_level()
        if self.speed_shoes and self.speedshoes_time and tick8:
            self.speedshoes_time -= 1
            if self.speedshoes_time == 0:
                self.set_normal_speeds()
                self.speed_shoes = False
                if self.invincibility_time == 0:              # (still invincible: that song keeps playing)
                    w.play_music_level()
        if self.high_jump and self.high_jump_time:
            self.high_jump_time -= 1
            if self.high_jump_time == 0:
                self.high_jump = False

    def set_normal_speeds(self):
        if self.status & ST_UNDERWATER:
            self.top_speed, self.acceleration, self.deceleration = 0x580, 8, 0x80
        else:
            self.top_speed, self.acceleration, self.deceleration = 0x700, 0xC, 0x80

    # ------------------------------------------------------------------------------------------
    # hurt, dying, restarting
    # ------------------------------------------------------------------------------------------
    def hurt(self, source=None, spikes=False):
        """HurtCharacter: lose the rings (or the shield) and get knocked back, or die with no rings.
        `source` is the object that hit him (it decides which way he flies)."""
        w = self.world
        if w.debug.god_mode or w.debug.fly:
            return False
        if self.tunnel:                               # the tunnel Sonic (sonic_tunnel.py): the asm only changes a byte he never reads
            return False
        if self.shield:
            self.shield = None                        # the shield takes the hit (andi.b #$8E,status_secondary)
        elif w.rings.count == 0:
            return self.kill(spikes)
        else:
            w.play_sfx("ring_loss")
            w.rings.lose_rings(self)
        self.code = self.hurt_state                   # routine 4
        self.touch_floor()
        self.status |= ST_AIR
        if self.status & ST_UNDERWATER:
            self.y_vel, self.x_vel = -0x100 + 0xF0, -0x80 + 0x60
        else:
            self.y_vel, self.x_vel = -0x200 + 0xF0, -0x100 + 0x60
        if source is None or self.x >= source.x:
            self.x_vel = -self.x_vel                  # knocked away from the thing that hit him
        self.inertia = 0
        self.set_anim("hurt")
        self.invulnerable_time = 0x78
        # The asm now does `move.l x_vel(a0),d0 / lsl.l #2,d0 / move.l d0,x_vel(a0)`: x_vel and y_vel sit side by
        # side in memory, so that multiplies BOTH by 4 (and pushes two bits of y_vel into x_vel).  Copied as is.
        both = ((self.x_vel & 0xFFFF) << 16) | (self.y_vel & 0xFFFF)
        both = (both << 2) & 0xFFFFFFFF
        self.x_vel, self.y_vel = s16(both >> 16), s16(both)
        self.next_anim = None                         # restart the animation
        w.play_sfx("spikes" if spikes else "hurt")
        return True

    def kill(self, spikes=False):
        """KillCharacter"""
        w = self.world
        if w.debug.god_mode or w.debug.fly:
            return True
        if self.tunnel:                               # the tunnel Sonic cannot die (see sonic_tunnel.py)
            return True
        self.shield, self.invincible = None, False
        self.code = self.dead_state                   # routine 6
        self.touch_floor()
        self.status |= ST_AIR
        self.y_vel, self.x_vel, self.inertia = -0x700, 0, 0
        self.set_anim("death")
        self.high_priority = True                     # drawn in front of everything
        self.dead_y = self.y
        w.play_sfx("death")                           # (the asm ends KillCharacter with `moveq #sfx_Death,d0` whatever hit him)
        return True

    def hurt_state(self):
        """Obj01_Hurt: flying backwards until he lands."""
        self.object_move()                            # (plain ObjectMove - NOT Sonic_Move, which reads the pad)
        self.y_vel = s16(self.y_vel + (0x10 if self.status & ST_UNDERWATER else 0x30))
        # Sonic_HurtStop
        cam = self.world.camera
        if cam.max_y + 0xE0 < self.y:
            self.kill()
        else:
            self.do_level_collision()
            if not self.status & ST_AIR:                  # landed: back in control
                self.x_vel = self.y_vel = self.inertia = 0
                self.obj_control = 0
                self.set_anim("walk")
                self.code = self.control
                self.invulnerable_time = 0x78
                self.spindash_flag = 0
        self.level_bound()
        self.record_pos()
        self.visible = True
        self.animate()

    def dead_state(self):
        """Obj01_Dead / DeathSonicActual: hop up and fall off the screen."""
        w = self.world
        self.check_game_over()
        if self.y > self.dead_y + 0x80:
            self.visible = False
        self.move_and_fall()
        if self.y_vel < 0:
            self.animate()
        else:
            self.frame = "death_2"                    # falling: the "screaming" frame
        self.record_pos()

    def check_game_over(self):
        """CheckGameOver: once he is well below the screen the level restarts (or it is game over)."""
        w = self.world
        w.camera.locked = True                        # Scroll_lock
        self.spindash_flag = 0
        if w.camera.max_y + 0x100 >= self.y:
            return
        self.code = self.gone_state                   # routine 8
        self.restart_countdown = 60
        w.lives -= 1
        if w.lives <= 0:
            w.game_over = True
            self.restart_countdown = 0
            w.play_sfx("game_over")                   # Obj01_Finished: PlaySfx bgm_GameOver

    def gone_state(self):
        """Obj01_Gone: waiting for the level to restart."""
        if self.restart_countdown:
            self.restart_countdown -= 1
            if self.restart_countdown == 0:
                self.world.level_inactive = True      # Level_Inactive_flag: the main loop reloads the level

    # ------------------------------------------------------------------------------------------
    def debug_text(self):
        return "Sonic x=%04X y=%04X  xv=%d yv=%d  gv=%d  ang=%02X  st=%02X  %s" % (
            self.x & 0xFFFF, self.y & 0xFFFF, self.x_vel, self.y_vel, self.inertia, self.angle, self.status, self.anim)

    def hitbox(self):
        """The box TouchResponse uses for Sonic: 16 wide, (y_radius - 3) * 2 high, centred on him."""
        h = self.y_radius - 3
        return self.x - 8, self.y - h, self.x + 8, self.y + h
