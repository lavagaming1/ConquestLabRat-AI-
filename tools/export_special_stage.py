"""Exports the SPECIAL STAGE of your asm project into plain files in data/ss/ (stage 15).

    python tools/export_special_stage.py  <path to the Conquest folder>  [output folder, default data/ss]

The special stage of the hack is the Sonic 1 rotating maze with a slot machine in it (`SpecialStage:` in s2.asm).  Its data lives all over the project -
Enigma layouts, Kosinski and Nemesis art, a custom level for the machine and the sky behind it, sprite mappings in four asm files, an item table in s2.asm.
This tool reads them FROM THE ASM (so a stage you edit, a wall you recolour or a mapping you change is in the game the next time you run it) and writes:

    stage1.bin ... stage6.bin       the six mazes, 64 x 64 bytes each (Enigma decompressed; the order of S1SS_LayoutIndex)
    art_<label>.bin                 the tile art the stage loads (Kosinski / Nemesis decompressed, 4 bits a pixel, 32 bytes a tile)
    emeralds.bin, options.bin       the two uncompressed pictures (emeralds and the reels of the slot machine)
    palette.bin                     the four palette lines (Pal_EggmansConquest_Special)
    slots_layout.bin  slots_blocks.unc  slots_chunks.unc  slots_tiles.bin  slots_tiles_bg.bin     the "level" of the machine and the sky (SlotsLayout ...)
    special.json                    where each art file goes (the tile number), the item table, the sprite mappings, the start places, the wall colours

Everything it needs it finds by label in s2.asm (and says what it read).  If a label is missing it says which one.
"""
import json
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

import asmdata  # noqa: E402
import nemesis  # noqa: E402
from engine import enigma, kosinski  # noqa: E402

TILE_MASK = 0x7FF
DEFAULT_OUT = os.path.join(ROOT, "data", "ss")


class ExportError(Exception):
    pass


# ---------------------------------------------------------------------------------------------------------------------------------------
# finding things in the asm project
# ---------------------------------------------------------------------------------------------------------------------------------------
def find_file(root, rel):
    """The file `rel` ("art/stage_6.eni") inside `root`, found even when the letters' case differ (the asm is built on systems that do not mind)."""
    rel = rel.replace("\\", "/")
    path = root
    for part in rel.split("/"):
        if not part:
            continue
        if os.path.isdir(path) and part not in os.listdir(path):
            lower = {n.lower(): n for n in os.listdir(path)}
            part = lower.get(part.lower(), part)
        path = os.path.join(path, part)
    if not os.path.isfile(path):
        raise ExportError("the file %s named in the asm is not in %s" % (rel, root))
    return path


class Project:
    def __init__(self, root):
        self.root = root
        self.main = self.read("s2.asm")
        self.lines = self.main.splitlines()
        self.constants = {}
        for rel in ("_inc/s3.constants.asm", "s2.constants.asm", "s2.asm"):
            try:
                self.constants_from(self.read(rel))
            except ExportError:
                pass

    def read(self, rel):
        with open(find_file(self.root, rel), "r", encoding="latin-1") as fh:
            return fh.read()

    def read_bytes(self, rel):
        with open(find_file(self.root, rel), "rb") as fh:
            return fh.read()

    def constants_from(self, text):
        """`Name = expression` lines (some use other names: tried again until nothing new is found)."""
        pending = {}
        for raw in text.splitlines():
            m = re.match(r"([A-Za-z_][A-Za-z_0-9]*)\s*(?:=|equ)\s*(.+)$", asmdata.strip_comment(raw).strip(), re.I)
            if m:
                pending[m.group(1)] = m.group(2).strip()
        for _ in range(6):
            for name, expr in list(pending.items()):
                try:
                    self.constants[name] = asmdata.evaluate(expr, self.constants)
                    del pending[name]
                except asmdata.AsmDataError:
                    pass

    def value(self, expr):
        """An expression of the asm, with make_art_tile(tile, palette, priority) understood."""
        expr = expr.strip()
        m = re.match(r"make_art_tile\((.*)\)$", expr, re.I)
        if m:
            tile, pal, pri = asmdata.split_operands(m.group(1))
            return ((self.value(pri) & 1) << 15) | ((self.value(pal) & 3) << 13) | (self.value(tile) & TILE_MASK)
        m = re.match(r"tiles_to_bytes\((.*)\)$", expr, re.I)
        if m:
            return (self.value(m.group(1)) & 0x7FF) << 5
        return asmdata.evaluate(re.sub(r"make_art_tile\(([^()]*)\)", lambda mm: str(self.value(mm.group(0))), expr), self.constants)

    def line_of(self, label):
        """The index of the line of s2.asm that defines `label` (a name at the start of the line)."""
        pattern = re.compile(r"%s(?![A-Za-z_0-9.])" % re.escape(label))        # (a label may have the instruction right behind its ":")
        for i, line in enumerate(self.lines):
            if pattern.match(line):
                return i
        raise ExportError("the label %s is not in s2.asm" % label)

    def included_file(self, label):
        """The path of the file a label brings in:   `Label:  binclude "path"`  (the file may be on the line after the label)."""
        i = self.line_of(label)
        for line in self.lines[i:i + 4]:
            m = re.search(r"b?include\s+\"([^\"]+)\"", asmdata.strip_comment(line), re.I)
            if m:
                return m.group(1)
        raise ExportError("%s has no include / binclude line" % label)

    def dc_words(self, label, size="w"):
        """Every number of the dc.w (or dc.b / dc.l) lines that start at `label`, until the first line that is not data."""
        i = self.line_of(label)
        values, first = [], True
        for line in self.lines[i:]:
            text = asmdata.strip_comment(line).strip()
            if first:
                text = re.sub(r"^%s\s*:?" % re.escape(label), "", text).strip()
                first = False
            if not text:
                continue
            m = re.match(r"dc\.%s\s+(.*)$" % size, text, re.I)
            if not m:
                break
            for op in asmdata.split_operands(m.group(1)):
                values.append(self.value(op))
        if not values:
            raise ExportError("%s has no dc.%s lines" % (label, size))
        return values


# ---------------------------------------------------------------------------------------------------------------------------------------
# the parts
# ---------------------------------------------------------------------------------------------------------------------------------------
def export_layouts(p, out, said):
    """S1SS_LayoutIndex: dc.l S1SS_1,S1SS_2 ... : the label of every maze; each label `binclude`s an Enigma file."""
    index = []
    i = p.line_of("S1SS_LayoutIndex")
    for line in p.lines[i:i + 4]:
        index += re.findall(r"S1SS_\d", asmdata.strip_comment(line))
    if not index:
        raise ExportError("S1SS_LayoutIndex lists no mazes")
    names = []
    for n, label in enumerate(index, 1):
        rel = p.included_file(label)
        data = enigma.decompress_bytes(p.read_bytes(rel))
        if len(data) != 0x1000:
            raise ExportError("%s decompresses to %d bytes, not the 4096 of a 64 x 64 maze" % (rel, len(data)))
        name = "stage%d.bin" % n
        write(out, name, data)
        names.append(name)
        said.append("%-12s %-22s -> %s" % (label, rel, name))
    return names


def export_art(p, out, said):
    """The tile art the stage loads: its pattern load cue (s_stage1), the Kosinski blocks of LoadS1SS, the two uncompressed pictures."""
    art = []
    cue_start = p.line_of("s_stage1")
    cue_end = p.line_of("s_stage1_End")
    block = []
    for line in p.lines[cue_start:cue_end]:
        text = asmdata.strip_comment(line).strip()
        if text:
            block.append(text)
    joined = " ".join(block)
    for label, vram in re.findall(r"dc\.l\s+(\w+)\s+dc\.w\s+(\$?\w+)", joined, re.I):
        art.append(("nemesis", label, p.value(vram) // 32))
    for tile, label in re.findall(r"plreq\s+([^,\s]+)\s*,\s*(\w+)", joined, re.I):
        if "HUD" in tile or "HUD" in label:
            continue                                   # (the special stage draws no HUD: SS_loop never calls BuildHUD)
        art.append(("nemesis", label, p.value(tile)))
    # LoadS1SS: dc.w 0 / dc.l KosS1SS_Blocks / dc.l Chunk_Table / dc.w $142*$20 / dc.w ($187*$10)
    i = p.line_of("LoadS1SS")
    load = " ".join(asmdata.strip_comment(l).strip() for l in p.lines[i:i + 6])
    m = re.search(r"dc\.l\s+(KosS1SS_\w+)\s+dc\.l\s+\w+\s+dc\.w\s+([^\s]+)\s+dc\.w\s+\(?([^\s)]+)", load, re.I)
    if not m:
        raise ExportError("LoadS1SS does not look like  dc.l <Kosinski art> / dc.l Chunk_Table / dc.w <vram address> / dc.w <size>")
    art.append(("kosinski", m.group(1), p.value(m.group(2)) // 32))
    files = []
    for how, label, tile in art:
        rel = p.included_file(label)
        raw = p.read_bytes(rel)
        if how == "nemesis":
            data = nemesis.decompress(raw)[0]            # (the bytes, the tile count, the bits used)
        else:
            data, _ = kosinski.decompress(raw)
        name = "art_%s.bin" % label
        write(out, name, data)
        files.append({"file": name, "tile": tile, "label": label, "source": rel, "tiles": len(data) // 32})
        said.append("%-18s %-34s -> %-26s %3d tiles at tile $%X (%s)" % (label, rel, name, len(data) // 32, tile, how))
    # DMA'd by SpecialStage after the art above: the emeralds and the three reel pictures (Add_To_DMA_Queue with ArtTile_ArtUnc_Slot_...)
    emerald = p.read_bytes(p.included_file("KosS1SS_Emeralds"))
    write(out, "emeralds.bin", emerald)
    options = p.read_bytes(p.included_file("ArtUnc_SlotOptions"))
    write(out, "options.bin", options)
    said.append("KosS1SS_Emeralds  %-34s -> emeralds.bin (%d tiles, NOT compressed although the file ends in .kos) at tile $%X" % (
        p.included_file("KosS1SS_Emeralds"), len(emerald) // 32, p.constants["ArtTile_ArtUnc_Slot_Emerald"]))
    said.append("ArtUnc_SlotOptions %-34s -> options.bin (%d tiles: 8 reel pictures of 16 tiles) at tiles %s" % (
        p.included_file("ArtUnc_SlotOptions"), len(options) // 32,
        ", ".join("$%X" % p.constants["ArtTile_ArtUnc_Slot_Pic%d" % k] for k in (1, 2, 3))))
    return files, {"file": "emeralds.bin", "tile": p.constants["ArtTile_ArtUnc_Slot_Emerald"]}, {
        "file": "options.bin", "tiles": [p.constants["ArtTile_ArtUnc_Slot_Pic%d" % k] for k in (1, 2, 3)], "tiles_each": 16}


def export_slots_level(p, out, said):
    """SlotsLayout / SlotsBlocks / SlotsChunks / SlotsArt / SlotsArtBG: the machine and the sky are a small level of their own."""
    result = {}
    for key, label, kos in (("layout", "SlotsLayout", False), ("blocks", "SlotsBlocks", False), ("chunks", "SlotsChunks", False),
                            ("tiles", "SlotsArt", True), ("tiles_bg", "SlotsArtBG", True)):
        rel = p.included_file(label)
        raw = p.read_bytes(rel)
        if kos:
            data = kosinski.decompress_moduled(raw)
            name = "slots_%s.bin" % key
        else:
            data = raw
            name = "slots_%s.%s" % (key, "bin" if key == "layout" else "unc")
        write(out, name, data)
        result[key] = name
        said.append("%-12s %-52s -> %-18s %6d bytes%s" % (label, rel, name, len(data), " (KosinskiM decompressed)" if kos else ""))
    result["bg_tile"] = 0x500                            # move.w #tiles_to_bytes($500),d2 before Queue_Kos_Module of SlotsArtBG
    return result


def export_palette(p, out, said):
    rel = p.included_file("Pal_EggmansConquest_Special")
    data = p.read_bytes(rel)
    write(out, "palette.bin", data)
    said.append("%-28s %-40s -> palette.bin (%d colours)" % ("Pal_EggmansConquest_Special", rel, len(data) // 2))


def export_mappings(p, said):
    """The item table S1SS_MapIndex (one SpriteRequest line per cell value 1, 2, 3 ...) and the sprite mappings it points to."""
    start = p.line_of("S1SS_MapIndex")
    items, wanted = [], []
    for line in p.lines[start + 1:]:
        text = asmdata.strip_comment(line).strip()
        if not text:
            continue
        m = re.match(r"SpriteRequest\s+(.*)$", text, re.I)
        if not m:
            if items:
                break
            continue
        map_expr, art_expr = asmdata.split_operands(m.group(1))
        frame = 0
        mm = re.match(r"\(\(\s*(\$?[0-9A-Fa-f]+)\s*<<\s*\$18\s*\)\s*\|\s*(\w+)\s*\)$", map_expr.strip())
        if mm:
            frame, label = p.value(mm.group(1)), mm.group(2)
        else:
            label = map_expr.strip()
        items.append({"map": label, "frame": frame, "art": p.value(art_expr)})
        if label not in wanted:
            wanted.append(label)
    # which file brings each mapping in?  A label with its own include line, or a table inside one of the included files
    include_lines = {}
    for line in p.lines:
        m = re.match(r"([A-Za-z_]\w*)\s*:?\s*b?include\s+\"([^\"]+)\"", asmdata.strip_comment(line).strip(), re.I)
        if m:
            include_lines[m.group(1)] = m.group(2)
    # (a label on a line of its own followed by an include on the next line)
    for i, line in enumerate(p.lines[:-1]):
        m = re.match(r"([A-Za-z_]\w*)\s*:?\s*$", asmdata.strip_comment(line).strip())
        nxt = re.match(r"\s*b?include\s+\"([^\"]+)\"", asmdata.strip_comment(p.lines[i + 1]), re.I)
        if m and nxt:
            include_lines.setdefault(m.group(1), nxt.group(1))
    general = "mappings/misc/GeneralSonic1mappings.asm"
    cache = {}

    def assembled(rel):
        if rel not in cache:
            cache[rel] = asmdata.assemble(p.read(rel))
        return cache[rel]
    maps = {}
    for label in wanted:
        if label == "Map_Offscreen":
            maps[label] = [[]]                         # `Map_Offscreen: dc.w 0` - nothing to draw
            continue
        if label in include_lines:
            data, labels = assembled(include_lines[label])
            maps[label] = asmdata.s1_mapping(data, 0)
            said.append("mapping %-28s from %s" % (label, include_lines[label]))
            continue
        data, labels = assembled(general)
        if label in labels:
            maps[label] = asmdata.s1_mapping(data, labels[label])
            said.append("mapping %-28s from %s" % (label, general))
            continue
        raise ExportError("the mapping %s used by S1SS_MapIndex is not in %s or in an included file" % (label, general))
    for n, item in enumerate(items, 1):
        frames = maps[item["map"]]
        if item["frame"] >= len(frames):
            raise ExportError("item %d uses frame %d of %s, which has %d frames" % (n, item["frame"], item["map"], len(frames)))
    return items, maps


def export_slot_objects(p, said):
    """The slot machine's objects and tables: the sprite mappings of the cage, of the spikes and of the ring that flies into Sonic (all Sonic 3 style), and the
    tables of the reels (which pictures a reel shows, which results come up, what each pays)."""
    maps = {}
    for label in ("Map_SlotBonusCage", "Map_SlotSpike"):
        rel = p.included_file(label)
        data, _labels = asmdata.assemble(p.read(rel))
        maps[label] = asmdata.s3k_mapping(data, 0)
        said.append("mapping %-28s from %s" % (label, rel))
    start = p.line_of("Obj25_MapUnc_12382")
    stop = next(i for i in range(start + 1, len(p.lines)) if re.match(r"Ani_Ring\b", p.lines[i]))
    data, labels = asmdata.assemble("\n".join(p.lines[start:stop]))
    maps["Obj25_MapUnc_12382"] = asmdata.s3k_mapping(data, labels["Obj25_MapUnc_12382"])
    said.append("mapping %-28s from s2.asm" % "Obj25_MapUnc_12382")
    tables = {"pay": p.dc_words("word_4C8A4", "w"), "picks": p.dc_words("byte_4C8B4", "b"),
              "reel1": p.dc_words("byte_4C8CC", "b"), "reel2": p.dc_words("byte_4C8D4", "b"), "reel3": p.dc_words("byte_4C8DC", "b")}
    if len(tables["picks"]) % 3 or len(tables["reel1"]) != 8 or len(tables["reel2"]) != 8 or len(tables["reel3"]) != 8:
        raise ExportError("the slot machine's tables have the wrong size (picks %d, reels %d / %d / %d)" % (
            len(tables["picks"]), len(tables["reel1"]), len(tables["reel2"]), len(tables["reel3"])))
    said.append("slot machine tables: %d payouts, %d results, 3 reels of 8 pictures" % (len(tables["pay"]), len(tables["picks"]) // 3))
    return maps, tables


def export_tables(p, said):
    tables = {}
    words = p.dc_words("S1SS_StartLoc")
    tables["start_locations"] = [[words[i], words[i + 1]] for i in range(0, len(words), 2)]
    words = p.dc_words("SS_SlotMechine_Locs")
    tables["slot_machine_locations"] = [[words[i], words[i + 1]] for i in range(0, len(words), 2)]
    tables["wall_palette_rows"] = p.dc_words("SS_WaRiVramSet")
    said.append("tables: %d start places, %d slot machine places, %d wall palette words" % (
        len(tables["start_locations"]), len(tables["slot_machine_locations"]), len(tables["wall_palette_rows"])))
    return tables


def write(out, name, data):
    with open(os.path.join(out, name), "wb") as fh:
        fh.write(data)


def export(root, out=DEFAULT_OUT, say=print):
    """Reads the special stage out of the asm project `root` and writes it into `out` (made if needed).  Returns the dict that went into special.json."""
    p = Project(root)
    os.makedirs(out, exist_ok=True)
    said = []
    stages = export_layouts(p, out, said)
    art, emerald, options = export_art(p, out, said)
    slots_level = export_slots_level(p, out, said)
    export_palette(p, out, said)
    items, maps = export_mappings(p, said)
    slot_maps, slot_tables = export_slot_objects(p, said)
    maps.update(slot_maps)
    tables = export_tables(p, said)
    tables["slot_tables"] = slot_tables
    special = {"about": "made by tools/export_special_stage.py from s2.asm - do not edit by hand, run the tool again",
               "stages": stages, "art": art, "emeralds": emerald, "slot_pictures": options, "palette": "palette.bin",
               "slots_level": slots_level, "items": items, "maps": maps}
    special.update(tables)
    with open(os.path.join(out, "special.json"), "w", encoding="utf-8") as fh:
        json.dump(special, fh, indent=1, sort_keys=True)
    for line in said:
        say(line)
    say("%d items in the item table, %d mapping tables; written to %s" % (len(items), len(maps), out))
    return special


def main(argv):
    if not argv:
        sys.exit(__doc__)
    try:
        export(argv[0], argv[1] if len(argv) > 1 else DEFAULT_OUT)
    except (ExportError, asmdata.AsmDataError, OSError) as exc:
        sys.exit("export_special_stage: %s" % exc)


if __name__ == "__main__":
    main(sys.argv[1:])
