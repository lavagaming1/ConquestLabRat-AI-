"""The YM2612: the FM sound chip of the Mega Drive (six channels, four "operators" each).

What it does, in plain words
    An FM channel makes a note by chaining four sine-wave generators ("operators").  Each operator has
      * a pitch (frequency number + octave, times a multiplier, plus a tiny detune),
      * a volume envelope (attack -> decay -> sustain -> release, driven by the key on/off the sound driver sends),
      * a "total level" (how quiet it is).
    Some operators are "modulators": instead of being heard they bend the phase of the next operator, which is what
    gives FM its metallic / bell / bass sounds.  The "algorithm" (0-7) says who modulates whom and which operators
    are "carriers" (the ones you hear).  Operator 1 can also modulate itself ("feedback").
    Channel 6 can be switched into DAC mode ($2B bit 7): then it plays 8-bit samples instead (the drums).

How this file works
    The sound driver (audio/smps.py) calls write(part, register, value) - the same writes the 68000 did - and the
    mixer calls render(n) to get the next n samples.  The chip's own sample rate is 53267 Hz (clock / 144).
    Real hardware calculates one sample at a time; a Python loop of that kind would be far too slow, so render()
    calculates a whole block at once with numpy.  The only part that cannot be done that way is the feedback of
    operator 1 (each sample depends on the previous ones): that is a small plain loop.
    The tables and formulas are the well-known integer model of the chip (the one the Mega Drive emulator
    "Genesis Plus GX" uses, which was checked against real hardware), so the sound is the chip's, not an imitation.
    tests/ym2612_reference.py is the same chip written the slow, obvious way (one sample at a time); the tests check
    that this fast version gives exactly the same numbers.

What is NOT emulated (the Sonic sound driver never uses it)
    the low frequency oscillator ($22: vibrato/tremolo by the chip), the two timers, channel 3 "special mode" and CSM,
    the SSG-EG envelope shapes ($90-$9E), and the "ladder" distortion of the real 9-bit DAC.
"""
import math

import numpy as np

CHIP_CLOCK = 7670454                    # NTSC Mega Drive: master clock / 7
CHIP_RATE = CHIP_CLOCK / 144.0          # the chip makes one sample every 144 clocks: 53267 Hz

# ----------------------------------------------------------------------------------------------------------
# Tables (built when the file is imported)
# ----------------------------------------------------------------------------------------------------------
ENV_STEP = 128.0 / 1024                 # the size of one envelope step
TL_RES_LEN = 256
TL_TAB_LEN = 13 * 2 * TL_RES_LEN        # 6656: a (volume + sine) index at or beyond this is silence
TL_PAD = 24576                          # the table is padded with zeros so a lookup never goes out of range
ENV_QUIET = TL_TAB_LEN >> 3             # 832: an operator with an attenuation of at least this makes no sound

# the states of an operator's envelope (higher = earlier in the note)
EG_OFF, EG_REL, EG_SUS, EG_DEC, EG_ATT = 0, 1, 2, 3, 4


def _make_exp_table():
    """Attenuation -> amplitude (the chip's 'power' table).  Index = 2 * level + sign, every 256 levels halve the sound."""
    table = np.zeros(TL_PAD, dtype=np.int32)
    for x in range(TL_RES_LEN):
        m = math.floor((1 << 16) / pow(2.0, (x + 1) * (ENV_STEP / 4.0) / 8.0))
        n = int(m) >> 4
        n = (n >> 1) + 1 if n & 1 else n >> 1       # round to nearest
        n <<= 2                                     # 13 bits, as in the real chip
        for i in range(13):
            table[x * 2 + i * 2 * TL_RES_LEN] = n >> i
            table[x * 2 + 1 + i * 2 * TL_RES_LEN] = -(n >> i)
    return table


def _make_sine_table():
    """One period of the chip's sine, stored as an attenuation ('logarithmic sine') with the sign in bit 0."""
    table = []
    for i in range(1024):
        m = math.sin(((i * 2) + 1) * math.pi / 1024)
        o = 8 * math.log(1.0 / m if m > 0.0 else -1.0 / m) / math.log(2.0)
        o = o / (ENV_STEP / 4)
        n = int(2.0 * o)
        n = (n >> 1) + 1 if n & 1 else n >> 1
        table.append(n * 2 + (0 if m >= 0.0 else 1))
    return table


TL_TAB = _make_exp_table()
SIN_TAB = np.array(_make_sine_table(), dtype=np.int32)
TL_LIST = TL_TAB.tolist()               # plain lists are faster than numpy for the one-sample-at-a-time feedback loop
SIN_LIST = SIN_TAB.tolist()

# Envelope generator: how much the attenuation changes at each tick, for each rate (see _make_eg_tables)
_EG_INC_ROWS = (
    (0, 1, 0, 1, 0, 1, 0, 1), (0, 1, 0, 1, 1, 1, 0, 1), (0, 1, 1, 1, 0, 1, 1, 1), (0, 1, 1, 1, 1, 1, 1, 1),   # rates 0-11
    (1, 1, 1, 1, 1, 1, 1, 1), (1, 1, 1, 2, 1, 1, 1, 2), (1, 2, 1, 2, 1, 2, 1, 2), (1, 2, 2, 2, 1, 2, 2, 2),   # rate 12
    (2, 2, 2, 2, 2, 2, 2, 2), (2, 2, 2, 4, 2, 2, 2, 4), (2, 4, 2, 4, 2, 4, 2, 4), (2, 4, 4, 4, 2, 4, 4, 4),   # rate 13
    (4, 4, 4, 4, 4, 4, 4, 4), (4, 4, 4, 8, 4, 4, 4, 8), (4, 8, 4, 8, 4, 8, 4, 8), (4, 8, 8, 8, 4, 8, 8, 8),   # rate 14
    (8, 8, 8, 8, 8, 8, 8, 8),                                                                                   # rate 15
    (16, 16, 16, 16, 16, 16, 16, 16),                                                                           # attack, rate 62-63
    (0, 0, 0, 0, 0, 0, 0, 0),                                                                                   # rate 0: never changes
)
EG_INC = [v for row in _EG_INC_ROWS for v in row]       # flat: row * 8 + (counter >> shift) & 7


def _make_eg_tables():
    """For each of the 128 'rate numbers' (2 * rate register + key scaling + 32): the row of EG_INC and how often it ticks."""
    select = [18] * 32                                  # rate 0: never
    shift = [0] * 32
    for r in range(48):                                 # rates 0-11 (in 4 sub-steps each): slower and slower ticks
        select.append(r & 3)
        shift.append(11 - (r >> 2))
    for g in range(3):                                  # rates 12, 13, 14
        for k in range(4):
            select.append(4 + 4 * g + k)
            shift.append(0)
    for k in range(4):                                  # rate 15
        select.append(16)
        shift.append(0)
    select += [16] * 32                                 # (key scaling can push the number past 63: same as rate 15)
    shift += [0] * 32
    return select, shift


EG_SELECT, EG_SHIFT = _make_eg_tables()

# sustain level register (0-15) -> attenuation.  15 is "-93 dB" (the last one jumps).
SL_TABLE = [int(db * (4.0 / ENV_STEP)) for db in (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 31)]

# detune: DT_TAB[dt & 3][key code] = extra phase increment (dt bit 2 makes it negative)
DT_TAB = (
    (0,) * 32,
    (0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 6, 6, 7, 8, 8, 8, 8),
    (1, 1, 1, 1, 2, 2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 10, 11, 12, 13, 14, 16, 16, 16, 16),
    (2, 2, 2, 2, 2, 3, 3, 3, 4, 4, 4, 5, 5, 6, 6, 7, 8, 8, 9, 10, 11, 12, 13, 14, 16, 17, 19, 20, 22, 22, 22, 22),
)

# the two low bits of the key code come from the top bits of the frequency number
FK_TABLE = (0, 0, 0, 0, 0, 0, 0, 1, 2, 3, 3, 3, 3, 3, 3, 3)

# register offset ($30 + 0, 4, 8, 12) -> operator index 0-3 (OP1, OP3, OP2, OP4: the chip's famous order)
REG_TO_OP = (0, 2, 1, 3)

# Which operators are carriers (heard) in each algorithm, see Channel render
CARRIERS = ((3,), (3,), (3,), (3,), (1, 3), (1, 2, 3), (1, 2, 3), (0, 1, 2, 3))


class Operator:
    """One of the four sine generators of a channel (the registers of the chip, plus the running state)."""
    __slots__ = ("dt", "mul", "tl", "rs", "ar", "d1r", "d2r", "rr", "sl",
                 "key", "state", "vol", "phase", "inc",
                 "ar_rate", "sh_ar", "sel_ar", "sh_d1", "sel_d1", "sh_d2", "sel_d2", "sh_rr", "sel_rr")

    def __init__(self):
        self.dt = 0             # detune (0-7)
        self.mul = 1            # multiplier x2 (the register's 0 means x0.5, stored as 1)
        self.tl = 0             # total level, already scaled to envelope units (register * 8)
        self.rs = 0             # rate scaling (0-3)
        self.ar = 0             # attack rate register (0-31)
        self.d1r = 0            # first decay rate
        self.d2r = 0            # second decay (sustain) rate
        self.rr = 0             # release rate register (0-15)
        self.sl = 0             # sustain level (attenuation where decay 1 ends)
        self.key = False
        self.state = EG_OFF
        self.vol = 1023         # the envelope: attenuation, 0 = loudest .. 1023 = silent
        self.phase = 0          # 20 bit sine position
        self.inc = 0            # how much the phase moves per sample
        self.ar_rate = 0
        self.sh_ar = self.sel_ar = self.sh_d1 = self.sel_d1 = self.sh_d2 = self.sel_d2 = 0
        self.sh_rr = self.sel_rr = 0


class Channel:
    __slots__ = ("ops", "fn", "blk", "kcode", "base_freq", "fb", "algo", "pan_l", "pan_r", "o1a", "o1b", "mem")

    def __init__(self):
        self.ops = [Operator() for _ in range(4)]
        self.fn = 0             # frequency number (11 bits)
        self.blk = 0            # block (octave, 3 bits)
        self.kcode = 0          # key code: block + 2 bits of the frequency number (used for detune and rate scaling)
        self.base_freq = 0
        self.fb = 0             # feedback of operator 1 (0-7)
        self.algo = 0
        self.pan_l = True
        self.pan_r = True
        self.o1a = 0            # the two latest outputs of operator 1 (for its feedback)
        self.o1b = 0
        self.mem = 0            # the one-sample delay of some algorithms


class YM2612:
    def __init__(self, dac_bits=9):
        self.dac_bits = dac_bits        # the real chip's DAC is 9 bits per channel
        self.reset()

    def reset(self):
        self.ch = [Channel() for _ in range(6)]
        self.regs = [bytearray(256), bytearray(256)]    # the raw registers (for the debug tools)
        self.fn_latch = 0               # $A4-$A6 write the high part of the frequency; $A0-$A2 then apply it
        self.dac_enable = False
        self.dac_value = 0
        self.eg_timer = 0               # samples since the last envelope tick (0-2)
        self.eg_cnt = 0                 # envelope tick counter
        for ch in self.ch:
            for op in ch.ops:
                self._refresh_rates(ch, op)

    # ======================================================================================================
    # registers
    # ======================================================================================================
    def write(self, part, reg, value):
        """A write to register `reg` of part 0 (channels 1-3, and the global registers) or part 1 (channels 4-6)."""
        reg &= 0xFF
        value &= 0xFF
        self.regs[part][reg] = value
        if reg < 0x30:
            if part == 0:
                self._write_global(reg, value)
            return
        c = reg & 3
        if c == 3:
            return
        ch = self.ch[c + 3 * part]
        if reg < 0xA0:
            op = ch.ops[REG_TO_OP[(reg >> 2) & 3]]
            group = reg & 0xF0
            if group == 0x30:               # DT1 / MUL
                op.dt = (value >> 4) & 7
                op.mul = (value & 15) * 2 if value & 15 else 1
                self._refresh_op_freq(ch, op)
            elif group == 0x40:             # total level
                op.tl = (value & 0x7F) << 3
            elif group == 0x50:             # rate scaling / attack rate
                op.rs = value >> 6
                op.ar = value & 0x1F
                self._refresh_rates(ch, op)
            elif group == 0x60:             # (AM) / first decay rate
                op.d1r = value & 0x1F
                self._refresh_rates(ch, op)
            elif group == 0x70:             # second decay rate
                op.d2r = value & 0x1F
                self._refresh_rates(ch, op)
            elif group == 0x80:             # sustain level / release rate
                op.sl = SL_TABLE[value >> 4]
                op.rr = value & 15
                self._refresh_rates(ch, op)
            # 0x90: SSG-EG - not emulated
            return
        group = reg & 0xFC
        if group == 0xA0:                   # frequency number, low 8 bits (applies the latched high part)
            fn = ((self.fn_latch & 7) << 8) | value
            self._set_freq(ch, fn, (self.fn_latch >> 3) & 7)
        elif group == 0xA4:                 # block and frequency number high bits (waits for the low byte)
            self.fn_latch = value & 0x3F
        elif group == 0xB0:                 # feedback / algorithm
            ch.algo = value & 7
            ch.fb = (value >> 3) & 7
        elif group == 0xB4:                 # panning (AMS/FMS are not emulated)
            ch.pan_l = bool(value & 0x80)
            ch.pan_r = bool(value & 0x40)
        # 0xA8 / 0xAC: channel 3 special mode frequencies - not emulated

    def _write_global(self, reg, value):
        if reg == 0x28:                     # key on / off
            c = value & 3
            if c == 3:
                return
            if value & 4:
                c += 3
            ch = self.ch[c]
            for bit, op_index in ((0x10, 0), (0x20, 1), (0x40, 2), (0x80, 3)):
                if value & bit:
                    self._key_on(ch.ops[op_index])
                else:
                    self._key_off(ch.ops[op_index])
        elif reg == 0x2A:                   # DAC data
            self.dac_value = (value - 0x80) << 6
        elif reg == 0x2B:                   # DAC on/off
            self.dac_enable = bool(value & 0x80)
        # 0x22 (LFO), 0x24-0x27 (timers, channel 3 mode): not emulated

    def _key_on(self, op):
        if not op.key:
            op.phase = 0                    # a new note restarts the sine
            if op.ar_rate >= 94:            # attack rate 62 or 63: instant attack
                op.vol = 0
                op.state = EG_SUS if op.sl == 0 else EG_DEC
            elif op.vol <= 0:
                op.state = EG_SUS if op.sl == 0 else EG_DEC
            else:
                op.state = EG_ATT           # the attack starts from the current level, not from silence
        op.key = True

    def _key_off(self, op):
        if op.key and op.state > EG_REL:
            op.state = EG_REL
        op.key = False

    def _set_freq(self, ch, fn, blk):
        ch.fn = fn
        ch.blk = blk
        ch.kcode = (blk << 2) | FK_TABLE[fn >> 7]
        ch.base_freq = (fn << blk) >> 1
        for op in ch.ops:
            self._refresh_op_freq(ch, op)
            self._refresh_rates(ch, op)

    def _refresh_op_freq(self, ch, op):
        detune = DT_TAB[op.dt & 3][ch.kcode]
        if op.dt & 4:
            detune = -detune
        freq = (ch.base_freq + detune) & 0x1FFFF
        op.inc = ((freq * op.mul) >> 1) & 0xFFFFF

    def _refresh_rates(self, ch, op):
        """The envelope rates depend on the rate registers AND on the pitch (key scaling): the higher the note, the faster."""
        ksr = ch.kcode >> (3 - op.rs)
        op.ar_rate = (32 + (op.ar << 1) if op.ar else 0) + ksr
        if op.ar_rate < 94:
            op.sh_ar, op.sel_ar = EG_SHIFT[op.ar_rate], EG_SELECT[op.ar_rate]
        else:
            op.sh_ar, op.sel_ar = 0, 17
        rate = (32 + (op.d1r << 1) if op.d1r else 0) + ksr
        op.sh_d1, op.sel_d1 = EG_SHIFT[rate], EG_SELECT[rate]
        rate = (32 + (op.d2r << 1) if op.d2r else 0) + ksr
        op.sh_d2, op.sel_d2 = EG_SHIFT[rate], EG_SELECT[rate]
        rate = 34 + (op.rr << 2) + ksr
        op.sh_rr, op.sel_rr = EG_SHIFT[rate], EG_SELECT[rate]

    # ======================================================================================================
    # the envelope generator
    # ======================================================================================================
    @staticmethod
    def _eg_steps(sel, sh, cs, cache):
        """The envelope change at each tick for a given rate: (increments, which ticks are active)."""
        key = (sel, sh)
        got = cache.get(key)
        if got is None:
            active = (cs & ((1 << sh) - 1)) == 0
            table = np.array(EG_INC[sel * 8:sel * 8 + 8], dtype=np.int32)
            incs = np.where(active, table[(cs >> sh) & 7], 0)
            got = cache[key] = (incs, active)
        return got

    def _run_eg(self, op, ticks, cs, cache):
        """Advance the envelope of `op` by `ticks` steps.  Returns the attenuation before the first step and after each one."""
        vol, state = op.vol, op.state
        out = np.empty(ticks + 1, dtype=np.int32)
        out[0] = vol
        pos = 0
        while pos < ticks:
            if state == EG_OFF:
                out[pos + 1:] = vol
                pos = ticks
            elif state == EG_ATT:
                if op.sel_ar == 18:                         # attack rate 0: it never starts
                    out[pos + 1:] = vol
                    pos = ticks
                    continue
                sh = op.sh_ar
                mask = (1 << sh) - 1
                base = op.sel_ar * 8
                first = int(cs[pos])
                j = pos
                while j < ticks:
                    c = first + (j - pos)
                    if not (c & mask):
                        vol += (~vol * EG_INC[base + ((c >> sh) & 7)]) >> 4
                        if vol <= 0:
                            vol = 0
                            state = EG_DEC
                            out[j + 1] = 0
                            j += 1
                            break
                    out[j + 1] = vol
                    j += 1
                pos = j
            elif state == EG_DEC:
                incs, active = self._eg_steps(op.sel_d1, op.sh_d1, cs, cache)
                vals = vol + np.cumsum(incs[pos:])
                hit = (vals >= op.sl) & active[pos:]
                if hit.any():
                    j = int(hit.argmax())
                    out[pos + 1:pos + j + 2] = vals[:j + 1]
                    vol = int(vals[j])
                    state = EG_SUS
                    pos += j + 1
                else:
                    out[pos + 1:] = vals
                    vol = int(vals[-1])
                    pos = ticks
            elif state == EG_SUS:
                incs, _ = self._eg_steps(op.sel_d2, op.sh_d2, cs, cache)
                vals = np.minimum(vol + np.cumsum(incs[pos:]), 1023)
                out[pos + 1:] = vals
                vol = int(vals[-1])
                pos = ticks
            else:                                           # EG_REL
                incs, active = self._eg_steps(op.sel_rr, op.sh_rr, cs, cache)
                vals = vol + np.cumsum(incs[pos:])
                hit = (vals >= 1023) & active[pos:]
                if hit.any():
                    j = int(hit.argmax())
                    out[pos + 1:pos + j + 1] = vals[:j]
                    out[pos + j + 1:] = 1023
                    vol = 1023
                    state = EG_OFF
                else:
                    out[pos + 1:] = vals
                    vol = int(vals[-1])
                pos = ticks
        op.vol, op.state = vol, state
        return out

    # ======================================================================================================
    # making sound
    # ======================================================================================================
    def render(self, n, dac=None):
        """The next `n` samples (at 53267 Hz) as two int32 arrays, left and right.  14 bit per channel, summed.

        `dac` (optional): the sample values the drum player produced for channel 6 while the DAC is switched on."""
        left = np.zeros(n, dtype=np.int32)
        right = np.zeros(n, dtype=np.int32)
        if n <= 0:
            return left, right
        k0 = self.eg_timer
        ticks = (k0 + n) // 3                               # the envelope generator runs every 3rd sample
        cs = np.arange(self.eg_cnt + 1, self.eg_cnt + ticks + 1, dtype=np.int64)
        which_tick = (k0 + np.arange(n)) // 3               # for each sample: how many envelope ticks came before it
        steps = np.arange(n, dtype=np.int64)
        cache = {}
        mask = ~((1 << (14 - self.dac_bits)) - 1) if self.dac_bits < 14 else -1

        for index, ch in enumerate(self.ch):
            vols = [self._run_eg(op, ticks, cs, cache) for op in ch.ops]
            silent = True
            for op, v in zip(ch.ops, vols):
                if int(v.min()) + op.tl < ENV_QUIET:
                    silent = False
                    break
            if index == 5 and self.dac_enable:
                for op in ch.ops:
                    op.phase = (op.phase + n * op.inc) & 0xFFFFF
                if dac is None:
                    out = np.full(n, self.dac_value, dtype=np.int32)
                else:
                    out = np.asarray(dac, dtype=np.int32)
                ch.o1a = ch.o1b = ch.mem = 0
            elif silent and n >= 3:
                for op in ch.ops:
                    op.phase = (op.phase + n * op.inc) & 0xFFFFF
                ch.o1a = ch.o1b = ch.mem = 0
                continue
            else:
                out = self._channel(ch, n, steps, which_tick, vols)
            out = np.clip(out, -8192, 8191) & mask          # the chip's channel output: 14 bit, then the 9 bit DAC
            if ch.pan_l:
                left += out
            if ch.pan_r:
                right += out
        self.eg_timer = (k0 + n) % 3
        self.eg_cnt += ticks
        return left, right

    @staticmethod
    def _calc(phase_idx, env8, pm):
        """One operator for a whole block: sine of (phase + modulation), made quieter by the envelope."""
        if pm is None:
            idx = phase_idx
        else:
            idx = (phase_idx + (pm >> 1)) & 1023
        return TL_TAB[env8 + SIN_TAB[idx]]

    def _channel(self, ch, n, steps, which_tick, vols):
        """Sample values of one FM channel: the four operators wired together by the algorithm."""
        ops = ch.ops
        phase = []                                  # for each operator: where in the sine it is, for each sample
        env8 = []                                   # ... and how quiet its envelope + total level makes it
        for i in range(4):
            op = ops[i]
            phase.append(((op.phase + steps * op.inc) >> 10) & 1023)
            env8.append((vols[i][which_tick] + op.tl) << 3)
            op.phase = (op.phase + n * op.inc) & 0xFFFFF

        # Operator 1 listens to its own last two outputs (feedback): that is the one thing that cannot be done for
        # the whole block at once, so it is a plain loop over the samples.
        a, b = ch.o1a, ch.o1b                       # its two latest outputs before this block
        before = b
        if ch.fb:
            shift = 10 - ch.fb
            ph = phase[0].tolist()
            e8 = env8[0].tolist()
            res = [0] * n
            sin_list, tl_list = SIN_LIST, TL_LIST
            for s in range(n):
                v = tl_list[e8[s] + sin_list[(ph[s] + ((a + b) >> shift)) & 1023]]
                a = b
                b = v
                res[s] = v
            o1 = np.array(res, dtype=np.int32)
        else:
            o1 = self._calc(phase[0], env8[0], None)
            a, b = (int(o1[n - 2]) if n >= 2 else before), int(o1[n - 1])
        ch.o1a, ch.o1b = a, b
        # whoever listens to operator 1 hears its output one sample late
        o1d = np.empty(n, dtype=np.int32)
        o1d[0] = before
        o1d[1:] = o1[:-1]
        return self._connect(ch, n, phase, env8, o1d)

    def _connect(self, ch, n, phase, env8, o1d):
        """The algorithm: who modulates whom, and the sum of the carriers (what you hear).

        Some connections have one sample of delay on the real chip (an operator that is calculated later than the one
        that reads it); `late(x, last)` is x delayed by one sample, `last` being the sample before this block."""
        calc = self._calc

        def op(i, pm):
            return calc(phase[i], env8[i], pm)

        def late(x, last):
            y = np.empty_like(x)
            y[0] = last
            y[1:] = x[:-1]
            return y

        algo = ch.algo
        mem = None
        if algo == 0:       # OP1 -> OP2 -> OP3 -> OP4
            mem = op(1, o1d)
            o3 = op(2, late(mem, ch.mem))
            out = op(3, o3)
        elif algo == 1:     # (OP1 + OP2) -> OP3 -> OP4
            mem = o1d + op(1, None)
            o3 = op(2, late(mem, ch.mem))
            out = op(3, o3)
        elif algo == 2:     # (OP1 + (OP2 -> OP3)) -> OP4
            mem = op(1, None)
            o3 = op(2, late(mem, ch.mem))
            out = op(3, o1d + o3)
        elif algo == 3:     # ((OP1 -> OP2) + OP3) -> OP4
            mem = op(1, o1d)
            o3 = op(2, None)
            out = op(3, late(mem, ch.mem) + o3)
        elif algo == 4:     # (OP1 -> OP2) + (OP3 -> OP4)
            out = op(1, o1d) + op(3, op(2, None))
        elif algo == 5:     # OP1 -> OP2, OP3 and OP4 (all three heard)
            mem = o1d
            out = op(1, o1d) + op(2, late(mem, ch.mem)) + op(3, o1d)
        elif algo == 6:     # (OP1 -> OP2) + OP3 + OP4
            out = op(1, o1d) + op(2, None) + op(3, None)
        else:               # OP1 + OP2 + OP3 + OP4
            out = o1d + op(1, None) + op(2, None) + op(3, None)
        ch.mem = int(mem[n - 1]) if mem is not None else 0
        return out
