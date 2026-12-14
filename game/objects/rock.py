"""Object 05 - the smashable rock (Obj_AIZLRZEMZRock in s2.asm ~25577, drawn with Arid Valley's art, `MapAVZRocksA`).

Arid Valley places 10 of them, in two kinds:

    subtype $00   a plain solid boulder.  Nothing breaks it.  (The asm's pushable / fall-from-below / "stand on it"
                  variants are other bits of the subtype - subtype bits 0, 1 and 3 and the value $F - the level does
                  not use them, so they are not ported.)
    subtype $04   a boulder that SHATTERS.  Run, roll, spin-dash or fire-dash into its side fast enough:

                      * Sonic must be in an attack animation (rolling / curled up in a jump / spin-dashing / peel-out),
                      * he must have been going at least $480 (4.5 pixels a frame) in the frame BEFORE he hit it,
                      * and either he has the FIRE shield, or he is on the ground pushing against the rock.

                  Sonic is NOT stopped: he gets his speed back, is put 4 pixels beyond the rock, and the rock turns
                  into 8 flying pieces that fall with gravity until they leave the screen.

The upper nibble of the subtype is the frame to show (this level always uses frame 0, the big boulder).

How the pieces work
-------------------
The rock object itself becomes the first piece and 7 new `RockPiece` objects are made for the others.  Each piece gets
a starting offset (`PIECE_OFFSETS`) and a speed (`SPEEDS_LEFT` / `SPEEDS_RIGHT`: the pieces fly away from the side Sonic
came from), cycles through the four piece pictures (frames 3-6, 3 ticks each) and falls with gravity $18.
"""
from engine.m68k import s16, s8
from game.objbase import GameObject
from game.objects import register
from game.solid import solid_object, SIDE, STAND_BIT, PUSH_BIT

# byte_1F9D0: (half width, half height) of each frame
SIZES = ((0x18, 0x27), (0x18, 0x17), (0x18, 0x0F), (0x0E, 0x0F), (0x10, 0x28), (0x28, 0x10), (0x28, 0x10), (0x10, 0x20))

BREAK_SPEED = 0x480                   # |x_vel| Sonic needs (cmpi.w #$480,d0)
UNLOAD_DISTANCE = 0x228               # Sprite_OnScreen_Test2 (the other objects use $128)
PIECE_GRAVITY = 0x18
FIRST_PIECE_FRAME, LAST_PIECE_FRAME = 3, 6

# The tables below are the asm's dc.w lists (off_2026E / word_2027E for the start offsets, off_202E4 / word_202F4 and
# word_20314 for the speeds), kept as the raw words so they can be compared with the asm line by line.
#   start offsets of the 8 pieces of frame 0: two signed bytes (x, y) per word, from the rock's centre
_RAW_OFFSETS = (0xF8E8, 0x0BE4, 0xFCF4, 0x0CFC, 0xF404, 0x040C, 0xF41C, 0x0C1C)
#   speeds (x_vel, y_vel) of the 8 pieces when Sonic is on the RIGHT of the rock - they fly left (word_202F4) ...
_RAW_LEFT = (0xFD00, 0xFD00, 0xFD40, 0xFD80, 0xFD40, 0xFD80, 0xFD80, 0xFE00,
             0xFD80, 0xFE80, 0xFDC0, 0xFE80, 0xFDC0, 0xFF00, 0xFE00, 0xFF00)
#   ... and when he is on the LEFT - they fly right (word_20314)
_RAW_RIGHT = (0x02C0, 0xFD80, 0x0300, 0xFD00, 0x0280, 0xFE00, 0x02C0, 0xFD80,
              0x0240, 0xFE80, 0x0280, 0xFE80, 0x0200, 0xFF00, 0x0240, 0xFF00)

PIECE_OFFSETS = tuple((s8(w >> 8), s8(w & 0xFF)) for w in _RAW_OFFSETS)
SPEEDS_LEFT = tuple((s16(_RAW_LEFT[i]), s16(_RAW_LEFT[i + 1])) for i in range(0, 16, 2))
SPEEDS_RIGHT = tuple((s16(_RAW_RIGHT[i]), s16(_RAW_RIGHT[i + 1])) for i in range(0, 16, 2))


@register(0x05)
class Rock(GameObject):
    name = "Rock"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        frame = (subtype >> 4) & 7
        self.width, self.height = SIZES[frame]
        self.y_radius = self.height
        self.sheet = world.assets.sheet("objects/rock")
        self.frame = "rock_%d" % frame
        self.priority = 0x200
        self.orig_x = x                                       # $2E: where it was made (the unload test uses this)
        self.speed_before = 0                                 # Sonic's x_vel before the solid code touched it ($30)
        self.timer = 0                                        # $24
        self.piece_frame = 0
        self.code = self.breakable if subtype & 4 else self.solid

    # ---- the solid rock ----------------------------------------------------------------------------------------------
    def _solid_call(self):
        """jsr SolidObjectFull with d1 = width + $B (Sonic's radius), d2 = height, d3 = height + 1, d4 = x."""
        return solid_object(self, self.world.sonic, self.width + 0x0B, self.height, self.height + 1, self.x)

    def solid(self):
        self._solid_call()
        self.check_onscreen(self.orig_x, UNLOAD_DISTANCE)

    # ---- the rock that shatters (loc_1FD08) ------------------------------------------------------------------------------
    def breakable(self):
        sonic = self.world.sonic
        self.speed_before = sonic.x_vel
        _, touched = self._solid_call()
        if touched & SIDE and self._hard_enough(sonic):
            self.status &= ~(1 << PUSH_BIT)                   # bclr #5,$2A(a0)
            return self.shatter(sonic, self.speed_before)
        self.check_onscreen(self.orig_x, UNLOAD_DISTANCE)

    def _hard_enough(self, sonic):
        """loc_1FD72: fire shield, or pushing the rock; then an attack animation and speed >= $480."""
        if not (sonic.shield == "fire" or self.status & (1 << PUSH_BIT)):
            return False
        if not sonic.attacking:
            return False
        return abs(s16(self.speed_before)) >= BREAK_SPEED

    # ---- sub_1FE34: Sonic goes through, the rock falls apart ------------------------------------------------------------
    def shatter(self, sonic, speed):
        if self.status & (1 << STAND_BIT):                    # sub_1FF1E: nobody stands on pieces
            self.status &= ~(1 << STAND_BIT)
            sonic.status |= 0x02
            sonic.status &= ~0x08
        sonic.x_vel = speed                                   # he keeps all his speed ...
        sonic.x += 4
        speeds = SPEEDS_LEFT                                  # Sonic on the right of the rock: pieces fly left
        if self.x >= sonic.x:                                 # `cmp.w $10(a1),d0 / blo`: he is on the LEFT
            sonic.x -= 8                                      # (net: 4 pixels back from where he was)
            speeds = SPEEDS_RIGHT
        sonic.inertia = sonic.x_vel
        sonic.status &= ~0x20                                 # ... and is no longer pushing
        self.make_pieces(speeds)

    def make_pieces(self, speeds):
        """sub_2013A: this object is piece 0, seven more are made next to it."""
        cx, cy = self.x, self.y
        for i, ((dx, dy), (vx, vy)) in enumerate(zip(PIECE_OFFSETS, speeds)):
            frame = FIRST_PIECE_FRAME + i % 4                 # d6 runs 3,4,5,6,3,4,5,6
            if i == 0:
                piece = self
            else:
                piece = RockPiece(self.world, cx, cy, self.render_flags)
                self.world.objects.add(piece, after=self)
            piece.sheet = self.sheet
            piece.render_flags = self.render_flags & 3
            piece.x, piece.y = cx + dx, cy + dy
            piece.x_vel, piece.y_vel = vx, vy
            piece.width = 0x18
            piece.high_priority = True                        # art_tile | $8000
            piece.piece_frame = frame
            piece.frame = "rock_%d" % frame
        self.world.play_sfx("wall_smash")
        self.collision_flags = 0
        self.code = self.fall                                 # bra.w loc_1FC16: it already runs as a piece this frame
        self.fall()

    # ---- loc_1FC16 / loc_1FC24: a flying piece -------------------------------------------------------------------------
    def fall(self):
        self.timer -= 1
        if self.timer < 0:                                    # every 3rd frame the next of the four piece pictures
            self.timer = 2
            self.piece_frame += 1
            if self.piece_frame >= 7:
                self.piece_frame = FIRST_PIECE_FRAME
            self.frame = "rock_%d" % self.piece_frame
        self.move()                                           # MoveSprite2
        self.y_vel = s16(self.y_vel + PIECE_GRAVITY)
        if not self.world.is_on_screen(self):                 # `tst.b render_flags / bpl Delete_Current_Sprite`
            self.delete()


class RockPiece(GameObject):
    """One of the other seven pieces (InitRockSpriteAIZAVZ -> loc_1FC16)."""
    name = "RockPiece"

    def __init__(self, world, x, y, flags=0):
        GameObject.__init__(self, world, x, y, 0, flags)
        self.priority = 0x80
        self.timer = 0
        self.piece_frame = FIRST_PIECE_FRAME
        self.code = self.init

    def init(self):
        """InitRockSpriteAIZAVZ: the piece does nothing on the frame it is made; it flies from the next one."""
        self.code = self.fall

    fall = Rock.fall
