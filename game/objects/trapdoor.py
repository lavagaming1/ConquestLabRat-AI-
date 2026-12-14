"""Objects 0B and 09 - the button and the wooden trap door of the cave (Obj_ButtonAVZDoor, s2.asm 35176, and WoodnVertiTrapDoor, 35313).

The cave (levels.py: section 2 of Arid Valley act 1) places one of each.  Stand on the button and a door of wooden balls,
far away from it, swings open like a drawbridge.

    ButtonDoor $0B       a floor button.  It is a solid box (32 pixels wide, a few high) that you stand on.  The first time
                         Sonic stands on it, it plays a sound, shows its pressed picture and writes a 1 into the "second
                         subtype" byte of every OBJECT LIST ENTRY of id $09 that lies in one room of the level: the room
                         the byte pair ButtonTargetInLayout (x $142C, y $0387) points at - only the high byte of each
                         counts, the room is the 256 x 256 pixel square (x >> 8, y >> 8) = ($14, $03).  It also changes the
                         subtype in its own entry to $FF, so that a button that is created again later starts pressed
                         (and is not a button any more: it only shows the pressed picture).

    WoodenTrapDoor $09   a column of eight wooden balls hanging from its pivot (the object itself; the other seven are
                         objects of their own that this one moves).  While nothing has pressed the button it is a solid
                         wall.  When its entry says that the button was pressed, the door turns: the angle grows by $180 (a byte and a half)
                         per frame until the high byte is $3F, which takes 42 frames and puts the balls on a horizontal line to the right
                         of the pivot - and from the first frame of that it is not solid any more.

What the flag is
----------------
The asm keeps the object list in RAM, and every entry has two bytes the objects may use as they like: the subtype and "second
subtype" (LayoutSubtypeSecondary).  This port's entries (`ObjectEntry`, engine/level.py) have the same two: `subtype` and
`subtype2`, and the second one is what the button writes.  Because the flag lives in the entry and not in the door, it
survives the door being unloaded when Sonic walks away: when he comes back the new door sees the 1, turns from the start (it
begins at angle 0 every time it is created) and is open.  A new level start reads the entries again from the file, so the
door is closed again then - as on the console, where the list is rebuilt too.

Things copied from the asm that look odd:
  * the solid box of the closed door is 54 pixels wide and 254 high ($7F up and $7F down from the pivot), but the balls only
    hang BELOW the pivot, so about half of the wall cannot be seen;
  * the angle that picks the direction of the balls is the byte from BEFORE this frame's addition;
  * the button's search reads the room's entries one too many times (the same `dbf` that the object manager has, see
    game/objmanager.py), so it also looks at the first entry of the next room - there is nothing of id $09 there in the cave;
  * the asm then writes the 1 into one entry more than it found (it reads the next pointer in a list that is still empty, which is
    address 0 = the ROM, and a write there does nothing);
  * the button does not know which door it belongs to.  The room is written into its init code;
  * every time the button is created from its entry it moves 4 pixels down (init adds 4 to y, and unloading writes y back into the
    entry), so a button you leave and come back to again and again sinks into the floor.  The original does exactly that.
"""
from engine.m68k import calc_sine, s16
from game.objbase import GameObject
from game.objects import register
from game.solid import solid_object, STAND_BIT

# --- the button -----------------------------------------------------------------------------------------------
BUTTON_TARGET_X, BUTTON_TARGET_Y = 0x142C, 0x0387        # ButtonTargetInLayoutxpos / ypos (objoff_40 / objoff_42): the high bytes are the room
TARGET_ID = 0x09                                         # `moveq #$9,d4 ; targetted object (woddened bridge)`
BUTTON_HALF_WIDTH = 0x1B                                 # d1 of its SolidObject call
PRESSED_FLAG = 1                                         # what the button writes into the second subtype of the doors

# --- the door -------------------------------------------------------------------------------------------------
BALLS = 7                                                # children (the parent draws the eighth, at the pivot)
ANGLE_STEP = 0x0180
ANGLE_END = 0x3F                                         # the high byte of the angle stops growing when it reaches this
DOOR_HALF_WIDTH = 0x10 + 0x0B                            # width_pixels + $B
DOOR_HALF_HEIGHT = 0x7F                                  # height_pixels: d2 = d3
SPACING_SHIFT = 4                                        # the sine / cosine (+-$100) become +-16 pixels between balls


@register(0x0B)
class ButtonDoor(GameObject):
    name = "ButtonDoor"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/button")
        self.width = 0x10                                   # move.b #$10,width_pixels(a0)
        self.height = 0x20                                  # (the asm never sets it; the sprite builder's vertical margin is about this)
        self.priority = 0x200                               # MacroSetDisplayOb 0,$200
        self.frame = "button_0"
        self.code = self.init

    def init(self):
        """Obj_ButtonAVZDoor: 4 pixels down; a button that was pressed before (subtype with bit 7) is only a picture."""
        self.y = self.y + 4
        if self.subtype & 0x80:                             # tst.b subtype(a0) / bpl
            self.frame = "button_1"
            self.code = self.mark_obj_gone                  # move.l #MarkObjGone,(a0) / rts
            return
        self.code = self.main
        self.main()

    def main(self):
        """Obj_ButtonAVZDoor_Main: a solid box; is Sonic standing on it?"""
        solid_object(self, self.world.sonic, BUTTON_HALF_WIDTH, 1, 2, self.x)
        if self.status & (1 << STAND_BIT):
            self.sonic_is_standing()
        self.mark_obj_gone()

    def sonic_is_standing(self):
        if not self.routine:                                # tst.b routine(a0) / bne .DoneEdit
            self.press()
        self.frame = "button_1"                             # .DoneEdit

    def press(self):
        """FindObjectInLayout, then the `.EditAll` loop, then the button's own entry."""
        w = self.world
        w.set_sfx_slot(0xA8, "SoundA8")                     # move.l #SoundA8,SndDriverSndA8.w ; init sfx
        w.play_sfx("ss_goal")                               # PlaySfxSpecial sfx_SSGoal
        for entry in self.find_object_in_room(BUTTON_TARGET_X >> 8, BUTTON_TARGET_Y >> 8, TARGET_ID):
            entry.subtype2 = PRESSED_FLAG                   # move.b #1,LayoutSubtypeSecondary(a2)
        self.routine = 1
        if self.layout is not None:                         # move.w respawn_addr(a0),d1 / beq
            self.layout.subtype = 0xFF                      # LayoutSubtype(a3) := -routine: a button that is made again starts pressed

    def find_object_in_room(self, room_x, room_y, obj_id):
        """FindObjectInLayout: the entries of id `obj_id` in a room, looking at the same entries the object manager does."""
        objects = self.world.objects
        first, count = objects._room_span(room_x & 0x3F, room_y & objects.y_mask)
        return [e for e in objects.order[first:first + count] if e.id == obj_id]

    def mark_obj_gone(self):
        """MarkObjGone: it is drawn while Sonic is within $128 pixels, and unloads (writing its entry back) when he is not."""
        self.check_onscreen()

    def debug_text(self):
        return "ButtonDoor %02X (%04X,%04X) %s" % (self.subtype, self.x & 0xFFFF, self.y & 0xFFFF, "pressed" if self.routine or self.subtype & 0x80 else "up")


@register(0x09)
class WoodenTrapDoor(GameObject):
    name = "WoodenTrapDoor"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/springvine")
        self.width, self.height = 0x10, DOOR_HALF_HEIGHT    # width_pixels / height_pixels
        self.priority = 0x200
        self.frame = "vine_1"                               # mapping frame 1 of Map_SOZSpringVine, palette line 0
        self.angle = 0                                      # TrapDoorAngle (objoff_44), a word - its high byte is the angle
        self.balls = []                                     # objoff_2E ...: the seven objects that are the rest of the door
        self.code = self.init

    def init(self):
        """WoodnVertiTrapDoor: make the seven balls; the turning code starts in the next frame."""
        w = self.world
        for _ in range(BALLS):
            ball = TrapDoorBall(w, self.x, self.y)
            w.objects.add(ball, after=self)                 # Create_New_Sprite3
            self.balls.append(ball)
        self.code = self.rotate

    def rotate(self):
        """WoodTrapRotate"""
        angle = (self.angle >> 8) & 0xFF
        if angle < ANGLE_END:                               # cmpi.b #$3F,d0 / bhs .StopAddingToAngle
            pressed = True
            if self.layout is not None:                     # move.w respawn_addr(a0),d2 / beq .NotFromLayout
                pressed = bool(self.layout.subtype2)        # tst.b LayoutSubtypeSecondary(a3): has a switch been pressed?
            if pressed:
                if self.layout is not None:
                    self.subtype = 1                        # move.b #1,subtype(a0): from now on it is not solid
                self.angle = (self.angle + ANGLE_STEP) & 0xFFFF
        sin, cos = calc_sine(angle)                         # (the angle from before the addition)
        dx, dy = sin >> SPACING_SHIFT, cos >> SPACING_SHIFT
        x, y = self.x, self.y
        for ball in self.balls:                             # each ball is one step further from the pivot than the one before
            x = (x + dx) & 0xFFFF
            y = (y + dy) & 0xFFFF
            ball.x, ball.y = x, y
        if not self.subtype:
            solid_object(self, self.world.sonic, DOOR_HALF_WIDTH, DOOR_HALF_HEIGHT, DOOR_HALF_HEIGHT, self.x)
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128:  # TrapDoorChkScreen
            for ball in self.balls:
                ball.code = ball.delete                     # move.l #DeleteObject,(a1)
            self.unload(remember_position=False)            # RememberObjPreviousState -> MacroMarkObjNoUpdate -> DeleteObject

    def debug_text(self):
        return "WoodenTrapDoor %02X (%04X,%04X) angle=%02X%s" % (self.subtype, self.x & 0xFFFF, self.y & 0xFFFF, self.angle >> 8,
                                                                 " (open)" if self.subtype else "")


class TrapDoorBall(GameObject):
    """One of the seven balls (WoodTrapDoorInit): it only shows a picture; the door puts it where it belongs, every frame."""
    name = "TrapDoorBall"

    def __init__(self, world, x, y):
        GameObject.__init__(self, world, x, y)
        self.sheet = world.assets.sheet("objects/springvine")
        self.width = self.height = 0x2C
        self.priority = 0x200
        self.frame = "vine_1"
        self.code = self.rest

    def rest(self):
        pass                                                # .return: rts

    def debug_text(self):
        return "TrapDoorBall (%04X,%04X)" % (self.x & 0xFFFF, self.y & 0xFFFF)
