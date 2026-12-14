"""Random-input run over the whole level: crashes that the targeted checks never reach.

    python tests/fuzz_run.py                  every placed object, 700 frames each
    python tests/fuzz_run.py 200              200 frames each
    python tests/fuzz_run.py 700 --sound      the same, and every frame's sound commands also go through the real sound
                                              driver and chips (audio/), as the audio player would do it

For each of the (different) places an object stands, Sonic starts next to it and a random set of buttons is held for the
given number of frames (it changes every 12 frames; the game is drawn now and then).  It reports every exception and every
sound command the sound driver or the chips did not like, and at the end which sounds the run made the game play.
The numbers are seeded: the same run happens every time.
"""
import collections
import os
import random
import sys
import time
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
import object_checks as oc  # noqa: E402   (installs the fake pygame, builds the Game)
import fake_pygame as fp  # noqa: E402
from audio import ids  # noqa: E402

KEYS = [fp.K_LEFT, fp.K_RIGHT, fp.K_UP, fp.K_DOWN, fp.K_SPACE]


class CountingAudio:
    """An audio player with no thread and no speakers.  It counts the sound commands of the game and, with `engine`, runs
    the sound driver and the chips on every frame's commands at once (the audio player does the same in its own process)."""
    alive = True
    error = ""
    stats = {}

    def __init__(self, engine=False):
        self.engine = None
        if engine:
            from audio.data import SoundLibrary
            from audio.player import AudioEngine
            self.engine = AudioEngine(SoundLibrary.load(os.path.join(HERE, "..", "assets", "audio")))
        self.frames = 0
        self.peak = 0
        self.seen = collections.Counter()
        self.lengths_ok = True

    def send(self, ops):
        for op in ops:
            self.seen[op[:2] if op[0] in ("play", "special") else op[:1]] += 1
        if self.engine is not None:
            pcm = self.engine.step(ops)
            self.frames += 1
            self.lengths_ok &= pcm.shape == (735, 2)
            self.peak = max(self.peak, int(abs(pcm.astype("int32")).max()))

    def poll(self):
        pass

    def set_volume(self, volume):
        pass

    def close(self):
        pass


def main(argv):
    frames_each = int(argv[1]) if len(argv) > 1 and argv[1].isdigit() else 700
    with_sound = "--sound" in argv
    w = oc.scene(0x2A8, 0xCC)
    starts = sorted({(e.x, e.y) for e in w.level.objects})
    random.seed(1234)
    fails = {}
    frames_run = 0
    crashed = 0
    g = oc.GAME
    real_draw = g.draw
    g.draw = lambda: None                                     # (the picture is made every 25th frame)
    audio = CountingAudio(engine=with_sound)
    t0 = time.time()
    for x, y in starts:
        w = oc.scene(x - 0x40 + random.randint(-0x20, 0x20), max(y - 0x30, 0x20))
        g.audio = audio
        held = set()
        f = 0
        try:
            for f in range(frames_each):
                if f % 12 == 0:
                    held = {k for k in KEYS if random.random() < (0.55 if k == fp.K_RIGHT else 0.25)}
                fp.PRESSED.clear()
                fp.PRESSED.update(held)
                g.tick()
                frames_run += 1
                if f % 25 == 0:
                    real_draw()
        except Exception:
            tb = traceback.format_exc().strip().splitlines()
            key = tb[-1][:110] + " @ " + (tb[-3].strip()[:90] if len(tb) > 3 else "")
            fails.setdefault(key, []).append((hex(x), hex(y), f))
            crashed += 1
    g.draw = real_draw
    print("%d starts, %d frames in %.0f s; %d runs crashed" % (len(starts), frames_run, time.time() - t0, crashed))
    for key, where in fails.items():
        print(len(where), "x", key, where[:3])
    names = {}
    for name, entry in ids.SOUNDS.items():
        if entry is not None:
            names.setdefault(("play" if entry[0] == ids.QUEUE_NORMAL else "special", entry[1]), []).append(name)
    print("commands the game gave the sound driver:")
    for key, n in sorted(audio.seen.items(), key=str):
        label = "%s $%02X" % key if len(key) == 2 else key[0]
        print("   %-14s %7d   %s" % (label, n, "/".join(names.get(key, []))))
    if with_sound:
        print("sound driver + chips: %d frames of audio, peak %d of 32767, every block the right size: %s" % (
            audio.frames, audio.peak, audio.lengths_ok))
    return 1 if fails or (with_sound and not audio.lengths_ok) else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
