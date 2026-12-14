"""Masher: shows its animation and does nothing else (yet)."""
from engine.sprites import ObjAnimator
from game.objbase import GameObject
from game.objects import register


@register(0x61)                                  # a free id (it is ObjNull in your Sprite_ListingK too)
class Masher(GameObject):
    name = "Masher"                              # shown in the F4 labels and in the inspector

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.initial_y_pos = self.y 
        self.sheet = world.assets.sheet("objects/Masher")
        self.anim = ObjAnimator(world.assets.animations("objects/Masher_anims"), "idle")
        self.priority = 0x180                    # lower number = drawn in front (Sonic is 0x100)
        self.code = self.run                     # what the object does every frame
        self.anim.step()                         # choose the first picture right now,
        self.frame = self.anim.frame             # so there is something to draw before the first update
        self.y_vel = -0x400 #ok set flag 
       
      
#----------------------------------------------------------------------------------------------------------
    def run(self):
        self.anim.step()                         # one tick of the animation
        self.frame = self.anim.frame             # GameObject.draw() draws self.frame from self.sheet
        self.move()  
        self.y_vel += 0x18 #ok set flag 
        if self.y > self.initial_y_pos:          # fallen back below where it started?
            self.y = self.initial_y_pos          # move.w d0,y_pos(a0)
            self.y_vel = -0x400                  # move.w #-$400,y_vel(a0)        
        self.check_onscreen()                    # go away when Sonic is far off; comes back with him