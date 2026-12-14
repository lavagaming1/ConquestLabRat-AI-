"""Object 16 - the wacky hang line of Arid Valley act 2 (ObjAvzCDZipWackyHangLine, s2.asm 35792).  Act 2 places one, at (10C0, 05BE).

An invisible object.  It is a wire Sonic can roll onto and then hang from, and walk along by hand, left and right, like the hand-over-hand
poles of Sonic CD's Wacky Workbench.  The wire is the level's own picture; the object only has numbers:

    watching     Every frame the object puts itself at Sonic's x (its y stays where it was placed: that is the height of the wire).  Nothing else
                 happens until Sonic ROLLS (his animation is Roll) at or below `y - $66` (the wire's height minus 102), with an x from `x - $116`
                 up to (not including) `x + $196`.  Then he takes hold: hang animation, `object_control` 1, `move_lock` 1, `SonicNoDisplay`
                 (his own animation code stops, the object chooses his picture), and the object runs the next routine in the same frame.
    hanging      Sonic is put on the object (its x, its y) every frame.  No button held: the object stands still (x_vel 0).  LEFT or RIGHT: x_vel
                 -$200 / $200 (a pixel and a half every 3 frames - 2 pixels in a frame and a half; the object moves like any other by ObjectMove)
                 and Sonic faces that way.  Another button, UP or DOWN, changes nothing: the speed it had stays.  The picture changes every 5 frames
                 (anim_frame_duration 4) but ONLY while the object moves: the script 12, 12, 13, 13, 13, 14, 14, 15, 15, 15 (Sonic's frames
                 $12 - $15, the hanging arms).  The wire ends on the right at x + $196: past it the object stops (when it was not moving left)
                 and Sonic with it.  (The asm's left end is x - $118 in the comments and 0 in the code - it compares with 0 - so there is none.)
    letting go   A, B or C (a new press): the unfold animation, `object_control` 0, y_vel $200, his own animation runs again, and the object
                 starts watching again from x it was made at.

The asm test `cmpi.b #AniIDSonAni_Roll,anim(a1)` is the Roll animation only (not Roll2, the animation id 3).  The tunnel Sonic of act 2 never rolls,
so in the tunnel nothing of this ever happens; it is there for the ordinary Sonic (tunnel_start taken out of levels.py, or the debug mode).
"""
from engine.m68k import s8, s16
from game import input as pad
from game.objbase import GameObject
from game.objects import register

HANG_SCRIPT = (0x12, 0x12, 0x13, 0x13, 0x13, 0x14, 0x14, 0x15, 0x15, 0x15)     # ScriptHandHangCustom (the asm's bytes are these times 2; then $FF)
HANG_DELAY = 4                                                                  # anim_frame_duration after a step: a new one every 5 frames
TRIGGER_BELOW = 0x66                                                            # Sonic has to be at or below y - $66
TRIGGER_LEFT, TRIGGER_RIGHT = 0x116, 0x196                                      # his x has to be in x - $116 ... x + $196 (right end excluded)
LINE_SPEED = 0x200
JUMP_Y_VEL = 0x200


@register(0x16)
class WackyHangLine(GameObject):
    name = "WackyHangLine"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False                      # no art: the wire is part of the level's picture
        self.start_x = x                          # objoff_30: where it was made (it goes back there after a jump)
        self.origin_x, self.origin_y = x, y       # WackyZipLineOgXpos / OgYpos
        self.x_vel = 1                            # the asm's "trigger animation initialization" (the first step happens when it moves)
        self.hang_wait = 0                        # Sonic's anim_frame_duration while he hangs
        self.hang_step = 0                        # his SpriteFrameCount: where the script is
        self.code = self.init

    def init(self):
        """ObjAvzCDZipWackyHangLine: the numbers are set in __init__; WackyHangLineAction follows in the same frame."""
        self.code = self.watch
        self.watch()

    # ------------------------------------------------------------------------------------------
    def watch(self):
        """WackyHangLineAction: follow Sonic's x; take hold of him when he rolls onto the wire."""
        p = self.world.sonic
        self.x = p.x                              # move.w x_pos(a1),x_pos(a0)
        if p.anim != "roll":
            return
        if (p.y & 0xFFFF) < ((self.origin_y - TRIGGER_BELOW) & 0xFFFF):
            return
        x = p.x & 0xFFFF
        if x < ((self.origin_x - TRIGGER_LEFT) & 0xFFFF):
            return
        if x < ((self.origin_x + TRIGGER_RIGHT) & 0xFFFF):
            self.take_hold(p)

    def take_hold(self, p):
        """TriggerHangingSprites"""
        p.set_anim("hang")
        p.obj_control = 1
        p.move_lock = 1
        p.no_animation = True                     # SonicNoDisplay
        self.hang_step = 0                        # clr.b SpriteFrameCount(a1)
        self.hang_wait = -4                       # move.b #-4,anim_frame_duration(a1)
        self.hang_picture()                       # jsr ObjectAnimatePlayerOnHandHang_Init: the first picture, and his level collision
        p.do_level_collision()
        self.code = self.hang
        self.hang()                               # (the asm runs HangLineWackySetAni straight away)

    # ------------------------------------------------------------------------------------------
    def hang(self):
        """HangLineWackySetAni: move along the wire with Sonic, then ObjectAnimatePlayerOnHandHang."""
        p = self.world.sonic
        self.move_on_wire(p)                      # (when he lets go the asm still `jmp`s on into the animation below, in the same frame)
        # ObjectAnimatePlayerOnHandHang: a new picture every 5 frames - but only while the object moves
        if s16(self.x_vel) != 0:
            self.hang_wait = s8(self.hang_wait - 1)
            if self.hang_wait < 0:
                self.hang_wait = HANG_DELAY
                self.hang_picture()
        p.do_level_collision()                    # Sonic_DoLevelCollision

    def hang_picture(self):
        """ObjectAnimatePlayerOnHandHang_Init: the next step of the script (the asm ends it with $FF: start again)."""
        if self.hang_step >= len(HANG_SCRIPT):
            self.hang_step = 0
        frame = HANG_SCRIPT[self.hang_step]
        self.hang_step += 1
        self.world.sonic.frame = "main_%02X" % frame

    def move_on_wire(self, p):
        """SonicMoveOnWackyLine."""
        p.x, p.y = self.x, self.y
        held = p.held
        if not held:                              # tst.b (Ctrl_1_logical).w: nothing held at all
            self.x_vel = 0                        # .StopObjectSonic
            self.move()
            return
        if p.pressed & pad.JUMP:                  # a NEW press of A, B or C
            return self.let_go(p)
        if held & pad.LEFT:
            self.x_vel = -LINE_SPEED
            p.render_flags |= 1                   # bset #0,render_flags(a1): faces left (his status bit is not touched)
        if held & pad.RIGHT:
            self.x_vel = LINE_SPEED
            p.render_flags &= ~1
        # .CheckBounds - the left test compares with 0 (never true); the right end is x + $196
        if (p.x & 0xFFFF) >= ((self.origin_x + TRIGGER_RIGHT) & 0xFFFF):
            if s16(self.x_vel) < 0:               # going back left: free to move
                self.move()
                return
            self.x_vel = 0                        # stopped at the end: object and Sonic on a whole pixel
            self.x_l &= ~0xFFFF
            p.x_vel = 0
            p.x_l &= ~0xFFFF
            p.x, p.y = self.x, self.y
            return
        self.move()

    def let_go(self, p):
        """.JumpFromHangZip"""
        p.set_anim("unfold")
        p.obj_control = 0
        p.y_vel = JUMP_Y_VEL
        p.no_animation = False
        self.x = self.start_x                     # move.w objoff_30(a0),x_pos(a0)
        self.code = self.watch

    def debug_text(self):
        return "WackyHangLine (%04X,%04X) %s x_vel=%d" % (self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__, s16(self.x_vel))
