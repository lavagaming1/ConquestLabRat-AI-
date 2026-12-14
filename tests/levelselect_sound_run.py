"""Plays the real game loop through the level select with the real audio process, and checks the recording.

    python tests/levelselect_sound_run.py       (about 12 seconds, needs numpy; no window, no sound card)

    a level (its song plays)  ->  L  ->  the list (silence)  ->  Enter  ->  the new level (its song again)

It is the same chain as record_run.py - the game says "play $81" -> game/sound.py -> main.py -> the audio player in its own
process -> the driver and the chips -> the mixer -> a WAV file - and it asks one question of the chain: is the list really
silent, and does the level you choose really start its own song?  (The step to the speakers, pygame.mixer, is the one thing
it does not run.)

The game is paced at 60 frames a second by the wall clock, because the audio player runs in real time on its own.  The
silence in the recording is looked for by its length, not by its place, so the few tenths of a second the audio process
needs to start do not matter.
"""
import os
import sys
import tempfile
import time
import types
import wave

HERE = os.path.dirname(os.path.abspath(__file__))
WINDOW = 0.1                                              # seconds of sound per loudness figure


def run():
    sys.path.insert(0, os.path.join(HERE, ".."))
    sys.path.insert(0, HERE)
    import fake_pygame as fp
    sys.modules["pygame"] = fp
    import numpy as np
    import main

    clock = {"t": time.perf_counter()}

    def paced(seconds):                                   # run the frames of `seconds`, 60 a second, by the wall clock
        for _ in range(int(round(seconds * 60))):
            g.tick()
            clock["t"] += 1.0 / 60.0
            late = clock["t"] - time.perf_counter()
            if late > 0:
                time.sleep(late)
            elif late < -0.5:                             # the machine is far behind: do not run a burst to catch up
                clock["t"] = time.perf_counter()

    def tap(key):                                         # one key press: down for 2 frames, up for 2 frames
        fp.EVENTS.append(types.SimpleNamespace(type=fp.KEYDOWN, key=key))
        fp.PRESSED.add(key)
        paced(2 / 60.0)
        fp.PRESSED.discard(key)
        paced(2 / 60.0)

    out = os.path.join(tempfile.mkdtemp(), "select.wav")
    sys.argv = ["main.py", "--record-sound", out]
    g = main.Game("avz1")
    g.start_audio()
    assert g.audio.alive, "the audio player did not start"

    clock["t"] = time.perf_counter()
    paced(3.0)                                            # the level: its song plays
    t_list = time.perf_counter()
    tap(fp.K_l)                                           # L: the list
    assert g.game_mode == main.GAME_MODE_LEVEL_SELECT, "L did not open the list"
    paced(2.0)                                            # the list: nothing should be heard
    for _ in range(4):
        tap(fp.K_DOWN)                                    # zone 4 (alpha)
    t_start = time.perf_counter()
    tap(fp.K_RETURN)                                      # Enter: play it
    assert g.game_mode == main.GAME_MODE_LEVEL and g.level.key == "alpha1", (g.game_mode, g.level.key)
    paced(3.0)                                            # the new level: its song again
    stats = dict(g.audio.stats)
    g.audio.close()

    with wave.open(out, "rb") as wav:
        n = wav.getnframes()
        rate = wav.getframerate()
        pcm = np.frombuffer(wav.readframes(n), dtype="<i2").astype(np.float64)
    step = int(rate * WINDOW) * 2                         # two channels, interleaved
    rms = np.array([np.sqrt(np.mean(pcm[i:i + step] ** 2)) for i in range(0, len(pcm) - step, step)])
    quiet = rms < 30
    loud = rms > 500

    best = (0, 0)                                         # the longest run of quiet windows: (length, first window)
    i = 0
    while i < len(quiet):
        if quiet[i]:
            j = i
            while j < len(quiet) and quiet[j]:
                j += 1
            best = max(best, (j - i, i))
            i = j
        else:
            i += 1
    length, first = best
    heard = t_start - t_list                              # how long the list was open, by the wall clock
    print("recording: %.2f s; quiet for %.1f s (windows %d-%d); the list was open for %.1f s; song %s, underruns %s" % (
        n / float(rate), length * WINDOW, first, first + length, heard, stats.get("song"), stats.get("underruns")))

    assert abs(length * WINDOW - heard) < 0.8, "the silence is %.1f s long but the list was open %.1f s" % (length * WINDOW, heard)
    before, after = rms[:first], rms[first + length:]
    assert len(before) >= 20 and (loud[:first].mean() > 0.8), "the first level should be audible before the list (%d windows)" % len(before)
    assert len(after) >= 20 and loud[first + length:first + length + 20].mean() > 0.8, "the level chosen in the list should play its song"
    assert stats.get("song") == "MusicAVZ" and stats.get("underruns") == 0 and not stats.get("error"), stats
    print("ok")


if __name__ == "__main__":                                # (needed: the audio process is started with "spawn")
    run()
