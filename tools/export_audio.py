"""Writes the back-up copy of the sound data (assets/audio) from the asm project.

    python3 tools/export_audio.py  <path to the project with SoundDriver/>  [<output folder>]

You do NOT need this to hear a changed song: the game reads the asm files itself (config.py: AUDIO_SOURCE = "asm", see
audio/asmsource.py).  The copy in assets/audio is what the game falls back to when a song file cannot be read (and what
AUDIO_SOURCE = "exported" plays), so run this after you changed songs if you want the back-up to match.

What it reads (all in <project>/SoundDriver/):
    s1.sounddriver.asm   the song / sound-effect pointer tables, the names, which asm file each label includes
    music/*.asm, sfx/*.asm   the songs and sound effects, written with the smps macros (see audio/smps_asm.py)
    MegaPCM.asm + dac/*  the drum samples and the table that says how fast each one plays
What it writes (default: assets/audio/):
    music/<Label>.bin    one song, the exact bytes the driver reads (Label = the label in the asm: Music81, MusicAVZ ...)
    sfx/<Label>.bin      one sound effect
    dac/<name>.pcm       a drum sample as plain unsigned 8-bit PCM (the DPCM ones are decoded here)
    index.json           what is what: titles, slots, pitch words, the DAC table
"""

import json
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
from audio import asmsource  # noqa: E402
# (the names the older copies of this file had, in case another script of yours imports them)
from audio.asmsource import (Z80_CLOCK, decode_dpcm, find_ci, parse_dac, parse_driver_tables,  # noqa: E402,F401
                             parse_name, read_text)


def assemble_file(path):
    return asmsource.smps_asm.assemble(read_text(path), os.path.basename(path))


def export(project, out_dir):
    proj = asmsource.read_project(project, strict=True)        # (the first file that is wrong stops the export, with its name)
    os.makedirs(os.path.join(out_dir, "music"), exist_ok=True)
    os.makedirs(os.path.join(out_dir, "sfx"), exist_ok=True)
    os.makedirs(os.path.join(out_dir, "dac"), exist_ok=True)

    music, sfx, warnings = {}, {}, []
    for kind, items, store in (("music", proj.music, music), ("sfx", proj.sfx, sfx)):
        for label, item in items.items():
            with open(os.path.join(out_dir, kind, label + ".bin"), "wb") as f:
                f.write(item.data)
            info = dict(file="%s/%s.bin" % (kind, label), source=item.source, size=len(item.data),
                        source_driver=item.source_driver)
            if kind == "music":
                info["title"] = item.title
            elif item.pitch_word is not None:
                info["pitch_word"] = item.pitch_word
            store[label] = info

    # ---- DAC ----------------------------------------------------------------------------------------------
    dac_out = []
    written = {}
    for e in proj.dac:
        out_name = "dac/%s.pcm" % e.sample
        if e.sample not in written:
            with open(os.path.join(out_dir, out_name), "wb") as f:
                f.write(e.pcm)
            written[e.sample] = len(e.pcm)
        dac_out.append(dict(id=e.id, sample=e.sample, file=out_name, pitch=e.pitch, kind=e.kind, rate=e.rate))
    with open(os.path.join(out_dir, "dac", "sega.pcm"), "wb") as f:
        f.write(proj.sega)

    index = dict(
        music=music, sfx=sfx,
        music_slots=proj.music_slots, sound_slots=proj.sound_slots, spec_slots=proj.spec_slots,
        dac=dac_out, sega=dict(file="dac/sega.pcm", rate=16000),
    )
    with open(os.path.join(out_dir, "index.json"), "w") as f:
        json.dump(index, f, indent=1, sort_keys=True)
    return index, warnings


def main(argv):
    if len(argv) < 2:
        print(__doc__)
        return 1
    project = argv[1]
    out_dir = argv[2] if len(argv) > 2 else os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))),
                                                        "assets", "audio")
    index, warnings = export(project, out_dir)
    print("%d songs, %d sound effects, %d drum entries written to %s" %
          (len(index["music"]), len(index["sfx"]), len(index["dac"]), out_dir))
    for w in warnings:
        print("note:", w)
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
