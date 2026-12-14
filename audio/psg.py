"""The SN76489: the Mega Drive's "PSG" - three square-wave channels and one noise channel.

What it does, in plain words
    Each tone channel is a counter that counts down from a 10 bit number; every time it reaches zero the output
    flips between + and -, so a bigger number = a lower note.  The counters run at clock / 16 = 223,722 ticks a
    second ("ticks" below).  The fourth channel is noise: a 16 bit shift register ("LFSR") that is shifted at one
    of three fixed speeds (or at the speed of tone channel 3), either with random-looking feedback ("white
    noise") or with a repeating pattern ("periodic noise").  Every channel has a 4 bit volume in 2 dB steps
    (0 = loudest, 15 = off).

How this file works
    The sound driver calls write(value) - one byte at a time, exactly what the 68000 sent to the chip - and the
    mixer calls render(ticks) to get the output for the next `ticks` counter ticks.  A block is calculated with
    numpy: "when does each counter flip?" is simple arithmetic, so no per-tick loop is needed (only the noise
    register is stepped one shift at a time - there are at most ~120 shifts in 1/60 s).
    The output is a sum of the four channels at the tick rate; the mixer (audio/mixer.py) then averages it down
    to the sound card's rate.  The waves are -1/+1 around zero (the real chip is 0/+1 - the difference is a
    constant that the speaker does not play, but it would make every volume change click).
"""
import numpy as np

PSG_CLOCK = 3579545                     # NTSC Mega Drive: the Z80 clock
TICK_RATE = PSG_CLOCK / 16.0            # 223,722 counter ticks per second

# volume register (0 = loudest) -> output size (about -2 dB per step, 15 = silent)
VOLUME = (1516, 1205, 957, 760, 603, 479, 381, 303, 240, 191, 152, 120, 96, 76, 60, 0)

NOISE_PERIODS = (0x10, 0x20, 0x40)      # how often the noise register is clocked (in ticks), for noise setting 0, 1, 2


class SN76489:
    def __init__(self):
        self.reset()

    def reset(self):
        self.tone = [0, 0, 0]           # the three 10 bit tone numbers
        self.atten = [15, 15, 15, 15]   # volume registers of tone 1-3 and noise (15 = off)
        self.noise = 0                  # noise register: bit 2 = white (1) or periodic (0); bits 0-1 = speed
        self.lfsr = 0x8000              # the noise shift register
        self.latch_channel = 0
        self.latch_volume = False
        self.counter = [1, 1, 1]        # ticks until each tone channel flips
        self.polarity = [1, 1, 1]
        self.noise_counter = 1
        self.noise_flip = 1             # the noise channel's own flip-flop; the register shifts when it rises

    # ======================================================================================================
    def write(self, value):
        """One byte to the chip.  1cctdddd = latch channel c, type t (1 = volume), low 4 bits of the data;
        0-dddddd = more data for the channel that was latched last."""
        value &= 0xFF
        if value & 0x80:
            self.latch_channel = (value >> 5) & 3
            self.latch_volume = bool(value & 0x10)
            data = value & 0x0F
            if self.latch_volume:
                self.atten[self.latch_channel] = data
            elif self.latch_channel == 3:
                self._set_noise(data & 7)
            else:
                self.tone[self.latch_channel] = (self.tone[self.latch_channel] & 0x3F0) | data
        else:
            if self.latch_volume:
                self.atten[self.latch_channel] = value & 0x0F
            elif self.latch_channel == 3:
                self._set_noise(value & 7)
            else:
                self.tone[self.latch_channel] = (self.tone[self.latch_channel] & 0x00F) | ((value & 0x3F) << 4)

    def _set_noise(self, value):
        self.noise = value
        self.lfsr = 0x8000              # writing the noise register restarts the shift register

    # ======================================================================================================
    def render(self, ticks):
        """The output of the next `ticks` counter ticks: an int32 array (sum of the channels, + and -)."""
        out = np.zeros(ticks, dtype=np.int32)
        if ticks <= 0:
            return out
        t = np.arange(1, ticks + 1, dtype=np.int64)
        for i in range(3):
            period = max(self.tone[i], 1)
            c = self.counter[i]
            flips = np.maximum((t - c + period) // period, 0)      # how many times the output has flipped by tick t
            total = int(flips[-1])
            if self.tone[i] > 1 and VOLUME[self.atten[i]]:
                sign = 1 - 2 * ((flips + (0 if self.polarity[i] > 0 else 1)) & 1)
                out += (sign * VOLUME[self.atten[i]]).astype(np.int32)
            # where the counter and the output are afterwards
            self.counter[i] = c + total * period - ticks if total else c - ticks
            if total & 1:
                self.polarity[i] = -self.polarity[i]
        self._render_noise(out, ticks)
        return out

    def _render_noise(self, out, ticks):
        rate = self.noise & 3
        period = NOISE_PERIODS[rate] if rate < 3 else max(self.tone[2], 1)
        white = bool(self.noise & 4)
        bit = self.lfsr & 1
        events = []                     # (tick, new output bit) every time the register shifts
        tick = self.noise_counter
        flip = self.noise_flip
        lfsr = self.lfsr
        while tick <= ticks:
            flip ^= 1
            if flip:                    # rising edge: shift the register
                feedback = (bin(lfsr & 0x0009).count("1") & 1) if white else (lfsr & 1)
                lfsr = (lfsr >> 1) | (feedback << 15)
                events.append((tick, lfsr & 1))
            tick += period
        self.noise_counter = tick - ticks
        self.noise_flip = flip
        self.lfsr = lfsr
        volume = VOLUME[self.atten[3]]
        if not volume:
            return
        wave = np.empty(ticks, dtype=np.int32)
        start = 0
        current = bit
        for tick, new_bit in events:
            wave[start:tick - 1] = current
            start = tick - 1
            current = new_bit
        wave[start:] = current
        out += (wave * 2 - 1) * volume
