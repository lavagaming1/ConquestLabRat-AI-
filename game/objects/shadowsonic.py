"""Object 22 - Shadow Sonic: REMOVED on purpose (stage 8).

On the Mega Drive this object printed a copy of Sonic's picture over the sand falls, so that you could see which objects were
behind the fall.  That trick is not needed in the PC port (a layer in front of the foreground - FGF, see README - can be
drawn see-through instead), so the object is gone.

The level files still place one at (02B0, 01C8) in Act 1.  `removed = True` is what turns that placement into nothing: the object
manager marks the entry as loaded (so it is not looked at again) but makes no object, so it never takes a slot, is never drawn and
never comes back.  Every object after it in the level simply sits one slot lower than it did in the ROM.

This file exists only so that an older game/objects/__init__.py (one that still imports `shadowsonic`) keeps working - you can
delete this file together with that import; the placement then turns into the "(not ported)" stub of game/objects/__init__.py.
With such an OLD __init__.py (which does not know `removed`) the object is made after all: it takes a slot again, but it draws
nothing (the draw() below), so the game looks the same.  Better take the new __init__.py - see UPDATE_NOTES_stage8.txt.
"""
from game.objbase import GameObject
from game.objects import register


@register(0x22)
class ShadowSonic(GameObject):
    name = "ShadowSonic (removed)"
    removed = True                       # create_from_entry / create_object make nothing of an object class that says this

    def draw(self, surface, cam_x, cam_y):
        pass                             # (only reached with an old __init__.py: no magenta "no art" box for an object that is gone)
