"""Object 95 - the sandworm of the cave (Obj_Sandworm, s2.asm 69633).  Cave section 2 of Arid Valley act 1 places four of them in a row.

A worm that lives in the sand floor and jumps out of it - over and over, from one side to the other.  It is made of

    Sandworm      the head.  An enemy while it is in the air ($0B): jump or roll into it and it pops.
    WormBall      five balls behind it (made by the head when it starts).  They hurt ($8B) while they are in the air and can not
                  be destroyed.  They are the head's children: when the head is destroyed - or leaves, because Sonic went away -
                  they fall apart and fly off, flickering (the same debris the caterpillars make).
    SandPuff      eight little sand mounds the head puts on the ground in front of its jump.
    SandSplash    three columns of sand the head throws up where it leaves the sand and where it dives in again.

Every part of the worm - the head and each ball - runs the SAME small program (the asm gives them one routine table):

    wait 128 frames  ->  jump  ->  land  ->  wait 64 frames  ->  turn round  ->  wait 128 frames ...

    jump      the part first moves 96 pixels sideways AT ONCE (to the left, or to the right when it is mirrored), then flies at
              2 pixels a frame in that direction with a hop: 4 pixels a frame up to begin with and a gravity of $20 (8.8) per
              frame, so it comes down after 65 frames, 130 pixels further on.  It is dangerous from the first frame of the jump.
    land      as soon as it is back at the height it jumped from (the asm remembers it in objoff_3A) it snaps to exactly that
              height and is harmless again.

The balls do not follow the head, they only run the same program LATER: ball number n waits 6 * (n + 1) frames before its first
wait even starts, so each one jumps 6 frames after the one in front of it and, flying at 2 pixels a frame, ends up 12 pixels behind
it.  That is the worm.  (The pop of 96 pixels is hidden by the sand splash.)  While the worm waits - in the sand - nothing of it can
be touched.

The head also makes the sand effects:
    * at the start of each wait: 8 puffs.  Puff n is made at the head, 8 pixels up, then put n * 8 pixels to the side the worm is going
      to jump to, and waits n * 8 frames before it starts: it rises 8 pixels in 16 frames (a half pixel a frame, animated), sinks
      8 pixels in 32 frames and is gone.  So a wave of sand runs ahead of the worm.
    * at the start of the jump and when it lands: 3 splashes (at the head's x - 4, x and x + 4, 4 pixels below it).  They wait 0, 4
      and 8 frames, shoot up for 8 frames (4 pixels a frame), shake up and down by 8 pixels every frame for 24 frames and then
      show two more pictures and are gone.

The art: the head and the ball use palette line 0 of the sheet ("sandworm_N"), the puffs and the splashes use palette line 2
("sandworm_N@2" - the sand).

Things copied from the asm that look odd:
  * the object only looks at how far Sonic is sideways (Sprite_CheckDeleteTouchNoUpdate): 296 pixels or more and the head is
    removed - without remembering where it was.  The place in the object list stays what Objects.bin says, so when Sonic comes back
    there is a new head and a new set of balls at the start place, waiting;
  * the worm is drawn all the time, also while it waits: it is hidden by the sand tiles that are in front of it, not by the object (so
    only what sticks out of the sand shows - the feelers of the head.  The port's "white shape" trick for objects behind a layer is
    switched off for all of its parts: `silhouette = False`);
  * the mirror flag is turned round at every landing by every part - separately - and a ball copies the head's flag only when it is made;
  * the sounds of the splashes are commented out in the asm: there are none.
"""
from engine.m68k import s16
from game.objbase import GameObject
from game.objects import register, common

HEAD_COLLISION = 0x0B                  # `move.b #$B,collision_flags` (enemy, box $B): the head, in the air
BALL_COLLISION = 0x8B                  # `move.b #-$75,collision_flags` (hurts, box $B): a ball, in the air
BALLS = 5                              # ChildObjDat_8ED66: 4 + 1 children
PUFFS = 8                              # ChildObjDat_8ED6C: 7 + 1
SPLASHES = 3                           # ChildObjDat_8ED74: 2 + 1
WAIT_BEFORE_JUMP = 0x7F                # objoff_2E: 128 frames (the callback runs on the 128th call of Obj_Wait)
WAIT_AFTER_LANDING = 0x3F              # 64 frames
JUMP_SIDEWAYS = 0x60                   # pixels it pops to the side when the jump starts
JUMP_X_SPEED = 0x200                   # 8.8: 2 pixels a frame
JUMP_Y_SPEED = -0x400                  # 8.8: 4 pixels a frame up
GRAVITY = 0x20                         # MoveSprite_LightGravity

# the animation scripts: (delay, picture, picture, ..., $FC = start again)       - Animate_RawNoSST
JAW_SCRIPT = bytes([9, 0, 2, 0xFC])    # byte_8ED8C: the head opens and closes its jaw every 10 frames (it starts with the OPEN one)
BALL_SCRIPT = bytes([0x7E, 1, 1, 0xFC])  # byte_8ED90: the ball: always picture 1
PUFF_SCRIPT = bytes([1, 3, 4, 0xFC])   # byte_8ED88
SPOUT_SCRIPT = bytes([1, 5, 6, 0xFC])  # byte_8ED94
# (picture, delay) pairs and a code at the end: $F4 = "do what objoff_34 says" (delete the splash)   - Animate_RawNoSSTMultiDelay
SPLASH_END_SCRIPT = bytes([7, 3, 7, 3, 8, 5, 0xF4, 0])      # byte_8ED98


def pic(frame, line=0):
    """The name of a picture in the sheet: the sheet has every picture twice, in palette line 0 and (name@2) in palette line 2."""
    return "sandworm_%d" % frame if line == 0 else "sandworm_%d@%d" % (frame, line)


# ----------------------------------------------------------------------------------------------------
class WormPart(GameObject):
    """The jump program the head and the balls share: loc_8EACC (wait), loc_8EAAA, loc_8EAD2 (start the jump), loc_8EB2E (in the air),
    loc_8EB7E (turn round)."""
    name = "WormPart"
    is_head = False                    # the asm's bit 7 of objoff_38
    silhouette = False                 # the worm lives BEHIND the sand: there it is simply hidden, not a white shape (game/objbase.py)

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/sandworm")
        self.frame = None                  # picked by the first run, like the asm's SetUp_ObjAttributes
        self.map_frame = 0                 # mapping_frame
        self.priority = 0x180
        self.width, self.height = 8, 8
        self.timer = 0                     # objoff_2E: Obj_Wait counts it down
        self.next_code = None              # objoff_34: what Obj_Wait runs when the timer has run out
        self.ground_y = 0                  # objoff_3A: the height the jump started at
        self.script = JAW_SCRIPT           # objoff_30
        self.raw_index = 0                 # objoff_23 / 24: where Animate_Raw is in its script
        self.raw_timer = 0

    # ---- the routines ----------------------------------------------------------------------------
    def wait(self):
        """loc_8EACC = Obj_Wait: count down; when it goes below zero run `next_code`."""
        self.timer -= 1
        if self.timer < 0:
            self.next_code()

    def start_wait(self):
        """loc_8EAAA: the 128 frames before the jump.  (The head also makes its eight puffs.)"""
        self.timer = WAIT_BEFORE_JUMP
        self.next_code = self.start_jump
        if self.is_head:
            self.make_puffs()

    def start_jump(self):
        """loc_8EAD2: dangerous from now on; 96 pixels to the side at once; up and away."""
        self.code = self.jump
        self.collision_flags = HEAD_COLLISION if self.is_head else BALL_COLLISION
        self.ground_y = self.y
        self.y_vel = JUMP_Y_SPEED
        dx, vx = -JUMP_SIDEWAYS, -JUMP_X_SPEED
        if self.render_flags & 1:                        # mirrored: the other way
            dx, vx = -dx, -vx
        self.x = self.x + dx                             # add.w d0,x_pos(a0): the sub-pixels stay
        self.x_vel = vx
        if self.is_head:
            self.make_splashes()

    def jump(self):
        """loc_8EB2E: animate, move with a light gravity, and land when it is back at the height it came from."""
        self.animate()
        self.move_light_gravity()
        if (self.ground_y & 0xFFFF) > (self.y & 0xFFFF):   # `cmp.w y_pos,d0 / bhi`: the ground is still below it
            return
        self.code = self.wait
        self.collision_flags = 0
        self.y = self.ground_y
        self.timer = WAIT_AFTER_LANDING
        self.next_code = self.turn_round
        if self.is_head:
            self.make_splashes()

    def turn_round(self):
        """loc_8EB7E: the other way next time, and wait again."""
        self.code = self.wait
        self.render_flags ^= 1                           # bchg #0,render_flags(a0)
        self.start_wait()

    # ---- helpers of the S3K library ------------------------------------------------------------------
    def animate(self):
        self.map_frame = common.animate_raw(self, self.script, self.map_frame)
        self.frame = pic(self.map_frame)

    def move_light_gravity(self):
        """MoveSprite_LightGravity: the position moves with the speed it had BEFORE the gravity is added."""
        self.x_l += s16(self.x_vel) << 8
        old = s16(self.y_vel)
        self.y_vel = s16(self.y_vel + GRAVITY)
        self.y_l += old << 8

    # ---- the children the head makes ------------------------------------------------------------------
    def make_puffs(self):
        """CreateChild3_NormalRepeated (ChildObjDat_8ED6C): 8 puffs at the head, 8 pixels up."""
        for i in range(PUFFS):
            self.world.objects.add(SandPuff(self.world, self, 2 * i, self.x, self.y - 8))

    def make_splashes(self):
        """CreateChild1_Normal (ChildObjDat_8ED74): 3 splashes, 4 pixels below the head, at -4, 0 and +4."""
        for i, dx in enumerate((0, -4, 4)):
            self.world.objects.add(SandSplash(self.world, self, 2 * i, self.x + dx, self.y + 4))


# ----------------------------------------------------------------------------------------------------
@register(0x95)
class Sandworm(WormPart):
    """Obj_Sandworm: the head."""
    name = "Sandworm"
    is_head = True

    def init(self):
        """loc_8EA88: set up, make the five balls (CreateChild6_Simple), start waiting."""
        self.render_flags |= 4                            # SetUp_ObjAttributes
        self.map_frame = 0
        self.frame = pic(0)
        self.collision_flags = 0
        self.width, self.height = 8, 0xC
        self.script = JAW_SCRIPT
        self.code = self.wait
        for i in range(BALLS):
            ball = WormBall(self.world, self, 2 * i)
            self.world.objects.add(ball)
            ball.draw_slot = self.slot + (i + 1) / 16.0   # the head was set up first, so it is in front; each ball behind the one before
        self.start_wait()

    def update(self):
        """Obj_Sandworm: the routine, then Sprite_CheckDeleteTouchNoUpdate."""
        self.code()
        if self.alive and not self.status & 0x80:
            self.check_delete_touch()

    def check_delete_touch(self):
        """Sprite_CheckDeleteTouchNoUpdate (s2.asm 38192): within $128 pixels of Sonic (sideways only) it stays - it is in the touch list
        (it has a collision size) and drawn.  Further away it is marked, the entry in Objects.bin may make it again (with the
        position the FILE says: MacroMarkObjNoUpdate), and it deletes itself the next time it runs."""
        if abs(s16(self.x - self.world.sonic.x)) < 0x128:
            return
        if self.layout is not None:
            self.layout.loaded = False
        self.status |= 0x80
        self.code = self.delete

    def debug_text(self):
        return "Sandworm (%04X,%04X) %s" % (self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)


# ----------------------------------------------------------------------------------------------------
class WormBall(WormPart):
    """loc_8EB8E: one of the five balls.  The same program as the head, but it hurts instead of being an enemy, and it does not
    make anything."""
    name = "WormBall"

    def __init__(self, world, head, subtype):
        WormPart.__init__(self, world, head.x, head.y, subtype)   # (made at the head's place: CreateChild6_Simple)
        self.parent = head                                # parent3: $46

    def init(self):
        """loc_8EBAC: wait 3 * subtype + 6 frames, then begin the ordinary program."""
        self.render_flags |= 4
        self.map_frame = 1
        self.frame = pic(1)
        self.collision_flags = 0
        self.width, self.height = 8, 8
        self.script = BALL_SCRIPT
        self.render_flags &= ~1                           # Change_FlipXUseParent: the head's mirror flag, once
        if self.parent.render_flags & 1:
            self.render_flags |= 1
        self.timer = 3 * self.subtype + 5
        self.next_code = self.start_wait
        self.code = self.wait

    def update(self):
        """loc_8EB8E: the routine, then Child_DrawTouch_Sprite_FlickerMove."""
        self.code()
        if self.alive and not self.status & 0x80:
            self.check_parent()

    def check_parent(self):
        """Child_DrawTouch_Sprite_FlickerMove (s2.asm 68529): while the head lives, the ball is in the touch list (it has a collision size).
        When the head is destroyed or gone (its status bit 7) the ball turns into flickering debris: no more collision, a speed
        from the table of the debris, picked by its subtype - the table of Set_IndexedVelocity, read from its first entry (d0 = 0)."""
        if not self.parent.status & 0x80:
            return
        self.status |= 0x80
        self.collision_flags = 0
        self.x_vel, self.y_vel = common.indexed_velocity(self.subtype, 0)
        if self.render_flags & 1:
            self.x_vel = s16(-self.x_vel)
        self.code = self.flicker_move

    def flicker_move(self):
        """Obj_FlickerMove"""
        common.flicker_move(self)

    def debug_text(self):
        return "WormBall %d (%04X,%04X) %s" % (self.subtype // 2, self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)


# ----------------------------------------------------------------------------------------------------
class SandEffect(GameObject):
    """What the puffs and the splashes have in common: they are drawn with palette line 2 (the sand), have no collision and live
    on their own (they do not look at the head at all, after they are made)."""
    name = "SandEffect"
    silhouette = False                 # (they start inside the sand too)

    def __init__(self, world, head, subtype, x, y):
        GameObject.__init__(self, world, x, y, subtype)
        self.sheet = world.assets.sheet("objects/sandworm")
        self.frame = None
        self.map_frame = 0
        self.parent = head
        self.timer = 0                     # objoff_2E
        self.next_code = None              # objoff_34
        self.script = None                 # objoff_30
        self.raw_index = 0
        self.raw_timer = 0

    def wait(self):
        """Obj_Wait"""
        self.timer -= 1
        if self.timer < 0:
            self.next_code()

    def animate(self):
        self.map_frame = common.animate_raw(self, self.script, self.map_frame)
        self.frame = pic(self.map_frame, 2)

    def go_delete(self):
        """Go_Delete_Sprite: it is deleted the next time it runs."""
        self.status |= 0x80
        self.code = self.delete


class SandPuff(SandEffect):
    """loc_8EBE2: a mound of sand that bobs up and down once and goes."""
    name = "SandPuff"

    def init(self):
        self.render_flags |= 4
        self.map_frame = 3
        self.frame = pic(3, 2)
        self.priority = 0x100                              # in front of the worm
        self.width, self.height = 8, 4
        self.code = self.wait
        self.next_code = self.start_rise
        offset = self.subtype << 2                         # 4 pixels a subtype step: 0, 8, ... 56
        # to the right when the head is mirrored, to the left when it is not
        self.x = self.x + (offset if self.parent.render_flags & 1 else -offset)
        self.timer = offset - 1                            # waits as many frames as it is pixels away
        self.wait()                                        # (the asm falls straight into Obj_Wait)

    def start_rise(self):
        """loc_8EC22"""
        self.code = self.rise
        self.script = PUFF_SCRIPT
        self.y_vel = -0x80
        self.timer = 0xF
        self.next_code = self.start_sink

    def rise(self):
        """loc_8EC46: animate, move, count."""
        self.animate()
        self.move()                                        # MoveSprite2
        self.wait()

    def start_sink(self):
        """loc_8EC5E: the same routine, going down for twice as long."""
        self.y_vel = 0x40
        self.timer = 0x1F
        self.next_code = self.go_delete


class SandSplash(SandEffect):
    """loc_8EC74: a column of sand that shoots up, shakes and fades."""
    name = "SandSplash"

    def init(self):
        """loc_8EC92"""
        self.render_flags |= 4
        self.map_frame = 5
        self.frame = pic(5, 2)
        self.priority = 0x200                              # behind the worm
        self.width, self.height = 4, 0x10
        self.timer = self.subtype * 2                      # the three start 0, 4 and 8 frames apart
        self.next_code = self.start_rise
        self.code = self.wait
        self.wait()                                        # (falls into Obj_Wait, like the puff)

    def start_rise(self):
        """loc_8ECB6"""
        self.code = self.rise
        self.script = SPOUT_SCRIPT
        self.y_vel = -0x400
        self.timer = 7
        self.next_code = self.start_shake

    def rise(self):
        """loc_8ECDA: 8 frames up."""
        self.animate()
        self.move()
        self.wait()

    def start_shake(self):
        """loc_8ECEC"""
        self.code = self.shake
        self.timer = 0x17
        self.next_code = self.start_fade

    def shake(self):
        """loc_8ED02: every frame 8 pixels down or up, by whether the countdown is odd (`btst #0,$2F(a0)`)."""
        self.y = self.y + (8 if self.timer & 1 else -8)
        self.animate()
        self.wait()

    def start_fade(self):
        """loc_8ED1E: the last two pictures, each with its own time, then it deletes itself."""
        self.code = self.fade
        self.raw_timer = 0
        self.raw_index = 0
        self.script = SPLASH_END_SCRIPT
        self.next_code = self.go_delete

    def fade(self):
        """loc_8ED3E: Animate_RawMultiDelay"""
        self.map_frame = common.animate_raw_multi_delay(self, self.script, self.map_frame, self.next_code)
        self.frame = pic(self.map_frame, 2)
