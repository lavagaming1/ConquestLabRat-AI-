"""All the objects of Arid Valley.

Every object is one small class in its own file.  To make Objects.bin entries with a given id become that class,
decorate it with `@register(id)`:

    @register(0x07)
    class Spring(GameObject):
        ...

`create_from_entry` (used by the object manager) looks the id up in REGISTRY.  An id nobody has written yet becomes
a `StubObject`: it exists, takes its slot and unloads like a real object would, but it does nothing and is invisible
in normal play (the debug view draws a box and the id on it, so you can see what is missing).
"""
from game.objbase import GameObject

REGISTRY = {}


def register(obj_id):
    def decorate(cls):
        cls.obj_id = obj_id # oh ? clears object id 
        REGISTRY[obj_id] = cls # cls ?? 
        return cls
    return decorate


class StubObject(GameObject):
    """An object id that has not been ported (yet)."""
    name = "stub"

    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.visible = False             # nothing to draw
        self.code = self.run

    def run(self):
        self.check_onscreen()            # at least behave: unload when Sonic is far away

    def debug_text(self):
        from levels_info import object_name
        return "(not ported) %02X:%02X %s" % (self.obj_id, self.subtype, object_name(self.obj_id))


def is_removed(obj_id):
    """True for an object id that was taken out of the game on purpose (the class says `removed = True`, like Shadow Sonic)."""
    return getattr(REGISTRY.get(obj_id), "removed", False)


def create_object(world, obj_id, x, y, subtype=0, flags=0):
    """Make an object of the right class and put it into the world (does not touch Objects.bin).  A removed object makes nothing (None)."""
    cls = REGISTRY.get(obj_id, StubObject)
    if getattr(cls, "removed", False):
        return None
    obj = cls(world, x, y, subtype, flags)
    obj.obj_id = obj_id
    world.objects.add(obj)
    return obj


def create_from_entry(world, entry):
    """SpriteLayoutprocess found a not-yet-loaded entry near Sonic: make its object.  An entry of a removed object (Shadow Sonic) is
    marked as loaded - so nobody looks at it again - but makes no object and takes no slot (the answer is None then)."""
    cls = REGISTRY.get(entry.id, StubObject)
    if getattr(cls, "removed", False):
        entry.loaded = True
        return None
    obj = cls(world, entry.x, entry.y, entry.subtype, entry.render_flags)
    obj.obj_id = entry.id
    obj.layout = entry
    obj.subtype2 = entry.subtype2
    entry.loaded = True
    world.objects.add(obj)
    return obj


# --- the objects (importing a module registers its classes) -------------------------------------------------------
from game.objects import (  # noqa: E402,F401
    spring,
    explosion,
    monitor,
    shield,
    pathswapper,
    rock,
    gimmicks,
    platform,
    miner,
    tonbo,
    poshbee,
    flyingworm,
    skorp,
    caterpede,
    caterpillar,
    horizvine,
    eghtplatform,
    swingplatform,
    springvine,
    quicksand,
    cavesegmenter,
    shadowsonic,
    s4boss,
    trapdoor,
    hangerzip,
    sandworm,
    wackyhang,
    wormboss,
    Masher,Buzzer 
)