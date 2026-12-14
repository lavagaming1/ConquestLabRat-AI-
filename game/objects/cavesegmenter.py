"""Object 1B - the cave door (ObjAvzCaveSegmenter, s2.asm 36343).  Act 1 places one, at (36A0, 01F0), subtype $01.

An invisible box, 32 pixels wide and 80 high, in front of a door.  Stand in it and press UP: Sonic is moved to the middle of
the door and plays a short animation (61 frames: he turns his back and walks into the door, getting smaller - frames $16 to $1D
of his main picture set), and then the original REBUILDS THE LEVEL as the next section of the act: the cave.

    subtype   what the door leads to
    $01 ...   CurrentIndoorSection = subtype + 1   (this level's door: section 2, the cave under the desert)
    $FF       the end of the demo (Game_Mode = NOCHAOS)
    $FE       the special stage

What this version does
----------------------
Everything is the original: the box, the UP check, the snap, the 61 frames, Sonic's code being swapped for the door animation and
the door object waiting for it to end.  Then `world.enter_section()` rebuilds the level as the next section of the act - the cave
(levels.py: `sections={2: ...}` of Arid Valley act 1; `Level.for_section`): its own layout, objects, rings, palette and background,
Sonic at the cave's start, the cave's death line, the cave's music (the `indoor` song swap of game/sound.py).  Lives and score stay,
the rings and the time start again, like after any level start.

When there is nothing to go to - the act has no such section (a test zone with a door), or the subtype is $FF (the end of the demo) -
the door says so on the screen and gives Sonic back: the spot he stood on, no speed, in control, his normal picture again.  So the door
can never trap him.  The subtype $FE (the special stage) asks the game for the special stage (`world.special_stage_request`, stage 15):
main.py runs that game mode (game/special/) and the level waits, frozen, where it is; when the stage is over the level goes on with Sonic
back at the door, like after the doors that have nowhere to go.  (Standing in the box with UP still held
does not start it again: let go of UP first.  The original never needed that: the level was gone by then.)

The timing (counted from the frame the door sees UP, T):
    T          door sees UP: Sonic goes to the door, the door's routine becomes SetUpDoorAnimation
    T+1        SetUpDoorAnimation: Sonic's routine becomes the animation, wait = 8, he is moved to the door's x again
    T+2 ...    Sonic's routine runs: AnimateFreeSpecialCuts2 counts the wait down; every table entry shows its frame for
               `wait + 1` frames (the first entry for 1, then 3, 3, 9, 9, 9, 9, 9) and the ninth ends it, in frame T+62
    T+62       the door sees that Sonic's routine has changed, and starts the new section

Things copied from the asm that look odd:
  * the door never unloads: once Sonic has come within $128 pixels it stays for the rest of the level;
  * SolidObjectRange clears Sonic's "pushing" bit (status bit 5) in every frame he is 16 pixels or more away from the door
    sideways - for as long as the door exists.  Nothing in this port reads that bit, so it changes nothing here;
  * the UP check reads the HELD buttons, not a new press; it does nothing in debug fly mode (Debug_placement_mode)
    (and here nothing while Sonic is dying: the original would let a dying Sonic escape through the door);
  * the first 8 frames of the animation show whatever picture Sonic had; the first door picture appears in frame T+10;
  * Sonic's own sprite shows the door pictures - the animation writes `mapping_frame` of Sonic (Shadow Sonic, which used to
    copy it, was removed in stage 8);
  * the asm also puts Sonic's two colours back to what they were (SonicOriginalPallete), clears the dust (the running offset of
    his dust object) and removes the shield (`andi.b #$8E,status_secondary`: all three shields, not the invincibility or the
    shoes).  The palette does not exist in this port; the dust and the shield are done.
"""
from engine.collision import ST_PUSH
from engine.m68k import s16
from game.objbase import GameObject
from game.objects import register
from game import input as pad

RANGE_X = 0x10                 # d2: half the width of the box
RANGE_Y = 0x28                 # d3: half the height
FIRST_WAIT = 8                 # anim_frame_duration, set by SetUpDoorAnimation

# SonicAnimateAvzDoor: (wait, picture).  The picture is the number of a frame of Sonic's main set: $16 is "main_16" in
# assets/sonic/sonic.json.  The last entry is the end marker ($FF).
DOOR_ANIMATION = ((0, 0x16), (2, 0x17), (2, 0x18), (8, 0x19), (8, 0x1A), (8, 0x1B), (8, 0x1C), (8, 0x1D), (8, None))


@register(0x1B)
class CaveSegmenter(GameObject):
    name = "CaveSegmenter"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False                       # it has no picture
        self.wait_code = None                      # ObjWaitPointer: Sonic's routine while the animation runs
        self.came_from = None                      # where Sonic stood when he pressed UP (the original has no such thing)
        self.anim_index = 0                        # V_SonicanimFrame / 6: the table entry that is next
        self.anim_wait = 0                         # anim_frame_duration of Sonic
        self.armed = True                          # False after a section that is not available: UP must be let go first
        self.code = self.watch                     # ObjAvzCaveSegmenter - there is no init routine

    # ------------------------------------------------------------------------------------------
    def watch(self):
        """ObjAvzCaveSegmenter + SolidObjectRange: is Sonic in the box, and is he pressing UP?"""
        w = self.world
        p = w.sonic
        if w.debug.fly or p.dead:                  # Debug_placement_mode: the door does nothing (and a dying Sonic cannot use it)
            return
        if not p.held & pad.UP:
            self.armed = True
        dx = s16(self.x - p.x)
        if dx < 0:
            dx = s16(-dx)
        if dx >= RANGE_X:                          # (a signed compare in the asm)
            p.status &= ~ST_PUSH                   # .NotPushing: bclr #5,status(a1)
            return
        dy = s16(self.y - p.y)
        if dy < 0:
            dy = s16(-dy)
        if dy >= RANGE_Y:
            return
        if p.held & pad.UP and self.armed:         # CaveTriggerLevelSegment
            self.start(p)

    def start(self, p):
        """CaveTriggerLevelSegment: Sonic is taken into the door."""
        self.came_from = (p.x_l, p.y_l, p.status)
        p.x, p.y = self.x, self.y                  # move.w x_pos(a0),Player_1+x_pos / the same for y
        p.dust.not_running()                       # move.w #0,(Sonic_Dust+objoff_48).w
        p.shield = None                            # andi.b #$8E,status_secondary: no shield (its object notices and leaves)
        self.code = self.set_up_animation          # (Sonic is still drawn this frame, at the door: SonicNoDisplay only stops
                                                   # his animation code from running, from his next turn on)

    def set_up_animation(self):
        """SetUpDoorAnimation (the frame after): Sonic's routine becomes the door animation."""
        p = self.world.sonic
        self.anim_index = 0
        self.anim_wait = FIRST_WAIT                # move.w #8,anim_frame_duration(a1)
        p.code = self.sonic_door                   # move.l #SonicAnimateDoorLevSegment,(a1)
        self.wait_code = p.code                    # ObjWaitPointer
        p.x = self.x
        self.code = self.wait_for_animation

    def sonic_door(self):
        """SonicAnimateDoorLevSegment: Sonic's own routine while he goes through the door.  He does not move, and does not
        touch anything: `AnimateFreeSpecialCuts2` counts the frames and changes the picture."""
        p = self.world.sonic
        p.visible = True                           # (he may have been blinking: that code is not running any more)
        self.anim_wait -= 1
        if self.anim_wait >= 0:                    # subq.w #1 / bpl: still waiting
            return
        wait, frame = DOOR_ANIMATION[self.anim_index]
        self.anim_wait = wait
        if frame is None:                          # the end marker: Sonic's routine becomes SonicObjectDisplaySonicDoor,
            p.code = self.sonic_door_done          # which does nothing but load his art
            return
        p.frame = "main_%02X" % frame              # move.w d0,mapping_frame(a0)
        self.anim_index += 1

    def sonic_door_done(self):
        """SonicObjectDisplaySonicDoor: `jmp Sonic_Load_PLC` - nothing else.  (In the original the level is rebuilt in this very
        frame.  If the door has been deleted meanwhile - the debug tools can do that - nobody would ever rebuild it, so
        Sonic is given back.)"""
        p = self.world.sonic
        if not self.alive:
            return self.give_back(p)

    def wait_for_animation(self):
        """ObjChangeLevelSegmenter: has Sonic's routine changed since the animation began?"""
        p = self.world.sonic
        if p.code == self.wait_code:
            return
        sub = self.subtype
        if sub == 0xFF:
            target = "end"
        elif sub == 0xFE:
            target = "special"
        else:
            target = sub + 1                       # CurrentIndoorSection = subtype, then addq #1
        if self.world.enter_section(target):
            return                                 # the new level has been started: this object is gone with the old one
        self.give_back(p)

    def give_back(self, p):
        """Not in the original: that always rebuilds the level.  Sonic comes out of the door where he went in."""
        x_l, y_l, status = self.came_from
        p.x_l, p.y_l = x_l, y_l
        p.x_vel = p.y_vel = p.inertia = 0
        p.status = status
        p.code = p.control
        p.visible = True
        p.reset_position_history()
        p.next_anim = None
        self.armed = False                         # (UP is probably still held)
        self.code = self.watch

    def debug_text(self):
        state = {"watch": "waiting for UP", "set_up_animation": "going in",
                 "wait_for_animation": "door animation %d/%d" % (self.anim_index, len(DOOR_ANIMATION))}.get(
                     self.code.__name__, "?")
        return "CaveSegmenter %02X (%04X,%04X) %s" % (self.subtype, self.x & 0xFFFF, self.y & 0xFFFF, state)
