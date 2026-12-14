"""Object 1D - the horizontal spring vine (ObjHorizSpringVine, s2.asm 35449).  Arid Valley places 2 of them.

A row of ten brown balls hanging between two points that you can walk across.  It is a bridge that gives way:

  * the balls sag under Sonic - the nearer a ball is to his feet, the lower it goes - and spring back when he leaves;
  * jump while you stand on it and you are thrown much higher than a normal jump (the strength depends on where along the
    vine you stood: $480 at the ends up to $F00 in the middle), with a spring sound, and the vine flicks upwards;
  * charge a spin dash on it and the vine is destroyed: all ten balls fly off as flickering debris.

The objects
-----------
    HorizSpringVine   the controller.  Not drawn.  Makes the ten balls, works out which ball is closest to Sonic, runs its
                      own copy of the platform routine (the surface is the sagging ball, solid for Sonic only on top),
                      launches him, and puts the balls where they belong.
    VineBall          one ball.  Eases its own sag towards the target the controller's state asks for.

Things copied from the asm that look odd:
  * the balls are made in the LOWEST free slots (not after the controller), so a ball can run before or after the controller;
  * landing is tested against the surface at the ball's y + sag, but once he stands on it Sonic is put 23 pixels HIGHER than
    that ($17 - the controller passes the same number to both routines but only the second one subtracts it);
  * the sideways kick after the jump boost adds a register nobody loaded: for a right-facing Sonic it is the vine's half width
    plus 8 ($62), left over from the platform call - for a left-facing one it is +-$200;
  * the sag animation of the balls ("bounce") lasts one frame: the controller refills the counter every frame.
"""
from engine.collision import ST_AIR
from engine.m68k import s16
from game.objbase import GameObject
from game.objects import register, common
from game.solid import platform_object

BALLS = 10
SPACING = 0x12                                     # pixels between two balls
SPAN = BALLS * SPACING                             # objoff_2E: $B4
HALF_WIDTH = (SPAN >> 1) + 8                       # the platform's half width: $62
SURFACE = 0x17                                     # d3 for the platform routine
SAG_WEIGHTS = (0x00, 0x02, 0x0A, 0x12, 0x16, 0x1A, 0x16, 0x12, 0x0A, 0x02)         # SpringVineSagWeights
SAG_WEIGHTS_R = (0, -2, -0xA, -0x12, -0x16, -0x1A, -0x16, -0x12, -0xA, -2)         # ... the same, upside down
LAUNCH_SPEEDS = (0x480, 0x500, 0x700, 0x900, 0xB00, 0xF00, 0xB00, 0x900, 0x700, 0x680)   # SpringVineH_y_velsets
BOUNCE_TIME = 0x7E
ST_ON_OBJECT = 0x08


@register(0x1D)
class HorizSpringVine(GameObject):
    name = "HorizSpringVine"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False                      # the controller itself has no picture
        self.render_flags |= 4
        self.width = self.height = 0x2C
        self.balls = []                           # objoff_30..: the ten children, left to right
        self.span = 0                             # objoff_2E
        self.prev_status = 0                      # objoff_2D: was Sonic on it when this frame started?
        self.code = self.init

    # ------------------------------------------------------------------------------------------
    def init(self):
        """ObjHorizSpringVine: make the ten balls.  (The controller does not run its first frame as well.)"""
        w = self.world
        w.set_sfx_slot(0xA8, "bridge_collapse")           # move.l #sfx_BrdigeCollapse,SndDriverSndA8.w
        for i in range(BALLS):
            ball = VineBall(w, self, i, i * SPACING)
            w.objects.add(ball)                           # Create_New_Sprite: the lowest free slot
            self.balls.append(ball)
        self.span = SPAN
        self.code = self.control

    # ------------------------------------------------------------------------------------------
    def control(self):
        """ControllSpringVineParts"""
        p = self.world.sonic
        # the ball closest to Sonic (nearer than $7F pixels; the first one wins a tie)
        closest, best = None, 0x7F
        for ball in self.balls:
            d = abs(s16(ball.x - p.x))
            if d < best:
                best, closest = d, ball
        self.prev_status = self.status & 0xFF
        sag = s16(closest.sag) if closest is not None else 0
        platform_object(self, p, (self.span >> 1) + 8, SURFACE, self.x, sag=sag, land_d3=0)
        bounce = self.sonic_reaction(p, closest)
        for ball in self.balls:                           # .LoopHSpringVineAct
            ball.x = self.x + ball.offset - 0x3E
            ball.y = self.y - 0xA + ball.sag
            ball.bounce = bounce
        if abs(s16(self.x - p.x)) >= 0x128:               # CheckPlaneoffScreen
            for ball in self.balls:
                ball.code = ball.delete
            self.code = self.unload_later

    def unload_later(self):
        """DeleteStateWithRespawn: gone, but the layout entry may load it again (with the position it has in Objects.bin)."""
        self.unload(remember_position=False)

    # ------------------------------------------------------------------------------------------
    def sonic_reaction(self, p, closest):
        """SonicReactionToHSpringVine.  Returns what the asm leaves in d3: 0, or $7E when the vine has just been jumped
        from (every ball then gets its upward flick)."""
        if not self.prev_status & ST_ON_OBJECT:           # was he standing on it when the frame started?
            return 0
        if p.spindash_flag:
            return self.destroy_init(p)
        if not p.jumping:
            return 0
        index = closest.index if closest is not None else 0
        p.y_vel = s16(-LAUNCH_SPEEDS[index])
        p.status |= ST_AIR
        self.status &= ~ST_ON_OBJECT
        self.prev_status &= ~ST_ON_OBJECT
        p.status &= ~ST_ON_OBJECT
        p.spindash_flag = 0
        p.set_anim("roll")
        p.code = p.control                                # move.b #2,routine(a1)
        p.move_lock = 0
        add = HALF_WIDTH                                  # d1 is never set on this path for a right-facing Sonic: it still holds
        if p.status & 1:                                  # what the platform routine left in it ($62)
            p.flip_angle = (-p.flip_angle) & 0xFF
            add = -0x200
            if s16(p.inertia) < 0:
                add = 0x200
        p.inertia = s16(p.inertia + add)
        # (Displace_PlayerOffObject does nothing here: the bit it looks at was cleared above)
        self.world.play_sfx("spring")
        return BOUNCE_TIME

    def destroy_init(self, p):
        """.DestroyVineinit: spin dash charged while standing on it."""
        if not self.status & ST_ON_OBJECT:                # he is not really standing on it any more
            return 0
        p.spindash_flag = 0
        p.set_anim("roll")
        self.code = self.destroy
        self.status &= ~ST_ON_OBJECT                      # Displace_PlayerOffObject
        p.status &= ~ST_ON_OBJECT
        p.status |= ST_AIR
        self.world.play_sfx_slot(0xA8)                    # PlaySfxSpecial sfx_SSGoal  (= whatever slot $A8 points at)
        return 0

    def destroy(self):
        """.DestroyVine: every ball becomes debris; this object deletes itself the next time it runs, and - unlike an unload -
        leaves its layout entry loaded, so the vine does not come back."""
        for ball in self.balls:
            ball.code = ball.set_up_flicker
        self.code = self.delete

    def debug_text(self):
        return "HorizSpringVine (%04X,%04X) %s" % (self.x & 0xFFFF, self.y & 0xFFFF, self.code.__name__)


class VineBall(GameObject):
    """One ball of the vine (.VineSegsInitDisplay / BallCalculateYOffsets)."""
    name = "VineBall"

    def __init__(self, world, parent, index, offset):
        GameObject.__init__(self, world, parent.x, parent.y)
        self.parent = parent                      # parent3
        self.index = index                        # angle+1: which of the ten it is (0..9)
        self.offset = offset                      # objoff_30: how far along the vine
        self.sag = 0                              # objoff_34: how far down it hangs right now (smoothed)
        self.bounce = 0                           # objoff_2B: the controller sets this to $7E for the frame of the jump boost
        self.sheet = world.assets.sheet("objects/springvine")
        self.frame = "vine_0@3"                   # palette line 3
        self.render_flags = 4
        self.width = self.height = 0x2C
        self.priority = 0x200
        self.visible = False                      # it is put into the draw list by its first run
        self.code = self.init_display

    def init_display(self):
        self.visible = True
        self.code = self.calc_offsets

    def calc_offsets(self):
        """BallCalculateYOffsets: work out where this ball WANTS to hang and ease towards it (a quarter of the way a frame)."""
        parent, p = self.parent, self.world.sonic
        target = 0
        dip = False
        if self.bounce:                                       # the flick after a jump boost: weights upside down, x 8
            self.bounce = (self.bounce - 1) & 0xFF
            if not self.bounce & 0x80:
                self.bounce = BOUNCE_TIME
                target = SAG_WEIGHTS_R[self.index] * 8
                dip = True
        if not dip and parent.status & ST_ON_OBJECT:          # Sonic is standing on the vine
            target = SAG_WEIGHTS[self.index]
            dip = True
        if dip:
            dist = abs(s16(self.x - p.x))
            if dist < 0x30:                                   # and close to this ball: push it further down
                target += (0x20 - dist) >> 2
        step = s16(target - self.sag) >> 2
        self.sag = s16(self.sag + step)

    def set_up_flicker(self):
        """.SetUpFlicker: the vine was destroyed - fly off, flickering."""
        self.subtype = self.index
        self.x_vel, self.y_vel = common.indexed_velocity(self.subtype, 4)
        if self.render_flags & 1:
            self.x_vel = s16(-self.x_vel)
        self.code = self.flicker_move

    def flicker_move(self):
        common.flicker_move(self)
