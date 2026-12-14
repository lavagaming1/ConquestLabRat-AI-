"""TouchResponse - what happens when Sonic overlaps another object (s2.asm 75767..).

Every object has a `collision_flags` byte:

    bits 6-7  type   00 = enemy      Sonic destroys it if he is rolling / invincible, otherwise it hurts him
                     01 = item       monitors ($46) and things Sonic collects (lost rings $47 ...)
                     10 = harmful    spikes, projectiles: always hurts
                     11 = special    bosses count hits through it
    bits 0-5  size   index into TOUCH_SIZES = half width, half height of the object's hit box

Like the original, only the FIRST object that overlaps Sonic is handled in a frame.
"""
from game import touch_sizes

TOUCH_SIZES = touch_sizes.TOUCH_SIZES
ENEMY_POINTS = (10, 20, 50, 100)              # x10 on screen: 100, 200, 500, 1000


def _axis(centre, half, lo, length):
    """One axis of the box test - the carry-flag dance of the asm, as a plain function.

    The object covers [centre - half, centre + half]; the player's box starts at `lo` and is `length` long.
    (16-bit arithmetic, like the asm.)"""
    a = (centre - half) & 0xFFFF
    lo &= 0xFFFF
    d0 = (a - lo) & 0xFFFF
    if a >= lo:                                # the object starts to the right of / below the player's start
        return d0 <= length
    return d0 + 2 * half >= 0x10000            # it starts before: does it reach into the player's box?


def player_box(p):
    """(left, top, width, height) of Sonic's touch box."""
    h = (p.y_radius - 3) & 0xFF
    return (p.x - 8) & 0xFFFF, (p.y - h) & 0xFFFF, 0x10, h * 2


def overlaps(p, o):
    """Does object `o` (with collision_flags) overlap the player's touch box?"""
    flags = o.collision_flags
    if not flags:
        return False
    w, h = TOUCH_SIZES[min(flags & 0x3F, len(TOUCH_SIZES) - 1)]
    left, top, width, height = player_box(p)
    return _axis(o.x, w, left, width) and _axis(o.y, h, top, height)


def touch_response(world, p):
    world.rings.test_collisions(p)                         # Test_Ring_Collisions comes first
    for o in world.objects.touchables():
        if o is p or not o.collision_flags or not o.alive:
            continue
        if overlaps(p, o):
            _chk_value(world, p, o)
            return                                         # one object per frame, like the asm


# ----------------------------------------------------------------------------------------------
def _chk_value(world, p, o):
    flags = o.collision_flags
    kind = flags & 0xC0
    if kind == 0x00:
        _enemy(world, p, o)
    elif kind == 0xC0:
        _special(p, o)
    elif kind == 0x80:
        _chk_hurt(world, p, o)
    else:                                                  # 01: monitors and collectables
        if (flags & 0x3F) == 6:
            _monitor(world, p, o)
        elif p.invulnerable_time < 90:                     # (while he blinks, lost rings cannot be collected)
            o.touched_item(p)


def _enemy(world, p, o):
    """Touch_Enemy"""
    if not (p.invincible or p.attacking):
        return _chk_hurt(world, p, o)
    if getattr(o, "boss_hitcount", 0):                     # a boss: count the hit instead of dying at once
        return _boss_hit(world, p, o)
    _enemy_normal(world, p, o)


def _boss_hit(world, p, o):
    o.saved_collision_flags = o.collision_flags
    o.collision_flags = 0                                  # can't be hit again until the boss re-arms itself
    o.boss_hitcount -= 1
    o.hit_by = p
    if o.boss_hitcount == 0:
        o.status |= 0x80
        _bounce_off(p, o)


def _enemy_normal(world, p, o):
    """Touch_EnemyNormal: score with the chain bonus, explode, bounce."""
    o.status |= 0x80                                       # "destroyed"
    d0 = world.chain_bonus
    world.chain_bonus += 2
    d0 = min(d0, 6)
    index = d0 >> 1
    points = ENEMY_POINTS[index]
    if world.chain_bonus >= 16 * 2:                        # 16 in one jump: the 10000 point bonus
        points, index = 1000, 5
    world.add_score(points)
    o.destroy(index)                                       # the asm swaps the object for Obj27 (explosion + animal)
    _bounce_off(p, o)


def _bounce_off(p, o):
    """.PlayerBouncOffEnemy"""
    if p.y_vel < 0:
        p.y_vel += 0x100
    elif p.y >= o.y:
        p.y_vel -= 0x100
    else:
        p.y_vel = -p.y_vel


def _chk_hurt(world, p, o):
    """Touch_ChkHurt / Touch_Hurt"""
    if p.invincible:
        return
    if p.invulnerable_time:
        return
    p.hurt(o, spikes=getattr(o, "is_spikes", False))


def _special(p, o):
    """Touch_Special: the S4 boss and friends count hits in collision_property."""
    if (o.collision_flags & 0x3F) in (6, 7, 0xA, 0xC, 0x15, 0x16, 0x17, 0x18, 0x21):
        o.collision_property += 1


def _monitor(world, p, o):
    """Touch_Monitor: jumping into a monitor breaks it; hitting one from underneath bounces it."""
    d0 = p.y_vel
    upside_down = bool(o.render_flags & 2)
    if upside_down:
        check_fall = d0 > 0                                # moving down into an upside-down monitor
    else:
        check_fall = d0 < 0                                # moving up into a normal one
    if check_fall and (o.status & 2):
        if not upside_down:
            if ((p.y - 0x10) & 0xFFFF) < (o.y & 0xFFFF):
                return
        else:
            if ((p.y + 0x10) & 0xFFFF) >= (o.y & 0xFFFF):
                return
        p.y_vel = -p.y_vel                                 # hit from below: Sonic bounces, the monitor hops
        o.y_vel = -0x180
        if not o.routine_secondary:
            o.routine_secondary = 4
        return
    if p.attacking:                                        # .checkdestroy
        p.y_vel = -p.y_vel
        o.broken_by(p)
