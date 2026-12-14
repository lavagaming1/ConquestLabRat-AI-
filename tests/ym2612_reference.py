"""The YM2612 written the slow, obvious way: ONE SAMPLE AT A TIME, like the real chip does it.

audio/ym2612.py makes the same sound with numpy, a whole block of samples at once (fast enough for real time).
This file is the "textbook" version: it is easy to read (and to learn FM synthesis from), far too slow to play
music, and the tests use it to prove that the fast version gives exactly the same numbers.

It inherits the register handling from audio/ym2612.py (the two share the tables and the register decoding) and
replaces only render(): the part that makes samples.
"""
import os
import sys

sys.path.insert(0, os.path.join(os.path.dirname(os.path.abspath(__file__)), ".."))
from audio.ym2612 import (ENV_QUIET, EG_ATT, EG_DEC, EG_INC, EG_OFF, EG_REL, EG_SUS, SIN_LIST, TL_LIST,  # noqa: E402
                          YM2612)


class ReferenceYM2612(YM2612):
    def render(self, n, dac=None):
        left = [0] * n
        right = [0] * n
        mask = ~((1 << (14 - self.dac_bits)) - 1) if self.dac_bits < 14 else -1
        for s in range(n):
            for index, ch in enumerate(self.ch):
                if index == 5 and self.dac_enable:
                    out = self.dac_value if dac is None else int(dac[s])
                else:
                    out = self._channel_sample(ch)
                out = max(-8192, min(8191, out)) & mask
                if ch.pan_l:
                    left[s] += out
                if ch.pan_r:
                    right[s] += out
            # after the sample: the sines move on ...
            for ch in self.ch:
                for op in ch.ops:
                    op.phase = (op.phase + op.inc) & 0xFFFFF
            # ... and every third sample the envelopes take a step
            self.eg_timer += 1
            if self.eg_timer == 3:
                self.eg_timer = 0
                self.eg_cnt += 1
                for ch in self.ch:
                    for op in ch.ops:
                        self._eg_tick(op)
        import numpy as np
        return np.array(left, dtype=np.int32), np.array(right, dtype=np.int32)

    @staticmethod
    def _op(op, pm):
        """One operator: sine of (phase + modulation), attenuated by its envelope and total level."""
        env = op.vol + op.tl
        if env >= ENV_QUIET:
            return 0
        idx = ((op.phase >> 10) + (pm >> 1)) & 1023
        return TL_LIST[(env << 3) + SIN_LIST[idx]]

    def _channel_sample(self, ch):
        o1, o2, o3, o4 = ch.ops
        m2 = c1 = c2 = mem = 0
        # the signal that went through the "memory" last sample comes back now (algorithm dependent)
        if ch.algo in (0, 1, 2, 5):
            m2 = ch.mem
        elif ch.algo == 3:
            c2 = ch.mem
        carrier = 0

        # operator 1: feedback from its last two outputs; what the others hear of it is one sample old
        fb_in = ch.o1a + ch.o1b
        ch.o1a = ch.o1b
        old = ch.o1a
        ch.o1b = 0
        env = o1.vol + o1.tl
        if env < ENV_QUIET:
            idx = ((o1.phase >> 10) + ((fb_in >> (10 - ch.fb)) if ch.fb else 0)) & 1023
            ch.o1b = TL_LIST[(env << 3) + SIN_LIST[idx]]

        algo = ch.algo
        if algo == 0:
            c1 += old
            m2_out = self._op(o3, m2)
            c2 += m2_out
            mem += self._op(o2, c1)
            carrier += self._op(o4, c2)
        elif algo == 1:
            mem += old
            m2_out = self._op(o3, m2)
            c2 += m2_out
            mem += self._op(o2, c1)
            carrier += self._op(o4, c2)
        elif algo == 2:
            c2 += old
            c2 += self._op(o3, m2)
            mem += self._op(o2, c1)
            carrier += self._op(o4, c2)
        elif algo == 3:
            c1 += old
            c2 += self._op(o3, m2)
            mem += self._op(o2, c1)
            carrier += self._op(o4, c2)
        elif algo == 4:
            c1 += old
            c2 += self._op(o3, m2)
            carrier += self._op(o2, c1)
            carrier += self._op(o4, c2)
        elif algo == 5:
            mem = c1 = c2 = old
            carrier += self._op(o3, m2)
            carrier += self._op(o2, c1)
            carrier += self._op(o4, c2)
        elif algo == 6:
            c1 += old
            carrier += self._op(o3, m2)
            carrier += self._op(o2, c1)
            carrier += self._op(o4, c2)
        else:
            carrier += old
            carrier += self._op(o3, m2)
            carrier += self._op(o2, c1)
            carrier += self._op(o4, c2)
        ch.mem = mem if algo in (0, 1, 2, 3, 5) else 0
        return carrier

    def _eg_tick(self, op):
        """One step of the envelope generator (what the chip does for every operator every third sample)."""
        c = self.eg_cnt
        state = op.state
        if state == EG_ATT:
            if not (c & ((1 << op.sh_ar) - 1)):
                op.vol += (~op.vol * EG_INC[op.sel_ar * 8 + ((c >> op.sh_ar) & 7)]) >> 4
                if op.vol <= 0:
                    op.vol = 0
                    op.state = EG_DEC
        elif state == EG_DEC:
            if not (c & ((1 << op.sh_d1) - 1)):
                op.vol += EG_INC[op.sel_d1 * 8 + ((c >> op.sh_d1) & 7)]
                if op.vol >= op.sl:
                    op.state = EG_SUS
        elif state == EG_SUS:
            if not (c & ((1 << op.sh_d2) - 1)):
                op.vol += EG_INC[op.sel_d2 * 8 + ((c >> op.sh_d2) & 7)]
                if op.vol >= 1023:
                    op.vol = 1023
        elif state == EG_REL:
            if not (c & ((1 << op.sh_rr) - 1)):
                op.vol += EG_INC[op.sel_rr * 8 + ((c >> op.sh_rr) & 7)]
                if op.vol >= 1023:
                    op.vol = 1023
                    op.state = EG_OFF
