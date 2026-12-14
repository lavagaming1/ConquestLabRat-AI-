"""The sound hardware as one object: YM2612 + SN76489 + the drum sample player, mixed to 16 bit stereo.

    mixer = Mixer(library)               # library = audio.data.SoundLibrary
    driver = Driver(mixer, library)      # audio/smps.py: the sound driver writes to the "chip" = the mixer
    ...
    driver.update()                      # one step of the music (1/60 s): a few register writes
    pcm = mixer.render_frame()           # 1/60 s of sound: a (735, 2) int16 array

The Mixer is exactly the "chip" object the driver expects (fm / psg / dac / sega), so the music code does not know it
is not talking to a real Mega Drive.

Contents
    DacPlayer       what the Z80 program "Mega PCM" did on the console: play a drum sample into the YM2612's DAC
    BoxResampler    converts a sample rate to another by averaging (the chips do not run at 44100 Hz)
    Mixer           puts it all together
    render_song()   a helper that runs the driver for some seconds and returns the audio (tools/render_song.py, tests)
"""
import numpy as np

from audio.psg import SN76489, TICK_RATE
from audio.ym2612 import CHIP_RATE, YM2612

IDLE, PLAYING, PAUSED = 0, 1, 2


class DacPlayer:
    """Mega PCM, the drum player.  On the console it is a Z80 program that reads the sample bytes and writes them to
    the YM2612 one at a time at the sample's speed.  The 68000 talks to it with ONE byte at $A01FFF:
        $81-$8D    play that drum (a new one replaces the one that is playing)
        $80        stop
        $01-$7F    pause (it goes silent and waits)
        $00        carry on after a pause (also: "nothing")
    The sample table (pitch of each drum) was exported to assets/audio/index.json."""

    def __init__(self, library, ym):
        self.ym = ym
        self.samples = {}               # sample id -> (signed samples, bytes per second)
        for sid, s in library.dac.items():
            self.samples[sid] = (self._convert(s.pcm), s.rate)
        self.sega_sample = (self._convert(library.sega.pcm), library.sega.rate) if library.sega else None
        self.reset()

    @staticmethod
    def _convert(pcm):
        """Unsigned 8 bit -> the signed 14 bit scale of the chip's output (the DAC is 9 bit: -256..255, << 5 ... << 6)."""
        return (np.frombuffer(pcm, dtype=np.uint8).astype(np.int32) - 0x80) << 6

    def reset(self):
        self.state = IDLE
        self.current = None
        self.pos = 0.0                  # position in the sample (in sample bytes, fractional)

    def command(self, cmd):
        cmd &= 0xFF
        if self.state == PAUSED:
            if cmd == 0:                # the Z80 waits for the 68000 to write 0, then redoes its DAC setup and goes on
                self.state = PLAYING
                self.ym.write(0, 0x2B, 0x80)
            return
        if cmd >= 0x81:
            sample = self.samples.get(cmd)
            if sample is not None:
                self._start(sample)
        elif cmd == 0x80:
            self.state = IDLE
            self.current = None
        elif cmd != 0 and self.state == PLAYING:
            self.state = PAUSED

    def play_sega(self):
        """The "SEGA!" chant.  On the console the 68000 itself feeds the sample to the chip in a loop (and the game
        stands still); here it simply plays like a drum."""
        if self.sega_sample is not None:
            self._start(self.sega_sample)

    def _start(self, sample):
        self.ym.write(0, 0x2B, 0x80)    # Mega PCM switches the DAC on ...
        # ... and sets the panning of channel 6 only if the sample table asks for it (none of the drums do)
        self.current = sample
        self.pos = 0.0
        self.state = PLAYING

    def render(self, n):
        """The DAC value at each of the next `n` chip samples: the sample byte that is current at that moment."""
        if self.state != PLAYING or self.current is None:
            return np.zeros(n, dtype=np.int32)
        data, rate = self.current
        step = rate / CHIP_RATE
        index = (self.pos + np.arange(n) * step).astype(np.int64)
        out = np.zeros(n, dtype=np.int32)
        end = int(np.searchsorted(index, len(data)))
        out[:end] = data[index[:end]]
        if end < n:                     # the sample is over: the player writes "silence" and waits for the next command
            self.state = IDLE
            self.current = None
        else:
            self.pos += n * step
        return out


class BoxResampler:
    """Sample rate conversion by averaging: every output sample is the average of the input signal (held between its
    samples) over the time the output sample covers.  Good enough for these chips, and exact for the sample counts."""

    def __init__(self, rate_in, rate_out):
        self.ratio = rate_in / float(rate_out)      # input samples per output sample
        self.produced = 0                           # output samples made so far
        self.base = 0                               # the absolute number of the first input sample still held
        self.buf = np.zeros(0, dtype=np.float64)

    def needed(self, n_out):
        """How many NEW input samples process() needs to make `n_out` more output samples."""
        have = self.base + len(self.buf)
        return max(0, int(np.ceil((self.produced + n_out) * self.ratio - 1e-9)) - have)

    def process(self, samples, n_out):
        buf = np.concatenate((self.buf, np.asarray(samples, dtype=np.float64)))
        edges = (self.produced + np.arange(n_out + 1)) * self.ratio - self.base
        whole = np.floor(edges).astype(np.int64)
        frac = edges - whole
        if whole[-1] > len(buf):
            raise ValueError("not enough input samples")
        total = np.concatenate(([0.0], np.cumsum(buf)))
        held = np.concatenate((buf, [0.0]))
        area = total[whole] + frac * held[whole]
        out = np.diff(area) / self.ratio
        used = int(whole[-1])
        self.buf = buf[used:]
        self.base += used
        self.produced += n_out
        return out


class Mixer:
    """YM2612 + SN76489 + drums -> 16 bit stereo at `sample_rate`, one frame (1/fps s) at a time."""

    def __init__(self, library, sample_rate=44100, fps=60, fm_gain=1.0, psg_gain=2.0, master=1.0, dac_bits=9):
        self.library = library
        self.sample_rate = sample_rate
        self.fps = fps
        self.fm_gain = fm_gain          # (a full-scale FM channel is +-8191; the output is +-32767)
        self.psg_gain = psg_gain
        self.master = master
        self.ym = YM2612(dac_bits)
        self.psg_chip = SN76489()
        self.dac_player = DacPlayer(library, self.ym)
        self.rs_left = BoxResampler(CHIP_RATE, sample_rate)
        self.rs_right = BoxResampler(CHIP_RATE, sample_rate)
        self.rs_psg = BoxResampler(TICK_RATE, sample_rate)
        self._acc = 0.0                 # for rates that do not divide by the frame rate
        self.frames = 0

    # --- what the sound driver calls (the "chip" interface of audio/smps.py) ----------------------------
    def fm(self, part, reg, value):
        self.ym.write(part, reg, value)

    def psg(self, value):
        self.psg_chip.write(value)

    def dac(self, value):
        self.dac_player.command(value)

    def sega(self):
        self.dac_player.play_sega()

    # --- making sound -----------------------------------------------------------------------------------
    def render_frame(self):
        """1/fps seconds of sound as an (n, 2) int16 array (n = 735 at 44100 Hz and 60 fps)."""
        self._acc += self.sample_rate / self.fps
        n_out = int(self._acc + 1e-9)
        self._acc -= n_out
        n_fm = self.rs_left.needed(n_out)
        n_psg = self.rs_psg.needed(n_out)
        dac = self.dac_player.render(n_fm)              # (the drum player keeps running whether the DAC is on or not)
        left, right = self.ym.render(n_fm, dac)
        psg = self.psg_chip.render(n_psg)
        l = self.rs_left.process(left, n_out) * self.fm_gain
        r = self.rs_right.process(right, n_out) * self.fm_gain
        p = self.rs_psg.process(psg, n_out) * self.psg_gain
        out = np.empty((n_out, 2), dtype=np.int16)
        gain = self.master
        out[:, 0] = np.clip((l + p) * gain, -32768, 32767)
        out[:, 1] = np.clip((r + p) * gain, -32768, 32767)
        self.frames += 1
        return out


def render_song(library, song_id, seconds, fps=60, sample_rate=44100, mixer_args=None, setup=None, events=None):
    """Run the sound driver for `seconds` and return everything it played: (n, 2) int16.

        library    audio.data.SoundLibrary
        song_id    sound id to play first (e.g. 0x98 = Arid Valley), or None
        events     {frame number: [sound ids]}: more sounds to start while it plays (sound effects ...)
        setup      a function(driver) that is called before the first frame (e.g. to point music slots at other songs)
    """
    from audio.smps import Driver
    mixer = Mixer(library, sample_rate, fps, **(mixer_args or {}))
    driver = Driver(mixer, library)
    if setup:
        setup(driver)
    driver.play(0)                      # the game starts with "stop all sound"
    driver.update()
    if song_id is not None:
        driver.play(song_id)
    chunks = []
    for frame in range(int(seconds * fps)):
        for sid in (events or {}).get(frame, ()):
            driver.play(sid)
        driver.update()
        chunks.append(mixer.render_frame())
    return np.concatenate(chunks) if chunks else np.zeros((0, 2), dtype=np.int16)
