"""Exports every Sonic frame from your asm project into ONE PNG atlas + a JSON frame table.

    python tools/export_sonic.py  <path to the Conquest folder>

Reads (all of it from the asm project, nothing is invented):
    _inc/MainCodes/ObjSonic.asm      the `UncFileAddresses` table: which art + mapping + DPLC
                                     set each of the ~75 "frame sources" uses
    s2.asm                           which file each label (ArtUnc_..., Map..., DPLC...) includes
    the art / mapping / DPLC files   (mappings/sprite/ECSonic.asm, HPZ/SonicNoDPLCFormattedSprite/..)
    level/Arid Valley Zone Act 1/Palette.bin   line 0 = Sonic's colours

Writes:
    assets/sonic/sonic.png           every frame as a normal RGBA picture
    assets/sonic/sonic.json          {"frames": {name: {x,y,w,h,ox,oy}}, "legacy": [...]}

Frame names are plain strings, so there is no $FF (or any other) limit on the number of frames.
`legacy` lists, for each entry of the asm table (the number the old animation scripts used),
which new frame names it became - handy when you compare with the asm.
Animations are NOT written here: they live in assets/sonic/anims.json, which you can edit by hand.
"""
import os
import re
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import sprite_tools as T  # noqa: E402

OUT = os.path.join(HERE, "..", "assets", "sonic")

# DPLC set number (low byte of an entry's flag word) -> label of the DPLC data
# (DPLCSetsAddresses in ObjSonic.asm)
DPLC_SETS = {4: "MapRUnc_Sonic", 8: "DPLCSet2SonicHpzAnimation", 0xC: "DPLCSonicAnimationTransition"}


def parse_table(asm_path):
    """UncFileAddresses -> list of dicts, one per 14-byte entry."""
    lines = open(asm_path, encoding="latin-1").read().splitlines()
    start = next(i for i, l in enumerate(lines) if l.startswith("UncFileAddresses") and ":" in l or l.strip() == "UncFileAddresses")
    entries, cur = [], []
    for l in lines[start + 1:]:
        if l.startswith("UncFileAddresses_End"):
            break
        s = l.split(";")[0].strip()
        if s.startswith("dc.w") or s.startswith("dc.l"):
            cur.append(s[5:].strip())
            if len(cur) == 5:
                entries.append({"flag": int(cur[0].replace("$", "0x"), 0) if cur[0] != "0000" else 0,
                                "art": cur[1], "map": cur[2]})
                cur = []
    return entries


def base_name(art):
    """ArtUnc_SonicWalkFrame3_45 -> walk45_3 ... (the names used in anims.json)"""
    s = art.replace("ArtUnc_", "")
    fixed = {"Sonic": "main", "SonicAnimationTransitions": "trans", "SonicHPZAnimationSet": "hpz",
             "SonicRollBlanked": "roll_blank", "SonicHurt": "hurt_1", "SonicHurt2": "hurt_2",
             "SonicDeath": "death_1", "SonicDeath2": "death_2"}
    if s in fixed:
        return fixed[s]
    rules = [
        (r"^SonicRollFrame(\d)$", "roll_%s"),
        (r"^SonicRunFrame(\d)$", "run_%s"),
        (r"^SonicRunDegree45Frame(\d)$", "run45_%s"),
        (r"^SonicRunDegree90Frame(\d)$", "run90_%s"),
        (r"^Sonic45CellingRunFrame(\d)$", "run45c_%s"),
        (r"^SonicPush(\d)$", "push_%s"),
        (r"^SonicWalkFrame(\d)$", "walk_%s"),
        (r"^SonicWalkFrame(\d)_45$", "walk45_%s"),
        (r"^SonicWalkFrame(\d)_90$", "walk90_%s"),
        (r"^SonicWalkFrame(\d)_45C$", "walk45c_%s"),
        (r"^SuperRunSonic(\d)$", "superrun_%s"),
        (r"^QuickDashFrame(\d)$", "peel_%s"),
    ]
    for pat, fmt in rules:
        m = re.match(pat, s)
        if m:
            return fmt % m.group(1)
    return re.sub(r"[^a-z0-9]+", "_", s.lower()).strip("_")


def main(root):
    asm = os.path.join(root, "_inc", "MainCodes", "ObjSonic.asm")
    includes = T.scan_includes(os.path.join(root, "s2.asm"))
    palette = T.read_palette_lines(T.find_file(root, "level/Arid Valley Zone Act 1/Palette.bin"))
    entries = parse_table(asm)
    print("entries in UncFileAddresses:", len(entries))

    frames = {}          # name -> (image, ox, oy)
    done = {}            # (art, map, dplc) -> [names]
    legacy = []
    problems = []
    for idx, e in enumerate(entries):
        dplc_label = DPLC_SETS.get(e["flag"] & 0xFF) if e["flag"] else None
        key = (e["art"], e["map"], dplc_label)
        if key not in done:
            art = T.load_blob(root, includes[e["art"]])
            maps = T.parse_mappings(T.load_blob(root, includes[e["map"]]))
            dplc = T.load_blob(root, includes[dplc_label]) if dplc_label else None
            base = base_name(e["art"])
            names = []
            for f, pieces in enumerate(maps):
                bank = T.dplc_bank(art, dplc, f) if dplc else art
                res = T.render_frame(pieces, bank, palette)
                name = base if len(maps) == 1 else "%s_%02X" % (base, f)
                if res is None:
                    problems.append("%s has no pieces" % name)
                    names.append(None)
                    continue
                frames[name] = res
                names.append(name)
            done[key] = names
        legacy.append({"entry": idx, "offset": "0x%04X" % (idx * 0xE), "art": e["art"],
                       "dplc_set": dplc_label, "frames": done[key]})

    atlas, meta = T.write_atlas(OUT, "sonic", frames, {"legacy": legacy})
    print("frames:", len(meta), " atlas:", atlas.size)
    for p in problems:
        print("note:", p)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    main(sys.argv[1])
