"""The sound data of the game: songs, sound effects, drums.

    library = open_library("asm", exported="assets/audio", asm="SoundDriver")      # what the game does (config.py: AUDIO_SOURCE)
    library.music["MusicAVZ"].data       # the song, exactly the bytes the Mega Drive driver reads (SMPS)
    library.sfx["SoundA0"].data          # a sound effect
    library.music_slots[0x98 - 0x81]     # which song "play music $98" plays
    library.notes                        # what was wrong with the source, if anything (a song that did not assemble ...)

Two places can hold the data:
    "asm"       your asm project's SoundDriver folder: the .asm songs are assembled when the game starts (audio/asmsource.py),
                so a change in a song is heard at the next start.  This is how the game reads its music.
    "exported"  assets/audio, the copy that tools/export_audio.py wrote from the asm files: the back-up for a song whose asm
                file cannot be read.

A song or sound effect is just bytes.  The sequencer (audio/smps.py) walks through them like the 68000 did, so nothing
is converted or re-interpreted here.
"""
import json
import os


class Sound:
    """One song or sound effect."""
    __slots__ = ("name", "data", "pitch_word", "title")

    def __init__(self, name, data, pitch_word=None, title=""):
        self.name = name
        self.data = data
        self.pitch_word = pitch_word    # sound effects below the asm label SoundPitchRegion: the offset of their pitch slot
        self.title = title

    def __repr__(self):
        return "<Sound %s %d bytes>" % (self.name, len(self.data))


class DacSample:
    """A drum sample for the DAC channel (Mega PCM).  `pcm` is plain unsigned 8-bit audio; `rate` is how many bytes per
    second the Z80 sends to the chip (it depends on the sample's "pitch" in the sample table)."""
    __slots__ = ("id", "name", "pcm", "rate")

    def __init__(self, id, name, pcm, rate):
        self.id = id
        self.name = name
        self.pcm = pcm
        self.rate = rate


class SoundLibrary:
    def __init__(self):
        self.music = {}             # name -> Sound
        self.sfx = {}               # name -> Sound
        self.music_slots = []       # the song of music id 0x81 + i  (the asm's SoundDriverMusicList)
        self.sound_slots = []       # the sound of sound id 0xA0 + i (SoundDriverSoundList, followed by SoundDriverSpecSoundList)
        self.dac = {}               # sample id (0x81...) -> DacSample
        self.sega = None            # the "SEGA!" chant (DacSample or None)
        self.source = "exported"    # where it came from: "asm" (the SoundDriver folder) or "exported" (assets/audio)
        self.notes = []             # what was wrong with the source (for the player to say); empty when all is well
        self.from_backup = []       # the labels that were taken from the saved copy because their asm file could not be read

    # ------------------------------------------------------------------------------------------
    @classmethod
    def load(cls, directory):
        with open(os.path.join(directory, "index.json")) as f:
            index = json.load(f)

        def read(relative):
            with open(os.path.join(directory, relative), "rb") as f:
                return f.read()

        lib = cls()
        for name, entry in index["music"].items():
            lib.music[name] = Sound(name, read(entry["file"]), None, entry.get("title", ""))
        for name, entry in index["sfx"].items():
            lib.sfx[name] = Sound(name, read(entry["file"]), entry.get("pitch_word"))
        lib.music_slots = list(index["music_slots"])
        lib.sound_slots = list(index["sound_slots"]) + list(index["spec_slots"])
        cache = {}
        for entry in index["dac"]:
            if entry["file"] not in cache:
                cache[entry["file"]] = read(entry["file"])
            lib.dac[entry["id"]] = DacSample(entry["id"], entry["sample"], cache[entry["file"]], entry["rate"])
        sega = index.get("sega")
        if sega:
            lib.sega = DacSample(0xE1, "sega", read(sega["file"]), sega["rate"])
        return lib

    # ------------------------------------------------------------------------------------------
    @classmethod
    def from_project(cls, project, fallback=None):
        """The library of an asm project (audio/asmsource.py `read_project`).  A song, sound effect or drum table that the
        project could not deliver is taken from `fallback` (a SoundLibrary of the saved copy) when there is one; what was
        wrong goes into `notes`.  Raises ProjectError when something the tables need is missing from both."""
        from audio.asmsource import ProjectError
        lib = cls()
        lib.source = "asm"
        for label, item in project.music.items():
            lib.music[label] = Sound(label, item.data, None, item.title or "")
        for label, item in project.sfx.items():
            lib.sfx[label] = Sound(label, item.data, item.pitch_word)
        lib.music_slots = list(project.music_slots)
        lib.sound_slots = list(project.sound_slots) + list(project.spec_slots)
        for e in project.dac:
            lib.dac[e.id] = DacSample(e.id, e.sample, e.pcm, e.rate)
        if project.sega is not None:
            lib.sega = DacSample(0xE1, "sega", project.sega, 16000)
        for label, text in project.problems:
            saved = None
            if fallback is not None:
                if label in fallback.music:
                    lib.music[label] = saved = fallback.music[label]
                elif label in fallback.sfx:
                    lib.sfx[label] = saved = fallback.sfx[label]
                elif label == "drums":
                    lib.dac, saved = dict(fallback.dac), True
                elif label == "sega":
                    lib.sega, saved = fallback.sega, True
            if saved is not None:
                lib.from_backup.append(label)
                lib.notes.append("%s - %s plays from the saved copy in assets/audio instead" % (text, label))
            else:
                lib.notes.append("%s - and there is no saved copy of %s" % (text, label))
        missing = [n for n in lib.music_slots if n not in lib.music] + [n for n in lib.sound_slots if n not in lib.sfx]
        if missing:
            raise ProjectError("the tables of the sound driver name %s, which could not be read%s" % (
                ", ".join(sorted(set(missing))[:6]), "\n  " + "\n  ".join(lib.notes) if lib.notes else ""))
        return lib

    def music_title(self, name):
        return self.music[name].title if name in self.music else name


def open_library(source="exported", exported=None, asm=None, assemble=True):
    """The sound data that the game plays.  `library.notes` says what was wrong, `library.source` where it came from.

        source    "asm": read the asm project in `asm` (the SoundDriver folder), a file that cannot be read comes from the
                  saved copy; "exported": only the saved copy.  If the asm folder is not usable at all the saved copy is
                  used for everything, and the notes say why.
        exported  the folder of the saved copy (assets/audio, with an index.json)
        asm       the SoundDriver folder, or the folder of the asm project that holds one
        assemble  False: the asm songs are not assembled (their `data` is None) - only the names, titles and tables are
                  read; quick, for lists (the F8 sound test)
    """
    from audio import asmsource
    saved = None
    if exported and os.path.exists(os.path.join(exported, "index.json")):
        saved = SoundLibrary.load(exported)
    if source == "asm":
        if asm is None:
            raise ValueError("open_library(source='asm') needs the SoundDriver folder")
        try:
            project = asmsource.read_project(asm, strict=False, assemble=assemble, drums=assemble)
            if not assemble:
                return _names_only(project, saved)
            return SoundLibrary.from_project(project, saved)
        except asmsource.ProjectError as exc:
            if saved is None:
                raise
            saved.notes.append("%s - all the sound comes from the saved copy in assets/audio" % exc)
            return saved
    if saved is None:
        raise FileNotFoundError("no sound data: %s has no index.json" % exported)
    return saved


def _names_only(project, saved):
    """A library with the tables and titles of the asm project and no song data (what a list of songs needs)."""
    lib = SoundLibrary()
    lib.source = "asm"
    for label, item in project.music.items():
        lib.music[label] = Sound(label, b"", None, item.title or "")
    for label, item in project.sfx.items():
        lib.sfx[label] = Sound(label, b"", item.pitch_word)
    lib.music_slots = list(project.music_slots)
    lib.sound_slots = list(project.sound_slots) + list(project.spec_slots)
    return lib
