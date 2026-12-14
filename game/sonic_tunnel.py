"""The tunnel Sonic of Arid Valley act 2 - Obj_SonicinTunnel / TunnelSonicAction (ObjSonic.asm 4962-5050).

In act 2 the asm does not make the ordinary Sonic (Obj01): SpawnLevelMainSprites_SpawnPlayers sees AridValley_zone_act_2 and jumps to
LevelTunnelModePlayers, which makes THIS object at x $C0, y $5E0.  It is not a Sonic who runs and jumps; it is a very small piece of code that
carries him up a shaft:

    * He rises 2 pixels every frame by himself.  His y is not a speed, it is a counter: TunnelSonicYCam goes $7FD, $7FB ... $3, $1, and when it
      would pass 0 it starts again at $7FF - the loop of the level (levels.py wrap_height=$800) is 1024 frames long.
    * He sticks to a wall.  Every frame he moves sideways by `xpos` (the word at objoff_34) and then looks for a wall $10 pixels to his LEFT
      (or, when he is told to look right, $10 pixels to his RIGHT) with the same probes the badniks use (ObjCheckLeftWallDist /
      ObjCheckRightWallDist).  The distance to that wall is the `xpos` of the next frame, so he lands on the wall in one frame and then
      stays on it, and when the shaft bends he is carried round the bend.  When the probe is inside a wall (a negative distance) the left
      probe gives up and the right one is tried; when a probe finds nothing close, `xpos` stays what it was.
    * LEFT on the pad makes him look at the left wall, RIGHT (when LEFT is not held) at the right wall.  Nothing else on the pad does
      anything.  He starts looking left.
    * His picture is the Run animation with the angle of a wall ($BB = -$45), mirrored when he looks left.

What this code does NOT do - and that is why the port does not do it either:
    * no touch response: rings cannot be collected, enemies and bosses can neither hurt him nor be hurt by him (`TouchResponse` is not called),
    * no physics: no gravity, no jumping, no springs that throw him (an object may change his y or his animation for one frame, the tunnel code
      sets y again at the start of the next),
    * no level bound, no death: KillCharacter / HurtCharacter only change the `routine` byte of the SST, which this code never reads, so nothing
      hurts him - in the PC version `hurt()` and `kill()` just return (nothing at all happens, not even the sound or the picture of the original's
      half-done death),
    * the timers of Sonic_Display (invincibility, speed shoes ...) do not run.

The port keeps Sonic the same object (so the camera, the shield, the dust and the debug tools work as always): `Level.tunnel_start` turns
the mode on (`enter_tunnel`), and `code` points at `tunnel_init` / `tunnel_action` instead of `control`.
"""
from game import input as pad


class TunnelMixin:
    tunnel = False              # True: this Sonic is the tunnel Sonic
    tunnel_y = 0                # TunnelSonicYCam: his y, counted down by 2 every frame
    tunnel_xpos = 0             # TunneleSonicXpos (objoff_34): how far he moves sideways this frame (the distance to the wall, as a word)
    tunnel_left = True          # Leftwallflagsonic (objoff_42): True = he looks for the wall on his left

    def enter_tunnel(self, x, y):
        """LevelTunnelModePlayers: the player object is Obj_SonicinTunnel and stands at (x, y) (the next frame it runs `tunnel_init`)."""
        self.tunnel = True
        self.x_l, self.y_l = x << 16, y << 16
        self.reset_position_history()
        self.code = self.tunnel_init

    def tunnel_init(self):
        """Obj_SonicinTunnel: set up the counters and the picture, then - in the same frame - do what TunnelSonicAction does."""
        w = self.world
        self.tunnel_y = w.level.y_wrap                  # move.w #$7FF,TunnelSonicYCam.w
        w.camera.fast_v_scroll = True                   # move.b #1,Fast_V_scroll_flag.w: the camera catches up 24 pixels a frame
        self.anim = self.next_anim = "run"              # AniIDSonAni_Run, both bytes
        self.angle = -0x45 & 0xFF                       # move.b #-$45,angle(a0): he is running on a wall
        self.tunnel_xpos = self.x                       # TunneleSonicXpos: starts as his own x ($C0), so the first move is $C0 to the right
        self.tunnel_left = True                         # Leftwallflagsonic: st.b = $FF
        self.code = self.tunnel_action
        self.tunnel_action()

    def tunnel_action(self):
        """TunnelSonicAction: one frame."""
        w = self.world
        if w.debug.fly:                                 # (the debug fly mode works here too: it is the PC version's own tool)
            self.held, self.pressed = w.pad.held, w.pad.pressed
            return self.fly_move()
        col = w.collision
        self.x = (self.x + self.tunnel_xpos) & 0xFFFF   # add.w d0,x_pos(a0)
        if self.tunnel_left:
            # moveq #-$10,d3 / jsr ObjCheckLeftWallDist / tst.w d1 / bmi.s .Rightwall
            d1, col.primary_angle = col.find_wall(((self.x - 0x10) ^ 0xF), self.y, 0xD, col.cur_path, 0x400, -0x10, 0)
            if d1 >= 0:
                self.tunnel_xpos = -d1 & 0xFFFF         # neg.w d1 / move.w d1,TunneleSonicXpos(a0): move to the wall next frame
            else:
                self._tunnel_right_wall()
        else:
            self._tunnel_right_wall()
        # subi.w #2,TunnelSonicYCam.w / move.w TunnelSonicYCam.w,y_pos(a0) / bpl.s .NoWarp
        self.tunnel_y = (self.tunnel_y - 2) & 0xFFFF
        if self.tunnel_y & 0x8000:
            self.tunnel_y = w.level.y_wrap              # move.w #$7FF,y_pos(a0) / move.w #$7FF,TunnelSonicYCam.w
        self.y = self.tunnel_y
        self.next_tilt = col.primary_angle              # move.b (Primary_Angle).w,next_tilt(a0) / move.b (Secondary_Angle).w,tilt(a0)
        self.tilt = col.secondary_angle
        if self.anim == "walk":                         # tst.b anim(a0) / bne.s .NoAnim / move.b next_anim(a0),anim(a0)
            self.anim = self.next_anim
        self.animate()                                  # jsr Sonic_Animate (Sonic_Load_PLC only loads the picture's tiles)
        self.record_pos()                               # jsr Sonic_RecordPos
        # TunnleSoniccontroll: the pad as it is (Ctrl_1 -> Ctrl_1_Logical, whatever Control_Locked says); LEFT beats RIGHT
        self.held, self.pressed = w.pad.held, w.pad.pressed
        if self.held & pad.LEFT:
            self.tunnel_left = True
        elif self.held & pad.RIGHT:
            self.tunnel_left = False
        # clr.b render_flags(a0) / clr.b status(a0), then bit 0 of both set when he looks left
        self.render_flags = self.status = 1 if self.tunnel_left else 0
        self.visible = True

    def _tunnel_right_wall(self):
        """.Rightwall: moveq #$10,d3 / jsr ObjCheckRightWallDist / tst.w d1 / bmi.s .notcollidingig / move.w d1,TunneleSonicXpos(a0)"""
        col = self.world.collision
        d1, col.primary_angle = col.find_wall(self.x + 0x10, self.y, 0xD, col.cur_path, 0, 0x10, 0)
        if d1 >= 0:
            self.tunnel_xpos = d1 & 0xFFFF
