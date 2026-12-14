"""The MP3 channels: more sound, next to the original sound driver.

    4 sound-effect channels    play a file whenever the game asks:  first free channel, or a channel of your choice
    3 music channels           play files that share ONE clock: a channel that starts while another one is at second 10
                               starts at second 10 too, and when the first one loops they all go back to the start together
    the underwater flag        everything that is heard (the sound driver AND these channels) is muffled

The game asks through game/sound.py (`world.sound.play_mp3_sfx("splash")` ...).  Those calls become commands, the commands
travel to the audio process like the driver's, and `AudioEngine` (audio/player.py) hands them to `Mp3Mixer.apply()`.  Once per
1/60 s `Mp3Mixer.mix()` adds this module's sound to what the sound driver made and applies the underwater filter to the sum.

Why the channels are mixed here, with numpy, and not by pygame's own channels
    pygame can start a sound, but not at second 10, and two pygame channels each run on their own clock (they drift apart, and
    cannot be told "restart together").  Here every music channel is just a list of numbers, and the one shared clock is just a
    number: "sample 441000".  Channel 1, 2 and 3 all read THEIR list at that same position - so they cannot be out of step, not
    even by one sample.  A filter on the whole mix is possible for the same reason.

The shared music clock, exactly
    * The clock counts samples and runs while at least one music channel is playing.  When all of them stop it goes back to 0.
    * The loop length is the length of the lowest-numbered channel that is playing (channel 1 when it is playing: it leads).
      When the clock reaches it, it goes back to 0 and EVERY channel restarts from the start of its file.
    * A channel that starts plays from the clock's position, not from the start of its file.
    * A file that is shorter than the loop is silent after its end (until the loop restarts); a longer one is cut at the loop's end.
    * pause() freezes the clock (START pauses the game and the music, like the original).

No clicks: a sound that is stopped or replaced fades out during one 1/60 s block, a music channel that joins in the middle of the
song fades in during one block, and a change of volume is a one-block ramp.  (A sound effect that starts is NOT faded in: it would
soften its first attack.)
"""
import collections
import os

import numpy as np

from audio.clips import EXTENSIONS, SCALE, ClipCache, ClipLoader, find_file
from audio.underwater import Underwater

SFX_CHANNELS = 4
MUSIC_CHANNELS = 3
MAX_VOLUME = 4.0                    # 1.0 = the file as it is; more makes it louder (and the mix may clip)

Want = collections.namedtuple("Want", "kind path channel volume loop")      # a play command that is waiting for its file


class Voice:
    """One clip being played: where it is in the clip, how loud it should be, and how loud it was at the end of the last block
    (the difference is spread over the next block, so a change of volume is a short ramp and not a click)."""
    __slots__ = ("clip", "pos", "volume", "gain", "loop", "dying", "order")

    def __init__(self, clip, volume=1.0, loop=False, order=0, gain=None):
        self.clip = clip
        self.pos = 0                                # next sample to read (sound effects, and voices that are fading out)
        self.volume = volume
        self.gain = volume if gain is None else gain
        self.loop = loop
        self.dying = False                          # fading out: the target volume is 0, the voice is dropped after the block
        self.order = order                          # 1, 2, 3 ... in the order the voices were started (the oldest gets stolen)

    def retire(self):
        self.dying = True
        return self

    def ramp(self, n):
        """The volume of each of the next n samples: a plain number when it does not change, else an array."""
        start = self.gain
        end = 0.0 if self.dying else self.volume
        self.gain = end
        if start == end:
            return end
        return np.linspace(start, end, n, endpoint=False, dtype=np.float32)

    def read(self, n):
        """The next n samples from `pos` on, with the volume applied: (float32 (n, 2), ended)."""
        data = self.clip.samples
        out = np.zeros((n, 2), dtype=np.float32)
        got = 0
        repeat = self.loop and not self.dying
        while got < n and len(data):
            take = min(n - got, len(data) - self.pos)
            out[got:got + take] = data[self.pos:self.pos + take]
            self.pos += take
            got += take
            if self.pos >= len(data):
                if not repeat:
                    break
                self.pos = 0
        apply_gain(out, self.ramp(n))
        return out, (self.pos >= len(data) and not repeat) or len(data) == 0


def apply_gain(block, gain):
    """block *= gain * (1 / 32768), in place.  `gain`: a number, or one number per row."""
    if isinstance(gain, np.ndarray):
        block *= (gain * SCALE)[:, None]
    else:
        block *= gain * SCALE


# ======================================================================================================================
# the 4 sound-effect channels
# ======================================================================================================================
class SfxChannels:
    """Each channel plays one file from its start to its end (or round and round, with loop).  Channels are 0 ... 3 in here;
    the game says 1 ... 4 (Mp3Mixer converts)."""

    def __init__(self):
        self.voices = [None] * SFX_CHANNELS
        self.counter = 0

    def play(self, clip, volume, loop, channel, fading):
        """channel None: the first free one - and when all four are busy, the one that started longest ago.  Whatever played on the
        channel before is faded out (it goes into `fading`).  Returns the channel that was used."""
        if channel is None:
            free = [i for i, v in enumerate(self.voices) if v is None]
            channel = free[0] if free else min(range(SFX_CHANNELS), key=lambda i: self.voices[i].order)
        if self.voices[channel] is not None:
            fading.append(self.voices[channel].retire())
        self.counter += 1
        self.voices[channel] = Voice(clip, volume, loop, self.counter)
        return channel

    def stop(self, channel, fading):
        for i in (range(SFX_CHANNELS) if channel is None else (channel,)):
            if self.voices[i] is not None:
                fading.append(self.voices[i].retire())
                self.voices[i] = None

    def render(self, n):
        """The sound of the channels for the next n samples, or None when they are all silent."""
        out = None
        for i, voice in enumerate(self.voices):
            if voice is None:
                continue
            block, ended = voice.read(n)
            out = block if out is None else np.add(out, block, out=out)
            if ended:
                self.voices[i] = None
        return out


# ======================================================================================================================
# the 3 music channels and their shared clock
# ======================================================================================================================
class MusicChannels:
    def __init__(self):
        self.voices = [None] * MUSIC_CHANNELS
        self.clock = 0                              # samples since the loop started: THE shared timer

    def playing(self):
        return any(v is not None for v in self.voices)

    def length(self):
        """The loop length in samples: the file of the lowest-numbered channel that is playing (0 when none is)."""
        for voice in self.voices:
            if voice is not None:
                return len(voice.clip.samples)
        return 0

    def _keep_clock_inside(self):
        if self.clock >= self.length():             # (also true when nothing plays: length() is 0)
            self.clock = 0

    def play(self, clip, volume, channel, fading):
        old = self.voices[channel]
        if old is not None and old.clip is clip:    # the song that is already there: only the volume changes
            old.volume = volume
            return
        joining = self.playing() and self.clock > 0                 # starts in the middle of the loop: fade in, do not click
        if old is not None:
            old.pos = self.clock                    # (a voice that fades out reads its file from where the clock is)
            fading.append(old.retire())
        self.voices[channel] = Voice(clip, volume, gain=0.0 if joining else volume)
        self._keep_clock_inside()

    def stop(self, channel, fading):
        for i in (range(MUSIC_CHANNELS) if channel is None else (channel,)):
            voice = self.voices[i]
            if voice is not None:
                voice.pos = self.clock
                fading.append(voice.retire())
                self.voices[i] = None
        self._keep_clock_inside()

    def set_volume(self, channel, volume):
        if self.voices[channel] is not None:
            self.voices[channel].volume = volume

    def render(self, n):
        """The sound of the channels for the next n samples (the clock advances by n), or None when none is playing."""
        if not self.playing():
            self.clock = 0
            return None
        out = np.zeros((n, 2), dtype=np.float32)
        gains = [(v.clip.samples, v.ramp(n)) for v in self.voices if v is not None]
        length = self.length()
        done = 0
        while done < n:
            run = min(n - done, length - self.clock)    # up to the end of the block, or of the loop - whichever comes first
            for data, gain in gains:
                last = min(self.clock + run, len(data))
                if last > self.clock:                   # (a file shorter than the loop gives nothing after its end)
                    part = data[self.clock:last].astype(np.float32)
                    apply_gain(part, gain if not isinstance(gain, np.ndarray) else gain[done:done + len(part)])
                    out[done:done + len(part)] += part
            self.clock += run
            done += run
            if self.clock >= length:                    # the loop is over: everyone goes back to the start together
                self.clock = 0
        return out


# ======================================================================================================================
# the whole thing
# ======================================================================================================================
class Mp3Mixer:
    """What AudioEngine (audio/player.py) uses.

        mixer.apply(op)               one command of the game (the tuples are listed in game/sound.py)
        mixer.pause() / unpause()     START: everything here freezes (the sound driver does the same)
        mixer.mix(pcm, master)        pcm = the sound driver's 1/60 s as int16 (n, 2).  Returns what is heard: the driver plus
                                      the channels, through the underwater filter.  When there is nothing to add and the flag is
                                      off, pcm itself comes back untouched.
    """

    def __init__(self, rate=44100, folders=(), underwater_cutoff=800.0, underwater_fade=0.2, cache_mb=400,
                 threaded=True, readers=None):
        self.rate = rate
        self.folders = [f for f in folders if f]
        self.cache = ClipCache(int(cache_mb * 1048576))
        self.loader = ClipLoader(rate, self.cache, readers, threaded)
        self.sfx = SfxChannels()
        self.music = MusicChannels()
        self.underwater = Underwater(rate, underwater_cutoff, underwater_fade)
        self.fading = []                            # voices that were stopped or replaced: they fade out during the next block
        self.pending = []                           # Wants: play commands whose file is still being read
        self.paused = False
        self.notes = []                             # things to tell the person (a file that is missing or cannot be read)
        self._noted = set()

    # ------------------------------------------------------------------------------------------
    # commands
    # ------------------------------------------------------------------------------------------
    def apply(self, op):
        try:
            self._apply(op)
        except ValueError as exc:                   # a typo in the game's script (channel 7, volume "loud"): say so, go on
            self.note(str(exc))

    def _apply(self, op):
        kind = op[0]
        if kind == "sfx":                           # ("sfx", name, channel 1-4 or None, volume, loop)
            _, name, channel, volume, loop = op
            self._want("sfx", name, self._channel(channel, SFX_CHANNELS, "sound-effect", True), self._volume(volume), bool(loop))
        elif kind == "sfx_stop":                    # ("sfx_stop", channel 1-4 or None for all)
            channel = self._channel(op[1], SFX_CHANNELS, "sound-effect", True)
            self._forget("sfx", channel)
            self.sfx.stop(channel, self.fading)
        elif kind == "music":                       # ("music", channel 1-3, name, volume)
            _, channel, name, volume = op
            self._want("music", name, self._channel(channel, MUSIC_CHANNELS, "music", False), self._volume(volume), False)
        elif kind == "music_stop":                  # ("music_stop", channel 1-3 or None for all)
            channel = self._channel(op[1], MUSIC_CHANNELS, "music", True)
            self._forget("music", channel)
            self.music.stop(channel, self.fading)
        elif kind == "music_volume":                # ("music_volume", channel 1-3, volume)
            channel = self._channel(op[1], MUSIC_CHANNELS, "music", False)
            volume = self._volume(op[2])
            self.music.set_volume(channel, volume)
            self.pending = [p._replace(volume=volume) if (p.kind == "music" and p.channel == channel) else p
                            for p in self.pending]
        elif kind == "preload":                     # ("preload", "sfx" or "music", name): read the file now, play it later
            path = self._find(op[1], op[2])
            if path is not None:
                self.loader.request(path)
        elif kind == "underwater":                  # ("underwater", True / False)
            self.underwater.on = bool(op[1])
        else:
            raise ValueError("unknown sound command %r" % (op,))
        self._start_ready()

    def _channel(self, value, count, what, allow_none):
        """The game numbers channels from 1; in here they start at 0.  None (when allowed) means "any" / "all"."""
        if value is None and allow_none:
            return None
        if isinstance(value, int) and not isinstance(value, bool) and 1 <= value <= count:
            return value - 1
        raise ValueError("there is no %s channel %r (they are numbered 1 to %d)" % (what, value, count))

    def _volume(self, value):
        try:
            volume = float(value)
        except (TypeError, ValueError):
            raise ValueError("a volume has to be a number, not %r" % (value,))
        if volume != volume:                        # NaN
            raise ValueError("a volume has to be a number, not NaN")
        return min(max(volume, 0.0), MAX_VOLUME)

    def _find(self, kind, name):
        if kind not in ("sfx", "music"):
            raise ValueError("unknown kind of sound %r (\"sfx\" or \"music\")" % (kind,))
        path = find_file(kind, str(name), self.folders)
        if path is None:
            where = ", ".join(os.path.join(f, kind) for f in self.folders) or "(no folder is set)"
            has_extension = os.path.splitext(str(name))[1].lower() in EXTENSIONS      # "splash.mp3" names one file; "splash" tries every kind
            self.note("cannot find the %s file %r - looked for %s in %s" % (
                kind, name, "that file" if has_extension else ".mp3 .ogg .wav .flac", where))
        return path

    def _want(self, kind, name, channel, volume, loop):
        path = self._find(kind, name)
        if path is None:
            return
        if kind == "music":                         # a newer command for the channel replaces one that is still waiting
            self._forget("music", channel)
        self.pending.append(Want(kind, path, channel, volume, loop))
        self.loader.request(path)                   # reads it in the background, unless it is in the cache already

    def _forget(self, kind, channel):
        """Drops the waiting play commands of a channel (None: of all channels of that kind)."""
        self.pending = [p for p in self.pending if not (p.kind == kind and (channel is None or p.channel == channel))]

    def _start_ready(self):
        """Starts the waiting commands whose files have been read.  (A music channel that was waiting starts at the clock's
        position of THIS moment - which is what keeps it in step with the others.)"""
        if not self.pending:
            return
        waiting = []
        for want in self.pending:
            clip = self.cache.get(want.path)
            if clip is not None:
                if want.kind == "sfx":
                    self.sfx.play(clip, want.volume, want.loop, want.channel, self.fading)
                else:
                    self.music.play(clip, want.volume, want.channel, self.fading)
            elif want.path in self.loader.failed:
                self.note("could not play %s: %s" % (os.path.basename(want.path), self.loader.failed[want.path]))
            else:
                waiting.append(want)
        self.pending = waiting

    def note(self, text):
        if text not in self._noted and len(self._noted) < 200:
            self._noted.add(text)
            self.notes.append(text)

    def take_notes(self):
        notes, self.notes = self.notes, []
        return notes

    def pause(self):
        self.paused = True

    def unpause(self):
        self.paused = False

    # ------------------------------------------------------------------------------------------
    # making sound
    # ------------------------------------------------------------------------------------------
    def render(self, n):
        """The sound of all channels for the next n samples as float32 (n, 2) (-1.0 ... 1.0), or None when nothing makes sound."""
        self._start_ready()                         # files that finished reading since the last block start now
        if self.paused:
            self.fading = []
            return None
        out = None
        parts = [self.sfx.render(n), self.music.render(n)]
        for voice in self.fading:
            parts.append(voice.read(n)[0])
        self.fading = []
        for part in parts:
            if part is not None:
                out = part if out is None else np.add(out, part, out=out)
        return out

    def mix(self, pcm, master=1.0):
        """The driver's block + the channels, through the underwater filter, as int16.  `master`: the game's volume setting
        (the driver's own sound has it applied already)."""
        extra = self.render(len(pcm))
        block = pcm.astype(np.float32) * SCALE
        if extra is None and self.underwater.idle():
            self.underwater.remember(block)
            return pcm                              # nothing to add: exactly what the driver made
        if extra is not None:
            block += extra * master
        block = self.underwater.process(block)
        return np.clip(np.rint(block * 32768.0), -32768, 32767).astype(np.int16)

    # ------------------------------------------------------------------------------------------
    def stats(self):
        """For the debug panel (F8)."""
        rate = float(self.rate)
        return {
            "underwater": self.underwater.on, "underwater_amount": round(self.underwater.amount, 2), "paused": self.paused,
            "music": [v.clip.name if v else "" for v in self.music.voices],
            "music_volume": [round(v.volume, 2) if v else 0.0 for v in self.music.voices],
            "music_clock": self.music.clock / rate, "music_length": self.music.length() / rate,
            "sfx": [v.clip.name if v else "" for v in self.sfx.voices],
            "waiting": len(self.pending), "cache_mb": round(self.cache.megabytes(), 1), "notes": self.take_notes(),
        }
