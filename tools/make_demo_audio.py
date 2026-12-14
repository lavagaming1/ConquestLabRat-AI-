"""Makes the demo sounds for the MP3 channels: three music layers that fit together, and four sound effects.

    python tools/make_demo_audio.py             writes real .mp3 files into assets/mp3/music and assets/mp3/sfx   (needs ffmpeg)
    python tools/make_demo_audio.py --wav       writes .wav files instead - the game reads those with nothing installed
    python tools/make_demo_audio.py --out DIR   writes into DIR/music and DIR/sfx instead of assets/mp3

The three music files are ONE little song cut into three layers - drums, bass and lead - and each of them is exactly
8.000 seconds long (4 bars of 4/4 at 120 beats per minute).  That is what they are for.  Open the sound test (F1, then F8,
then Right until the MP3 FILES list), play the drums on music channel 1 (Enter), wait a few seconds, then press 2 on the
bass and 3 on the lead: they do not start from their second 0, they join the second the drums are at - on the beat.
When the drums reach the end of their 8 seconds, all three start again together.

The sound effects are four short sounds (a coin, a hit, a laser, a siren) to try the four effect channels on: play one
with Enter (the first free channel) or with the keys 1-4 (that channel) - press them quickly and you hear several at once.

Everything is made from sine waves and noise in this one file (numpy only), so you can read how a sound is built, change
a note or a drum pattern, and run it again.  The noise is made with a fixed seed: you get the same files every time.
"""
import argparse
import os
import shutil
import subprocess
import sys
import tempfile
import wave

import numpy as np

HERE = os.path.dirname(os.path.abspath(__file__))
RATE = 44100                              # samples per second (the audio engine of the game works at this rate too)
BPM = 120                                 # beats per minute
BEAT = 60.0 / BPM                         # one beat lasts 0.5 seconds
STEP = BEAT / 2                           # one eighth note lasts 0.25 seconds: a bar has 8 of them ("steps")
BAR = 4 * BEAT                            # one bar lasts 2 seconds
BARS = 4
FRAMES = int(round(BARS * BAR * RATE))    # 352800 samples = exactly 8.000 seconds: every music file has exactly this length


# =========================================================================================================
# small helpers
# =========================================================================================================
def seconds(length):
    """The time of every sample of a sound that lasts `length` seconds: 0, 1/44100, 2/44100, ... (a numpy array).
    Every instrument below is a formula in t, and this is the t."""
    return np.arange(int(round(length * RATE))) / RATE


def normalise(sound):
    """The same sound scaled so that its loudest sample is exactly 1.0 (or -1.0)."""
    return sound / np.max(np.abs(sound))


def place(track, sound, start, pan=0.0):
    """Adds the mono `sound` into the stereo `track` (two columns: left and right), `start` seconds from its beginning.
    pan: -1 = only the left speaker, 0 = both, +1 = only the right one.
    What runs past the end of the track carries on at its beginning, so a loop is seamless: a cymbal that is still
    ringing after the last beat is heard again at the start of the next round."""
    first = int(round(start * RATE))
    index = (first + np.arange(len(sound))) % len(track)       # (the % makes position 352800 into position 0 again)
    track[index, 0] += sound * (1.0 - max(pan, 0.0))
    track[index, 1] += sound * (1.0 + min(pan, 0.0))


def envelope(t, length, attack, decay, release):
    """How loud a note is over time (a number from 0 to 1 for each sample): it rises in `attack` seconds, then fades with
    the time constant `decay`, and when `length` seconds are over it dies away within `release` seconds."""
    rise = np.minimum(t / attack, 1.0)
    fall = np.exp(-t / decay)
    end = np.clip((length + release - t) / release, 0.0, 1.0)
    return rise * fall * end


def fade_ends(sound, length=0.01):
    """A very short fade in and out, so that a sound never starts or stops with a click."""
    n = min(int(length * RATE), len(sound) // 2)
    sound = sound.copy()
    sound[:n] *= np.linspace(0.0, 1.0, n)
    sound[len(sound) - n:] *= np.linspace(1.0, 0.0, n)
    return sound


# =========================================================================================================
# the instruments (each one returns a mono numpy array)
# =========================================================================================================
def kick():
    t = seconds(0.4)
    pitch = 48 + 130 * np.exp(-t / 0.03)             # the pitch falls from about 180 Hz to 48 Hz in a few hundredths of a second: "boom"
    phase = 2 * np.pi * np.cumsum(pitch) / RATE      # a pitch that changes: add up how far the wave has turned so far
    return normalise(np.sin(phase) * np.exp(-t / 0.12))


def snare(rng):
    t = seconds(0.25)
    noise = rng.standard_normal(len(t))
    noise = noise - 0.6 * np.concatenate(([0.0], noise[:-1]))     # minus (some of) the sample before: a crude high-pass filter
    noise = noise / np.std(noise)                                 # (scaled so that its average loudness is 1)
    body = np.sin(2 * np.pi * 185 * t) * np.exp(-t / 0.045)       # a short tone under the hiss
    return normalise(0.5 * noise * np.exp(-t / 0.055) + 0.3 * body)


def hat(rng, decay):
    t = seconds(max(0.06, decay * 5))
    noise = np.diff(rng.standard_normal(len(t)), prepend=0.0)     # the difference of neighbours: only the highest frequencies are left
    return normalise(noise * np.exp(-t / decay))


def bass_note(freq, length):
    """A saw wave with only its lowest harmonics (a dull, warm buzz) and a clean sine one octave below it."""
    t = seconds(length + 0.05)
    buzz = np.zeros(len(t))
    for k in range(1, int(1200 / freq) + 1):                      # k = 1, 2, 3 ...: the harmonics up to 1200 Hz, each 1/k as loud
        buzz += np.sin(2 * np.pi * k * freq * t) / k
    sub = np.sin(np.pi * freq * t)                                # (pi, not 2 pi: half the frequency)
    return (0.55 * buzz + 0.7 * sub) * envelope(t, length, 0.004, 0.35, 0.05)


def lead_note(freq, length):
    """A thin pulse wave (high for a quarter of each turn): the classic chiptune lead.  It is built from its harmonics,
    only those below 16 kHz, so that it does not alias (a harsh whistle that a plain on/off wave gets)."""
    t = seconds(length + 0.05)
    duty = 0.25
    tone = np.zeros(len(t))
    for k in range(1, int(16000 / freq) + 1):
        tone += (2 / (k * np.pi)) * np.sin(k * np.pi * duty) * np.cos(2 * np.pi * k * freq * t - k * np.pi * duty)
    return tone * envelope(t, length, 0.003, 0.4, 0.05)


def blip(freq, length, decay):
    """A soft square wave (a sine plus its 3rd and 5th harmonics) that dies away: the coin."""
    t = seconds(length)
    phase = 2 * np.pi * freq * t
    return (np.sin(phase) + np.sin(3 * phase) / 3 + np.sin(5 * phase) / 5) * envelope(t, length, 0.002, decay, 0.01)


# =========================================================================================================
# the song: three layers, each exactly FRAMES samples long
# =========================================================================================================
def make_drums():
    rng = np.random.default_rng(7)                # a random generator with a fixed seed: the same "random" noise every time
    boom, crack = kick(), snare(rng)
    closed, opened = hat(rng, 0.018), hat(rng, 0.09)
    track = np.zeros((FRAMES, 2))
    for bar in range(BARS):
        start = bar * BAR
        for step in (0, 4):                                       # the kick on beats 1 and 3 (steps 0 and 4)
            place(track, boom * 0.95, start + step * STEP)
        if bar % 2 == 1:                                          # one more kick on the "and" of beat 3 in bars 2 and 4
            place(track, boom * 0.8, start + 5 * STEP)
        for step in (2, 6):                                       # the snare on beats 2 and 4
            place(track, crack * 0.55, start + step * STEP)
        for step in range(8):                                     # the hi-hat on every eighth note, the off-beats a little softer
            place(track, closed * (0.22 if step % 2 == 0 else 0.13), start + step * STEP, pan=0.35)
    last = (BARS - 1) * BAR                                       # a fill in the last half bar: it leads into the loop point
    for i, level in enumerate((0.35, 0.45, 0.6)):
        place(track, crack * level, last + (6.5 + i * 0.5) * STEP)
    place(track, opened * 0.25, last + 7.5 * STEP, pan=0.35)
    return track


def make_bass():
    track = np.zeros((FRAMES, 2))
    roots = (110.00, 87.31, 130.81, 98.00)                        # A, F, C, G: one chord per bar
    pattern = ((0, 1, 2), (3, 1, 1), (4, 1, 2), (6, 2, 1), (7, 1, 1))     # (step in the bar, octave multiplier, length in steps)
    for bar, root in enumerate(roots):
        for step, octave, length in pattern:
            place(track, bass_note(root * octave, length * STEP * 0.9), bar * BAR + step * STEP)
    return track


def make_lead():
    dry = np.zeros((FRAMES, 2))
    arpeggios = (                                                 # eight notes per bar, going up and down the notes of the chord
        (440.00, 523.25, 659.25, 880.00, 659.25, 523.25, 440.00, 659.25),     # A minor:  A C E A E C A E
        (349.23, 440.00, 523.25, 698.46, 523.25, 440.00, 349.23, 523.25),     # F:        F A C F C A F C
        (523.25, 659.25, 783.99, 1046.50, 783.99, 659.25, 523.25, 783.99),    # C:        C E G C G E C G
        (392.00, 493.88, 587.33, 783.99, 587.33, 493.88, 587.33, 659.25),     # G:        G B D G D B D E  (the E leads back to the A)
    )
    for bar, notes in enumerate(arpeggios):
        for step, freq in enumerate(notes):
            place(dry, lead_note(freq, STEP * 0.8), bar * BAR + step * STEP)
    # an echo that bounces between the speakers: the notes again a dotted eighth later (quieter, only in the right speaker)
    # and a dotted quarter later (quieter still, only in the left one).
    # np.roll shifts the whole track and brings what falls off the end back at the start, so the echo loops seamlessly too.
    mono = dry[:, 0]
    echo1 = np.roll(mono, int(round(0.75 * BEAT * RATE)))
    echo2 = np.roll(mono, int(round(1.5 * BEAT * RATE)))
    return np.stack([mono + 0.22 * echo2, mono + 0.45 * echo1], axis=1)


def make_music():
    """{name: stereo numpy array of exactly FRAMES samples}.  Each layer gets the average loudness (the rms: the square root
    of the mean of the squares) it should have next to the others, and then all three are made quieter by the same factor
    if - played together - they would get louder than 0.85 (the loudest a speaker can do is 1.0: more would crackle)."""
    layers = {"demo_drums": (make_drums(), 0.10), "demo_bass": (make_bass(), 0.10), "demo_lead": (make_lead(), 0.08)}
    stems = {name: track / np.sqrt(np.mean(track ** 2)) * loudness for name, (track, loudness) in layers.items()}
    together = np.max(np.abs(sum(stems.values())))
    if together > 0.85:
        stems = {name: track * (0.85 / together) for name, track in stems.items()}
    return stems


# =========================================================================================================
# the sound effects
# =========================================================================================================
def stereo(sound):
    return np.stack([sound, sound], axis=1)


def make_effects():
    rng = np.random.default_rng(11)
    effects = {}

    coin = np.zeros((int(0.6 * RATE), 2))                         # two notes: B, then the E above it
    place(coin, blip(987.77, 0.09, 0.2), 0.0)
    place(coin, blip(1318.51, 0.45, 0.12), 0.08)
    effects["demo_coin"] = normalise(coin) * 0.6

    t = seconds(0.5)                                              # a dull thump: smoothed noise plus a low sine that falls in pitch
    noise = np.convolve(rng.standard_normal(len(t)), np.ones(8) / 8, mode="same")      # the average of 8 neighbours: no hiss
    thud = np.sin(2 * np.pi * np.cumsum(35 + 70 * np.exp(-t / 0.06)) / RATE)
    hit = 0.8 * normalise(noise) * np.exp(-t / 0.07) + normalise(thud) * np.exp(-t / 0.15)
    effects["demo_hit"] = stereo(fade_ends(normalise(hit) * 0.8))

    t = seconds(0.4)                                              # a "pew": a pitch that falls from 2400 Hz towards 300 Hz
    phase = 2 * np.pi * np.cumsum(300 + 2100 * np.exp(-t / 0.08)) / RATE
    laser = (np.sin(phase) + np.sin(3 * phase) / 3) * (1.0 - t / 0.4) ** 1.5
    effects["demo_laser"] = stereo(fade_ends(normalise(laser) * 0.6))

    t = seconds(1.2)                                              # a siren: two notes taking turns, 0.15 seconds each
    freq = np.where((t // 0.15) % 2 == 0, 660.0, 880.0)
    phase = 2 * np.pi * np.cumsum(freq) / RATE                    # (summing keeps the wave continuous when the note changes)
    siren = np.sin(phase) + 0.3 * np.sin(2 * phase)
    effects["demo_siren"] = stereo(fade_ends(normalise(siren) * 0.5, 0.02))
    return effects


# =========================================================================================================
# writing the files
# =========================================================================================================
def write_wav(path, samples):
    """16-bit stereo, 44100 Hz: the one WAV kind the game can always read with nothing installed."""
    data = np.clip(np.round(samples * 32767), -32768, 32767).astype("<i2")
    with wave.open(path, "wb") as out:
        out.setnchannels(2)
        out.setsampwidth(2)
        out.setframerate(RATE)
        out.writeframes(data.tobytes())


def save(base, samples, as_wav, bitrate):
    """Writes base + ".wav" (or base + ".mp3", made by ffmpeg) and returns the path."""
    os.makedirs(os.path.dirname(base), exist_ok=True)
    if as_wav:
        write_wav(base + ".wav", samples)
        return base + ".wav"
    with tempfile.TemporaryDirectory() as scratch:               # (the temporary .wav is deleted by itself afterwards)
        wav_path = os.path.join(scratch, "in.wav")
        write_wav(wav_path, samples)
        subprocess.run(["ffmpeg", "-y", "-loglevel", "error", "-i", wav_path, "-c:a", "libmp3lame", "-b:a", bitrate, base + ".mp3"],
                       check=True)
    return base + ".mp3"


def main(argv=None):
    parser = argparse.ArgumentParser(description="Makes the demo sounds for the MP3 channels (see the top of this file).")
    parser.add_argument("--wav", action="store_true", help="write .wav files instead of .mp3 (no ffmpeg needed)")
    parser.add_argument("--out", default=os.path.join(HERE, "..", "assets", "mp3"), help="the folder that gets music/ and sfx/ (default: assets/mp3)")
    args = parser.parse_args(argv)
    if not args.wav and shutil.which("ffmpeg") is None:
        print("ffmpeg is not installed, so no .mp3 files can be made.  Run it with --wav to make .wav files instead.")
        return 1
    out = os.path.abspath(args.out)
    written = []
    for kind, sounds, bitrate in (("music", make_music(), "192k"), ("sfx", make_effects(), "128k")):
        for name, samples in sounds.items():
            path = save(os.path.join(out, kind, name), samples, args.wav, bitrate)
            written.append((os.path.relpath(path, out), len(samples) / RATE, 20 * np.log10(np.max(np.abs(samples)))))
    for name, length, peak in written:
        print("  %-22s %6.3f s   loudest %5.1f dB" % (name, length, peak))
    other = ".mp3" if args.wav else ".wav"
    leftovers = [name for name, _, _ in written if os.path.exists(os.path.join(out, os.path.splitext(name)[0] + other))]
    if leftovers:
        print("Note: %d demo file(s) also exist as %s files from an earlier run - delete those if you want each sound listed once."
              % (len(leftovers), other))
    print("Written to %s" % out)
    return 0


if __name__ == "__main__":
    sys.exit(main())
