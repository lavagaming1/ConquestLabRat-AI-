"""Object 17 - the gimmicks of Arid Valley (AVZMiscObjsLoad in s2.asm ~42645).

One object id, several things.  The SUBTYPE is a byte offset into a table with 8 bytes per entry (S1ReplicObjsIndexes),
so the useful values are multiples of 8:

    $00   the swinging spike ball (ObjAVZSYZSpikeBall): hurts you.  It runs round an ellipse (96 pixels wide, 112 high)
          once every 256 frames.
    $08   a trap door that opens and closes     (not used by Arid Valley - not ported)
    $10   the same trap door, held shut: a plain solid platform   (not used - not ported)
    $18   a cactus that scrolls a little faster than the level, like a plant in front of the picture
          (ObjScrollingCacti)
    $20   a cactus that stands still (just MarkObjGone)

Those are the five rows of the table: `code, collision flags, frame, palette line, ...`.  All of them use the sheet
`objects/misc` (frame 3 = cactus, 4 = spike ball) and are drawn right at the back (priority $7FFF).
"""
from engine.m68k import s16, calc_sine
from game.objbase import GameObject
from game.objects import register

# Reproduce the original's drifting cacti?  The scrolling cactus is drawn at an x that depends on the camera, and when
# Sonic leaves it the object manager stores THAT x (not the real one) in the object list (MacroDeleteAndUpdateObj).  The
# cactus therefore comes back a little shifted every time Sonic goes away and returns.  False keeps its real position.
SCROLLING_CACTI_DRIFT = True

SPIKE_RADIUS_X, SPIKE_RADIUS_Y = 0x60, 0x70
SPIKE_FLAGS = 0x86                          # "hurts you" ($80) + hit box size 6 (16 x 16)
CACTUS_FRAME, SPIKE_FRAME = "misc_3", "misc_4"


@register(0x17)
class Gimmick(GameObject):
    name = "Gimmick"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/misc")
        self.width, self.height = 0x80, 0x20                  # move.w #$2080,height_pixels(a0)
        self.priority = 0x7FFF
        self.home_x, self.home_y = x, y                       # objoff_30 / objoff_32
        self.angle = 0
        if subtype == 0x00:
            self.frame = SPIKE_FRAME
            self.collision_flags = SPIKE_FLAGS
            self.code = self.spike_ball
        elif subtype == 0x18:
            self.frame = CACTUS_FRAME
            self.code = self.scrolling_cactus_init
        else:                                                 # $20 and anything this port does not know
            self.frame = CACTUS_FRAME
            self.code = self.still
        self.base_x = x                                       # objoff_40: where the scrolling cactus "really" is

    # ---- subtype $00: the spike ball ---------------------------------------------------------------------------------
    def spike_ball(self):
        sin, cos = calc_sine(self.angle)
        self.y = self.home_y + ((sin * SPIKE_RADIUS_Y) >> 8)
        self.x = self.home_x + ((cos * SPIKE_RADIUS_X) >> 8)
        self.angle = (self.angle + 1) & 0xFF
        # DeleteNotInRangeNoUpadteOgX: gone when its centre point AND the ball itself are $128 pixels away; it keeps
        # the position from the object list, so it always comes back swinging around its centre
        sx = self.world.sonic.x
        if abs(s16(self.home_x - sx)) >= 0x128 and abs(s16(self.x - sx)) >= 0x128:
            self.unload(remember_position=False)

    # ---- subtype $18: the cactus that scrolls ----------------------------------------------------------------------
    def scrolling_cactus_init(self):
        self.base_x = self.x                                  # move.w x_pos(a0),objoff_40(a0)
        self.code = self.scrolling_cactus
        self.scrolling_cactus()

    def scrolling_cactus(self):
        """ScrollingCactiAction: x = base + (base - 160 - camera x) / 8"""
        base = self.base_x
        d1 = s16(base - 160 - self.world.camera.x) >> 3
        self.x = base + d1
        if abs(s16(base - self.world.sonic.x)) >= 0x128:      # MarkObjGone2 with d0 = objoff_40
            if SCROLLING_CACTI_DRIFT:
                self.unload()
            else:
                self.x = base
                self.unload()

    # ---- subtype $20: the cactus that does not ---------------------------------------------------------------------
    def still(self):
        self.check_onscreen()                                 # MarkObjGone
