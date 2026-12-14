"""Object 18 - the floating platforms of Arid Valley (ObjAvzPlatforms in s2.asm ~23494).

The subtype picks how it moves; the asm turns it into a table index with `subtype * 1.5`:

    $00   circles on the spot   (AVZPtfmMove)                    - not used by the level, not ported
    $04   moves along a diagonal   (AVZptfmDiaognall)            - not used, not ported
    $08   bobs up and down   (AVZPtfmMoveUpDown)                 - not used, not ported
    $0C   stands still   (AVZPtfmStill)       <- all four platforms of Arid Valley are this one
    $10   bobs up and down, the other way round                  - not used, not ported

It is a 64 x 16 metal slab you can stand on and jump up through (game/solid.py `platform_object`).  Its surface is
$20 pixels above the object's position, and it half-width is $20.
"""
from engine.m68k import s16
from game.objbase import GameObject
from game.objects import register
from game.solid import platform_object

SURFACE_HEIGHT = 0x20                  # moveq #$20,d3
HALF_WIDTH = 0x20                      # move.b #$20,width_pixels(a0)


@register(0x18)
class Platform(GameObject):
    name = "Platform"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/platform")
        self.frame = "ptfm_2"
        self.width, self.height = HALF_WIDTH, 8
        self.y_radius, self.x_radius = 8, 0x1C
        self.priority = 0x200
        self.home_x = x                                        # objoff_30
        self.home_y = y                                        # objoff_32
        self.code = self.still

    def still(self):
        """AVZPtfmStill -> AVZPtfmDrawAndSolid"""
        sonic = self.world.sonic
        sx = sonic.x
        # DeleteNotInRangeNoUpadteOgX: far away from its home AND from where it is -> unload, keep the home position
        if abs(s16(self.home_x - sx)) >= 0x128 and abs(s16(self.x - sx)) >= 0x128:
            return self.unload(remember_position=False)
        platform_object(self, sonic, HALF_WIDTH, SURFACE_HEIGHT, self.x)
