"""Plays the real game loop for a few seconds with `--record-sound`, the audio in a real second process, and checks the WAV.

    python tests/record_run.py                  (about 6 seconds, needs numpy; no window, no sound card)

It is the whole chain from `Game.tick()` to a file: the game says "play $A0" -> game/sound.py -> main.py -> the audio player ->
its own process -> the driver and the chips -> the mixer -> a WAV file.  (The step to the speakers, pygame.mixer, is the one
thing it does not run.)
"""
import os
import sys
import tempfile
import time
import wave

HERE = os.path.dirname(os.path.abspath(__file__))


def run():
    sys.path.insert(0, os.path.join(HERE, ".."))
    sys.path.insert(0, HERE)
    import fake_pygame as fp
    sys.modules["pygame"] = fp
    import numpy as np
    import main

    out = os.path.join(tempfile.mkdtemp(), "record.wav")
    sys.argv = ["main.py", "--record-sound", out]
    g = main.Game()
    g.start_audio()
    assert g.audio.alive, "the audio player did not start"
    t0 = time.time()
    frames = 0
    while time.time() - t0 < 5.0:
        if frames == 90:
            fp.PRESSED.add(fp.K_SPACE)                    # a jump
        if frames == 100:
            fp.PRESSED.discard(fp.K_SPACE)
        g.tick()
        frames += 1
    stats = dict(g.audio.stats)
    g.audio.close()
    with wave.open(out, "rb") as wav:
        n = wav.getnframes()
        pcm = np.frombuffer(wav.readframes(n), dtype="<i2")
        info = (wav.getnchannels(), wav.getframerate(), n / float(wav.getframerate()))
    peak, rms = int(np.abs(pcm).max()), float(np.sqrt(np.mean(pcm.astype(np.float64) ** 2)))
    print("game frames: %d, song: %s, underruns: %s, restarts: %s" % (frames, stats.get("song"), stats.get("underruns"), stats.get("restarts")))
    print("WAV: %d channels, %d Hz, %.2f s, peak %d, rms %.0f" % (info[0], info[1], info[2], peak, rms))
    assert info[0] == 2 and info[1] == 44100 and 4.0 < info[2] < 6.0, info
    assert stats.get("song") == "MusicAVZ" and stats.get("underruns") == 0 and not stats.get("error")
    assert 2000 < peak <= 32767 and rms > 500, "the song should be audible"
    print("ok")


if __name__ == "__main__":                                # (needed: the audio process is started with "spawn")
    run()
