"""Object 23 - the "Sonic 4 styled" boss (Sonic4StyledBoss, s2.asm 49875 - 50520).  Arid Valley places two of them, at the end of Act 1:

    (49EA, 047A) subtype 01   the EVENT: the world goes dark and the boss song starts
    (4C9D, 0442) subtype 00   the BOSS itself

One object id, two jobs: `tst.b subtype(a0)` at the top of the asm decides.  The boss is a work in progress in the original (the author
calls it "an attempt at sonic 4 styled boss"), and this is a port of what the asm DOES, not of what it will become.

The event  (subtype != 0)
-------------------------
Waits until its own x is at or past Sonic's (`cmp.w d1,d0 / bhs`, unsigned): since Sonic walks in from the left that is true the moment
the object is loaded, which is when he gets within $128 pixels of it.  Then
  * the music slot $85 is pointed at Music8C (the Sonic 1 boss song) and played;
  * the screen darkens in 6 steps, 13 frames apart (every colour of the palette loses one notch per step: world.darken_step());
  * the 7th step does not darken anything any more: it loads PaletteNightBoss.bin over the whole palette instead (the night colours of
    the boss arena - this is not a darker version of the day palette, the tiles get different colours) and the event deletes itself.
  The renderer does the colour work (game/render.py) - tiles, background AND sprites change; the sprites have a second picture (see
  engine/sprites.py).

The boss  (subtype 0)
---------------------
 1. It appears at x + $40 and flies left at 1 pixel per frame until x = $4C70 (it can not be hurt or touched yet: it has not been added
    to the collision list).  It also makes the TARGETTER, a marker that sits on the arena floor.
 2. It makes the chain: a connector (the first piece, hanging 24 pixels under the ship), 7 balls and the SPIKE BALL.  They fall
    straight down from the ship into a stiff, straight chain (LinksForming, 3 pixels a frame) while the ship waits 65 frames.
 3. The fight, in two halves that are run every frame (ObjS4BossAction):
      BODY (`routine_secondary`)                             CHAIN (`routine`)
      00 patrols left and right, bobbing, until a few        00 the chain swings like a pendulum in a ripple
         seconds are over (S4BossMode2Timer counts the bobs)
      04 turns to face Sonic, remembers where the           00 (still swinging)
         targetter is
      08 flies to that x, at height $420 (a spring-like     00 (still swinging) ... then, when the 97 frames are up,
         pull: speed = 8 x distance)                            the ship goes to C and the chain to 08
      0C hangs there                                         08 THE THROW: the chain swings wildly (the swing grows with
                                                                S4PreSetSwing, which also tilts the ship through frames $D-$14),
                                                                and every piece drags the ship down (BigSpikeBallEvent02) until the
                                                                spike ball touches the floor -> bumper sound, ship stops
         (the body stays in 0C while the chain does:)       08 for 128 "ticks" the chain lies there (ChainLinkEvent04/06),
                                                                then the chain goes to 0C = the chain is reeled in (25% of the gap of
                                                                every link per frame), the body goes back to 04: the next throw.
 4. The ship is an ordinary enemy (collision $0C): jump or roll into it and it explodes at once; touch it otherwise and it hurts you.
    The chain pieces "break apart" when it dies (Destroyed_PoshBee, like the PoshBee's chain) - but only the pieces that are watching it
    at that moment (see below).

Things copied from the asm that look odd:
  * the SPIKE BALL has collision value $86 ("harmful") but nothing ever adds it to the collision list: it can not hurt you
    (config.S4_BALL_HURTS = True makes it hurt, which is clearly what was intended);
  * the boss has no hit points: one hit kills it;
  * the throw's `CodePIECES4Swing` routine runs once PER PIECE (8 times a frame), and it reads and changes the body's S4BossHitFloor
    in between, so the timers inside it count 8 times a frame and a state change in the middle of the list is seen by the pieces after it;
  * `BigSpikeBallEvent02` adds to the SHIP'S y speed and treats a negative speed as "more than $280" (an unsigned compare), which makes
    it fall at $280 whenever it is moving up;
  * the pieces only break apart when the ship dies while they are in their "watching" code (PoshBeeChainScatter).  During the throw and
    the reeling in, the ship gives them other code (and takes the watching away), so if it dies THEN they simply stay where they are
    for ever - only the connector, which always keeps an eye on the ship, flies off;
  * the debris pieces get their speed from Obj_VelocityIndex with their subtypes ($80 - $90), far past the end of that table, so they read
    the machine code that follows it in the ROM (x speed $4E75 ... = 78 pixels a frame): they are gone in two or three frames;
  * the TARGETTER is drawn with the Tonbo's body (frame 1 of the Tonbo mapping), but the ship's art is loaded over the same 34 - 39
    tiles of video memory, so the Tonbo is partly made of ship pieces (tools/export_objects.py paints this: assets/objects/s4target);
  * the frame counter that picks the targetter's x (`Vint_runcount+3`) is the level's frame counter here;
  * body and chain are `Create_New_Sprite`d one after the other, so which of them runs first in a frame depends on which object slots are free.
    The slot order is reproduced (game/objmanager.py), so this matches the original as far as the free slots do;
  * the second player (Tails) does not exist in this port: the ship always turns to Sonic.
"""
import config
from engine.m68k import calc_sine, s16, s8, s32
from game.objbase import GameObject
from game.objects import register, common
from game.objects.poshbee import OSC

# --- the arena ------------------------------------------------------------------------------------------------------
ARENA_LEFT = 0x4BE0               # BossFigureWhereToTarget: "where the boss arena starts"
TARGET_Y = 0x4CC                  # ... and the height of the marker
ENTRY_X = 0x4C70                  # MoveIN stops here
PATROL_LEFT, PATROL_RIGHT = 0x4C20, 0x4CA8
THROW_Y = 0x420                   # s4_TargetSet: the ship flies to (target x, this)
BOB_STEP = 0x168                  # RegularGhzBoosBehaviour: the angle word grows by this every frame
BODY_COLLISION = 0x0C
BALL_COLLISION = 0x86
REEL_LIMIT = 0x20000              # ChainReelStep: closer than 2 pixels (16.16) it snaps

# AnimatiedBossBody: S4PreSetSwing - $13, divided by 8, picks the tilt picture of the ship (frames $D - $14 of Map_Main_Game_EggMobile)
BODY_FRAMES = (0xD, 0xE, 0xE, 0xE, 0xF, 0xF, 0xF, 0x10, 0x10, 0x10, 0x11, 0x11, 0x11, 0x11, 0x12, 0x12, 0x12, 0x12,
               0x13, 0x13, 0x13, 0x13, 0x14, 0x14, 0x14, 0x14, 0x14, 0x14, 0xD, 0xD, 0xD)

# BossLinkedSwings: the 9 chain objects, in the order TreeListSwingingObjs makes them (the first is the connector)
LINK_KINDS = ("connector",) + ("ball",) * 7 + ("spike",)

# the modes (the asm keeps them as byte offsets into jump tables: 0, 4, 8, $C, $10)
BODY_PATROL, BODY_PREPARE, BODY_TARGET, BODY_WAIT, BODY_STOP = 0x00, 0x04, 0x08, 0x0C, 0x10
CHAIN_SWING, CHAIN_COLLECT, CHAIN_WRECK, CHAIN_COLLECT2, CHAIN_WAIT = 0x00, 0x04, 0x08, 0x0C, 0x10
BODY_MODE_NAMES = {0x00: "patrol", 0x04: "face Sonic", 0x08: "fly to target", 0x0C: "hang", 0x10: "stop"}
CHAIN_MODE_NAMES = {0x00: "swing", 0x04: "reel in", 0x08: "THROW", 0x0C: "reel in", 0x10: "wait"}


def osc(swinger, smooth_id):
    """CalcUsefulOsilating + `(a4)`: one word of the oscillation table.  The index is (2 x swinger + SmoothId) mod $200 bytes."""
    return OSC[((2 * swinger + smooth_id) & 0x1FF) >> 1]


def circular(x_l, y_l, sin, cos, shift=4):
    """MoveSprite_CircularSimple_Flexable: the point (sine, cosine) / 2^shift pixels away from (x_l, y_l) (both 16.16).
    `swap d0 / clr.w d0` makes the sine a 16.16 number, `asr.l d5` scales it: with d5 = 4, 16 pixels at full length."""
    return x_l + ((sin << 16) >> shift), y_l + ((cos << 16) >> shift)


def reel_step(offset):
    """ChainReelStep: closes 25% of the gap (16.16), and snaps shut under 2 pixels."""
    if abs(offset) < REEL_LIMIT:
        return 0
    return s32(offset - (offset >> 2))


@register(0x23)
class S4Boss(GameObject):
    name = "S4Boss"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False                       # neither of the two ever draws before it has set itself up
        self.timer = 0                             # ObjTimer ($2E)
        self.collision_flags = 0                   # (BODY_COLLISION is only ever "added to the list" by the fight routine)
        self.code = self.start
        # --- the boss's own fields ---
        self.targetter = None                      # parent ($42)
        self.connector = None                      # parent3 ($46): the first chain object; the others hang off it (`piece.next`)
        self.mapping_frame = 0xD
        self.dplc_frame = -1                       # S4BallGraphicLoadpreDPLC: the Egg Mobile frame whose art is "in video memory"
        self.angle_word = 0                        # angle ($26): the bobbing, the high byte is the angle
        self.base_y = 0                            # S4BossOy_pos ($2C): the height it bobs around
        self.target_x = 0                          # TargetXposS4 ($3E)
        self.pre_set_swing = 0                     # S4PreSetSwing ($3B)
        self.swinger = 0                           # SmoothGlobalSwinger ($3A): where in the oscillation table the chain is
        self.mode2_timer = 0                       # S4BossMode2Timer ($34, a word; the patrol counts in its high byte)
        self.hit_floor = 0                         # S4BossHitFloor ($36)

    # ------------------------------------------------------------------------------------------
    # Sonic4StyledBoss: which of the two am I?
    # ------------------------------------------------------------------------------------------
    def start(self):
        if self.subtype == 0:
            return self.init_boss()                # beq.s .S4init_Routines (the same frame)
        # the event: `cmp.w d1,d0 / bhs` - its x is not left of Sonic's (unsigned words)
        if (self.x & 0xFFFF) >= (self.world.sonic.x & 0xFFFF):
            self.activate_event()

    # ------------------------------------------------------------------------------------------
    # the event
    # ------------------------------------------------------------------------------------------
    def activate_event(self):
        """.GoActivateEvent"""
        w = self.world
        w.set_sfx_slot(0x85, "Music8C")            # move.l #Music8C,SndDriverMus85.w : slot $85 now holds the Sonic 1 boss song
        w.play_sfx_slot(0x85)                      # PlaySound bgm_GhzRemix (= slot $85)
        self.timer = 0xC
        w.darken = 0                               # clr.w ColorPalBrightnessLevel
        self.code = self.init_dark_world
        self.init_dark_world()                     # (falls through)

    def init_dark_world(self):
        """.InitDarkWorld: 13 frames between two steps."""
        self.timer = s16(self.timer - 1)
        if self.timer < 0:
            self.let_it_darken()

    def let_it_darken(self):
        w = self.world
        w.darken_step()                            # RoutineGradualShade
        self.timer = 0xC
        if w.darken < 7:
            return
        w.load_night_palette()                     # .DarkEnough: LoadPalletequick PalleteAVZCaveBoss.Start -> Normal_palette
        self.delete()                              # jmp DeleteObject

    # ------------------------------------------------------------------------------------------
    # the boss: set up and fly in
    # ------------------------------------------------------------------------------------------
    def init_boss(self):
        """.S4init_Routines"""
        w = self.world
        self.targetter = BossTargetter(w, self)
        w.objects.add(self.targetter)              # Create_New_Sprite
        self.code = self.move_in
        self.sheet = w.assets.sheet("objects/s4boss")
        self.mapping_frame = 0xD
        self.frame = "egg_13"
        self.render_flags |= 4
        self.priority = 0x300
        self.visible = True                        # MacroSetDisplayOb
        self.width, self.height = 0x10, 0x26
        self.x = self.x + 0x40                     # "just push the object a bit forward"
        self.base_y = self.y
        self.x_vel = -0x100                        # flies left
        self.dplc_frame = self.mapping_frame       # Perform_DPLC2

    def move_in(self):
        """ObjS4BossMoveIN"""
        self.move()
        if (self.x & 0xFFFF) <= ENTRY_X:           # bls
            self.spawn_chain()

    def spawn_chain(self):
        """.SpawnBall: TreeListSwingingObjs makes the 9 chain objects (BossLinkedSwings)."""
        w = self.world
        self.timer = 0x40
        self.code = self.wait_for_sequence
        self.mode2_timer = 0
        d2 = 0x80                                  # "in posh bee the d2 seems missing": the subtype of the first piece
        previous = None
        for kind in LINK_KINDS:
            piece = ChainPiece(w, self, kind, d2 & 0xFF, d2 + 2)
            w.objects.add(piece)                   # Create_New_Sprite
            if previous is None:
                self.connector = piece             # parent3(a0)
            else:
                previous.next = piece              # parent3 of the one before
            previous = piece
            d2 += 2

    def pieces(self):
        """The chain objects after the connector, first to last: the loop of every chain routine (`movea.w parent3(a2),a3`)."""
        piece = self.connector.next if self.connector else None
        while piece is not None:
            yield piece
            piece = piece.next

    def wait_for_sequence(self):
        """.WaitForSequnce: the pieces fall into line while the ship waits (65 frames)."""
        self.set_still_chain()
        self.timer = s16(self.timer - 1)
        if self.timer < 0:
            self.code = self.action
            self.routine = CHAIN_SWING
            self.routine_secondary = BODY_PATROL
        self.dplc_frame = self.mapping_frame       # Perform_DPLC2

    def set_still_chain(self):
        """S4BossSetStillChain: works out where each piece belongs in a stiff, straight chain (its `link` position), and tells
        every piece to fall there (LinksForming) - or to just watch the ship once it has arrived."""
        conn = self.connector
        d2, d3 = conn.x_l, conn.y_l
        for piece in self.pieces():
            if piece.routine_secondary == 0:
                piece.code = piece.links_forming
            else:
                piece.code = piece.chain_scatter
                self.swinger = 0xF9                # (the chain starts swinging from where this one stands)
            piece.angle_word = (-0x4000 + osc(0xF9, 0x86)) & 0xFFFF       # "pure values": every piece gets the same angle
            sin, cos = calc_sine(piece.angle_word >> 8)
            piece.link_x_l, piece.link_y_l = circular(d2, d3, sin, cos)
            d2, d3 = piece.link_x_l, piece.link_y_l

    # ------------------------------------------------------------------------------------------
    # the fight
    # ------------------------------------------------------------------------------------------
    def action(self):
        """ObjS4BossAction: the body routine, the chain routine, join the collision list, tilt the picture."""
        self.BODY_MODES[self.routine_secondary >> 2](self)
        self.CHAIN_MODES[self.routine >> 2](self)
        self.collision_flags = BODY_COLLISION      # Add_SpriteToCollisionResponseList (touch.py: a non-zero value = "in the list")
        self.animate_body()
        self.dplc_frame = self.mapping_frame       # Perform_DPLC2

    def animate_body(self):
        """AnimatiedBossBody"""
        d0 = self.pre_set_swing - 0x13
        if d0 >= 0:
            self.mapping_frame = BODY_FRAMES[d0 >> 3]
        self.frame = "egg_%d" % self.mapping_frame

    # ---- GHZBossModes_Body ---------------------------------------------------------------------
    def body_patrol(self):
        """RegularGhzBoosBehaviour (mode 00): to and fro between $4C20 and $4CA8 with a gentle sine bob.  Runs until the bob has
        been in its second half 128 times (a little under two and a half bobs), then goes to mode 04."""
        x = self.x & 0xFFFF
        if x < PATROL_LEFT:
            self.x_vel = 0x100
        elif x >= PATROL_RIGHT:
            self.x_vel = -0x100
        self.face_direction()
        sin, _ = calc_sine(self.angle_word >> 8)
        self.y = s16((sin >> 5) + self.base_y)     # asr.w #5 / add.w S4BossOy_pos / move.w d0,y_pos
        self.angle_word = (self.angle_word + BOB_STEP) & 0xFFFF
        if self.angle_word & 0x8000:               # `bpl` not taken: the second half of the bob
            high = (((self.mode2_timer >> 8) + 1) & 0xFF)          # addq.b #1,S4BossMode2Timer: the HIGH byte of the word
            self.mode2_timer = (high << 8) | (self.mode2_timer & 0xFF)
            if high & 0x80:                        # the byte went negative
                self.mode2_timer &= 0x00FF         # clr.b
                self.routine_secondary = BODY_PREPARE
                self.timer = 0x60
        self.move()

    def face_direction(self):
        """ObjectAlignToDirection: mirrored while x_vel is not negative."""
        if s16(self.x_vel) >= 0:
            self.render_flags |= 1
            self.status |= 1
        else:
            self.render_flags &= ~1
            self.status &= ~1

    def body_prepare(self):
        """S4PrepareAThrow (mode 04): face Sonic, take note of where the marker is, go to mode 08."""
        common.align_to_player(self)               # ObjectAlignToPlayer
        self.target_x = self.targetter.x           # move.w x_pos(a2),TargetXposS4(a0)
        self.routine_secondary = BODY_TARGET

    def body_target(self):
        """s4_TargetSet (mode 08): fly to (target x, $420) - the speed is 8 x the distance, so the ship slows down as it arrives.
        After 97 frames the throw starts."""
        self.timer = s16(self.timer - 1)
        if self.timer < 0:
            self.timer = 0x60
            self.routine_secondary = BODY_WAIT
            self.routine = CHAIN_WRECK
            self.pre_set_swing = 0x13
        self.x_vel = s16(-s16(s16(self.x - self.target_x) << 3))
        self.y_vel = s16(-s16(s16(self.y - THROW_Y) << 3))
        self.move()

    def body_wait(self):
        """S4WaitForEntierSwing (mode 0C): drifts on whatever speed it has (the chain's pieces change its y speed)."""
        self.move()

    def body_stop(self):
        """S4StopMovement (mode 10) - nothing ever leaves the body in this mode."""
        if self.hit_floor == 4:
            self.routine_secondary = BODY_PREPARE
            self.hit_floor = 0

    # ---- GHZBossModes_Links --------------------------------------------------------------------
    def chain_swing(self):
        """s4MoveLikeS4 (mode 00): a pendulum.  Every piece hangs 16 pixels from the one before it, at an angle from the oscillation
        table; each piece reads the table one step further along, so the chain ripples."""
        conn = self.connector
        d2, d3 = conn.x_l, conn.y_l
        self.swinger = (self.swinger + 1) & 0xFF
        for piece in self.pieces():
            piece.routine_secondary = 0
            piece.angle_word = (-0x4000 + osc(self.swinger, piece.smooth_id)) & 0xFFFF
            sin, cos = calc_sine(piece.angle_word >> 8)
            piece.x_l, piece.y_l = circular(d2, d3, sin, cos)
            d2, d3 = piece.x_l, piece.y_l

    def chain_collect(self):
        """S4ChainLinkCollect (modes 04 and 0C): reel the chain in.  Every piece comes 25% closer to the one before it each frame."""
        conn = self.connector
        conn.code = conn.connector_action          # move.l #ConnecterAction,(a2)
        d2, d3 = conn.x_l, conn.y_l
        for piece in self.pieces():
            piece.code = piece.balls_do_nothing    # "link has no code of its own while reeling" (and no eye on the ship)
            d2 += reel_step(piece.x_l - d2)
            piece.x_l = d2
            d3 += reel_step(piece.y_l - d3)
            piece.y_l = d3
            piece.x_vel = piece.y_vel = 0

    def chain_wait(self):
        """S4ChainWait (mode 10)"""
        if self.routine_secondary == BODY_WAIT:
            self.routine = CHAIN_WRECK

    def chain_wreck(self):
        """S4LinkWreck (mode 08): the throw.

        S4PreSetSwing grows by 6 a frame up to $FE; a quarter of it is the new swing position, so the chain whips round faster and faster
        and (animate_body) the ship tilts.  Each piece first runs one of the CodePIECES4Swing routines, which pick the piece's code
        for this frame by S4BossHitFloor - and may change S4BossHitFloor for the pieces that come after."""
        conn = self.connector
        d2, d3 = conn.x_l, conn.y_l
        if self.pre_set_swing >= 0xF8:
            self.pre_set_swing = 0xF8
        self.pre_set_swing = (self.pre_set_swing + 6) & 0xFF
        self.swinger = (self.pre_set_swing >> 2) & 0xFF
        for piece in self.pieces():
            piece.code = self.CODE_PIECES[min(self.hit_floor, 6)](self, piece)        # jsr (a4) / move.l d4,(a3)
            piece.x_vel = piece.y_vel = 0
            piece.routine_secondary = 0
            piece.angle_word = osc(self.swinger, (piece.smooth_id << 2) & 0xFFFF) & 0xFFFF
            angle = piece.angle_word >> 8
            if not self.status & 1:                # btst #0,status / bne: swing the other way when not mirrored
                angle = (-angle) & 0xFF
            sin, cos = calc_sine(angle)
            piece.x_l, piece.y_l = circular(d2, d3, sin, cos)
            d2, d3 = piece.x_l, piece.y_l
        first = conn.next                          # "optional to keep think yeah": the connector goes to the first piece
        conn.x_l, conn.y_l = first.x_l, first.y_l

    # ---- CodePIECES4Swing: what a piece does in the throw, by S4BossHitFloor ------------------------
    def piece_not_on_floor(self, piece):           # 0: S4WreckDidntHitFloor
        self.mode2_timer = 0
        return piece.big_spike_ball_event02

    def piece_hit_floor(self, piece):              # 1: S4SwingWreckedFloor
        self.y_vel = self.x_vel = 0
        self.mode2_timer = 0x80
        self.hit_floor = 2
        return piece.chain_link_event04

    def piece_ticking(self, piece):                # 2: S4SwingTicking
        self.mode2_timer = (self.mode2_timer - 1) & 0xFFFF
        if self.mode2_timer & 0x8000:
            self.hit_floor = 3
        return piece.chain_link_event04

    def piece_done(self, piece):                   # 3: S4DoSomething
        self.routine = CHAIN_COLLECT2              # the chain is reeled in
        self.routine_secondary = BODY_PREPARE      # (the asm first writes $10 and then $4: the second one counts)
        self.hit_floor = 0
        return piece.chain_link_event04

    def piece_nothing(self, piece):                # 4, 5, 6: S4DoNothing
        return piece.chain_link_event04

    # ------------------------------------------------------------------------------------------
    def debug_text(self):
        if self.subtype:
            return "S4Boss event (%04X) %s" % (self.x & 0xFFFF, "waiting for Sonic" if self.code == self.start else
                                              "darkening %d/7" % self.world.darken)
        if self.code == self.action:
            return "S4Boss body %s / chain %s  hit_floor=%d swing=%02X" % (
                BODY_MODE_NAMES.get(self.routine_secondary, "?"), CHAIN_MODE_NAMES.get(self.routine, "?"),
                self.hit_floor, self.pre_set_swing)
        return "S4Boss body (%04X,%04X) %s" % (self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)


S4Boss.BODY_MODES = (S4Boss.body_patrol, S4Boss.body_prepare, S4Boss.body_target, S4Boss.body_wait, S4Boss.body_stop)
S4Boss.CHAIN_MODES = (S4Boss.chain_swing, S4Boss.chain_collect, S4Boss.chain_wreck, S4Boss.chain_collect, S4Boss.chain_wait)
S4Boss.CODE_PIECES = (S4Boss.piece_not_on_floor, S4Boss.piece_hit_floor, S4Boss.piece_ticking, S4Boss.piece_done,
                      S4Boss.piece_nothing, S4Boss.piece_nothing, S4Boss.piece_nothing)


# ==============================================================================================================
class BossTargetter(GameObject):
    """BossTargetter / BossFigureWhereToTarget: the marker on the arena floor.  Its x jumps along the arena in steps of 16 pixels as the
    frame counter's high nibble grows (every 16 frames); the boss looks at it when it picks where to throw."""
    name = "BossTargetter"

    def __init__(self, world, boss):
        GameObject.__init__(self, world, 0, 0)     # Create_New_Sprite: the new object starts at (0, 0)
        self.boss = boss
        self.visible = False
        self.code = self.init

    def init(self):
        w = self.world
        self.code = self.figure_where_to_target
        self.sheet = w.assets.sheet("objects/s4target")
        self.priority = 0x300
        self.width, self.height = 0x10, 0x26
        self.visible = True
        # (collision $0C in the asm, but it never joins the collision list)

    def figure_where_to_target(self):
        d2 = (self.world.frame & 0xF0)             # Vint_runcount+3, lsr #4 / lsl #4
        self.x = ARENA_LEFT + d2
        self.y = TARGET_Y

    def draw(self, surface, cam_x, cam_y):
        # the picture is the Tonbo's, but made of whatever the ship's art loader has put into video memory (see the module notes)
        frame = self.boss.dplc_frame if self.boss.dplc_frame >= 0 else 0xD
        self.frame = "target_%d" % frame
        GameObject.draw(self, surface, cam_x, cam_y)

    def debug_text(self):
        return "BossTargetter (%04X,%04X)" % (self.x & 0xFFFF, self.y & 0xFFFF)


# ==============================================================================================================
class ChainPiece(GameObject):
    """One of the nine chain objects.  `kind` is the routine BossLinkedSwings gives it:
        connector   ConnectorSwing -> ConnecterAction: follows the ship (2 left, 24 down)
        ball        S4BallGraphicLoad -> PoshBeeChainScatter: a 16 x 16 ball
        spike       SpikeBallGraphic -> PoshBeeChainScatter: the big spike ball (the 9th, subtype $90)
    The ship moves them from outside (it writes their positions and picks their `code`)."""
    name = "S4Chain"

    def __init__(self, world, boss, kind, subtype, smooth_id):
        GameObject.__init__(self, world, boss.x, boss.y, subtype)       # TreeListSwingingObjs: the ship's position
        self.boss = boss                           # parent2
        self.next = None                           # parent3
        self.kind = kind
        self.smooth_id = smooth_id                 # SmoothId ($40)
        self.child_dx = self.child_dy = 0          # $42 / $43 (the connector)
        self.link_x_l = self.link_y_l = 0          # S4_link_x_pos / S4_link_y_pos: where LinksForming brings it
        self.angle_word = 0
        self.y_radius = 0
        self.timer = 0
        self.visible = False                       # not in the draw list until the first routine has run
        self.code = {"connector": self.connector_swing, "ball": self.ball_graphic_load, "spike": self.spike_ball_graphic}[kind]

    # ---- the first routines ------------------------------------------------------------------------
    def connector_swing(self):
        self.code = self.connector_action
        self.child_dx, self.child_dy = -2, 0x18
        self._look("objects/springvine", "vine_0@3", 0x200)
        self.height = self.width = 0x2C
        self.connector_action()                    # (falls through)

    def ball_graphic_load(self):
        self.code = self.chain_scatter
        self._look("objects/springvine", "vine_0@3", 0x200)
        self.height = self.width = 0x2C

    def spike_ball_graphic(self):
        self.code = self.chain_scatter
        self._look("objects/misc", "misc_4", 0x180)
        self.width = self.height = 0                # (it never sets them: see draw())
        if config.S4_BALL_HURTS:
            self.collision_flags = BALL_COLLISION  # the asm stores $86 here, but nothing adds the ball to the collision list

    def _look(self, sheet, frame, priority):
        self.sheet = self.world.assets.sheet(sheet)
        self.frame = frame
        self.priority = priority
        self.render_flags |= 4
        self.visible = True                        # MacroSetDisplayOb

    # ---- the routines the ship hands out ------------------------------------------------------------
    def connector_action(self):
        """ConnecterAction: stuck to the ship."""
        boss = self.boss
        if boss.status & 0x80:
            return self.destroyed()
        self.x = boss.x + s8(self.child_dx)        # Refresh_ChildPosition.CustomParent
        self.y = boss.y + s8(self.child_dy)

    def chain_scatter(self):
        """PoshBeeChainScatter: "just waits for the ship to die"."""
        if self.boss.status & 0x80:
            self.destroyed()

    def balls_do_nothing(self):
        """BallsDoNothing"""

    def links_forming(self):
        """LinksForming: fall 3 pixels a frame until the piece is lower than its place in the chain, then jump to it."""
        target = (self.link_y_l >> 16) & 0xFFFF
        if target < (self.y & 0xFFFF):             # cmp.w y_pos(a0),d1 / bcs
            self.y_vel = 0
            self.y = target
            self.routine_secondary = 0xFF          # st routine_secondary: "arrived"
            return
        self.y_vel = 0x300
        self.move()

    def big_spike_ball_event02(self):
        """BigSpikeBallEvent02: every piece pulls the ship down by an amount that depends on its swing angle; the spike ball also
        looks for the floor."""
        boss = self.boss
        d0 = ((self.angle_word >> 8) >> 3) & 0x1F
        boss.y_vel = s16(boss.y_vel + d0)
        if (boss.y_vel & 0xFFFF) >= 0x280:         # an UNSIGNED compare: moving up counts as "too fast" as well
            boss.y_vel = 0x280
        if self.subtype != 0x90:
            return self.move()
        self.y_radius = 0x20
        dist, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        if dist < 0:                               # in the floor
            self.y = self.y + dist
            boss.y_vel = boss.x_vel = 0
            boss.hit_floor = 1
            self.code = self.chain_scatter
            self.world.play_sfx("bumper")          # PlaySfx sfx_Bumper
        self.move()

    def chain_link_event04(self):
        """ChainLinkEvent04"""
        self.code = self.chain_link_event06
        self.chain_link_event06()

    def chain_link_event06(self):
        """ChainLinkEvent06: lie still; when the ship's timer has run out, say so."""
        self.x_vel = self.y_vel = 0
        boss = self.boss
        if s16(boss.mode2_timer) >= 0:
            return
        boss.hit_floor = 3
        boss.y_vel = boss.x_vel = 0
        self.code = self.balls_do_nothing
        self.timer = 0

    def draw(self, surface, cam_x, cam_y):
        """DrawNormSprites throws an object away when it is outside the picture enlarged by its width_pixels / height_pixels.
        The connector and the balls have $2C, so they are drawn until they are well outside; the spike ball never sets them (0), so
        it is only drawn while its CENTRE is on the screen (the other objects of this port are simply clipped by the picture)."""
        if self.kind == "spike" and self.visible:
            cam = self.world.camera
            if not 0 <= s16(self.x - cam_x) < cam.screen_w or ((self.y - cam_y) & 0x7FF) >= cam.screen_h:
                return
        GameObject.draw(self, surface, cam_x, cam_y)

    # ---- the ship died: break apart like the PoshBee's chain (Destroyed_PoshBee) ----------------------
    def destroyed(self):
        common.become_debris(self)

    def flicker_move(self):
        common.flicker_move(self)

    def debug_text(self):
        return "S4Chain %02X %s (%04X,%04X) %s" % (self.subtype, self.kind, self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)
