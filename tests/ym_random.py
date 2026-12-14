"""Random YM2612 programs, run on the fast chip (audio/ym2612.py) and the textbook chip (tests/ym2612_reference.py) at the same
time.  `run(seed, blocks)` returns True when every output sample and every internal state (envelope level / phase / feedback
memory of all 24 operators) stayed identical.

    python tests/ym_random.py 0 20 60        (seeds 0-19, 60 blocks each)
"""
import os
import random
import sys

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
from audio.ym2612 import YM2612  # noqa: E402
from ym2612_reference import ReferenceYM2612  # noqa: E402

CARRIERS = {0: (3,), 1: (3,), 2: (3,), 3: (3,), 4: (1, 3), 5: (1, 2, 3), 6: (1, 2, 3), 7: (0, 1, 2, 3)}


def setup(rng, chips, ci):
    """A random instrument on channel `ci` (0-5)."""
    part, c = divmod(ci, 3)

    def w(reg, val):
        for chip in chips:
            chip.write(part, reg, val)
    algo = rng.randrange(8)
    w(0xB0 + c, (rng.randrange(8) << 3) | algo)
    w(0xB4 + c, rng.choice([0xC0, 0xC0, 0x80, 0x40, 0x00]))
    for opi, off in enumerate((0, 8, 4, 12)):            # OP1, OP2, OP3, OP4
        w(0x30 + c + off, (rng.randrange(8) << 4) | rng.randrange(16))
        tl = rng.randrange(0, 20) if opi in CARRIERS[algo] else rng.randrange(0, 60)
        w(0x40 + c + off, tl)
        w(0x50 + c + off, (rng.randrange(4) << 6) | rng.choice([31, 31, rng.randrange(32)]))
        w(0x60 + c + off, rng.randrange(32))
        w(0x70 + c + off, rng.choice([0, rng.randrange(32)]))
        w(0x80 + c + off, (rng.randrange(16) << 4) | rng.randrange(16))


def freq(rng, chips, ci):
    part, c = divmod(ci, 3)
    fn = rng.randrange(0x100, 0x7FF)
    blk = rng.randrange(8)
    for chip in chips:
        chip.write(part, 0xA4 + c, (blk << 3) | (fn >> 8))
        chip.write(part, 0xA0 + c, fn & 0xFF)


def keyon(rng, chips, ci, on):
    v = ci if ci < 3 else ci + 1
    val = (0xF0 if on else 0x00) | v
    if on and rng.random() < 0.2:
        val = (rng.randrange(16) << 4) | v                # some operators only
    for chip in chips:
        chip.write(0, 0x28, val)


def run(seed, blocks):
    rng = random.Random(seed)
    fast, ref = YM2612(), ReferenceYM2612()
    chips = [fast, ref]
    for ci in range(6):
        setup(rng, chips, ci)
        freq(rng, chips, ci)
    if rng.random() < 0.5:
        for chip in chips:
            chip.write(0, 0x2B, 0x80)
    for f in range(blocks):
        for ci in range(6):
            r = rng.random()
            if r < 0.15:
                keyon(rng, chips, ci, False)
            if r > 0.7:
                freq(rng, chips, ci)
            if 0.35 < r < 0.5:
                keyon(rng, chips, ci, False)
                keyon(rng, chips, ci, True)
            if r > 0.93:
                setup(rng, chips, ci)
        n = rng.choice([1, 2, 3, 4, 5, 7, 100, 296, 887, 888, 889])
        dac = None
        if fast.dac_enable and rng.random() < 0.5:
            dac = np.array([rng.randrange(-8000, 8000) for _ in range(n)], dtype=np.int32)
        lf, rf = fast.render(n, dac)
        lr, rr = ref.render(n, dac)
        if not (np.array_equal(lf, lr) and np.array_equal(rf, rr)):
            print("MISMATCH seed", seed, "block", f, "n", n)
            return False
        for ci in range(6):
            a, b = fast.ch[ci], ref.ch[ci]
            for k in range(4):
                oa, ob = a.ops[k], b.ops[k]
                if (oa.vol, oa.state, oa.phase) != (ob.vol, ob.state, ob.phase):
                    print("STATE MISMATCH seed", seed, "block", f, "channel", ci, "operator", k)
                    return False
            if (a.o1a, a.o1b, a.mem) != (b.o1a, b.o1b, b.mem):
                print("FEEDBACK STATE MISMATCH seed", seed, "block", f, "channel", ci)
                return False
    return True


if __name__ == "__main__":
    first, count, blocks = int(sys.argv[1]), int(sys.argv[2]), int(sys.argv[3])
    good = all([run(seed, blocks) for seed in range(first, first + count)])
    print("ALL OK" if good else "FAILED")
