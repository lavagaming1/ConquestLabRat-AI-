"""Object 01 - Monitor (Obj26 in s2.asm ~29335) and its floating icon (ObjMonitorsContent ~29565).

This hack builds the monitor from TWO objects.  The box only does the collision and the drawing; the picture on its
screen is a separate little object (`MonitorIcon`) that sits on top of the box, flickers, and - when the box breaks -
floats up and gives the power-up.  (In Sonic 2 the icon was drawn by the monitor itself.)

The subtype
-----------
    low nibble    what the monitor holds (see game/powerups.py): 2 = 10 rings, 3 = invincibility, 4 = lightning
                  shield, 5 = fire shield, 6 = bubble shield, 7 = speed shoes, 8 = Robotnik
    high nibble   anything but 0 swaps the picture of the speed shoes for the one in `monitor_extra` (the hack's
                  DMA of `ArtUncExtraMonitor` over the shoes tiles).  Arid Valley's one shoes monitor is $17.
    $FF           "already broken": the object manager makes this out of the layout entry of a monitor Sonic
                  destroyed earlier, so it stays broken when you come back (Break writes $FF into the entry).

How it is broken
----------------
Touching it is handled by game/touch.py (`_monitor`): a rolling / jumping Sonic bounces off and the monitor's `routine`
becomes 4.  The monitor notices on its next run, and the one after that it breaks (Obj26_Break): sound, the icon is
let go, the box turns into the broken box.

You can also stand on a monitor, and walk into it: it is solid except to a Sonic who is attacking (rolling / jumping),
who passes into it and breaks it.
"""
from engine.m68k import s16
from game import powerups
from game.objbase import GameObject
from game.objects import register
from game.solid import solid_always, STAND_BIT, PUSH_BIT


@register(0x01)
class Monitor(GameObject):
    name = "Monitor"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/monitor")
        self.priority = 0x180
        self.icon = None
        if subtype & 0x80:                                    # ObjMonitorTypeBroken
            self.frame = "mon_1"
            self.width = 0xF
            self.code = self.scenery
        else:
            self.frame = "mon_0"
            self.code = self.init

    # ---- Obj26: set up, and make the icon ----------------------------------------------------------------
    def init(self):
        self.x_radius = self.y_radius = 0xE
        self.height = 0xE
        self.width = 0xF
        self.collision_flags = 0x46                           # item (01), size 6
        self.routine = 0
        icon = MonitorIcon(self.world, self.x - 2, self.y, self.subtype, self)
        self.icon = icon
        self.world.objects.add(icon)                          # Create_New_Sprite: the lowest free slot
        self.code = self.main

    # ---- Obj26_Main ----------------------------------------------------------------------------------------
    def main(self):
        if self.routine:                                      # Touch_Monitor says: break now (done on the next run)
            self.code = self.break_
            return self.check_gone()
        if self.routine_secondary:                            # it was hit from underneath and is falling back down
            self.move_and_fall()
            d, _ = self.world.collision.obj_floor(self.x, self.y, self.y_radius)
            if d < 0:
                self.y += d                                   # out of the ground again
                self.y_vel = 0
                self.routine_secondary = 0
        sonic = self.world.sonic
        # SolidObject_Monitor_Sonic: if he is standing on it the solid code keeps him there; if not, it only
        # stops Sonic when he is NOT attacking (an attack animation goes straight into it)
        if self.status & (1 << STAND_BIT) or not sonic.attacking:
            solid_always(self, sonic, 0x1A, 0xF, 0x10, self.x)
        self.check_gone()

    # ---- Obj26_Break -----------------------------------------------------------------------------------------
    def break_(self):
        sonic = self.world.sonic
        if self.status & ((1 << STAND_BIT) | (1 << PUSH_BIT)):          # someone was standing on / pushing it
            sonic.status &= 0xD7                                        # no longer on an object, not pushing
            sonic.status |= 2                                           # "in the air": he must not walk on thin air
        self.world.play_sfx("break_item")
        icon = self.icon
        if icon is not None:
            icon.parent = self.parent                                   # whoever broke it gets the power-up
            icon.release()
            self.icon = None                                            # ChildAddr4 := 0: the box no longer owns it
        self.frame = "mon_1"                                            # addq.b #1,mapping_frame: the broken box
        if self.layout is not None:
            self.layout.subtype = 0xFF                                  # a monitor that stays broken
        self.code = self.broken
        self.check_gone()

    def broken(self):
        # From here on the asm's routine no longer reaches Add_SpriteToCollisionResponseList: nothing can touch it.
        # (It was still on the list for the frames before this one - that is why the flag is cleared only now.)
        self.collision_flags = 0
        self.check_gone()

    # ---- an already broken monitor (ObjMonitorTypeBroken: just MarkObjGone) ----------------------------------------
    def scenery(self):
        self.check_onscreen()

    # ---- Obj26ChkDeleteTwoPlayersDestroy -----------------------------------------------------------------------------
    def check_gone(self):
        """Go away when Sonic is $128 pixels away sideways or $100 pixels away vertically (the original has the extra
        vertical test for monitors).  The layout entry is let go again, so the monitor comes back when Sonic does."""
        sonic = self.world.sonic
        dx = abs(s16(self.x - sonic.x))
        dy = abs(s16((self.y & 0xFFF) - sonic.y))
        if dx < 0x128 and dy < 0x100:
            return True
        if self.icon is not None and self.icon.alive:                   # DeleteObject2 on the icon
            self.icon.delete()
        self.unload()
        return False


class MonitorIcon(GameObject):
    """ObjMonitorsContent: the picture on the monitor's screen.

        attached   follows the box (6 pixels above its centre) and is hidden for 1 frame in 16 - the flicker
        rising     released by the box: shoots up at 3 pixels a frame, slowing down by $18 per frame
        waiting    at the top it gives the power-up and stays for 30 more frames
    """
    name = "MonitorIcon"

    def __init__(self, world, x, y, subtype, monitor):
        GameObject.__init__(self, world, x, y)
        self.monitor = monitor
        self.kind = subtype & 0xF
        self.priority = 0x100
        self.render_flags = monitor.render_flags                # (ObjectCopyRam copied the box's flags)
        self.status = monitor.status & 3
        if self.kind == 7 and subtype & 0xF0:                   # the replacement picture for the shoes
            self.sheet = world.assets.sheet("objects/monitor_extra")
            self.frame = "extra_0"
        else:
            self.sheet = world.assets.sheet("objects/monitor")
            self.frame = "mon_%d" % self.kind
        self.timer = 0
        self.code = self.attached

    def attached(self):
        box = self.monitor
        if not box.alive:                                       # `tst.l (a1) / beq DeleteObject`: the box is gone
            return self.delete()
        self.y = box.y - 6
        self.visible = (self.world.frame & 0xF) != 0

    def release(self):
        """DrawContentReEnableDisplay: the box broke."""
        self.visible = True
        self.y_vel = -0x300
        self.code = self.rising

    def rising(self):
        """DrawContentAndMove"""
        if self.y_vel >= 0:                                     # at the top
            return self.give()
        self.y_vel += 0x18
        self.move()

    def give(self):
        """ObjContentDoneFloat: hand over the power-up, then stay for $1D + 1 frames."""
        self.timer = 0x1D
        self.code = self.wait
        powerups.give(self.world, self.parent, self)
        self.wait()

    def wait(self):
        """Obj_Wait: count down, then DeleteObject."""
        self.timer -= 1
        if self.timer < 0:
            self.delete()
