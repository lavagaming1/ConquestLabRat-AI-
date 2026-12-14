"""Object 02 in Objects.bin - the path swapper (Obj03 in s2.asm ~46024).

The level's collision comes in two layers ("paths"): every block says which of its two collision shapes is solid for
path 1 and which for path 2.  Sonic walks on one of them (`top_solid_bit` / `lrb_solid_bit` = $C/$D for path 1,
$E/$F for path 2).  A path swapper is an invisible line - vertical or horizontal - that moves Sonic from one path to
the other when he crosses it.  That is how a loop can be solid on the way in and open on the way out.

The subtype
    bits 0-1   how long the line is:  0 = $20, 1 = $40, 2 = $80, 3 = $100 pixels to each side of the object
    bit 2      set: a HORIZONTAL line, crossed going up / down.   clear: a VERTICAL line, crossed going left / right
    bit 3      crossing to the right / downwards  puts Sonic on path 2 (clear: path 1)
    bit 4      crossing to the left  / upwards    puts Sonic on path 2 (clear: path 1)
    bit 5      after crossing to the right / downwards he is drawn in FRONT of the high-priority tiles
    bit 6      the same for crossing to the left / upwards
    bit 7      only works when Sonic is on the ground (a jump over the line changes nothing)
The object's x-flip ("mirrored" in the level editor) turns the path change off but keeps the priority change.

It only reacts when Sonic's centre is less than $40 pixels from the line when he crosses it, and within the line's length.
"""
from game.objbase import GameObject
from game.objects import register

RADII = (0x20, 0x40, 0x80, 0x100)


@register(0x02)
class PathSwapper(GameObject):
    name = "PathSwapper"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False                                   # (the original draws it only in competition mode)
        self.horizontal = bool(subtype & 4)
        self.radius = RADII[subtype & 3]
        if self.horizontal:                                    # for the debug view: a wide, thin box
            self.width, self.height = self.radius, 4
        else:
            self.width, self.height = 4, self.radius
        sonic = world.sonic
        line, pos = (self.y, sonic.y) if self.horizontal else (self.x, sonic.x)
        self.side = 1 if line < pos else 0                     # which side of the line Sonic is on (objoff_34)
        self.code = self.main

    def main(self):
        if not self.world.debug.fly:                           # (the original skips this in debug placement mode)
            self.test(self.world.sonic)
        self.check_onscreen()

    def test(self, p):
        """sub_1CDDA (vertical line) / sub_1CF42 (horizontal line)"""
        if self.horizontal:
            line, pos, along_line, p_along = self.y, p.y, self.x, p.x
        else:
            line, pos, along_line, p_along = self.x, p.x, self.y, p.y
        sub = self.subtype
        if self.side == 0:                                     # he was before the line ...
            if line > pos:
                return                                         # ... and still is
            self.side = 1
            path_bit, priority_bit = 3, 5                      # crossing "forwards" (right / down)
        else:
            if line <= pos:
                return
            self.side = 0
            path_bit, priority_bit = 4, 6                      # crossing "backwards" (left / up)
        r = self.radius
        if not along_line - r <= p_along < along_line + r:     # outside the length of the line
            return
        if sub & 0x80 and p.status & 2:                        # bit 7: grounded Sonic only
            return
        if abs(pos - line) >= 0x40:                            # he crossed, but his centre is too far from the line
            return
        if not self.render_flags & 1:
            p.top_solid_bit, p.lrb_solid_bit = 0x0C, 0x0D
            if sub & (1 << path_bit):
                p.top_solid_bit, p.lrb_solid_bit = 0x0E, 0x0F
        p.high_priority = bool(sub & (1 << priority_bit))      # bit 15 of Sonic's art_tile

    def debug_text(self):
        return "PathSwapper %s r=$%X sub=%02X side=%d" % ("horizontal" if self.horizontal else "vertical", self.radius, self.subtype, self.side)
