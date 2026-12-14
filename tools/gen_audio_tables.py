"""Writes audio/tables.py: the small constant tables of the SMPS sound driver.

    python3 tools/gen_audio_tables.py <project root containing SoundDriver/> [compiled ROM image]

Where the numbers come from (all in SoundDriver/s1.sounddriver.asm):

    PSG_ENVELOPES    PSG_Index: the 16 volume envelopes the PSG tracks can use
    PRIORITIES       SoundPriorities: which sound may interrupt which
    SPEEDUP_TEMPOS   SpeedUpIndex: the tempos songs get when "speed up" is asked
    FM_FREQUENCIES   FMFrequencies: the YM2612 frequency word of every note
    PSG_FREQUENCIES  PSGFrequencies: the SN76489 divider of every note

The two frequency tables are only 96 and 70 entries long in the source, but the driver masks the note number with $7F
and so can read up to 128 entries: a song that is transposed too far reads whatever bytes come after the table in the
driver (its own code).  If you give the path of the compiled ROM image this script reads those bytes from it so the
PC version "plays the same wrong notes"; without a ROM the missing entries are 0 (= a rest on the FM side, silence on the
PSG side).  audio/tables.py is generated once and committed: you do not need to run this again.
"""
import os
import re
import sys


def find_ci(root, *parts):
    path = root
    for part in parts:
        for name in os.listdir(path):
            if name.lower() == part.lower():
                path = os.path.join(path, name)
                break
        else:
            raise FileNotFoundError(os.path.join(path, part))
    return path


def parse_number(text):
    text = text.strip()
    if text.startswith("$"):
        return int(text[1:], 16)
    if text.startswith("-"):
        return -parse_number(text[1:])
    return int(text, 10)


def dc_values(lines):
    """The numbers of the dc.b / dc.w lines (comments are cut off)."""
    out = []
    for line in lines:
        line = line.split(";")[0].strip()
        m = re.match(r"dc\.[bw]\s+(.*)", line, re.I)
        if not m:
            continue
        for item in m.group(1).split(","):
            item = item.strip()
            if item:
                out.append(parse_number(item))
    return out


def block_after(lines, label, stop):
    """The lines after `label:` up to the first line that starts with one of the `stop` labels."""
    start = None
    for i, line in enumerate(lines):
        if re.match(r"\s*%s\s*:" % re.escape(label), line):
            start = i + 1
            break
    if start is None:
        raise ValueError("label %s not found" % label)
    end = len(lines)
    for i in range(start, len(lines)):
        if re.match(r"\s*(%s)\s*:" % "|".join(map(re.escape, stop)), lines[i]):
            end = i
            break
    return lines[start:end]


def main():
    root = sys.argv[1]
    rom_path = sys.argv[2] if len(sys.argv) > 2 else None
    src = open(find_ci(root, "SoundDriver", "s1.sounddriver.asm"), encoding="latin-1").read().splitlines()

    # --- PSG envelopes
    names = ["S1PSG_1", "S1PSG_2", "S1PSG_3", "S1PSG_4", "S1PSG_5", "S1PSG_6", "S1PSG_7", "S1PSG_8", "S1PSG_9",
             "S2PSG_A", "S2PSG_B", "S2PSG_C", "S2PSG_D", "SECPSG_1", "SECPSG_2", "SECPSG_3"]
    envelopes = []
    for i, name in enumerate(names):
        stop = [names[i + 1]] if i + 1 < len(names) else ["SpeedUpIndex", "; S1 uses"]
        values = dc_values(block_after(src, name, stop + ["SpeedUpIndex"]))
        assert values[-1] == 0x80, name
        envelopes.append(values)

    # --- priorities
    prio = dc_values(block_after(src, "SoundPriorities", ["UpdateMusic"]))

    # --- speed-up tempos
    speed = dc_values(block_after(src, "SpeedUpIndex", ["MusicIndex"]))

    # --- note tables from the source text
    fm = dc_values(block_after(src, "FMFrequencies", ["PSGUpdateTrack"]))
    psg_lines = [l for l in block_after(src, "PSGFrequencies", ["CoordFlag"]) if not l.lstrip().startswith(";")]
    psg = dc_values(psg_lines)
    assert len(fm) == 96, len(fm)
    assert len(psg) == 70, len(psg)

    fm_full = list(fm) + [0] * (128 - len(fm))
    psg_full = list(psg) + [0] * (128 - len(psg))
    source_note = "the entries after the source table are 0 (no ROM image was given)"
    if rom_path:
        rom = open(rom_path, "rb").read()
        pat = b"".join(w.to_bytes(2, "big") for w in fm[:12])
        i = rom.find(pat)
        assert i >= 0 and rom.count(pat) == 1, "FMFrequencies not found (exactly once) in the ROM"
        words = [int.from_bytes(rom[i + 2 * k:i + 2 * k + 2], "big") for k in range(128)]
        assert words[:96] == fm, "the ROM and the source disagree about FMFrequencies"
        fm_full = words
        pat = b"".join(w.to_bytes(2, "big") for w in psg[:12])
        j = rom.find(pat)
        assert j >= 0 and rom.count(pat) == 1, "PSGFrequencies not found (exactly once) in the ROM"
        words = [int.from_bytes(rom[j + 2 * k:j + 2 * k + 2], "big") for k in range(128)]
        assert words[:70] == psg, "the ROM and the source disagree about PSGFrequencies"
        psg_full = words
        source_note = "the entries after the source table are the bytes that follow it in the compiled ROM"

    out = []
    w = out.append
    w('"""The constant tables of the SMPS sound driver (generated by tools/gen_audio_tables.py - do not edit by hand).\n')
    w("Source: SoundDriver/s1.sounddriver.asm; %s.\n\"\"\"\n" % source_note)

    def table(name, values, per_line, width=2):
        w("%s = (" % name)
        for k in range(0, len(values), per_line):
            w("    " + ", ".join("0x%0*X" % (width, v) for v in values[k:k + per_line]) + ",")
        w(")\n")

    w("# PSG_Index: volume envelope of PSG tone 1..16 (each ends with 0x80 = hold the last value)")
    w("PSG_ENVELOPES = (")
    for name, values in zip(names, envelopes):
        w("    # %s" % name)
        w("    (" + ", ".join("0x%02X" % v for v in values) + "),")
    w(")\n")
    w("# SoundPriorities: index = sound id - 0x81")
    table("PRIORITIES", prio, 16)
    w("# SpeedUpIndex: index = song id - 0x81 (only the first %d songs have an entry)" % len(speed))
    table("SPEEDUP_TEMPOS", speed, 16)
    w("# FMFrequencies: index = (note byte - 0x80 + transpose) & 0x7F ; 96 entries in the source, 128 can be read")
    table("FM_FREQUENCIES", fm_full, 12, 4)
    w("# PSGFrequencies: index = (note byte - 0x81 + transpose) & 0x7F ; 70 entries in the source, 128 can be read")
    table("PSG_FREQUENCIES", psg_full, 12, 4)
    path = os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "audio", "tables.py")
    os.makedirs(os.path.dirname(path), exist_ok=True)
    with open(path, "w") as f:
        f.write("\n".join(out))
    print("wrote", path, "(%d envelopes, %d priorities, %d speed-up tempos)" % (len(envelopes), len(prio), len(speed)))


if __name__ == "__main__":
    main()
