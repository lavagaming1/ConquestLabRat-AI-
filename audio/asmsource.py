"""Reads the songs, sound effects and drum samples straight from the asm project (the SoundDriver folder).

The Mega Drive game has its music as text: SoundDriver/music/*.asm and SoundDriver/sfx/*.asm are written with the smps2asm
macros (smpsHeaderFM, smpsSetvoice, smpsLoop ...) and `dc.b` lines of notes.  s1.sounddriver.asm says which file is which
song (the MusicIndex / SoundIndex tables and the `MusicAVZ: include "..."` lines), MegaPCM.asm and dac/* hold the drums.
This module reads exactly those files, the way the original build does, so the PC game plays what the asm says:
change a song in asm, start the game, hear the change.  Nothing has to be exported first.

    project = read_project("SoundDriver")          # the folder with s1.sounddriver.asm (or your asm project's folder)
    project.music["MusicAVZ"].data                 # the bytes of the song: what the 68000 driver reads
    project.music_slots                            # the song of sound id $81 + i  (the asm's MusicIndex)
    project.problems                               # [(label, "file:line: what is wrong")]: files that could not be read

`read_project(folder, strict=True)` stops at the first problem (the exporter wants that); the game's way (strict=False) leaves
the broken song out and lists it in `problems`, and audio/data.py takes the saved copy of that one song instead.
"""

import os
import re

from audio import smps_asm

Z80_CLOCK = 3579545
DRIVER_FILE = "s1.sounddriver.asm"


class ProjectError(Exception):
    """The folder cannot be used at all (there is no s1.sounddriver.asm, or a table in it cannot be read)."""


class Item:
    """One song or sound effect as the asm project has it."""
    __slots__ = ("label", "data", "source", "source_driver", "title", "pitch_word")

    def __init__(self, label, data, source, source_driver=None, title=None, pitch_word=None):
        self.label = label
        self.data = data                    # bytes (None when the project was read without assembling)
        self.source = source                # the path as the asm writes it: "SoundDriver/Music/Mus - AVZ.asm"
        self.source_driver = source_driver  # the number after smpsHeaderStartSong in the file (1 = this driver)
        self.title = title
        self.pitch_word = pitch_word        # sound effects below the asm label SoundPitchRegion


class DacEntry:
    """One line of the drum table of MegaPCM.asm: sound id $81 + i plays `sample` with this pitch value."""
    __slots__ = ("id", "sample", "pcm", "pitch", "kind", "rate")

    def __init__(self, id, sample, pcm, pitch, kind, rate):
        self.id, self.sample, self.pcm, self.pitch, self.kind, self.rate = id, sample, pcm, pitch, kind, rate


class Project:
    def __init__(self, folder):
        self.folder = folder
        self.music = {}                 # label -> Item
        self.sfx = {}
        self.music_slots = []           # MusicIndex:  the label of sound id $81 + i
        self.sound_slots = []           # SoundIndex:  the label of sound id $A0 + i
        self.spec_slots = []            # SpecSoundIndex: the ones after those
        self.dac = []                   # [DacEntry]
        self.sega = None                # the SEGA chant: bytes (16000 Hz) or None
        self.problems = []              # [(label, text)]


# ------------------------------------------------------------------------------------------------------------------
# reading text files the way the asm project writes them
# ------------------------------------------------------------------------------------------------------------------
def read_text(path):
    """A text file of the asm project.  (latin-1 reads any byte; a UTF-8 byte order mark that an editor put at the start is
    dropped: the real assembler ignores it too.)"""
    with open(path, encoding="latin-1") as f:
        text = f.read()
    return text[3:] if text.startswith("\xef\xbb\xbf") else text


def find_ci(root, relative):
    """Open a path the way the asm writes it: backslashes, any capitals."""
    parts = [p for p in relative.replace("\\", "/").split("/") if p]
    cur = root
    for p in parts:
        names = {n.lower(): n for n in os.listdir(cur)}
        if p.lower() not in names:
            raise FileNotFoundError(os.path.join(cur, p))
        cur = os.path.join(cur, names[p.lower()])
    return cur


def find_driver_folder(path):
    """`path` is either the SoundDriver folder itself or the folder of the asm project that has a SoundDriver folder in it."""
    for candidate in (path, os.path.join(path, "SoundDriver")):
        try:
            if os.path.isdir(candidate):
                find_ci(candidate, DRIVER_FILE)
                return candidate
        except (FileNotFoundError, NotADirectoryError):
            pass
    try:
        # (a different capital: "sounddriver")
        inner = find_ci(path, "SoundDriver")
        find_ci(inner, DRIVER_FILE)
        return inner
    except (FileNotFoundError, NotADirectoryError):
        pass
    raise ProjectError("there is no %s in %s (AUDIO_ASM_FOLDER in config.py)" % (DRIVER_FILE, path))


def resolve_include(folder, relative):
    """The file of an `include "SoundDriver/Music/Mus - AVZ.asm"` line.  The asm writes it from the folder of s2.asm, the
    parent of SoundDriver; it is looked up there, and inside the SoundDriver folder itself when that folder has another name."""
    parts = [p for p in relative.replace("\\", "/").split("/") if p]
    folder = os.path.normpath(folder)
    tries = []
    if parts and parts[0].lower() in ("sounddriver", os.path.basename(folder).lower()):
        tries.append((folder, "/".join(parts[1:])))
    tries.append((os.path.dirname(folder), "/".join(parts)))
    tries.append((folder, "/".join(parts)))
    for root, rest in tries:
        try:
            return find_ci(root, rest)
        except (FileNotFoundError, NotADirectoryError):
            continue
    raise FileNotFoundError(relative)


# ------------------------------------------------------------------------------------------------------------------
# s1.sounddriver.asm: the tables, the names, which file each label includes
# ------------------------------------------------------------------------------------------------------------------
def parse_name(line):
    """`dc.b "S1 Special Stage - Eggmans",$80,"Conquest Remix",-1` -> "S1 Special Stage - Eggmans / Conquest Remix"."""
    out = []
    for item in re.findall(r'"([^"]*)"|(\$[0-9A-Fa-f]+|-?\d+)', line):
        if item[0] or not item[1]:
            out.append(item[0])
        elif item[1].upper() == "$80":
            out.append(" / ")
    return "".join(out)


def parse_driver_tables(text):
    """The pointer tables and include lines of s1.sounddriver.asm."""
    music_slots, sound_slots, spec_slots = [], [], []
    section = None
    includes, names = {}, {}
    pitch_word = {}
    pending_pitch = None
    lonely_label = None
    in_pitch_region = False
    for raw in text.splitlines():
        line = raw.split(";")[0].rstrip()
        s = line.strip()
        if not s:
            continue
        if re.match(r"^MusicIndex\b", line):
            section = music_slots
            continue
        if re.match(r"^SoundIndex\b", line):
            section = sound_slots
            continue
        if re.match(r"^SpecSoundIndex\b", line):
            section = spec_slots
            continue
        m = re.match(r"^ptr_(?:mus|snd)\w*:\s*dc\.l\s+(\w+)", line)
        if m and section is not None:
            section.append(m.group(1))
            continue
        if re.match(r"^ptr_(?:musend|sndend|specend)", line):
            continue
        m = re.match(r"^(\w+?)_Name(\d*):\s*dc\.b\s+(.*)$", line)      # Music81_Name, MusicAVZ_Name11
        if m:
            names[m.group(1) + m.group(2)] = parse_name(m.group(3))
            continue
        m = re.match(r"^(\w+?)Name(\d*):\s*dc\.b\s+(.*)$", line)         # MusicAVZWaterName
        if m:
            names[m.group(1) + m.group(2)] = parse_name(m.group(3))
            continue
        if re.match(r"^SoundPitchRegion\b", line):
            in_pitch_region = True
            continue
        if in_pitch_region:
            m = re.match(r"^\s*dc\.w\s+(\$?[0-9A-Fa-f]+)", line)
            if m:
                text_v = m.group(1)
                pending_pitch = int(text_v[1:], 16) if text_v.startswith("$") else int(text_v)
                continue
        m = re.match(r'^(\w+):\s*(?:include|binclude)\s+"([^"]+)"', line, re.I)
        if m:
            includes[m.group(1)] = m.group(2)
            if in_pitch_region and pending_pitch is not None:
                pitch_word[m.group(1)] = pending_pitch
                pending_pitch = None
            continue
        m = re.match(r"^(\w+):\s*$", line)            # `SoundB4:   ;bumper` then the include on the next line
        if m and in_pitch_region and pending_pitch is not None:
            lonely_label = m.group(1)
            pitch_word[lonely_label] = pending_pitch
            pending_pitch = None
            continue
        if in_pitch_region and lonely_label:
            m = re.match(r'^\s+(?:include|binclude)\s+"([^"]+)"', line, re.I)
            if m:
                includes[lonely_label] = m.group(1)
                lonely_label = None
                continue
    return music_slots, sound_slots, spec_slots, includes, names, pitch_word


# ------------------------------------------------------------------------------------------------------------------
# the drums: MegaPCM.asm + dac/*
# ------------------------------------------------------------------------------------------------------------------
def decode_dpcm(data):
    """The Z80 loop of Mega PCM: high nibble first, accumulator starts at $80."""
    table = [0, 1, 2, 4, 8, 0x10, 0x20, 0x40, 0x80, 0xFF, 0xFE, 0xFC, 0xF8, 0xF0, 0xE0, 0xC0]
    acc = 0x80
    out = bytearray()
    for b in data:
        for nib in (b >> 4, b & 15):
            acc = (acc + table[nib]) & 0xFF
            out.append(acc)
    return bytes(out)


def parse_dac(folder):
    """MegaPCM.asm: the drum table (DAC_Entry lines) and which file holds each sample (IncludeDAC lines)."""
    text = read_text(find_ci(folder, "MegaPCM.asm"))
    entries = []
    for m in re.finditer(r"^\s*DAC_Entry\s+(\$?\w+)\s*,\s*(\w+)\s*,\s*(\w+)", text, re.M):
        pitch = m.group(1)
        pitch = int(pitch[1:], 16) if pitch.startswith("$") else int(pitch)
        entries.append(dict(pitch=pitch, sample=m.group(2), kind=m.group(3).lower()))
    files = {}
    for m in re.finditer(r"^\s*IncludeDAC\s+(\w+)\s*,\s*(\w+)", text, re.M):
        files[m.group(1)] = "%s.%s" % (m.group(1), m.group(2))
    return entries, files


def dac_rate(pitch, kind):
    """Bytes per second that the Z80 loop of Mega PCM sends to the chip: 13 cycles per pitch step plus the loop's own cost
    (see audio/dac.py)."""
    return Z80_CLOCK / (13 * pitch + (111 if kind == "pcm" else 99))


# ------------------------------------------------------------------------------------------------------------------
# the whole project
# ------------------------------------------------------------------------------------------------------------------
def read_project(folder, strict=False, assemble=True, drums=True):
    """Reads the asm project.

        folder    the SoundDriver folder (or the asm project's folder that has one)
        strict    True: the first file that cannot be read or assembled raises (ProjectError / AsmError / OSError);
                  False: it is listed in `problems` and left out
        assemble  False: only the names, titles and tables are read (the songs' `data` stays None) - quick, for lists
        drums     False: the DAC samples are not read
    """
    sd = find_driver_folder(folder)
    project = Project(sd)
    try:
        text = read_text(find_ci(sd, DRIVER_FILE))
        (project.music_slots, project.sound_slots, project.spec_slots,
         includes, names, pitch_word) = parse_driver_tables(text)
    except OSError as exc:
        raise ProjectError("cannot read %s: %s" % (DRIVER_FILE, exc))
    if not project.music_slots or not project.sound_slots:
        raise ProjectError("%s has no MusicIndex / SoundIndex table that this program can read" % DRIVER_FILE)

    for label, rel in includes.items():
        if label.endswith("Name") or "_Name" in label or label.startswith("SegaPCM"):
            continue
        is_music = label.startswith("Music")
        try:
            path = resolve_include(sd, rel)
            data, src_driver = None, None
            if assemble:
                if path.lower().endswith(".bin"):
                    with open(path, "rb") as f:
                        data = f.read()
                else:
                    assembled = smps_asm.assemble(read_text(path), os.path.basename(path))
                    data, src_driver = bytes(assembled.data), assembled.source_driver
        except Exception as exc:                # (the game must not stop for one bad song: whatever went wrong, it is listed)
            if strict:
                raise
            project.problems.append((label, _where(rel, exc)))
            continue
        item = Item(label, data, rel.replace("\\", "/"), src_driver)
        if is_music:
            item.title = names.get(label)
            project.music[label] = item
        else:
            item.pitch_word = pitch_word.get(label)
            project.sfx[label] = item
    # titles: "Music81_Name" -> names["Music81"]; "MusicAVZ_Name11" -> names["MusicAVZ"] (shared); fix up the odd ones
    for label, item in project.music.items():
        if not item.title:
            alias = {"MusicCredits": "Music91"}.get(label, label)
            item.title = names.get(alias) or label

    if drums:
        _read_drums(project, sd, strict)
    return project


def _where(rel, exc):
    """`Mus - AVZ.asm:123: unknown macro 'smpsFoo'` (the assembler already says the file and the line), or the path first for
    an error that does not."""
    text = _short(exc)
    name = os.path.basename(rel.replace("\\", "/"))
    return text if text.startswith(name) else "%s: %s" % (rel.replace("\\", "/"), text)


def _short(exc):
    """One line for a message: what the assembler said (it starts with the file name and line number)."""
    text = str(exc).strip().splitlines()[0] if str(exc).strip() else exc.__class__.__name__
    return text if text else exc.__class__.__name__


def _read_drums(project, sd, strict):
    try:
        entries, files = parse_dac(sd)
        decoded = {}
        for i, e in enumerate(entries):
            name = e["sample"]
            if name not in decoded:
                with open(find_ci(sd, "dac/" + files[name]), "rb") as f:
                    raw = f.read()
                decoded[name] = decode_dpcm(raw) if e["kind"] == "dpcm" else raw
            project.dac.append(DacEntry(0x81 + i, name, decoded[name], e["pitch"], e["kind"], dac_rate(e["pitch"], e["kind"])))
    except Exception as exc:
        if strict:
            raise
        project.dac = []
        project.problems.append(("drums", "MegaPCM.asm / dac: %s" % _short(exc)))
    try:
        with open(find_ci(sd, "dac/sega.pcm"), "rb") as f:
            project.sega = f.read()
    except Exception as exc:
        if strict:
            raise
        project.problems.append(("sega", "dac/sega.pcm: %s" % _short(exc)))
