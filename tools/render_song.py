"""Renders a song (and sound effects on top of it) to a WAV file - the sound driver and the chips, without the game.

    python3 tools/render_song.py MusicAVZ                       30 seconds of Arid Valley Zone  ->  MusicAVZ.wav
    python3 tools/render_song.py MusicAVZ2 -s 90 -o act2.wav    90 seconds, a name for the file
    python3 tools/render_song.py 0x98                           a sound id ($98 = whatever the sound list holds there)
    python3 tools/render_song.py MusicAVZ --sfx 2:0xA0 --sfx 3:0xB5     the jump sound at 2 s, the ring sound at 3 s
    python3 tools/render_song.py --sfx 0:0xC6 -s 3              no song, just a sound effect
    python3 tools/render_song.py --list                         every song, sound id and sound effect there is

Needs numpy (the chips are written with it).  Every song loops for ever, so say how long you want (-s, default 30 s).

It is the same code the game uses (audio/smps.py = the Mega Drive sound driver, audio/ym2612.py, audio/psg.py, audio/mixer.py),
so it is also how to hear the sound while looking for a problem in it: if the WAV sounds right and the game does not, the
problem is between the mixer and your sound card (config.py: AUDIO_*), not in the music code.
The last line says how loud it was.  (1.0 = as loud as the 16 bit file can be; above it the sound would be clipped.)
"""
import argparse
import os
import sys
import wave

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
sys.path.insert(0, ROOT)

try:
    import numpy as np
except ImportError:
    sys.exit("This tool needs numpy:  pip install numpy")

from audio.data import open_library  # noqa: E402
from audio.mixer import render_song  # noqa: E402


def parse_number(text):
    return int(text, 16) if text.lower().startswith("0x") or text.startswith("$") else int(text, 0)


def list_everything(lib):
    print("Songs (name -> title):")
    for name in sorted(lib.music):
        slot = ("  $%02X" % (0x81 + lib.music_slots.index(name))) if name in lib.music_slots else "      "
        print("  %-22s%s  %s" % (name, slot, lib.music[name].title))
    print("\nSound ids $81-$%02X (the song each plays at the start; the game re-points a few of them):" % (0x80 + len(lib.music_slots)))
    for i, name in enumerate(lib.music_slots):
        print("  $%02X  %s" % (0x81 + i, name))
    print("\nSound effects $A0-$%02X:" % (0x9F + len(lib.sound_slots)))
    for i, name in enumerate(lib.sound_slots):
        print("  $%02X  %s" % (0xA0 + i, name))


def main(argv):
    ap = argparse.ArgumentParser(description="Render a song to a WAV file.")
    ap.add_argument("song", nargs="?", help="a song name (MusicAVZ), or a sound id ($98 / 0x98)")
    ap.add_argument("-s", "--seconds", type=float, default=30.0, help="how long (default 30)")
    ap.add_argument("-o", "--output", help="the WAV file (default: <song>.wav)")
    ap.add_argument("--sfx", action="append", default=[], metavar="SECOND:ID",
                    help="play a sound id this many seconds in (repeat for more), e.g. 2:0xA0")
    ap.add_argument("--rate", type=int, default=44100, help="sample rate (default 44100)")
    ap.add_argument("--saved", action="store_true", help="play the saved copy in assets/audio instead of the asm files")
    ap.add_argument("--volume", type=float, default=0.8, help="master volume (default 0.8 = the game's)")
    ap.add_argument("--fm-gain", type=float, default=1.0)
    ap.add_argument("--psg-gain", type=float, default=2.0)
    ap.add_argument("--dac-bits", type=int, default=9, help="9 = like the console, 14 = clean")
    ap.add_argument("--list", action="store_true", help="list every song, sound id and sound effect")
    args = ap.parse_args(argv)

    import config
    folder = getattr(config, "AUDIO_ASM_FOLDER", "SoundDriver")
    source = "exported" if args.saved else getattr(config, "AUDIO_SOURCE", "asm")
    lib = open_library(source, exported=os.path.join(ROOT, "assets", "audio"),
                       asm=folder if os.path.isabs(folder) else os.path.join(ROOT, folder))
    for note in lib.notes:
        print("note:", note)
    if args.list:
        list_everything(lib)
        return 0
    if args.song is None and not args.sfx:
        ap.error("say which song to render (or --list)")

    setup, song_id, label = None, None, "sfx"
    if args.song is not None:
        label = args.song.lstrip("$")
        if args.song in lib.music:                      # a name: slot $81 is pointed at it, like the game does for the level's song
            song_id = 0x81

            def setup(driver, name=args.song):
                driver.set_music_slot(0x81, name)
        else:
            try:
                song_id = parse_number(args.song)
            except ValueError:
                ap.error("'%s' is neither a song name nor a sound id (try --list)" % args.song)
            if not 0x81 <= song_id <= 0x80 + len(lib.music_slots):
                ap.error("sound id $%02X is not a song (songs are $81-$%02X)" % (song_id, 0x80 + len(lib.music_slots)))
            label = "%s_%02X" % (lib.music_slots[song_id - 0x81], song_id)
    events = {}
    for text in args.sfx:
        try:
            second, sound_id = text.split(":")
            frame = int(round(float(second) * 60))
            events.setdefault(frame, []).append(parse_number(sound_id))
        except ValueError:
            ap.error("--sfx wants SECOND:ID (for example 2:0xA0), not '%s'" % text)

    mixer_args = dict(master=args.volume, fm_gain=args.fm_gain, psg_gain=args.psg_gain, dac_bits=args.dac_bits)
    pcm = render_song(lib, song_id, args.seconds, sample_rate=args.rate, mixer_args=mixer_args, setup=setup, events=events)
    path = args.output or (label + ".wav")
    with wave.open(path, "wb") as out:
        out.setnchannels(2)
        out.setsampwidth(2)
        out.setframerate(args.rate)
        out.writeframes(np.ascontiguousarray(pcm, dtype="<i2").tobytes())
    peak = int(np.abs(pcm.astype(np.int32)).max()) if len(pcm) else 0
    rms = float(np.sqrt(np.mean(pcm.astype(np.float64) ** 2))) if len(pcm) else 0.0
    clipped = int(np.sum(np.abs(pcm.astype(np.int32)) >= 32767))
    print("wrote %s: %.1f s, peak %.2f of full scale, average level %.3f%s" % (
        path, len(pcm) / float(args.rate), peak / 32767.0, rms / 32767.0,
        ", %d clipped samples (lower --volume)" % clipped if clipped else ""))
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
