"""Takes the count word off an Objects.bin that stage 9 or 9b made, so that your object editor and this game read it.

    python tools/fix_objects.py  data/avz/Objects.edited.bin             writes  Objects.edited.fixed.bin  next to it
    python tools/fix_objects.py  OLD.bin  NEW.bin                        writes  NEW.bin

Stages 9 and 9b wrote a word (the number of objects - 1) in front of the entries.  Your editor reads from the first byte and does not know that word,
so it showed such a file shifted by two bytes: that was my mistake.  The file this tool writes is the one format of engine/level.py: 8-byte entries,
sorted by x, ended by an entry with x = $FFFF - what the editor's Save button writes.

Only a file of exactly the old shape is converted (the count word has to agree with the size).  The input is never changed.
The game and the editor do not read the old shape: this tool is the only place that knows it, and it is only there to rescue a file you already made.
"""
import argparse
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
from engine.level import OBJECT_END_X, OBJECT_ID_SCALE, OBJECT_MAX_ID, OBJECT_MAX_Y, ObjectEntry, write_objects  # noqa: E402


def convert(raw):
    """The bytes of a stage 9 / 9b Objects.bin -> the bytes of an Objects.bin of today.  Raises ValueError (with the reason) for any other file."""
    if len(raw) < 10 or (len(raw) - 2) % 8 or struct.unpack(">H", raw[:2])[0] + 1 != (len(raw) - 2) // 8:
        raise ValueError("this is not a file of stage 9 / 9b: its first word has to be the number of objects - 1 and the rest 8 bytes per object "
                         "(the file has %d bytes).  A file that your object editor already reads needs nothing" % len(raw))
    entries = []
    for number, (x, yw, idw, sub, sub2) in enumerate(struct.iter_unpack(">HHHBB", raw[2:])):
        if x == OBJECT_END_X:                                   # the dummy entry of an empty list
            continue
        if yw & 0x4000:
            raise ValueError("object %d (x=$%04X): y is $%04X, but y has 14 bits ($0 - $%X) in the file your editor reads" % (number, x, yw & 0x7FFF, OBJECT_MAX_Y))
        if idw % OBJECT_ID_SCALE or idw > OBJECT_MAX_ID * OBJECT_ID_SCALE:
            raise ValueError("object %d (x=$%04X): the id word $%04X is not an object number x %d" % (number, x, idw, OBJECT_ID_SCALE))
        entry = ObjectEntry(x, yw & OBJECT_MAX_Y, idw // OBJECT_ID_SCALE, sub, sub2)
        entry.flip_x = bool(yw & 0x8000)
        entry.index = len(entries)
        entries.append(entry)
    return write_objects(entries)


def main(argv=None):
    parser = argparse.ArgumentParser(description="Take the count word off an Objects.bin made by stage 9 / 9b.")
    parser.add_argument("input")
    parser.add_argument("output", nargs="?", help="default: the input's name with .fixed before the extension")
    args = parser.parse_args(argv)
    out = args.output or "%s.fixed%s" % os.path.splitext(args.input)
    if os.path.abspath(out) == os.path.abspath(args.input):
        print("The output has to be another file than the input (the input is never changed).")
        return 1
    try:
        with open(args.input, "rb") as fh:
            raw = fh.read()
    except OSError as exc:
        print("%s: %s" % (args.input, exc.strerror or exc))
        return 1
    try:
        new = convert(raw)
    except ValueError as exc:
        print("%s: %s" % (args.input, exc))
        return 1
    with open(out, "wb") as fh:
        fh.write(new)
    print("%s -> %s: %d objects, %d bytes (8 per object and the end entry)" % (args.input, out, len(new) // 8 - 1, len(new)))
    return 0


if __name__ == "__main__":
    sys.exit(main())
