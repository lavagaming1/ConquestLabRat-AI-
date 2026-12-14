"""SolidObject: how Sonic stands on, bumps into and is pushed by solid things (springs, platforms, rocks, monitors).

Port of SolidObject / SolidObject_Always / MvSonicOnPtfm / RideObject_SetRide (s2.asm ~40574 and ~41055), for one
player (the game has no Tails).  An object calls it once per frame from its own code:

    result, touched = solid_object(self, sonic, half_width, half_height_jumping, half_height_walking, old_x)

    half_width     how far the box reaches sideways from the object's x, PLUS Sonic's radius (the asm's d1)
    half_height_*  the box height / 2 for a jumping / walking Sonic (d2 / d3)
    old_x          where the object was at the START of its frame (the asm's d4) - a moving platform
                   carries Sonic by (x - old_x).  Objects that never move pass their own x.

`result` is the asm's d4:   0 = no contact   1 = Sonic touched a side   -1 = he lands on top   -2 = he hit the bottom
`touched` is a set of bits (SIDE, BOTTOM, TOP) - the asm's high word of d6 - useful when an object cares which
side was hit (the horizontal spring only reacts to the side).

State is kept in the object's `status` like the asm does:  bit 3 = "Sonic is standing on me", bit 5 = "Sonic is
pushing against me".  In Sonic's `status`: bit 3 = standing on an object, bit 5 = pushing.

solid_object        only when the object is on screen (the normal one)
solid_always        even when it is off screen (objects that must never be walked through)
platform_object     only the TOP is solid: Sonic can jump up through it from below (PlatformObject)
sloped_platform_object   the same, but the top is a slope given by a list of heights (SolidObjectTopSloped2)
"""
from engine.m68k import s16, s8

STAND_BIT, PUSH_BIT = 3, 5                 # p1_standing_bit, p1_pushing_bit
SIDE, BOTTOM, TOP = 1, 4, 0x10             # p1_touch_side_bit / bottom / top (bits of the high word of d6)

ST_AIR, ST_ON_OBJECT, ST_PUSH = 0x02, 0x08, 0x20


def solid_object(o, p, d1, d2, d3, d4):
    return _single(o, p, d1, d2, d3, d4, always=False)


def solid_always(o, p, d1, d2, d3, d4):
    return _single(o, p, d1, d2, d3, d4, always=True)


# ----------------------------------------------------------------------------------------------
def _single(o, p, d1, d2, d3, d4, always):
    """SolidObject(s)_SingleCharacter / SolidObject_Always_SingleCharacter"""
    if o.status & (1 << STAND_BIT):                      # Sonic is standing on it: still over it?
        if not p.status & ST_AIR:
            d0 = s16(p.x - o.x + d1)
            if 0 <= d0 < d1 * 2:
                _carry(o, p, d4, d3)
                return 0, 0
        p.status &= ~ST_ON_OBJECT                        # he walked off / jumped: let go
        p.status |= ST_AIR
        o.status &= ~(1 << STAND_BIT)
        return 0, 0
    if not always and not o.world.is_on_screen(o):       # SolidObject_OnScreenTest
        return _clear_push(o, p)
    return _contact(o, p, d1, d2, d3)


def _carry(o, p, old_x, d3):
    """MvSonicOnPtfm: put Sonic on top of the object and move him along with it."""
    if p.obj_control & 0x80 or p.dead or p.world.debug.fly:
        return
    p.y = o.y - d3 - p.y_radius
    p.x = p.x - (old_x - o.x)


def _contact(o, p, d1, d2, d3):
    """SolidObject_cont: is Sonic inside the object's box?  (x first, then y)"""
    d0 = s16(p.x - o.x + d1)                             # Sonic's distance from the object's left edge
    if d0 < 0 or d0 > d1 * 2:
        return _clear_push(o, p)
    d2 = d2 + p.y_radius                                 # the box is taller by Sonic's own radius
    d3 = s16(p.y - o.y + 4 + d2)                         # Sonic's distance below the top of the box
    if d3 < 0:
        return _clear_push(o, p)
    d3 &= 0xFFF
    d4 = d2 * 2
    if d3 >= d4:
        return _clear_push(o, p)
    return _bounds(o, p, d0, d1, d2, d3, d4)


def _bounds(o, p, d0, d1, d2, d3, d4):
    """SolidObject_ChkBounds: he is inside - decide which side he hit."""
    if p.obj_control & 0x80:
        return _clear_push(o, p)
    if p.dead or p.world.debug.fly:
        return 0, 0
    d5 = d0
    if d1 < d0:                                          # Sonic is in the right half: measure from the right edge
        d0 = s16(d0 - d1 * 2)
        d5 = -d0
    d1 = d3
    if d2 < d3:                                          # Sonic is in the lower half: measure from the bottom edge
        d3 = s16(d3 - 4 - d4)
        d1 = -d3
    if d5 > d1 or d1 <= 4:                               # wider overlap than tall: it is a top / bottom hit
        return _top_or_bottom(o, p, d0, d1, d3)
    return _side(o, p, d0, d1)


def _side(o, p, d0, d1):
    """loc_19A6A: Sonic is pushed out sideways."""
    if d1 > 4:
        if d0 != 0:
            into_object = p.x_vel >= 0 if d0 > 0 else p.x_vel < 0
            if into_object:                              # running into it: stop
                p.inertia = 0
                p.x_vel = 0
        p.x = p.x - d0
        if not p.status & ST_AIR:
            o.status |= 1 << PUSH_BIT                    # he is pushing against it
            p.status |= ST_PUSH
            return 1, SIDE
    _stop_pushing(o, p)                                  # loc_19AB6
    return 1, SIDE


def _clear_push(o, p):
    """SolidObject_TestClearPush: no contact now; if he was pushing, he is not any more."""
    if o.status & (1 << PUSH_BIT):
        if p.anim != "roll":
            p.set_anim("run")
        _stop_pushing(o, p)
    return 0, 0


def _stop_pushing(o, p):
    o.status &= ~(1 << PUSH_BIT)
    p.status &= ~ST_PUSH


def _top_or_bottom(o, p, d0, d1, d3):
    """loc_19AEE"""
    if d3 < 0:
        return _bottom(o, p, d0, d1, d3)
    if d3 < 0x10:
        return _top(o, p, d3)
    return _clear_push(o, p)


def _bottom(o, p, d0, d1, d3):
    """loc_19B06: Sonic bumps his head."""
    if p.y_vel == 0:                                     # SolidObject_Squash
        if p.status & ST_AIR:
            return -2, BOTTOM
        if abs(d0) < 0x10:                               # not really crushed: treat it as a side hit
            return _side(o, p, d0, d1)
        p.kill()                                         # squashed between the object and the floor
        return -2, BOTTOM
    if p.y_vel < 0 and d3 < 0:
        p.y = p.y - d3
        p.y_vel = 0
    return -2, BOTTOM


def _top(o, p, d3):
    """loc_19B56: Sonic lands on top (only when he is falling and over the object's real width)."""
    d3 -= 4
    d1 = o.width
    d2 = d1 * 2
    d1 = s16(d1 + p.x - o.x)
    if d1 < 0 or d1 >= d2 or p.y_vel < 0:
        return 0, 0
    p.y = p.y - d3 - 1
    ride(o, p)
    return -1, TOP


def ride(o, p):
    """RideObject_SetRide: Sonic now stands on `o`."""
    old = p.standing_on
    if p.status & ST_ON_OBJECT and old is not None:
        old.status &= ~(1 << STAND_BIT)
    p.standing_on = o
    p.angle = 0
    p.y_vel = 0
    p.inertia = p.x_vel
    p.status |= ST_ON_OBJECT
    o.status |= 1 << STAND_BIT
    if p.status & ST_AIR:                                # he was in the air: he lands
        p.status &= ~ST_AIR
        p.touch_floor()


# ----------------------------------------------------------------------------------------------
# PlatformObject (s2.asm ~41413): a thing you can only stand on
# ----------------------------------------------------------------------------------------------
def platform_object(o, p, d1, d3, d4, sag=0, land_d3=None):
    """PlatformObject / PlatformObject_SingleCharacter.

        d1   half the width of the platform (Sonic's own width is NOT added here, unlike SolidObject)
        d3   how far ABOVE the object's y the surface is
        d4   where the object was at the start of its frame (a moving platform carries Sonic by the difference)

    Standing on it works like SolidObject's: while he is on the ground over the platform he is carried along.  Landing
    needs: falling (or not moving up), over the platform, and his feet within 16 pixels below its surface.

    `sag` and `land_d3` are for the horizontal spring vine's own copy of this routine (PlatformObjectSpringVine): the
    surface is pushed DOWN by `sag` pixels (the vine bends under Sonic), and the landing test uses another height
    (`land_d3`, the vine uses 0) than the one that carries him afterwards (`d3`)."""
    if o.status & (1 << STAND_BIT):
        if not p.status & ST_AIR:
            d0 = s16(p.x - o.x + d1)
            if 0 <= d0 < d1 * 2:
                _carry(o, p, d4, d3 - sag)               # MvSonicOnPtfm  (y = o.y - d3 + sag - radius)
                return
        p.status &= ~ST_ON_OBJECT                        # he left it
        p.status |= ST_AIR
        o.status &= ~(1 << STAND_BIT)
        return
    if s16(p.y_vel) < 0:                                 # PlatformObject_cont: moving up: pass through
        return
    d0 = s16(p.x - o.x + d1)
    if d0 < 0 or d0 >= d1 * 2:
        return
    _land_on(o, p, o.y - (d3 if land_d3 is None else land_d3) + sag)


def _land_on(o, p, surface):
    """PlatformObject_ChkYRange (s2.asm loc_1E45A): Sonic lands when his feet (+4) are at most 16 pixels BELOW the surface.

    The asm does `sub.w d1,d0 / bhi` and then `cmpi.w #-$10,d0 / blo`: the first rejects a surface that is below his feet
    (an unsigned compare), the second accepts only a difference of -16 ... -1.  A difference of exactly 0 is NOT enough -
    his feet have to be one pixel inside the surface."""
    feet = (p.y + p.y_radius + 4) & 0xFFFF
    surface &= 0xFFFF
    if surface > feet:
        return
    d0 = (surface - feet) & 0xFFFF
    if d0 < 0xFFF0:
        return
    if p.obj_control & 0x80 or p.dead or p.world.debug.fly:
        return
    p.y = p.y + s16(d0) + 3                              # put his feet on the surface
    ride(o, p)


# ----------------------------------------------------------------------------------------------
# SolidObjectTopSloped2 (s2.asm 40655): a platform whose top is a slope given by a list of heights
# ----------------------------------------------------------------------------------------------
def sloped_platform_object(o, p, d1, heights, d4):
    """SolidObjectTopSloped2 for one player: you can stand on it and jump up through it, and its surface is not flat.

        d1       half the width of the platform
        heights  a list of SIGNED BYTES: how far the surface is ABOVE the object's y, one entry for every TWO pixels
                 of width (the asm shifts the position right by one before it looks the height up), from the left edge;
                 when the object is mirrored (bit 0 of its render_flags) the list is read from the right edge instead
        d4       where the object was at the start of its frame (the platform carries Sonic along with it)

    Standing on it: while he is on the ground over the platform his y is put on the surface (no +3 like the landing has) and
    he is moved along with the platform.  Landing: falling (or standing still in the air), over the platform, and his feet in
    the range `_land_on` asks for."""
    width = d1 * 2
    if o.status & (1 << STAND_BIT):
        if not p.status & ST_AIR:
            d0 = s16(p.x - o.x + d1)
            if 0 <= d0 < width:
                _carry_sloped(o, p, d1, heights, d4, d0)  # SolidObjSloped2
                return
        p.status &= ~ST_ON_OBJECT                        # he left it
        p.status |= ST_AIR
        o.status &= ~(1 << STAND_BIT)
        return
    if s16(p.y_vel) < 0:                                 # SolidObjCheckSloped2: moving up: pass through
        return
    d0 = s16(p.x - o.x + d1)
    if d0 < 0 or d0 >= width:
        return
    if o.render_flags & 1:                               # mirrored: count from the right edge
        d0 = (~d0 + width) & 0xFFFF
    height = s8(heights[d0 >> 1])
    _land_on(o, p, o.y - height)


def _carry_sloped(o, p, d1, heights, old_x, d0):
    """SolidObjSloped2: put Sonic on the surface under him and move him by the amount the platform moved."""
    if not p.status & ST_ON_OBJECT or p.world.debug.fly:
        return
    d0 >>= 1                                             # (his x relative to the left edge) / 2
    if o.render_flags & 1:
        d0 = (~d0 + d1) & 0xFFFF
    p.y = o.y - s8(heights[d0]) - p.y_radius
    p.x = p.x - (old_x - o.x)
