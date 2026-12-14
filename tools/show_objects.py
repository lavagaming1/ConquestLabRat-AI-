"""Shows what is inside an Objects.bin: how many objects, and one line per object.

    python tools/show_objects.py  data/avz/Objects.bin
    python tools/show_objects.py  data/avz/Objects.bin  --lines 10        # only the first 10 objects
    python tools/show_objects.py  data/avz/Objects.bin  --raw             # also the 8 bytes of every object, as they are in the file

Objects.bin has one format, the one your object editor (ObjEditorFinal.py) reads and writes (the long version is above `OBJECT_ID_SCALE` in
engine/level.py): no header, 8 bytes per object, and an entry with x = $FFFF at the end

    x word | y word (14 bits of y, bit 15 = mirrored) | object number * 4 (word) | subtype byte | subtype 2 byte (bit 7 = flipped)

The "object" column shows the object NUMBER (what the file holds is that number times 4: it is the word your editor calls "Object ID").
"""
import argparse
import os
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
from engine.level import OBJECT_END_X, read_objects, why_objects_unusable  # noqa: E402


def entry_bytes(raw):
    """The 8 bytes of every object entry of the file (the end entry is not one of them), and whether the file has the end entry."""
    out = []
    for off in range(0, len(raw), 8):
        if struct.unpack(">H", raw[off: off + 2])[0] == OBJECT_END_X:
            return out, raw[off: off + 8]
        out.append(raw[off: off + 8])
    return out, None


def show(raw, limit=None, with_raw=False):
    """A table of what is in the file: one line per object (`with_raw` adds the 8 bytes of the entry exactly as they are in the file)."""
    entries = read_objects(raw)
    chunks, end = entry_bytes(raw)
    lines = ["  #    x     y    object  subtype  subtype2  mirrored  flipped" + ("   the 8 bytes" if with_raw else "")]
    for number, e in enumerate(entries):
        if limit is not None and number >= limit:
            lines.append("  ... (%d more)" % (len(entries) - number))
            break
        line = "%3d  %04X  %04X   %04X     %02X       %02X       %-3s       %-3s" % (
            number, e.x, e.y, e.id, e.subtype, e.subtype2, "yes" if e.render_flags & 1 else "", "yes" if e.render_flags & 2 else "")
        if with_raw:
            line += "   " + " ".join("%02X" % b for b in chunks[number])
        lines.append(line.rstrip())
    if with_raw and end is not None and (limit is None or limit >= len(entries)):
        lines.append("end  %s%s" % (" " * 56, " ".join("%02X" % b for b in end)))
    return "\n".join(lines)


def main(argv=None):
    parser = argparse.ArgumentParser(description="Show what is inside an Objects.bin (8 bytes per object, ended by an x = $FFFF entry).")
    parser.add_argument("input", help="the Objects.bin to read")
    parser.add_argument("--lines", type=int, default=None, help="show only the first N objects")
    parser.add_argument("--raw", action="store_true", help="also show the 8 bytes of every object, as they are in the file")
    args = parser.parse_args(argv)

    try:
        with open(args.input, "rb") as fh:
            raw = fh.read()
    except OSError as exc:
        print("%s: %s" % (args.input, exc.strerror or exc))
        return 1
    why = why_objects_unusable(raw)
    if why:
        print("%s: %s" % (args.input, why))
        return 1
    _chunks, end = entry_bytes(raw)
    print("%s: %d bytes, %d objects (8 bytes each%s)" % (args.input, len(raw), len(read_objects(raw)),
                                                          ", then the end entry x = $FFFF" if end is not None else "; there is no end entry x = $FFFF: the editor reads it anyway, and saves one"))
    print(show(raw, args.lines, args.raw))
    return 0


if __name__ == "__main__":
    sys.exit(main())
