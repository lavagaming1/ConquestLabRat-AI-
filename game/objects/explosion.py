"""The three little objects every destroyed badnik leaves behind:

    Explosion  (Obj27, s2.asm ~47707)   the puff of smoke; it also lets the animal out
    Animal     (Obj28, s2.asm ~27990)   a freed animal hopping away (Arid Valley's animal is the mouse)
    Points     (Obj29, s2.asm ~28482)   the "100" / "200" / "500" ... that floats up

In the original the badnik is turned INTO the explosion in its own object slot (`move.l #Obj27,(a1)`).
`GameObject.destroy()` does the same: it puts an Explosion where the badnik was.
"""
from engine.m68k import s16
from engine.sprites import ObjAnimator
from game.objbase import GameObject

# Points frame = chain index: 0 -> 100, 1 -> 200, 2 -> 500, 3 -> 1000, 5 -> 10000 (the 16th enemy in a row)
PTS_FRAME = {0: "pts_0", 1: "pts_1", 2: "pts_2", 3: "pts_3", 5: "pts_5"}


class Explosion(GameObject):
    name = "Explosion"

    def __init__(self, world, x, y, chain_index=0, animal=True):
        GameObject.__init__(self, world, x, y)
        self.chain = chain_index
        self.with_animal = animal
        self.priority = 0x80
        self.width = 0x0C
        self.sheet = world.assets.sheet("objects/explosion")
        self.anim = ObjAnimator(world.assets.animations("objects/explosion_anims"), "boom")
        self.code = self.start

    def start(self):
        """Obj27_InitWithAnimal -> Obj27_Init: let the animal out, make the noise, then fall into the main routine."""
        if self.with_animal:
            self.world.objects.add(Animal(self.world, self.x, self.y, self.chain))
        self.world.play_sfx("break_item")
        self.code = self.main
        self.main()

    def main(self):
        self.anim.step()
        if self.anim.finished:                 # the fifth picture is over: gone
            return self.delete()
        self.frame = self.anim.frame


class Animal(GameObject):
    """Obj28: pops out of the explosion with a hop (y_vel -$400), lands, then runs and bounces until it leaves the screen."""
    name = "Animal"
    # Arid Valley's animal: Obj28_ZoneAnimals gives "Mouse" for this zone slot: x speed -$200, hop -$380
    GROUND_X_VEL, GROUND_Y_VEL = -0x200, -0x380

    def __init__(self, world, x, y, chain_index=0):
        GameObject.__init__(self, world, x, y)
        self.sheet = world.assets.sheet("objects/animal")
        self.y_radius = 0xC
        self.render_flags = 1                  # the art is mirrored (it runs to the left)
        self.priority = 0x300
        self.width = 8
        self.frame = "mouse_2"
        self.y_vel = -0x400
        self.chain = chain_index
        self.code = self.start

    def start(self):
        """Obj28_InitRandom: set up (done in __init__), and - since "objoff_3C == 0" - also spawn the score popup."""
        self.world.objects.add(Points(self.world, self.x, self.y, self.chain), after=self)
        self.code = self.main

    def _floor(self):
        d, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
        return d

    def main(self):
        """Obj28_Main: still tumbling out of the explosion - fall until we touch the ground."""
        if not self.world.is_on_screen(self):
            return self.delete()
        self.move_and_fall()
        if self.y_vel >= 0:
            d = self._floor()
            if d < 0:
                self.y += d
                self.x_vel = self.GROUND_X_VEL
                self.y_vel = self.GROUND_Y_VEL
                self.frame = "mouse_1"
                self.code = self.walk

    def walk(self):
        """Obj28_Walk: run along and hop whenever we land."""
        self.move_and_fall()
        self.frame = "mouse_1"
        if self.y_vel >= 0:
            self.frame = "mouse_0"
            d = self._floor()
            if d < 0:
                self.y += d
                self.y_vel = self.GROUND_Y_VEL
        if not self.world.is_on_screen(self):
            self.delete()


class Points(GameObject):
    """Obj29: the number floats up (y_vel -$300, slowing by $18 each frame) and disappears when it starts to fall."""
    name = "Points"

    def __init__(self, world, x, y, chain_index=0):
        GameObject.__init__(self, world, x, y)
        self.sheet = world.assets.sheet("objects/points")
        self.frame = PTS_FRAME.get(chain_index, "pts_0")
        self.priority = 0x80
        self.width = 8
        self.y_vel = -0x300
        self.code = self.main

    def main(self):
        if self.y_vel >= 0:
            return self.delete()
        self.move()
        self.y_vel += 0x18
