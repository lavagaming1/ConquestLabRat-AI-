"""Headless checks of the MP3 channels: the file readers, the 4 sound-effect channels, the 3 music channels and their shared
clock, the underwater flag, and how they join the sound driver.

    python tests/mp3_checks.py                 (runs every check, about half a minute)
    python tests/mp3_checks.py clock           (only the checks whose name contains "clock")

Nothing here needs a sound card, a window or pygame.  Sound that has to be "heard" is measured instead: the tests build files
out of known numbers (noise, so that a sound that is one sample off is noticed), play them, and compare what comes out with what
it has to be, sample by sample.  MP3 files are made with ffmpeg when it is installed (a test that needs it says SKIPPED when it is not).

What these tests can NOT tell you: how it sounds, and whether pygame on YOUR computer can read an MP3 file (the pygame reader is
tested against a stand-in; tools/check_audio_file.py tells you for a real file).
"""
import atexit
import os
import shutil
import subprocess
import sys
import tempfile
import threading
import time
import types
import wave

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.join(HERE, "..")
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

from audio.clips import (AudioFileError, ClipCache, ClipLoader, decode_ffmpeg, decode_pygame, decode_wav,  # noqa: E402
                         default_folders, find_file, list_files, load_clip, readers_for, resample)
from audio.mixer import Mixer  # noqa: E402
from audio.mp3_channels import MUSIC_CHANNELS, SFX_CHANNELS, Mp3Mixer  # noqa: E402
from audio.player import AudioEngine, AudioPlayer, AudioPump, FakeDevice, serve  # noqa: E402
from audio.smps import Driver  # noqa: E402
from audio.underwater import Underwater, lowpass_kernel  # noqa: E402
from audio_checks import dominant_frequency, library, ok, play_through  # noqa: E402

RATE = 44100
FRAME = 735                                     # 1/60 s
FFMPEG = shutil.which("ffmpeg")
TMP = tempfile.mkdtemp(prefix="conquest_mp3_checks_")
atexit.register(shutil.rmtree, TMP, ignore_errors=True)
_counter = [0]


# ======================================================================================================================
# helpers
# ======================================================================================================================
def fresh_folder():
    """A new folder shaped like assets_custom/mp3 (with sfx/ and music/ inside)."""
    _counter[0] += 1
    root = os.path.join(TMP, "mp3_%d" % _counter[0])
    os.makedirs(os.path.join(root, "sfx"))
    os.makedirs(os.path.join(root, "music"))
    return root


def noise(n, seed, amp=0.4):
    """Random stereo samples: every sample is different, so a sound that plays one sample too early or late is noticed."""
    return (np.random.RandomState(seed).uniform(-amp, amp, (n, 2)) * 32767).astype(np.int16)


def tone(freq, seconds, amp=0.5, rate=RATE):
    t = np.arange(int(seconds * rate)) / float(rate)
    x = (np.sin(2 * np.pi * freq * t) * amp * 32767).astype(np.int16)
    return np.stack([x, x], axis=1)


def write_wav(path, samples, rate=RATE):
    """samples: int16 (n, 2) or (n,)"""
    channels = 1 if samples.ndim == 1 else 2
    with wave.open(path, "wb") as f:
        f.setnchannels(channels)
        f.setsampwidth(2)
        f.setframerate(rate)
        f.writeframes(np.ascontiguousarray(samples, dtype="<i2").tobytes())
    return path


def put(root, kind, name, samples, rate=RATE):
    return write_wav(os.path.join(root, kind, name + ".wav"), samples, rate)


def mixer(root, **kw):
    kw.setdefault("threaded", False)            # (the file is read before apply() returns)
    return Mp3Mixer(RATE, folders=[root], **kw)


def render(m, count):
    """`count` blocks of 1/60 s from an Mp3Mixer.render() as one float32 array (silence where it returns None)."""
    out = []
    for _ in range(count):
        block = m.render(FRAME)
        out.append(np.zeros((FRAME, 2), np.float32) if block is None else block)
    return np.concatenate(out)


def f32(samples):
    return samples.astype(np.float32) / 32768.0


def same(a, b, atol=1e-5):
    return a.shape == b.shape and float(np.abs(a - b).max()) <= atol if a.size else a.shape == b.shape


def level_db(x):
    return 20 * np.log10(max(float(np.sqrt(np.mean(np.square(np.asarray(x, np.float64))))), 1e-12))


def make_mp3(path, freq=440, seconds=2.0, rate=44100, channels=2):
    subprocess.run([FFMPEG, "-y", "-v", "error", "-f", "lavfi", "-i", "sine=frequency=%d:sample_rate=%d:duration=%s" % (freq, rate, seconds),
                    "-ac", str(channels), "-c:a", "libmp3lame", "-b:a", "128k", path], check=True)
    return path


# ======================================================================================================================
# reading files
# ======================================================================================================================
def check_wav_files_of_every_common_kind():
    root = fresh_folder()
    src = noise(5000, 1)
    # 16 bit stereo at the game's rate: the exact numbers come back
    path = write_wav(os.path.join(root, "a.wav"), src)
    clip = load_clip(path, RATE)
    assert clip.decoder == "wave" and np.array_equal(clip.samples, src), clip.decoder
    # mono: the same on both sides
    path = write_wav(os.path.join(root, "mono.wav"), src[:, 0])
    clip = load_clip(path, RATE)
    assert np.array_equal(clip.samples[:, 0], src[:, 0]) and np.array_equal(clip.samples[:, 1], src[:, 0])
    # 8 bit (unsigned) and 24 bit
    eight = os.path.join(root, "eight.wav")
    with wave.open(eight, "wb") as f:
        f.setnchannels(1)
        f.setsampwidth(1)
        f.setframerate(RATE)
        f.writeframes(bytes([0, 64, 128, 192, 255]))
    got = decode_wav(eight, RATE)[:, 0]
    assert list(got) == [-32768, -16384, 0, 16384, 32512], list(got)
    twentyfour = os.path.join(root, "t24.wav")
    values = np.array([0, 1000, -1000, 8388607, -8388608], dtype=np.int32)
    raw = b"".join(int(v & 0xFFFFFF).to_bytes(3, "little") for v in values)
    with wave.open(twentyfour, "wb") as f:
        f.setnchannels(1)
        f.setsampwidth(3)
        f.setframerate(RATE)
        f.writeframes(raw)
    got = decode_wav(twentyfour, RATE)[:, 0]
    assert list(got) == [0, 3, -4, 32767, -32768], list(got)       # (the top 16 bits: 1000 >> 8 = 3, -1000 >> 8 = -4)
    ok("WAV: 16 bit stereo comes back exactly, mono is played on both sides, 8 bit and 24 bit are converted")


def check_wav_at_another_rate_is_resampled():
    root = fresh_folder()
    path = write_wav(os.path.join(root, "slow.wav"), tone(440, 1.0, rate=22050)[:, 0], rate=22050)
    assert "22050 Hz" in _why(lambda: decode_wav(path, RATE))                 # (the exact reader refuses: a better one gets the chance)
    rough = [("wave, rough resampling", lambda p, r: decode_wav(p, r, exact_rate=False))]
    clip = load_clip(path, RATE, rough)
    assert abs(len(clip.samples) - RATE) <= 1, len(clip.samples)
    pitch = dominant_frequency(clip.samples[:, 0], RATE)
    assert abs(pitch - 440) < 1.0, pitch
    assert np.array_equal(resample(clip.samples, RATE, RATE), clip.samples), "same rate = nothing to do"
    ok("a 22050 Hz WAV becomes %d samples at 44100 Hz and still has the pitch %.1f Hz" % (len(clip.samples), pitch))


def _why(func):
    try:
        func()
    except AudioFileError as exc:
        return str(exc)
    raise AssertionError("no AudioFileError")


def check_unreadable_files_say_why():
    root = fresh_folder()
    bad = os.path.join(root, "bad.mp3")
    with open(bad, "wb") as f:
        f.write(b"this is not an mp3 file at all" * 20)
    text = _why(lambda: load_clip(bad, RATE))
    assert "bad.mp3" in text and "pygame" in text and "ffmpeg" in text and ".wav" in text and "44100" in text, text
    assert "does not exist" in _why(lambda: load_clip(os.path.join(root, "nothing.mp3"), RATE))
    empty = write_wav(os.path.join(root, "empty.wav"), np.zeros((0, 2), np.int16))
    assert "no sound" in _why(lambda: load_clip(empty, RATE, [("wave", decode_wav)]))
    # a reader that crashes does not stop the next one
    good = write_wav(os.path.join(root, "good.wav"), noise(100, 2))
    order = []

    def boom(path, rate):
        order.append("boom")
        raise RuntimeError("bug in the first reader")

    def fine(path, rate):
        order.append("fine")
        return noise(10, 3)
    clip = load_clip(good, RATE, [("boom", boom), ("fine", fine)])
    assert order == ["boom", "fine"] and clip.decoder == "fine"
    text = _why(lambda: load_clip(good, RATE, [("boom", boom)]))
    assert "RuntimeError" in text and "bug in the first reader" in text
    ok("a file that cannot be read gets one message with every reader's reason (and the hint that a 16 bit 44100 Hz .wav always works)")


def check_readers_are_tried_in_order():
    names = [n for n, _ in readers_for("x.mp3")]
    assert names == ["pygame", "ffmpeg"], names
    names = [n for n, _ in readers_for("x.WAV")]
    assert names == ["wave", "pygame", "ffmpeg", "wave, rough resampling"], names
    ok("readers: .mp3 -> pygame, ffmpeg;  .wav -> wave, pygame, ffmpeg, wave with rough resampling")


class StandInSound:
    def __init__(self, raw=None, error=None):
        if error:
            raise error
        self.raw = raw

    def get_raw(self):
        return self.raw


def stand_in_pygame(init, raw=None, error=None):
    mixer_module = types.SimpleNamespace(get_init=lambda: init, Sound=lambda path: StandInSound(raw, error))
    return types.SimpleNamespace(mixer=mixer_module)


def check_pygame_reader_against_a_stand_in():
    """pygame is not installed here.  This tests everything around pygame.mixer.Sound(path).get_raw(): what the mixer's format has
    to be, how the bytes become samples.  It cannot tell whether SDL_mixer reads a given MP3 - tools/check_audio_file.py does."""
    saved = sys.modules.get("pygame")
    src = noise(3000, 4)
    try:
        sys.modules["pygame"] = stand_in_pygame((44100, -16, 2), src.tobytes())
        assert np.array_equal(decode_pygame("x.mp3", RATE), src)
        mono = src[:, 0].copy()
        sys.modules["pygame"] = stand_in_pygame((44100, -16, 1), mono.tobytes())          # a mono mixer: played on both sides
        got = decode_pygame("x.mp3", RATE)
        assert np.array_equal(got[:, 0], mono) and np.array_equal(got[:, 1], mono)
        sys.modules["pygame"] = stand_in_pygame((22050, -16, 2), src.tobytes())           # a slower mixer: stretched to 44100
        assert abs(len(decode_pygame("x.mp3", RATE)) - 6000) <= 1
        sys.modules["pygame"] = stand_in_pygame((44100, 32, 2), src.tobytes())
        assert "16 bit" in _why(lambda: decode_pygame("x.mp3", RATE))
        sys.modules["pygame"] = stand_in_pygame(None)
        assert "not open" in _why(lambda: decode_pygame("x.mp3", RATE))
        sys.modules["pygame"] = stand_in_pygame((44100, -16, 2), error=RuntimeError("Unrecognized audio format"))
        assert "Unrecognized audio format" in _why(lambda: decode_pygame("x.mp3", RATE))
        sys.modules["pygame"] = stand_in_pygame((44100, -16, 2), src.tobytes() + b"\x01")  # an odd byte at the end is ignored
        assert len(decode_pygame("x.mp3", RATE)) == 3000
    finally:
        if saved is None:
            sys.modules.pop("pygame", None)
        else:
            sys.modules["pygame"] = saved
    ok("pygame reader (against a stand-in): stereo / mono / other mixer rate, a wrong format and a closed mixer are reported")


def check_mp3_files_through_ffmpeg():
    if not FFMPEG:
        return ok("SKIPPED: ffmpeg is not installed here - real MP3 files were not tested")
    root = fresh_folder()
    cases = [("stereo44", dict(rate=44100, channels=2)), ("mono22", dict(rate=22050, channels=1)), ("stereo48", dict(rate=48000, channels=2))]
    for name, kw in cases:
        path = make_mp3(os.path.join(root, "music", name + ".mp3"), 440, 2.0, **kw)
        clip = load_clip(path, RATE)
        assert clip.samples.shape[1] == 2 and clip.samples.dtype == np.int16
        assert abs(clip.seconds - 2.0) < 0.06, (name, clip.seconds)                      # (MP3 pads its frames a little)
        pitch = dominant_frequency(clip.samples[:, 0], RATE)
        assert abs(pitch - 440) < 2.0, (name, pitch)
        assert np.abs(clip.samples).max() > 1500, name
    # and played through the mixer: sample-exact with what the reader gave
    m = mixer(root)
    clip = load_clip(os.path.join(root, "music", "stereo44.mp3"), RATE)
    m.apply(("music", 1, "stereo44", 1.0))
    got = render(m, 20)
    assert same(got, f32(clip.samples[:20 * FRAME]), 1e-6)
    m.apply(("music", 2, "stereo48.mp3", 1.0))                                              # (with the extension too)
    assert m.music.voices[1] is not None and m.music.voices[1].clip.name == "stereo48"
    ok("real MP3 files (stereo 44.1k, mono 22.05k, 48k) become stereo 44.1k, %.2f s long, 440 Hz; the mixer plays them sample for sample"
       % clip.seconds)


def check_cache_loader_and_changed_files():
    root = fresh_folder()
    path = put(root, "sfx", "a", noise(1000, 5))
    cache = ClipCache(max_bytes=10 ** 6)
    loader = ClipLoader(RATE, cache, threaded=False)
    clip = loader.request(path)
    assert clip is not None and loader.request(path) is clip, "the second request is the same object (no second read)"
    # a changed file is read again
    time.sleep(0.02)
    write_wav(path, noise(1500, 6))
    os.utime(path, (time.time() + 5, time.time() + 5))
    again = loader.request(path)
    assert again is not clip and len(again.samples) == 1500
    # the size limit drops the clip that was used longest ago, never the newest
    small = ClipCache(max_bytes=4000 * 4 * 2 + 100)
    for i in range(5):
        small.put("p%d" % i, load_clip(put(root, "sfx", "n%d" % i, noise(4000, i)), RATE))
    assert small.get("p0") is None and small.get("p4") is not None and small.megabytes() < 0.1
    # a file that fails is remembered - and tried again when it has changed
    bad = os.path.join(root, "sfx", "bad.wav")
    with open(bad, "wb") as f:
        f.write(b"junk")
    assert loader.request(bad) is None and "bad.wav" in loader.failed[bad]
    write_wav(bad, noise(50, 7))
    os.utime(bad, (time.time() + 10, time.time() + 10))
    assert loader.request(bad) is not None and bad not in loader.failed
    # the threaded loader: request() returns at once, the clip arrives a moment later
    cache = ClipCache()
    slow = ClipLoader(RATE, cache, readers=[("slow", lambda p, r: (time.sleep(0.15), noise(100, 8))[1])], threaded=True)
    started = time.time()
    assert slow.request(path) is None and time.time() - started < 0.1, "did not wait for the file"
    for _ in range(100):
        if cache.get(path) is not None:
            break
        time.sleep(0.02)
    assert cache.get(path) is not None and slow.busy() == 0
    ok("cache: read once, re-read when the file changes (also a file that failed), size limit drops the oldest; "
       "the background thread does not make the caller wait")


def check_finding_files():
    custom, shipped = fresh_folder(), fresh_folder()
    put(custom, "sfx", "splash", noise(10, 1))
    put(shipped, "sfx", "splash", noise(10, 2))
    put(shipped, "sfx", "only_shipped", noise(10, 3))
    os.makedirs(os.path.join(custom, "music", "boss"))
    write_wav(os.path.join(custom, "music", "boss", "phase1.wav"), noise(10, 4))
    open(os.path.join(custom, "music", "notes.txt"), "w").close()
    folders = [custom, shipped]
    assert find_file("sfx", "splash", folders).startswith(custom), "your folder comes first"
    assert find_file("sfx", "only_shipped", folders).startswith(shipped)
    assert find_file("sfx", "splash.wav", folders) and find_file("sfx", "nothing", folders) is None
    assert find_file("music", "boss/phase1", folders) and find_file("music", "splash", folders) is None, "sfx and music are separate"
    assert find_file("sfx", find_file("sfx", "splash", folders), folders), "a full path works"
    # the order of the extensions: mp3 before ogg before wav
    open(os.path.join(custom, "sfx", "twice.wav"), "wb").close()
    open(os.path.join(custom, "sfx", "twice.mp3"), "wb").close()
    assert find_file("sfx", "twice", folders).endswith("twice.mp3")
    names = [n for n, _, _ in list_files("sfx", folders)]
    assert names.count("splash.wav") == 1 and "only_shipped.wav" in names and "twice.mp3" in names
    assert [n for n, _, _ in list_files("music", folders)] == ["boss/phase1.wav"], "only sound files, sub-folders by their path"
    assert default_folders("/game") == [os.path.join("/game", "assets_custom", "mp3"), os.path.join("/game", "assets", "mp3")]
    ok("finding files: your folder before the game's, names with or without extension, sub-folders, mp3 before ogg before wav")


# ======================================================================================================================
# the 4 sound-effect channels
# ======================================================================================================================
def check_sfx_plays_exactly_what_is_in_the_file():
    root = fresh_folder()
    a = noise(2000, 10)
    put(root, "sfx", "a", a)
    m = mixer(root)
    m.apply(("sfx", "a", None, 0.5, False))
    got = render(m, 4)
    expect = np.zeros((4 * FRAME, 2), np.float32)
    expect[:2000] = f32(a) * 0.5
    assert same(got, expect, 1e-6)
    assert all(v is None for v in m.sfx.voices) and m.render(FRAME) is None, "the channel is free again, and silent"
    ok("a sound effect is the file, sample for sample (here at volume 0.5), then the channel is free")


def check_sfx_four_channels_and_taking_the_oldest():
    root = fresh_folder()
    for i, name in enumerate("abcde"):
        put(root, "sfx", name, noise(FRAME * 60, 20 + i, 0.1))
    m = mixer(root)
    for name in "abcd":                                                    # auto: channels 1, 2, 3, 4 in turn
        m.apply(("sfx", name, None, 1.0, False))
    assert [v.clip.name for v in m.sfx.voices] == list("abcd")
    m.apply(("sfx", "e", None, 1.0, False))                                # all busy: the one that started first (channel 1) is cut off
    assert [v.clip.name for v in m.sfx.voices] == list("ebcd")
    m.apply(("sfx", "a", 3, 1.0, False))                                   # a chosen channel: whatever is there is replaced
    assert [v.clip.name for v in m.sfx.voices] == ["e", "b", "a", "d"]
    m.apply(("sfx", "c", None, 1.0, False))                                # the oldest now is b (channel 2)
    assert [v.clip.name for v in m.sfx.voices] == ["e", "c", "a", "d"], [v.clip.name for v in m.sfx.voices]
    m.apply(("sfx_stop", 4))
    m.apply(("sfx", "b", None, 1.0, False))                                # the free channel is used first
    assert [v.clip.name for v in m.sfx.voices] == ["e", "c", "a", "b"]
    m.apply(("sfx_stop", None))
    assert all(v is None for v in m.sfx.voices)
    assert SFX_CHANNELS == 4
    ok("4 sound-effect channels: free ones first, then the one that started longest ago; a chosen channel is taken over; stop one / all")


def check_sfx_mixing_loop_and_volume():
    root = fresh_folder()
    a, b = noise(3000, 30), noise(2000, 31)
    put(root, "sfx", "a", a)
    put(root, "sfx", "b", b)
    short = noise(441, 32)
    put(root, "sfx", "short", short)
    m = mixer(root)
    m.apply(("sfx", "a", None, 1.0, False))
    m.apply(("sfx", "b", None, 0.25, False))
    got = render(m, 6)
    expect = np.zeros((6 * FRAME, 2), np.float32)
    expect[:3000] += f32(a)
    expect[:2000] += f32(b) * 0.25
    assert same(got, expect, 1e-6), "two effects are added"
    # a looping effect goes round and round without a gap, until it is stopped (the stop fades out over one block)
    m = mixer(root)
    m.apply(("sfx", "short", 2, 1.0, True))
    got = render(m, 5)
    expect = np.tile(f32(short), (5 * FRAME // 441 + 1, 1))[:5 * FRAME]
    assert same(got, expect, 1e-6), "a loop is the file repeated, with no gap"
    m.apply(("sfx_stop", 2))
    fade = render(m, 2)
    assert np.abs(fade[:FRAME]).max() > 0 and np.abs(fade[FRAME:]).max() == 0, "it fades out during one block, then it is silent"
    assert abs(fade[FRAME - 1]).max() < 0.01 * np.abs(f32(short)).max() * 10, "the end of the fade is (nearly) zero"
    # volume is limited to 0 ... 4 and a wrong one is only a note
    m = mixer(root)
    m.apply(("sfx", "a", 1, 99, False))
    assert m.sfx.voices[0].volume == 4.0
    m.apply(("sfx", "a", 1, -3, False))
    assert m.sfx.voices[0].volume == 0.0
    m.apply(("sfx", "a", 1, "loud", False))
    assert any("volume" in n for n in m.take_notes())
    ok("effects add up; a loop is gapless; stopping fades out over 1/60 s; volume 0 ... 4")


def check_sfx_retrigger_makes_no_click():
    root = fresh_folder()
    put(root, "sfx", "low", tone(220, 1.0, 0.8))
    put(root, "sfx", "high", tone(880, 1.0, 0.8))
    m = mixer(root)
    m.apply(("sfx", "low", 1, 1.0, False))
    render(m, 3)
    m.apply(("sfx", "high", 1, 1.0, False))                               # cut off in the middle of a loud wave
    got = render(m, 4)[:, 0]
    worst = float(np.abs(np.diff(got)).max())
    biggest_natural = 2 * np.pi * 880 / RATE * 0.8 * 2                    # twice the steepest slope of the two waves
    assert worst < biggest_natural, (worst, biggest_natural)
    # the same without the fade would be a jump of about the size of the wave itself
    ok("an effect that is cut off by another one: the biggest step between two samples is %.3f (a hard cut would be up to %.1f)"
       % (worst, 0.8))


def check_wrong_commands_are_only_notes():
    root = fresh_folder()
    put(root, "sfx", "a", noise(100, 40))
    m = mixer(root)
    for op in (("sfx", "a", 7, 1.0, False), ("sfx", "a", 0, 1.0, False), ("sfx", "a", "one", 1.0, False),
               ("music", 4, "a", 1.0), ("music", None, "a", 1.0), ("music_volume", 9, 1.0), ("sfx", "missing", None, 1.0, False),
               ("preload", "video", "a"), ("sfx_stop", 5)):
        m.apply(op)
    notes = m.take_notes()
    assert len(notes) == 9 and all(isinstance(n, str) for n in notes), notes
    assert "channel 7" in notes[0] and "cannot find" in notes[6] and "unknown kind" in notes[7], notes
    assert all(v is None for v in m.sfx.voices + m.music.voices)
    m.apply(("sfx", "missing", None, 1.0, False))                            # the same note is not repeated
    assert m.take_notes() == []
    ok("a wrong channel, volume, kind or file name is a note (shown once), not a crash: %d mistakes -> %d notes" % (9, len(notes)))


# ======================================================================================================================
# the 3 music channels and their shared clock
# ======================================================================================================================
def check_clock_a_channel_that_starts_late_joins_at_the_clock():
    """The example of the request: channel 1 is at second 10 when channel 2 starts - channel 2 plays from second 10."""
    root = fresh_folder()
    seconds = 12
    a, b = noise(seconds * RATE, 50, 0.3), noise(seconds * RATE, 51, 0.3)
    put(root, "music", "a", a)
    put(root, "music", "b", b)
    m = mixer(root)
    m.apply(("music", 1, "a", 1.0))
    first = render(m, 600)                                                # 600 blocks of 1/60 s = exactly 10 seconds
    assert same(first, f32(a[:600 * FRAME]), 1e-6) and m.music.clock == 10 * RATE
    m.apply(("music", 2, "b", 1.0))                                       # channel 2 starts now
    assert m.music.clock == 10 * RATE, "starting a channel does not touch the clock"
    t = 10 * RATE
    block = m.render(FRAME)                                               # the block it fades in (no click)
    ramp = np.linspace(0, 1, FRAME, endpoint=False, dtype=np.float32)[:, None]
    assert same(block, f32(a[t:t + FRAME]) + f32(b[t:t + FRAME]) * ramp, 1e-5), "it joined at second 10, not at the start of its file"
    rest = render(m, 60)
    t += FRAME
    assert same(rest, f32(a[t:t + 60 * FRAME]) + f32(b[t:t + 60 * FRAME]), 1e-5), "and goes on in step, sample for sample"
    assert not same(rest[:FRAME], f32(a[t:t + FRAME]) + f32(b[:FRAME]), 1e-3), "(from the start of its file it would sound different)"
    # a third one, a little later, joins in the same way
    put(root, "music", "c", noise(seconds * RATE, 52, 0.3))
    m.apply(("music", 3, "c", 1.0))
    render(m, 1)
    t = m.music.clock
    c = load_clip(os.path.join(root, "music", "c.wav"), RATE).samples
    got = render(m, 5)
    assert same(got, f32(a[t:t + 5 * FRAME]) + f32(b[t:t + 5 * FRAME]) + f32(c[t:t + 5 * FRAME]), 1e-5)
    ok("channel 1 at second 10.0, channel 2 starts: it plays from second 10 and stays in step to the sample (channel 3 the same)")


def check_clock_loop_restarts_every_channel_together():
    root = fresh_folder()
    L = 127990                                                            # not a multiple of 735: the loop ends in the middle of a block
    a, b, c = noise(L, 60, 0.2), noise(L - 40000, 61, 0.2), noise(L + 30000, 62, 0.2)
    put(root, "music", "lead", a)
    put(root, "music", "shorter", b)
    put(root, "music", "longer", c)
    m = mixer(root)
    m.apply(("music", 1, "lead", 1.0))
    m.apply(("music", 2, "shorter", 1.0))
    m.apply(("music", 3, "longer", 1.0))
    blocks = int(3.4 * L / FRAME)
    got = render(m, blocks)
    t = np.arange(blocks * FRAME) % L                                     # the clock: it goes back to 0 whenever channel 1 ends
    b_pad = np.concatenate([b, np.zeros((L - len(b), 2), np.int16)])
    expect = f32(a)[t] + f32(b_pad)[t] + f32(c[:L])[t]
    assert same(got, expect, 1e-5), "every channel restarts when channel 1 does"
    assert m.music.clock == blocks * FRAME % L
    ok("3.4 loops: all three restart together when channel 1 ends; the shorter file is silent after its end, the longer one is cut off")


def check_clock_stops_pauses_and_changes_leader():
    root = fresh_folder()
    a, b = noise(127990, 70, 0.2), noise(100000, 71, 0.2)
    put(root, "music", "a", a)
    put(root, "music", "b", b)
    m = mixer(root)
    # channel 2 alone sets the length; channel 1 joins later and takes over (the lowest channel leads)
    m.apply(("music", 2, "b", 1.0))
    render(m, 30)
    assert m.music.length() == 100000
    m.apply(("music", 1, "a", 1.0))
    assert m.music.length() == 127990 and m.music.clock == 30 * FRAME, "the clock is not moved when the leader changes"
    # the leader stops: channel 2 leads again, and a clock that is past its end goes back to 0
    render(m, 160)                                                        # clock = 190 blocks = 139650 -> wrapped once already
    m.music.clock = 110000
    m.apply(("music_stop", 1))
    assert m.music.length() == 100000 and m.music.clock == 0
    # pause: nothing plays, nothing moves
    m.apply(("music", 1, "a", 1.0))
    render(m, 5)
    m.pause()
    held = m.music.clock
    assert m.render(FRAME) is None and render(m, 10).any() == False and m.music.clock == held
    m.unpause()
    got = render(m, 3)
    assert same(got, f32(a)[held:held + 3 * FRAME] + f32(b)[held:held + 3 * FRAME], 1e-5), "after the pause it goes on from the same spot"
    # everything stops: the clock is back at 0 and the next song starts at its beginning
    m.apply(("music_stop", None))
    render(m, 3)
    assert m.music.clock == 0 and not m.music.playing() and m.render(FRAME) is None
    m.apply(("music", 3, "b", 1.0))
    got = render(m, 2)
    assert same(got, f32(b[:2 * FRAME]), 1e-6)
    ok("the lowest channel sets the loop length; stopping all resets the clock to 0; pause freezes it and START continues from there")


def check_clock_same_song_again_and_volume_ramps():
    root = fresh_folder()
    a = noise(30 * FRAME, 80, 0.3)
    put(root, "music", "a", a)
    m = mixer(root)
    m.apply(("music", 1, "a", 1.0))
    render(m, 3)
    voice = m.music.voices[0]
    m.apply(("music", 1, "a", 0.5))                                       # the song that is already playing: only the volume
    assert m.music.voices[0] is voice and m.music.clock == 3 * FRAME
    t = 3 * FRAME
    got = m.render(FRAME)
    ramp = np.linspace(1.0, 0.5, FRAME, endpoint=False, dtype=np.float32)[:, None]
    assert same(got, f32(a[t:t + FRAME]) * ramp, 1e-5), "a volume change is a ramp over one block (no click)"
    got = m.render(FRAME)
    assert same(got, f32(a[t + FRAME:t + 2 * FRAME]) * 0.5, 1e-6)
    m.apply(("music_volume", 1, 0.0))
    render(m, 1)
    assert not render(m, 1).any(), "volume 0 is silent (and the song goes on: the clock still runs)"
    assert m.music.clock == 7 * FRAME
    ok("playing the song that is already there only changes the volume; volume changes are one-block ramps; volume 0 keeps the clock running")


def check_clock_replacing_a_song_crossfades():
    root = fresh_folder()
    put(root, "music", "low", tone(220, 3.0, 0.8))
    put(root, "music", "high", tone(880, 3.0, 0.8))
    m = mixer(root)
    m.apply(("music", 1, "low", 1.0))
    render(m, 20)
    m.apply(("music", 1, "high", 1.0))                                    # a different song on the same channel
    got = render(m, 4)[:, 0]
    worst = float(np.abs(np.diff(got)).max())
    assert worst < 2 * np.pi * 880 / RATE * 0.8 * 2, worst
    assert m.music.voices[0].clip.name == "high"
    ok("replacing the song of a channel: the old one fades out while the new one fades in (biggest step %.3f)" % worst)


def check_clock_waiting_for_a_slow_file():
    """The files are read in a background thread.  A channel whose file is not ready yet starts when it is - at the clock's position
    of THAT moment - and meanwhile the others play on without a gap."""
    root = fresh_folder()
    a, b = noise(20 * RATE, 90, 0.3), noise(20 * RATE, 91, 0.3)
    put(root, "music", "a", a)
    put(root, "music", "b", b)
    put(root, "sfx", "late", noise(500, 92))
    delay = [0.0]

    def slow(path, rate):
        time.sleep(delay[0] if path.endswith(("b.wav", "late.wav")) else 0.0)
        return decode_wav(path, rate)
    m = Mp3Mixer(RATE, folders=[root], threaded=True, readers=[("slow", slow)])
    m.apply(("music", 1, "a", 1.0))
    wait_until(lambda: (m.render(FRAME), m.music.voices[0])[1] is not None)
    played = [m.music.clock]
    delay[0] = 0.3
    m.apply(("music", 2, "b", 1.0))
    m.apply(("sfx", "late", None, 1.0, False))
    assert m.music.voices[1] is None and len(m.pending) == 2, "waiting for the file"
    # while it loads, channel 1 goes on, sample for sample
    seen = []
    deadline = time.time() + 5
    while m.music.voices[1] is None and time.time() < deadline:
        before = m.music.clock
        block = m.render(FRAME)
        seen.append((before, block))
        time.sleep(0.01)
    assert m.music.voices[1] is not None, "the file was never read"
    assert len(seen) >= 3, "(the file came too fast for the test to see the wait)"
    for before, block in seen:
        if before + FRAME <= m.music.clock - FRAME:
            assert same(block, f32(a[before:before + FRAME]), 1e-6), "channel 1 played on without a gap while channel 2 waited"
    render(m, 1)                                                          # the block that fades channel 2 in
    t = m.music.clock
    got = render(m, 4)
    assert same(got, f32(a[t:t + 4 * FRAME]) + f32(b[t:t + 4 * FRAME]), 1e-5), "it joined at the clock of the moment it was ready"
    assert t > played[0] + 5 * FRAME, "(it really did start late: at block %d of the song)" % (t // FRAME)
    # a stop that comes before the file is ready cancels the start
    m.apply(("music_stop", 2))
    delay[0] = 0.3
    m.apply(("music", 3, "b", 1.0))
    m.apply(("music_stop", 3))
    time.sleep(0.5)
    render(m, 3)
    assert m.music.voices[2] is None and not m.pending
    # a file that cannot be read: one note, the others are not disturbed
    with open(os.path.join(root, "music", "bad.mp3"), "wb") as f:
        f.write(b"junk" * 100)
    m.apply(("music", 3, "bad", 1.0))
    wait_until(lambda: (m.render(FRAME), m.take_notes() and True)[1])
    assert not m.pending and m.music.voices[2] is None and m.music.voices[0] is not None
    ok("a slow file does not stop the others; when it is ready it joins at the clock of that moment (block %d); stop cancels it; "
       "a broken file is a note" % (t // FRAME))


def wait_until(condition, seconds=5.0):
    end = time.time() + seconds
    while time.time() < end:
        if condition():
            return True
        time.sleep(0.01)
    raise AssertionError("waited %.0f s for something that did not happen" % seconds)


def check_constants_agree_with_the_game_side():
    from game import sound
    assert sound.MP3_SFX_CHANNELS == SFX_CHANNELS and sound.MP3_MUSIC_CHANNELS == MUSIC_CHANNELS
    ok("game/sound.py and audio/mp3_channels.py agree on the number of channels (4 + 3)")


# ======================================================================================================================
# the underwater flag
# ======================================================================================================================
def sine(freq, seconds, amp=0.5, rate=RATE):
    t = np.arange(int(seconds * rate)) / float(rate)
    x = (np.sin(2 * np.pi * freq * t) * amp).astype(np.float32)
    return np.stack([x, x], axis=1)


def run_filter(water, signal, block=FRAME):
    out = []
    for i in range(0, len(signal), block):
        out.append(water.process(signal[i:i + block]))
    return np.concatenate(out)


def check_underwater_filter_follows_the_butterworth_curve():
    freqs = [100, 400, 800, 1600, 3200, 6400]
    water = Underwater(RATE, 800.0, fade=0.0)
    water.on = True
    expect = {f: -10 * np.log10(1 + (f / 800.0) ** 8) for f in freqs}        # the textbook curve of a 4th-order Butterworth
    lines = []
    for f in freqs:
        water = Underwater(RATE, 800.0, fade=0.0)
        water.on = True
        run_filter(water, sine(f, 0.5))                                       # (let it settle: the first blocks glide in)
        out = run_filter(water, sine(f, 1.0))
        gain = level_db(out[RATE // 4:, 0]) - level_db(sine(f, 1.0)[RATE // 4:, 0])
        assert abs(gain - expect[f]) < 0.8 or (expect[f] < -60 and gain < -55), (f, gain, expect[f])    # (the digital filter bends a little from the analog curve at high pitches: scipy agrees with it, see below)
        lines.append("%d Hz %.1f dB" % (f, gain))
    assert all(abs(float(g.split()[2]) - expect[int(g.split()[0])]) < 0.25 for g in lines if int(g.split()[0]) <= 1600), lines
    # against scipy's own filter, when scipy is there (it is not needed to play the game)
    try:
        import scipy.signal as ss
        b, a = ss.butter(4, 800 / (RATE / 2))
        noise_in = np.random.RandomState(5).uniform(-0.3, 0.3, 20000).astype(np.float64)
        reference = ss.lfilter(b, a, noise_in)
        water = Underwater(RATE, 800.0, fade=0.0)
        water.on = True
        run_filter(water, np.zeros((FRAME * 8, 2), np.float32))
        water.amount = 1.0
        mine = run_filter(water, np.stack([noise_in, noise_in], axis=1).astype(np.float32))[:, 0]
        worst = float(np.abs(mine - reference).max())
        assert worst < 2e-4, worst
        extra = ", and %.1e away from scipy's lfilter on noise" % worst
    except ImportError:
        extra = " (scipy is not installed here: not compared with it)"
    assert abs(lowpass_kernel(800, RATE).sum() - 1.0) < 1e-3
    ok("underwater filter at 800 Hz: " + ", ".join(lines) + extra)


def check_underwater_is_off_by_default_and_costs_nothing():
    water = Underwater(RATE)
    block = np.random.RandomState(1).uniform(-1, 1, (FRAME, 2)).astype(np.float32)
    assert water.idle() and water.process(block) is block, "the flag is off: the block comes back as it is"
    water.on = True
    assert not water.idle() and water.process(block) is not block
    water.on = False
    for _ in range(40):
        water.process(block)
    assert water.amount == 0.0 and water.idle() and water.process(block) is block, "faded out again: nothing is calculated"
    ok("flag off = the block itself comes back; after switching off it fades out and the filter is skipped again")


def check_underwater_fades_in_and_out_without_clicks():
    fade = 0.2
    water = Underwater(RATE, 800.0, fade)
    high = sine(3000, 1.5, 0.5)
    water.on = True
    out = run_filter(water, high)
    window = RATE // 100                                                      # 10 ms
    levels = np.array([np.sqrt(np.mean(out[i:i + window, 0] ** 2)) / 0.3535 for i in range(0, len(out) - window, window)])
    assert levels[0] > 0.8 and levels[-1] < 0.01, (levels[0], levels[-1])
    assert np.all(np.diff(levels[:-1]) < 0.03), "a 3 kHz tone gets quieter and never louder while the effect fades in"
    done = int(np.argmax(levels < 0.1)) * 0.01
    assert fade * 0.7 < done < fade + 0.1, done
    assert np.abs(np.diff(out[:, 0])).max() < np.abs(np.diff(high[:, 0])).max() * 1.2, "no jump anywhere"
    water.on = False
    back = run_filter(water, high)
    levels = np.array([np.sqrt(np.mean(back[i:i + window, 0] ** 2)) / 0.3535 for i in range(0, len(back) - window, window)])
    assert levels[0] < 0.2 and levels[-1] > 0.99 and water.amount == 0.0
    # a low tone passes (nearly) unchanged all the way through
    water = Underwater(RATE, 800.0, fade)
    water.on = True
    low = sine(150, 1.0, 0.5)
    got = run_filter(water, low)
    assert abs(level_db(got[RATE // 2:, 0]) - level_db(low[RATE // 2:, 0])) < 0.1
    ok("a 3 kHz tone fades to nothing in %.2f s (set: %.1f s) without a jump and comes back; a 150 Hz tone is not touched" % (done, fade))


def check_underwater_does_not_depend_on_the_block_size():
    rng = np.random.RandomState(9)
    signal = rng.uniform(-0.5, 0.5, (30000, 2)).astype(np.float32)
    results = []
    for block in (735, 1000, 64, 30000):
        water = Underwater(RATE, 800.0, fade=0.0)
        water.on = True
        run_filter(water, np.zeros((FRAME * 4, 2), np.float32), 735)          # settle with the amount at 1
        water.amount = 1.0
        results.append(run_filter(water, signal, block))
    for other in results[1:]:
        assert float(np.abs(other - results[0]).max()) < 2e-6
    water = Underwater(RATE, 800.0, fade=0.0)
    water.on = True
    water.amount = 1.0
    out = run_filter(water, rng.uniform(-0.5, 0.5, (RATE * 10, 2)).astype(np.float32))
    assert np.isfinite(out).all() and level_db(out) < level_db(signal) - 3, "10 s of noise: stable, and quieter"
    other_rate = Underwater(48000, 800.0, 0.0)
    other_rate.on = True
    other_rate.amount = 1.0
    run_filter(other_rate, np.zeros((4000, 2), np.float32))
    tone48 = sine(800, 1.0, 0.5, 48000)
    got = run_filter(other_rate, tone48)
    assert abs(level_db(got[12000:, 0]) - level_db(tone48[12000:, 0]) + 3.0) < 0.3, "at 48000 Hz the cutoff is still 800 Hz"
    ok("same result with blocks of 64, 735, 1000 or 30000 samples; stable for 10 s of noise; the cutoff is right at 48000 Hz too")


# ======================================================================================================================
# together with the sound driver
# ======================================================================================================================
SONG = [("mslot", 0x81, "MusicAVZ"), ("play", 0x81)]


def reference_driver_frames(count, events):
    """The sound driver and the mixer used the old way (no MP3 channels anywhere): what the engine had to produce before."""
    lib = library()
    mixer_ = Mixer(lib, RATE, 60, master=0.8)
    driver = Driver(mixer_, lib)
    driver.play(0xE4)
    driver.update()
    out = []
    for frame in range(count):
        for op in events.get(frame, ()):
            if op[0] == "mslot":
                driver.set_music_slot(op[1], op[2])
            elif op[0] == "play":
                driver.play(op[1])
            elif op[0] == "special":
                driver.play_special(op[1])
        driver.update()
        out.append(mixer_.render_frame())
    return np.concatenate(out)


def check_engine_is_unchanged_when_the_channels_are_idle():
    events = {0: SONG, 100: [("special", 0xB5)], 140: [("play", 0xA0)]}
    engine = AudioEngine(library())
    got = np.concatenate([engine.step(events.get(f, ())) for f in range(300)])
    assert np.array_equal(got, reference_driver_frames(300, events)), "with nothing playing and the flag off, the output is bit for bit the old one"
    ok("300 frames of the real song and effects: the output is bit-identical to the engine before the MP3 channels existed")


def band_energy(x, low, high):
    spectrum = np.abs(np.fft.rfft(x.astype(np.float64) * np.hanning(len(x)))) ** 2
    freqs = np.fft.rfftfreq(len(x), 1.0 / RATE)
    return float(spectrum[(freqs >= low) & (freqs < high)].sum())


def check_underwater_muffles_the_sound_driver_and_the_mp3_channels():
    root = fresh_folder()
    put(root, "sfx", "hiss", noise(RATE * 4, 100, 0.3))
    settings = dict(folders=[root], threaded=False, underwater_fade=0.0)
    lib = library()
    heard = {}
    for flag in (False, True):
        engine = AudioEngine(lib, mp3=settings)
        engine.step([("underwater", flag)] + SONG)
        songs = np.concatenate([engine.step() for _ in range(300)])[RATE * 2:, 0]      # 3 s of the real song, last 3 s
        engine2 = AudioEngine(lib, mp3=settings)
        engine2.step([("underwater", flag), ("sfx", "hiss", 1, 1.0, False)])
        hiss = np.concatenate([engine2.step() for _ in range(150)])[RATE:, 0]            # 2.5 s of white noise
        heard[flag] = (songs, hiss)
    for index, what in ((0, "the sound driver's song"), (1, "an MP3 effect (white noise)")):
        clear, wet = heard[False][index], heard[True][index]
        high_drop = 10 * np.log10(band_energy(wet, 3000, 20000) / band_energy(clear, 3000, 20000))
        low_change = 10 * np.log10(band_energy(wet, 20, 300) / band_energy(clear, 20, 300))
        assert high_drop < -30, (what, high_drop)
        assert abs(low_change) < 1.0, (what, low_change)
        ok("underwater on, %s: above 3 kHz %.0f dB, below 300 Hz %+.1f dB" % (what, high_drop, low_change))


def check_master_volume_and_pause_reach_the_mp3_channels():
    root = fresh_folder()
    put(root, "sfx", "a", tone(440, 2.0, 0.5))
    put(root, "music", "m", tone(330, 5.0, 0.5))
    levels = {}
    for volume in (0.4, 0.8):
        engine = AudioEngine(library(), volume=volume, mp3=dict(folders=[root], threaded=False))
        engine.step([("sfx", "a", None, 1.0, False)])
        levels[volume] = np.abs(np.concatenate([engine.step() for _ in range(10)])).max()
    assert abs(levels[0.8] / levels[0.4] - 2.0) < 0.02, levels
    assert abs(levels[0.8] / 32767 - 0.5 * 0.8) < 0.02, levels
    # START pauses the music channels with the driver, and continues from the same spot
    engine = AudioEngine(library(), mp3=dict(folders=[root], threaded=False))
    engine.step(SONG + [("music", 1, "m", 1.0)])
    for _ in range(30):
        engine.step()
    clock = engine.mp3.music.clock
    engine.step([("pause",)])
    silence = np.concatenate([engine.step() for _ in range(20)])
    assert engine.mp3.music.clock == clock and np.abs(silence).max() < 4000, "paused: the clock stands still"
    engine.step([("unpause",)])
    assert np.abs(np.concatenate([engine.step() for _ in range(5)])).max() > 1000 and engine.mp3.music.clock > clock
    ok("the game's volume setting scales the MP3 channels like the driver (0.4 -> 0.8 doubles them); START pauses the music channels too")


def check_commands_and_stats_through_the_pump():
    root = fresh_folder()
    put(root, "music", "m1", noise(RATE * 6, 110, 0.2))
    put(root, "music", "m2", noise(RATE * 6, 111, 0.2))
    put(root, "sfx", "s", noise(RATE // 2, 112, 0.2))
    engine = AudioEngine(library(), mp3=dict(folders=[root], threaded=False))
    device = FakeDevice()
    pump = AudioPump(engine, device, chunk_frames=2)
    play_through(pump, device, 2.0, events=[
        (0.0, [("music", 1, "m1", 1.0)]),
        (0.5, [("music", 2, "m2", 0.5), ("sfx", "s", None, 1.0, False), ("sfx", "nothing_here", None, 1.0, False)]),
        (1.0, [("underwater", True)]),
    ])
    stats = pump.stats()
    mp3 = stats["mp3"]
    assert pump.underruns == 0 and stats["error"] is None, (pump.underruns, stats["error"])
    assert mp3["music"] == ["m1", "m2", ""] and mp3["underwater"] is True and mp3["music_length"] == 6.0, mp3
    assert 1.4 < mp3["music_clock"] < 2.1 and mp3["music_volume"] == [1.0, 0.5, 0.0], mp3
    assert any("nothing_here" in n for n in mp3["notes"]), mp3["notes"]
    assert pump.stats()["mp3"]["notes"] == [], "a note is reported once"
    assert np.abs(device.audio()).max() > 3000
    ok("through the pump (simulated speakers, 2 s): no underrun, the stats say what plays (clock %.2f s of %.0f s), a missing file is reported once"
       % (mp3["music_clock"], mp3["music_length"]))


def check_a_restarted_engine_is_given_the_underwater_flag():
    """The sound engine can crash (a bug) and the pump builds a new one; the game still believes it is under water."""
    def make():
        return AudioEngine(library(), mp3=dict(threaded=False))
    device = FakeDevice()
    pump = AudioPump(make(), device, chunk_frames=2, engine_factory=make)
    play_through(pump, device, 0.1, events=[(0.0, [("underwater", True)])])
    assert pump.engine.mp3.underwater.on
    first_engine = pump.engine
    pump.add_packet([("bogus",)])                                              # the engine crashes on this ...
    play_through(pump, device, 0.1)
    assert pump.restarts == 1 and pump.engine is not first_engine, "... and is built again"
    assert pump.engine.mp3.underwater.on, "the new one is under water too"
    play_through(pump, device, 0.5, events=[(0.0, [("underwater", False)])])    # the game leaves the water,
    assert not pump.engine.mp3.underwater.on
    pump.add_packet([("bogus",)])                                              # a second crash: the new engine is dry
    play_through(pump, device, 0.1)
    assert pump.restarts == 2 and not pump.engine.mp3.underwater.on
    # a crash in the very packet that switches it on: the flag still reaches the new engine
    pump.add_packet([("underwater", True), ("bogus",)])
    play_through(pump, device, 0.1)
    assert pump.restarts == 3 and pump.engine.mp3.underwater.on
    ok("a sound engine that crashed and was rebuilt gets the underwater flag back (3 restarts: on, off, and a crash in the same packet)")


def check_game_side_commands():
    from game.sound import NullAudio, Sound
    s = Sound()
    s.play_mp3_sfx("splash")
    s.play_mp3_sfx("jump", channel=4, volume=0.5, loop=True)
    s.stop_mp3_sfx()
    s.stop_mp3_sfx(2)
    s.play_mp3_music(1, "bass")
    s.play_mp3_music(3, "lead", 0.25)
    s.set_mp3_music_volume(2, 0.0)
    s.stop_mp3_music()
    s.preload_mp3_sfx("splash")
    s.preload_mp3_music("bass")
    assert s.take() == [("sfx", "splash", None, 1.0, False), ("sfx", "jump", 4, 0.5, True), ("sfx_stop", None), ("sfx_stop", 2),
                        ("music", 1, "bass", 1.0), ("music", 3, "lead", 0.25), ("music_volume", 2, 0.0), ("music_stop", None),
                        ("preload", "sfx", "splash"), ("preload", "music", "bass")]
    assert s.underwater is False
    s.underwater = True
    s.underwater = True                                                      # (no change: no command)
    s.underwater = 1
    assert s.take() == [("underwater", True)] and s.underwater is True
    s.underwater = False
    assert s.take() == [("underwater", False)]
    for call in (lambda: s.play_mp3_sfx("a", channel=5), lambda: s.play_mp3_sfx("a", channel=0), lambda: s.play_mp3_music(0, "a"),
                 lambda: s.play_mp3_music(4, "a"), lambda: s.play_mp3_music(None, "a"), lambda: s.stop_mp3_music(9),
                 lambda: s.play_mp3_sfx("a", channel=True), lambda: s.play_mp3_sfx("a", channel=1.0)):
        try:
            call()
        except ValueError as exc:
            assert "channel" in str(exc)
        else:
            raise AssertionError("a wrong channel number was accepted")
    for call in (lambda: s.play_mp3_sfx(5), lambda: s.play_mp3_sfx(""), lambda: s.play_mp3_sfx("a", volume="loud"),
                 lambda: s.preload_mp3_music(None)):
        try:
            call()
        except TypeError:
            pass
        else:
            raise AssertionError("a wrong name or volume was accepted")
    assert s.take() == [] and NullAudio().notes == []
    # a level (re)start is dry: dying under water must not leave the sound muffled (and a dry start writes nothing extra)
    s.level_start("MusicAVZ", True)
    assert ("underwater", False) not in s.take(), "already dry: no command"
    s.underwater = True
    s.level_start("MusicAVZ", True)
    assert s.underwater is False and ("underwater", False) in s.take(), "the restart puts the flag back"
    s.underwater = True
    s.level_start("MusicAVZ", False)
    assert s.underwater is False and ("underwater", False) in s.take()
    ok("game/sound.py: the play_mp3_... calls write the right commands, the flag only writes a command when it changes (and a level start puts it back), mistakes are caught in the game")


def check_ops_travel_the_real_queue_loop():
    """serve() as the audio process runs it (in a thread here): commands through the queue, files read in the background,
    stats and notes reported back."""
    import queue
    root = fresh_folder()
    put(root, "music", "m", noise(RATE * 8, 120, 0.2))
    put(root, "sfx", "s", noise(RATE, 121, 0.2))
    commands, status = queue.Queue(), queue.Queue()
    device = FakeDevice()
    stop = threading.Event()
    settings = dict(volume=0.8, mp3_folders=[root], underwater_fade=0.0)
    thread = threading.Thread(target=serve, args=(commands, status, settings),
                              kwargs=dict(device_factory=lambda: device, library=library(), stop=stop), daemon=True)
    thread.start()
    try:
        first = status.get(timeout=10)                  # stage 13: "library" (where the songs came from) comes before "ready"
        assert first[0] == "library", first
        assert status.get(timeout=10) == ("ready",)
        commands.put(("ops", [("music", 1, "m", 1.0), ("sfx", "s", 1, 1.0, False), ("sfx", "gone", None, 1.0, False), ("underwater", True)]))
        info = {}
        for _ in range(300):
            device.advance(0.02)
            time.sleep(0.02)
            try:
                while True:
                    message = status.get_nowait()
                    if message[0] == "stats":
                        info = message[1].get("mp3", {})
            except queue.Empty:
                pass
            if info.get("underwater") and info.get("music") == ["m", "", ""] and info.get("music_clock", 0) > 0.5:
                break
        commands.put(("quit",))
        thread.join(5)
        assert not thread.is_alive() and info.get("underwater") is True and info["music"][0] == "m", info
    finally:
        stop.set()
        commands.put(("quit",))
    ok("serve(): the MP3 commands arrive through the queue; stats report the playing music, the clock (%.1f s) and the flag" % info["music_clock"])


def check_player_in_a_real_second_process_with_mp3_files():
    """The pipeline the game uses: a second Python process, the command queue, the driver, the MP3 channels (a WAV and, with ffmpeg,
    a real MP3 file), the underwater flag, a clock-driven pretend sound card that writes a WAV file."""
    root = fresh_folder()
    put(root, "sfx", "beep", tone(1600, 0.4, 0.5))
    put(root, "music", "pad", tone(300, 8.0, 0.4))
    if FFMPEG:
        make_mp3(os.path.join(root, "sfx", "voice.mp3"), 2000, 0.5)
    path = os.path.join(TMP, "process_check.wav")
    player = AudioPlayer(dict(directory=os.path.join(ROOT, "assets", "audio"), device="wav", wav_path=path, mode="process",
                              mp3_folders=[root], underwater_fade=0.0))
    stats = {}
    try:
        t0 = time.time()
        player.send([("music", 1, "pad", 1.0)])
        sent = set()
        while time.time() - t0 < 5.5:
            time.sleep(1 / 60)
            player.poll()
            now = time.time() - t0
            if now > 1.0 and "beep" not in sent:
                sent.add("beep")
                player.send([("sfx", "beep", None, 1.0, False)])
            if now > 2.0 and "voice" not in sent:
                sent.add("voice")
                player.send([("sfx", "voice.mp3" if FFMPEG else "beep", None, 1.0, False)])
            if now > 3.0 and "water" not in sent:
                sent.add("water")
                player.send([("underwater", True)])
            if now > 4.0 and "beep2" not in sent:
                sent.add("beep2")
                player.send([("sfx", "beep", None, 1.0, False)])
        stats = dict(player.stats)
        assert player.alive and not player.error, player.error
    finally:
        player.close()
    with wave.open(path) as w:
        pcm = np.frombuffer(w.readframes(w.getnframes()), dtype="<i2").reshape(-1, 2)[:, 0].astype(np.float64) / 32768
    assert len(pcm) > 5 * RATE, len(pcm)
    # The speakers' clock is the wall clock, and a busy computer starts the second process late: so the sounds are looked for by their
    # pitch inside wide windows around the time they were sent (the loudest 0.1 s of each), not at one exact moment.
    def loudest(start, end, low, high):
        return max(band_energy(pcm[int(t * RATE):int((t + 0.1) * RATE)], low, high) for t in np.arange(start, end, 0.05))
    pitch_pad = dominant_frequency(pcm[int(0.3 * RATE):int(0.8 * RATE)], RATE)
    assert abs(pitch_pad - 300) < 3, pitch_pad                                       # the music channel plays
    beep_clear = loudest(0.8, 2.2, 1500, 1700)           # the 1.6 kHz beep (sent at 1.0 s) before the flag
    beep_wet = loudest(3.8, 5.2, 1500, 1700)             # ... and the same beep (sent at 4.0 s) after it
    voice = loudest(1.8, 3.2, 1800, 2200)                # the 2 kHz voice (an MP3 when ffmpeg is there)
    assert beep_clear > 1.0 and voice > 1.0 and beep_wet > 1e-6, (beep_clear, beep_wet, voice)   # (all three were really heard)
    drop = 10 * np.log10(beep_wet / beep_clear)
    assert -29 < drop < -19, drop                                                      # 4th-order Butterworth at 800 Hz: -24 dB at 1.6 kHz
    assert "pad" in stats.get("mp3", {}).get("music", []) and stats["mp3"]["underwater"] is True, stats.get("mp3")
    ok("separate process: music + effects (%s) + the underwater flag arrive as sound (a 1.6 kHz beep is %.0f dB quieter under water: the filter says -24)"
       % ("a WAV and a real MP3" if FFMPEG else "WAV files; no ffmpeg here for an MP3", -drop))
    os.remove(path)


def check_the_audio_file_tool():
    tool = os.path.join(ROOT, "tools", "check_audio_file.py")
    root = fresh_folder()
    wav = write_wav(os.path.join(root, "x.wav"), tone(440, 0.5, 0.5))
    done = subprocess.run([sys.executable, "-I", tool, wav], capture_output=True, text=True, timeout=60)
    assert done.returncode == 0 and "440" in done.stdout and "OK" in done.stdout, done.stdout + done.stderr
    bad = os.path.join(root, "bad.mp3")
    with open(bad, "wb") as f:
        f.write(b"junk" * 50)
    done = subprocess.run([sys.executable, "-I", tool, bad], capture_output=True, text=True, timeout=60)
    assert done.returncode != 0 and "could not read" in done.stdout, done.stdout + done.stderr
    ok("tools/check_audio_file.py: a good file gets a report (decoder, length, pitch), a bad one says why and the exit code is 1")


# ======================================================================================================================
# the demo sounds (assets/mp3, made by tools/make_demo_audio.py)
# ======================================================================================================================
def check_demo_sounds_fit_together():
    """The shipped demo files, played through the real mixer: the three layers started at different moments stay in step."""
    folders = default_folders(ROOT)
    music = {n: find_file("music", n, folders) for n in ("demo_drums", "demo_bass", "demo_lead")}
    effects = {n: find_file("sfx", n, folders) for n in ("demo_coin", "demo_hit", "demo_laser", "demo_siren")}
    if None in list(music.values()) + list(effects.values()):
        print("  SKIPPED: the demo files are not in assets/mp3 (python tools/make_demo_audio.py makes them)")
        return
    clips = {n: load_clip(p, RATE) for n, p in music.items()}
    lengths = {n: len(c.samples) for n, c in clips.items()}
    assert len(set(lengths.values())) == 1, "the three layers have to be exactly the same length: %s" % lengths
    length = lengths["demo_drums"]
    decoder = clips["demo_drums"].decoder
    if decoder == "ffmpeg":
        assert length == 8 * RATE, "8.000 seconds exactly (4 bars at 120 BPM), read by ffmpeg: %d" % length
    else:                                       # (another reader may keep the few milliseconds of padding an MP3 encoder adds)
        assert abs(length - 8 * RATE) < 0.07 * RATE, length
    full = sum(f32(c.samples) for c in clips.values())
    assert float(np.abs(full).max()) < 0.9, "all three together stay below the loudest sound there is: %.3f" % float(np.abs(full).max())

    m = Mp3Mixer(RATE, folders=folders, threaded=False)
    m.apply(("music", 1, "demo_drums", 1.0))
    start = render(m, 180)                                                      # 3.000 seconds of the drums alone
    assert same(start, f32(clips["demo_drums"].samples[:180 * FRAME]), 1e-6)
    m.apply(("music", 2, "demo_bass", 1.0))                                     # the bass and the lead start now,
    m.apply(("music", 3, "demo_lead", 1.0))                                     # 3 seconds into the drums
    assert m.music.clock == 180 * FRAME
    render(m, 1)                                                                # (the block they fade in)
    first = m.music.clock
    blocks = 2 * length // FRAME + 20                                           # a bit more than two rounds: the loop point is in it
    got = render(m, blocks)
    index = (first + np.arange(len(got))) % length
    want = sum(f32(c.samples[index]) for c in clips.values())
    assert same(got, want, 1e-5), "joined at 3.0 s, in step, through the loop point and again: max difference %.2g" % float(np.abs(got - want).max())
    assert (first + len(got)) // length >= 2, "(the test really crossed the loop point twice)"

    # the four effects on the four channels at once: every one is heard exactly as it is in its file
    m = Mp3Mixer(RATE, folders=folders, threaded=False)
    sounds = {n: load_clip(p, RATE).samples for n, p in effects.items()}
    for n in sounds:
        m.apply(("sfx", n, None, 1.0, False))
    assert all(v is not None for v in m.sfx.voices), "four effects fill the four channels"
    longest = max(len(x) for x in sounds.values())
    got = render(m, longest // FRAME + 2)
    want = np.zeros_like(got)
    for x in sounds.values():
        want[:len(x)] += f32(x)
    assert same(got, want, 1e-5), "four effects at once"
    ok("the demo layers (%s, %.3f s each) stay in step when joined at 3.0 s, through two loop points; the four demo effects play together" % (decoder, length / RATE))


def check_the_demo_sound_tool():
    import contextlib
    import importlib.util
    import io
    spec = importlib.util.spec_from_file_location("make_demo_audio", os.path.join(ROOT, "tools", "make_demo_audio.py"))
    tool = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(tool)

    def run(*args):
        with contextlib.redirect_stdout(io.StringIO()) as out:
            code = tool.main(list(args))
        return code, out.getvalue()

    a, b = os.path.join(TMP, "demo_a"), os.path.join(TMP, "demo_b")
    assert run("--wav", "--out", a)[0] == 0 and run("--wav", "--out", b)[0] == 0
    names = [rel for rel, _, _ in list_files("music", [a])] + ["sfx/" + rel for rel, _, _ in list_files("sfx", [a])]
    assert names == ["demo_bass.wav", "demo_drums.wav", "demo_lead.wav", "sfx/demo_coin.wav", "sfx/demo_hit.wav", "sfx/demo_laser.wav",
                     "sfx/demo_siren.wav"], names
    for rel in ("music/demo_bass.wav", "music/demo_drums.wav", "music/demo_lead.wav", "sfx/demo_siren.wav"):
        with open(os.path.join(a, rel), "rb") as f1, open(os.path.join(b, rel), "rb") as f2:
            assert f1.read() == f2.read(), "the same files every time: " + rel
    stems = [load_clip(os.path.join(a, "music", n + ".wav"), RATE) for n in ("demo_drums", "demo_bass", "demo_lead")]
    assert [len(c.samples) for c in stems] == [8 * RATE] * 3 and all(c.decoder == "wave" for c in stems), "WAV: read exactly, 8.000 s"
    # without ffmpeg there are no .mp3 files and it says so (and what to do) instead of failing
    real_which = tool.shutil.which
    tool.shutil.which = lambda name: None
    try:
        code, text = run("--out", os.path.join(TMP, "demo_c"))
    finally:
        tool.shutil.which = real_which
    assert code == 1 and "--wav" in text and not os.path.exists(os.path.join(TMP, "demo_c")), text
    errors, gaps = [], []
    if FFMPEG:
        c = os.path.join(TMP, "demo_mp3")
        assert run("--out", c)[0] == 0
        by_ffmpeg = [("ffmpeg", decode_ffmpeg)]                 # (the one reader that cuts the encoder's padding off: exact lengths)
        for n in ("demo_drums", "demo_bass", "demo_lead"):
            fresh = load_clip(os.path.join(c, "music", n + ".mp3"), RATE, by_ffmpeg).samples
            assert len(fresh) == 8 * RATE
            exact = load_clip(os.path.join(a, "music", n + ".wav"), RATE).samples
            error = level_db(f32(fresh) - f32(exact)) - level_db(f32(exact))
            errors.append(error)
            assert error < -12, "%s: the MP3 is the WAV, only lossy (%.1f dB)" % (n, error)
            shipped = find_file("music", n + ".mp3", default_folders(ROOT))
            if shipped:      # the files in assets/mp3 are what this tool makes today (somebody changed the tool and forgot to run it?)
                old = load_clip(shipped, RATE, by_ffmpeg).samples
                assert len(old) == len(exact)
                gap = level_db(f32(old) - f32(exact)) - level_db(f32(exact))
                assert gap < -12, "assets/mp3/music/%s.mp3 is not what tools/make_demo_audio.py makes now (%.1f dB): run the tool again" % (n, gap)
                gaps.append(gap)
    ok("tools/make_demo_audio.py: --wav gives the same 7 files every time (3 layers of exactly 8.000 s), says what to do without ffmpeg%s"
       % ("; its .mp3 files differ from the WAV by %.0f dB at most (lossy coding), and the ones in assets/mp3 by %s" % (
           max(errors), "%.0f dB" % max(gaps) if gaps else "- (not there)") if FFMPEG else ""))


CHECKS = [
    check_wav_files_of_every_common_kind, check_wav_at_another_rate_is_resampled, check_unreadable_files_say_why,
    check_readers_are_tried_in_order, check_pygame_reader_against_a_stand_in, check_mp3_files_through_ffmpeg,
    check_cache_loader_and_changed_files, check_finding_files,
    check_sfx_plays_exactly_what_is_in_the_file, check_sfx_four_channels_and_taking_the_oldest, check_sfx_mixing_loop_and_volume,
    check_sfx_retrigger_makes_no_click, check_wrong_commands_are_only_notes,
    check_clock_a_channel_that_starts_late_joins_at_the_clock, check_clock_loop_restarts_every_channel_together,
    check_clock_stops_pauses_and_changes_leader, check_clock_same_song_again_and_volume_ramps,
    check_clock_replacing_a_song_crossfades, check_clock_waiting_for_a_slow_file, check_constants_agree_with_the_game_side,
    check_underwater_filter_follows_the_butterworth_curve, check_underwater_is_off_by_default_and_costs_nothing,
    check_underwater_fades_in_and_out_without_clicks, check_underwater_does_not_depend_on_the_block_size,
    check_engine_is_unchanged_when_the_channels_are_idle, check_underwater_muffles_the_sound_driver_and_the_mp3_channels,
    check_master_volume_and_pause_reach_the_mp3_channels, check_commands_and_stats_through_the_pump, check_a_restarted_engine_is_given_the_underwater_flag,
    check_game_side_commands,
    check_ops_travel_the_real_queue_loop, check_player_in_a_real_second_process_with_mp3_files, check_the_audio_file_tool,
    check_demo_sounds_fit_together, check_the_demo_sound_tool,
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
