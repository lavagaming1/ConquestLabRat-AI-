"""The game's side of the sound driver: what the 68000 code says to it.

The original game talks to its sound driver with a handful of one-byte writes ("play sound $A0", "make sound id $A5
play the Flying Worm's missile sound from now on" ...).  This file collects those commands while a frame is running.
main.py hands the list to the audio player once per frame (audio/player.py), which runs the real driver
(audio/smps.py) on it.  Nothing in here makes a sound, imports pygame or numpy, so the tests can run the whole game
without any audio.

A command is a tuple:

    ("play", id)                 PlaySound / PlaySfx:               move.b #id,v_soundqueue0
    ("special", id)              PlaySound_Special / PlaySfxSpecial: move.b #id,v_soundqueue1
    ("mslot", id, song)          move.l #Song,SndDriverMusXX.w      music id `id` now plays `song`
    ("sslot", id, sound)         move.l #Sound,SndDriverSndXX.w     sound id `id` now plays `sound`
    ("pitch",)                   clr.l DefaultSoundPitch.w
    ("pause",) / ("unpause",)    the pause screen (f_pausemusic)

The two queue bytes are why the order matters: a second write to the same queue byte before the driver runs
replaces the first one (a Robotnik monitor plays "spikes" and then the normal hurt sound; only the hurt sound is
heard).  The driver keeps that behaviour, because it receives the writes in the order they happened.

The MP3 channels (audio/mp3_channels.py) have commands of their own, written by the play_mp3_... methods below.  They are
not part of the Mega Drive's sound driver - they play MP3 / OGG / WAV files next to it:

    ("sfx", name, channel, volume, loop)    play_mp3_sfx:        a file of the 4 sound-effect channels (channel 1-4, or None = any)
    ("sfx_stop", channel)                   stop_mp3_sfx:        channel 1-4, or None = all
    ("music", channel, name, volume)        play_mp3_music:      a file on music channel 1-3 (they share one clock)
    ("music_stop", channel)                 stop_mp3_music:      channel 1-3, or None = all
    ("music_volume", channel, volume)       set_mp3_music_volume
    ("preload", "sfx" or "music", name)     preload_mp3_...:     read the file now, so that playing it later starts at once
    ("underwater", True / False)            the `underwater` flag: everything that is heard is muffled
"""
from audio import ids

# the numbers of the MP3 channels (the same as in audio/mp3_channels.py - tests/mp3_checks.py checks that they agree; they are
# written here as well because this file must not import numpy)
MP3_SFX_CHANNELS = 4
MP3_MUSIC_CHANNELS = 3

# On the console the level reloads in a blink after the fade command ($E0) - the loading takes about this long (in
# frames) before the song starts again.  (The ROM has no fixed number: the time depends on how much has to be loaded.)
LEVEL_RESTART_MUSIC_DELAY = 60


def _check_mp3_channel(value, count, what, allow_none):
    """A mistake in the game's code is caught here, in the game (so the traceback points at the line that made it)."""
    if value is None and allow_none:
        return
    if isinstance(value, int) and not isinstance(value, bool) and 1 <= value <= count:
        return
    raise ValueError("there is no %s channel %r (they are numbered 1 to %d)" % (what, value, count))


def _check_mp3_name(name):
    if not isinstance(name, str) or not name:
        raise TypeError("the name of a sound file is a text like \"splash\", not %r" % (name,))


def _check_mp3_volume(volume):
    if isinstance(volume, bool) or not isinstance(volume, (int, float)):
        raise TypeError("a volume is a number (1.0 = as loud as the file), not %r" % (volume,))


class Sound:
    def __init__(self):
        self.ops = []               # what happened this frame
        self.delayed = []           # [frames left, op]: commands that wait a while (the song after the level restarts)
        self._underwater = False    # the flag, as the game last set it

    # ------------------------------------------------------------------------------------------
    # the asm's one-byte writes
    # ------------------------------------------------------------------------------------------
    def play(self, sound_id):
        """PlaySound / PlaySfx: queue byte 0."""
        self.ops.append(("play", sound_id))

    def play_special(self, sound_id):
        """PlaySound_Special / PlaySfxSpecial: queue byte 1."""
        self.ops.append(("special", sound_id))

    def play_name(self, name):
        """The game says what happens ("spring", "ring_loss" ...); audio/ids.py knows the id and the queue.  Names that the
        ROM plays silently (a sound call that is commented out or a routine that is just `rts`) do nothing."""
        entry = ids.SOUNDS[name]            # (an unknown name is a mistake in the game code: it raises KeyError)
        if entry is None:
            return
        queue, sound_id = entry
        (self.play if queue == ids.QUEUE_NORMAL else self.play_special)(sound_id)

    def set_slot(self, sound_id, name):
        """`move.l #X,SndDriverSnd/MusXX.w`: ids below $A0 are songs, the others sound effects."""
        if sound_id < ids.SFX_JUMP:
            self.ops.append(("mslot", sound_id, name))
        else:
            self.ops.append(("sslot", sound_id, ids.SOUND_SLOT_NAMES.get(name, name)))

    def clear_pitch(self):
        """clr.l DefaultSoundPitch.w  (Sonic's jump and the level start do this: it ends the "revving" pitch of the spin dash)."""
        self.ops.append(("pitch",))

    def pause(self):
        self.ops.append(("pause",))

    def unpause(self):
        self.ops.append(("unpause",))

    # ------------------------------------------------------------------------------------------
    # the MP3 channels: files that are played next to the sound driver (audio/mp3_channels.py)
    #
    # A name is a file below  assets_custom/mp3/sfx/  or  assets_custom/mp3/music/  (then assets/mp3/...), with or without the
    # extension (.mp3 .ogg .wav .flac): play_mp3_sfx("splash") plays  assets_custom/mp3/sfx/splash.mp3.  A name may contain a
    # sub-folder ("boss/phase1").  Like the driver's commands these only write a command; the audio process does the work.
    # ------------------------------------------------------------------------------------------
    def play_mp3_sfx(self, name, channel=None, volume=1.0, loop=False):
        """Plays a sound effect on one of the 4 sound-effect channels.

            channel   1-4: that channel (what it was playing is cut off) - or None: the first free one; when all four are busy,
                      the one that started longest ago is cut off
            volume    1.0 = the file as it is;  loop=True repeats it until stop_mp3_sfx()"""
        _check_mp3_name(name)
        _check_mp3_channel(channel, MP3_SFX_CHANNELS, "sound-effect", True)
        _check_mp3_volume(volume)
        self.ops.append(("sfx", name, channel, volume, bool(loop)))

    def stop_mp3_sfx(self, channel=None):
        """Stops a sound-effect channel (1-4), or all of them."""
        _check_mp3_channel(channel, MP3_SFX_CHANNELS, "sound-effect", True)
        self.ops.append(("sfx_stop", channel))

    def play_mp3_music(self, channel, name, volume=1.0):
        """Plays a file on music channel 1, 2 or 3.  The three channels share ONE clock: a channel that starts while another is at
        second 10 plays its file from second 10 too, and when channel 1 (the one that sets the length) loops, they all start
        again together.  Playing the file that is already on the channel only changes its volume."""
        _check_mp3_name(name)
        _check_mp3_channel(channel, MP3_MUSIC_CHANNELS, "music", False)
        _check_mp3_volume(volume)
        self.ops.append(("music", channel, name, volume))

    def stop_mp3_music(self, channel=None):
        """Stops a music channel (1-3), or all of them (which also resets the shared clock to 0)."""
        _check_mp3_channel(channel, MP3_MUSIC_CHANNELS, "music", True)
        self.ops.append(("music_stop", channel))

    def set_mp3_music_volume(self, channel, volume):
        """Changes the volume of a music channel (a smooth ramp over 1/60 s, no click).  Call it every frame to make a fade."""
        _check_mp3_channel(channel, MP3_MUSIC_CHANNELS, "music", False)
        _check_mp3_volume(volume)
        self.ops.append(("music_volume", channel, volume))

    def preload_mp3_sfx(self, name):
        """Reads the file into memory now.  The first play of a file that was not preloaded waits for the disk and the decoder
        (usually a few hundredths of a second for an effect, longer for a song); preloading at the start of a level avoids that."""
        _check_mp3_name(name)
        self.ops.append(("preload", "sfx", name))

    def preload_mp3_music(self, name):
        _check_mp3_name(name)
        self.ops.append(("preload", "music", name))

    @property
    def underwater(self):
        """THE FLAG.  `world.sound.underwater = True` and everything that is heard - the sound driver's music and effects AND the
        MP3 channels - sounds like it is heard from under water (a low-pass filter, see audio/underwater.py).  False: clear again.
        The change fades in over a fifth of a second (config.py: AUDIO_UNDERWATER_FADE)."""
        return self._underwater

    @underwater.setter
    def underwater(self, on):
        on = bool(on)
        if on != self._underwater:                  # (only a change is a command)
            self._underwater = on
            self.ops.append(("underwater", on))

    # ------------------------------------------------------------------------------------------
    # the things the asm does with them
    # ------------------------------------------------------------------------------------------
    def game_music(self, song, indoor=False, level_start=False):
        """PlayGameMusic: the level's song (`song`, a name from assets/audio) is written to slot $81 and played.

        (The asm also writes the song's NAME to slot $82 - the speed shoes point that slot at their own song again before
        they play it, so nothing ever plays what is left there.)  Level_PlayBgm, right after the first call, swaps in the
        cave's song while Sonic is inside the cave; the calls that bring the music back after a power-up do NOT do that,
        so after invincibility ends in the cave the outdoor song comes back.  Copied as it is."""
        self.set_slot(ids.BGM_LEVEL, song)
        if level_start and indoor:
            self.set_slot(ids.BGM_LEVEL, ids.MUSIC_INDOOR)
        self.play(ids.BGM_LEVEL)

    def invincibility_music(self):
        """invincible_monitor: `move.l #Music87,SndDriverMus87.w / PlaySound bgm_Invincible`."""
        self.set_slot(ids.BGM_INVINCIBLE, ids.MUSIC_INVINCIBLE)
        self.play(ids.BGM_INVINCIBLE)

    def speed_shoes_music(self):
        """super_shoes: `move.l #MusicAVZSpeed,SndDriverMus82.w / PlaySound bgm_MMZ`.  (Change_Music_Tempo, called right
        after, is just `rts` in this hack.)"""
        self.set_slot(ids.BGM_SPEED_SHOES, ids.MUSIC_SPEED_SHOES)
        self.play(ids.BGM_SPEED_SHOES)

    def level_start(self, song, restart, indoor=False):
        """The start of the level (s2.asm ~4857-5118): `clr.l DefaultSoundPitch`, the fade-out command, ... PlayGameMusic.

        restart  False the first time: nothing is playing, so there is nothing to fade out and the song starts at once
                 True  the level is restarting (Sonic died): the old song fades out, the new one starts a moment later
        indoor   CurrentIndoorSection is not 0: Level_PlayBgm puts the cave's song in slot $81 (see game_music)"""
        self.clear_pitch()
        self.delayed = []
        self.underwater = False         # a level starts dry (set the flag again if it starts under water): dying under water must not leave the sound muffled
        if restart:
            self.play(ids.BGM_FADE)
            self.delayed.append([LEVEL_RESTART_MUSIC_DELAY, ("level_music", song, indoor)])
        else:
            self.game_music(song, indoor=indoor, level_start=True)

    # ------------------------------------------------------------------------------------------
    # once per frame
    # ------------------------------------------------------------------------------------------
    def tick(self):
        """Counts down the commands that are waiting."""
        if not self.delayed:
            return
        still = []
        for item in self.delayed:
            item[0] -= 1
            if item[0] > 0:
                still.append(item)
            elif item[1][0] == "level_music":
                self.game_music(item[1][1], indoor=item[1][2], level_start=True)
        self.delayed = still

    def take(self):
        """The commands of this frame (and forget them): main.py sends them to the audio player."""
        ops, self.ops = self.ops, []
        return ops


class NullAudio:
    """The audio player's interface with no sound behind it: tests, `--no-sound`, or a sound system that did not start."""
    alive = False
    error = ""
    stats = {}
    notes = []
    library_source = ""

    def send(self, ops):
        pass

    def poll(self):
        pass

    def take_unseen(self):
        return []

    def set_volume(self, volume):
        pass

    def close(self):
        pass
