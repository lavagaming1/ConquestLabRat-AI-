"""Headless checks of the sound: the chips, the mixer, the sound driver (sequencer) and the player.

    python tests/audio_checks.py                 (runs every check, about a minute)
    python tests/audio_checks.py ym              (only the checks whose name contains "ym")

Nothing here needs a sound card, a window or pygame.  Sound that has to be "heard" is measured instead: the tests ask
the FFT which pitch is loudest, count writes the sound driver sends to the chips, and compare the fast YM2612 against the
slow textbook version (tests/ym2612_reference.py) sample by sample.

What these tests can NOT tell you is how it sounds.  They prove that the numbers are right (pitch, volume steps, timing,
the driver doing what the 68000 program did), not that the result is pleasant.
"""
import os
import random
import sys
import time
import types

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

from audio import ids  # noqa: E402
from audio.data import Sound, SoundLibrary  # noqa: E402
from audio.mixer import BoxResampler, DacPlayer, Mixer, render_song  # noqa: E402
from audio.player import AudioEngine, AudioPlayer, AudioPump, FakeDevice, PygameDevice, make_device, serve  # noqa: E402
from audio.psg import NOISE_PERIODS, SN76489, TICK_RATE, VOLUME  # noqa: E402
from audio.smps import AT_REST, OVERRIDDEN, PLAYING, Driver  # noqa: E402
from audio.tables import FM_FREQUENCIES, PRIORITIES  # noqa: E402
from audio.ym2612 import CHIP_RATE, DT_TAB, YM2612  # noqa: E402
from ym2612_reference import ReferenceYM2612  # noqa: E402

_LIB = [None]


def library():
    if _LIB[0] is None:
        _LIB[0] = SoundLibrary.load(os.path.join(ROOT, "assets", "audio"))
    return _LIB[0]


class RecordingChip:
    """Stands in for the sound chips and writes down what the driver sends them."""

    def __init__(self):
        self.log = []

    def fm(self, part, reg, value):
        self.log.append(("fm", part, reg, value))

    def psg(self, value):
        self.log.append(("psg", value))

    def dac(self, value):
        self.log.append(("dac", value))

    def sega(self):
        self.log.append(("sega",))

    def take(self):
        log, self.log = self.log, []
        return log


def dominant_frequency(x, rate):
    """The loudest pitch in a signal (Hz), found with an FFT and refined between the FFT bins."""
    x = np.asarray(x, dtype=np.float64)
    x = x - x.mean()
    spectrum = np.abs(np.fft.rfft(x * np.hanning(len(x))))
    k = int(np.argmax(spectrum[1:])) + 1
    delta = 0.0
    if 1 < k < len(spectrum) - 1:
        a, b, c = np.log(spectrum[k - 1:k + 2] + 1e-12)
        delta = 0.5 * (a - c) / (a - 2 * b + c)
    return (k + delta) * rate / len(x)


def ok(text):
    print("  " + text)


# ======================================================================================================================
# YM2612
# ======================================================================================================================
def ym_voice(chip, ch=0, algo=7, fb=0, mul=1, dt=0, tl=(0x7F, 0x7F, 0x7F, 0), ar=31, d1r=0, d2r=0, sl=0, rr=15,
             fn=0x400, block=4):
    """Programs one FM channel (0-2, first part) by hand: only OP4 is audible with the defaults (algorithm 7: all four
    operators are carriers, the other three are silenced with TL = 127)."""
    w = lambda reg, v: chip.write(0, reg, v)
    w(0xB0 + ch, (fb << 3) | algo)
    w(0xB4 + ch, 0xC0)
    for slot_offset, tlv in zip((0, 8, 4, 12), tl):             # OP1, OP2, OP3, OP4
        w(0x30 + ch + slot_offset, (dt << 4) | mul)
        w(0x40 + ch + slot_offset, tlv)
        w(0x50 + ch + slot_offset, ar)
        w(0x60 + ch + slot_offset, d1r)
        w(0x70 + ch + slot_offset, d2r)
        w(0x80 + ch + slot_offset, (sl << 4) | rr)
    w(0xA4 + ch, (block << 3) | (fn >> 8))
    w(0xA0 + ch, fn & 0xFF)


def check_ym_fast_equals_reference():
    """The numpy YM2612 must give EXACTLY the samples of the one-sample-at-a-time textbook version: random programs on all six
    channels (all 8 algorithms, feedback, detune, every envelope rate, key on/off at random moments, the DAC, odd block
    sizes)."""
    import ym_random as cr
    seeds = range(1000, 1030)
    for seed in seeds:
        assert cr.run(seed, 45), "fast and reference YM2612 differ (seed %d)" % seed
    ok("%d random programs x 45 blocks: every sample and every envelope / phase / feedback state identical" % len(seeds))


def check_ym_pitch_follows_hardware_formula():
    """Phase step = ((fnum << block) >> 1) * multiple, 20 bit phase, 53267 Hz chip rate."""
    for fn, block, mul in ((0x2A5, 4, 1), (0x400, 3, 2), (0x5FF, 5, 1), (0x300, 2, 0), (0x3C0, 4, 7)):
        ym = YM2612()
        ym_voice(ym, mul=mul, fn=fn, block=block)
        ym.write(0, 0x28, 0xF0)
        left, _ = ym.render(1 << 15)
        measured = dominant_frequency(left[2000:], CHIP_RATE)
        expect = ((fn << block) >> 1) * (mul if mul else 0.5) * CHIP_RATE / (1 << 20)
        assert abs(measured - expect) < max(1.0, expect * 0.004), (fn, block, mul, measured, expect)
    ok("5 notes (different fnum / block / multiple incl. x1/2): pitch within 0.4 % of the formula")


def check_ym_detune():
    """DT 1-3 raise the pitch a little (more for higher notes), DT 5-7 lower it by the same amount."""
    fn, block = 0x3A0, 4
    base = None
    for dt in (0, 1, 2, 3, 5, 6, 7):
        ym = YM2612()
        ym_voice(ym, dt=dt, fn=fn, block=block)
        ym.write(0, 0x28, 0xF0)
        left, _ = ym.render(1 << 16)
        f = dominant_frequency(left[2000:], CHIP_RATE)
        if dt == 0:
            base = f
            continue
        kcode = (block << 2) | (3 if fn >= 0x2AA else 0 if fn < 0x20 else 2 if fn >= 0x180 else 1)
        shift = DT_TAB[dt & 3][min(kcode, 31)] * CHIP_RATE / (1 << 20)
        expect = base + (-shift if dt & 4 else shift)
        assert abs(f - expect) < 0.5, (dt, f, expect)
    rows = np.asarray(DT_TAB)
    assert not rows[0].any() and (np.diff(rows, axis=1) >= 0).all() and (rows[1] <= rows[2]).all() and (rows[2] <= rows[3]).all()
    ok("DT 1-3 up, 5-7 down, size from DT_TAB at the note's key code; table rows rise with the key code")


def check_ym_total_level_and_envelope():
    """TL steps are 0.75 dB (8 steps = 6 dB = half the amplitude); key off lets the note die away; a slow decay lowers it."""
    peaks = []
    for tl in (0, 8, 16):
        ym = YM2612()
        ym_voice(ym, tl=(0x7F, 0x7F, 0x7F, tl))
        ym.write(0, 0x28, 0xF0)
        left, _ = ym.render(8000)
        peaks.append(int(np.abs(left[2000:]).max()))
    assert abs(peaks[1] / peaks[0] - 0.5) < 0.03 and abs(peaks[2] / peaks[0] - 0.25) < 0.03, peaks
    ym = YM2612()
    ym_voice(ym, rr=10)
    ym.write(0, 0x28, 0xF0)
    ym.render(4000)
    ym.write(0, 0x28, 0x00)
    tail, _ = ym.render(53000)
    assert np.abs(tail[-2000:]).max() == 0 and np.abs(tail[:200]).max() > 100, "key off must release to silence"
    ym = YM2612()
    ym_voice(ym, d1r=14, sl=15)                # decays from the peak ... to the sustain level (SL 15 = the lowest)
    ym.write(0, 0x28, 0xF0)
    early, _ = ym.render(3000)
    ym.render(40000)
    late, _ = ym.render(3000)
    assert np.abs(late).max() < np.abs(early).max() * 0.2, (np.abs(early).max(), np.abs(late).max())
    ok("TL: 8 steps = half amplitude (%s); key off dies away to 0; decay with SL 15 drops below 20 %%" % peaks)


def check_ym_pan_dac_and_silence():
    ym = YM2612()
    left, right = ym.render(500)
    assert not left.any() and not right.any(), "a new chip is silent"
    ym_voice(ym)
    ym.write(0, 0xB4, 0x80)                    # left only
    ym.write(0, 0x28, 0xF0)
    left, right = ym.render(2000)
    assert np.abs(left).max() > 1000 and not right.any(), "pan: left only"
    ym.write(0, 0xB4, 0x40)
    left, right = ym.render(2000)
    assert not left.any() and np.abs(right).max() > 1000, "pan: right only"
    ym = YM2612()
    ym.write(0, 0x2B, 0x80)                    # DAC on: channel 6 plays the sample values
    ym.write(1, 0xB6, 0xC0)
    dac = np.array([0, 1600, -1600, 3200] * 10, dtype=np.int32)
    left, right = ym.render(40, dac)
    expect = (dac.astype(np.int64) & ~31)       # 9 bit DAC: the lowest 5 bits of the 14 bit scale are dropped
    assert (left == expect).all() and (right == expect).all(), (left[:6], expect[:6])
    ok("silent when new; pan left / right; DAC replaces channel 6 with the (9 bit) sample values")


# ======================================================================================================================
# PSG
# ======================================================================================================================
def psg_tone(chip, channel, n, volume=0):
    chip.write(0x80 | (channel << 5) | (n & 0xF))
    chip.write((n >> 4) & 0x3F)
    chip.write(0x90 | (channel << 5) | volume)


def check_psg_pitch_volume_noise():
    for n in (0x0FE, 0x1AB, 0x070):
        psg = SN76489()
        psg_tone(psg, 0, n)
        out = psg.render(1 << 17)
        f = dominant_frequency(out, TICK_RATE)
        assert abs(f - TICK_RATE / (2 * n)) < TICK_RATE / (2 * n) * 0.004, (n, f)
    peaks = []
    for vol in (0, 2, 4):
        psg = SN76489()
        psg_tone(psg, 1, 0x100, vol)
        peaks.append(int(np.abs(psg.render(4000)).max()))
    assert abs(peaks[1] / peaks[0] - 0.631) < 0.03 and abs(peaks[2] / peaks[0] - 0.398) < 0.03, peaks
    assert VOLUME[15] == 0 and VOLUME[0] > VOLUME[1] > VOLUME[14]
    # noise: white noise does not repeat, periodic noise repeats after 16 shifts
    runs = {}
    for white in (0, 4):
        psg = SN76489()
        psg.write(0xE0 | white | 0)             # noise, rate 0 (every 16 ticks)
        psg.write(0xF0)                         # noise volume: loudest
        runs[white] = psg.render(20000)
    period = 2 * NOISE_PERIODS[0] * 16
    assert np.array_equal(runs[0][period:], runs[0][:-period]), "periodic noise repeats"
    assert not np.array_equal(runs[4][period:], runs[4][:-period]), "white noise does not"
    psg = SN76489()
    psg.render(5000)
    psg.write(0xE5)
    assert psg.lfsr == 0x8000, "writing the noise register restarts the shift register"
    ok("tone pitch within 0.4 % at 3 values, 2 dB per volume step, noise: periodic repeats / white does not / write resets")


# ======================================================================================================================
# the drum player, the resampler, the mixer
# ======================================================================================================================
def check_dac_player_commands():
    lib = library()
    ym = YM2612()
    dp = DacPlayer(lib, ym)
    assert not dp.render(100).any(), "idle: silence"
    sid = min(lib.dac)
    sample = lib.dac[sid]
    dp.command(sid)
    assert ym.dac_enable, "starting a drum switches the DAC on ($2B = $80)"
    out = dp.render(2000)
    step = sample.rate / CHIP_RATE
    expect = (np.frombuffer(sample.pcm, dtype=np.uint8).astype(np.int32) - 0x80) << 6
    assert (out == expect[(np.arange(2000) * step).astype(int)]).all(), "plays the sample bytes at the sample's rate"
    dp.command(0x7F)                            # pause
    assert not dp.render(100).any(), "paused: silence"
    dp.command(0x05)                            # (another non-zero byte while paused changes nothing)
    dp.command(0x00)                            # resume
    more = dp.render(100)
    assert (more == expect[(np.arange(2000, 2100) * step).astype(int)]).all(), "resumes where it stopped"
    dp.command(0x80)
    assert not dp.render(100).any(), "$80 stops"
    dp.command(sid)
    total = 0
    while dp.state == 1:
        dp.render(1000)
        total += 1000
        assert total < 400000
    assert abs(total - len(sample.pcm) / step) < 2000 and not dp.render(10).any(), "the sample ends by itself"
    ok("start / stop / pause / resume / end of sample behave like the Mega PCM commands; rate %.0f Hz" % sample.rate)


def check_resampler_is_exact():
    """Every output sample is the exact average of the input signal (each input sample held until the next) over the time the
    output sample covers - checked against the same sum done with exact fractions."""
    from fractions import Fraction
    import math
    rng = np.random.RandomState(7)
    for rate_in, rate_out in ((53267, 44100), (223722, 44100), (44100, 44100), (88200, 44100), (22050, 44100)):
        rs = BoxResampler(rate_in, rate_out)
        data = rng.randint(-8000, 8000, 30000).astype(np.float64)
        fed, outs = 0, []
        for _ in range(5):                                  # (several frames: the resampler must keep its place between them)
            need = rs.needed(735)
            outs.append(rs.process(data[fed:fed + need], 735))
            fed += need
        got = np.concatenate(outs)
        ratio = Fraction(rate_in, rate_out)
        worst = 0.0
        for k in list(range(0, 40)) + list(range(2000, 2040)) + list(range(len(got) - 40, len(got))):
            start, end = k * ratio, (k + 1) * ratio
            area = Fraction(0)
            for j in range(math.floor(start), math.ceil(end)):
                overlap = min(end, j + 1) - max(start, j)
                area += overlap * int(data[j])
            worst = max(worst, abs(float(area / ratio) - got[k]))
        assert worst < 1e-6 and abs(fed - len(got) * float(ratio)) < 2, (rate_in, worst)
    rs = BoxResampler(CHIP_RATE, 44100)
    const = rs.process(np.full(rs.needed(735), 1234.0), 735)
    assert np.abs(const - 1234.0).max() < 1e-9
    ok("5 rate pairs: 120 output samples each equal the exact fraction arithmetic (error < 1e-6); a constant stays constant")


def check_mixer_frames():
    lib = library()
    for rate in (44100, 48000, 22050):
        mixer = Mixer(lib, rate)
        sizes = [len(mixer.render_frame()) for _ in range(120)]
        assert sum(sizes) == 2 * rate and max(sizes) - min(sizes) <= 1, (rate, set(sizes))
    mixer = Mixer(lib)
    pcm = mixer.render_frame()
    assert pcm.shape == (735, 2) and pcm.dtype == np.int16 and not pcm.any()
    ok("735 samples per frame at 44100 Hz; 44100 / 48000 / 22050 Hz add up to exactly one second per 60 frames; silent at start")


# ======================================================================================================================
# the sound driver (the "sequencer")
# ======================================================================================================================
def new_driver():
    chip = RecordingChip()
    driver = Driver(chip, library())
    driver.play(0xE4)
    driver.update()
    chip.take()
    return driver, chip


def run_frames(driver, frames):
    for _ in range(frames):
        driver.update()


def sfx_track(driver, name):
    """The sound effect track that is playing `name` (None if there is none)."""
    data = library().sfx[name].data
    for t in driver.sfx:
        if t.data is data and t.control & PLAYING:
            return t
    return None


def check_sfx_ring_writes_and_speaker_alternation():
    d, chip = new_driver()
    d.play_special(0xB5)
    d.update()
    writes = chip.take()
    left = sfx_track(d, "SoundCE")
    assert left is not None and left.vc == 4, "the first ring plays the LEFT version ($CE, on FM4)"
    assert ("fm", 1, 0xB0, 4) in writes, "its voice (feedback / algorithm) is written"
    assert ("fm", 0, 0x28, 0xF4) in writes, "FM4 key on (the sound starts in the frame it was queued)"
    d.play_special(0xB5)
    run_frames(d, 3)
    right = sfx_track(d, "SoundB5")
    assert right is not None and right.vc == 5, "the next ring plays the RIGHT version ($B5, on FM5)"
    run_frames(d, 200)
    assert sfx_track(d, "SoundB5") is None and sfx_track(d, "SoundCE") is None, "both end by themselves"
    assert ("fm", 0, 0x28, 0x04) in chip.take(), "... with a key off"
    ok("ring: voice + key on / off writes, the left and right version alternate, the tracks free themselves")


def check_sfx_overrides_music_channel_and_gives_it_back():
    d, chip = new_driver()
    d.play(0x81)
    run_frames(d, 3)
    fm4 = d.music[4]                            # the music track on chip channel 4 (FM4)
    assert fm4.vc == 4 and fm4.control & PLAYING and not fm4.control & OVERRIDDEN
    d.play_special(0xB5)                        # (the first ring: the left version, which uses FM4)
    run_frames(d, 3)
    assert fm4.control & OVERRIDDEN, "the music track is muted while the effect uses its channel"
    run_frames(d, 200)
    assert not fm4.control & OVERRIDDEN and fm4.control & PLAYING, "and gets the channel back"
    ok("a sound effect takes the music's FM channel and returns it (the music voice is written back)")


def check_priority_drops_lower_sounds():
    d, chip = new_driver()
    assert PRIORITIES[0xA3 - 0x81] == 0x70 and PRIORITIES[0xAE - 0x81] == 0x60 and PRIORITIES[0xB5 - 0x81] == 0x70
    d.play_special(0xA3)                        # death (priority $70)
    d.update()
    assert d.sndprio == 0x70
    first = d.sfx[0].data
    d.play_special(0xAE)                        # priority $60: dropped
    run_frames(d, 2)
    assert d.sfx[0].data is first and d.sndprio == 0x70, "a lower priority sound is ignored"
    d.play_special(0xB5)                        # equal priority: plays
    run_frames(d, 2)
    assert any(t.data is library().sfx["SoundCE"].data for t in d.sfx), "an equal priority sound plays"
    ok("sound priorities: lower is dropped, equal plays")


def check_two_writes_in_one_frame_keep_the_last():
    """The queue is ONE byte: that is why a Robotnik monitor (sfx_HitSpikes, then sfx_Death) sounds like a normal hit."""
    d, chip = new_driver()
    d.play_special(0xA6)
    d.play_special(0xA3)
    d.update()
    assert sfx_track(d, "SoundA3") is not None and sfx_track(d, "SoundA6") is None
    ok("two PlaySfxSpecial in one frame: only the second is heard")


def check_push_blocks_repeats():
    d, chip = new_driver()
    d.play_special(0xA7)
    run_frames(d, 2)
    ptr = [t for t in d.sfx if t.control & PLAYING][0].ptr
    d.play_special(0xA7)
    run_frames(d, 1)
    assert d.f_push_playing and [t for t in d.sfx if t.control & PLAYING][0].ptr >= ptr, "the push sound is not restarted"
    ok("sfx_Push cannot restart while it is playing")


def check_spindash_pitch_rises_and_wraps():
    d, chip = new_driver()
    slot = library().sfx["SoundD1"].pitch_word
    extras = []
    for i in range(14):
        d.play_special(0xD1)
        d.update()
        extras.append(d.pitch[slot + 2])
        transposes = [t.transpose for t in d.sfx if t.control & PLAYING and t.data is library().sfx["SoundD1"].data]
        assert transposes and transposes[0] == (0xFE + d.pitch[slot + 2]) & 0xFF, "the track is transposed by the pitch"
        run_frames(d, 3)
    assert extras[:12] == list(range(12)), extras
    assert extras[12] == 0, "after 12 steps the pitch effect starts over"
    d.clear_default_pitch()
    assert not any(d.pitch[0:4]), "clr.l DefaultSoundPitch"
    ok("spin dash: pitch +1 per repeat (0..11), then back to 0: %s" % extras)


def check_pause_unpause_writes():
    d, chip = new_driver()
    d.play(0x81)
    run_frames(d, 30)
    chip.take()
    ptr = d.music[1].ptr
    d.pause()
    d.update()
    w = chip.take()
    for part in (0, 1):
        for reg in (0xB4, 0xB5, 0xB6):
            assert ("fm", part, reg, 0) in w
    assert [("fm", 0, 0x28, c) for c in (2, 6, 1, 5, 0, 4)] == [x for x in w if x[:3] == ("fm", 0, 0x28)], "6 key offs"
    assert [x for x in w if x[0] == "psg"] == [("psg", v) for v in (0x9F, 0xBF, 0xDF, 0xFF)] and ("dac", 0x7F) in w
    run_frames(d, 20)
    assert d.music[1].ptr == ptr, "the music stands still while paused"
    chip.take()
    d.unpause()
    d.update()
    w = chip.take()
    assert any(x[:3] == ("fm", 0, 0xB4) and x[3] == d.music[1].pan for x in w), "panning restored"
    run_frames(d, 30)
    assert d.music[1].ptr != ptr and d.f_pausemusic == 0, "and the music goes on"
    ok("pause: everything silenced and frozen; unpause: panning restored, music goes on")


def check_fade_out_stops_everything():
    d, chip = new_driver()
    d.play(0x81)
    run_frames(d, 30)
    d.play(0xE0)
    base = [x[3] for x in chip.take() if x[0] == "fm" and 0x40 <= x[2] < 0x50]
    run_frames(d, 3)
    ends = None
    volumes = []
    for i in range(0x28 * 4 + 20):
        d.update()
        volumes.append(d.music[1].volume)
        if not any(t.control & PLAYING for t in d.music) and ends is None:
            ends = i
    assert ends is not None and 0x28 * 3 <= ends <= 0x28 * 4 + 10, ends
    assert volumes[40] > volumes[0], "the volume drops during the fade"
    d.play_special(0xA0)
    d.update()
    assert sfx_track(d, "SoundA0") is not None, "after the fade, sound effects work again"
    ok("fade out: volume drops, all tracks stop after %d frames (about 2.6 s)" % ends)


def check_one_up_jingle_backs_up_and_restores_the_music():
    d, chip = new_driver()
    d.play(0x81)
    run_frames(d, 200)
    song = d.music[1].data
    d.play(0x88)
    d.update()
    assert d.f_1up_playing and d.backup is not None
    saved_ptr = d.backup[2][1].ptr
    d.play_special(0xA0)
    run_frames(d, 3)
    assert not any(t.control & PLAYING for t in d.sfx), "sound effects do not play over the jingle"
    for _ in range(900):
        d.update()
        if not d.f_1up_playing:
            break
    assert not d.f_1up_playing, "the jingle ends"
    assert d.music[1].data is song and d.music[1].control & PLAYING, "the interrupted song continues"
    assert d.music[1].ptr >= saved_ptr, "... where it was"
    assert d.fadein_flag, "... fading back in"
    run_frames(d, 0x28 * 3 + 10)
    assert not d.fadein_flag
    ok("1-up: music copied, jingle plays over it, the song fades back in where it stopped")


def check_loading_a_song_ends_that_frame():
    d, chip = new_driver()
    data = library().music["Music81"].data
    first = (data[10] << 8) | data[11]          # where the second track (FM1) starts
    d.play(0x81)
    d.update()
    assert d.music[1].ptr == first, "the frame that loads a song does not run its tracks"
    run_frames(d, 3)
    assert d.music[1].ptr > first
    ok("loading a song: the tracks start on the next frame")


def check_sound_slots_can_be_repointed():
    d, chip = new_driver()
    d.set_sound_slot(0xA5, "sfx_ThrownMisstle")
    d.play_special(0xA5)
    d.update()
    assert any(t.data is library().sfx["sfx_ThrownMisstle"].data for t in d.sfx)
    d.set_music_slot(0x85, "Music8C")
    d.play(0x85)
    d.update()
    assert d.music[1].data is library().music["Music8C"].data
    ok("SndDriverSndA5 / SndDriverMus85 style slots play whatever they were pointed at")


def check_every_sfx_uses_valid_channels():
    for name, snd in library().sfx.items():
        data = snd.data
        for i in range(data[3]):
            vc = data[4 + 6 * i + 1]
            assert vc in (2, 4, 5) or (vc & 0x80 and vc in (0x80, 0xA0, 0xC0)), (name, hex(vc))
    ok("all %d sound effects only use channels a sound effect may use" % len(library().sfx))


def check_every_song_plays_without_running_away():
    """Each song for four minutes (long enough to go round its loops several times): no exception, the data pointers always
    stay inside the song, and it makes writes."""
    lib = library()
    frames = 4 * 60 * 60
    names = sorted(lib.music)
    for name in names:
        chip = RecordingChip()
        d = Driver(chip, lib)
        d.play(0xE4)
        d.update()
        slot = lib.music_slots.index(name) if name in lib.music_slots else None
        if slot is None:
            d.set_music_slot(0x81, name)                 # (a song that is not in the table: through slot $81)
        d.play(0x81 + (slot or 0))                       # (the 1-up jingle needs its own id: it backs up the music it interrupts)
        writes = 0
        for _ in range(frames):
            d.update()
            for t in d.music:
                if t.control & PLAYING:
                    assert 0 <= t.ptr <= len(t.data), (name, t.ptr, len(t.data))
            writes += len(chip.log)
            chip.log.clear()
        assert writes > 50, (name, writes)
    ok("%d songs x 4 minutes of music: no exception, pointers stay inside the data" % len(names))


def check_synthetic_song_plays_the_note_it_says():
    """The whole chain with no real song in the way: a tiny song with one FM note, played by the driver into the chips and
    the mixer; the pitch the FFT finds must be the pitch the note table says."""
    lib = library()
    voice = bytes([0x07,                         # feedback 0, algorithm 7
                   0x01, 0x01, 0x01, 0x01,       # DT / MUL (x1)
                   0x1F, 0x1F, 0x1F, 0x1F,       # RS / AR (fastest attack)
                   0x00, 0x00, 0x00, 0x00,       # AM / D1R
                   0x00, 0x00, 0x00, 0x00,       # D2R
                   0x0F, 0x0F, 0x0F, 0x0F,       # SL / RR
                   0x7F, 0x7F, 0x7F, 0x00])      # TL: only OP4 is heard
    note = 0xA4
    # the song: header (6 bytes), two track entries (4 bytes each: pointer, transpose, volume), the tracks, the voice
    dac_track = bytes([0xF2])                                       # the first track is the DAC track: it just stops
    fm_track = bytes([0xEF, 0x00,                                   # smpsSetvoice 0
                      note, 0x7F,                                   # the note, 127 ticks long
                      0xF6, 0xFF, 0xFC])                            # smpsJump back to the note (relative offset -4)
    start = 6 + 2 * 4
    header = bytes([0x00, 0x00, 0x02, 0x00, 0x01, 0xFF,             # voice table (patched below), 2 FM tracks, no PSG, divider 1, tempo $FF
                    0x00, start, 0x00, 0x00,                        # DAC track
                    0x00, start + 1, 0x00, 0x00])                   # FM1 track
    data = bytearray(header) + dac_track + fm_track
    data[0:2] = bytes([len(data) >> 8, len(data) & 0xFF])           # the voice table follows the tracks
    data += voice
    lib.music["TestNote"] = Sound("TestNote", bytes(data))
    try:
        mixer = Mixer(lib)
        d = Driver(mixer, lib)
        d.play(0xE4)
        d.update()
        d.set_music_slot(0x81, "TestNote")
        d.play(0x81)
        chunks = []
        for _ in range(150):
            d.update()
            chunks.append(mixer.render_frame())
        audio = np.concatenate(chunks)[:, 0][8000:]
        word = FM_FREQUENCIES[note - 0x80]                          # (FMSetFreq: `subi.b #$80,d5` - note $81 is entry 1)
        fnum, block = word & 0x7FF, word >> 11
        expect = ((fnum << block) >> 1) * CHIP_RATE / (1 << 20)
        got = dominant_frequency(audio, 44100)
        assert abs(got - expect) < expect * 0.01, (got, expect)
    finally:
        del lib.music["TestNote"]
    ok("synthetic one-note song: driver -> YM2612 -> mixer gives %.1f Hz, the note table says %.1f Hz" % (got, expect))


def check_whole_songs_render_audibly_and_fast():
    lib = library()
    worst = 0.0
    for name in ("MusicAVZ", "MusicAVZ2", "MusicAVZ11", "MusicAVZSpeed", "Music87", "Music8C", "Music8F"):
        t = time.time()
        pcm = render_song(lib, 0x81, 8, setup=lambda d, n=name: d.set_music_slot(0x81, n))
        per_frame = (time.time() - t) / (8 * 60) * 1000
        worst = max(worst, per_frame)
        rms = np.sqrt((pcm.astype(np.float64) ** 2).mean())
        assert rms > 300 and np.abs(pcm).max() < 32767 * 0.95, (name, rms, np.abs(pcm).max())
        assert per_frame < 8, (name, per_frame)
    ok("7 songs render audibly (not silent, not clipping) at %.1f ms per frame worst case (the budget is 16.7)" % worst)


# ======================================================================================================================
# the player
# ======================================================================================================================
def play_through(pump, device, seconds, step=0.001, events=()):
    """Runs the pump against the pretend speakers for `seconds` (simulated time), sending packets at the given times."""
    events = sorted(events)
    t = 0.0
    while t < seconds:
        while events and events[0][0] <= t:
            pump.add_packet(events.pop(0)[1])
        device.advance(step)
        pump.run_once()
        t += step


def check_pump_keeps_the_speakers_fed():
    engine = AudioEngine(library())
    device = FakeDevice()
    pump = AudioPump(engine, device, chunk_frames=2)
    play_through(pump, device, 4.0, events=[(0.0, [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)])])
    heard = device.audio()
    assert pump.underruns == 0 and device.gap_samples < 200, (pump.underruns, device.gap_samples)
    assert len(heard) >= 4 * 44100 - 3000 and np.abs(heard).max() > 5000
    assert abs(len(heard) - device.submitted * 1470) < 3000
    ok("4 s of simulated playback, speakers polled every 1 ms: no underrun, %d chunks, %.2f ms per frame"
       % (pump.chunks, pump.stats()["ms_per_frame"]))


def check_pump_applies_commands_in_order_and_with_low_delay():
    engine = AudioEngine(library())
    device = FakeDevice()
    pump = AudioPump(engine, device, chunk_frames=2)
    play_through(pump, device, 0.3)
    quiet = len(device.audio())
    play_through(pump, device, 0.5, events=[(0.0, [("special", 0xB5)])])          # a ring
    heard = device.audio()[quiet:]
    first = int(np.argmax(np.abs(heard) > 100))
    delay_ms = 1000.0 * first / 44100
    assert np.abs(heard).max() > 1000 and delay_ms < 100, delay_ms
    assert engine.driver.ring_speaker == 1
    ok("a ring command is heard %.0f ms after it was sent (2-frame chunks)" % delay_ms)


def check_pump_backlog_cannot_grow():
    engine = AudioEngine(library())
    device = FakeDevice()
    pump = AudioPump(engine, device, chunk_frames=2, max_backlog=4)
    for _ in range(200):
        pump.add_packet([("special", 0xA0)])
    pump.run_once()
    assert len(pump.packets) <= 5, len(pump.packets)
    ok("200 packets at once: the pump merges them down to %d (the delay stays bounded)" % len(pump.packets))


def check_pump_survives_a_crashing_engine():
    engine = AudioEngine(library())
    device = FakeDevice()
    pump = AudioPump(engine, device, chunk_frames=2)
    pump.add_packet([("bogus",)])
    play_through(pump, device, 0.3)
    assert pump.broken and "bogus" in pump.broken, "the error is kept for the player to report"
    assert pump.stats()["error"] and device.submitted > 5 and not np.abs(device.audio()).any(), "... the stream goes on in silence"
    # with an engine factory the pump starts over with a fresh driver and the sound comes back
    device = FakeDevice()
    pump = AudioPump(AudioEngine(library()), device, chunk_frames=2, engine_factory=lambda: AudioEngine(library()))
    pump.add_packet([("bogus",)])
    play_through(pump, device, 0.1)
    pump.add_packet([("mslot", 0x81, "MusicAVZ"), ("play", 0x81)])
    play_through(pump, device, 1.0)
    assert pump.restarts == 1 and np.abs(device.audio()[-20000:]).max() > 1000, "restarted, and plays again"
    ok("a bug in the sound code is caught and reported once; the stream goes on (silent, or restarted with a new driver)")


def check_serve_loop_with_queues():
    import queue
    import threading
    commands, status = queue.Queue(), queue.Queue()
    device = FakeDevice()
    stop = threading.Event()
    thread = threading.Thread(target=serve, args=(commands, status, dict(volume=0.8)),
                              kwargs=dict(device_factory=lambda: device, library=library(), stop=stop), daemon=True)
    thread.start()
    try:
        first = status.get(timeout=10)                  # stage 13: the loop says where the songs came from, THEN that it is ready
        assert first[0] == "library" and sorted(first[1]) == ["notes", "source"] and first[1]["notes"] == [], first
        assert status.get(timeout=10) == ("ready",)
        commands.put(("ops", [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]))
        for _ in range(60):
            device.advance(0.02)
            time.sleep(0.02)
            if device.submitted > 20:
                break
        commands.put(("volume", 0.4))
        commands.put(("quit",))
        thread.join(5)
        assert not thread.is_alive() and device.submitted > 10
    finally:
        stop.set()                                      # (a failed check must not leave the loop running: the whole suite would wait for it)
        commands.put(("quit",))
    ok("serve(): says where the songs came from and that it is ready, plays what it is sent, takes a volume change, quits on request")


class StandInSound:
    """pygame.mixer.Sound(buffer=bytes): the samples of one chunk."""

    def __init__(self, buffer=None):
        assert isinstance(buffer, (bytes, bytearray)), "pygame.mixer.Sound(buffer=...) wants bytes"
        assert len(buffer) % 4 == 0, "whole stereo sample frames of 16 bit"
        self.pcm = np.frombuffer(buffer, dtype="<i2").reshape(-1, 2)


class StandInChannel:
    """pygame.mixer.Channel as far as its documentation goes: play() starts a Sound (and would cut off one that is playing),
    queue() keeps ONE Sound that starts - without a gap - when the current one ends (a second queue() replaces it; on an idle
    channel it plays at once), get_queue() is the waiting Sound or None."""

    def __init__(self):
        self.current = None                 # [sound, samples already played]
        self.waiting = None
        self.log = []                       # "play" / "queue", in the order the device used them
        self.given = []                     # the samples of every one of those calls
        self.heard = []                     # what came out of the speakers (silence while there was nothing to play)
        self.gap = 0                        # samples of that silence
        self.cut_off = 0                    # play() on a busy channel: a chunk lost
        self.replaced = 0                   # queue() over a waiting chunk: a chunk lost

    def play(self, sound):
        if self.current is not None:
            self.cut_off += 1
        self.log.append("play")
        self.given.append(sound.pcm)
        self.current, self.waiting = [sound, 0], None

    def queue(self, sound):
        self.given.append(sound.pcm)
        if self.current is None:
            self.log.append("queue (idle)")
            self.current = [sound, 0]
            return
        if self.waiting is not None:
            self.replaced += 1
        self.log.append("queue")
        self.waiting = sound

    def get_busy(self):
        return self.current is not None

    def get_queue(self):
        return self.waiting

    def advance(self, samples):
        """The sound card plays this many sample frames."""
        while samples > 0:
            if self.current is None and self.waiting is not None:
                self.current, self.waiting = [self.waiting, 0], None
            if self.current is None:
                self.gap += samples
                self.heard.append(np.zeros((samples, 2), dtype=np.int16))
                return
            sound, at = self.current
            take = min(samples, len(sound.pcm) - at)
            self.heard.append(sound.pcm[at:at + take])
            self.current[1] += take
            samples -= take
            if self.current[1] >= len(sound.pcm):
                self.current = None


class StandInMixer:
    """pygame.mixer as far as PygameDevice uses it.  `gives`: what the sound card hands back.  `old_pygame`: init() refuses the
    `allowedchanges` keyword (pygame 1.9).  `already`: a mixer that pygame.init() has opened before."""
    Sound = StandInSound

    def __init__(self, gives=(44100, -16, 2), old_pygame=False, already=None):
        self.gives, self.old_pygame, self.state = gives, old_pygame, already
        self.calls = []
        self.channels = None
        self.channel = StandInChannel()

    def pre_init(self, frequency=44100, size=-16, channels=2, buffer=512):
        self.calls.append(("pre_init", frequency, size, channels, buffer))

    def init(self, frequency=44100, size=-16, channels=2, buffer=512, **keywords):
        if self.old_pygame and keywords:
            raise TypeError("init() got an unexpected keyword argument 'allowedchanges'")
        self.calls.append(("init", frequency, size, channels, buffer, keywords.get("allowedchanges")))
        if self.state is None:
            self.state = self.gives

    def get_init(self):
        return self.state

    def quit(self):
        self.calls.append(("quit",))
        self.state = None

    def set_num_channels(self, count):
        self.channels = count

    def Channel(self, number):
        assert number == 0 and self.channels == 1, "the device uses channel 0, after asking for exactly one channel"
        return self.channel


def check_pygame_speakers_against_a_stand_in_for_pygame():
    """audio.player.PygameDevice is the one piece that needs a real sound card, and pygame is not installed here.  So pygame.mixer
    is replaced by a small model of what its documentation promises, and every line of PygameDevice runs against it: how the
    mixer is opened, how a stream is made of play() and queue(), what "wants more" and "starved" mean.  (It cannot tell whether
    the real pygame behaves like its documentation - only the game on a real computer can.)"""
    saved = sys.modules.get("pygame")
    waits = []

    def use(mixer):
        sys.modules["pygame"] = types.SimpleNamespace(mixer=mixer, time=types.SimpleNamespace(wait=waits.append))
        return mixer

    try:
        # a normal start, the way the audio process makes it
        mixer = use(StandInMixer())
        device = make_device(dict(device="pygame", rate=44100, buffer=512))
        assert isinstance(device, PygameDevice)
        assert mixer.calls == [("pre_init", 44100, -16, 2, 512), ("init", 44100, -16, 2, 512, 0)], mixer.calls
        assert mixer.channels == 1 and device.wants_more() and device.starved()
        # a stream: the first chunk is play(), the next one waits behind it with queue(), then nothing more is wanted
        pump = AudioPump(AudioEngine(library()), device, chunk_frames=2)
        pump.add_packet([("mslot", 0x81, "MusicAVZ"), ("play", 0x81)])
        channel = mixer.channel
        assert pump.run_once() and channel.log == ["play"] and device.wants_more() and not device.starved()
        assert pump.run_once() and channel.log == ["play", "queue"] and not device.wants_more()
        assert not pump.run_once(), "two chunks are ahead: nothing is made until one of them has played"
        # 4 s of the song, the sound card asking every millisecond: in order, nothing lost, no gap
        for ms in range(4000):
            channel.advance(int(44100 * (ms + 1) / 1000) - int(44100 * ms / 1000))
            pump.run_once()
        played, given = np.concatenate(channel.heard), np.concatenate(channel.given)
        assert len(played) == 4 * 44100 and np.array_equal(played, given[:len(played)]), "what was given is what was played"
        reference = AudioEngine(library())                      # the same driver and chips, run frame by frame without the device
        expected = np.concatenate([reference.step([("mslot", 0x81, "MusicAVZ"), ("play", 0x81)])] +
                                  [reference.step(()) for _ in range(len(played) // 735 - 1)])
        assert np.array_equal(played, expected), "the samples that reach the channel are exactly the ones the chips made"
        assert channel.cut_off == 0 and channel.replaced == 0 and channel.gap == 0 and pump.underruns == 0
        assert channel.log[0] == "play" and set(channel.log[1:]) == {"queue"} and np.abs(played).max() > 5000
        # the stream runs dry: the next chunk is counted as an underrun and starts the channel again with play()
        channel.advance(3 * 1470)
        assert device.starved() and device.wants_more()
        assert pump.run_once() and pump.underruns == 1 and channel.log[-1] == "play" and channel.gap > 0
        # sleeping is SDL's own wait, in whole milliseconds (at least one); closing shuts the mixer
        device.sleep(0.0001)
        device.sleep(0.25)
        assert waits == [1, 250], waits
        device.close()
        assert mixer.get_init() is None and mixer.calls[-1] == ("quit",)
        # a sound card that does not give 44100 Hz must be refused (the pitch would be wrong), with its reason
        use(StandInMixer(gives=(48000, -16, 2)))
        try:
            PygameDevice(44100, 512)
        except RuntimeError as error:
            assert "44100" in str(error) and "48000" in str(error), str(error)
        else:
            raise AssertionError("the mixer was accepted at 48000 Hz")
        # a very old pygame (init() without `allowedchanges`) still works
        old = use(StandInMixer(old_pygame=True))
        PygameDevice(44100, 512)
        assert old.calls[-1] == ("init", 44100, -16, 2, 512, None) and old.get_init() == (44100, -16, 2), old.calls
        # a mixer that a pygame.init() opened with settings of its own is closed and opened again with ours
        opened = use(StandInMixer(already=(48000, -16, 2), gives=(44100, -16, 2)))
        PygameDevice(44100, 512)
        assert [call[0] for call in opened.calls] == ["quit", "pre_init", "init"], opened.calls
        assert opened.get_init() == (44100, -16, 2)
        try:
            make_device(dict(device="bogus", rate=44100, buffer=512))
        except ValueError:
            pass
        else:
            raise AssertionError("an unknown device name was accepted")
    finally:
        if saved is None:
            sys.modules.pop("pygame", None)
        else:
            sys.modules["pygame"] = saved
    ok("PygameDevice runs against a model of pygame.mixer: play() then queue(), 4 s in order without a gap or a lost chunk, "
       "an underrun is noticed, a wrong format is refused, an already opened mixer is reopened")


def check_player_in_a_real_second_process():
    """The complete pipeline as the game uses it: a second Python process (spawn), the command queue, the driver, the chips, the
    mixer, a clock-driven pretend sound card that writes a WAV file."""
    import wave
    path = os.path.join(os.environ.get("TMPDIR", "/tmp"), "conquest_audio_check.wav")
    if os.path.exists(path):
        os.remove(path)
    player = AudioPlayer(dict(directory=os.path.join(ROOT, "assets", "audio"), device="wav", wav_path=path, mode="process"))
    try:
        player.send([("pitch",), ("mslot", 0x81, "MusicAVZ"), ("play", 0x81)])
        end = time.time() + 5
        sent = False
        started = time.time()
        while time.time() < end:
            time.sleep(1 / 60)
            player.poll()
            if not sent and time.time() - started > 3:
                player.send([("special", 0xB5)])
                sent = True
        stats = dict(player.stats)
        assert player.alive and not player.error, player.error
    finally:
        player.close()
    with wave.open(path) as w:
        pcm = np.frombuffer(w.readframes(w.getnframes()), dtype="<i2").reshape(-1, 2)
    assert len(pcm) > 3 * 44100 and np.abs(pcm).max() > 5000
    assert stats.get("underruns", 99) == 0 and stats.get("song") == "MusicAVZ", stats
    os.remove(path)
    ok("separate process: %.1f s of sound arrived, 0 underruns, %.2f ms per frame" % (len(pcm) / 44100, stats["ms_per_frame"]))


def check_player_reports_a_missing_sound_card():
    """With no pygame here the real device cannot start: the player must say so and the game must carry on."""
    try:
        import pygame  # noqa: F401
        return ok("(pygame is installed here - the missing-sound-card path is not tested)")
    except ImportError:
        pass
    saved = sys.stderr
    sys.stderr = types.SimpleNamespace(write=lambda text: None, flush=lambda: None)
    real_log = AudioPlayer._write_log
    AudioPlayer._write_log = lambda self, text: None            # (the real one writes sound_log.txt next to main.py)
    try:
        player = AudioPlayer(dict(directory=os.path.join(ROOT, "assets", "audio"), mode="thread"))
        for _ in range(100):
            time.sleep(0.05)
            player.poll()
            if player.error:
                break
        player.send([("play", 0x81)])
        player.close()
    finally:
        sys.stderr = saved
        AudioPlayer._write_log = real_log
    assert player.error and "pygame" in player.error, player.error
    ok("no sound device: the player reports the reason (%s) and the game goes on" % player.error.strip().splitlines()[-1])


CHECKS = [
    check_ym_fast_equals_reference, check_ym_pitch_follows_hardware_formula, check_ym_detune,
    check_ym_total_level_and_envelope, check_ym_pan_dac_and_silence, check_psg_pitch_volume_noise,
    check_dac_player_commands, check_resampler_is_exact, check_mixer_frames,
    check_sfx_ring_writes_and_speaker_alternation, check_sfx_overrides_music_channel_and_gives_it_back,
    check_priority_drops_lower_sounds, check_two_writes_in_one_frame_keep_the_last, check_push_blocks_repeats,
    check_spindash_pitch_rises_and_wraps, check_pause_unpause_writes, check_fade_out_stops_everything,
    check_one_up_jingle_backs_up_and_restores_the_music, check_loading_a_song_ends_that_frame,
    check_sound_slots_can_be_repointed, check_every_sfx_uses_valid_channels, check_every_song_plays_without_running_away,
    check_synthetic_song_plays_the_note_it_says, check_whole_songs_render_audibly_and_fast,
    check_pump_keeps_the_speakers_fed, check_pump_applies_commands_in_order_and_with_low_delay,
    check_pump_backlog_cannot_grow, check_pump_survives_a_crashing_engine, check_serve_loop_with_queues,
    check_pygame_speakers_against_a_stand_in_for_pygame,
    check_player_in_a_real_second_process, check_player_reports_a_missing_sound_card,
]


def main(argv):
    wanted = argv[1] if len(argv) > 1 else ""
    ran = failed = 0
    for check in CHECKS:
        if wanted not in check.__name__:
            continue
        print("==", check.__name__[6:].replace("_", " "))
        ran += 1
        try:
            check()
        except Exception:
            import traceback
            traceback.print_exc()
            failed += 1
    print("%d checks run, %d failed" % (ran, failed))
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv))
