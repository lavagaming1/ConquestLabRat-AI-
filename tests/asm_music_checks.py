"""Checks that the game's music really comes from the asm files (SoundDriver/*.asm), and what happens when they are wrong.

    python tests/asm_music_checks.py                 (about 30 seconds)
    python tests/asm_music_checks.py broken          (only the checks whose name contains "broken")

What is proved here: the library built by reading and assembling your smps2asm files is, byte for byte, the saved copy in
assets/audio; a song that you change in asm is the song that the sound driver plays (measured: the pitch the FFT finds);
a song that does not assemble is named with its file and line and replaced by its saved copy, one song only.
What is not: how any of it sounds.
"""
import os
import shutil
import sys
import tempfile
import time

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

from audio import asmsource  # noqa: E402
from audio.data import SoundLibrary, open_library  # noqa: E402
from audio.mixer import Mixer  # noqa: E402
from audio.player import AudioPlayer  # noqa: E402
from audio.smps import Driver  # noqa: E402
from audio.tables import FM_FREQUENCIES  # noqa: E402
from audio.ym2612 import CHIP_RATE  # noqa: E402
from audio_checks import dominant_frequency  # noqa: E402

EXPORTED = os.path.join(ROOT, "assets", "audio")
ASM = os.path.join(ROOT, "SoundDriver")
_SCRATCH = []


def ok(text):
    print("  " + text)


def scratch_copy(name="SoundDriver"):
    """A copy of the SoundDriver folder to break, inside a new temporary folder.  Returns the path of the copy."""
    top = tempfile.mkdtemp(prefix="asm_music_")
    _SCRATCH.append(top)
    dst = os.path.join(top, name)
    shutil.copytree(ASM, dst)
    return dst


def song_file(folder, name):
    return os.path.join(folder, "music", name)


def same_sound(a, b):
    return a.data == b.data and a.title == b.title and a.pitch_word == b.pitch_word


# ======================================================================================================================
def check_every_song_and_effect_from_asm_equals_the_saved_copy():
    t = time.time()
    asm = open_library("asm", exported=EXPORTED, asm=ASM)
    took = time.time() - t
    saved = open_library("exported", exported=EXPORTED)
    assert asm.source == "asm" and saved.source == "exported", (asm.source, saved.source)
    assert asm.notes == [] and asm.from_backup == [], asm.notes
    assert set(asm.music) == set(saved.music) and len(asm.music) == 30, sorted(asm.music)
    assert set(asm.sfx) == set(saved.sfx) and len(asm.sfx) == 53
    for name in saved.music:
        assert same_sound(asm.music[name], saved.music[name]), name
    for name in saved.sfx:
        assert same_sound(asm.sfx[name], saved.sfx[name]), name
    assert asm.music_slots == saved.music_slots and asm.sound_slots == saved.sound_slots
    assert set(asm.dac) == set(saved.dac) and len(asm.dac) == 13
    for sid in saved.dac:
        a, b = asm.dac[sid], saved.dac[sid]
        assert (a.name, a.pcm) == (b.name, b.pcm) and abs(a.rate - b.rate) < 1e-9, sid
    assert asm.sega.pcm == saved.sega.pcm and asm.sega.rate == saved.sega.rate
    # and these are not the same objects: the asm one was really assembled from the text
    assert asm.music["MusicAVZ"].data is not saved.music["MusicAVZ"].data
    ok("30 songs, 53 sound effects, 13 drums, the SEGA chant, every slot and title: the asm files give exactly the saved copy "
       "(read and assembled in %.2f s)" % took)


def check_a_song_with_no_name_line_is_listed_by_its_label_and_the_credits_borrow_a_name():
    folder = scratch_copy()
    driver = os.path.join(folder, "s1.sounddriver.asm")
    text = open(driver, encoding="latin-1").read()
    line = 'MusicAVZ2_Name: dc.b "Arid Valley Zone (Act 2)",-1\n'
    assert text.count(line) == 1
    open(driver, "w", encoding="latin-1").write(text.replace(line, ""))
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    assert lib.music["MusicAVZ2"].title == "MusicAVZ2", lib.music["MusicAVZ2"].title            # (no name line: the label stands in for it)
    assert lib.music["MusicAVZ"].title == "Arid Valley Zone (Act 1)" and lib.music["MusicAVZ11"].title == "Arid Valley Zone (Interior)"
    assert lib.music["MusicCredits"].title == "Credits", "the credits song has the name line of Music91"
    ok("a song whose name line is missing is listed by its label (MusicAVZ2); the credits song takes the name of Music91; the others are untouched")


def check_the_new_sections_have_their_songs():
    lib = open_library("asm", exported=EXPORTED, asm=ASM)
    for name, title in (("MusicAVZ", "Arid Valley Zone"), ("MusicAVZ11", "Arid Valley Zone (Interior)"),
                        ("MusicAVZ2", "Arid Valley Zone (Act 2)")):
        assert name in lib.music and lib.music[name].title.startswith(title), (name, lib.music.get(name))
    ok("MusicAVZ, MusicAVZ11 (the cave) and MusicAVZ2 (act 2) are in the library, with the titles of the asm")


def check_names_only_is_quick_and_has_the_same_titles():
    t = time.time()
    names = open_library("asm", exported=EXPORTED, asm=ASM, assemble=False)
    took = time.time() - t
    full = open_library("asm", exported=EXPORTED, asm=ASM)
    assert took < 0.5, took
    assert names.music_slots == full.music_slots and names.sound_slots == full.sound_slots
    assert all(names.music_title(n) == full.music_title(n) for n in full.music)
    assert all(names.music[n].data == b"" for n in names.music)
    ok("the list of songs for the F8 sound test is read without assembling (%.0f ms) and has the same names and titles" % (took * 1000))


def check_a_changed_song_is_the_song_that_plays():
    """Writes a one-note song in smps2asm macros over Mus - AVZ2.asm of a scratch copy; the library, the driver, the chips and the
    mixer must then play the note that the asm says."""
    folder = scratch_copy()
    note = 0xA4
    with open(song_file(folder, "Mus - AVZ2.asm"), "w") as f:
        f.write("""; a test song: one FM note for ever
Test_Header:
	smpsHeaderStartSong	1
	smpsHeaderVoice		Test_Voices
	smpsHeaderChan		$02, $00
	smpsHeaderTempo		$01, $FF
	smpsHeaderDAC		Test_DAC
	smpsHeaderFM		Test_FM1,	$00, $00

Test_DAC:
	smpsStop

Test_FM1:
	smpsSetvoice	$00
Test_Loop:
	dc.b	$%02X, $7F
	smpsJump	Test_Loop

Test_Voices:
	smpsVcAlgorithm		$07
	smpsVcFeedback		$00
	smpsVcUnusedBits	$00
	smpsVcDetune		$00, $00, $00, $00
	smpsVcCoarseFreq	$01, $01, $01, $01
	smpsVcRateScale		$00, $00, $00, $00
	smpsVcAttackRate	$1F, $1F, $1F, $1F
	smpsVcAmpMod		$00, $00, $00, $00
	smpsVcDecayRate1	$00, $00, $00, $00
	smpsVcDecayRate2	$00, $00, $00, $00
	smpsVcDecayLevel	$00, $00, $00, $00
	smpsVcReleaseRate	$0F, $0F, $0F, $0F
	smpsVcTotalLevel	$7F, $7F, $7F, $00
""" % note)
    saved = open_library("exported", exported=EXPORTED)
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    assert lib.notes == [], lib.notes
    assert lib.music["MusicAVZ2"].data != saved.music["MusicAVZ2"].data and len(lib.music["MusicAVZ2"].data) < 100
    for name in saved.music:                                    # nothing else moved
        if name != "MusicAVZ2":
            assert same_sound(lib.music[name], saved.music[name]), name
    mixer = Mixer(lib)
    d = Driver(mixer, lib)
    d.play(0xE4)
    d.update()
    d.set_music_slot(0x81, "MusicAVZ2")
    d.play(0x81)
    chunks = []
    for _ in range(150):
        d.update()
        chunks.append(mixer.render_frame())
    audio = np.concatenate(chunks)[:, 0][8000:]
    word = FM_FREQUENCIES[note - 0x80]
    fnum, block = word & 0x7FF, word >> 11
    expect = ((fnum << block) >> 1) * CHIP_RATE / (1 << 20)
    got = dominant_frequency(audio, 44100)
    assert abs(got - expect) < expect * 0.01, (got, expect)
    # a different note in the same file is a different pitch
    path = song_file(folder, "Mus - AVZ2.asm")
    text = open(path).read().replace("dc.b\t$%02X, $7F" % note, "dc.b\t$%02X, $7F" % (note + 12))
    open(path, "w").write(text)
    lib2 = open_library("asm", exported=EXPORTED, asm=folder)
    assert lib2.music["MusicAVZ2"].data != lib.music["MusicAVZ2"].data
    assert lib2.music["MusicAVZ2"].data.count(bytes([note + 12])) == 1
    ok("a song written in the asm macros is what plays: the driver gives %.1f Hz, the note table says %.1f Hz; the next octave "
       "in the asm is a different song" % (got, expect))


def check_a_broken_song_is_named_and_replaced_by_its_saved_copy():
    folder = scratch_copy()
    path = song_file(folder, "Mus - AVZ1.asm")
    lines = open(path, encoding="latin-1").read().split("\n")
    at = 40
    lines.insert(at, "\tsmpsNoSuchMacro\t$01, $02")
    open(path, "w", encoding="latin-1").write("\n".join(lines))
    saved = open_library("exported", exported=EXPORTED)
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    assert lib.from_backup == ["MusicAVZ"], lib.from_backup
    assert len(lib.notes) == 1, lib.notes
    note = lib.notes[0]
    assert "Mus - AVZ1.asm:%d" % (at + 1) in note and "smpsNoSuchMacro" in note and "MusicAVZ" in note and "saved copy" in note, note
    assert same_sound(lib.music["MusicAVZ"], saved.music["MusicAVZ"]), "the saved copy is what plays for that song"
    for name in saved.music:
        assert same_sound(lib.music[name], saved.music[name]), name
    assert "\n" not in note and len(note) < 200, "one line (it goes on the screen)"
    # the exporter, which is for the back-up, stops instead of writing a wrong back-up
    try:
        asmsource.read_project(folder, strict=True)
    except Exception as exc:
        assert "Mus - AVZ1.asm:%d" % (at + 1) in str(exc), exc
    else:
        raise AssertionError("strict reading must stop at the broken file")
    ok("a typo in Mus - AVZ1.asm line %d: \"%s\"" % (at + 1, note[:110]))


def check_a_missing_file_and_a_missing_drum_are_replaced_too():
    folder = scratch_copy()
    names = [n for n in os.listdir(os.path.join(folder, "sfx")) if n.lower().endswith(".asm")]
    gone = sorted(names)[0]
    os.remove(os.path.join(folder, "sfx", gone))
    os.remove(os.path.join(folder, "dac", "sega.pcm"))
    saved = open_library("exported", exported=EXPORTED)
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    assert len(lib.notes) == 2, lib.notes
    assert any(gone in n for n in lib.notes) and any("sega.pcm" in n for n in lib.notes), lib.notes
    assert set(lib.sfx) == set(saved.sfx)
    for name in saved.sfx:
        assert same_sound(lib.sfx[name], saved.sfx[name]), name
    assert lib.sega.pcm == saved.sega.pcm
    os.remove(os.path.join(folder, "MegaPCM.asm"))
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    assert any("MegaPCM" in n for n in lib.notes) and set(lib.dac) == set(saved.dac), lib.notes
    assert all(lib.dac[k].pcm == saved.dac[k].pcm for k in saved.dac)
    ok("a sound effect file, the SEGA chant and the drum table that are gone: each one comes from the saved copy, each one is named")


def check_an_unusable_folder_gives_the_saved_copy_and_says_why():
    nowhere = os.path.join(tempfile.gettempdir(), "no_such_folder_for_asm_music_check")
    lib = open_library("asm", exported=EXPORTED, asm=nowhere)
    saved = open_library("exported", exported=EXPORTED)
    assert lib.source == "exported" and len(lib.notes) == 1 and "s1.sounddriver.asm" in lib.notes[0], (lib.source, lib.notes)
    assert all(same_sound(lib.music[n], saved.music[n]) for n in saved.music)
    # a folder that has the file but not the tables
    folder = scratch_copy()
    open(os.path.join(folder, "s1.sounddriver.asm"), "w").write("; nothing here\n")
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    assert lib.source == "exported" and len(lib.notes) == 1 and "MusicIndex" in lib.notes[0], lib.notes
    # no saved copy and no asm: an error, not a silent game
    try:
        open_library("asm", exported=os.path.join(nowhere, "x"), asm=nowhere)
    except asmsource.ProjectError:
        pass
    else:
        raise AssertionError("with nothing to read it must say so")
    ok("no SoundDriver folder / no tables in it: everything comes from the saved copy, with the reason in the notes; nothing at all: an error")


def check_exported_source_does_not_touch_the_asm_folder():
    saved = open_library("exported", exported=EXPORTED, asm=os.path.join(tempfile.gettempdir(), "does_not_exist"))
    assert saved.source == "exported" and saved.notes == []
    ok("AUDIO_SOURCE = \"exported\" plays assets/audio and never looks at the asm folder")


def check_the_folder_can_have_any_name_and_the_project_folder_works_too():
    folder = scratch_copy("MySounds")
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    saved = open_library("exported", exported=EXPORTED)
    assert lib.source == "asm" and lib.notes == [] and all(same_sound(lib.music[n], saved.music[n]) for n in saved.music)
    top = tempfile.mkdtemp(prefix="asm_music_")
    _SCRATCH.append(top)
    shutil.copytree(ASM, os.path.join(top, "SoundDriver"))          # the folder of the asm project (it has a SoundDriver in it)
    lib2 = open_library("asm", exported=EXPORTED, asm=top)
    assert lib2.source == "asm" and lib2.notes == [] and lib2.music["MusicAVZ"].data == saved.music["MusicAVZ"].data
    ok("AUDIO_ASM_FOLDER can be the SoundDriver folder under any name, or the folder of the asm project")


def check_windows_text_files_work_line_endings_and_byte_order_mark():
    folder = scratch_copy()
    saved = open_library("exported", exported=EXPORTED)
    for name in ("Mus - AVZ1 Interior.asm", "Mus - AVZ2.asm"):
        path = song_file(folder, name)
        raw = open(path, "rb").read().replace(b"\r\n", b"\n")
        crlf = raw.replace(b"\n", b"\r\n")
        open(path, "wb").write((b"\xef\xbb\xbf" if name.endswith("2.asm") else b"") + crlf)
    lib = open_library("asm", exported=EXPORTED, asm=folder)
    assert lib.notes == [] and lib.music["MusicAVZ11"].data == saved.music["MusicAVZ11"].data
    assert lib.music["MusicAVZ2"].data == saved.music["MusicAVZ2"].data
    ok("a song saved with Windows line endings, and one with a UTF-8 byte order mark, assemble to the same bytes")


def check_the_player_says_where_the_songs_came_from_and_what_was_wrong():
    folder = scratch_copy()
    path = song_file(folder, "Mus - AVZ1 Interior.asm")
    text = open(path, encoding="latin-1").read()
    open(path, "w", encoding="latin-1").write(text + "\n\tsmpsOops\t$00\n")
    player = AudioPlayer(dict(directory=EXPORTED, source="asm", asm_folder=folder, device="null", mode="thread"))
    try:
        start = time.time()
        while not player.library_source and time.time() - start < 30:
            player.poll()
            time.sleep(0.05)
        assert player.library_source == "asm", player.library_source
        notes = player.take_unseen()
        assert len(notes) == 1 and "smpsOops" in notes[0] and "MusicAVZ11" in notes[0], notes
        assert player.take_unseen() == [] and player.notes[-1] == notes[0], "each note is handed over once"
    finally:
        player.close()
    good = AudioPlayer(dict(directory=EXPORTED, source="exported", device="null", mode="thread"))
    try:
        start = time.time()
        while not good.library_source and time.time() - start < 30:
            good.poll()
            time.sleep(0.05)
        assert good.library_source == "exported" and good.take_unseen() == []
    finally:
        good.close()
    ok("the audio player reports the source (asm / exported) and hands the broken-song note to the game once")


def check_the_backup_in_assets_audio_matches_the_shipped_asm():
    """If a song in SoundDriver is changed without running tools/export_audio.py, the fallback would play an old song when
    the asm breaks; this check is how the project notices that the saved copy is out of date."""
    import importlib.util
    spec = importlib.util.spec_from_file_location("export_audio_tool", os.path.join(ROOT, "tools", "export_audio.py"))
    tool = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(tool)
    out = tempfile.mkdtemp(prefix="asm_export_")
    _SCRATCH.append(out)
    tool.export(ASM, out)
    different = []
    for sub in ("music", "sfx", "dac"):
        names = sorted(os.listdir(os.path.join(out, sub)))
        assert names == sorted(os.listdir(os.path.join(EXPORTED, sub))), sub
        for n in names:
            if open(os.path.join(out, sub, n), "rb").read() != open(os.path.join(EXPORTED, sub, n), "rb").read():
                different.append(sub + "/" + n)
    assert open(os.path.join(out, "index.json")).read() == open(os.path.join(EXPORTED, "index.json")).read()
    assert not different, different
    ok("tools/export_audio.py on the shipped SoundDriver writes exactly the files of assets/audio (the saved copy is up to date)")


def check_config_and_main_pass_the_settings():
    import config
    assert config.AUDIO_SOURCE == "asm" and config.AUDIO_ASM_FOLDER == "SoundDriver", (config.AUDIO_SOURCE, config.AUDIO_ASM_FOLDER)
    import audio.player
    assert audio.player.DEFAULTS["source"] == "exported" and "asm_folder" in audio.player.DEFAULTS
    ok("config.py: AUDIO_SOURCE = \"asm\", AUDIO_ASM_FOLDER = \"SoundDriver\"; the player's own default stays the saved copy (tests)")


CHECKS = [
    check_every_song_and_effect_from_asm_equals_the_saved_copy, check_the_new_sections_have_their_songs,
    check_a_song_with_no_name_line_is_listed_by_its_label_and_the_credits_borrow_a_name,
    check_names_only_is_quick_and_has_the_same_titles, check_a_changed_song_is_the_song_that_plays,
    check_a_broken_song_is_named_and_replaced_by_its_saved_copy, check_a_missing_file_and_a_missing_drum_are_replaced_too,
    check_an_unusable_folder_gives_the_saved_copy_and_says_why, check_exported_source_does_not_touch_the_asm_folder,
    check_the_folder_can_have_any_name_and_the_project_folder_works_too,
    check_windows_text_files_work_line_endings_and_byte_order_mark,
    check_the_player_says_where_the_songs_came_from_and_what_was_wrong,
    check_the_backup_in_assets_audio_matches_the_shipped_asm, check_config_and_main_pass_the_settings,
]


def main(argv):
    wanted = argv[1] if len(argv) > 1 else ""
    ran = failed = 0
    try:
        for check in CHECKS:
            if wanted not in check.__name__:
                continue
            print("==", check.__name__[6:].replace("_", " "))
            ran += 1
            try:
                check()
            except Exception:
                import traceback
                traceback.print_exc()
                failed += 1
    finally:
        for top in _SCRATCH:
            shutil.rmtree(top, ignore_errors=True)
    print("%d checks run, %d failed" % (ran, failed))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
