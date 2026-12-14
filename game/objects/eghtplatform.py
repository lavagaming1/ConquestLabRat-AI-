"""Object 1C - the "Eght" platform (ObjEghtPlatformMovement, s2.asm 35722).  Arid Valley places one.

Nine small platforms in a column, each one running through the same loop but a little later than the one below it.  Every
platform is a 32 pixel wide slab you can stand on and jump up through, that moves like this (a table lookup every 4 frames,
so the whole loop takes 256 frames):

    sideways   a triangle wave: the speed goes 0 -> +4 -> 0 -> -4 -> 0 pixels a frame
    up / down  "square": down 4 pixels a frame for 64 frames, still for 64, up for 64, still for 64

Because platform number n starts n steps (16 frames) further into the loop, the column ripples.

    EghtPlatform   the controller.  Makes the nine platforms (40 pixels apart, going UP from its own position), then only
                   watches for Sonic being far away.  Not drawn.
    WavePlatform   one platform (ObjNewSineWaves / TestActionV).
"""
from engine.m68k import s16
from game.objbase import GameObject
from game.objects import register
from game.solid import platform_object

PLATFORMS = 9
SPACING = 0x28
PHASE_STEP = 0x10                                  # each platform starts 16 frames later in the loop
# VPath_Y_Table: the triangle wave, 64 entries   0,2,..16,..0,-2,..-16,..  (twice)
VPATH_Y = tuple(v for _ in range(2) for v in (0, 2, 4, 6, 8, 10, 12, 14, 16, 14, 12, 10, 8, 6, 4, 2,
                                               0, -2, -4, -6, -8, -10, -12, -14, -16, -14, -12, -10, -8, -6, -4, -2))
# SquareOrbit_X_Table: 16 x +16, 16 x 0, 16 x -16, 16 x 0
SQUARE_X = (16,) * 16 + (0,) * 16 + (-16,) * 16 + (0,) * 16


@register(0x1C)
class EghtPlatform(GameObject):
    name = "EghtPlatform"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False
        self.platforms = []                       # objoff_30..
        self.code = self.init

    def init(self):
        """ObjEghtPlatformMovement: make the platforms (right after this object in the table), then carry on with the check."""
        w = self.world
        for i in range(PLATFORMS):
            plat = WavePlatform(w, i * PHASE_STEP, self.x, self.y - i * SPACING)
            w.objects.add(plat, after=self)       # Create_New_Sprite3
            self.platforms.append(plat)
        self.code = self.check_offscreen
        self.check_offscreen()

    def check_offscreen(self):
        """Far from Sonic (a whole $128 pixels): the platforms go at once, this object one frame later."""
        if abs(s16(self.x - self.world.sonic.x)) >= 0x128:        # CheckPlaneoffScreen
            for plat in self.platforms:
                plat.code = plat.delete
            self.code = self.unload_later

    def unload_later(self):
        self.unload(remember_position=False)                      # DeleteStateWithRespawn

    def debug_text(self):
        return "EghtPlatform (%04X,%04X)" % (self.x & 0xFFFF, self.y & 0xFFFF)


class WavePlatform(GameObject):
    name = "WavePlatform"

    def __init__(self, world, phase, x, y):
        GameObject.__init__(self, world, x, y)
        self.sheet = world.assets.sheet("objects/springvine")
        self.frame = "vine_3"                     # the big platform; palette line 0
        self.phase = phase                        # angle+1: counts frames, one table step every 4
        self.visible = False
        self.code = self.init

    def init(self):
        """ObjNewSineWaves: set up, and carry on with the first frame of TestActionV."""
        self.render_flags = 4
        self.width, self.height = 0x10, 0x28
        self.priority = 0x200
        self.visible = True
        self.code = self.action
        self.action()

    def action(self):
        """TestActionV: speeds from the two tables, move, count, and be a platform."""
        index = (self.phase >> 2) & 0x3F
        self.x_vel = VPATH_Y[index] << 6
        self.y_vel = SQUARE_X[index] << 6
        old_x = self.x
        self.move()
        self.phase = (self.phase + 1) & 0xFF
        platform_object(self, self.world.sonic, 0x10, 0x20, old_x)
