"""GameObject - the base of Sonic, springs, monitors, badniks ... (the asm calls one of these an "SST").

Differences to the Mega Drive version that make it easier to read:

* No fixed 128-object table and no byte offsets (x_pos(a0), objoff_34(a0) ...).  An object is a
  Python object, so each one simply has its own named variables (self.timer, self.child ...).
* The "routine" / `move.l #Routine,(a0)` trick becomes a plain function reference:

        self.code = self.wait      # next frame the object runs self.wait()

* Positions are 16.16 fixed point like the asm (`x_l`, `y_l`), but you normally use the whole-pixel
  properties `self.x` / `self.y`.  Setting `self.x = 100` keeps the sub-pixel part, exactly like
  `move.w d0,x_pos(a0)` does.
* Velocities are 8.8 fixed point (256 = one pixel per frame), as in the asm.
"""
from engine import sprites
from engine.m68k import s16

ST_XFLIP, ST_YFLIP = 0x01, 0x02          # render_flags bits 0 and 1 (mirrored in `status`)


class GameObject:
    obj_id = -1                  # the id used in Objects.bin
    name = "object"
    silhouette = True            # behind a layer (a sand fall ...) this object shows up as a white shape on it - False = it is just hidden
                                 # (engine/layers.py: the `silhouette` settings of the layers decide whether that trick is on at all)

    def __init__(self, world, x, y, subtype=0, flags=0):
        self.world = world
        self.x_l = x << 16                 # 16.16 fixed point
        self.y_l = y << 16
        self.x_vel = 0                     # 8.8 fixed point
        self.y_vel = 0
        self.subtype = subtype
        self.render_flags = flags & 3      # bit 0 = mirrored left/right, bit 1 = flipped up/down
        self.status = flags & 3
        self.code = self.init              # what runs this frame; routines replace it
        self.layout = None                 # the Objects.bin entry this object was created from
        self.alive = True
        self.visible = True
        self.sheet = None                  # SpriteSheet to draw from
        self.frame = None                  # frame name inside the sheet
        self.rotation = 0.0                # degrees, CLOCKWISE on screen: the sprite is turned by this much when it is drawn (no extra
                                           # frames needed; it changes the picture only, not the hitbox).  Try  self.rotation += 4
        self.rotation_pivot = (0, 0)       # the point it turns around: an offset from the object's x, y ((0, 0) = the object itself)
        self.rotation_smooth = False       # True = soft edges, False = hard pixels like the rest of the art
        self.priority = 0x180              # lower number = drawn in front ("priority" word of the SST)
        self.high_priority = False         # True = drawn in front of the foreground's high-priority tiles
        self.width = 8                     # width_pixels: half width, used for "is Sonic standing on me"
        self.height = 8
        self.collision_flags = 0           # TouchResponse: bits 6-7 type, bits 0-5 size index
        self.collision_property = 0
        self.slot = 0                      # place in the object table: decides run order and who is drawn on top
        self.draw_slot = None              # None: drawn in front of / behind others of the same priority by `slot`; a few
                                           # objects use another number here (the asm draws by the order objects were SET UP in)
        self.subtype2 = 0                  # the byte after the subtype (saved in the layout entry by a few objects)
        self.routine = 0                   # set to 4 by TouchResponse when Sonic touches an item / breaks a monitor
        self.routine_secondary = 0         # monitors: set to 4 when hit from below
        self.parent = None                 # the object that created this one (or broke it)
        self.boss_hitcount = 0             # bosses: hits left; 0 = an ordinary enemy
        self.swing_accel = 0               # Swing_UpAndDown: $40(a0) how fast y_vel changes per frame
        self.swing_limit = 0               #                  $3E(a0) the speed it swings between (+-)
        self.swing_down = False            #                  bit 0 of $38(a0): False = speeding up, True = slowing down

    # ---- position ----------------------------------------------------------------------------
    @property
    def x(self):
        return self.x_l >> 16

    @x.setter
    def x(self, value):
        self.x_l = (value << 16) | (self.x_l & 0xFFFF)

    @property
    def y(self):
        return self.y_l >> 16

    @y.setter
    def y(self, value):
        self.y_l = (value << 16) | (self.y_l & 0xFFFF)

    @property
    def facing_left(self):
        return bool(self.status & ST_XFLIP)

    # ---- movement (ObjectMove / ObjectMoveAndFall) -----------------------------------------------
    def move(self):
        """ObjectMove: add the velocity to the position."""
        self.x_l += s16(self.x_vel) << 8
        self.y_l += s16(self.y_vel) << 8

    def move_and_fall(self, gravity=0x38):
        """ObjectMoveAndFall: gravity first, then move (the new velocity is already used for this move)."""
        self.y_vel = s16(self.y_vel + gravity)
        self.move()

    def swing_up_and_down(self):
        """Swing_UpAndDown (s2.asm ~68804): the vertical wave of flying badniks.  y_vel changes by `swing_accel` every
        frame, first one way until it passes -swing_limit, then the other way until it passes +swing_limit, and so on.
        (The extreme values are held for two frames: the asm takes the step back after turning round.)"""
        accel, vel, limit = self.swing_accel, s16(self.y_vel), self.swing_limit
        if not self.swing_down:                      # speeding UP: y_vel gets smaller
            accel, limit = -accel, -limit
            vel = s16(vel + accel)
            if vel > limit:
                self.y_vel = vel
                return
            self.swing_down = True                   # reached the top: turn round and go the other way
            accel, limit = -accel, -limit
        vel = s16(vel + accel)                       # slowing down: y_vel gets bigger
        if vel < limit:
            self.y_vel = vel
            return
        self.swing_down = False                      # reached the bottom
        self.y_vel = s16(vel - accel)

    # ---- life cycle --------------------------------------------------------------------------------
    def init(self):
        """First routine.  Subclasses override; call `self.code = ...` to pick the next one."""

    def update(self):
        """Called once per frame by the object manager."""
        self.code() # what does this do ? 

    def delete(self):
        """Delete_Current_Sprite: remove for good.  The layout entry stays marked as loaded, so it does not
        come back - this is what happens to a destroyed badnik."""
        self.alive = False
        self.world.objects.remove(self)

    def unload(self, remember_position=True):
        """MacroDeleteAndUpdateObj: leave the world but remember where we are, so the object comes back
        when Sonic returns (the layout entry is updated and allowed to load again).

        `remember_position=False` is MacroMarkObjNoUpdate: the entry is allowed to load again but keeps the position
        it had in Objects.bin (objects that move around a centre point use it, so they always return to the centre)."""
        if self.layout is not None:
            if remember_position:
                self.layout.x = self.x
                self.layout.y = self.y
                self.layout.render_flags = self.render_flags
            self.layout.loaded = False
        self.delete()

    def check_onscreen(self, x=None, limit=0x128):
        """MacroChkObOnscreen: objects only live while Sonic is within $128 pixels horizontally.
        Returns True when the object is still alive (and unloads it when not).

        `x` is the position to measure (default: the object's own x - a few objects measure from where they were
        made), `limit` the distance (Sprite_OnScreen_Test2, used by the rocks, allows $228)."""
        dx = abs(s16((self.x if x is None else x) - self.world.sonic.x))
        if dx >= limit:
            self.unload()
            return False
        return True

    # ---- what TouchResponse does to an object -----------------------------------------------------
    def touched_item(self, sonic):
        """Sonic touched an item (collision type 01, not a monitor).  The asm sets `routine` to 4 and the
        object's own code reacts next time it runs."""
        self.routine = 4

    def broken_by(self, sonic):
        """Sonic jumped into a monitor (Touch_Monitor .okaytodestroy)."""
        self.routine = 4
        self.parent = sonic

    def destroy(self, chain_index):
        """Touch_EnemyNormal: the object turns into an explosion + a freed animal + a score popup, in the same
        slot.  `chain_index` 0..3 picks 100/200/500/1000, 5 = the 10000 point bonus."""
        from game.objects.explosion import Explosion
        boom = Explosion(self.world, self.x, self.y, chain_index)
        self.world.objects.replace(self, boom)
        self.alive = False

    # ---- drawing ---------------------------------------------------------------------------------
    def draw(self, surface, cam_x, cam_y):
        if not self.visible:
            return
        if self.sheet is None:
            if sprites.MASK_MODE:
                return          # (the box is not part of the object's shape)
            return self.draw_placeholder(surface, cam_x, cam_y)      # no art at all: a magenta box, so you can still see and debug it
        if self.frame is None:
            return          # it HAS art but has not picked its picture yet: an object made in the middle of a frame (a new shield,
                            # the insta-shield that replaces a lost one, an explosion) first runs in the NEXT frame.  That one frame
                            # used to show the magenta box; now it shows nothing, like the asm (the slot had already been drawn).
        self.sheet.draw(surface, self.frame, self.x - cam_x, self.y - cam_y,
                        bool(self.render_flags & ST_XFLIP), bool(self.render_flags & ST_YFLIP),
                        self.rotation, self.rotation_pivot, self.rotation_smooth)

    def draw_placeholder(self, surface, cam_x, cam_y):
        """A box for objects that have no art yet (so you can still see and debug them)."""
        import pygame
        w, h = max(self.width, 8), max(self.height, 8)
        pygame.draw.rect(surface, (255, 0, 255), (self.x - cam_x - w, self.y - cam_y - h, w * 2, h * 2), 1)

    # ---- helpers for the debug view ---------------------------------------------------------------
    def debug_text(self):
        return "%s %02X:%02X (%04X,%04X)" % (self.name, max(self.obj_id, 0), self.subtype, self.x & 0xFFFF, self.y & 0xFFFF)

    def hitbox(self):
        """Touch box (x0, y0, x1, y1) or None - what TouchResponse tests Sonic against."""
        from game.touch import TOUCH_SIZES
        if not self.collision_flags:                    # 0 = "can't be touched"
            return None
        w, h = TOUCH_SIZES[min(self.collision_flags & 0x3F, len(TOUCH_SIZES) - 1)]
        return self.x - w, self.y - h, self.x + w, self.y + h
    def O4bChkScreen(self):
        if abs(self.x - self.world.sonic.x) >= 0x128:     # was: (self.x - self.world.sonic.x) >= 0x128
             self.unload()    
            # ok ok so here it should un load child sprite as well    
             self.Flame.unload()            
             return # i wan this routine in the buzzer file ?? 