"""Shared helpers for the art exporters: read the Genesis sprite formats, write PNG atlases.

You only need this when you re-export art from the asm project (see export_sonic.py).  The
game itself never reads the original asm files, only the PNG + JSON the exporters write.

What a "Genesis sprite" is, in short
------------------------------------
* art       raw 8x8 tiles, 4 bits per pixel, 32 bytes each (".bin" / Nemesis compressed).
* mapping   per frame, a list of "pieces".  A piece is a rectangle of 1x1 .. 4x4 tiles at an
            (x, y) offset from the object position.  6 bytes per piece:
                y (signed byte), size (byte: bits 2-3 width-1, bits 0-1 height-1),
                tile word (bits 0-10 tile number, 11 h-flip, 12 v-flip, 13-14 palette, 15 priority),
                x (signed word)
* DPLC      "dynamic pattern load cues": per frame, which tiles of the art file to copy into
            the VRAM slot before drawing.  The mapping's tile numbers count from the copied tiles.

Here all of that is flattened into ONE normal picture per frame (an RGBA PNG), packed into an
atlas, with an origin (the object position inside the picture).  After that the game does not
care about tiles, VRAM slots or the $FF frame limit any more.
"""
import json
import os
import re
import struct

from PIL import Image


# ------------------------------------------------------------------------------------------
# finding files (the asm project was made on Windows, so upper/lower case may not match)
# ------------------------------------------------------------------------------------------
def find_file(root, rel):
    """Case-insensitive path lookup: find_file(root, 'HPZ\\Foo\\bar.bin') -> real path or None."""
    cur = root
    for part in re.split(r"[\\/]+", rel.strip()):
        if not part or part == ".":
            continue
        try:
            names = os.listdir(cur)
        except OSError:
            return None
        hit = next((n for n in names if n.lower() == part.lower()), None)
        if hit is None:
            return None
        cur = os.path.join(cur, hit)
    return cur if os.path.exists(cur) else None


def scan_includes(asm_path):
    """label -> file path, for every `Label: include/binclude "file"` in an asm source.

    The label may be on the line before the directive (the asm does both)."""
    out = {}
    pending = None
    # (one line in ObjSonic's include list is missing its closing quote, so it is optional)
    pat_both = re.compile(r'^(\w+):?\s+(?:include|binclude)\s+"([^";]+?)\s*"?\s*(?:;.*)?$', re.I)
    pat_dir = re.compile(r'^\s+(?:include|binclude)\s+"([^";]+?)\s*"?\s*(?:;.*)?$', re.I)
    pat_label = re.compile(r'^(\w+):\s*(?:;.*)?$')
    for line in open(asm_path, encoding="latin-1"):
        line = line.rstrip("\n")
        m = pat_both.match(line)
        if m:
            out[m.group(1)] = m.group(2)
            pending = None
            continue
        m = pat_dir.match(line)
        if m and pending:
            out[pending] = m.group(1)
            pending = None
            continue
        m = pat_label.match(line)
        pending = m.group(1) if m else None
    return out


# ------------------------------------------------------------------------------------------
# a very small assembler for the dc.b / dc.w tables the mapping files are written as
# ------------------------------------------------------------------------------------------
def _num(tok):
    tok = tok.strip()
    if tok.startswith("$"):
        return int(tok[1:], 16)
    if tok.startswith("-$"):
        return -int(tok[2:], 16)
    return int(tok)


def assemble(path):
    """dc.b / dc.w lines (and `labelA-labelB` word offsets) -> bytes."""
    items, labels, off = [], {}, 0
    for line in open(path, "rb").read().decode("latin-1").splitlines():
        line = line.split(";")[0].rstrip()
        if not line.strip():
            continue
        if not line[0].isspace():
            m = re.match(r"^([A-Za-z_][\w.]*):?\s*(.*)$", line)
            labels[m.group(1)] = off
            line = m.group(2)
            if not line.strip():
                continue
        line = line.strip()
        low = line.lower()
        if low.startswith("dc.w"):
            vals = [v.strip() for v in line[4:].split(",") if v.strip()]
            items.append(("w", vals))
            off += 2 * len(vals)
        elif low.startswith("dc.b"):
            vals = [v.strip() for v in line[4:].split(",") if v.strip()]
            items.append(("b", vals))
            off += len(vals)
        elif low == "even" and off & 1:
            items.append(("b", ["0"]))
            off += 1
    out = bytearray()
    for kind, vals in items:
        for v in vals:
            if kind == "b":
                out.append(_num(v) & 0xFF)
            else:
                if "-" in v.lstrip("-") and not v.startswith("$") and not v[0].isdigit():
                    a, b = v.split("-")
                    # (a table whose base label sits just OUTSIDE the file, like Map_BubbleShield: it means offset 0)
                    n = labels[a.strip()] - labels.get(b.strip(), 0)
                else:
                    n = _num(v)
                out += struct.pack(">H", n & 0xFFFF)
    return bytes(out)


def load_blob(root, rel):
    """Read a file the asm includes: .asm tables are assembled, anything else is raw bytes."""
    path = find_file(root, rel)
    if path is None:
        raise FileNotFoundError(rel)
    if path.lower().endswith(".asm"):
        return assemble(path)
    return open(path, "rb").read()


# ------------------------------------------------------------------------------------------
# the Genesis sprite formats
# ------------------------------------------------------------------------------------------
def parse_mappings(blob):
    """Sonic 3&K format: offset table, then per frame: piece count word + 6-byte pieces.

    Returns a list of frames, each a list of (y, size, tile_word, x)."""
    nframes = struct.unpack(">H", blob[:2])[0] // 2
    frames = []
    for f in range(nframes):
        off = struct.unpack(">H", blob[f * 2:f * 2 + 2])[0]
        n = struct.unpack(">H", blob[off:off + 2])[0]
        pieces = []
        p = off + 2
        for _ in range(n):
            y, size, tilew, x = struct.unpack(">bBHh", blob[p:p + 6])
            pieces.append((y, size, tilew, x))
            p += 6
        frames.append(pieces)
    return frames


def dplc_bank(art, dplc, frame):
    """What the DPLC copies for one frame: the tile runs it asks for, one after the other."""
    off = struct.unpack(">H", dplc[frame * 2:frame * 2 + 2])[0]
    n = struct.unpack(">H", dplc[off:off + 2])[0]
    if n == 0xFFFF:
        return b""
    bank = bytearray()
    for i in range(n + 1):
        w = struct.unpack(">H", dplc[off + 2 + i * 2:off + 4 + i * 2])[0]
        start, count = w >> 4, (w & 0xF) + 1
        bank += art[start * 32:(start + count) * 32]
    return bytes(bank)


def dplc_bank_s2(art, dplc, frame):
    """The same for the Sonic 2 DPLC format the SHIELDS use (PLCLoad_Shields): a count word, then that many entries
    of  nnnn ssssssssssss  (n = number of tiles - 1, s = first tile).  Tiles land one after the other from tile 0."""
    off = struct.unpack(">H", dplc[frame * 2:frame * 2 + 2])[0]
    n = struct.unpack(">H", dplc[off:off + 2])[0]
    bank = bytearray()
    for i in range(n):
        w = struct.unpack(">H", dplc[off + 2 + i * 2:off + 4 + i * 2])[0]
        start, count = w & 0xFFF, (w >> 12) + 1
        bank += art[start * 32:(start + count) * 32]
    return bytes(bank)


def read_palette_lines(path):
    """Palette.bin -> 4 lines of 16 (r,g,b) colours (3 bits per channel scaled to 0-255)."""
    d = open(path, "rb").read()
    words = struct.unpack(">%dH" % (len(d) // 2), d)
    lines = []
    for ln in range(len(words) // 16):
        line = []
        for w in words[ln * 16:ln * 16 + 16]:
            r, g, b = (w >> 1) & 7, (w >> 5) & 7, (w >> 9) & 7
            line.append(((r * 510 + 7) // 14, (g * 510 + 7) // 14, (b * 510 + 7) // 14))
        lines.append(line)
    return lines


def tile_pixels(bank, idx):
    base = idx * 32
    px = []
    for i in range(32):
        byte = bank[base + i] if base + i < len(bank) else 0
        px.append(byte >> 4)
        px.append(byte & 15)
    return px


def render_frame(pieces, bank, palette, base_line=0):
    """One mapping frame -> (RGBA image, origin_x, origin_y) or None when it has no pieces.

    `bank` is the tile data the frame can see (a whole art file, or what the DPLC loaded).
    The first piece in the list is drawn on top, so they are painted in reverse order."""
    if not pieces:
        return None
    boxes = []
    for (y, size, tilew, x) in pieces:
        w, h = ((size >> 2) & 3) + 1, (size & 3) + 1
        boxes.append((x, y, x + w * 8, y + h * 8))
    minx = min(b[0] for b in boxes)
    miny = min(b[1] for b in boxes)
    maxx = max(b[2] for b in boxes)
    maxy = max(b[3] for b in boxes)
    img = Image.new("RGBA", (maxx - minx, maxy - miny), (0, 0, 0, 0))
    for (y, size, tilew, x) in reversed(pieces):
        w, h = ((size >> 2) & 3) + 1, (size & 3) + 1
        pal = palette[(((tilew >> 13) & 3) + base_line) & 3]
        tile0 = tilew & 0x7FF
        piece = Image.new("RGBA", (w * 8, h * 8), (0, 0, 0, 0))
        for c in range(w):
            for r in range(h):
                px = tile_pixels(bank, tile0 + c * h + r)
                for i, v in enumerate(px):
                    if v:
                        piece.putpixel((c * 8 + (i & 7), r * 8 + (i >> 3)), pal[v] + (255,))
        if tilew & 0x0800:
            piece = piece.transpose(Image.FLIP_LEFT_RIGHT)
        if tilew & 0x1000:
            piece = piece.transpose(Image.FLIP_TOP_BOTTOM)
        img.alpha_composite(piece, (x - minx, y - miny))
    return img, -minx, -miny


# ------------------------------------------------------------------------------------------
# writing the atlas
# ------------------------------------------------------------------------------------------
def pack_atlas(frames, width=1024, pad=1):
    """frames: {name: (image, ox, oy)} -> (atlas image, {name: {x,y,w,h,ox,oy}}).

    Simple shelf packing (tallest first).  The atlas grows downwards as needed - there is no
    limit on how many frames fit, unlike the console's frame-number byte."""
    order = sorted(frames, key=lambda n: (-frames[n][0].height, n))
    x = y = shelf_h = 0
    placed = {}
    for name in order:
        img = frames[name][0]
        if x + img.width + pad > width:
            x, y, shelf_h = 0, y + shelf_h + pad, 0
        placed[name] = (x, y)
        x += img.width + pad
        shelf_h = max(shelf_h, img.height)
    total_h = y + shelf_h + pad
    atlas = Image.new("RGBA", (width, max(total_h, 1)), (0, 0, 0, 0))
    meta = {}
    for name, (px, py) in placed.items():
        img, ox, oy = frames[name]
        atlas.alpha_composite(img, (px, py))
        meta[name] = {"x": px, "y": py, "w": img.width, "h": img.height, "ox": ox, "oy": oy}
    return atlas, {n: meta[n] for n in sorted(meta)}


def write_atlas(out_dir, base, frames, extra=None, night=None, cave=None):
    """Writes <base>.png and <base>.json (the frames table) into out_dir.

    `night` = the same frames painted with the night palette (PaletteNightBoss.bin).  When they really look different, they go
    into <base>.night.png - the same layout, so the one JSON describes both - and the JSON says so ("night_image").
    `cave` = the same with the cave's palette (PaletteNight.bin): <base>.cave.png, "cave_image"."""
    os.makedirs(out_dir, exist_ok=True)
    atlas, meta = pack_atlas(frames)
    atlas.save(os.path.join(out_dir, base + ".png"))
    doc = {"image": base + ".png", "frames": meta}
    night_path = os.path.join(out_dir, base + ".night.png")
    if night is not None:
        night_atlas, night_meta = pack_atlas(night)
        assert night_meta == meta, "the night frames have to have the same sizes as the day frames"
        if night_atlas.tobytes() != atlas.tobytes():
            night_atlas.save(night_path)
            doc["night_image"] = base + ".night.png"
    if "night_image" not in doc and os.path.exists(night_path):
        os.remove(night_path)                          # a stale one from an earlier export
    cave_path = os.path.join(out_dir, base + ".cave.png")
    if cave is not None:
        cave_atlas, cave_meta = pack_atlas(cave)
        assert cave_meta == meta, "the cave frames have to have the same sizes as the day frames"
        if cave_atlas.tobytes() != atlas.tobytes():
            cave_atlas.save(cave_path)
            doc["cave_image"] = base + ".cave.png"
    if "cave_image" not in doc and os.path.exists(cave_path):
        os.remove(cave_path)
    if extra:
        doc.update(extra)
    with open(os.path.join(out_dir, base + ".json"), "w") as fh:
        json.dump(doc, fh, indent=1)
    return atlas, meta
