"""The "wide" level files: no more 2047 tiles, 1024 blocks, 2000 chunks, 4 palette lines, 32 layout rows or 256 collision shapes.

The Mega Drive (and SonLVL's files) store a level in words and bytes of a fixed size, so a tile number has 11 bits, a block number
10 bits, a palette line 2 bits and so on.  This PC game does not have to.  A level can still be loaded from the ordinary files - nothing
changes for them, they are read exactly as before - or from a *wide* file: the same file name with `.wide` added
(`avz/Tiles.bin.wide`).  The level editor (tools/level_editor.py) writes the ordinary file when everything still fits in it and a wide
file only when something does not (more than 2047 tiles, a palette colour the Mega Drive cannot show, a third layout layer ...).

The words
---------
The old word stays exactly where it was, in the LOW 16 bits.  What does not fit in it goes ABOVE bit 15, so a word that fits the old
format IS the old word, and the physics code (which looks at the solidity and flip bits) never notices the difference.

    tile word    bits 0-10   tile number, low part         bit 11  flip horizontally       bit 12  flip vertically
                 bits 13-14  palette line, low part        bit 15  priority
                 bits 16-35  tile number, high part (the number is  low + high * 2048)
                 bits 36-52  palette line, high part      (the line is  low + high * 4)

    block word   bits 0-9    block number, low part        bit 10  flip horizontally       bit 11  flip vertically
    (a chunk     bits 12-15  solidity of the two collision paths (as before)
     cell)       bits 16-31  block number, high part (the number is  low + high * 1024)

    layout cell  a whole number: the chunk number (no 16 bit limit)

The container (a `.wide` file)
------------------------------
    4 bytes  "WIDE"      2 bytes  version (1)      1 byte  what is inside (KINDS)      then the data, compressed with zlib.
    All numbers are big endian, like the files of the Mega Drive.  What the data holds:
        tiles      u32 count, then 64 bytes per tile (a colour number 0-15 for every pixel)
        blocks     u32 count, then 4 x u64 per block (the tile words)
        chunks     u32 count, then 64 x u32 per chunk (the block words)
        layout     u8 layers; for each: u8 name length, the name ("fg", "bg", "fgf", "bgb"), u32 width, u32 height, width x height x u32
        palette    u32 lines, then 16 x (r, g, b) bytes per line - any colour, not only the 512 the Mega Drive has
        colind     u32 count, then one u32 per entry (two per block: the collision shape of path 1 and path 2)
        heights    one signed byte per column of every shape (16 per shape)
        widths     the same, turned 90 degrees
        angles     one byte per shape
"""
import struct
import zlib

MAGIC = b"WIDE"
VERSION = 1
KINDS = {"tiles": 1, "blocks": 2, "chunks": 3, "layout": 4, "palette": 5, "colind": 6, "heights": 7, "widths": 8, "angles": 9}
LAYER_NAMES = ("fg", "bg", "fgf", "bgb")          # foreground, background, foreground-front, background-back
WIDE_SUFFIX = ".wide"

# the limits of the ordinary files (what the Mega Drive formats can hold) - a wide file is needed beyond them
CLASSIC_MAX_TILES = 2047                          # a tile number has 11 bits; KosinskiM stores the size in a word (65535 bytes)
CLASSIC_MAX_BLOCKS = 1024                         # a block number has 10 bits
CLASSIC_MAX_CHUNKS = 2000                         # chunkmax in S3KLVL.ini (SonLVL's own limit)
CLASSIC_MAX_LAYOUT_ROWS = 32                      # the layout file has room for 32 row offsets per layer
CLASSIC_SHAPES = 256                              # the collision index is one byte per path
CLASSIC_PALETTE_LINES = 4

# Sanity limits.  The formats have none that matters (a tile number is 31 bits ...), but a level with a million of anything is a
# mistake, and the game and the editor have to hold it all in memory.  (The Mega Drive: 2047 tiles, 1024 blocks, 2000 chunks ...)
SANITY_MAX_ITEMS = 1 << 20                        # tiles, blocks, chunks, collision shapes
SANITY_MAX_PALETTE_LINES = 4096
MAX_LAYER_AXIS = 1024                             # chunks per side of any layer: 131072 pixels
MAX_FG_AXIS = 256                                 # the foreground is the one the physics walks on: positions are 16 bit (32768 pixels)

MAX_TILE_NUMBER = (1 << 31) - 1                   # 11 + 20 bits
MAX_PALETTE_LINE = (1 << 19) - 1                  # 2 + 17 bits
MAX_BLOCK_NUMBER = (1 << 26) - 1                  # 10 + 16 bits
MAX_WORD = (1 << 53) - 1                          # the editor page holds the words in doubles, which are exact up to here


# ------------------------------------------------------------------------------------------
# the words
# ------------------------------------------------------------------------------------------
def tile_number(word):
    """The tile number of a tile word (a classic word: its low 11 bits)."""
    return (word & 0x7FF) | (((word >> 16) & 0xFFFFF) << 11)


def tile_line(word):
    """The palette line of a tile word (a classic word: 0-3)."""
    return ((word >> 13) & 3) | ((word >> 36) << 2)


def block_number(cell):
    """The block number of a chunk cell (a classic cell: its low 10 bits)."""
    return (cell & 0x3FF) | ((cell >> 16) << 10)


def make_tile_word(number, line=0, flip_x=0, flip_y=0, priority=0):
    return (((line >> 2) << 36) | ((number >> 11) << 16) | (priority << 15) | ((line & 3) << 13)
            | (flip_y << 12) | (flip_x << 11) | (number & 0x7FF))


def make_cell(block, flip_x=0, flip_y=0, solid=0):
    return ((block >> 10) << 16) | ((solid & 15) << 12) | (flip_y << 11) | (flip_x << 10) | (block & 0x3FF)


# ------------------------------------------------------------------------------------------
# the container
# ------------------------------------------------------------------------------------------
def is_wide_path(path):
    return path.endswith(WIDE_SUFFIX)


def pack(kind, payload):
    return MAGIC + struct.pack(">HB", VERSION, KINDS[kind]) + zlib.compress(payload, 6)


def unpack(raw, kind):
    """The data inside a wide file of this kind.  Raises ValueError (with a reason a person can read) for anything else."""
    if raw[:4] != MAGIC:
        raise ValueError("not a wide file (it does not start with WIDE)")
    if len(raw) < 7:
        raise ValueError("the wide file is cut short")
    version, found = struct.unpack(">HB", raw[4:7])
    if version != VERSION:
        raise ValueError("a wide file of version %d (this game reads version %d)" % (version, VERSION))
    if found != KINDS[kind]:
        names = {v: k for k, v in KINDS.items()}
        raise ValueError("this wide file holds %s, not %s" % (names.get(found, "something else"), kind))
    try:
        return zlib.decompress(raw[7:])
    except zlib.error as exc:
        raise ValueError("the wide file is damaged (%s)" % exc)


def _need(payload, size, what):
    if len(payload) != size:
        raise ValueError("the %s data has %d bytes, %d were expected - the file is damaged" % (what, len(payload), size))


# ------------------------------------------------------------------------------------------
# tiles, blocks, chunks
# ------------------------------------------------------------------------------------------
def write_tiles(tiles):
    for px in tiles:
        if len(px) != 64 or max(px) > 15:
            raise ValueError("a tile is 64 pixels with colour numbers 0-15")
    return pack("tiles", struct.pack(">I", len(tiles)) + b"".join(bytes(px) for px in tiles))


def read_tiles(raw):
    data = unpack(raw, "tiles")
    (count,) = struct.unpack(">I", data[:4])
    _need(data, 4 + count * 64, "tile")
    tiles = [data[4 + i * 64: 68 + i * 64] for i in range(count)]
    if any(max(t) > 15 for t in tiles):
        raise ValueError("a tile has a colour number above 15")
    return tiles


def write_blocks(blocks):
    flat = [w for b in blocks for w in b]
    if any(len(b) != 4 for b in blocks):
        raise ValueError("a block is 4 tile words")
    if flat and (min(flat) < 0 or max(flat) > MAX_WORD):
        raise ValueError("a tile word has to be between 0 and %d (the editor page cannot count higher)" % MAX_WORD)
    return pack("blocks", struct.pack(">I", len(blocks)) + struct.pack(">%dQ" % len(flat), *flat))


def read_blocks(raw):
    data = unpack(raw, "blocks")
    (count,) = struct.unpack(">I", data[:4])
    _need(data, 4 + count * 32, "block")
    flat = struct.unpack(">%dQ" % (count * 4), data[4:])
    return [tuple(flat[i * 4: i * 4 + 4]) for i in range(count)]


def write_chunks(chunks):
    flat = [w for c in chunks for w in c]
    if any(len(c) != 64 for c in chunks):
        raise ValueError("a chunk is 64 block words")
    if flat and (min(flat) < 0 or max(flat) > 0xFFFFFFFF):
        raise ValueError("a block word has to be between 0 and 4294967295")
    return pack("chunks", struct.pack(">I", len(chunks)) + struct.pack(">%dI" % len(flat), *flat))


def read_chunks(raw):
    data = unpack(raw, "chunks")
    (count,) = struct.unpack(">I", data[:4])
    _need(data, 4 + count * 256, "chunk")
    flat = struct.unpack(">%dI" % (count * 64), data[4:])
    return [tuple(flat[i * 64: i * 64 + 64]) for i in range(count)]


# ------------------------------------------------------------------------------------------
# the layout: any number of rows and columns, up to four layers
# ------------------------------------------------------------------------------------------
def write_layout(layers):
    """`layers` = {"fg": rows, "bg": rows, "fgf": rows, "bgb": rows} (the last two optional); rows = a list of equally long lists."""
    unknown = set(layers) - set(LAYER_NAMES)
    if unknown:
        raise ValueError("unknown layout layers: %s" % ", ".join(sorted(unknown)))
    out = bytearray()
    names = [n for n in LAYER_NAMES if layers.get(n) is not None]
    if "fg" not in names or "bg" not in names:
        raise ValueError("a layout needs a foreground and a background layer")
    out += struct.pack(">B", len(names))
    for name in names:
        rows = layers[name]
        if not rows or not rows[0] or any(len(r) != len(rows[0]) for r in rows):
            raise ValueError("the %s layer has to be at least 1 chunk big, and its rows equally long" % name)
        w, h = len(rows[0]), len(rows)
        flat = [c for r in rows for c in r]
        if min(flat) < 0 or max(flat) > 0xFFFFFFFF:
            raise ValueError("a chunk number in the %s layer does not fit in 32 bits" % name)
        out += struct.pack(">B", len(name)) + name.encode("ascii") + struct.pack(">II", w, h) + struct.pack(">%dI" % len(flat), *flat)
    return pack("layout", bytes(out))


def read_layout(raw):
    """-> {"fg": rows, "bg": rows, "fgf": rows or None, "bgb": rows or None}"""
    data = unpack(raw, "layout")
    layers = {name: None for name in LAYER_NAMES}
    (count,) = struct.unpack(">B", data[:1])
    at = 1
    for _ in range(count):
        (n,) = struct.unpack(">B", data[at: at + 1])
        name = data[at + 1: at + 1 + n].decode("ascii")
        at += 1 + n
        w, h = struct.unpack(">II", data[at: at + 8])
        at += 8
        if name not in layers:
            raise ValueError("a layout layer called %r is not known" % name)
        if w < 1 or h < 1 or at + w * h * 4 > len(data):
            raise ValueError("the %s layer is cut short or empty" % name)
        flat = struct.unpack(">%dI" % (w * h), data[at: at + w * h * 4])
        at += w * h * 4
        layers[name] = [list(flat[y * w: y * w + w]) for y in range(h)]
    if layers["fg"] is None or layers["bg"] is None:
        raise ValueError("the layout has no foreground or no background layer")
    return layers


# ------------------------------------------------------------------------------------------
# palette: any number of lines of 16 colours, any RGB colour
# ------------------------------------------------------------------------------------------
def write_palette(colours):
    """`colours` = a list of (r, g, b), 16 per palette line"""
    if not colours or len(colours) % 16:
        raise ValueError("a palette is whole lines of 16 colours")
    if any(not (0 <= c <= 255) for rgb in colours for c in rgb):
        raise ValueError("a colour channel is 0-255")
    return pack("palette", struct.pack(">I", len(colours) // 16) + b"".join(bytes(rgb) for rgb in colours))


def read_palette(raw):
    data = unpack(raw, "palette")
    (lines,) = struct.unpack(">I", data[:4])
    _need(data, 4 + lines * 48, "palette")
    return [(data[4 + i * 3], data[5 + i * 3], data[6 + i * 3]) for i in range(lines * 16)]


# ------------------------------------------------------------------------------------------
# collision: any number of shapes
# ------------------------------------------------------------------------------------------
def write_colind(entries):
    if entries and (min(entries) < 0 or max(entries) > 0xFFFFFFFF):
        raise ValueError("a collision shape number does not fit in 32 bits")
    return pack("colind", struct.pack(">I", len(entries)) + struct.pack(">%dI" % len(entries), *entries))


def read_colind(raw):
    data = unpack(raw, "colind")
    (count,) = struct.unpack(">I", data[:4])
    _need(data, 4 + count * 4, "collision index")
    return list(struct.unpack(">%dI" % count, data[4:]))


def write_bytes(kind, raw):
    """heights / widths / angles: plain bytes"""
    return pack(kind, bytes(raw))


def read_bytes(raw, kind):
    return unpack(raw, kind)


# ------------------------------------------------------------------------------------------
# does something still fit in the ordinary file?  (the level editor writes an ordinary file whenever it can, a .wide file when it must)
# Every function returns the REASONS why it does not fit: an empty list means "an ordinary file can hold it".
# ------------------------------------------------------------------------------------------
def genesis_exact(rgb):
    """Can the Mega Drive show this colour?  (3 bits per channel: 0, 36, 73, 109, 146, 182, 219, 255)"""
    return all(c in _GENESIS_LEVELS for c in rgb)


_GENESIS_LEVELS = frozenset((v * 510 + 7) // 14 for v in range(8))
_LEVEL_OF = {(v * 510 + 7) // 14: v for v in range(8)}


def genesis_word(rgb):
    """(r, g, b) of a colour that genesis_exact() accepts -> the $0BGR word"""
    r, g, b = (_LEVEL_OF[c] for c in rgb)
    return (b << 9) | (g << 5) | (r << 1)


def tiles_reasons(tiles):
    if len(tiles) > CLASSIC_MAX_TILES:
        return ["%d tiles (an ordinary Tiles.bin holds %d)" % (len(tiles), CLASSIC_MAX_TILES)]
    if len(tiles) * 32 == 0xA000:
        return ["exactly 1280 tiles (an ordinary Tiles.bin cannot store that number: the format reads that size as 1024 tiles)"]
    return []


def blocks_reasons(blocks):
    out = []
    if len(blocks) > CLASSIC_MAX_BLOCKS:
        out.append("%d blocks (an ordinary Blocks.unc holds %d)" % (len(blocks), CLASSIC_MAX_BLOCKS))
    if any(w > 0xFFFF for b in blocks for w in b):
        out.append("a block uses a tile above 2047 or a palette line above 3")
    return out


def chunks_reasons(chunks):
    out = []
    if len(chunks) > CLASSIC_MAX_CHUNKS:
        out.append("%d chunks (an ordinary Chunks.unc holds %d)" % (len(chunks), CLASSIC_MAX_CHUNKS))
    if any(w > 0xFFFF for c in chunks for w in c):
        out.append("a chunk uses a block above 1023")
    return out


def layout_reasons(layers):
    """`layers` as for write_layout."""
    out = []
    if layers.get("fgf") is not None or layers.get("bgb") is not None:
        out.append("the level has an FGF or BGB layer (an ordinary Layout.bin has only the foreground and the background)")
    for name in ("fg", "bg"):
        rows = layers[name]
        if len(rows) > CLASSIC_MAX_LAYOUT_ROWS:
            out.append("the %s layer has %d rows (an ordinary Layout.bin holds %d)" % ("foreground" if name == "fg" else "background", len(rows), CLASSIC_MAX_LAYOUT_ROWS))
        if len(rows[0]) > 0xFFFF or max(max(r) for r in rows) > 0xFFFF:
            out.append("the %s layer has a chunk number above 65535" % ("foreground" if name == "fg" else "background"))
    if not out:
        fgw, fgh, bgw, bgh = len(layers["fg"][0]), len(layers["fg"]), len(layers["bg"][0]), len(layers["bg"])
        end = 8 + CLASSIC_MAX_LAYOUT_ROWS * 4 + (fgw * fgh + bgw * bgh) * 2
        if end - bgw * 2 > 0xFFFF or 8 + CLASSIC_MAX_LAYOUT_ROWS * 4 + (fgh - 1) * fgw * 2 > 0xFFFF:
            out.append("the layout is too big for an ordinary Layout.bin (its row offsets are 16 bit: the file may not reach 64 KB)")
    return out


def palette_reasons(colours):
    out = []
    if len(colours) != CLASSIC_PALETTE_LINES * 16:
        out.append("%d palette lines (the Mega Drive has %d)" % (len(colours) // 16, CLASSIC_PALETTE_LINES))
    if not all(genesis_exact(c) for c in colours):
        out.append("colours the Mega Drive cannot show (it has 8 levels per colour channel)")
    return out


def colind_reasons(entries):
    if entries and max(entries) >= CLASSIC_SHAPES:
        return ["a block uses a collision shape above %d (an ordinary index has one byte per path)" % (CLASSIC_SHAPES - 1)]
    return []


def collision_reasons(heights, widths, angles):
    if len(angles) != CLASSIC_SHAPES or len(heights) != CLASSIC_SHAPES * 16 or len(widths) != CLASSIC_SHAPES * 16:
        return ["%d collision shapes (the ordinary collision files hold %d)" % (len(angles), CLASSIC_SHAPES)]
    return []
