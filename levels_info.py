"""Names for the object ids used in Arid Valley (from Sprite_ListingK in s2.asm and AVZObjs.ini).

Only used to label things in the debug view.  The numbers are the object numbers (the index into
Sprite_ListingK).  In Objects.bin the file holds the number x 4 in the word after x and y - the
"Object ID" of your object editor - and engine/level.py divides it again."""

OBJECT_NAMES = {
    0x01: "Monitor",             0x02: "PathSwapper",        0x05: "BreakableRock",
    0x07: "Spring",              0x09: "WoodenTrapDoor",     0x0B: "ButtonDoor",
    0x11: "PoshBee",             0x12: "FlyingWorm",         0x13: "AngryMiner",
    0x14: "HangerZip",           0x16: "ZipHangLine",        0x17: "MiscGimmicks",
    0x18: "AvzPlatforms",        0x19: "CaterpillarBoss",    0x1A: "TonBoBee",
    0x1B: "CaveSegmenter",       0x1C: "EghtPlatform",       0x1D: "HorizSpringVine",
    0x22: "ShadowSonic",         0x23: "S4Boss",             0x38: "Quicksand",
    0x3F: "SpringVine",          0x43: "SwingPlatform",      0x94: "Skorp",
    0x95: "Sandworm",            0x9E: "Caterpede",          0xA0: "Caterpillar",
    0x61: "Masher",              0x62: "Buzzer",
}


def object_name(object_id):
    return OBJECT_NAMES.get(object_id, "obj")
