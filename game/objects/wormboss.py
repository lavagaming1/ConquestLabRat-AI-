"""Object 19 - the worm boss of Arid Valley act 2 (ObjDustHillCaterPillarBoss, s2.asm 55180 - 55950).

The boss is a tower of five balls and a head.  It is a work in progress in the original (the comments call it "dust hill boss with nik
idea"), and this is a port of what the asm DOES.  One object id makes everything: the object in Objects.bin is the MAIN object, and it
creates the rest when its turn comes.

    main        sits on the ground at the place Objects.bin gives it (x $21C1, y $41D).  It is only the centre the others move around;
                the asm's own routine for it (SnadWormHopUP) is the one that looks for Sonic hitting a ball.
    5 segments  WormSegment.  Each one chases a point on an arc around the main object: the point is (-sin, -cos) of an angle times the
                segment's radius ($2C, $50, $74, $98, $BC pixels), so the five balls make a tower.  The angle grows by 3 a frame (a
                byte) and the point sways from right to left and jumps back every 85 frames.  A segment moves a 32nd of the way to its
                point in x and a 4th in y each frame, so it follows with a delay.  The last one has the spiked tip (frame $A).
    head        WormHead   the face.  It is the only thing that counts hits: 8 of them, then the boss is beaten.
    jaw         WormJaw    opens and shuts and every 135 frames spits two balls at Sonic (unless he is right under it)
    Eggman      WormEggman sits in his dome on top; his face changes while the head is hit, and when the boss is beaten
    The three parts hang off the LAST segment (offsets $18/2, $14/-$10 and 8/$28 from it), mirrored when the segment is.

The fight, as the code of the main object goes through it
-------------------------------------------------------
  1. The first frame is the "level event" (LevelEventsWormBoss): the camera is locked to a 48 pixel wide strip that starts $B0 pixels
     right of where it is, its lowest allowed place is moved to $348 (see Camera._follow_target_max_y - it creeps there 2 pixels a frame)
     and the boss song plays.
  2. The HUD slides $80 pixels out to the left, one pixel a frame (BossObjectMoveHud): 128 frames in which nothing else happens.
     (The original also waits for its art to be decompressed first; the port has it ready, so that wait - a frame or two - is not there.)
  3. The palette's second line is replaced by the boss's own (PalLoad_Line1 with the second line of PalleteWormEggMan), the five segments
     and the three head parts are made, and the fight begins.
  4. SnadWormHopUP: every frame, for each segment from the lowest up, Sonic is tested against a box of its own (ObjectCustomCollsion):
     x from 58 pixels left to 8 pixels right of the segment, y from 64 pixels above to 8 below.  The test only looks every 9th frame
     (each segment counts 8 frames down in between, WormBossInvunrable).  A segment starts with a counter of $7E and every look that finds
     Sonic adds 1: the second one makes it $80 - negative - and the segment explodes.  (Touching a segment does NOT hurt Sonic.)
  5. SandWormBallExpload: that segment falls away (ObjSnakePartFallRemember: gravity, flickering, and it stops for good when it is $128
     pixels from Sonic sideways or a long way below the screen), Sonic's speed is turned round (he bounces off), the segments ABOVE it all
     take its radius (the tower is only as tall as the break), the collapse sound plays, and the main object sinks at 2 pixels a frame.
  6. SandWormWaitThenRepostion: after 128 frames the sinking slows ($90 less every frame) and when it would turn round the main object
     throws up an EGG BOMB (it rises 32 frames, then explodes into two harmful sparks - Sparkle_Object - a ring Sonic can take, and a
     puff of smoke), jumps $1A0 pixels sideways (to the left, then back, then left again ...), and gives every segment its tower back:
     the radius, the angle 0, the mirror flag turned round.
  7. SandWormRiseDown: 54 frames later the main object is put back to its height with a jump (the segments, which chase it, shoot up
     after it) and the hunt for Sonic's hits starts again.
  8. Eight hits on the HEAD end it (a hit is Sonic rolling or jumping into it; it is safe for 32 frames after each, and its white flashes
     black - Boss_HandleHits).  The segments wiggle sideways, the main object makes a smoke puff every 8 frames for 17 puffs (each
     20 pixels higher than the last), then the pieces fall away flickering, and 32 frames later the original ends the demo (Game_Mode =
     NOCHAOS).  The port shows the "end of the demo" notice, like the cave's last door, and carries on.

Things copied from the asm that look odd
----------------------------------------
  * the segments have no touch box, the head is the only part Sonic can hurt or be hurt by (apart from the spit and the sparks);
  * the whole tower is made of the same sprite, mirrored: the mirror flag flips with every rebuild, which turns the head round to the
    other side of the last segment;
  * the sideways jump of $1A0 pixels is bigger than the arena (the camera is held in a 48 pixel strip, the picture is 320 wide), so every
    other time the worm comes up where it can not be seen - the segments cross the screen on their way, chasing the main object;
  * after the main object has started the explosions, nothing draws it, so the ball at the bottom of the tower vanishes at the first hit;
  * the jaw does not shoot when Sonic is less than $18 pixels from it sideways;
  * what the worm's palette does to everything else: PalLoad_Line1 writes over line 1 of the whole level's palette (the level tiles that use
    that line change colour), and the hit flash toggles one colour of it every frame.  The port does that for the level's tiles and for
    the boss's own pictures (assets/objects/wormboss: "<frame>_flash"); the other sprites that use line 1 (rings, the red spring ...) are
    pictures drawn in advance with the level's colours and keep them;
  * the tower is tested against Sonic at most every 9th frame, so a quick touch can go by without counting;
  * RandomNumber's seed is only moved by the objects of this port that ask for random numbers, so the smoke puffs are not at the same
    places as in the original run.
  * Sonic in the tunnel (the way act 2 starts) has no touch response, so he can not hit this boss or be hurt by it: test the fight with an
    ordinary Sonic (a level spec with tunnel_start=None).
"""
import struct

from engine.level import read_palette
from engine.m68k import calc_sine, s16
from game.objbase import GameObject
from game.objects import register, common
from game.objects.explosion import Explosion
from game.objects.flyingworm import ThrownRing

# --- the numbers of the asm ---------------------------------------------------------------------------------------------------
LOCK_RIGHT_OF_CAMERA = 0xB0          # LevelEventsWormBoss: Camera_Min_X_pos = Camera_X_pos + $B0 ...
LOCK_WIDTH = 0x30                    # ... and Camera_Max_X_pos = that + $30
TARGET_MAX_Y = 0x348                 # Camera_target_max_Y_pos
HUD_SLIDE = 0x80                     # BossObjectMoveHud: d2
SEGMENT_RADII = (0x2C, 0x50, 0x74, 0x98, 0xBC)      # 8 + $24 each, from the first to the last
SEGMENT_X_RADIUS, SEGMENT_Y_RADIUS = 0x3A, 0x40
START_COUNTER = 0x7E                 # WormHitCounter: the 2nd hit that is seen makes it $80
HEAD_HITS = 8                        # boss_hitcount2
HEAD_COLLISION = 0x0F
HEAD_INVULNERABLE = 0x20
PARTS = (("head", 0x18, 2), ("jaw", 0x14, -0x10), ("eggman", 8, 0x28))       # JawAndEggmanAttribute: child_dx, ChildTrackedY
SHOT_Y_VELOCITIES = (0x100, 0x200)   # FixedSnakeProjectile
SHOT_WAIT = 0x60
SNAKE_PATTERN = (0x1A0, -0x1A0, 0xFFFF)             # SnakePattrensIndex (the third entry means "start again")
SPARK_COLLISION = 0x87

# PalleteWormEggMan, the second line (HPZ/WormBoss/Palette.bin, bytes $20-$3F): written over line 1 of the level's palette
WORM_LINE_1 = read_palette(struct.pack(">16H", 0x000E, 0x0EEE, 0x008C, 0x004A, 0x0026, 0x0222, 0x00EE, 0x0088,
                                       0x0C68, 0x0A24, 0x0622, 0x0EEE, 0x0ECC, 0x0CAA, 0x0866, 0x0644))
FLASH_COLOUR = 16 + 1                # Normal_palette_line2 + 2: colour 1 of line 1
BLACK, WHITE = (0, 0, 0), (255, 255, 255)


def flash_suffix(world):
    """"_flash" while the hit flash has colour 1 of line 1 black: the pictures were drawn twice, with it white and black."""
    return "_flash" if world.palette_patches.get(FLASH_COLOUR) == BLACK else ""


def worm_frame(world, number):
    return "worm_%d%s" % (number, flash_suffix(world))


# ====================================================================================================================================
@register(0x19)
class WormBoss(GameObject):
    name = "WormBoss"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False                      # nothing draws it until SnadWormHopUP does
        self.code = self.start
        self.segments = []                        # SandWormChildOffsets: the five balls, lowest first
        self.parts = {}                           # head / jaw / eggman
        self.saved_y = 0                          # SandWormSavedYPostion (the asm keeps it in x_vel)
        self.timer = 0                            # ObjTimer, a word (its low byte is the explosion counter after the defeat)
        self.pattern = 0                          # routine: which sideways jump of SnakePattrensIndex is next (0, 2, 4 in the asm)
        self.hud_target = 0
        self.width = self.height = 0x70

    # ---- level event + start up ---------------------------------------------------------------------------------------
    def start(self):
        """ObjDustHillCaterPillarBoss + LevelEventsWormBoss: lock the camera, start the song."""
        w = self.world
        cam = w.camera
        cam.min_x = (cam.x + LOCK_RIGHT_OF_CAMERA) & 0xFFFF
        cam.max_x = cam.min_x + LOCK_WIDTH
        cam.target_max_y = TARGET_MAX_Y
        w.play_sfx("boss_music")
        self.code = self.begin

    def begin(self):
        """.DoneInitCamera, ObjSandWormWait: (the art is queued and waited for here in the original) and then the HUD starts to slide."""
        self.hud_target = self.world.hud_shift + HUD_SLIDE      # BossObjectMoveHud: where HudLastXpost has to get to
        self.code = self.slide_hud

    def slide_hud(self):
        """ObjHudSlidPositionChk: one pixel a frame; the frame it has arrived only hands over to the next routine."""
        w = self.world
        if w.hud_shift < self.hud_target:
            w.hud_shift += 1
            return
        self.code = self.make_boss

    def make_boss(self):
        """ObjBossWormInitActual"""
        w = self.world
        for i, rgb in enumerate(WORM_LINE_1):                   # PalLoad_Line1
            w.palette_patches[16 + i] = rgb
        self.sheet = w.assets.sheet("objects/wormboss")
        self.frame = worm_frame(w, 9)
        self.priority = 0x300
        self.status = self.render_flags & 3
        for radius in SEGMENT_RADII:                            # .CreateBodySegments
            seg = WormSegment(w, self, radius)
            w.objects.add(seg, after=self)
            self.segments.append(seg)
        last = self.segments[-1]
        last.last = True                                        # move.b #$A,mapping_frame(a1)
        for name, dx, dy in PARTS:                              # .CreateHeadSprites (Create_New_Sprite3.loop: after the last segment)
            part = {"head": WormHead, "jaw": WormJaw, "eggman": WormEggman}[name](w, self, last, dx, dy)
            w.objects.add(part, after=last)
            self.parts[name] = part
        self.timer = 4
        self.y_vel = -0x600                                     # (nothing uses it before SandWormBallExpload sets it again)
        self.code = self.hop_up

    # ---- the fight -------------------------------------------------------------------------------------------------------
    def hop_up(self):
        """SnadWormHopUP: is Sonic inside one of the balls?"""
        sonic = self.world.sonic
        self.visible = False                                    # (the asm only draws at the very end: a frame that leaves early is not drawn)
        for i, seg in enumerate(self.segments):
            if seg.hit_counter == 0:                            # ObjnegateSonicSpeed (nothing leaves a counter at 0 for a frame to see)
                sonic.x_vel, sonic.y_vel = s16(-sonic.x_vel), s16(-sonic.y_vel)
                seg.hit_counter = 1
                return
            seg.hit_counter = (seg.hit_counter + seg.custom_collision(sonic)) & 0xFF
            if seg.hit_counter & 0x80:                          # tst.b / bmi: it went past $7F
                return self.segment_explodes(seg, i)
        self.frame = worm_frame(self.world, 9)
        self.visible = True                                     # jmp Draw_Sprite

    def segment_explodes(self, seg, index):
        """SandWormBallExpload"""
        w = self.world
        sonic = w.sonic
        seg.code = seg.fall                                     # ObjSnakePartFallRemember
        seg.hit_counter = 0
        sonic.x_vel, sonic.y_vel = s16(-sonic.x_vel), s16(-sonic.y_vel)
        for above in self.segments[index + 1:]:                 # .loopReArangeBalls: the pieces above get the radius of the one that broke
            above.radius = seg.radius                           # (the asm's loop also writes once to the address in a word of the main object
                                                                #  that holds 0, i.e. into the ROM: nothing)
        self.code = self.wait_to_sink
        self.saved_y = self.y                                   # SandWormSavedYPostion
        self.timer = 0x80
        self.y_vel = 0x200
        w.play_sfx("collapse")

    def wait_to_sink(self):
        """SandWormWaitThenRepostion"""
        w = self.world
        self.visible = False                                    # (no Draw_Sprite in this routine)
        self.y_l += s16(self.y_vel) << 8                        # do_ymove
        self.timer -= 1
        if self.timer >= 0:
            return
        self.y_vel = s16(self.y_vel - 0x90)
        if self.y_vel >= 0:                                     # still going down, more slowly
            return
        bomb = EggBomb(w, self.x, self.saved_y)                 # Create_New_Sprite3 / ExploadingEggmanBomb
        w.objects.add(bomb, after=self)
        d2 = SNAKE_PATTERN[self.pattern >> 1]
        if d2 == 0xFFFF:                                        # the table's end marker: begin again with the first jump
            self.pattern = 0
            d2 = SNAKE_PATTERN[0]
        self.x = (self.x - d2) & 0xFFFF
        self.code = self.rise_down
        self.timer = 0x36                                       # "time for body to re connect"
        self.y_vel = -0x600
        for seg in self.segments:                               # .ObjReBuildBodyLoop
            seg.code = seg.chase
            seg.radius = seg.saved_radius
            seg.angle = 0
            seg.status ^= 1
            seg.render_flags ^= 1
            seg.hit_counter = START_COUNTER

    def rise_down(self):
        """SandWormRiseDown"""
        self.timer -= 1
        if self.timer >= 0:
            return
        self.code = self.hop_up
        self.y = self.saved_y
        self.pattern += 2

    # ---- the end -----------------------------------------------------------------------------------------------------
    def start_explosions(self, head):
        """What HeadRespondToHitsAndAlign does once the head is beaten (.BossDefeate), the part that belongs to the main object."""
        self.code = self.explode_chain                          # SubLink0WormCauseExploasions
        self.head = head
        self.timer = 0x10                                       # (a byte)

    def explode_chain(self):
        """SubLink0WormCauseExploasions: every 8th frame a puff of smoke near the main object, which climbs 20 pixels each time."""
        w = self.world
        self.visible = False
        if w.frame & 7:                                         # (Vint_runcount+3) & 7
            return
        d0 = w.random_number()
        d1 = (d0 & 0xFF) - 0x16
        boom = Explosion(w, (self.x + d1 - 0x10) & 0xFFFF, (self.y + (((d0 & 0xFFFF) >> 8) >> 3)) & 0xFFFF, 0, animal=False)
        w.objects.add(boom)                                     # SingleObjLoad: the lowest free slot
        self.y = (self.y - 0x14) & 0xFFFF
        self.timer = (self.timer - 1) & 0xFF
        if not self.timer & 0x80:
            return
        self.code = self.wait_to_end                            # DrawAndChangeGameMode
        self.timer = 0x20
        for seg in self.segments:                               # move.l #Obj_FlickerMove,(a3)
            seg.code = seg.flicker_move

    def wait_to_end(self):
        """DrawAndChangeGameMode: 33 frames, then Game_Mode = NOCHAOS - the end of the demo."""
        self.timer = (self.timer - 1) & 0xFF
        self.visible = True
        if self.timer & 0x80:
            self.code = self.draw_only
            self.world.enter_section("end")

    def draw_only(self):
        self.visible = True

    def debug_text(self):
        return "WormBoss %s (%04X,%04X) segments %s" % (
            self.code.__name__, self.x & 0xFFFF, self.y & 0xFFFF, " ".join("%02X" % s.hit_counter for s in self.segments))


# ====================================================================================================================================
class WormSegment(GameObject):
    """One ball of the tower: DustHillWormMiniBossMain, then ObjSnakePartFallRemember while it is broken."""
    name = "WormSegment"

    def __init__(self, world, main, radius):
        GameObject.__init__(self, world, main.x, main.y)
        self.x_l, self.y_l = main.x_l, main.y_l                 # ObjectCopyRam copies the sub-pixels as well
        self.main = main                                        # parent3
        self.sheet = main.sheet
        self.render_flags = self.status = main.render_flags & 3
        self.priority = 0x300
        self.width = self.height = 0x70
        self.x_radius, self.y_radius = SEGMENT_X_RADIUS, SEGMENT_Y_RADIUS
        self.radius = self.saved_radius = radius                # SandWormSineYRadious / SandWormSavedYRadious
        self.angle = 0
        self.hit_counter = START_COUNTER                        # WormHitCounter
        self.invuln = 0                                         # WormBossInvunrable
        self.wiggle_timer = 0                                   # ObjTimer's high byte after the defeat
        self.last = False                                       # the one with the spiked tip, and the head
        self.fall_flicker = 0                                   # bit 6 of `routine`
        self.code = self.chase

    # ---- the tower ---------------------------------------------------------------------------------------------------------
    def chase(self):
        """DustHillWormMiniBossMain: move towards the point on the arc and turn the arc a little further."""
        main = self.main
        sin, cos = calc_sine(((self.angle >> 3) - 0x14) & 0xFF)
        tx = (main.x + (((-sin * self.radius) & 0xFFFFFFFF) >> 8)) & 0xFFFF       # muls.w / lsr.l #8 / add.w
        ty = (main.y + (((-cos * self.radius) & 0xFFFFFFFF) >> 8)) & 0xFFFF
        self.x_vel = s16((tx - self.x) << 3)                    # asl.w #3: slow
        self.y_vel = s16((ty - self.y) << 6)                    # asl.w #6: quick
        self.move()
        self.angle = (self.angle + 3) & 0xFF
        self.show()

    def show(self):
        self.visible = True
        self.frame = worm_frame(self.world, 0xA if self.last else 9)

    def custom_collision(self, sonic):
        """ObjectCustomCollsion: 1 when Sonic is inside the box AND this is the ninth frame since the last look."""
        self.invuln = (self.invuln - 1) & 0xFF
        if not self.invuln & 0x80:                              # bpl: still counting
            return 0
        self.invuln = 8
        d1 = self.x_radius
        d0 = (sonic.x - self.x + d1) & 0xFFFF
        if d0 >= d1 + 9:
            return 0
        d0 = (sonic.y - self.y + self.y_radius) & 0xFFFF
        if d0 >= 0x48:
            return 0
        return 1

    # ---- broken --------------------------------------------------------------------------------------------------------------
    def fall(self):
        """ObjSnakePartFallRemember: fall and flicker; stop for good (and vanish) when too far from Sonic or too far below the screen."""
        w = self.world
        self.move_and_fall()
        if abs(s16(self.x - w.sonic.x)) >= 0x128 or ((self.y - w.camera.y + 0x80) & 0xFFFF) > 0x200:
            self.code = self.stay                               # ObjectPartDoNothing: not drawn, not moved
            self.visible = False
            return
        shown = self.fall_flicker                               # bchg #6,routine(a0) / beq: drawn every other frame
        self.fall_flicker ^= 1
        self.visible = bool(shown)
        self.frame = worm_frame(w, 0xA if self.last else 9)

    def stay(self):
        self.visible = False

    # ---- beaten ----------------------------------------------------------------------------------------------------------------
    def wiggle(self):
        """BossWiggleTheSegmentsDefeate: ±1 pixel a frame, turning round every 5 frames."""
        self.wiggle_timer = (self.wiggle_timer - 1) & 0xFF
        if self.wiggle_timer & 0x80:
            self.wiggle_timer = 4
            self.x_vel = s16(-self.x_vel)
        self.move()
        self.show()

    def flicker_move(self):
        common.flicker_move(self)                               # Obj_FlickerMove
        self.frame = worm_frame(self.world, 0xA if self.last else 9)

    def debug_text(self):
        return "WormSegment r=%02X angle=%02X hits=%02X (%04X,%04X) %s" % (
            self.radius, self.angle, self.hit_counter, self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)


# ====================================================================================================================================
class WormPart(GameObject):
    """A piece that hangs off the last segment (ChildGetSavedFromParentDistance / ObjAlignSpriteToParent)."""

    def __init__(self, world, main, segment, dx, dy):
        GameObject.__init__(self, world, main.x, main.y)
        self.x_l, self.y_l = main.x_l, main.y_l
        self.main = main
        self.segment = segment                                  # parent3
        self.sheet = main.sheet
        self.dx, self.dy = dx, dy                               # child_dx, ChildTrackedY
        self.render_flags = self.status = main.render_flags & 3
        self.width = self.height = 0x70
        self.priority = 0x300

    def follow(self):
        """ObjAlignSpriteToParent: take the parent's mirror flag, stand at the offset, and be drawn."""
        seg = self.segment
        if not seg.alive:                                       # tst.l (a1) / beq MainObjectDead: the pieces fall apart (they are off the
            return self.delete()                                # screen by the time the last ball is deleted)
        self.status = seg.status & 3
        if self.status & 1:
            self.x = seg.x + self.dx
        else:
            self.x = seg.x - self.dx
        self.y = seg.y - self.dy
        self.render_flags = self.status
        self.visible = True


class WormHead(WormPart):
    """DustWormHeadSprite / HeadRespondToHitsAndAlign: the face that takes the hits."""
    name = "WormHead"

    def __init__(self, world, main, segment, dx, dy):
        WormPart.__init__(self, world, main, segment, dx, dy)
        self.priority = 0x80
        self.frame_number = 4
        self.collision_flags = HEAD_COLLISION
        self.boss_hitcount = HEAD_HITS
        self.boss_routine = 0
        self.invulnerable_time = 0                              # boss_invulnerable_time (a byte)
        self.code = self.run

    def run(self):
        if self.boss_routine >= 8:
            return self.beaten()
        self.handle_hits()
        self.follow()
        self.frame = worm_frame(self.world, self.frame_number)

    def handle_hits(self):
        """Boss_HandleHits (s2.asm 56845)"""
        w = self.world
        if self.boss_hitcount == 0:                             # Boss_Defeat
            w.add_score(100)
            self.boss_routine = 8
            return
        if self.collision_flags:                                # collisions on: nothing happened
            return
        if not self.invulnerable_time:
            self.invulnerable_time = HEAD_INVULNERABLE
            w.play_sfx("hit_boss")
        # the palette flash: colour 1 of line 1 goes white <-> black every frame
        w.palette_patches[FLASH_COLOUR] = WHITE if w.palette_patches.get(FLASH_COLOUR) == BLACK else BLACK
        self.invulnerable_time -= 1
        if not self.invulnerable_time:
            self.collision_flags = HEAD_COLLISION

    def beaten(self):
        """.BossDefeate: the segments wiggle, the main object starts the explosions, Eggman's face changes.  Runs once."""
        main = self.main
        d3 = 0x100
        for seg in main.segments:
            seg.code = seg.wiggle
            seg.y_vel = 0
            seg.x_vel = d3
            seg.wiggle_timer = 4
            d3 = -d3
        main.segments[-1].x_vel = 0
        main.start_explosions(self)
        self.collision_flags = 0
        self.code = self.follow_only
        egg = main.parts["eggman"]
        egg.frame_number = 0                                    # the beaten face
        egg.code = egg.follow_only

    def follow_only(self):
        self.follow()
        self.frame = worm_frame(self.world, self.frame_number)

    def debug_text(self):
        return "WormHead hits left %d invulnerable %d routine %d" % (self.boss_hitcount, self.invulnerable_time, self.boss_routine)


class WormJaw(WormPart):
    """DustWormHeadJaw / ObjAlignJawAndShoot: opens and shuts (frames 5 and 6) and spits."""
    name = "WormJaw"
    SCRIPT = (0x12, 5, 6, 0xFC)                                 # AvzBossJawAnimate

    def __init__(self, world, main, segment, dx, dy):
        WormPart.__init__(self, world, main, segment, dx, dy)
        self.priority = 0x80
        self.frame_number = 5
        self.anim_frame = 0
        self.anim_duration = 0                                  # anim_frame_duration (a byte)
        self.routine = 0                                        # the animation counts it up when it is over
        self.timer = 0                                          # ObjTimer, a word: 0 here, so the first spit is the moment the animation is over
        self.code = self.run

    def animate(self):
        """AnimateSpriteSingularAnimation: one script, delay $12; the code $FC ends it (routine += 2) and keeps it there."""
        self.anim_duration = (self.anim_duration - 1) & 0xFF
        if not self.anim_duration & 0x80:
            return
        self.anim_duration = self.SCRIPT[0]
        value = self.SCRIPT[1 + self.anim_frame]
        if value >= 0x80:                                       # code $FC: Increment routine counter
            self.routine = (self.routine + 2) & 0xFF
            self.anim_duration = 0
            self.anim_frame += 1
            return
        self.frame_number = value
        self.anim_frame += 1

    def run(self):
        w = self.world
        self.animate()
        if self.routine:                                        # has the animation ended?
            self.anim_frame -= 1
            self.timer -= 1
            if self.timer < 0:
                self.timer = SHOT_WAIT
                self.routine = 0
                self.anim_frame = 0
                if abs(s16(self.x - w.sonic.x)) >= 0x18:
                    self.spit()
        self.follow()
        self.frame = worm_frame(w, self.frame_number)

    def spit(self):
        """Two balls from the jaw, aimed at Sonic: their speed is four times how far away he is (8.8, so 1/64 of it a frame)."""
        w = self.world
        d4 = (self.x - 0x40) & 0xFFFF
        d3 = d4
        d2 = 0x90
        for y_vel in SHOT_Y_VELOCITIES:
            d0 = (d4 - w.sonic.x) & 0xFFFF
            d0 = (d0 * 4) & 0xFFFF
            ball = WormShot(w, self, s16(-d0), y_vel)
            w.objects.add(ball, after=self)                     # Create_New_Sprite3
            d4 = (d3 + d2) & 0xFFFF
            d2 += 0x10

    def debug_text(self):
        return "WormJaw frame %d routine %d timer %d" % (self.frame_number, self.routine, self.timer)


class WormEggman(WormPart):
    """DustWormHeadEggman / WormHeadAnimateWhenHit: frame 2, frame 1 while the head is hit, frame 0 when beaten."""
    name = "WormEggman"

    def __init__(self, world, main, segment, dx, dy):
        WormPart.__init__(self, world, main, segment, dx, dy)
        self.frame_number = 2
        self.code = self.first

    def first(self):
        """WornHeadCleanUpAndSet: once, clears the head's invulnerable time (the head has not been hit yet), then the normal routine."""
        self.main.parts["head"].invulnerable_time = 0
        self.code = self.run
        self.run()

    def run(self):
        self.frame_number = 1 if self.main.parts["head"].invulnerable_time else 2
        self.follow_only()

    def follow_only(self):
        self.follow()
        self.frame = worm_frame(self.world, self.frame_number)


# ====================================================================================================================================
class WormShot(GameObject):
    """SandWormProjectile: a ball the jaw spits.  Harmful ($87), gravity 8 instead of the usual $38, and it flickers away."""
    name = "WormShot"

    def __init__(self, world, jaw, x_vel, y_vel):
        GameObject.__init__(self, world, jaw.x, jaw.y)
        self.x_l, self.y_l = jaw.x_l, jaw.y_l
        self.sheet = world.assets.sheet("objects/wormegg")
        self.frame = "egg_12"
        self.x_vel, self.y_vel = x_vel, y_vel
        self.priority = 0x80
        self.width = self.height = 0x70
        self.collision_flags = SPARK_COLLISION
        self.code = self.fly

    def fly(self):
        self.move()
        self.y_vel = s16(self.y_vel + 8)
        common.flicker_check_pos(self)                          # Obj_FlickerChekPos


class EggBomb(GameObject):
    """ExploadingEggmanBomb / Draw_AndMoveEggBomb: flies up 31 frames (y speed -$800, +$40 a frame), then blows up."""
    name = "EggBomb"

    def __init__(self, world, x, y):
        GameObject.__init__(self, world, x, y)
        self.sheet = world.assets.sheet("objects/wormegg")
        self.frame = "egg_11"
        self.render_flags = 0
        self.width = 0x13
        self.priority = 0x280
        self.code = self.start

    def start(self):
        self.y_vel = -0x800
        self.code = self.fly
        self.fly()

    def fly(self):
        self.y_vel = s16(self.y_vel + 0x40)
        if self.y_vel >= 0:
            return self.explode()
        self.move()

    def explode(self):
        """.ExploadBomb: two sparks, the bomb itself becomes a puff of smoke, and a ring is thrown out towards where Sonic is."""
        w = self.world
        for x_vel in (-0x100, 0x100):                           # loopsparklemaking (childoffsets_sparkle, d6 = 1: the first two)
            w.objects.add(Spark(w, self.x, self.y, x_vel), after=self)
        w.objects.replace(self, Explosion(w, self.x, self.y, 0, animal=False))      # move.l #Obj27,(a0) / routine 2
        ring = ThrownRing(w, self.x, self.y)                    # SingleObjLoad / Obj37_Main
        ring.x_vel = s16(-s16((self.x - 0x10 - w.sonic.x) << 3))
        w.objects.add(ring)
        w.rings.spill_counter = 255                             # move.b #-1,(Ring_spill_anim_counter).w


class Spark(GameObject):
    """Sparkle_Object / Bullte_Init_Move / SparklesBulleteRespond: a harmful ball thrown up by the bomb."""
    name = "Spark"

    def __init__(self, world, x, y, x_vel):
        GameObject.__init__(self, world, x, y)
        self.sheet = world.assets.sheet("objects/wormegg")
        self.frame = "egg_12"
        self.x_vel = x_vel
        self.y_vel = -0x400
        self.priority = 0x180
        self.width = 8
        self.collision_flags = SPARK_COLLISION
        self.code = self.first

    def first(self):
        self.move_and_fall()
        if ((self.world.camera.max_y + 0xE0) & 0xFFFF) < (self.y & 0xFFFF):          # cmp.w / bcs: below the arena's floor
            return self.delete()
        self.status |= 0x80
        self.code = self.respond

    def respond(self):
        common.flicker_move(self)
