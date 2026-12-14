"""What a monitor gives you.

The monitor's floating icon calls `give(world, sonic, icon)` when it reaches the top of its rise (Obj2E_Types in s2.asm
~29634).  The icon type is the monitor subtype's low nibble:

    0  Robotnik      hurts you                       (robotnik_monitor -> Touch_ChkHurt2)
    1  (nothing)     the "broken monitor" picture
    2  Super Ring    +10 rings                       (super_ring)
    3  Invincible    20 seconds                      (invincible_monitor)
    4  Lightning     lightning shield                (Monitor_Give_Lightning_Shield)
    5  Fire          fire shield                     (Monitor_Give_Fire_Shield)
    6  Bubble        bubble shield                   (Monitor_Give_Bubble_Shield)
    7  Speed shoes   super sneakers                  (super_shoes)
    8  Robotnik      hurts you (the art of type 8 is the Robotnik face; type 0 draws the plain box)

Every one of them changes things on Sonic or on the world directly - there is no "player list" because this port has
exactly one player.
"""
from engine.m68k import s16


def give(world, sonic, icon):
    handler = TYPES.get(icon.kind)
    if handler is not None:
        handler(world, sonic, icon)


# --------------------------------------------------------------------------------------------------------------
def robotnik(world, sonic, icon):
    """Touch_ChkHurt2: the Robotnik monitor hurts - unless Sonic is invincible, blinking, or already hurt."""
    if sonic.invincible or sonic.invulnerable_time or sonic.code != sonic.control:     # `cmpi.b #4,routine(a1)`
        return
    sonic.y_l -= s16(sonic.y_vel) << 8                       # undo this frame's vertical movement
    world.play_sfx("spikes")                                 # PlaySfxSpecial sfx_HitSpikes ...
    sonic.hurt(source=icon)                                  # ... and HurtCharacter writes sfx_Death to the SAME queue byte: that one is heard


def super_ring(world, sonic, icon):
    """super_ring: +10 rings.  A life when the count crosses 100 (and again 200), the ring sound otherwise."""
    if world.rings.add(10):
        world.lives += 1
        world.play_sfx("monitor_1up")                        # sonic_1up: PlayMusic $88 - and PlayMusic is only `rts` in this hack
    else:
        world.play_sfx("monitor_ring")                       # PlayMusic $B5: silent too


def invincibility(world, sonic, icon):
    """invincible_monitor: $96 x 8 frames (20 seconds) of invincibility.  Taking another one only refills the time."""
    sonic.invincibility_time = 0x96
    if sonic.invincible:
        return
    sonic.invincible = True
    world.play_music_invincible()                             # (the stars that circle Sonic are not drawn yet)


def shoes(world, sonic, icon):
    """super_shoes: top speed $C00, acceleration $18, deceleration $80 for $9E x 8 frames, speed-up music."""
    sonic.speed_shoes = True
    sonic.speedshoes_time = 0x9E
    world.play_music_speed_shoes()
    sonic.top_speed, sonic.acceleration, sonic.deceleration = 0xC00, 0x18, 0x80


def _shield(kind):
    def give_shield(world, sonic, icon):
        """Monitor_Give_*_Shield: any shield you had is replaced; the new one gets the shield object's slot."""
        from game.objects.shield import Shield
        from game.objmanager import FIXED_SHIELD
        sonic.shield = kind
        shield = Shield(world, sonic, kind)
        sonic.shield_obj = shield
        world.objects.add_fixed(shield, FIXED_SHIELD)
    return give_shield


TYPES = {
    0: robotnik,
    1: None,
    2: super_ring,
    3: invincibility,
    4: _shield("lightning"),
    5: _shield("fire"),
    6: _shield("bubble"),
    7: shoes,
    8: robotnik,
}
