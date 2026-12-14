"""The "listening from underwater" effect: a low-pass filter on everything that is heard.

    water = Underwater(44100, cutoff=800, fade=0.2)
    water.on = True                      # the flag: from now on everything is muffled (fading in over `fade` seconds)
    heard = water.process(block)         # block: float32 (n, 2); returns the filtered block

Under water the high sounds die first and only the low rumble gets through.  That is a low-pass filter: it lets frequencies
below the cutoff pass and cuts the ones above.  This one is a 4th-order Butterworth (-24 dB per octave, no bump at the
cutoff): at 800 Hz the sound is 3 dB quieter, at 1600 Hz about 24 dB quieter, at 3200 Hz about 48 dB quieter.

How it is made without a filter library (numpy is all the game needs)
    A filter like this normally runs one sample at a time, each output using the one before - fine in assembly, far too slow in
    Python (44100 loops a second, twice).  But the filter's reaction to one single click (its "impulse response") dies away
    after a few milliseconds, and filtering is the same as adding up that reaction for every sample.  So the reaction is
    calculated ONCE here (`lowpass_kernel`) and every block is filtered by convolving it with numpy, in one call.  The result
    is the same filter to within about -100 dB.

Switching on and off
    The flag does not click.  `amount` glides from 0 (clear) to 1 (muffled) over `fade` seconds and the output is a mix of the
    clear and the muffled signal: `clear + amount * (muffled - clear)`.  While the effect is off and `amount` is 0 nothing is
    calculated (the block is returned as it is).
"""
import math

import numpy as np

MIN_CUTOFF = 100.0              # Hz: lower than this needs a very long kernel
ORDER = 4                       # two second-order sections


def lowpass_kernel(cutoff, rate, order=ORDER):
    """The impulse response of a Butterworth low-pass filter, as an array of float32 numbers (the "kernel").

    The filter is built from second-order sections (biquads, the formulas of the well-known "Audio EQ Cookbook") with the
    quality factors that make a Butterworth filter flat: Q = 1 / (2 sin(pi (2k - 1) / (2 order))).  The response of the
    whole chain to a single 1.0 sample is calculated by running that sample through it, one sample at a time - which is fine
    for a few hundred samples, once."""
    cutoff = min(max(float(cutoff), MIN_CUTOFF), rate * 0.45)
    sections = []
    for k in range(1, order // 2 + 1):
        q = 1.0 / (2.0 * math.sin(math.pi * (2 * k - 1) / (2.0 * order)))
        w0 = 2.0 * math.pi * cutoff / rate
        alpha = math.sin(w0) / (2.0 * q)
        a0 = 1.0 + alpha
        b1 = (1.0 - math.cos(w0)) / a0
        b0 = b1 / 2.0
        a1 = -2.0 * math.cos(w0) / a0
        a2 = (1.0 - alpha) / a0
        sections.append((b0, b1, b0, a1, a2))
    length = 4096
    signal = [0.0] * length
    signal[0] = 1.0
    for b0, b1, b2, a1, a2 in sections:             # y[n] = b0 x[n] + b1 x[n-1] + b2 x[n-2] - a1 y[n-1] - a2 y[n-2]
        x1 = x2 = y1 = y2 = 0.0
        for n in range(length):
            x0 = signal[n]
            y0 = b0 * x0 + b1 * x1 + b2 * x2 - a1 * y1 - a2 * y2
            x2, x1, y2, y1 = x1, x0, y1, y0
            signal[n] = y0
    response = np.array(signal, dtype=np.float64)
    loud = np.nonzero(np.abs(response) > 1e-5 * np.abs(response).max())[0]       # where it has died away (-100 dB)
    taps = int(min(max(loud[-1] + 1, 32), 1536))
    return response[:taps].astype(np.float32)


class Underwater:
    def __init__(self, rate=44100, cutoff=800.0, fade=0.2):
        self.rate = rate
        self.cutoff = cutoff
        self.fade = fade
        self.on = False                             # THE FLAG
        self.amount = 0.0                           # 0 = clear ... 1 = fully muffled: where the glide has got to
        self.kernel = lowpass_kernel(cutoff, rate)
        self.history = np.zeros((len(self.kernel) - 1, 2), dtype=np.float32)    # the last samples of the previous block

    def idle(self):
        """True while nothing needs calculating: the flag is off and the effect has faded out."""
        return not self.on and self.amount == 0.0

    def remember(self, block):
        """Keeps the end of `block` for the next one (a filter needs the samples just before the block it is working on)."""
        keep = len(self.history)
        self.history = np.concatenate((self.history, block))[-keep:] if keep else self.history

    def process(self, block):
        """block: float32 (n, 2).  Returns the block as it sounds under water (or `block` itself when the effect is idle)."""
        if self.idle():
            self.remember(block)
            return block
        n = len(block)
        start = self.amount
        step = 1.0 if self.fade <= 0 else n / (self.fade * self.rate)                # how far one block may glide
        goal = 1.0 if self.on else 0.0
        end = start + max(-step, min(step, goal - start))
        self.amount = end
        padded = np.concatenate((self.history, block))                              # (taps - 1 + n, 2)
        muffled = np.empty_like(block)
        for side in (0, 1):
            muffled[:, side] = np.convolve(padded[:, side], self.kernel, mode="valid")
        self.remember(block)
        if start == end == 1.0:
            return muffled
        amount = np.linspace(start, end, n + 1, dtype=np.float32)[1:, None]         # the amount of every sample of this block
        return block + amount * (muffled - block)
