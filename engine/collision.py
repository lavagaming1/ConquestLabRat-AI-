"""Floor, wall and ceiling collision - the Python version of your FindFloor / FindWall code.

Where it comes from (all line-by-line ports, the comments name the asm label)
    level/Misc/FindFloorsRoutines.asm   FindFloor, FindWall (sub_F264 / sub_F30C / sub_F4DC / sub_F584)
    s2.asm ~44182 .. 45100              DoAnglePos, Sonic_Angle, Sonic_WalkVertL/R, Sonic_WalkCeiling,
                                        CalcRoomInFront, CalcRoomOverHead, Sonic_CheckFloor,
                                        CheckCeilingDist, Check{Left,Right}{,Ceiling}Dist, ChkFloorEdge

How level collision is stored
-----------------------------
    block word (a cell of a chunk)   bits 0-9   block number (a wide level: bits 16 and up hold the rest of it, engine/wide.py)
                                     bit 10     x-flip      bit 11  y-flip
                                     bits 12,13 "solid from the top" / "solid from left, right, bottom", path 1
                                     bits 14,15 the same two bits for path 2
    collision index (per block)      2 bytes [path 1 shape, path 2 shape]      (IndexesSKAct1.bin; a wide level: any shape number)
    shape (1..255)                   16 height values (ColArray) and 16 width values (ColArray2) and an
                                     angle byte.  Signed: +1..+16 = solid from the bottom of the block up,
                                     -1..-16 = solid from the top of the block down, 0 = empty column.

What the sensors return
-----------------------
Every probe measures a distance in pixels from a point to the nearest solid surface:
    negative = the point is already inside the ground (push it out by that much)
    0        = exactly touching
    positive = that many pixels of air
The asm returns the distance in d1 and writes the surface angle through a4; here both come back
together as (distance, angle).

Parameter names that keep coming back
    bit    which of the block word's solidity bits to test ($C/$D = path 1, $E/$F = path 2)
    path   0 or 1 - which of the two bytes of the collision index to use
    flip   0 normally, $800 when searching upwards (the shape is read upside down)
    delta  +16 / -16: where to look next when the first block did not decide (down/right or up/left)
"""
from .m68k import s8


# ------------------------------------------------------------------------------------------
# status bits of a player object (same numbers as the asm, see Obj01)
# ------------------------------------------------------------------------------------------
ST_FACING_LEFT = 0x01      # bit 0: x-flip
ST_AIR = 0x02              # bit 1: in the air
ST_ROLL = 0x04             # bit 2: rolling (spin ball)
ST_ON_OBJECT = 0x08        # bit 3: standing on an object
ST_ROLLJUMP = 0x10         # bit 4: jumped out of a roll (no air control change)
ST_PUSH = 0x20             # bit 5: pushing against something
ST_UNDERWATER = 0x40       # bit 6: underwater
ST_BIT7 = 0x80


def quadrant(angle):
    """The "which way is down for Sonic" rounding used all over the asm.

    Angle 0 = flat floor, $40 = wall on his left side, $80 = ceiling, $C0 = wall on his right.
    The asm rounds with `(angle + $20) & $C0`, but nudges by one for angles $60-$DF so that
    exactly-on-the-border angles round the same way in both directions.  This is a copy of the
    `addi.b #$20 ... bpl ... addq/subq ... andi.b #$C0` block that opens DoAnglePos and CalcRoomInFront."""
    a = angle & 0xFF
    if ((a + 0x20) & 0x80) == 0:
        d0 = a + (1 if a & 0x80 else 0) + 0x1F
    else:
        d0 = a - (1 if a & 0x80 else 0) + 0x20
    return d0 & 0xC0


class Collision:
    """All the probes.  After every probe `primary_angle` / `secondary_angle` hold the angle bytes the
    asm keeps in Primary_Angle / Secondary_Angle (the first / second foot sensor)."""

    def __init__(self, level):
        self.primary_angle = 0
        self.secondary_angle = 0
        self.level = level
        self.col_index = level.col_index
        self.heights = memoryview(level.col_heights).cast("b")     # signed bytes
        self.widths = memoryview(level.col_widths).cast("b")
        self.angles = level.angles
        self.fg = level.fg
        self.chunks = level.chunks
        self.rows = len(self.fg)
        self.row_mask = level.row_mask       # a level that loops vertically (Arid Valley act 2): the chunk row wraps, Layout_row_index_mask
        self.trace = None            # set to a list to record every probe (used by the debug view)
        self.cur_path = 0            # Collision_addr: which of the two collision paths the last probe used

    # ------------------------------------------------------------------------------------
    # which block is under a pixel position - Find_Tile_FG
    # ------------------------------------------------------------------------------------
    def __deepcopy__(self, memo):
        """World.clone(): the probes only read the (huge, never changing) level data, so a copy shares it."""
        import copy
        return copy.copy(self)

    def block_word(self, x, y):
        """The block word at pixel (x, y).  Outside the layout it is empty (0).

        (The asm wraps y around a 32-row table and reads whatever follows a row for large x; the
        level boundaries stop the player from ever getting there, so "empty" is the sane answer.
        A level that LOOPS vertically (levels.py wrap_height) wraps the row the way Find_Tile_FG does - `(y >> 5) & Layout_row_index_mask` -
        so a position above the top or below the bottom is the other end of the level, and a negative y is fine; the rows the layout
        file has beyond the loop are never read.)"""
        if x < 0:
            return 0
        if self.row_mask is not None:
            cy = (y >> 7) & self.row_mask
        elif y < 0:
            return 0
        else:
            cy = y >> 7
        if cy >= self.rows:
            return 0
        row = self.fg[cy]
        cx = x >> 7
        if cx >= len(row):
            return 0
        return self.chunks[row[cx]][((y >> 4) & 7) * 8 + ((x >> 4) & 7)]

    def shape_of(self, block, path):
        """Collision shape number of a block for path 0 (primary) or 1 (secondary)."""
        i = block * 2 + path
        return self.col_index[i] if i < len(self.col_index) else 0

    def path_of(self, top_solid_bit):
        """DoAnglePos & co: `cmpi.b #$C,top_solid_bit` -> primary table, else secondary.

        The asm keeps the answer in the global `Collision_addr`, and objects that probe the floor
        (badniks, falling things, scattered rings) use whatever the player's last probe left there.
        `cur_path` is that global."""
        self.cur_path = 0 if top_solid_bit == 0xC else 1
        return self.cur_path

    # ------------------------------------------------------------------------------------
    # FindFloor
    # ------------------------------------------------------------------------------------
    def _floor_block(self, x, y, bit, path, flip, ang):
        """sub_F30C: look at ONE block only and say how far the surface is.  Used for the
        "one block further" look, so it never recurses."""
        word = self.block_word(x, y)
        block = (word & 0x3FF) | ((word >> 16) << 10)             # wide.block_number
        if block == 0 or not (word >> bit) & 1:
            return 0xF - (y & 0xF), ang                          # loc_F31C: empty
        shape = self.shape_of(block, path)
        if shape == 0:
            return 0xF - (y & 0xF), ang
        ang = self.angles[shape]
        col = x
        if word & 0x400:                                          # x-flipped block
            col = ~x
            ang = (-ang) & 0xFF
        if word & 0x800:                                          # y-flipped block
            ang = (-(ang + 0x40) - 0x40) & 0xFF
        h = self.heights[shape * 16 + (col & 15)]
        if (word ^ flip) & 0x800:
            h = -h
        if h == 0:
            return 0xF - (y & 0xF), ang
        if h < 0:                                                 # loc_F394
            d1 = y & 0xF
            if h + d1 >= 0:
                return 0xF - (y & 0xF), ang
            return ~d1, ang
        return 0xF - (h + (y & 0xF)), ang

    def find_floor(self, x, y, bit, path, flip, delta, ang=3):
        """FindFloor / sub_F264.  Returns (distance, angle).

        `ang` is the value the angle buffer holds before the call (it stays when nothing solid
        is found; the asm callers prime it with 3 = "no angle", or with 0, or with a travel angle)."""
        word = self.block_word(x, y)
        block = (word & 0x3FF) | ((word >> 16) << 10)             # wide.block_number
        dist = None
        if block and (word >> bit) & 1:
            shape = self.shape_of(block, path)
            if shape:
                ang = self.angles[shape]
                col = x
                if word & 0x400:
                    col = ~x
                    ang = (-ang) & 0xFF
                if word & 0x800:
                    ang = (-(ang + 0x40) - 0x40) & 0xFF
                h = self.heights[shape * 16 + (col & 15)]
                if (word ^ flip) & 0x800:
                    h = -h
                if h > 0 and h != 0x10:
                    dist = 0xF - (h + (y & 0xF))                  # plain case, the surface is in this block
                elif h == 0x10 or (h < 0 and h + (y & 0xF) < 0):
                    # solid all the way (or the probe is inside the solid part): the real surface
                    # is in the block one step back, so measure there and add the 16 pixels
                    d1, ang = self._floor_block(x, y - delta, bit, path, flip, ang)
                    dist = d1 - 16
                # h == 0 or a negative height the probe has not reached: this block counts as empty
        if dist is None:                                          # loc_F274: empty, look one block on
            d1, ang = self._floor_block(x, y + delta, bit, path, flip, ang)
            dist = d1 + 16
        if self.trace is not None:
            self.trace.append(("floor", x, y, dist))
        return dist, ang

    # ------------------------------------------------------------------------------------
    # FindWall - the same thing turned 90 degrees (uses the width table)
    # ------------------------------------------------------------------------------------
    def _wall_block(self, x, y, bit, path, flip, ang):
        """sub_F584"""
        word = self.block_word(x, y)
        block = (word & 0x3FF) | ((word >> 16) << 10)             # wide.block_number
        if block == 0 or not (word >> bit) & 1:
            return 0xF - (x & 0xF), ang
        shape = self.shape_of(block, path)
        if shape == 0:
            return 0xF - (x & 0xF), ang
        ang = self.angles[shape]
        row = y
        if word & 0x800:
            row = ~y
            ang = (-(ang + 0x40) - 0x40) & 0xFF
        if word & 0x400:
            ang = (-ang) & 0xFF
        w = self.widths[shape * 16 + (row & 15)]
        if (word ^ flip) & 0x400:
            w = -w
        if w == 0:
            return 0xF - (x & 0xF), ang
        if w < 0:
            d1 = x & 0xF
            if w + d1 >= 0:
                return 0xF - (x & 0xF), ang
            return ~d1, ang
        return 0xF - (w + (x & 0xF)), ang

    def find_wall(self, x, y, bit, path, flip, delta, ang=3):
        """FindWall / sub_F4DC.  Returns (distance, angle)."""
        word = self.block_word(x, y)
        block = (word & 0x3FF) | ((word >> 16) << 10)             # wide.block_number
        dist = None
        if block and (word >> bit) & 1:
            shape = self.shape_of(block, path)
            if shape:
                ang = self.angles[shape]
                row = y
                if word & 0x800:
                    row = ~y
                    ang = (-(ang + 0x40) - 0x40) & 0xFF
                if word & 0x400:
                    ang = (-ang) & 0xFF
                w = self.widths[shape * 16 + (row & 15)]
                if (word ^ flip) & 0x400:
                    w = -w
                if w > 0 and w != 0x10:
                    dist = 0xF - (w + (x & 0xF))
                elif w == 0x10 or (w < 0 and w + (x & 0xF) < 0):
                    d1, ang = self._wall_block(x - delta, y, bit, path, flip, ang)
                    dist = d1 - 16
        if dist is None:
            d1, ang = self._wall_block(x + delta, y, bit, path, flip, ang)
            dist = d1 + 16
        if self.trace is not None:
            self.trace.append(("wall", x, y, dist))
        return dist, ang

    # ------------------------------------------------------------------------------------
    # picking between two sensors (loc_1ECC6) and the "odd angle means none" rule
    # ------------------------------------------------------------------------------------
    @staticmethod
    def _best_of_two(d_first, a_first, d_second, a_second, default_angle):
        """The asm keeps the sensor with the SMALLER distance (ties: the second one).  An odd
        angle byte (like the 3 the buffers start with) means "this block gave no angle" and is
        replaced by `default_angle`.  Returns (smaller distance, other distance, angle)."""
        if d_second <= d_first:
            near, far, ang = d_second, d_first, a_second
        else:
            near, far, ang = d_first, d_second, a_first
        if ang & 1:
            ang = default_angle
        return near, far, ang

    # ------------------------------------------------------------------------------------
    # Sonic's sensor set.  `o` needs: x, y, x_radius, y_radius, top_solid_bit, lrb_solid_bit
    # (plain ints; x_l / y_l / x_vel / y_vel only for room_in_front)
    # ------------------------------------------------------------------------------------
    def check_floor(self, o):
        """Sonic_CheckFloor (the air landing test): both feet, uses the top-solid bit.
        Returns (nearest distance, the other sensor's distance, angle)."""
        bit = o.top_solid_bit
        path = self.path_of(bit)
        y = o.y + o.y_radius
        d1, a1 = self.find_floor(o.x + o.x_radius, y, bit, path, 0, 0x10, 3)
        d2, a2 = self.find_floor(o.x - o.x_radius, y, bit, path, 0, 0x10, 3)
        self.primary_angle, self.secondary_angle = a1, a2
        return self._best_of_two(d1, a1, d2, a2, 0)

    def check_ceiling(self, o):
        """Sonic_CheckCeiling / CheckCeilingDist: both head sensors, solid-from-below bit."""
        bit = o.lrb_solid_bit
        path = self.path_of(o.top_solid_bit)
        y = (o.y - o.y_radius) ^ 0xF
        d1, a1 = self.find_floor(o.x + o.x_radius, y, bit, path, 0x800, -0x10, 3)
        d2, a2 = self.find_floor(o.x - o.x_radius, y, bit, path, 0x800, -0x10, 3)
        self.primary_angle, self.secondary_angle = a1, a2
        return self._best_of_two(d1, a1, d2, a2, 0x80)

    def _left_ceiling(self, o):
        """CheckLeftCeilingDist: the "ceiling" while Sonic stands on a wall to his left."""
        bit, path = o.lrb_solid_bit, self.path_of(o.top_solid_bit)
        x = (o.x - o.y_radius) ^ 0xF
        d1, a1 = self.find_wall(x, o.y - o.x_radius, bit, path, 0x400, -0x10, 3)
        d2, a2 = self.find_wall(x, o.y + o.x_radius, bit, path, 0x400, -0x10, 3)
        self.primary_angle, self.secondary_angle = a1, a2
        return self._best_of_two(d1, a1, d2, a2, 0x40)

    def _right_ceiling(self, o):
        """CheckRightCeilingDist"""
        bit, path = o.lrb_solid_bit, self.path_of(o.top_solid_bit)
        x = o.x + o.y_radius
        d1, a1 = self.find_wall(x, o.y - o.x_radius, bit, path, 0, 0x10, 3)
        d2, a2 = self.find_wall(x, o.y + o.x_radius, bit, path, 0, 0x10, 3)
        self.primary_angle, self.secondary_angle = a1, a2
        return self._best_of_two(d1, a1, d2, a2, 0xC0)

    def room_overhead(self, o, angle):
        """CalcRoomOverHead: free space above Sonic's head, whichever way "up" currently is.
        Returns (distance, angle)."""
        q = ((angle & 0xFF) + 0x20) & 0xC0              # plain rounding here, not the S2 one
        if q == 0x40:
            r = self._left_ceiling(o)
        elif q == 0x80:
            r = self.check_ceiling(o)
        elif q == 0xC0:
            r = self._right_ceiling(o)
        else:
            r = self.check_floor(o)                       # falls through into Sonic_CheckFloor
        return r[0], r[2]

    # --- single-probe distances (used for the walls and by CalcRoomInFront) --------------------
    def _probe(self, o, x, y, direction, prime):
        """One probe in one direction, the way CheckFloorDist_Part2 / CheckCeilingDist_Part2 /
        CheckLeftWallDist_Part2 / CheckRightWallDist_Part2 do it.  `prime` is what the angle buffer
        holds before the probe; an odd result angle becomes the direction's default angle."""
        bit, path = o.lrb_solid_bit, self.path_of(o.top_solid_bit)
        if direction == "down":
            d, a = self.find_floor(x, y + 0xA, bit, path, 0, 0x10, prime)
            a = 0 if a & 1 else a
        elif direction == "up":
            d, a = self.find_floor(x, (y - 0xA) ^ 0xF, bit, path, 0x800, -0x10, prime)
            a = 0x80 if a & 1 else a
        elif direction == "left":
            d, a = self.find_wall((x - 0xA) ^ 0xF, y, bit, path, 0x400, -0x10, prime)
            a = 0x40 if a & 1 else a
        else:
            d, a = self.find_wall(x + 0xA, y, bit, path, 0, 0x10, prime)
            a = 0xC0 if a & 1 else a
        self.primary_angle = a
        return d, a

    def floor_dist(self, o, x=None, y=None):
        """CheckFloorDist: 10 px below (x, y)."""
        return self._probe(o, o.x if x is None else x, o.y if y is None else y, "down", 0)

    def ceiling_dist(self, o, x=None, y=None):
        """CheckCeilingDist_Part2: 10 px above (x, y)."""
        return self._probe(o, o.x if x is None else x, o.y if y is None else y, "up", 0)

    def left_wall_dist(self, o, x=None, y=None):
        """CheckLeftWallDist: 10 px to the left of (x, y)."""
        return self._probe(o, o.x if x is None else x, o.y if y is None else y, "left", 0)

    def right_wall_dist(self, o, x=None, y=None):
        """CheckRightWallDist: 10 px to the right of (x, y)."""
        return self._probe(o, o.x if x is None else x, o.y if y is None else y, "right", 0)

    def room_in_front(self, o, angle):
        """CalcRoomInFront: how much room Sonic has in the direction of travel `angle`, measured
        from where he will be AFTER this frame's velocity is applied.  Returns (distance, angle)."""
        x = (o.x_l + (o.x_vel << 8)) >> 16
        y = (o.y_l + (o.y_vel << 8)) >> 16
        a = angle & 0xFF
        q = quadrant(a)
        if q == 0:
            return self._probe(o, x, y, "down", a)
        if q == 0x80:
            return self._probe(o, x, y, "up", a)
        if not a & 0x38:
            y += 8                                        # near-flat angles look a bit lower down
        return self._probe(o, x, y, "left" if q == 0x40 else "right", a)

    # --- probes for ordinary objects (badniks, platforms, rings ...) ---------------------------------
    # They use the same FindFloor / FindWall code as the player, always against the "top solid" bit $C (or
    # $D for walls) and against whichever collision path the player used last (`cur_path`).
    def obj_floor(self, x, y, y_radius=0):
        """ObjCheckFloorDist: distance from the bottom of an object (y + y_radius) down to the floor.
        Returns (distance, angle); negative = inside the ground."""
        d, a = self.find_floor(x, y + y_radius, 0xC, self.cur_path, 0, 0x10, 0)
        return d, (0 if a & 1 else a)

    def obj_ceiling(self, x, y, y_radius=0):
        """ObjCheckCeilingDist: distance from the top of an object up to the ceiling."""
        d, a = self.find_floor(x, (y - y_radius) ^ 0xF, 0xD, self.cur_path, 0x800, -0x10, 0)
        return d, (0x80 if a & 1 else a)

    def obj_right_wall(self, x, y, x_radius=0):
        """ObjCheckRightWallDist"""
        d, a = self.find_wall(x + x_radius, y, 0xD, self.cur_path, 0, 0x10, 0)
        return d, (0xC0 if a & 1 else a)

    def obj_left_wall(self, x, y, x_radius=0):
        """ObjCheckLeftWallDist"""
        d, a = self.find_wall((x - x_radius) ^ 0xF, y, 0xD, self.cur_path, 0x400, -0x10, 0)
        return d, (0x40 if a & 1 else a)

    def obj_left_wall_part3(self, x, y):
        """ObjCheckLeftWallDist_Part3: the left wall probe at exactly (x, y).  Unlike obj_left_wall it does NOT flip the
        low bits of x first (the asm's `eori.w #$F,d3` sits above this entry point), so it reads the column you name."""
        d, a = self.find_wall(x, y, 0xD, self.cur_path, 0x400, -0x10, 0)
        return d, (0x40 if a & 1 else a)

    def ring_floor(self, x, y, y_radius):
        """RingCheckFloorDist -> sub_F3DE: the cheap floor test scattered rings bounce on.
        Like find_floor but it never looks at the block below (an empty block answers $10)."""
        y += y_radius
        word = self.block_word(x, y)
        block = (word & 0x3FF) | ((word >> 16) << 10)             # wide.block_number
        if not block or not (word >> 0xC) & 1:
            return 0x10
        shape = self.shape_of(block, self.cur_path)
        if not shape:
            return 0x10
        col = ~x if word & 0x400 else x
        h = self.heights[shape * 16 + (col & 15)]
        if word & 0x800:
            h = -h
        if h == 0:
            return 0x10
        if h > 0 and h != 0x10:
            return 0xF - (h + (y & 0xF))
        if h < 0 and h + (y & 0xF) >= 0:
            return 0x10
        d1, _ = self._floor_block(x, y - y_radius, 0xC, self.cur_path, 0, 0)   # (a3 = the radius = the step)
        return d1 - 16

    # --- ChkFloorEdge: the balance-on-the-edge test ---------------------------------------------
    def floor_edge(self, o, x=None):
        """ChkFloorEdge: distance to the floor under pixel column x (default: Sonic's centre),
        measured from his feet.  Returns (distance, angle)."""
        x = o.x if x is None else x
        bit = o.top_solid_bit
        d, a = self.find_floor(x, o.y + o.y_radius, bit, self.path_of(bit), 0, 0x10, 0)
        return d, (0 if a & 1 else a)

    # ------------------------------------------------------------------------------------
    # AnglePos: stick Sonic to the ground and work out the slope under him
    # ------------------------------------------------------------------------------------
    def angle_pos(self, o):
        """AnglePos / DoAnglePos.  Called every frame while Sonic is on the ground (not in the
        air).  It looks at the surface under his two "feet" sensors - which two points those are
        depends on which way "down" currently is (quadrant of o.angle) - then
            * takes the angle of the nearer surface   (Sonic_Angle)
            * moves him so his feet touch it         (if it is close enough)
            * or lets him fall off if it is too far  (sets the air bit)

        `o` needs: x / y (settable, integer part), x_vel, y_vel, x_radius, y_radius, angle, status,
        top_solid_bit, stick_to_convex, next_anim."""
        bit = o.top_solid_bit
        path = self.path_of(bit)
        if o.status & ST_ON_OBJECT:
            self.primary_angle = self.secondary_angle = 0      # (the asm clears both angle bytes here)
            return
        q = quadrant(o.angle)
        x, y, xr, yr = o.x, o.y, o.x_radius, o.y_radius

        # the two probes of each case (the asm's floor code / Sonic_WalkVertL / WalkCeiling / WalkVertR)
        if q == 0x40:
            xs = (x - yr) ^ 0xF
            d_a, a_a = self.find_wall(xs, y - xr, bit, path, 0x400, -0x10, 3)
            d_b, a_b = self.find_wall(xs, y + xr, bit, path, 0x400, -0x10, 3)
        elif q == 0x80:
            ys = (y - yr) ^ 0xF
            d_a, a_a = self.find_floor(x + xr, ys, bit, path, 0x800, -0x10, 3)
            d_b, a_b = self.find_floor(x - xr, ys, bit, path, 0x800, -0x10, 3)
        elif q == 0xC0:
            xs = x + yr
            d_a, a_a = self.find_wall(xs, y - xr, bit, path, 0, 0x10, 3)
            d_b, a_b = self.find_wall(xs, y + xr, bit, path, 0, 0x10, 3)
        else:
            ys = y + yr
            d_a, a_a = self.find_floor(x + xr, ys, bit, path, 0, 0x10, 3)
            d_b, a_b = self.find_floor(x - xr, ys, bit, path, 0, 0x10, 3)

        self.primary_angle, self.secondary_angle = a_a, a_b
        d1 = self._sonic_angle(o, d_a, a_a, d_b, a_b)
        if d1 == 0:
            return
        if d1 < 0:
            if d1 >= -0xE:                                # deeper than 14 px is not a step: ignore
                self._move_along(o, q, d1)
            return
        # d1 > 0: air under the feet.  Snap down when it is close, otherwise he leaves the ground.
        v = o.x_vel if q in (0, 0x80) else o.y_vel
        limit = min(abs(s8(v >> 8)) + 4, 0xE)            # faster = sticks from further away
        if d1 <= limit or o.stick_to_convex:
            self._move_along(o, q, d1)
            return
        o.status |= ST_AIR
        o.status &= ~ST_PUSH
        o.next_anim = "run"

    @staticmethod
    def _move_along(o, q, d1):
        """The `add.w d1,y_pos(a0)` family: shift Sonic by d1 along "down" (which depends on q)."""
        if q == 0:
            o.y = o.y + d1
        elif q == 0x80:
            o.y = o.y - d1
        elif q == 0xC0:
            o.x = o.x + d1
        else:
            o.x = o.x - d1

    @staticmethod
    def _sonic_angle(o, d_a, a_a, d_b, a_b):
        """Sonic_Angle: take the nearer sensor (ties go to the second) and update o.angle."""
        if d_b <= d_a:
            d1, ang = d_b, a_b
        else:
            d1, ang = d_a, a_a
        if not ang & 1:
            diff = (ang - o.angle) & 0xFF
            if diff & 0x80:
                diff = (-diff) & 0xFF
            if diff < 0x20:
                o.angle = ang                             # the surface is close in angle: follow it
                return d1
        o.angle = (o.angle + 0x20) & 0xC0                 # no usable angle: snap to the nearest quarter turn
        return d1
