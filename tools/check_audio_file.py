"""Tells you whether the MP3 channels can play a sound file on THIS computer - and what they make of it.

    python tools/check_audio_file.py assets_custom/mp3/music/my_song.mp3
    python tools/check_audio_file.py assets_custom/mp3/sfx/*.mp3 --play        (also plays each one, so that you can hear it)

It opens pygame's mixer the way the game's audio process does (44100 Hz, 16 bit, stereo) and then tries the file-readers of
audio/clips.py one after the other, each on its own, so you can see which of them can read the file:

    wave     Python's own WAV reader
    pygame   pygame.mixer.Sound - this is the one the game normally uses for MP3 / OGG / FLAC
    ffmpeg   the ffmpeg program, if it is installed

The game is happy when ONE of them works.  If pygame says "could not read it" for an MP3 but you have a .ogg or .wav of the same
sound, use that instead (any audio program can convert), or install ffmpeg.

For the file that was read it prints the length, the loudest sample (0 dB = as loud as it can be; above -1 dB, several music channels
together will clip), the silence at the start (an MP3 often has about 25 ms: the loop of a song restarts a little late because of
it) and - for a short sound - its loudest pitch.  Exit code: 0 when every file could be read, else 1.
"""
import argparse
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
sys.path.insert(0, ROOT)

try:
    import numpy as np
except ImportError:
    sys.exit("This tool needs numpy:  pip install numpy")

from audio.clips import AudioFileError, Clip, readers_for  # noqa: E402

RATE = 44100


def open_mixer():
    """pygame's mixer as the audio process opens it.  Returns the pygame module, or None (and says why)."""
    try:
        import pygame
    except ImportError:
        print("(pygame is not installed here: only the other readers can be tried)")
        return None
    try:
        pygame.mixer.pre_init(RATE, -16, 2, 512)
        pygame.mixer.init(RATE, -16, 2, 512)
    except Exception as exc:
        print("(pygame's mixer could not be opened: %s - the pygame reader cannot be tried)" % exc)
        return None
    return pygame


def describe(clip):
    mono = clip.samples[:, 0].astype(np.float64)
    peak = float(np.abs(clip.samples).max()) / 32768.0
    loud = np.nonzero(np.abs(clip.samples).max(axis=1) > max(1, int(0.01 * peak * 32768)))[0]
    silence_ms = 1000.0 * (loud[0] if len(loud) else len(mono)) / RATE
    lines = ["%.2f seconds, stereo, %d Hz" % (clip.seconds, RATE),
             "loudest sample %.1f dB (0 dB = the loudest a 16 bit file can be)" % (20 * np.log10(max(peak, 1e-9))),
             "silence at the start: %.0f ms" % silence_ms]
    if len(mono) and clip.seconds <= 20:
        spectrum = np.abs(np.fft.rfft((mono - mono.mean()) * np.hanning(len(mono))))
        k = int(np.argmax(spectrum[1:])) + 1
        lines.append("loudest pitch: about %.0f Hz" % (k * RATE / len(mono)))
    return lines


def check_one(path, pygame, play):
    print("\n" + path)
    if not os.path.isfile(path):
        print("    could not read it: the file does not exist")
        return False
    first = None
    for name, reader in readers_for(path):
        try:
            samples = reader(path, RATE)
            if len(samples) == 0:
                raise AudioFileError("there is no sound in it")
        except AudioFileError as exc:
            print("    %-24s %s" % (name + ":", str(exc).replace("\n", " ")))
        except Exception as exc:
            print("    %-24s %s: %s" % (name + ":", type(exc).__name__, exc))
        else:
            print("    %-24s OK" % (name + ":"))
            if first is None:
                first = Clip(path, samples, RATE, name)
    if first is None:
        print("    could not read it with any reader.  MP3 needs pygame with MP3 support or ffmpeg;\n"
              "    a .wav (16 bit, 44100 Hz) of the same sound always works.")
        return False
    print("    OK - the game reads it with: %s" % first.decoder)
    for line in describe(first):
        print("    " + line)
    if play and pygame is not None:
        print("    playing it (4 seconds at most) ...")
        sound = pygame.mixer.Sound(buffer=np.ascontiguousarray(first.samples).tobytes())
        channel = sound.play()
        pygame.time.wait(int(min(4.0, first.seconds) * 1000) + 100)
        if channel is not None:
            channel.stop()
    return True


def main(argv):
    ap = argparse.ArgumentParser(description="Can the MP3 channels play this file?")
    ap.add_argument("files", nargs="+", help="sound files (.mp3 .ogg .wav .flac)")
    ap.add_argument("--play", action="store_true", help="also play each file (what the game would play)")
    args = ap.parse_args(argv[1:])
    pygame = open_mixer()
    results = [check_one(path, pygame, args.play) for path in args.files]
    print()
    print("%d of %d files can be played" % (sum(results), len(results)))
    return 0 if all(results) else 1


if __name__ == "__main__":
    sys.exit(main(sys.argv))
