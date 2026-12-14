"""Reads sound files (MP3, OGG, WAV, FLAC) into memory: the clips the MP3 channels play (audio/mp3_channels.py).

    clip = load_clip("assets_custom/mp3/sfx/splash.mp3", 44100)
    clip.samples        # an int16 array of shape (n, 2): stereo, at the rate the game plays at
    clip.seconds

Every file is read ONCE, completely, into such an array (a 3-minute song is about 30 MB).  After that, playing it is only
reading numbers out of the array - which is why the channels can be exactly in step with each other: they all read the same
sample number at the same moment, there is no second clock that could drift.

Which program reads the file?  These are tried in this order, until one of them works:

    wave     Python's own WAV reader (plain PCM files, 8 / 16 / 24 / 32 bit).  Needs nothing.
    pygame   pygame.mixer.Sound(path): SDL_mixer reads MP3 / OGG / FLAC / WAV and converts to the game's format.
    ffmpeg   the ffmpeg program, when it is installed (a spare - the game does not need it).

If none of them can read a file you get one message that says what each of them said.
"""
import collections
import os
import queue
import shutil
import subprocess
import threading
import time
import wave

import numpy as np

EXTENSIONS = (".mp3", ".ogg", ".wav", ".flac")      # a name without an extension is looked for with these, in this order
SCALE = 1.0 / 32768.0                               # int16 -> -1.0 ... +1.0


class AudioFileError(Exception):
    """A sound file that cannot be used.  str(error) says why."""


class Clip:
    """One sound file, in memory."""

    def __init__(self, path, samples, rate, decoder, mtime=0.0):
        self.path = path
        self.name = os.path.splitext(os.path.basename(path))[0]
        self.samples = samples                      # int16, shape (n, 2)
        self.rate = rate
        self.decoder = decoder                      # which reader worked ("wave", "pygame", "ffmpeg")
        self.mtime = mtime                          # the file's time stamp: a file that changed is read again

    @property
    def seconds(self):
        return len(self.samples) / float(self.rate)

    @property
    def nbytes(self):
        return self.samples.nbytes


# ======================================================================================================================
# the readers
# ======================================================================================================================
def to_stereo(data, channels):
    """(n, channels) of any integer type -> (n, 2) int16.  Mono is played on both sides; more than two channels: the first two."""
    data = data.reshape(-1, channels)
    if channels == 1:
        data = np.repeat(data, 2, axis=1)
    elif channels > 2:
        data = data[:, :2]
    return np.ascontiguousarray(data, dtype=np.int16)


def resample(samples, from_rate, to_rate):
    """(n, 2) int16 at from_rate -> at to_rate, by linear interpolation.  Only the WAV reader uses this (and only for files that
    are not at the game's rate); pygame and ffmpeg convert while they read, with better maths."""
    if from_rate == to_rate or len(samples) == 0:
        return samples
    count = max(1, int(round(len(samples) * to_rate / float(from_rate))))
    position = np.arange(count, dtype=np.float64) * (from_rate / float(to_rate))      # where each new sample lies in the old one
    low = np.minimum(position.astype(np.int64), len(samples) - 1)
    high = np.minimum(low + 1, len(samples) - 1)
    fraction = (position - low)[:, None]
    return np.rint(samples[low] * (1.0 - fraction) + samples[high] * fraction).astype(np.int16)


def decode_wav(path, rate, exact_rate=True):
    """Plain PCM WAV files.  With exact_rate a file at another rate is refused (so a better reader gets the chance first)."""
    try:
        with wave.open(path, "rb") as f:
            channels, width, file_rate = f.getnchannels(), f.getsampwidth(), f.getframerate()
            raw = f.readframes(f.getnframes())
    except (wave.Error, EOFError) as exc:
        raise AudioFileError("not a plain PCM WAV file (%s)" % exc)
    if exact_rate and file_rate != rate:
        raise AudioFileError("it is %d Hz and the game plays at %d Hz" % (file_rate, rate))
    if width == 1:                                  # 8 bit WAV files are unsigned
        data = (np.frombuffer(raw, dtype=np.uint8).astype(np.int16) - 128) << 8
    elif width == 2:
        data = np.frombuffer(raw[:len(raw) // 2 * 2], dtype="<i2")
    elif width == 3:                                # 24 bit: keep the top 16 bits of each 3-byte number
        b = np.frombuffer(raw[:len(raw) // 3 * 3], dtype=np.uint8).reshape(-1, 3)
        top = (b[:, 2].astype(np.uint32) << 24) | (b[:, 1].astype(np.uint32) << 16) | (b[:, 0].astype(np.uint32) << 8)
        data = (top.view(np.int32) >> 16).astype(np.int16)
    elif width == 4:
        data = (np.frombuffer(raw[:len(raw) // 4 * 4], dtype="<i4") >> 16).astype(np.int16)
    else:
        raise AudioFileError("a %d-byte sample size" % width)
    data = data[:len(data) // channels * channels]
    return resample(to_stereo(data, channels), file_rate, rate)


def decode_pygame(path, rate):
    """pygame.mixer.Sound(path).  SDL_mixer reads the file and converts it to what the mixer was opened with (the audio process
    opens it as 44100 Hz / 16 bit / stereo before anything is played), get_raw() hands the converted samples over."""
    try:
        import pygame
    except ImportError:
        raise AudioFileError("pygame is not installed")
    opened = pygame.mixer.get_init()
    if not opened:
        raise AudioFileError("the pygame mixer is not open in this process")
    mixer_rate, fmt, channels = opened
    if fmt != -16:
        raise AudioFileError("the pygame mixer is not 16 bit (format %r)" % (fmt,))
    try:
        raw = pygame.mixer.Sound(path).get_raw()
    except Exception as exc:                        # (pygame.error: the format is not supported, the file is damaged ...)
        raise AudioFileError("pygame could not read it: %s" % exc)
    data = np.frombuffer(raw[:len(raw) // 2 * 2], dtype=np.int16)
    return resample(to_stereo(data[:len(data) // channels * channels], channels), mixer_rate, rate)


def decode_ffmpeg(path, rate):
    """The ffmpeg program: any format, already converted to stereo 16 bit at `rate`."""
    exe = shutil.which("ffmpeg")
    if exe is None:
        raise AudioFileError("ffmpeg is not installed")
    command = [exe, "-v", "error", "-nostdin", "-i", path, "-f", "s16le", "-acodec", "pcm_s16le", "-ac", "2",
               "-ar", str(int(rate)), "-"]
    extra = {"creationflags": 0x08000000} if os.name == "nt" else {}      # (CREATE_NO_WINDOW: no black window flashing up)
    try:
        done = subprocess.run(command, stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=300, **extra)
    except (OSError, subprocess.TimeoutExpired) as exc:
        raise AudioFileError("ffmpeg did not run: %s" % exc)
    if done.returncode != 0 or not done.stdout:
        why = done.stderr.decode("utf-8", "replace").strip().splitlines()
        raise AudioFileError("ffmpeg could not read it: %s" % (why[-1] if why else "no sound came out"))
    data = np.frombuffer(done.stdout[:len(done.stdout) // 4 * 4], dtype="<i2")
    return to_stereo(data, 2)


def readers_for(path):
    """The readers to try for this file, in order: [(name, function(path, rate) -> int16 (n, 2))]."""
    wav = os.path.splitext(path)[1].lower() == ".wav"
    chain = [("wave", decode_wav)] if wav else []
    chain += [("pygame", decode_pygame), ("ffmpeg", decode_ffmpeg)]
    if wav:                                         # a WAV at another rate: only when nothing better could read it
        chain.append(("wave, rough resampling", lambda p, r: decode_wav(p, r, exact_rate=False)))
    return chain


def load_clip(path, rate, readers=None):
    """Reads a file.  `readers` replaces the list above (the tests use that).  Raises AudioFileError."""
    if not os.path.isfile(path):
        raise AudioFileError("the file does not exist: %s" % path)
    tried = []
    for name, reader in (readers_for(path) if readers is None else readers):
        try:
            samples = reader(path, rate)
        except AudioFileError as exc:
            tried.append("%s: %s" % (name, exc))
            continue
        except Exception as exc:                    # (a bug in a reader must not take the sound down: the next reader gets a go)
            tried.append("%s: %s: %s" % (name, type(exc).__name__, exc))
            continue
        if len(samples) == 0:
            tried.append("%s: there is no sound in it" % name)
            continue
        return Clip(path, samples, rate, name, os.path.getmtime(path))
    raise AudioFileError("could not read %s\n    %s\n    (MP3 needs pygame with MP3 support or ffmpeg; "
                         "a .wav file with 16 bit samples at 44100 Hz always works)" % (os.path.basename(path), "\n    ".join(tried)))


# ======================================================================================================================
# where the files are
# ======================================================================================================================
def default_folders(root):
    """The folders that hold `sfx/` and `music/` sub-folders, the most important first: yours, then the ones that came with the
    game (the same rule as for pictures: assets_custom/ before assets/)."""
    return [os.path.join(root, "assets_custom", "mp3"), os.path.join(root, "assets", "mp3")]


def find_file(kind, name, folders):
    """`kind` is "sfx" or "music".  `name` is "splash", "boss/phase1" (a sub-folder), "splash.mp3" or a full path.
    Returns the path of the file, or None."""
    if os.path.isabs(name):
        return name if os.path.isfile(name) else None
    names = [name] if os.path.splitext(name)[1].lower() in EXTENSIONS else [name + ext for ext in EXTENSIONS]
    for folder in folders:
        for candidate in names:
            path = os.path.join(folder, kind, *candidate.split("/"))
            if os.path.isfile(path):
                return path
    return None


def list_files(kind, folders):
    """Every sound file in the `kind` folders: [(name as it is played, path, index of the folder it was found in)], yours first.
    A name that is in two folders is listed once (the first one wins, like find_file)."""
    seen = set()
    found = []
    for index, folder in enumerate(folders):
        top = os.path.join(folder, kind)
        for here, _, files in sorted(os.walk(top)):
            for file_name in sorted(files):
                base, ext = os.path.splitext(file_name)
                if ext.lower() not in EXTENSIONS:
                    continue
                relative = os.path.relpath(os.path.join(here, file_name), top).replace(os.sep, "/")
                if relative in seen:
                    continue
                seen.add(relative)
                found.append((relative, os.path.join(here, file_name), index))
    return found


# ======================================================================================================================
# the memory of decoded files, and the thread that fills it
# ======================================================================================================================
class ClipCache:
    """Decoded clips by path.  When the total gets past `max_bytes` the clip that was used longest ago is dropped (one that is
    playing right now stays alive anyway: its voice holds on to the array)."""

    def __init__(self, max_bytes=400 * 1024 * 1024):
        self.max_bytes = max_bytes
        self._clips = collections.OrderedDict()
        self._lock = threading.Lock()

    def get(self, path):
        with self._lock:
            clip = self._clips.get(path)
            if clip is not None:
                self._clips.move_to_end(path)
            return clip

    def put(self, path, clip):
        with self._lock:
            self._clips[path] = clip
            self._clips.move_to_end(path)
            while len(self._clips) > 1 and self._total() > self.max_bytes:
                self._clips.popitem(last=False)

    def drop(self, path):
        with self._lock:
            self._clips.pop(path, None)

    def _total(self):
        return sum(c.nbytes for c in self._clips.values())

    def megabytes(self):
        with self._lock:
            return self._total() / 1048576.0


class ClipLoader:
    """Gets files into the cache - in a background thread, so that making the sound never waits for a disk or a decoder.

        loader.request(path)    returns the Clip if it is in the cache, otherwise starts reading it and returns None
        loader.failed[path]     why a file could not be read (the message of AudioFileError)

    threaded=False reads in the calling thread instead (the tests do that: the result is there when request() returns)."""

    def __init__(self, rate, cache, readers=None, threaded=True):
        self.rate = rate
        self.cache = cache
        self.readers = readers
        self.threaded = threaded
        self.failed = {}
        self.took = {}                              # path -> seconds the last read took
        self._failed_at = {}                        # path -> the file's time stamp when reading it failed
        self._asked = set()                         # paths that are queued or being read
        self._todo = queue.Queue()
        self._thread = None

    def request(self, path):
        try:
            stamp = os.path.getmtime(path)
        except OSError:
            stamp = None
        clip = self.cache.get(path)
        if clip is not None:
            if stamp is None or stamp == clip.mtime:
                return clip
            self.cache.drop(path)                   # the file was changed since it was read: read it again
        if path in self.failed and stamp != self._failed_at.get(path):
            del self.failed[path]                   # ... and so was one that could not be read: it may be fixed now
        if path in self._asked or path in self.failed:
            return None
        self._asked.add(path)
        if self.threaded:
            if self._thread is None:
                self._thread = threading.Thread(target=self._work, daemon=True, name="conquest-audio-files")
                self._thread.start()
            self._todo.put(path)
            return None
        self._read(path)
        return self.cache.get(path)

    def _work(self):
        while True:
            self._read(self._todo.get())

    def _read(self, path):
        started = time.perf_counter()
        try:
            self.cache.put(path, load_clip(path, self.rate, self.readers))
        except Exception as exc:                    # (AudioFileError says why in words; anything else is a bug - the thread must survive it)
            self.failed[path] = str(exc) if isinstance(exc, AudioFileError) else "%s: %s" % (type(exc).__name__, exc)
            try:
                self._failed_at[path] = os.path.getmtime(path)
            except OSError:
                self._failed_at[path] = None
        self.took[path] = time.perf_counter() - started
        self._asked.discard(path)

    def busy(self):
        return len(self._asked)
