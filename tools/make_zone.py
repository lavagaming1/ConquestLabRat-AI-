#!/usr/bin/env python3
"""Makes the folder of a zone: data/<key>/ with every file the level editor, your object editor and the game read, so the zone is ONE folder
that belongs to it alone (editing it never changes another zone).

    python tools/make_zone.py alpha "Test Zone Alpha"                   a flat floor, 64 chunks wide, with Arid Valley's art copied in
    python tools/make_zone.py alpha "Test Zone Alpha" --columns 96      a longer floor (every column is a chunk: 128 pixels)
    python tools/make_zone.py mine "My Zone" --copy-level              the WHOLE Arid Valley level (layout, objects, rings) as a start
    python tools/make_zone.py mine "My Zone" --from alpha              take the art (and with --copy-level the level) from another zone's folder
    python tools/make_zone.py alpha "Test Zone Alpha" --force           write the folder again (files that are already there are replaced)

What is written into data/<key>/ (the names are the ones of data/avz/):
    Tiles.bin  Blocks.unc  Chunks.unc  Palette.bin  PaletteNightBoss.bin  IndexesSKAct1.bin  "Sand Showers from AVZUnc.bin"      the art (copied)
    Layout.bin  Objects.bin  Rings.bin                                                                      the level (a flat floor, or copied)
    S3KLVL.ini                                                                      the list the level editor reads to know the zone is there

Then it prints the row to paste at the END of ZONES in levels.py - the zone gets the next number there (the numbers of the zones above do not change).
The collision shapes are not in the folder: the whole hack shares data/collision/ (like the game does).

The same functions build the 20 flat test zones that come with the engine (zones 4 - 23): the floor is chunk 77 (flat ground with a surface at its
top edge) in one row of the layout, with chunk 1 (plain solid ground) in the rows below it; the sky above is chunk 0.  The background layer is copied
from the source zone's layout, so the scroll codes have something to move.  It is also an example of how to build a level from Python with the
project's own writers: `write_layout` (engine/level.py) takes a list of rows of chunk numbers, `write_objects` the object entries, `write_rings` the
(x, y) pairs.
"""
import argparse
import os
import re
import shutil
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)

from engine.level import read_layout, write_layout, write_objects, write_rings  # noqa: E402

ART_FILES = ("Tiles.bin", "Blocks.unc", "Chunks.unc", "Palette.bin", "PaletteNightBoss.bin", "IndexesSKAct1.bin", "Sand Showers from AVZUnc.bin")
LEVEL_FILES = ("Layout.bin", "Objects.bin", "Rings.bin")
SKY, FLOOR, FILL = 0, 77, 1         # chunk numbers of data/avz/Chunks.unc: empty sky, flat ground (its surface is its top edge), plain solid ground
FLOOR_ROW = 4                       # the floor is in the 5th row of chunks: its surface is at y = 4 * 128 = 512 ($200)
ROWS = 8
MIN_COLUMNS, MAX_COLUMNS = 8, 1000

# the first lines of data/avz/S3KLVL.ini (what SonLVL wants to know about the project); the level editor only reads the [section] below them
INI_HEADER = """version=S3K

useemu=False
blockcmp=Uncompressed
chunkcmp=Uncompressed
chunkmax=2000
layoutfmt=Custom
layoutcodefile=Common/Layout.cs
layoutcodetype=SCECustomLayout.SCECustomLayout
"""
INI_SECTION = """[%s]

tiles=Tiles.bin
blocks=Blocks.unc
chunks=Chunks.unc
layout=Layout.bin
palette=Palette.bin:0:0:64
waterheight=0
objects=Objects.bin
rings=Rings.bin
colind=IndexesSKAct1.bin
colindsz=1
"""


class ZoneError(Exception):
    """Something the tool will not do (the message says what, and goes to the screen)."""


def flat_level(columns=64, bg_source=None):
    """(Layout.bin, Objects.bin, Rings.bin) of the flat floor, as bytes.  `bg_source` is the bytes of a Layout.bin whose background layer is used."""
    if bg_source is None:
        with open(os.path.join(ROOT, "data", "avz", "Layout.bin"), "rb") as fh:
            bg_source = fh.read()
    fg = []
    for row in range(ROWS):
        fg.append([SKY] * columns if row < FLOOR_ROW else [FLOOR] * columns if row == FLOOR_ROW else [FILL] * columns)
    _source_fg, bg = read_layout(bg_source)
    layout = write_layout(fg, bg)
    objects = write_objects([])                                          # no objects: only the end entry (x = $FFFF)
    surface = FLOOR_ROW * 128
    rings = write_rings([(0x180 + 24 * i, surface - 24) for i in range(10)])     # one row of ten rings, at the height of Sonic's chest
    return layout, objects, rings


def ini_text(act_name):
    return INI_HEADER + INI_SECTION % act_name


def make_zone(data_dir, key, name, columns=64, source="avz", copy_level=False, act_name=None, force=False):
    """Writes data/<key>/ (see the top of this file).  Returns [(path, size)] of what was written; raises ZoneError when it will not."""
    if not re.fullmatch(r"[A-Za-z0-9_]+", key or ""):
        raise ZoneError("the key has to be letters, digits and _ only (like \"alpha\"): %r" % (key,))
    if not name:
        raise ZoneError("give the zone a name:  python tools/make_zone.py %s \"The Name\"" % key)
    if not MIN_COLUMNS <= columns <= MAX_COLUMNS:
        raise ZoneError("--columns has to be between %d and %d" % (MIN_COLUMNS, MAX_COLUMNS))
    folder = os.path.join(data_dir, key)
    if os.path.exists(folder) and not force:
        raise ZoneError("%s already exists - nothing was written (--force writes the files again; the files that are not part of the tool's list stay)" % folder)
    src = os.path.join(data_dir, source)
    wanted = ART_FILES + (LEVEL_FILES if copy_level else ("Layout.bin",))
    missing = [n for n in wanted if not os.path.isfile(os.path.join(src, n))]
    if missing:
        raise ZoneError("%s has no %s (--from takes the folder of a zone that has all the files of data/avz/)" % (src, ", ".join(missing)))
    with open(os.path.join(src, "Layout.bin"), "rb") as fh:
        source_layout = fh.read()
    if copy_level:
        level = [open(os.path.join(src, n), "rb").read() for n in LEVEL_FILES]
    else:
        level = list(flat_level(columns, source_layout))
    os.makedirs(folder, exist_ok=True)
    written = []
    for n in ART_FILES:
        shutil.copyfile(os.path.join(src, n), os.path.join(folder, n))
        written.append((os.path.join(folder, n), os.path.getsize(os.path.join(folder, n))))
    for n, raw in zip(LEVEL_FILES, level):
        with open(os.path.join(folder, n), "wb") as fh:
            fh.write(raw)
        written.append((os.path.join(folder, n), len(raw)))
    text = ini_text(act_name or (name + " Act 1"))
    with open(os.path.join(folder, "S3KLVL.ini"), "w", encoding="utf-8", newline="\n") as fh:
        fh.write(text)
    written.append((os.path.join(folder, "S3KLVL.ini"), len(text.encode("utf-8"))))
    return written


def table_row(key, name, columns, copy_level):
    """The line to paste into ZONES (levels.py)."""
    if copy_level:
        return 'dict(key="%s", name="%s", acts=[zone_act("%s", name="%s Act 1")]),' % (key, name, key, name)
    return 'flat_zone("%s", "%s"%s),' % (key, name, "" if columns == 64 else ", columns=%d" % columns)


def main(argv=None):
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("key", help="the zone's key: its folder in data/ and its name in levels.py (letters, digits, _), like alpha")
    ap.add_argument("name", help="the zone's name, like \"Test Zone Alpha\"")
    ap.add_argument("--columns", type=int, default=64, help="how many chunks wide the floor is (default 64 = 8192 pixels)")
    ap.add_argument("--copy-level", action="store_true", help="copy the level (Layout.bin, Objects.bin, Rings.bin) of the source zone instead of making a flat floor")
    ap.add_argument("--from", dest="source", default="avz", help="the zone whose art (and with --copy-level the level) is copied (default avz)")
    ap.add_argument("--act-name", default=None, help="the name the level editor shows for the level (default: the zone's name + \" Act 1\")")
    ap.add_argument("--data-dir", default=os.path.join(ROOT, "data"), help="the data folder (default data)")
    ap.add_argument("--force", action="store_true", help="write the folder even when it is there already")
    args = ap.parse_args(argv)
    try:
        written = make_zone(args.data_dir, args.key, args.name, args.columns, args.source, args.copy_level, args.act_name, args.force)
    except ZoneError as exc:
        print(exc)
        return 1
    for path, size in written:
        print("wrote %s (%d bytes)" % (path, size))
    row = table_row(args.key, args.name, args.columns, args.copy_level)
    number = None
    try:
        import levels
        keys = [z["key"] for z in levels.ZONES]
        number = keys.index(args.key) if args.key in keys else len(keys)
        known = args.key in keys
    except Exception:                                   # (no levels.py to look at: only the row is printed)
        known = False
    if number is not None:
        print(("levels.py already has this zone: zone %d ($%02X)." if known else "In levels.py it will be zone %d ($%02X).") % (number, number))
    if not known:
        print("Paste this line at the END of ZONES in levels.py:\n    " + row)
    if not args.copy_level and args.columns != 64 and known:
        print("(the zone's row in levels.py has to say  columns=%d  or  level_size=(0, 0x%X, 0, 0x1A0)  for this width)" % (args.columns, args.columns * 128))
    return 0


if __name__ == "__main__":
    sys.exit(main())
