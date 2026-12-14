"""Object 14 - the hanger zip of the cave (ObjAvzHangerZipObj, s2.asm 35920).  The cave places one, at (0BA8, 01B1).

A handle on a wire.  Touch the handle and Sonic takes hold of it: it slides, slowly first and then fast, down along a line to
the right ($0D2C, $02E6), on along it to ($1285, $02D0), and lets him go there.  Sonic cannot be steered meanwhile; he hangs on
with his hands (the same three pictures as the hang animation, played from a script of its own) and takes the knocks of the
level on the way.  Once the ride is over the handle and its wire break up into flying, flickering pieces and the object is gone for good.

The objects
-----------
    HangerZip    the controller.  It is not drawn.  It moves along the rail, and moves Sonic with it.
    HangerPiece  four of them: the first (frame 0) is the HANDLE, the other three (frame 1) are beads of the wire above it.  They hang
                 from the controller (`dy` = $10, $20, $30, $40 above it) and are blown backwards by the speed: each has an x offset that
                 eases a quarter of the way towards a target every frame.

How the ride goes (the controller's code):
    wait                 DrawZIPHangerAndRespond: Sonic within $20 sideways / $28 up or down of the HANDLE -> he is taken
    start_moving         ZipLineMoveHardcoded:    the first $40 pixels sideways go at a crawl ($80 = half a pixel a frame; the rail
                         target is not looked at, y does not change)
    carry                AvzZipHangerCarryActions: speed follows the distance to the next rail point: y_vel = 8 x the vertical distance
                         (at least $200 when it is not far), x_vel = 8 x the horizontal distance, never more than that 8 x distance
                         (+ the same again when it is under $100).  Within 8 pixels of the point in both directions the controller
                         jumps onto it and takes the next point; the third time it lets Sonic go.
    break_up             HangerZipFlickerRememberState: the pieces become debris, the controller deletes itself.

Sonic while he rides: `obj_control` = 1 (his movement code does not run), `no_animation` (SonicNoDisplay: his animation code does not
run either), his place is the handle's x and the handle's y + $16 every frame, and his picture and level collision are
done by the controller (ObjectAnimatePlayerHanging: a step of the script every 12 frames, then Sonic_DoLevelCollision).
When he is let go: the unfold animation, the speed of the controller as his speed, a little upward (y_vel - $80).

Things copied from the asm that look odd:
  * the table the pieces use for a base sag (`StringsHangerDelays`) is read as BYTES with a step of two, but it holds words, so
    it always gives the high byte, 0: the sag the table was meant to add is never there;
  * the controller does not look at Sonic's speed or state when he touches the handle: a dead Sonic is the only exception here
    (the original would keep putting him on the handle);
  * the object is deleted, not unloaded, so it stays gone until the level restarts.
  * at the grab the original counts Sonic's last animation delay down, whatever it was: the first picture of the script comes up in the same frame
    here, and then every 12 frames (the first one may be later in the original).
"""
from engine.m68k import s8, s16
from game.objbase import GameObject
from game.objects import register, common
from game.solid import ST_PUSH

RAIL_PATH = ((0x0D2C, 0x02E6), (0x1285, 0x02D0), (0xFFFF, 0xFFFF))     # AVZRailPath: where the handle goes (the last row is never used)
RAIL_END = 3                                                           # the value of RailPointIndex that means "that was the last point"
STRING_SWAY = (-0x80, -0x6A, -0x56, -0x44)                             # .StringsData (objoff_36 of the four pieces; the asm lists six words)
STRINGS_HANGER_DELAYS = bytes.fromhex("0028001A000A00040000")           # dc.w $28,$1A,$A,$4,$0 - read as bytes: see the docstring
HANG_SCRIPT = (0x91, 0x91, 0x90, 0x90, 0x90, 0x90, 0x90, 0x90, 0x92, 0x92, 0x92, 0x92, 0x92, 0x92, 0x91, 0x91)     # byte_14522 (then $FF)
HANG_DELAY = 0x0B                                                      # anim_frame_duration: a new step every 12 frames
GRAB_X, GRAB_Y = 0x20, 0x28                                            # SolidObjectRange d2 / d3
START_SPEED = 0x810
HANDLE_DX = 0x21                                                       # the pieces hang $21 pixels right of the controller
HANDLE_TO_SONIC = 0x16                                                 # Sonic hangs this far below the handle
PIECE_PRIORITY = 0x280


@register(0x14)
class HangerZip(GameObject):
    name = "HangerZip"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False                       # the pieces are what you see
        self.pieces = []                           # ChildAddr1 ... 4: the handle first
        self.target_x = self.target_y = 0          # ZipObjectXTarget / YTarget
        self.rail_index = 0                        # RailPointIndex
        self.origin_x = 0                          # ZipObjectOriX
        self.speed_limit = 0                       # ZipObjectSpeedLimit (a word)
        self.speed_capped = 0                      # ZipObjectSpeedCapped
        self.reached = False                       # ReachedDestinationFlag
        self.hang_wait = 0                         # Sonic's anim_frame_duration while he hangs
        self.hang_step = 0                         # his SpriteFrameCount: where the script is
        self.code = self.init

    # ------------------------------------------------------------------------------------------
    def init(self):
        """ObjAvzHangerZipObj: four pieces, the first rail point, the speed limit."""
        w = self.world
        for i in range(4):
            piece = HangerPiece(w, self, i)
            w.objects.add(piece)                   # Create_New_Sprite
            self.pieces.append(piece)
        self.pieces[0].frame = "hanger_0"          # clr.b mapping_frame(a1): the first one is the handle
        self.next_rail_point()
        self.origin_x = self.x
        self.speed_limit = 0x80
        self.code = self.wait

    def next_rail_point(self):
        """NextRailPoint"""
        self.target_x, self.target_y = RAIL_PATH[self.rail_index]
        self.rail_index += 1

    # ------------------------------------------------------------------------------------------
    def wait(self):
        """DrawZIPHangerAndRespond: is Sonic at the handle?  Then MarkObjGone_IncludeChild."""
        w = self.world
        p = w.sonic
        handle = self.pieces[0]
        if not w.debug.fly:
            self.solid_object_range(p, handle.x, handle.y)
        if abs(s16(self.x - p.x)) >= 0x128:        # MarkObjGone_IncludeChild: gone, and the pieces with it
            for piece in self.pieces:
                piece.code = piece.delete
            self.unload()

    def solid_object_range(self, p, handle_x, handle_y):
        """SolidObjectRange: inside the box -> the routine in d1 (AVZZipHangerTrigger).  Outside sideways: Sonic's pushing bit is cleared."""
        if abs(s16(handle_x - p.x)) >= GRAB_X:
            p.status &= ~ST_PUSH
            return
        if abs(s16(handle_y - p.y)) >= GRAB_Y:
            return
        self.grab(p)

    def grab(self, p):
        """AVZZipHangerTrigger: Sonic takes hold."""
        self.code = self.start_moving
        p.set_anim("hang")
        p.obj_control = 1
        p.no_animation = True                      # SonicNoDisplay
        self.hang_step = 0                         # clr.b SpriteFrameCount(a1)
        self.hang_wait = 0
        self.x_vel = START_SPEED
        self.y_vel = 0
        self.animate_player(p)

    # ------------------------------------------------------------------------------------------
    def start_moving(self):
        """ZipLineMoveHardcoded: crawl along for the first $40 pixels."""
        if abs(s16(self.x - self.origin_x)) < 0x40:
            return self.cap_and_move()
        self.code = self.carry
        self.animate_player(self.world.sonic)

    def carry(self):
        """AvzZipHangerCarryActions: the speed follows the distance to the next rail point."""
        d0 = (s16(self.target_y - self.y) << 3) & 0xFFFF
        if d0 < 0x60:                              # cmpi.w #$60,d0 / bhs (unsigned)
            d0 = (d0 + 0x200) & 0xFFFF
        self.y_vel = s16(d0)
        d0 = (s16(self.target_x - self.x) << 3) & 0xFFFF
        self.x_vel = s16(self.x_vel + d0)
        self.speed_limit = d0
        if d0 < 0x100:                             # cmp.w #$100,d6 / bhs (unsigned): close to the point: double it
            self.x_vel = s16(self.x_vel + d0)
            self.speed_limit = (self.speed_limit + d0) & 0xFFFF
        self.cap_and_move()

    def cap_and_move(self):
        """.NoExtraBoost: never faster than the limit; reached the point?  Then move, move Sonic, animate him."""
        p = self.world.sonic
        self.speed_capped = 0
        if (self.x_vel & 0xFFFF) > self.speed_limit:        # cmp.w d2,d1 / bls .NoCap (unsigned)
            self.x_vel = s16(self.speed_limit)
            self.speed_capped = 1
        if abs(s16(self.target_x - self.x)) <= 8 and abs(s16(self.target_y - self.y)) <= 8:
            self.x, self.y = self.target_x, self.target_y   # snap to it, so nothing drifts
            self.next_rail_point()
            if self.rail_index == RAIL_END:
                self.reached = True
                return self.drop_sonic(p)
        self.move()                                         # ObjectMove
        self.update_player_pos(p)
        self.animate_player(p)

    def update_player_pos(self, p):
        """.UpdatePlayerPos: Sonic's x is the handle's, his y is the handle's + $16 (the sub-pixels of y come along)."""
        if p.dead:
            return
        handle = self.pieces[0]
        p.x = handle.x
        p.y_l = handle.y_l + (HANDLE_TO_SONIC << 16)

    def drop_sonic(self, p):
        """.DropSonic: let go.  The pieces break up in the next frame."""
        if not p.dead:
            p.set_anim("unfold")
            p.obj_control = 0
            p.x_vel = self.x_vel
            p.inertia = self.x_vel                          # ground_vel
            p.y_vel = s16(p.y_vel - 0x80)
            p.next_anim = p.anim                            # the animation is not started again: it begins at its first picture
            p.animator.play("unfold", restart=True)
            p.status &= ~ST_PUSH
        p.no_animation = False
        self.code = self.break_up

    def break_up(self):
        """HangerZipFlickerRememberState: the pieces fall apart, the controller goes."""
        for piece in self.pieces:
            piece.code = piece.fall_apart
        self.code = self.delete

    # ------------------------------------------------------------------------------------------
    def animate_player(self, p):
        """ObjectAnimatePlayerHanging: Sonic faces the way the object does, his picture comes from the script, then his level collision."""
        if p.dead:
            return
        flip = self.status & 1
        p.render_flags = (p.render_flags & ~3) | flip
        p.status = (p.status & ~1) | flip
        self.hang_wait = s8(self.hang_wait - 1)             # subq.b #1,anim_frame_duration / bpl
        if self.hang_wait < 0:
            self.hang_wait = HANG_DELAY
            if self.hang_step >= len(HANG_SCRIPT):          # the $FF at the end: start again
                self.hang_step = 0
            value = HANG_SCRIPT[self.hang_step]
            self.hang_step += 1
            p.frame = "main_%02X" % (value - 0x81)          # subi.b #$81 (the asm doubles it: its table counts in words)
        p.do_level_collision()                              # Sonic_DoLevelCollision

    def debug_text(self):
        return "HangerZip (%04X,%04X) %s point %d/%d speed %04X%s" % (
            self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__, self.rail_index, RAIL_END,
            self.x_vel & 0xFFFF, " (capped)" if self.speed_capped else "")


class HangerPiece(GameObject):
    """The handle (frame 0) and the beads of the wire (frame 1): HangerStringsInit / HangerChildStringAction."""
    name = "HangerPiece"

    def __init__(self, world, zip_object, index):
        GameObject.__init__(self, world, zip_object.x, zip_object.y)
        self.sheet = world.assets.sheet("objects/hanger")
        self.parent = zip_object                   # parent3
        self.dy = 0x10 * (index + 1)               # StringsChildDy: how far above the controller
        self.angle = 2 * index                     # angle: which byte of StringsHangerDelays
        self.sway_target = STRING_SWAY[index]      # objoff_36
        self.sway = 0                              # objoff_34: this piece's x offset
        self.frame = "hanger_1"
        self.width = self.height = 0x0C
        self.priority = PIECE_PRIORITY
        self.code = self.init

    def init(self):
        """HangerStringsInit: (the pictures and sizes are set in __init__) the real work starts next frame."""
        self.code = self.act

    def act(self):
        """HangerChildStringAction: hang from the controller, and let the x offset follow the speed."""
        zip_object = self.parent
        self.x = (zip_object.x + HANDLE_DX + self.sway) & 0xFFFF
        self.y = (zip_object.y - self.dy) & 0xFFFF
        base = s8(STRINGS_HANGER_DELAYS[self.angle])
        pull = -self.sway_target
        if not zip_object.speed_capped:
            pull = 0
        d3 = (-0x80 - pull) >> 2
        d0 = base + d3
        d0 = (d0 - self.sway) >> 2
        self.sway = s16(self.sway + d0)

    def fall_apart(self):
        """.StringsDestroyed: from now on it is a flickering piece of debris, thrown out by the table."""
        self.subtype = self.angle & 0xFF
        self.x_vel, self.y_vel = common.indexed_velocity(self.subtype, 0)
        if self.render_flags & 1:
            self.x_vel = s16(-self.x_vel)
        self.code = self.flicker_move

    def flicker_move(self):
        common.flicker_move(self)

    def debug_text(self):
        return "HangerPiece %d (%04X,%04X) sway %d" % (self.angle // 2, self.x & 0xFFFF, self.y & 0xFFFF, self.sway)
