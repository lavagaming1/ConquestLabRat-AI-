"""Random-input run over Arid Valley ACT 2 (stage 14): crashes that the targeted checks never reach.

    python tests/act2_fuzz_run.py

`tests/fuzz_run.py` only plays the places of the objects of Arid Valley's ACT 1, so it never meets the loop, the tunnel Sonic, the hang line or the
worm boss.  This one does, in three groups of starts (the numbers are seeded: the same run happens every time; the game is drawn now and then):

    12 starts of Act 2 as it really starts (the tunnel Sonic, all 38 objects), 1500 frames of random buttons each (they change every 12 frames)
    12 starts in the boss arena (an ordinary Sonic put next to the worm), 2500 frames each, with god mode off (even seeds) and on (odd seeds)
     6 starts of `--no-tunnel` (the ordinary Sonic, in free-fly; the free-fly is switched off at a frame of the run's own, so he falls, dies, the level starts again ...), 2500 frames each

It reports every exception (with its traceback) and ends with `0 crashed` when there was none; the exit code is 1 when something crashed.
"""
import os
import random
import sys
import time
import traceback

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)
os.chdir(ROOT)

import act2_checks as t  # noqa: E402   (installs the fake pygame)
import main  # noqa: E402
from game import input as pad  # noqa: E402

BUTTONS = [pad.LEFT, pad.RIGHT, pad.UP, pad.DOWN, pad.JUMP]


def random_buttons(rng):
    held = 0
    for b in BUTTONS:
        if rng.random() < 0.4:
            held |= b
    return held


def run_group(name, count, one_start):
    crashed = frames = 0
    for seed in range(count):
        try:
            frames += one_start(seed)
        except Exception:
            crashed += 1
            print("%s, start %d crashed:" % (name, seed))
            traceback.print_exc()
    print("  %-40s %2d starts, %6d frames, %d crashed" % (name, count, frames, crashed))
    return crashed, frames


def real_start(seed):
    rng = random.Random(seed)
    g = main.Game(level_key="avz2")
    w, held = g.world, 0
    for f in range(1500):
        if f % 12 == 0:
            held = random_buttons(rng)
        w.pad.set(held)
        w.step()
        if f % 97 == 0:
            g.renderer.draw(w)
    return 1500


def boss_arena_start(seed):
    rng = random.Random(100 + seed)
    a = t.Arena()
    try:
        w = a.w
        w.debug.god_mode = bool(seed & 1)
        for f in range(2500):
            if f % 12 == 0:
                w.pad.set(random_buttons(rng))
            w.step()
            if f % 101 == 0:
                a.g.renderer.draw(w)
            if w.sonic.dead and f % 50 == 0:
                w.sonic.x, w.sonic.y = t.PARK
    finally:
        a.close()
    return 2500


def no_tunnel_start(seed):
    rng = random.Random(200 + seed)
    g = main.Game(level_key="avz2", no_tunnel=True)
    w, held = g.world, 0
    land_at = rng.randrange(100, 1200)
    for f in range(2500):
        if f == land_at and w.debug.fly:
            g.debug.toggle_fly()                    # F1, then F
        if f % 12 == 0:
            held = random_buttons(rng)
        w.pad.set(held)
        w.step()
        if f % 101 == 0:
            g.renderer.draw(w)
    return 2500


if __name__ == "__main__":
    start = time.time()
    print("act 2 random-input run")
    crashed = frames = 0
    for name, count, fn in (("Act 2 as it starts (tunnel Sonic)", 12, real_start),
                            ("the boss arena (ordinary Sonic)", 12, boss_arena_start),
                            ("--no-tunnel (ordinary Sonic, free-fly)", 6, no_tunnel_start)):
        c, f = run_group(name, count, fn)
        crashed, frames = crashed + c, frames + f
    print("act 2 fuzz: %d starts, %d frames in %d s, %d crashed" % (30, frames, time.time() - start, crashed))
    sys.exit(1 if crashed else 0)
