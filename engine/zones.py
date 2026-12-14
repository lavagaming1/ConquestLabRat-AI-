"""The zone table: what levels.py's ZONES list means, and the flat dictionary the rest of the game reads (levels.LEVELS) that is made from it.

    ZONES = [
        dict(key="avz", name="Arid Valley Zone", acts=[ {... act 1 ...}, {... act 2 ...} ]),      # zone 0
        dict(key="xyz", name="Xyz Zone",         acts=[ {... act 1 ...} ]),                         # zone 1
    ]

The place of a zone in the list IS its zone number (the asm's Current_Zone; Arid Valley is 0), the place of an act in `acts` is its act number
(1, 2 ... - the asm counts acts from 0, a player counts from 1).  Every act is a dict like the sections of S3KLVL.ini: which files make the
level, where Sonic starts, which music plays, which scroll codes the background has (README.md: "Zones, acts and scroll codes").

`build_levels(ZONES)` makes one entry per act:  LEVELS["avz1"] = the dict of act 1 of zone "avz" - the zone key and the act number glued together.
Those are the names `python main.py --level avz1`, the level editor and data_custom/layers.json use.  Every entry also gets `zone`, `act`,
`zone_key` and `zone_name` (and a `name` of "<zone name> Act <n>" when the act has none), so a level knows where it stands in the table.

SECTIONS.  An act may have `sections={2: dict(...)}`: other parts of the same act that the game switches to while the zone and act stay what they are
(the asm's CurrentIndoorSection: Arid Valley act 1 has the outdoor part and section 2, the cave).  A section is the act with the lines of its dict put
over it (usually the layout, palette, objects, rings, start spot and music).  `build_levels` makes an entry of LEVELS for it as well (LEVELS["avz1s2"]:
zone key + act + "s" + section number) and puts the finished entries into the act's own entry as `entry["sections"]` - so a level can start its
sections without looking anything up.  Every section entry has `section` (its number) and the same `zone` and `act` as its act.

`zone_word(zone, act)` / `split_zone_word(word)` / `level_for_word(ZONES, word, section=0)` are (Current_zone).w: the zone in the high byte, the act (from 0) in the
low byte, the word the level select writes and the level loader reads (main.py, game/levelselect.py).

This file has no pygame in it.
"""
import re

# the keys an act has to have: Level (engine/level.py) reads these files whatever else is in the entry
REQUIRED_FILES = ("tiles", "blocks", "chunks", "layout", "palette", "objects", "rings", "colind", "colarr1", "colarr2", "angles")


def level_key(zone_key, act):
    """"avz", 1 -> "avz1"."""
    return "%s%d" % (zone_key, act)


def section_key(zone_key, act, section):
    """"avz", 1, 2 -> "avz1s2": the level of a section (section 0 is the act itself: "avz1")."""
    return level_key(zone_key, act) if not section else "%ss%d" % (level_key(zone_key, act), section)


def problems(zones):
    """What is wrong with a ZONES table, as a list of sentences (empty = fine).  Only the table itself is looked at: the files are looked for when
    a level starts and the scroll codes are checked then too (engine/background.py ScrollCodes)."""
    out = []
    if not isinstance(zones, (list, tuple)) or not zones:
        return ["ZONES has to be a list with at least one zone in it (zone 0 is the first one)"]
    seen_zone_keys, seen_levels = {}, {}
    for number, zone in enumerate(zones):
        where = "zone %d" % number
        if not isinstance(zone, dict):
            out.append("%s is not a dict(key=..., name=..., acts=[...])" % where)
            continue
        key, name, acts = zone.get("key"), zone.get("name"), zone.get("acts")
        if not isinstance(key, str) or not re.fullmatch(r"[A-Za-z0-9_]+", key):
            out.append("%s has no usable key (letters, digits and _ only, like \"avz\"): key=%r" % (where, key))
            continue
        where = "zone %d (%s)" % (number, key)
        if key in seen_zone_keys:
            out.append("%s has the same key as zone %d" % (where, seen_zone_keys[key]))
        seen_zone_keys.setdefault(key, number)
        if not isinstance(name, str) or not name:
            out.append("%s has no name=\"...\"" % where)
        if not isinstance(acts, (list, tuple)) or not acts:
            out.append("%s has no acts: acts=[ {...}, ... ] needs at least one act" % where)
            continue
        for act_number, act in enumerate(acts, 1):
            here = "%s act %d" % (where, act_number)
            if not isinstance(act, dict):
                out.append("%s is not a dict" % here)
                continue
            missing = [k for k in REQUIRED_FILES if not act.get(k)]
            if missing:
                out.append("%s has no %s" % (here, ", ".join("%s=" % k for k in missing)))
            wrap = act.get("wrap_height")
            if wrap is not None and (not isinstance(wrap, int) or isinstance(wrap, bool) or not 0x400 <= wrap <= 0x8000 or wrap & (wrap - 1)):
                out.append("%s: wrap_height= is how high the loop of a level that wraps vertically is, in pixels: a power of two from $400 to $8000 "
                           "($800 = 16 chunk rows is Arid Valley act 2's), not %r" % (here, wrap))
            tunnel = act.get("tunnel_start")
            if tunnel is not None and not (isinstance(tunnel, (tuple, list)) and len(tunnel) == 2
                                           and all(isinstance(v, int) and not isinstance(v, bool) and 0 <= v <= 0xFFFF for v in tunnel)):
                out.append("%s: tunnel_start= is where the tunnel Sonic starts, (x, y) with two whole numbers from 0 to $FFFF, not %r" % (here, tunnel))
            made = level_key(key, act_number)
            if made in seen_levels:
                out.append("%s would be called %r, the name of %s as well" % (here, made, seen_levels[made]))
            seen_levels.setdefault(made, here)
            sections = act.get("sections")
            if sections is None:
                continue
            if not isinstance(sections, dict):
                out.append("%s: sections= has to be a dict like {2: dict(layout=...)}" % here)
                continue
            for number, section in sections.items():
                if not isinstance(number, int) or isinstance(number, bool) or not 1 <= number <= 0xFF:
                    out.append("%s: a section number has to be 1 - 255 (it is one byte), not %r" % (here, number))
                elif not isinstance(section, dict):
                    out.append("%s section %d is not a dict" % (here, number))
                elif "sections" in section:
                    out.append("%s section %d has sections= of its own - a section cannot have sections" % (here, number))
    return out


def build_levels(zones):
    """The dictionary LEVELS: {"avz1": entry, ...}, one entry per act, in the order of the table.  The entries are COPIES (two zones may be made from
    the same dict: dict(AVZ_ACT1, name=...) is the usual way to write a test zone)."""
    found = problems(zones)
    if found:
        raise ValueError("levels.py: " + ("\n  ".join(found) if len(found) == 1 else "%d problems in ZONES:\n  " % len(found) + "\n  ".join(found)))
    levels = {}
    for number, zone in enumerate(zones):
        for act_number, act in enumerate(zone["acts"], 1):
            entry = dict(act)
            entry.pop("sections", None)
            entry.setdefault("name", "%s Act %d" % (zone["name"], act_number))
            entry["zone"], entry["act"] = number, act_number
            entry["zone_key"], entry["zone_name"] = zone["key"], zone["name"]
            entry["section"] = 0
            levels[level_key(zone["key"], act_number)] = entry         # (the act first, then its sections: "avz1", "avz1s2", "scroll1" ...)
            made = {}
            for section_number, overrides in sorted((act.get("sections") or {}).items()):
                section = dict(entry)                       # the act, with the lines of the section put over it
                section["name"] = "%s - section %d" % (entry["name"], section_number)       # (unless the section has a name= of its own)
                section.update(overrides)
                section["section"] = section_number
                section["key_of_act"] = level_key(zone["key"], act_number)
                made[section_number] = section
                levels[section_key(zone["key"], act_number, section_number)] = section
            entry["sections"] = made
    return levels


def first_level(zones):
    """The level that starts when nothing else is asked for: act 1 of zone 0."""
    return level_key(zones[0]["key"], 1)


def zone_word(zone, act=1):
    """(Current_zone).w - the word the asm keeps its place in the game in: the zone number in the HIGH byte, the act in the LOW byte (the way
    Sonic 2's Current_ZoneAndAct and Sonic 3 & Knuckles' Current_zone_and_act are laid out).  The act inside the word counts from 0, like the asm's
    Current_Act; everywhere else in this port (the table, `--act`, level names) acts count from 1, so this takes the 1-based act:

        zone_word(0, 1) == $0000   (Arid Valley, act 1)          zone_word(2, 2) == $0201          zone_word(23, 1) == $1700

    The level select writes this word when you press Start (`Game.current_zone`).  If your hack lays its word out differently, these two
    functions (and `split_zone_word`) are the only place that knows."""
    if not isinstance(zone, int) or isinstance(zone, bool) or not 0 <= zone <= 0xFF:
        raise ValueError("a zone number has to be 0 - 255 (it is one byte of the word), not %r" % (zone,))
    if not isinstance(act, int) or isinstance(act, bool) or not 1 <= act <= 0x100:
        raise ValueError("an act has to be 1 - 256 (the word keeps act - 1 in one byte), not %r" % (act,))
    return (zone << 8) | (act - 1)


def split_zone_word(word):
    """$0201 -> (2, 2): the zone number and the act (counted from 1) of a (Current_zone).w."""
    word &= 0xFFFF
    return word >> 8, (word & 0xFF) + 1


def level_for_word(zones, word, section=0):
    """The name of the level a (Current_zone).w means ($0201 -> "acts2"), or None when the table has no such zone or act.
    `section` (the asm's CurrentIndoorSection, 0 = none) picks a section of that act: ($0000, 2) -> "avz1s2".  An act that has no such
    section gives None."""
    zone, act = split_zone_word(word)
    if zone >= len(zones) or act > len(zones[zone]["acts"]):
        return None
    if section and section not in (zones[zone]["acts"][act - 1].get("sections") or {}):
        return None
    return section_key(zones[zone]["key"], act, section)


def stages_of_zone(zone):
    """Every place of a zone the level select can start, in order: [(act, section)] - act 1, then its sections, then act 2 ...  Section 0 is the
    act itself.  ([(1, 0), (1, 2), (2, 0)] for a zone whose first act has a section 2.)"""
    out = []
    for act_number, act in enumerate(zone["acts"], 1):
        out.append((act_number, 0))
        out.extend((act_number, number) for number in sorted((act.get("sections") or {}).keys()))
    return out


def zone_number(text):
    """A zone number as a person writes it: "10" (decimal), "$0A" or "0x0A" (hex, like the asm).  None when it is none of them."""
    text = str(text).strip()
    try:
        if re.fullmatch(r"[0-9]+", text):
            return int(text)
        if re.fullmatch(r"\$[0-9A-Fa-f]+", text):
            return int(text[1:], 16)
        if re.fullmatch(r"0[xX][0-9A-Fa-f]+", text):
            return int(text[2:], 16)
    except ValueError:
        pass
    return None


def find_zone(zones, text):
    """The number of the zone that `text` means: its key ("avz") or its number ("0", "10", "$0A", "0x0A").  None when there is no such zone.
    (In a shell $0A is changed before the program sees it: write '$0A' with quotes, or 0x0A.)"""
    text = str(text).strip()
    for number, zone in enumerate(zones):
        if zone["key"] == text:
            return number
    number = zone_number(text)
    if number is not None and number < len(zones):
        return number
    return None


def describe(zones, levels=None):
    """The table as text lines (python main.py --list, and the messages that say what there is).  `levels` (LEVELS) adds the scroll codes."""
    lines = []
    for number, zone in enumerate(zones):
        count = len(zone["acts"])
        keys = ", ".join(level_key(zone["key"], i) for i in range(1, count + 1))
        extra = [section_key(zone["key"], i, n) for i, n in stages_of_zone(zone) if n]
        lines.append("  %2d  $%02X  %-9s %s  (%d act%s: %s%s)" % (number, number, zone["key"], zone["name"], count, "" if count == 1 else "s", keys,
                                                              "; sections: " + ", ".join(extra) if extra else ""))
        if levels:
            for act_number in range(1, count + 1):
                spec = levels[level_key(zone["key"], act_number)]
                names = spec.get("backgrounds") or [spec.get("background", "avz")]
                if len(names) > 1:
                    lines.append("       act %d scroll codes: %s" % (act_number, ", ".join("%d %s" % (i, n) for i, n in enumerate(names))))
    return lines
