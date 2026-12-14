"""The object manager: decides which objects exist, runs them, and draws them.

Two jobs from the asm live here:

  SpriteLayoutprocess  (_inc/SpritesLoadManager.asm)   creates objects out of Objects.bin when Sonic gets near
  Process_Sprites      (s2.asm ~36721)                  runs every object once per frame, in slot order

How objects get loaded (every frame, BEFORE the objects run)
-------------------------------------------------------------
Objects.bin is a list of entries (x, y, id, subtype, subtype 2 - see engine/level.py for the file format).  At level start the
asm sorts them into "rooms": a room is a 256 x 256 pixel square, `x >> 8` and `y >> 8`.  Each frame it looks at the 4 x 4 rooms
around Sonic (one room to his left/above, two to his right/below), and for every entry in them that is not loaded yet and whose x is
less than $110 pixels away from Sonic's x (`cmpi.w #$110,d3`; the old manager said $128) it creates the object.  There is NO vertical
distance test.
(The asm's room table has 16 rows of rooms = 4096 pixels, the tallest level the console holds, and so does this one; a taller level gets
more rows, because without a vertical test a row that wrapped round would create objects 4096 pixels away - see `_build_rooms`.)

  * an object that is more than $128 pixels away from Sonic horizontally unloads itself (`check_onscreen`) and
    writes its position back into its entry, so it is created again where it was when Sonic comes back;
  * an object that is deleted for good (a destroyed badnik) leaves its entry marked "loaded", so it never returns.

A quirk worth knowing: the asm loops `count + 1` times over a room that holds `count` entries (a `dbf` that is
one too many), so it also looks at the first entry of the NEXT room in its table.  That is copied here, because
it decides exactly when a few objects appear.

Slots
-----
The asm has a fixed table of object slots; an object's slot decides the order objects run in and which one is
drawn on top of the other.  Slot 0 is Sonic, so he always runs first (which is why his touch response sees the
other objects exactly where they ended the last frame).  Then come his dust and his shield (a few slots of their own,
see FIXED_DUST), then everything else.  A new object takes the lowest free slot - copied here too - but there are no
limits: the list simply grows.
"""
import bisect

from engine.m68k import s16

ROOM_X_MASK, ROOM_Y_MASK = 0x3F, 0x0F  # the asm's room table: x >> 8 & $3F, y >> 8 & $0F (64 x 16 rooms).  A room number wraps round at these.
                                       # x always wraps like that (the horizontal distance test below sees through it, and the shipped level is wider than 64 rooms
                                       # and has been played that way); y only wraps at 16 rooms for a level that is no taller than 4096 pixels - see `_build_rooms`
LOAD_DISTANCE = 0x110                  # an object is created when |object.x - sonic.x| < this  (SpriteLayoutprocess: cmpi.w #$110,d3;
                                       # the manager before the new object format used $128 - the tests set that to compare the two formats)
# The asm's object RAM starts with MainCharacter, Sidekick, Tails_Tails, Sonic_Dust, Tails_Dust, Sonic_Shield, LostRingsSpwaner and
# Wave_Splash, and only THEN comes the room for the ordinary ("dynamic") objects.  Process_Sprites runs them in that order, so
# Sonic's dust and shield run right after Sonic and before every other object - and a dynamic object that makes the shield in
# this frame (a monitor) has already been passed, so the shield's first turn is the next frame.  Slot 0 is Sonic; the fixed
# slots are here:
FIXED_DUST = 1                         # Sonic_Dust
FIXED_SHIELD = 2                       # Sonic_Shield (the Shield, the Insta-Shield)
FIXED_SLOT_BASE = 1
FIXED_SLOT_COUNT = 4                   # slots 1..4 (3 and 4 are free: the invincibility stars would go there)
FIRST_DYNAMIC_SLOT = FIXED_SLOT_BASE + FIXED_SLOT_COUNT


class ObjectManager:
    def __init__(self, world):
        self.world = world
        self.slots = []                # slot number -> object (or None when the slot is free)
        self._build_rooms(world.level.objects)

    # ------------------------------------------------------------------------------------------
    # the room table (SpritesLayoutSetup)
    # ------------------------------------------------------------------------------------------
    def _build_rooms(self, entries):
        """`self.order` is the entries sorted the way the asm stores them (by room row, then room column,
        then file order) and `self.rooms[(rx, ry)] = (first index, count)` into it."""
        # There is NO vertical distance test (see load_nearby), so the rows of the table must not wrap round inside a level, or an object 4096
        # pixels below Sonic would be created as if it were next to him.  The asm's table has 16 rows, which is the tallest level the console
        # holds, and a level that fits in them keeps exactly that table; a taller level (the PC game has no such limit) or an object placed
        # lower than that gets as many rows as it needs, rounded up to a power of two so that `& mask` still works.
        rows = max((self.world.level.height + 255) >> 8, max((e.y >> 8 for e in entries), default=0) + 1)
        self.y_mask = max(ROOM_Y_MASK, (1 << (rows - 1).bit_length()) - 1)
        y_mask = self.y_mask
        keyed = sorted(entries, key=lambda e: ((e.y >> 8) & y_mask, (e.x >> 8) & ROOM_X_MASK, e.index))
        self.order = keyed
        self.rooms = {}
        for i, e in enumerate(keyed):
            key = ((e.x >> 8) & ROOM_X_MASK, (e.y >> 8) & y_mask)
            first, count = self.rooms.get(key, (i, 0))
            self.rooms[key] = (first, count + 1)
        self._starts = [((e.y >> 8) & y_mask, (e.x >> 8) & ROOM_X_MASK) for e in keyed]

    def _room_span(self, rx, ry):
        """(first entry, number of entries the asm loop looks at) for a room.  An empty room still looks at ONE
        entry: the first one of the next room that has any."""
        hit = self.rooms.get((rx, ry))
        if hit:
            first, count = hit
            return first, count + 1
        # the first stored entry that comes after this (row, column)
        i = bisect.bisect_left(self._starts, (ry, rx))
        return i, 1

    # ------------------------------------------------------------------------------------------
    # creating and deleting objects
    # ------------------------------------------------------------------------------------------
    def add(self, obj, after=None):
        """Put an object into the lowest free slot (or the lowest one after `after`, like SingleObjLoad2)."""
        start = FIRST_DYNAMIC_SLOT if after is None else after.slot + 1
        slot = start
        slots = self.slots
        while True:
            if FIXED_SLOT_BASE <= slot < FIXED_SLOT_BASE + FIXED_SLOT_COUNT:     # those belong to the dust, the shield & co.
                slot = FIXED_SLOT_BASE + FIXED_SLOT_COUNT
            if slot < len(slots) and slots[slot] is not None:
                slot += 1
                continue
            break
        while len(slots) <= slot:
            slots.append(None)
        slots[slot] = obj
        obj.slot = slot
        return obj

    def add_fixed(self, obj, slot):
        """Put an object into one of the FIXED slots (the asm's Sonic_Dust, Sonic_Shield ...): FIXED_DUST, FIXED_SHIELD.

        They sit right after Sonic's slot, so they run before every ordinary object.  The old occupant (if any) is removed."""
        slots = self.slots
        while len(slots) <= slot:
            slots.append(None)
        old = slots[slot]
        if old is not None and old is not obj:
            old.alive = False
        slots[slot] = obj
        obj.slot = slot
        return obj

    def add_sonic(self, sonic):
        while not self.slots:
            self.slots.append(None)
        self.slots[0] = sonic
        sonic.slot = 0

    def remove(self, obj):
        if 0 <= obj.slot < len(self.slots) and self.slots[obj.slot] is obj:
            self.slots[obj.slot] = None

    def replace(self, old, new):
        """Put `new` into the slot of `old` (an enemy turns into its explosion in the same slot)."""
        new.slot = old.slot
        self.slots[old.slot] = new
        old.alive = False

    def all(self):
        return [o for o in self.slots if o is not None]

    # ------------------------------------------------------------------------------------------
    # changing the object LIST while the game runs (the debug mode's placement tool)
    # ------------------------------------------------------------------------------------------
    def add_entry(self, entry):
        """Add a new Objects.bin entry (and rebuild the room table, like SpritesLayoutSetup does at level start)."""
        entries = self.world.level.objects
        entry.index = max((e.index for e in entries), default=-1) + 1
        entries.append(entry)
        self._build_rooms(entries)

    def remove_entry(self, entry):
        entries = self.world.level.objects
        if entry in entries:
            entries.remove(entry)
            self._build_rooms(entries)

    # ------------------------------------------------------------------------------------------
    # SpriteLayoutprocess
    # ------------------------------------------------------------------------------------------
    def load_nearby(self):
        w = self.world
        sonic = w.sonic
        sx, sy = sonic.x & 0xFFFF, sonic.y & 0xFFFF
        from game.objects import create_from_entry
        for dy in (-1, 0, 1, 2):                              # ObTempRoomVertiLowID
            ry = ((sy >> 8) + dy) & self.y_mask
            for dx in (-1, 0, 1, 2):                          # ObTempRoomFrontBackID
                rx = ((sx >> 8) + dx) & ROOM_X_MASK
                first, n = self._room_span(rx, ry)
                for i in range(first, min(first + n, len(self.order))):
                    e = self.order[i]
                    if e.loaded:
                        continue
                    if abs(s16(e.x - sx)) >= LOAD_DISTANCE:
                        continue
                    create_from_entry(w, e)

    # ------------------------------------------------------------------------------------------
    # Process_Sprites
    # ------------------------------------------------------------------------------------------
    def update(self):
        slots = self.slots
        i = 0
        while i < len(slots):                                 # (objects created on the way may still run this frame)
            obj = slots[i]
            if obj is not None and obj.alive:
                obj.update()
            i += 1

    def touchables(self):
        """The objects Sonic can touch, in slot order (the asm's Collision_response_list)."""
        return [o for o in self.slots if o is not None and o.alive and o.collision_flags]

    # ------------------------------------------------------------------------------------------
    # drawing: lowest priority number in front; inside one priority the lower slot is in front
    # ------------------------------------------------------------------------------------------
    def draw_lists(self):
        """(low_priority_layer, high_priority_layer): each a list of objects, back to front.

        `high_priority` objects (Sonic when he dies, things the asm gives bit 7 of art_tile) are drawn after
        the foreground's high-priority tiles, so nothing hides them."""
        low, high = [], []
        for o in self.slots:
            if o is None or not o.alive or not o.visible:
                continue
            (high if o.high_priority else low).append(o)
        key = lambda o: (-o.priority, -(o.slot if o.draw_slot is None else o.draw_slot))
        low.sort(key=key)
        high.sort(key=key)
        return low, high
