"""Reads a level from the files SonLVL (and your asm) use.

Everything here is plain data, no pygame: the same code runs for the game, for the tests
and for the tool that renders the whole level to a PNG.

How a Sonic 3 & Knuckles style level is built, from big to small
-----------------------------------------------------------------
    layout   a grid of chunk numbers                       (Layout.bin)
    chunk    128 x 128 pixels = 8 x 8 blocks               (Chunks.unc,  128 bytes each)
    block    16 x 16 pixels  = 2 x 2 tiles                 (Blocks.unc,    8 bytes each)
    tile     8 x 8 pixels, 4 bits per pixel                (Tiles.bin,    32 bytes each)
    palette  4 lines of 16 colours                         (Palette.bin, 128 bytes)

The asm draws these with `Get_LevelChunkColumn` / `Setup_TileColumnDraw` (s2.asm ~13035
and ~12930).  Here the same lookups are written as small functions so you can follow them.

No limits
---------
The numbers above (11 bit tile numbers, 10 bit block numbers, 4 palette lines, 32 layout rows ...) are the Mega Drive's.  This game
reads them from the ordinary files exactly as before, but a level may ALSO come from "wide" files (engine/wide.py: the same file name
+ `.wide`) that have no such limits: any number of tiles, blocks, chunks, palette lines (and any RGB colour), layout rows and
collision shapes, plus two extra layers (FGF in front of the foreground, BGB behind the background: engine/layers.py).  Inside
the game everything is a plain Python list of ints, so the code below does not care where it came from: use
`wide.tile_number(word)` / `wide.block_number(word)` / `wide.tile_line(word)` instead of masking a word with 0x7FF / 0x3FF / 0x6000
yourself - for the words of the ordinary files they give the very same numbers.
"""
import os
import struct

from . import kosinski, layers, wide
from .tileanim import TileScript

# the keys of a level spec (levels.py) whose files the level editor can change - and the game then reads from data_custom/ first
EDITABLE_KEYS = ("tiles", "blocks", "chunks", "layout", "palette", "night_palette", "colind", "colarr1", "colarr2", "angles")
# what each key is called inside a .wide file (engine/wide.py KINDS)
WIDE_KIND = {"tiles": "tiles", "blocks": "blocks", "chunks": "chunks", "layout": "layout", "palette": "palette", "night_palette": "palette",
             "colind": "colind", "colarr1": "heights", "colarr2": "widths", "angles": "angles"}


# ------------------------------------------------------------------------------------------
# palette
# ------------------------------------------------------------------------------------------
def read_palette(raw):
    """Genesis colour words are $0BGR with 3 bits per channel (bits 1-3, 5-7 and 9-11).

    Returns a list of (r, g, b) tuples, 0-255.  Index = line * 16 + colour number.
    Colour 0 of every line is the transparent one when drawing (see tile_pixels)."""
    colours = []
    for (word,) in struct.iter_unpack(">H", raw[: len(raw) & ~1]):
        r = (word >> 1) & 7
        g = (word >> 5) & 7
        b = (word >> 9) & 7
        # 3 bits -> 8 bits, rounded (0,36,73,109,146,182,219,255) - the same numbers SonLVL shows
        colours.append(((r * 510 + 7) // 14, (g * 510 + 7) // 14, (b * 510 + 7) // 14))
    return colours


# ------------------------------------------------------------------------------------------
# tiles, blocks, chunks, layout
# ------------------------------------------------------------------------------------------
def decode_tiles(raw):
    """4 bits per pixel, 32 bytes per 8x8 tile, high nibble = left pixel.

    Returns a list of `bytes` objects of 64 values (0-15), row by row."""
    tiles = []
    for t in range(len(raw) // 32):
        px = bytearray(64)
        base = t * 32
        for i in range(32):
            b = raw[base + i]
            px[i * 2] = b >> 4
            px[i * 2 + 1] = b & 15
        tiles.append(bytes(px))
    return tiles


def read_blocks(raw):
    """Blocks.unc: 8 bytes = 4 words = tile words top-left, top-right, bottom-left, bottom-right.

    A tile word is  P CC V H  TTTTTTTTTTT
        bit 15      priority (1 = drawn in front of sprites)
        bits 14-13  palette line
        bit 12      flip vertically
        bit 11      flip horizontally
        bits 10-0   tile number
    """
    words = [w for (w,) in struct.iter_unpack(">H", raw[: len(raw) & ~1])]
    return [tuple(words[i:i + 4]) for i in range(0, len(words) - 3, 4)]


def read_chunks(raw):
    """Chunks.unc: 128 bytes = 64 words = an 8x8 grid of block words, row by row.

    A block word is  SS TT YX  BBBBBBBBBB
        bits 15-14  solidity of the secondary collision path
        bits 13-12  solidity of the primary collision path
        bit 11      flip the whole block vertically
        bit 10      flip the whole block horizontally
        bits 9-0    block number
    """
    words = [w for (w,) in struct.iter_unpack(">H", raw[: len(raw) & ~1])]
    return [tuple(words[i:i + 64]) for i in range(0, len(words) - 63, 64)]


def read_layout(raw):
    """Your custom layout format (the one Common/Layout.cs reads):

        word  foreground width  (in chunks)
        word  background width
        word  foreground height
        word  background height
        32 x  (word fg row offset, word bg row offset)      offsets are from the file start
        ...   the rows themselves, one word (a chunk number) per cell

    Returns (fg, bg): two lists of rows, each row a list of chunk numbers.
    """
    fgw, bgw, fgh, bgh = struct.unpack(">4H", raw[:8])

    def rows(which, w, h):
        out = []
        for y in range(h):
            off = struct.unpack(">H", raw[8 + y * 4 + which * 2: 10 + y * 4 + which * 2])[0]
            if off == 0:                       # an offset of 0 means "empty row"
                out.append([0] * w)
            else:
                out.append([x for (x,) in struct.iter_unpack(">H", raw[off: off + w * 2])])
        return out

    return rows(0, fgw, fgh), rows(1, bgw, bgh)


def read_tile_scripts(specs, load_file):
    """The animated tiles of a level (see engine/tileanim.py).  `specs` is the "animated_tiles" list of levels.py:
    one dict per `zoneanimdecl` line of the asm.  `load_file(name)` returns the bytes of an art file.

    The art file is plain 4-bit tile art (no compression); the offsets are counted in tiles, like the dc.b list
    after zoneanimdecl."""
    scripts = []
    for spec in specs:
        art = decode_tiles(load_file(spec["art"]))
        size = spec["tiles"]
        pictures = [art[offset: offset + size] for offset in spec["offsets"]]
        assert all(len(p) == size for p in pictures), "%s is too short for its animation script" % spec["art"]
        scripts.append(TileScript(spec["first_tile"], spec["duration"], pictures))
    return scripts


# ------------------------------------------------------------------------------------------
# finding and decoding a level file: the ordinary one or its wide twin (engine/wide.py)
# ------------------------------------------------------------------------------------------
def find_file(root, name):
    """(bytes, is_wide) of the file `name` below `root`: the wide version (`name` + ".wide") when there is one, else the ordinary
    file, else None."""
    for path, is_wide in ((os.path.join(root, name + wide.WIDE_SUFFIX), True), (os.path.join(root, name), False)):
        if os.path.isfile(path):
            with open(path, "rb") as fh:
                return fh.read(), is_wide
    return None


def decode_file(key, raw, is_wide):
    """The data of one level file (`key` is one of EDITABLE_KEYS), whichever of the two formats it is in:

        tiles    list of 64-byte pictures        blocks  list of 4 tile words        chunks   list of 64 block words
        layout   {"fg": rows, "bg": rows, "fgf": rows or None, "bgb": rows or None}
        palette  list of (r, g, b) colours       colind  the collision index (bytes, or a list of numbers)
        colarr1, colarr2, angles   bytes"""
    if is_wide:
        kind = WIDE_KIND[key]
        return {"tiles": wide.read_tiles, "blocks": wide.read_blocks, "chunks": wide.read_chunks, "layout": wide.read_layout,
                "palette": wide.read_palette, "colind": wide.read_colind}.get(kind, lambda r: wide.read_bytes(r, kind))(raw)
    if key == "tiles":
        return decode_tiles(kosinski.decompress_moduled(raw))
    if key == "blocks":
        return read_blocks(raw)
    if key == "chunks":
        return read_chunks(raw)
    if key == "layout":
        fg, bg = read_layout(raw)
        return {"fg": fg, "bg": bg, "fgf": None, "bgb": None}
    if key in ("palette", "night_palette"):
        return read_palette(raw)
    return raw                                  # colind, colarr1, colarr2, angles: used as they are


# ------------------------------------------------------------------------------------------
# writing the level files back (the inverse of the readers above - the level editor, tools/level_editor.py, uses these)
# ------------------------------------------------------------------------------------------
# What still fits in the ORDINARY (SonLVL / ROM) files.  The game has no such limits any more - a level that needs more is saved as
# `.wide` files (engine/wide.py) - but the writers below and the editor use these numbers to decide which of the two it has to be.
MAX_TILES = wide.CLASSIC_MAX_TILES              # a tile number has 11 bits; KosinskiM stores the size in a word (65535 bytes)
MAX_BLOCKS = wide.CLASSIC_MAX_BLOCKS            # a block number has 10 bits
MAX_CHUNKS = wide.CLASSIC_MAX_CHUNKS            # chunkmax in S3KLVL.ini (SonLVL's own limit)
MAX_LAYOUT_ROWS = wide.CLASSIC_MAX_LAYOUT_ROWS  # the layout file has room for 32 row offsets per layer
COLLISION_SIZES = (4096, 4096, 256)             # heights, widths, angles of the ordinary collision files: 256 shapes


def encode_tiles(tiles):
    """The inverse of decode_tiles: a list of 64-value tiles -> 32 bytes per tile (high nibble = left pixel)."""
    out = bytearray()
    for px in tiles:
        if len(px) != 64 or max(px) > 15:
            raise ValueError("a tile is 64 pixels with colour numbers 0-15")
        for i in range(0, 64, 2):
            out.append((px[i] << 4) | px[i + 1])
    return bytes(out)


def write_blocks(blocks):
    """The inverse of read_blocks: a list of 4-word tuples -> Blocks.unc."""
    return b"".join(struct.pack(">4H", *b) for b in blocks)


def write_chunks(chunks):
    """The inverse of read_chunks: a list of 64-word tuples -> Chunks.unc."""
    return b"".join(struct.pack(">64H", *c) for c in chunks)


def write_layout(fg, bg):
    """The inverse of read_layout (the same file, byte for byte, when nothing was changed).

    `fg` and `bg` are lists of rows.  The 32 offsets are file positions, so the whole file has to stay below 64 KB."""
    for name, grid in (("foreground", fg), ("background", bg)):
        if not grid or not grid[0]:
            raise ValueError("the %s layer has to be at least 1 chunk big" % name)
        if len(grid) > MAX_LAYOUT_ROWS:
            raise ValueError("the %s layer has %d rows - the layout file has room for %d" % (name, len(grid), MAX_LAYOUT_ROWS))
        if any(len(row) != len(grid[0]) for row in grid):
            raise ValueError("the rows of the %s layer are not all equally long" % name)
    fgw, bgw, fgh, bgh = len(fg[0]), len(bg[0]), len(fg), len(bg)
    fg_start = 8 + MAX_LAYOUT_ROWS * 4
    bg_start = fg_start + fgw * fgh * 2
    end = bg_start + bgw * bgh * 2
    if end - bgw * 2 > 0xFFFF or fg_start + (fgh - 1) * fgw * 2 > 0xFFFF:
        raise ValueError("the layout is too big: its row offsets are 16 bit, so the file may not reach 64 KB (now %d bytes)" % end)
    out = bytearray(struct.pack(">4H", fgw, bgw, fgh, bgh))
    for y in range(MAX_LAYOUT_ROWS):
        out += struct.pack(">HH", fg_start + y * fgw * 2 if y < fgh else 0, bg_start + y * bgw * 2 if y < bgh else 0)
    for row in fg:
        out += struct.pack(">%dH" % fgw, *row)
    for row in bg:
        out += struct.pack(">%dH" % bgw, *row)
    return bytes(out)


def write_palette(colours):
    """64 Genesis colour words ($0BGR) -> Palette.bin."""
    return struct.pack(">%dH" % len(colours), *colours)


def check_level_data(tiles, blocks, chunks, fg, bg, col_index, palettes=(), collision=None, fgf=None, bgb=None):
    """Looks for what would break a level: numbers that point at something that does not exist, files of the wrong size.

    tiles, blocks, chunks, fg and bg are what decode_tiles / read_blocks / read_chunks / read_layout return (or what the wide readers
    of engine/wide.py return: the same lists); `col_index` is the collision index (the bytes of the file, 2 per block, or a list of
    numbers); `palettes` is a list of (name, data) - the bytes of a Palette.bin (128 bytes) or a list of (r, g, b) colours (whole
    lines of 16) - the FIRST one is the palette the tiles are checked against; `collision` is the three collision files (heights,
    widths, angles) as bytes; `fgf` and `bgb` are the two extra layers (rows, or None when the level has none).  Returns a list of
    problems (empty = fine).  The game uses it for the files in data_custom/, and the level editor refuses to save data it finds
    fault with.

    There is no upper limit on tiles, blocks, chunks, layout size, palette lines or collision shapes - what the Mega Drive files cannot
    hold is saved as a .wide file.  What is checked is that everything points at something that exists."""
    bad = []
    for what, items in (("tiles", tiles), ("blocks", blocks), ("chunks", chunks)):
        if not items:
            bad.append("there are no %s (a level needs at least one)" % what)
        elif len(items) > wide.SANITY_MAX_ITEMS:
            bad.append("there are %d %s - %d is where the game and the editor stop" % (len(items), what, wide.SANITY_MAX_ITEMS))
    if bad:
        return bad
    lines = None                                 # how many palette lines the tiles may use
    for index, (name, data) in enumerate(palettes):
        if isinstance(data, (bytes, bytearray)):
            if len(data) != 128:
                bad.append("%s has %d bytes - a palette is 64 colours = 128 bytes" % (name, len(data)))
            elif index == 0:
                lines = 4
        elif not data or len(data) % 16:
            bad.append("%s has %d colours - a palette is whole lines of 16 colours" % (name, len(data)))
        elif len(data) // 16 > wide.SANITY_MAX_PALETTE_LINES:
            bad.append("%s has %d palette lines - %d is where the game and the editor stop" % (name, len(data) // 16, wide.SANITY_MAX_PALETTE_LINES))
        elif index == 0:
            lines = len(data) // 16
    # A palette line only matters for a block the level really draws: several levels can share one block file but have a palette of
    # their own (a level with 4 palette lines must not be refused because another level's new blocks use line 7).
    drawn = set()
    if lines is not None:
        for number in {c for grid in (fg, bg, fgf, bgb) if grid for row in grid for c in row}:
            if 0 <= number < len(chunks):
                drawn.update((w & 0x3FF) | ((w >> 16) << 10) for w in chunks[number])         # (wide.block_number, written out for speed)
    for i, block in enumerate(blocks):
        for word in block:
            number = wide.tile_number(word)
            if number >= len(tiles):
                bad.append("block %d uses tile %d but there are only %d tiles" % (i, number, len(tiles)))
                break
            line = wide.tile_line(word)
            if lines is not None and line >= lines and i in drawn:
                bad.append("block %d uses palette line %d but the palette has only %d lines" % (i, line, lines))
                break
        if len(bad) >= 5:
            break
    for i, chunk in enumerate(chunks):
        top = max((w & 0x3FF) | ((w >> 16) << 10) for w in chunk)          # wide.block_number, written out for speed
        if top >= len(blocks):
            bad.append("chunk %d uses block %d but there are only %d blocks" % (i, top, len(blocks)))
        if len(bad) >= 5:
            break
    for name, grid in (("foreground", fg), ("background", bg), ("FGF", fgf), ("BGB", bgb)):
        if grid is None and name in ("FGF", "BGB"):
            continue                                                       # the extra layers are optional
        if not grid or not grid[0] or any(len(r) != len(grid[0]) for r in grid):
            bad.append("the %s layer is empty or its rows are not equally long" % name)
        elif len(grid) > (wide.MAX_FG_AXIS if name == "foreground" else wide.MAX_LAYER_AXIS) or len(grid[0]) > (wide.MAX_FG_AXIS if name == "foreground" else wide.MAX_LAYER_AXIS):
            most = wide.MAX_FG_AXIS if name == "foreground" else wide.MAX_LAYER_AXIS
            bad.append("the %s layer is %d x %d chunks - at most %d in each direction%s" % (
                name, len(grid[0]), len(grid), most, " (positions in the game are 16 bit: 256 chunks = 32768 pixels)" if name == "foreground" else ""))
        else:
            top = max(max(r) for r in grid)
            if top >= len(chunks):
                bad.append("the %s layer uses chunk %d but there are only %d chunks" % (name, top, len(chunks)))
    if len(col_index) < len(blocks) * 2:
        bad.append("the collision index has %d entries but there are %d blocks" % (len(col_index) // 2, len(blocks)))
    if collision is not None:
        found = check_collision(*collision)
        bad += found
        if not found and len(col_index) and max(col_index) >= len(collision[2]):
            bad.append("the collision index points at shape %d but there are only %d collision shapes" % (max(col_index), len(collision[2])))
    return bad


def check_collision(heights, widths, angles):
    """The three collision files have to agree: 16 height bytes and 16 width bytes and one angle byte per shape.  Any number of
    shapes (the ordinary files have 256).  Returns a list of problems."""
    shapes = len(angles)
    if not shapes:
        return ["collision angles has no bytes (there has to be at least one collision shape)"]
    bad = []
    if shapes > wide.SANITY_MAX_ITEMS:
        bad.append("there are %d collision shapes - %d is where the game and the editor stop" % (shapes, wide.SANITY_MAX_ITEMS))
    for what, raw in (("collision heights", heights), ("collision widths", widths)):
        if len(raw) != shapes * 16:
            bad.append("%s has %d bytes but %d collision shapes need %d (16 for each)" % (what, len(raw), shapes, shapes * 16))
    return bad


# ------------------------------------------------------------------------------------------
# objects and rings (as they are stored in the level files)
# ------------------------------------------------------------------------------------------
# Objects.bin has ONE format: the one your object editor (ObjEditorFinal.py: load_layout / save_file) reads and writes.  There is NO header:
# the file is a row of 8-byte entries and it ends with an entry whose x is $FFFF.
#
#   +0  word  x position
#   +2  word  y position                   bits 0-13 = y;  bit 15 = mirrored left/right (the editor's "X Flip");  bit 14 is not used (the editor throws it away)
#   +4  word  object number * 4            the word the editor shows as "Object ID": a byte offset into Obj_Index, a table of longs
#   +6  byte  subtype                      (the editor's "Subtype 1")
#   +7  byte  subtype 2                    bits 0-6 = the editor's "Subtype 2";  bit 7 = flipped upside down (the editor's "Y Flip").  The whole byte also goes to the object (obj.subtype2).
#   end       FF FF 00 00 00 00 00 00      the editor writes this entry after the last object, and stops reading at it
#
# The editor sorts the objects by x when it saves.  The game does not need that order (it sorts the objects into rooms itself), so a file in any order
# works, but write_objects() does what the editor does: sorted by x, the end entry last.  `python tools/show_objects.py data/avz/Objects.bin` lists a file.
# (Stages 9 and 9b had a count word in front of the entries.  Your editor does not know it and showed such a file shifted by 2 bytes: that was my mistake,
#  I had never run your editor on it.  `python tools/fix_objects.py FILE.bin` takes the count word off a file those stages made.)
OBJECT_ID_SCALE = 4                         # the id word = object number * this (Obj_Index is a table of longs)
OBJECT_MAX_ID = 0x7FFF // OBJECT_ID_SCALE    # the asm adds the id word with adda.w, which sign-extends it: the biggest word is $7FFF
OBJECT_END_X = 0xFFFF                       # an entry with this x ends the list (it is never an object)
OBJECT_MAX_X = OBJECT_END_X - 1
OBJECT_MAX_Y = 0x3FFF                       # 14 bits: your editor keeps  y & $3FFF  (bit 14 is thrown away, bit 15 is the mirror flag)
OBJECT_END_ENTRY = struct.pack(">HHHBB", OBJECT_END_X, 0, 0, 0, 0)     # FF FF 00 00 00 00 00 00, what the editor writes after the last object


def why_objects_unusable(raw):
    """Why this Objects.bin cannot be read (None = fine).  Like the editor it reads 8-byte entries from the first byte and stops at the
    first entry whose x is $FFFF (a file that just ends after the last object is read too)."""
    if not raw:
        return "the file is empty (Objects.bin is a row of 8-byte entries and ends with an entry x = $FFFF: a level with no objects is just that entry)"
    if len(raw) % 8:
        hint = ""
        if len(raw) % 8 == 2 and len(raw) >= 10 and struct.unpack(">H", raw[:2])[0] + 1 == (len(raw) - 2) // 8:
            hint = "  It starts with a count word (the format of stages 9 and 9b, which your object editor does not know): python tools/fix_objects.py takes it off."
        return ("the file has %d bytes, which is not a multiple of 8: Objects.bin is a row of 8-byte entries (x, y, object number x 4, subtype, subtype 2) "
                "that ends with an entry whose x is $FFFF.%s" % (len(raw), hint))
    for number in range(len(raw) // 8):
        x, yw, idw, sub, sub2 = struct.unpack_from(">HHHBB", raw, number * 8)
        if x == OBJECT_END_X:
            break
        if yw & 0x4000:
            return ("object %d (at x=$%04X): bit 14 of the y word is set ($%04X) - y has 14 bits ($0 - $%X) and your object editor would lose the bit" % (
                number, x, yw, OBJECT_MAX_Y))
        if idw % OBJECT_ID_SCALE or idw > OBJECT_MAX_ID * OBJECT_ID_SCALE:
            return "object %d (at x=$%04X): the id word $%04X is not an object number * %d between 0 and $%X" % (
                number, x, idw, OBJECT_ID_SCALE, OBJECT_MAX_ID)
    return None


def read_objects(raw):
    """Objects.bin -> a list of ObjectEntry.  The list keeps the order of the file: the manager creates the objects of one room in that
    order.  Raises ValueError (with the reason) when the file cannot be read."""
    why = why_objects_unusable(raw)
    if why:
        raise ValueError(why)
    entries = []
    for x, yw, idw, sub, sub2 in struct.iter_unpack(">HHHBB", raw):
        if x == OBJECT_END_X:
            break
        entry = ObjectEntry(x, yw & OBJECT_MAX_Y, idw // OBJECT_ID_SCALE, sub, sub2)
        entry.flip_x = bool(yw & 0x8000)
        entry.index = len(entries)
        entries.append(entry)
    return entries


def why_entries_unwritable(entries):
    """Why this list cannot be stored in an Objects.bin (None = it can)."""
    for number, e in enumerate(entries):
        who = "object %d (id $%X at x=$%X y=$%X)" % (number, e.id, e.x, e.y)
        if not 0 <= e.x <= OBJECT_MAX_X:
            return "%s: x has to be 0 - $%X" % (who, OBJECT_MAX_X)
        if not 0 <= e.y <= OBJECT_MAX_Y:
            return "%s: y has to be 0 - $%X (14 bits: your object editor keeps only those)" % (who, OBJECT_MAX_Y)
        if not 0 <= e.id <= OBJECT_MAX_ID:
            return "%s: the object number has to be 0 - $%X" % (who, OBJECT_MAX_ID)
        if not (0 <= e.subtype <= 0xFF and 0 <= e.subtype2 <= 0xFF):
            return "%s: subtype and subtype 2 are one byte each" % who
    return None


def write_objects(entries):
    """The inverse of read_objects: entries -> the bytes of an Objects.bin that your object editor opens (and that it would write itself).

    Like the editor's Save button: the objects are sorted by x (objects with the same x keep the order of their `index`, the order of the file they
    were read from; objects placed in the debug mode come last of their x), and the end entry (x = $FFFF) goes after the last one.
    Reading a file and writing it again gives the same bytes when the file was sorted by x and had the end entry.
    Raises ValueError when something does not fit the format (see why_entries_unwritable)."""
    entries = list(entries)
    why = why_entries_unwritable(entries)
    if why:
        raise ValueError(why)
    out = bytearray()
    for e in sorted(entries, key=lambda e: (e.x, e.index)):
        out += struct.pack(">HHHBB", e.x, (0x8000 if e.flip_x else 0) | e.y, e.id * OBJECT_ID_SCALE, e.subtype, e.subtype2)
    out += OBJECT_END_ENTRY
    return bytes(out)


RING_MAX_X = 0x7FFF              # an x of $8000 or more ends the list ($FFFF is the terminator the asm writes)
RING_MAX_Y = 0x7FFF              # (positions are 16 bit; the level editor keeps rings below 32768 like everything else)


def read_rings(raw):
    """Rings.bin: a list of (x, y) word pairs.  The first pair is a dummy (0, 0), the list ends with (-1, -1), and the pairs
    are sorted by x (the ring manager walks the list as the camera moves).  Returns [(x, y), ...] without the dummy and the
    terminator.  There is no limit on how many rings a file holds."""
    rings = []
    for off in range(4, len(raw) - 3, 4):
        x, y = struct.unpack(">HH", raw[off: off + 4])
        if x > RING_MAX_X:                       # the (-1, -1) terminator
            break
        rings.append((x, y))
    return rings


def write_rings(rings):
    """The inverse of read_rings: sorted by x (rings with the same x keep their order), dummy first, terminator last - the same
    bytes as the original file when nothing was changed."""
    for x, y in rings:
        if not (0 <= x <= RING_MAX_X and 0 <= y <= RING_MAX_Y):
            raise ValueError("a ring at (%d, %d) is out of range - x and y have to be 0 - %d" % (x, y, RING_MAX_X))
    out = bytearray(struct.pack(">HH", 0, 0))
    for x, y in sorted(rings, key=lambda r: r[0]):
        out += struct.pack(">HH", x, y)
    out += struct.pack(">HH", 0xFFFF, 0xFFFF)
    return bytes(out)


def why_rings_unusable(raw):
    """Why this Rings.bin cannot be used (None = fine): the ring manager needs the dummy first, the terminator last and the pairs
    sorted by x."""
    if len(raw) < 8 or len(raw) % 4:
        return "the file has %d bytes - rings are 4 bytes each, plus the dummy at the start and the end marker" % len(raw)
    pairs = [struct.unpack(">HH", raw[off: off + 4]) for off in range(0, len(raw), 4)]
    if pairs[-1][0] <= RING_MAX_X:
        return "the list does not end with the (-1, -1) marker"
    xs = [x for x, _y in pairs[1:-1]]
    if any(x > RING_MAX_X for x in xs):
        return "an x position of $8000 or more (that is the end marker) is in the middle of the list"
    if xs != sorted(xs):
        return "the rings are not sorted by x"
    return None


class ObjectEntry:
    """One line of the object list (Objects.bin).

    What the file stores (see the table above `OBJECT_ID_SCALE`), as plain numbers:

        x, y        the position (y up to $3FFF: 14 bits, like the editor)
        id          the object number (the file holds it times 4)
        subtype     the byte the objects read as `self.subtype`
        subtype2    the byte after it, exactly as in the file - bit 7 of it is the "flipped upside down" flag
        flip_x      True = mirrored left/right (bit 15 of the y word in the file)

    `render_flags` is the pair of flip flags the way objects use them (bit 0 = mirrored, bit 1 = flipped): the same two bits as above,
    so setting one changes the other and the file.

    While the game runs the entry also remembers whether its object is alive right now (`loaded`): the object manager
    (game/objmanager.py) creates the object when Sonic gets close and the object writes its position back into the entry when it goes
    off screen, so it comes back where it left."""

    def __init__(self, x, y, oid, subtype=0, subtype2=0, render_flags=None):
        self.x = x
        self.y = y
        self.id = oid
        self.subtype = subtype
        self.subtype2 = subtype2
        self.flip_x = False
        if render_flags is not None:          # (given: it decides both flips, bit 7 of subtype2 included; left out: subtype2 decides the second one)
            self.render_flags = render_flags
        self.loaded = False               # True while an object created from this entry is alive (or was destroyed)
        self.index = 0                    # position in the file

    @property
    def render_flags(self):
        """bit 0 = mirrored, bit 1 = flipped (what GetFlipFlags in the asm builds: bit 15 of the y word and bit 7 of subtype 2)."""
        return (1 if self.flip_x else 0) | ((self.subtype2 >> 6) & 2)

    @render_flags.setter
    def render_flags(self, value):
        self.flip_x = bool(value & 1)
        self.subtype2 = (self.subtype2 & 0x7F) | (0x80 if value & 2 else 0)

    def __repr__(self):
        return "Obj(id=%02X sub=%02X/%02X x=%04X y=%04X flip=%d)" % (self.id, self.subtype, self.subtype2, self.x, self.y, self.render_flags)


# ------------------------------------------------------------------------------------------
# the whole level
# ------------------------------------------------------------------------------------------
class Level:
    """Everything needed to draw and (later) collide with one act.

    `spec` is a dict like the sections of S3KLVL.ini, see levels.py.
    `data_root` is the folder the file names in `spec` are relative to.
    `custom_root` (optional) is data_custom/: the level editor (tools/level_editor.py) saves your edited copies there, under the
    same names as in data/.  A file that exists there is used INSTEAD of the one in data/.  The edited files have to fit together
    (check_level_data): if they do not, none of them is used, the game starts with the original files and the reason is added to
    `problems` (main.py prints it).
    `key` (optional) is the name of the level in levels.LEVELS ("avz1"): the settings of the extra layers in data_custom/layers.json
    are kept per level name.

    Every file can be an ordinary one (what SonLVL and the ROM project use) or a "wide" one, the same name + ".wide" (engine/wide.py,
    no limits).  The order is: data_custom/ wide, data_custom/ ordinary, data/ wide, data/ ordinary."""

    def __init__(self, data_root, spec, custom_root=None, key=None):
        self.data_root = data_root
        self.spec = spec
        self.key = key
        self.name = spec["name"]
        self.zone = spec.get("zone", 0)         # Current_Zone: the place of the zone in levels.ZONES (zones.build_levels writes it into every entry)
        self.act = spec.get("act", 1)           # Current_Act: 1, 2 ...
        self.start = spec.get("start", (0, 0))
        self.level_size = spec.get("level_size", (0, 0x6000, 0, 0x1200))
        self.custom_root = custom_root
        Level._made += 1
        self.uid = Level._made                  # one number per level that was built: a copy of it (World.clone) keeps it, a new one has a new number
        self.section = spec.get("section", 0)   # CurrentIndoorSection: 0 = the act itself, 2 = the cave of Arid Valley act 1 (levels.py: sections=)
        self.theme = spec.get("theme", "day")   # the colours the sprites are drawn in: "day", or "cave" (the cave's palette; engine/sprites.py)
        self.player_max_y = spec.get("player_max_y")    # PlayerMaxYBounds: Sonic dies below this line (None: the bottom of the camera's range)
        # A level that loops vertically (levels.py wrap_height=$800: Arid Valley act 2).  The asm's three numbers, all made from the height:
        #   Screen_Y_wrap_value    height - 1          ($7FF; -1 = $FFFF when the level does not loop: `and` with it changes nothing)
        #   Layout_row_index_mask  rows - 1            (15 rows: the asm keeps it times 4, $3C); the chunk row of a position is  (y >> 7) & this
        #   Camera_Y_pos_mask      the wrap value without its low 4 bits ($7F0): which block row the tile drawing starts at
        self.wrap_height = spec.get("wrap_height")      # None: the level does not loop
        self.y_wrap = (self.wrap_height - 1) if self.wrap_height else 0xFFFF
        self.row_mask = ((self.wrap_height >> 7) - 1) if self.wrap_height else None
        self.tunnel_start = spec.get("tunnel_start")    # (x, y): Sonic is the tunnel Sonic here (game/sonic_tunnel.py); None: the ordinary Sonic
        self.problems = []                      # edited files that could not be used, and why
        self.custom_used = []                   # the files of data_custom/ that are in use

        def load(key):
            return open(os.path.join(data_root, spec[key]), "rb").read()

        # the files the level editor can change: the edited copy (data_custom/) wins - when the set of files fits together
        originals = {}
        for name in EDITABLE_KEYS:
            if spec.get(name):
                found = find_file(data_root, spec[name])
                if found is None:
                    raise FileNotFoundError(os.path.join(data_root, spec[name]))
                originals[name] = found
        mine = {}
        if custom_root:
            for name in originals:
                found = find_file(custom_root, spec[name])
                if found is not None:
                    mine[name] = found
        files = None
        if mine:
            names = ", ".join(spec[n] + (wide.WIDE_SUFFIX if mine[n][1] else "") for n in sorted(mine))
            try:
                files = {name: decode_file(name, *found) for name, found in dict(originals, **mine).items()}
                why = self._why_unusable(files, dict(originals, **mine), spec)
            except Exception as exc:            # a file that cannot even be read
                why = "a file could not be read (%s: %s)" % (type(exc).__name__, exc)
            if why is None:
                self.custom_used = ["data_custom/" + spec[n] + (wide.WIDE_SUFFIX if mine[n][1] else "") for n in sorted(mine)]
            else:
                self.problems.append("data_custom/ was not used (%s): %s - the original files are used instead" % (names, why))
                files = None
        if files is None:
            files = {name: decode_file(name, *found) for name, found in originals.items()}

        self.tiles = files["tiles"]
        # tiles whose picture changes while the level runs (the sand); `tiles` above holds their placeholder art
        self.tile_scripts = read_tile_scripts(
            spec.get("animated_tiles", ()), lambda name: open(os.path.join(data_root, name), "rb").read())
        self.blocks = files["blocks"]
        self.chunks = files["chunks"]
        layout = files["layout"]
        self.fg, self.bg = layout["fg"], layout["bg"]
        self.fgf, self.bgb = layout["fgf"], layout["bgb"]       # the extra layers (engine/layers.py); None = this level has none
        self._cover_missing_chunks()
        self.palette = files["palette"]
        night = files.get("night_palette")
        # the night palette replaces the first lines of the day palette (like LoadPalletequick over the first 64 colours); lines it does
        # not have keep their day colours
        self.night_palette = (night + self.palette[len(night):]) if night is not None else None
        self.objects_raw = load("objects")
        self.objects = self._read_objects()
        self.rings_raw = self._load_rings(load("rings"), custom_root)

        # collision data - used from stage 2 on (physics)
        self.col_index = files["colind"]       # 2 per block: primary, secondary (bytes of the file, or a list of numbers)
        self.col_heights = files["colarr1"]    # 16 signed bytes per shape (256 shapes in the ordinary file, any number in a wide one)
        self.col_widths = files["colarr2"]     # the same shapes turned 90 degrees
        self.angles = files["angles"]          # one angle byte per shape
        # FGF / BGB: which of them are switched on, how they scroll ...
        self.layer_settings, layer_problems = layers.load_settings(spec, key, custom_root)
        self.problems += layer_problems

    def _cover_missing_chunks(self):
        """A layout cell may name a chunk the chunk file does not have (Arid Valley act 2's layout does: it uses numbers up to 303, its
        Chunks.unc holds 250).  The console would read whatever happens to lie behind the chunk data; SonLVL shows nothing there.  This
        port treats such a number as chunk 0, the empty chunk, so the level draws and collides instead of stopping with an error - and
        says so (a layout like this is most likely a leftover that was never noticed)."""
        chunks = self.chunks
        if not isinstance(chunks, list) or not chunks:
            return
        used = set()
        for grid in (self.fg, self.bg):
            for row in grid:
                used.update(row)
        beyond = sorted(n for n in used if n >= len(chunks))
        if not beyond:
            return
        cells = sum(1 for grid in (self.fg, self.bg) for row in grid for n in row if n >= len(chunks))
        self.chunks = chunks + [chunks[0]] * (beyond[-1] + 1 - len(chunks))
        self.problems.append("%s uses %d chunk numbers (%d cells; the highest is %d) that %s does not have - it has %d chunks.  Those cells are drawn "
                             "as chunk 0 (empty)." % (self.spec.get("layout", "the layout"), len(beyond), cells, beyond[-1],
                                                      self.spec.get("chunks", "the chunk file"), len(chunks)))

    def _load_rings(self, original, custom_root):
        """Rings.bin: the edited copy (data_custom/, written by the level editor's Rings screen) when it is usable, else the original."""
        name = self.spec["rings"]
        if custom_root and os.path.isfile(os.path.join(custom_root, name)):
            with open(os.path.join(custom_root, name), "rb") as fh:
                mine = fh.read()
            why = why_rings_unusable(mine)
            if why is None:
                self.custom_used.append("data_custom/" + name)
                return mine
            self.problems.append("data_custom/%s was not used (%s) - the original is used instead" % (name, why))
        return original

    @staticmethod
    def _why_unusable(files, sources, spec):
        """Why this set of files (key -> decoded data; `sources` = key -> (bytes, is wide)) cannot be used, or None when it is fine."""
        def palette(name):                      # an ordinary palette is checked by its size, a wide one by its colours
            raw, is_wide = sources[name]
            return (spec[name], files[name] if is_wide else raw)
        palettes = [palette("palette")]
        if spec.get("night_palette"):
            palettes.append(palette("night_palette"))
        layout = files["layout"]
        problems = check_level_data(
            files["tiles"], files["blocks"], files["chunks"], layout["fg"], layout["bg"], files["colind"], palettes,
            (files["colarr1"], files["colarr2"], files["angles"]), layout["fgf"], layout["bgb"])
        return problems[0] if problems else None

    def __deepcopy__(self, memo):
        """World.clone(): tiles, blocks, chunks ... never change, so a copy shares them; only the object entries
        (which remember which objects are alive) are really copied."""
        import copy
        new = copy.copy(self)
        memo[id(self)] = new
        new.objects = copy.deepcopy(self.objects, memo)
        return new

    def _read_objects(self):
        try:
            return read_objects(self.objects_raw)
        except ValueError as exc:
            raise ValueError("%s: %s" % (self.spec["objects"], exc)) from None

    def reload_objects(self):
        """Forget which objects are alive / destroyed (the level restarts): read the entries again."""
        self.objects = self._read_objects()

    _made = 0                                   # how many Levels have been built (their `uid`)

    def for_section(self, number):
        """A new Level of section `number` of this act (levels.py: sections={2: ...}), or None when the act has no such section.  The files
        are read again (data_custom/ included), so this is the same as starting that section's level from the menu."""
        spec = (self.spec.get("sections") or {}).get(number)
        if spec is None:
            return None
        from engine.zones import section_key
        key = section_key(spec["zone_key"], spec["act"], number) if "zone_key" in spec else None
        return Level(self.data_root, spec, custom_root=self.custom_root, key=key)

    # ---- sizes ---------------------------------------------------------------------------
    @property
    def width(self):
        """Foreground width in pixels."""
        return len(self.fg[0]) * 128

    @property
    def height(self):
        """Foreground height in pixels."""
        return len(self.fg) * 128

    # ---- lookups: the same chain of steps as the asm ------------------------------------
    def chunk_at(self, px, py):
        """Chunk number at a pixel position of the foreground (Get_LevelChunkColumn)."""
        cx, cy = px >> 7, py >> 7
        if self.row_mask is not None:                  # a level that loops: the row number wraps (Find_Tile_FG: `and.w Layout_row_index_mask,d0`)
            cy &= self.row_mask
        if 0 <= cy < len(self.fg) and 0 <= cx < len(self.fg[cy]):
            return self.fg[cy][cx]
        return 0

    def block_word_at(self, px, py):
        """The block word (see read_chunks) for the 16x16 block at a pixel position."""
        chunk = self.chunks[self.chunk_at(px, py)]
        return chunk[((py >> 4) & 7) * 8 + ((px >> 4) & 7)]

    def block_tiles(self, block_word):
        """The four tile words of a block word, with the block's own flips already applied.

        Returns (top-left, top-right, bottom-left, bottom-right).  This is what the
        `eori #$10001000` / `swap` / `exg` instructions in Setup_TileColumnDraw do."""
        tl, tr, bl, br = self.blocks[(block_word & 0x3FF) | ((block_word >> 16) << 10)]      # (wide.block_number)
        if block_word & 0x400:                 # flip horizontally
            tl, tr, bl, br = tr ^ 0x800, tl ^ 0x800, br ^ 0x800, bl ^ 0x800
        if block_word & 0x800:                 # flip vertically
            tl, tr, bl, br = bl ^ 0x1000, br ^ 0x1000, tl ^ 0x1000, tr ^ 0x1000
        return tl, tr, bl, br

    def tile_words_of_chunk(self, chunk_id):
        """The 16 x 16 tile words of one chunk (row by row) - handy for building its picture."""
        chunk = self.chunks[chunk_id]
        grid = [0] * 256
        for by in range(8):
            for bx in range(8):
                tl, tr, bl, br = self.block_tiles(chunk[by * 8 + bx])
                i = (by * 2) * 16 + bx * 2
                grid[i], grid[i + 1] = tl, tr
                grid[i + 16], grid[i + 17] = bl, br
        return grid


def tile_pixels(tile, word):
    """Palette indices (0 = transparent, else line*16+colour) for one tile word, as a list of 64 numbers.

    Applies the tile word's own horizontal/vertical flip and palette line.  (A list, not bytes: a "wide" level can use
    any palette line, and line 40 is already index 640 - more than one byte can hold.)"""
    px = tile
    if word & 0x800:                           # flip horizontally
        px = b"".join(px[r * 8: r * 8 + 8][::-1] for r in range(8))
    if word & 0x1000:                          # flip vertically
        px = b"".join(px[r * 8: r * 8 + 8] for r in range(7, -1, -1))
    line = (((word >> 13) & 3) | ((word >> 36) << 2)) * 16                # (wide.tile_line)
    return [(line + p) if p else 0 for p in px]
