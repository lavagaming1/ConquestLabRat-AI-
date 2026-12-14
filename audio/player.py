"""Plays the game's sound: runs the sound driver and the chips, and sends the result to the speakers.

    player = AudioPlayer(settings)               # starts the audio process (it returns at once; the sound follows a moment later)
    player.send(world.sound.take())              # once per game frame: what the game told the sound driver (may be empty)
    player.close()                               # when the game ends

The pieces, from the inside out
    AudioEngine     the driver + the chips + the mixer + the MP3 channels and the underwater flag (audio/mp3_channels.py).
                    "Here are this frame's commands - give me the next 1/60 s of sound."
                    No speakers in it: the tests and tools/render_song.py use it on its own.
    AudioPump       decides WHEN sound is made: the speakers ask for more, the pump makes it.  It also lines the game's
                    commands up with the sound (one game frame = one driver step).
    PygameDevice    the speakers, through pygame.mixer.  (tests use FakeDevice, which is made of arithmetic only)
    serve()         the loop that runs in the audio process:  read commands -> feed the pump -> sleep a little
    AudioPlayer     what main.py talks to.  It starts serve() in a separate PROCESS - the sound then cannot be made late by
                    the game having a slow frame (Python threads share one lock; processes do not) - and falls back to a
                    thread, and then to "no sound" with a message, if that does not work.

Why a stream of small sounds?  pygame has no "callback that fills the sound card's buffer".  What it has is
Channel.queue(): you give it a Sound and, when the one that is playing ends, the next one starts without a gap.  So the
engine renders `chunk_frames` frames (default 2 = 1/30 s) at a time and keeps exactly one chunk queued behind the one
that is playing.  A bigger chunk = more safety against hiccups, a smaller one = less delay between "Sonic jumps" and
the sound of it.
"""
import collections
import queue
import sys
import threading
import time
import traceback

import numpy as np

from audio.data import SoundLibrary, open_library
from audio.mixer import Mixer
from audio.mp3_channels import Mp3Mixer
from audio.smps import Driver

DEFAULTS = dict(
    directory=None,         # the folder with the exported sound data (assets/audio): the saved copy of the songs
    source="exported",      # "asm": the songs are read from your asm files (asm_folder) when the sound starts; "exported": only `directory`
    asm_folder=None,        # your asm project's SoundDriver folder (config.py: AUDIO_ASM_FOLDER)
    rate=44100,             # the sound card's rate
    fps=60,                 # driver steps per second
    chunk_frames=2,         # frames per chunk
    buffer=512,             # pygame's mixer buffer (samples)
    volume=0.8,             # master volume, 0 ... 1
    fm_gain=1.0,            # how loud the FM channels are
    psg_gain=2.0,           # how loud the square wave / noise channels are
    dac_bits=9,             # 9 = the real chip's DAC resolution (a little grainy, like the console); 14 = clean
    mode="process",         # "process" or "thread"
    device="pygame",        # "pygame" = the speakers; "wav" = write what would be heard to `wav_path` (in real time); "null" = nowhere
    wav_path=None,
    mp3_folders=None,       # folders that hold sfx/ and music/ sub-folders with the files of the MP3 channels, yours first
    underwater_cutoff=800.0,    # Hz: the low-pass filter of the underwater flag (audio/underwater.py)
    underwater_fade=0.2,        # seconds the effect takes to fade in or out
    mp3_cache_mb=400,       # how much decoded sound the MP3 channels keep in memory
)

# the commands of game/sound.py that belong to the MP3 channels (audio/mp3_channels.py)
MP3_COMMANDS = ("sfx", "sfx_stop", "music", "music_stop", "music_volume", "preload", "underwater")


def mp3_settings(cfg):
    """The part of the settings that the MP3 channels use, as the keyword arguments of Mp3Mixer."""
    return dict(folders=cfg["mp3_folders"] or (), underwater_cutoff=cfg["underwater_cutoff"],
                underwater_fade=cfg["underwater_fade"], cache_mb=cfg["mp3_cache_mb"])


# ======================================================================================================================
# the engine: commands in, sound out
# ======================================================================================================================
class AudioEngine:
    def __init__(self, library, rate=44100, fps=60, volume=0.8, fm_gain=1.0, psg_gain=2.0, dac_bits=9, mp3=None):
        self.library = library
        self.mixer = Mixer(library, rate, fps, fm_gain=fm_gain, psg_gain=psg_gain, master=volume, dac_bits=dac_bits)
        self.driver = Driver(self.mixer, library)
        self.mp3 = Mp3Mixer(rate, **(mp3 or {}))        # the 4 + 3 MP3 channels and the underwater flag (audio/mp3_channels.py)
        self.steps = 0
        self.song = ""                      # the song that was started last (for the debug screen)
        # the Mega Drive starts its driver with "stop all sound"
        self.driver.play(0xE4)
        self.driver.update()

    def apply(self, ops):
        """Gives the driver the commands of a frame (game/sound.py describes them), in the order they happened."""
        d = self.driver
        for op in ops:
            kind = op[0]
            if kind == "play":
                d.play(op[1])
                self._note_song(op[1])
            elif kind == "special":
                d.play_special(op[1])
            elif kind == "mslot":
                d.set_music_slot(op[1], op[2])
            elif kind == "sslot":
                d.set_sound_slot(op[1], op[2])
            elif kind == "pitch":
                d.clear_default_pitch()
            elif kind == "pause":
                d.pause()
                self.mp3.pause()
            elif kind == "unpause":
                d.unpause()
                self.mp3.unpause()
            elif kind in MP3_COMMANDS:
                self.mp3.apply(op)
            else:
                raise ValueError("unknown sound command %r" % (op,))

    def _note_song(self, sound_id):
        if 0x81 <= sound_id <= 0x98:
            self.song = self.driver.music_list[sound_id - 0x81].name
        elif sound_id >= 0xE0:
            self.song = ""

    def step(self, ops=()):
        """ONE frame: apply the commands, run the driver once (the music advances 1/60 s), make 1/60 s of sound.
        Returns an (n, 2) int16 array (n = 735 at 44100 Hz).

        The driver's sound is the base; the MP3 channels add theirs, and the underwater filter (when the flag is on) works on the
        sum - so it muffles everything.  With no MP3 channel playing and the flag off, the driver's block comes back untouched."""
        if ops:
            self.apply(ops)
        self.driver.update()
        self.steps += 1
        return self.mp3.mix(self.mixer.render_frame(), self.mixer.master)


# ======================================================================================================================
# the pump: when to make sound
# ======================================================================================================================
class AudioPump:
    """Keeps the speakers fed.  The device says "I want more", the pump renders a chunk and hands it over.

    The game's commands arrive as packets (one list per game frame, only when something happened).  A packet is applied
    to the driver at the start of one frame of sound, so two sounds that the game asked for in different frames also start
    in different driver steps, like on the console.  When the game runs ahead of the sound (the two clocks are never
    exactly the same), packets pile up; past `max_backlog` several are applied in one step, so the delay cannot grow."""

    def __init__(self, engine, device, chunk_frames=2, max_backlog=4, engine_factory=None):
        self.engine = engine
        self.device = device
        self.engine_factory = engine_factory
        self.chunk_frames = max(1, int(chunk_frames))
        self.max_backlog = max_backlog
        self.packets = collections.deque()
        self.chunks = 0                     # chunks given to the device
        self.underruns = 0                  # times the device ran dry (an audible gap)
        self.render_seconds = 0.0           # time spent making sound
        self.broken = None                  # the first error text, if the engine ever crashed
        self.restarts = 0                   # how often the engine was rebuilt after a crash
        self.underwater = False             # the underwater flag as the game last set it: a rebuilt engine is given it again
        self.frame_samples = int(engine.mixer.sample_rate // engine.mixer.fps)     # (a frame of silence, when there is no engine)

    def add_packet(self, ops):
        self.packets.append(ops)

    def _next_ops(self):
        if not self.packets:
            return ()
        ops = list(self.packets.popleft())
        while len(self.packets) > self.max_backlog:
            ops.extend(self.packets.popleft())
        for op in ops:
            if isinstance(op, (tuple, list)) and len(op) == 2 and op[0] == "underwater":
                self.underwater = bool(op[1])
        return ops

    def make_chunk(self):
        start = time.perf_counter()
        parts = []
        for _ in range(self.chunk_frames):
            ops = self._next_ops()
            if self.engine is not None:
                try:
                    parts.append(self.engine.step(ops))
                    continue
                except Exception:                           # a bug in the sound code must not take the game down
                    if self.broken is None:
                        self.broken = traceback.format_exc()
                    self.engine = None
                    if self.engine_factory is not None and self.restarts < 3:
                        self.restarts += 1                  # start over with a fresh driver (this frame's commands are lost)
                        self.engine = self.engine_factory()
                        if self.underwater:                         # (... except the flag: the game still thinks it is under water)
                            self.engine.apply([("underwater", True)])
            parts.append(np.zeros((self.frame_samples, 2), dtype=np.int16))
        self.render_seconds += time.perf_counter() - start
        return parts[0] if len(parts) == 1 else np.concatenate(parts)

    def run_once(self):
        """If the device wants sound, make a chunk and give it.  Returns True when it did."""
        if not self.device.wants_more():
            return False
        if self.chunks and self.device.starved():          # (before the first chunk nothing is playing, of course)
            self.underruns += 1
        self.device.submit(self.make_chunk())
        self.chunks += 1
        return True

    def stats(self):
        frames = max(1, self.chunks * self.chunk_frames)
        mp3 = getattr(self.engine, "mp3", None)
        return {"chunks": self.chunks, "underruns": self.underruns, "backlog": len(self.packets),
                "ms_per_frame": 1000.0 * self.render_seconds / frames, "song": self.engine.song if self.engine else "",
                "error": self.broken, "restarts": self.restarts, "mp3": mp3.stats() if mp3 is not None else {}}


# ======================================================================================================================
# the speakers
# ======================================================================================================================
class PygameDevice:
    """pygame.mixer used as a stream: one channel, one Sound playing and one queued behind it."""

    def __init__(self, rate=44100, buffer=512):
        import pygame
        self.pg = pygame
        if pygame.mixer.get_init():                                     # (a pygame.init() may have opened it with settings of its own)
            pygame.mixer.quit()
        try:
            pygame.mixer.pre_init(rate, -16, 2, buffer)
            pygame.mixer.init(rate, -16, 2, buffer, allowedchanges=0)    # (allowedchanges: do not let SDL pick another format)
        except TypeError:                                               # (very old pygame: no allowedchanges)
            pygame.mixer.init(rate, -16, 2, buffer)
        got = pygame.mixer.get_init()
        if got is None or tuple(got) != (rate, -16, 2):
            raise RuntimeError("the sound card did not give 44100 Hz / 16 bit / stereo (it gave %r)" % (got,))
        pygame.mixer.set_num_channels(1)
        self.channel = pygame.mixer.Channel(0)

    def wants_more(self):
        return self.channel.get_queue() is None

    def starved(self):
        return not self.channel.get_busy()

    def submit(self, pcm):
        sound = self.pg.mixer.Sound(buffer=np.ascontiguousarray(pcm, dtype="<i2").tobytes())
        if self.channel.get_busy():
            self.channel.queue(sound)
        else:
            self.channel.play(sound)

    def sleep(self, seconds):
        self.pg.time.wait(max(1, int(seconds * 1000)))      # (SDL's own wait: about 1 ms exact on every system)

    def close(self):
        try:
            self.pg.mixer.quit()
        except Exception:
            pass


class FakeDevice:
    """Speakers made of arithmetic, for the tests.  Time only passes when the test says so: advance(seconds) plays that much
    sound out of the stream, like the sound card would."""

    def __init__(self, rate=44100):
        self.rate = rate
        self.playing = None                 # (array, samples already played)
        self.queued = None
        self.heard = []                     # every block that finished playing (and the gaps as silence)
        self.gap_samples = 0                # silence because nothing was queued: the underruns the listener would hear
        self.submitted = 0

    def wants_more(self):
        return self.queued is None

    def starved(self):
        return self.playing is None

    def submit(self, pcm):
        self.submitted += 1
        if self.playing is None:
            self.playing = [pcm, 0]
        else:
            self.queued = pcm

    def sleep(self, seconds):
        pass

    def close(self):
        pass

    def advance(self, seconds):
        """The sound card plays `seconds` of the stream."""
        need = int(round(seconds * self.rate))
        while need > 0:
            if self.playing is None:
                if self.queued is not None:
                    self.playing, self.queued = [self.queued, 0], None
                else:
                    self.gap_samples += need
                    self.heard.append(np.zeros((need, 2), dtype=np.int16))
                    return
            block, pos = self.playing
            take = min(need, len(block) - pos)
            self.heard.append(block[pos:pos + take])
            self.playing[1] += take
            need -= take
            if self.playing[1] >= len(block):
                self.playing = None
                if self.queued is not None:        # (the queued sound starts without a gap)
                    self.playing, self.queued = [self.queued, 0], None

    def audio(self):
        return np.concatenate(self.heard) if self.heard else np.zeros((0, 2), dtype=np.int16)


class ClockDevice(FakeDevice):
    """Speakers that only exist as a clock: the sound is "played" in real time and (optionally) written to a WAV file when
    the game ends.  Useful to hear what the game would play without a sound card - and for the tests of the whole pipeline
    (separate process, queues, driver, chips) on a computer that has none."""

    def __init__(self, rate=44100, wav_path=None):
        FakeDevice.__init__(self, rate)
        self.wav_path = wav_path
        self.last = time.perf_counter()

    def _catch_up(self):
        now = time.perf_counter()
        self.advance(now - self.last)
        self.last = now
        if self.wav_path is None:
            del self.heard[:]                       # (nobody listens: do not keep it)

    def wants_more(self):
        self._catch_up()
        return FakeDevice.wants_more(self)

    def starved(self):
        self._catch_up()
        return FakeDevice.starved(self)

    def sleep(self, seconds):
        time.sleep(seconds)

    def close(self):
        if self.wav_path:
            import wave
            pcm = self.audio()
            with wave.open(self.wav_path, "wb") as out:
                out.setnchannels(2)
                out.setsampwidth(2)
                out.setframerate(self.rate)
                out.writeframes(np.ascontiguousarray(pcm, dtype="<i2").tobytes())


def make_device(cfg):
    """The speakers the settings ask for."""
    kind = cfg["device"]
    if kind == "pygame":
        return PygameDevice(cfg["rate"], cfg["buffer"])
    if kind in ("wav", "null"):
        return ClockDevice(cfg["rate"], cfg["wav_path"] if kind == "wav" else None)
    raise ValueError("unknown sound device %r" % (kind,))


# ======================================================================================================================
# the loop of the audio process (or thread)
# ======================================================================================================================
def serve(commands, status, settings, device_factory=None, library=None, stop=None, max_seconds=None):
    """Reads commands, keeps the speakers fed.  Returns when told to quit (or when the parent program is gone).

        commands   a queue of messages: ("ops", [...]) | ("volume", v) | ("quit",)
        status     a queue the loop reports to: ("library", {"source", "notes"}) once, first (where the songs came from, and what was wrong
                   with a file; stage 13) | ("ready",) | ("error", text) | ("stats", {...})
        device_factory  a function that makes the speakers (default: what the settings ask for, see make_device())
    """
    cfg = dict(DEFAULTS)
    cfg.update(settings)
    device = None

    def make_engine():
        return AudioEngine(library, cfg["rate"], cfg["fps"], cfg["volume"], cfg["fm_gain"], cfg["psg_gain"],
                           cfg["dac_bits"], mp3=mp3_settings(cfg))
    try:
        if library is None:
            library = open_library(cfg["source"], exported=cfg["directory"], asm=cfg["asm_folder"])
        status.put(("library", dict(source=getattr(library, "source", "exported"),
                                    notes=list(getattr(library, "notes", ())))))
        engine = make_engine()
        device = device_factory() if device_factory else make_device(cfg)
    except Exception:
        status.put(("error", traceback.format_exc()))
        return
    pump = AudioPump(engine, device, cfg["chunk_frames"], engine_factory=make_engine)
    status.put(("ready",))
    next_report = time.time() + 1.0
    reported_error = False
    started = time.time()
    try:
        while True:
            try:
                while True:
                    message = commands.get_nowait()
                    kind = message[0]
                    if kind == "ops":
                        pump.add_packet(message[1])
                    elif kind == "volume":
                        engine.mixer.master = float(message[1])
                    elif kind == "quit":
                        return
            except queue.Empty:
                pass
            if stop is not None and stop.is_set():
                return
            if max_seconds is not None and time.time() - started > max_seconds:
                return
            if not pump.run_once():
                device.sleep(0.002)
            now = time.time()
            if now >= next_report:
                next_report = now + 1.0
                info = pump.stats()
                if info["error"] and not reported_error:
                    reported_error = True
                    status.put(("error", info["error"]))
                status.put(("stats", info))
                if not _parent_alive():
                    return
    finally:
        if device is not None:
            device.close()


def _parent_alive():
    try:
        import multiprocessing
        parent = multiprocessing.parent_process()
        return parent is None or parent.is_alive()
    except Exception:
        return True


def worker_main(commands, status, settings):
    """The entry point of the audio process."""
    serve(commands, status, settings)


# ======================================================================================================================
# what main.py uses
# ======================================================================================================================
class AudioPlayer:
    """Starts the audio process and talks to it.  Nothing here can make the game wait: sending is putting a list in a queue."""

    def __init__(self, settings):
        self.settings = dict(DEFAULTS)
        self.settings.update(settings)
        self.alive = False
        self.stats = {}
        self.error = ""
        self.notes = []                     # what the MP3 channels had to say (a file that is missing or cannot be read), newest last
        self.library_source = ""            # where the songs came from: "asm" (your SoundDriver folder) or "exported" (assets/audio)
        self.unseen = []                    # notes the game has not shown on the screen yet (take_unseen())
        self._worker = None
        self._commands = None
        self._status = None
        self._stop = None
        self.mode = self.settings["mode"]
        self._start()

    def _start(self):
        if self.mode == "process":
            try:
                import multiprocessing
                ctx = multiprocessing.get_context("spawn")        # (never fork: pygame / SDL do not survive it)
                self._commands, self._status = ctx.Queue(), ctx.Queue()
                self._worker = ctx.Process(target=worker_main, args=(self._commands, self._status, self.settings),
                                           daemon=True, name="conquest-audio")
                self._worker.start()
                self.alive = True
                return
            except Exception as exc:
                sys.stderr.write("Sound: could not start the audio process (%s) - trying a thread instead.\n" % exc)
                self.mode = "thread"
        if self.mode == "thread":
            self._commands, self._status = queue.Queue(), queue.Queue()
            self._stop = threading.Event()
            self._worker = threading.Thread(target=serve, args=(self._commands, self._status, self.settings),
                                            kwargs={"stop": self._stop}, daemon=True, name="conquest-audio")
            self._worker.start()
            self.alive = True

    # ----------------------------------------------------------------------------------------------
    def send(self, ops):
        """The commands of one game frame.  Empty frames are not sent."""
        if ops and self.alive:
            self._commands.put(("ops", ops))

    def set_volume(self, volume):
        self.settings["volume"] = volume
        if self.alive:
            self._commands.put(("volume", volume))

    def poll(self):
        """Call now and then (main.py does it every frame): reads what the audio process reported."""
        if self._status is None:
            return
        try:
            while True:
                message = self._status.get_nowait()
                if message[0] == "library":
                    self.library_source = message[1].get("source", "")
                    for note in message[1].get("notes", ()):
                        sys.stderr.write("Sound: %s\n" % note)
                        self.notes = (self.notes + [note])[-20:]
                        self.unseen.append(note)
                elif message[0] == "stats":
                    self.stats = message[1]
                    for note in message[1].get("mp3", {}).get("notes", ()):
                        sys.stderr.write("Sound: %s\n" % note)
                        self.notes = (self.notes + [note])[-20:]
                elif message[0] == "error":
                    first_line = message[1].strip().splitlines()[-1] if message[1].strip() else "?"
                    if not self.error:
                        sys.stderr.write("Sound problem: %s\n(the full details are in sound_log.txt; "
                                         "the game goes on, with or without sound)\n" % first_line)
                        self.error = message[1]
                        self._write_log(message[1])
                    if "device" in message[1] or "mixer" in message[1] or "numpy" in message[1]:
                        self.alive = False              # no point in sending commands to a worker that is not running
        except queue.Empty:
            pass
        if self.alive and self._worker is not None and not self._worker.is_alive():
            self.alive = False
            if not self.error:
                self.error = "the audio process stopped"
                sys.stderr.write("Sound problem: the audio process stopped.\n")

    def take_unseen(self):
        """The notes (a song file that does not assemble ...) that the game has not put on the screen yet."""
        out, self.unseen = self.unseen, []
        return out

    def _write_log(self, text):
        try:
            import os
            here = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
            with open(os.path.join(here, "sound_log.txt"), "w", encoding="utf-8") as fh:
                fh.write(text)
        except OSError:
            pass

    def close(self):
        if self._worker is None:
            return
        try:
            if self._commands is not None:
                self._commands.put(("quit",))
            if self._stop is not None:
                self._stop.set()
            # (a recording is written to the WAV file when the audio process ends: give it time for a long one)
            self._worker.join(30.0 if self.settings.get("device") == "wav" else 2.0)
            if self.mode == "process" and self._worker.is_alive():
                self._worker.terminate()
        except Exception:
            pass
        for q in (self._commands, self._status):
            try:
                q.cancel_join_thread()
                q.close()
            except Exception:
                pass
        self.alive = False
        self._worker = None
