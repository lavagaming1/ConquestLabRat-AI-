"""The sound driver: a line-by-line Python version of SoundDriver/s1.sounddriver.asm ("Modified SMPS 68k Type 1b").

What a sound driver does
    A song is a list of bytes, one stream per channel ("track").  Once per frame the driver walks through every track:
    it counts the current note down and, when the note is over, reads the next bytes: a note, a length, or a
    "coordination flag" ($E0-$F9: change voice, loop, jump, volume ...).  What it produces is not sound but WRITES TO
    THE SOUND CHIPS:  YM2612 registers (6 FM channels + the drums), SN76489 bytes (3 tone channels + noise).

    This file does exactly that and nothing else.  The chips are an object you hand in:

        chip.fm(part, register, value)      a write to the YM2612 (part 0 = channels 1-3, part 1 = channels 4-6)
        chip.psg(value)                     a write to the SN76489
        chip.dac(value)                     a command for the drum player (the byte the 68000 puts at $A01FFF)
        chip.sega()                         play the "SEGA" chant (the 68000 does that by itself, sample by sample)

    The emulated chips live in audio/ym2612.py and audio/psg.py; the tests use a chip that only records the writes.

How to read this file
    The methods have the names of the asm routines (UpdateMusic -> update, FMUpdateTrack -> _fm_update_track ...) and
    keep their order, so you can read it next to the .asm.  The asm's registers become local variables:  a5 (the
    track being updated) is `t`, a4 (the pointer into the song data) is `t.ptr`, d5 is the byte just read.

    Where the original jumps out of a routine by "tampering with the stack" (addq.w #4,sp / #8,sp) the Python
    raises _TrackExit (from the coordination flags) or returns early (NoteTimeoutUpdate, DoModulation).

Differences from the Mega Drive version (all of them on purpose)
    * No Z80 bus handling, no PAL speed correction (the PC version always runs 60 steps per second).
    * The Mega CD / MSU-MD music paths of the driver are not here (they only exist for a Mega CD).
    * The "special sound effect" ids $D2-$DF are not here: the asm's id checks make that code unreachable in this
      hack (ids $D0 and $D1 are played as normal sound effects).
    * Notes outside the frequency tables read the bytes that follow the tables in the ROM (audio/tables.py has them).
    * Loop counters and the gosub stack are separate lists (in the track RAM of the original they share one array,
      which would only matter for a song that nests more than a few gosubs and uses many loops at once).
"""
from audio.tables import FM_FREQUENCIES, PRIORITIES, PSG_ENVELOPES, PSG_FREQUENCIES, SPEEDUP_TEMPOS

# ---------------------------------------------------------------------------
# the bits of Track.control (TrackPlaybackControl)
# ---------------------------------------------------------------------------
PLAYING = 0x80          # the track is running
NO_ATTACK = 0x10        # "do not attack the next note" (tied notes)
MODULATION = 0x08       # the vibrato is on
OVERRIDDEN = 0x04       # a sound effect is using this track's chip channel
AT_REST = 0x02          # silent (rest or the note's fill time is over)

# sound ids
BGM_FIRST, BGM_LAST = 0x81, 0x98
SFX_FIRST, SFX_LAST = 0xA0, 0xD1        # (the asm's sfx__Last: the table also holds D0 and D1)
BGM_EXTRA_LIFE = 0x88
SFX_PUSH, SFX_RING, SFX_RING_LEFT = 0xA7, 0xB5, 0xCE
CMD_FADE_OUT, CMD_SEGA, CMD_SPEED_UP, CMD_SLOW_DOWN, CMD_STOP = 0xE0, 0xE1, 0xE2, 0xE3, 0xE4

FM_DAC_INIT = (6, 0, 1, 2, 4, 5, 6)     # FMDACInitBytes: the chip channel of the DAC track, FM1 ... FM6
PSG_INIT = (0x80, 0xA0, 0xC0)           # PSGInitBytes

# SetVoice: the registers a voice is written to, in the order of its bytes (FMInstrumentOperatorTable / TLTable)
FM_INSTRUMENT_REGS = (0x30, 0x38, 0x34, 0x3C, 0x50, 0x58, 0x54, 0x5C, 0x60, 0x68, 0x64, 0x6C,
                      0x70, 0x78, 0x74, 0x7C, 0x80, 0x88, 0x84, 0x8C)
FM_TL_REGS = (0x40, 0x48, 0x44, 0x4C)
FM_SLOT_MASK = (8, 8, 8, 8, 0xA, 0xE, 0xE, 0xF)     # which operators of the 8 algorithms are carriers (get the volume)
VOICE_SIZE = 25


class _TrackExit(Exception):
    """Raised by coordination flags that end the update of the current track (the asm's `addq.w #8,sp / rts`)."""


class NullChip:
    """A chip that does nothing (the driver can run without any sound output)."""

    def fm(self, part, reg, value):
        pass

    def psg(self, value):
        pass

    def dac(self, value):
        pass

    def sega(self):
        pass


class Track:
    """The RAM of one track ($30 bytes in the original; the field names are the asm's Track... equates)."""
    __slots__ = ("control", "vc", "divider", "data", "ptr", "transpose", "volume", "pan", "voice", "volenv",
                 "duration", "saved_duration", "saved_dac", "freq", "note_timeout", "note_timeout_master",
                 "mod_ptr", "mod_wait", "mod_speed", "mod_delta", "mod_steps", "mod_val", "detune",
                 "feedback", "noise", "voice_ptr", "loops", "stack")

    def __init__(self):
        self.clear()

    def clear(self):
        self.control = 0            # TrackPlaybackControl
        self.vc = 0                 # TrackVoiceControl: which chip channel ($80/$A0/$C0/$E0 = PSG, 0-2 / 4-6 = FM)
        self.divider = 0            # TrackTempoDivider
        self.data = b""             # the song (or sound effect) this track reads ...
        self.ptr = 0                # ... and where it is (TrackDataPointer)
        self.transpose = 0          # TrackTranspose
        self.volume = 0             # TrackVolume (attenuation: bigger = quieter)
        self.pan = 0                # TrackAMSFMSPan
        self.voice = 0              # TrackVoiceIndex (FM voice number / PSG tone)
        self.volenv = 0             # TrackVolEnvIndex
        self.duration = 0           # TrackDurationTimeout
        self.saved_duration = 0     # TrackSavedDuration
        self.saved_dac = 0          # TrackSavedDAC
        self.freq = 0               # TrackFreq
        self.note_timeout = 0       # TrackNoteTimeout
        self.note_timeout_master = 0
        self.mod_ptr = 0            # TrackModulationPtr
        self.mod_wait = 0
        self.mod_speed = 0
        self.mod_delta = 0
        self.mod_steps = 0
        self.mod_val = 0
        self.detune = 0             # TrackDetune
        self.feedback = 0           # TrackFeedbackAlgo
        self.noise = 0              # TrackPSGNoise
        self.voice_ptr = None       # TrackVoicePtr (sound effects): (data, offset) of their voices
        self.loops = [0] * 24       # TrackLoopCounters
        self.stack = []             # the gosub stack

    def copy_from(self, other):
        for name in Track.__slots__:
            value = getattr(other, name)
            setattr(self, name, list(value) if isinstance(value, list) else value)


# The driver RAM that lives in the first $40 bytes ("variables") - what InitMusicPlayback and the 1-up backup save/clear
_VARIABLES = ("sndprio", "tempo_timeout", "tempo", "f_pausemusic", "fadeout_counter", "fadeout_delay", "communication",
              "updating_dac", "sound_id", "voice_selector", "voice_ptr", "fadein_flag", "fadein_delay",
              "fadein_counter", "f_1up_playing", "tempo_mod", "speeduptempo", "f_speedup", "ring_speaker",
              "f_push_playing")


def _s8(value):
    return value - 256 if value & 0x80 else value


class Driver:
    """The sound driver.  Call update() once per frame (60 times per second)."""

    def __init__(self, chip, library):
        self.chip = chip
        self.lib = library
        # the lists the sound ids are looked up in (the asm's SoundDriverMusicList / SoundDriverSoundList in RAM:
        # a few game objects re-point entries of them, see set_music_slot / set_sound_slot)
        self.music_list = [library.music[name] for name in library.music_slots]
        self.sound_list = [library.sfx[name] for name in library.sound_slots]
        self.pitch = bytearray(20)          # DefaultSoundPitch: 5 slots of [flag, timer, extra, -]
        self._cf = self._build_flag_table()
        self.reset()

    # ==========================================================================================
    # RAM
    # ==========================================================================================
    def reset(self):
        """Power on: all the driver RAM is zero (the first StopAllSound the game sends does the rest)."""
        self._clear_variables()
        self.queue = [0, 0, 0, 0]               # v_soundqueue0-2: the game writes here, update() reads
        self.music = [Track() for _ in range(10)]   # DAC, FM1-FM6, PSG1-PSG3
        self.sfx = [Track() for _ in range(6)]      # FM3, FM4, FM5, PSG1, PSG2, PSG3
        self.backup = None                      # v_1up_ram_copy
        self.sound_id = 0x80

    def _clear_variables(self):
        for name in _VARIABLES:
            setattr(self, name, 0)
        self.voice_ptr = None

    def _clear_music_tracks(self):
        for t in self.music:
            t.clear()

    # --- helpers that find the track of a chip channel --------------------------------------
    def _music_for_fm(self, vc):
        """SFX_BGMChannelRAM: the music track on the chip channel an FM sound effect uses (FM3, FM4, FM5 only)."""
        return {2: self.music[3], 4: self.music[4], 5: self.music[5]}[vc]

    def _sfx_for_fm(self, vc):
        return {2: self.sfx[0], 4: self.sfx[1], 5: self.sfx[2]}[vc]

    def _music_for_psg(self, vc):
        return self.music[7 + min((vc >> 5) & 3, 2)]        # PSG1, PSG2, PSG3, noise -> the PSG3 track

    def _sfx_for_psg(self, vc):
        return self.sfx[3 + min((vc >> 5) & 3, 2)]

    # ==========================================================================================
    # what the game calls
    # ==========================================================================================
    def play(self, sound_id):
        """PlaySound / PlaySfx: `move.b d0,v_soundqueue0`.  One byte: a second sound written before the next update()
        replaces the first, like on the Mega Drive."""
        self.queue[0] = sound_id & 0xFF

    def play_special(self, sound_id):
        """PlaySound_Special / PlaySfxSpecial: the same with the second queue byte."""
        self.queue[1] = sound_id & 0xFF

    def set_music_slot(self, sound_id, name):
        """`move.l #Music,SndDriverMusXX.w`: from now on music id `sound_id` plays the song `name`."""
        self.music_list[sound_id - BGM_FIRST] = self.lib.music[name]

    def set_sound_slot(self, sound_id, name):
        """`move.l #SoundX,SndDriverSndXX.w`: from now on sound id `sound_id` plays the sound effect `name`."""
        self.sound_list[sound_id - SFX_FIRST] = self.lib.sfx[name]

    def pause(self):
        """The game's pause screen: `move.b #1,f_pausemusic`."""
        self.f_pausemusic = 1

    def unpause(self):
        """`move.b #$80,f_pausemusic`"""
        self.f_pausemusic = 0x80

    def clear_default_pitch(self):
        """`clr.l DefaultSoundPitch.w`  (the game does this when Sonic jumps and when a level starts)."""
        self.pitch[0:4] = bytes(4)

    # ==========================================================================================
    # UpdateMusic
    # ==========================================================================================
    def update(self):
        """UpdateMusic: ONE step of the driver (the Mega Drive ran it once per frame)."""
        self.voice_selector = 0
        if self.f_pausemusic:
            return self._pause_music()
        self.tempo_timeout = (self.tempo_timeout - 1) & 0xFF
        if self.tempo_timeout == 0:
            self._tempo_wait()
        if self.fadeout_counter:
            self._do_fade_out()
        if self.fadein_flag:
            self._do_fade_in()
        if self.queue[0] or self.queue[1] or self.queue[2] or self.queue[3]:
            self._cycle_sound_queue()
        if self.sound_id != 0x80:
            if self._play_sound_id():           # loading a song ends the frame's update (see Sound_PlayBGM)
                return

        music, sfx = self.music, self.sfx
        t = music[0]
        if t.control & PLAYING:
            self._run(self._dac_update_track, t)
        self.updating_dac = 0
        for t in music[1:7]:
            if t.control & PLAYING:
                self._run(self._fm_update_track, t)
        for t in music[7:10]:
            if t.control & PLAYING:
                self._run(self._psg_update_track, t)
        self.voice_selector = 0x80                  # now at the sound effect tracks
        for t in sfx[0:3]:
            if t.control & PLAYING:
                self._run(self._fm_update_track, t)
        for t in sfx[3:6]:
            if t.control & PLAYING:
                self._run(self._psg_update_track, t)

    @staticmethod
    def _run(routine, t):
        try:
            routine(t)
        except _TrackExit:
            pass

    def _tempo_wait(self):
        """TempoWait: every `tempo` frames all music tracks are held back one frame - that is how the tempo works."""
        self.tempo_timeout = self.tempo
        for t in self.music:
            t.duration = (t.duration + 1) & 0xFF

    # ------------------------------------------------------------------------------------------
    # pause
    # ------------------------------------------------------------------------------------------
    def _pause_music(self):
        chip = self.chip
        if self.f_pausemusic & 0x80:                # .unpausemusic
            self.f_pausemusic = 0
            for t in self.music[0:7]:               # DAC + 6 FM tracks get their panning back
                if (t.control & PLAYING) and not (t.control & OVERRIDDEN):
                    self._write_fm_i_or_ii(t, 0xB4, t.pan)
            for t in self.sfx[0:3]:
                if (t.control & PLAYING) and not (t.control & OVERRIDDEN):
                    self._write_fm_i_or_ii(t, 0xB4, t.pan)
            chip.dac(0)                             # UnpauseDAC ... which falls into CycleSoundQueue
            self._cycle_sound_queue()
            return
        if self.f_pausemusic == 2:                  # already paused: the asm runs UpdateDAC + CycleSoundQueue
            chip.dac(0)
            self._cycle_sound_queue()
            return
        self.f_pausemusic = 2
        for reg in (0xB4, 0xB5, 0xB6):              # no panning, AMS or FMS: silent
            chip.fm(0, reg, 0)
            chip.fm(1, reg, 0)
        for ch in (2, 1, 0):                        # key off all 6 channels
            chip.fm(0, 0x28, ch)
            chip.fm(0, 0x28, ch + 4)
        self._psg_silence_all()
        chip.dac(0x7F)                              # pause DAC

    # ==========================================================================================
    # the sound queue and the sound ids
    # ==========================================================================================
    def _cycle_sound_queue(self):
        """CycleSoundQueue: picks the sound to play out of the (up to) three queued ones, by priority."""
        d3 = self.sndprio                           # priority of what is playing now
        for i in range(3):
            d1 = self.queue[i]
            self.queue[i] = 0
            d0 = d1 - BGM_FIRST
            if d0 < 0:
                continue                            # $80 or lower: nothing
            if self.sound_id == 0x80:               # .havesound
                idx = d0 & 0x7F
                d2 = PRIORITIES[idx] if idx < len(PRIORITIES) else 0
                if d2 < d3:
                    continue                        # lower priority than what is playing: dropped
                d3 = d2
                self.sound_id = d1
            else:
                self.queue[0] = d1                  # one sound is already chosen: try this one again next frame
        if not (d3 & 0x80):                         # a priority with bit 7 set never changes v_sndprio
            self.sndprio = d3

    def _play_sound_id(self):
        """PlaySoundID.  Returns True when the rest of this frame's update is skipped (the asm returns from UpdateMusic)."""
        d7 = self.sound_id
        if d7 == 0:
            self._stop_all_sound()
            return False
        if d7 < 0x80:
            return False
        self.sound_id = 0x80
        if d7 <= BGM_LAST:
            return self._play_bgm(d7)
        if d7 < SFX_FIRST:
            return False
        if d7 <= SFX_LAST:
            self._play_sfx(d7)
            return False
        if d7 == CMD_FADE_OUT:
            self._fade_out_music()
        elif d7 == CMD_SEGA:
            self.chip.fm(1, 0xB6, 0xC0)
            self.chip.sega()                        # the 68000 plays the "SEGA" sample itself (see audio/mixer.py)
            return True
        elif d7 == CMD_SPEED_UP:
            self._speed_up_music()
        elif d7 == CMD_SLOW_DOWN:
            self._slow_down_music()
        elif d7 == CMD_STOP:
            self._stop_all_sound()
        return False

    # ------------------------------------------------------------------------------------------
    # play a song
    # ------------------------------------------------------------------------------------------
    def _play_bgm(self, d7):
        """Sound_PlayBGM.  Returns True (it always ends the frame's update)."""
        if d7 == BGM_EXTRA_LIFE:
            if self.f_1up_playing:
                return True                         # .locdblret: a 1-up jingle is already playing
            for t in self.music:
                t.control &= ~OVERRIDDEN            # 'SFX is overriding' off
            for t in self.sfx:
                t.control &= ~PLAYING               # stop the sound effects
            self.sndprio = 0
            self._take_backup()                     # keep the music that is playing now ...
            self.f_1up_playing = 0x80
            self.sndprio = 0
        else:
            self.f_1up_playing = 0
            self.fadein_counter = 0
        self._init_music_playback()

        idx = d7 - BGM_FIRST
        song = self.music_list[idx]
        data = song.data
        self.speeduptempo = SPEEDUP_TEMPOS[idx] if idx < len(SPEEDUP_TEMPOS) else data[5]
        self.voice_ptr = (data, (data[0] << 8) | data[1])
        d0 = data[5]                                # the song's tempo
        self.tempo_mod = d0
        if self.f_speedup:
            d0 = self.speeduptempo
        self.tempo = d0
        self.tempo_timeout = d0
        divider = data[4]
        chip = self.chip

        fm_count = data[2]
        p = 6
        if fm_count:
            for i in range(fm_count):
                t = self.music[i]
                t.control |= PLAYING
                t.vc = FM_DAC_INIT[i]
                t.divider = divider
                t.pan = 0xC0                        # AMS + FMS + panning: both speakers
                t.duration = 1                      # the first "note" is over at once
                t.data = data
                t.ptr = (data[p] << 8) | data[p + 1]
                t.transpose = data[p + 2]
                t.volume = data[p + 3]
                p += 4
            if fm_count == 7:
                chip.fm(0, 0x2B, 0)                 # a DAC track: the DAC is off until the first sample
            else:                                   # no DAC track: silence FM6
                chip.fm(0, 0x28, 6)
                for reg in (0x42, 0x4A, 0x46, 0x4E):
                    chip.fm(1, reg, 0x7F)
                chip.fm(1, 0xB6, 0xC0)
        for i in range(data[3]):                    # the PSG tracks
            t = self.music[7 + i]
            t.control |= PLAYING
            t.vc = PSG_INIT[i]
            t.divider = divider
            t.duration = 1
            t.data = data
            t.ptr = (data[p] << 8) | data[p + 1]
            t.transpose = data[p + 2]
            t.volume = data[p + 3]
            t.voice = data[p + 5]                   # the initial PSG tone (byte p+4 is unused)
            p += 6

        # sound effects that are playing keep their channels: mark the music tracks they cover as overridden
        for s in self.sfx:
            if s.control & PLAYING:
                vc = s.vc
                m = self._music_for_psg(vc) if vc & 0x80 else self._music_for_fm(vc)
                m.control |= OVERRIDDEN
        for m in self.music[1:7]:                   # .sendfmnoteoff
            self._fm_note_off(m)
        for m in self.music[7:10]:
            self._psg_note_off(m)
        return True

    def _init_music_playback(self):
        """InitMusicPlayback: clear the music RAM (a few values survive) and give the tracks their chip channels."""
        keep = (self.sndprio, self.f_1up_playing, self.f_speedup, self.fadein_counter, list(self.queue))
        self._clear_variables()
        self._clear_music_tracks()
        self.sndprio, self.f_1up_playing, self.f_speedup, self.fadein_counter, self.queue = keep
        self.sound_id = 0x80
        for i, vc in enumerate(FM_DAC_INIT):
            self.music[i].vc = vc
        for i, vc in enumerate(PSG_INIT):
            self.music[7 + i].vc = vc

    # --- the 1-up jingle keeps a copy of the music that it interrupts ---------------------------
    def _take_backup(self):
        self.backup = ({name: getattr(self, name) for name in _VARIABLES}, list(self.queue),
                       [_copy_track(t) for t in self.music])

    def _restore_backup(self):
        variables, queue, tracks = self.backup
        for name, value in variables.items():
            setattr(self, name, value)
        self.queue = list(queue)
        for t, saved in zip(self.music, tracks):
            t.copy_from(saved)

    # ------------------------------------------------------------------------------------------
    # play a sound effect
    # ------------------------------------------------------------------------------------------
    def _play_sfx(self, d7):
        """Sound_PlaySFX (ids $A0-$D1)."""
        if self.f_1up_playing or self.fadeout_counter or self.fadein_flag:
            self.sndprio = 0                        # clear_sndprio: sound effects do not play over a jingle or a fade
            return
        pitch = self.pitch
        a4 = 0                                      # the slot of DefaultSoundPitch this sound uses
        snd = self.sound_list[d7 - SFX_FIRST]
        if snd.pitch_word is not None:              # sounds below SoundPitchRegion: the pitch rises when played again and again
            a4 = snd.pitch_word
            d0 = pitch[a4 + 2]                      # extra frequency
            if pitch[a4 + 1] == 0:                  # is the timer running?
                d0 = 0xFF                           # no: start again (becomes 0 on the next line)
            d0 = (d0 + 1) & 0xFF
            if d0 < 0x0C:
                pitch[a4 + 2] = d0
            pitch[a4] = 1                           # flag
            pitch[a4 + 1] = 60                      # timer
            if d0 >= 0x0C:                          # the limit was reached: everything back to 0
                pitch[a4:a4 + 4] = bytes(4)
            pitch[a4 + 1] = (pitch[a4 + 1] + 0x10) & 0xFF
            if pitch[a4 + 1] & 0x80:
                pitch[a4 + 1] = 0

        if d7 == SFX_RING:                          # the ring sound alternates between the two speakers
            if not self.ring_speaker:
                d7 = SFX_RING_LEFT
            self.ring_speaker ^= 1
        if d7 == SFX_PUSH:
            if self.f_push_playing:
                return
            self.f_push_playing = 0x80
        snd = self.sound_list[d7 - SFX_FIRST]

        data = snd.data
        voice_ptr = (data, (data[0] << 8) | data[1])
        divider = data[2]
        p = 4
        for _ in range(data[3]):
            control, vc = data[p], data[p + 1]
            ptr = (data[p + 2] << 8) | data[p + 3]
            transpose, volume = data[p + 4], data[p + 5]
            p += 6
            try:
                if vc & 0x80:                       # a PSG channel
                    m = self._music_for_psg(vc)
                    s = self._sfx_for_psg(vc)
                else:
                    m = self._music_for_fm(vc)
                    s = self._sfx_for_fm(vc)
            except KeyError:                        # an FM channel a sound effect cannot use (it would crash the original)
                continue
            m.control |= OVERRIDDEN                 # the music track is overridden
            if vc == 0xC0:                          # PSG3: silence it and the noise channel
                self.chip.psg(vc | 0x1F)
                self.chip.psg((vc | 0x1F) ^ 0x20)
            s.clear()
            s.control = control
            s.vc = vc
            s.divider = divider
            s.data = data
            s.ptr = ptr
            s.transpose = transpose
            s.volume = volume
            if pitch[a4 + 1]:                       # a pitch effect is on: all tracks of the sound are transposed
                s.transpose = (s.transpose + pitch[a4 + 2]) & 0xFF
            s.duration = 1
            if not (vc & 0x80):
                s.pan = 0xC0
                s.voice_ptr = voice_ptr

    def _stop_sfx(self):
        """StopSFX: stop all sound effects and give the channels back to the music."""
        self.sndprio = 0
        for s in self.sfx:
            if not (s.control & PLAYING):
                continue
            s.control &= ~PLAYING
            vc = s.vc
            if not (vc & 0x80):
                self._fm_note_off(s)
                m = self._music_for_fm(vc)
                m.control &= ~OVERRIDDEN
                m.control |= AT_REST
                self._set_voice(m, self.voice_ptr, m.voice)
            else:
                self._psg_note_off(s)
                m = self._music_for_psg(vc)
                m.control &= ~OVERRIDDEN
                m.control |= AT_REST
                if m.vc == 0xE0:
                    self.chip.psg(m.noise)

    # ------------------------------------------------------------------------------------------
    # fades, speed, stop
    # ------------------------------------------------------------------------------------------
    def _fade_out_music(self):
        """Sound_E0: start fading the music out."""
        self._stop_sfx()
        self.fadeout_delay = 3
        self.fadeout_counter = 0x28
        self.music[0].control = 0                   # stop the DAC track
        self.f_speedup = 0

    def _do_fade_out(self):
        if self.fadeout_delay:
            self.fadeout_delay -= 1
            return
        self.fadeout_counter = (self.fadeout_counter - 1) & 0xFF
        if self.fadeout_counter == 0:
            return self._stop_all_sound()
        self.fadeout_delay = 3
        for t in self.music[1:7]:
            if t.control & PLAYING:
                t.volume = (t.volume + 1) & 0xFF
                if t.volume & 0x80:
                    t.control &= ~PLAYING
                else:
                    self._send_voice_tl(t)
        for t in self.music[7:10]:
            if t.control & PLAYING:
                t.volume = (t.volume + 1) & 0xFF
                if t.volume >= 0x10:
                    t.control &= ~PLAYING
                elif t.voice == 0:
                    self._set_psg_volume(t, t.volume)

    def _do_fade_in(self):
        if self.fadein_delay:
            self.fadein_delay -= 1
            return
        if self.fadein_counter == 0:                # fade done
            self.music[0].control &= ~OVERRIDDEN
            self.fadein_flag = 0
            return
        self.fadein_counter -= 1
        self.fadein_delay = 2
        for t in self.music[1:7]:
            if t.control & PLAYING:
                t.volume = (t.volume - 1) & 0xFF
                self._send_voice_tl(t)
        for t in self.music[7:10]:
            if t.control & PLAYING:
                t.volume = (t.volume - 1) & 0xFF
                if t.voice == 0:
                    self._set_psg_volume(t, t.volume)

    def _speed_up_music(self):
        if self.f_1up_playing:
            variables = self.backup[0]
            variables["tempo"] = variables["tempo_timeout"] = variables["speeduptempo"]
            variables["f_speedup"] = 0x80
            return
        self.tempo = self.tempo_timeout = self.speeduptempo
        self.f_speedup = 0x80

    def _slow_down_music(self):
        if self.f_1up_playing:
            variables = self.backup[0]
            variables["tempo"] = variables["tempo_timeout"] = variables["tempo_mod"]
            variables["f_speedup"] = 0
            return
        self.tempo = self.tempo_timeout = self.tempo_mod
        self.f_speedup = 0

    def _stop_all_sound(self):
        """StopAllSound: everything silent, all driver RAM cleared."""
        chip = self.chip
        chip.fm(0, 0x2B, 0x80)                      # DAC on
        chip.fm(0, 0x27, 0)                         # FM3/FM6 normal mode, no timers
        self._clear_variables()
        self.queue = [0, 0, 0, 0]
        self._clear_music_tracks()
        for t in self.sfx:
            t.clear()
        self.sound_id = 0x80
        self._fm_silence_all()
        chip.dac(0x80)                              # stop DAC playback
        self._psg_silence_all()

    def _fm_silence_all(self):
        chip = self.chip
        for ch in (2, 1, 0):                        # key off
            chip.fm(0, 0x28, ch)
            chip.fm(0, 0x28, ch + 4)
        for reg in range(0x40, 0x50):               # total level = silence on all operators of all channels
            chip.fm(0, reg, 0x7F)
            chip.fm(1, reg, 0x7F)

    def _psg_silence_all(self):
        for value in (0x9F, 0xBF, 0xDF, 0xFF):
            self.chip.psg(value)

    # ==========================================================================================
    # FM tracks
    # ==========================================================================================
    def _fm_update_track(self, t):
        t.duration = (t.duration - 1) & 0xFF
        if t.duration == 0:                         # the note is over: read what comes next
            t.control &= ~NO_ATTACK
            self._fm_do_next(t)
            self._fm_prepare_note(t)
            self._fm_note_on(t)
            return
        if self._note_timeout_update(t):            # note fill: the note was cut short
            return
        d6 = self._do_modulation(t)
        if d6 is None:
            return
        self._fm_update_freq(t, d6)

    def _fm_do_next(self, t):
        data = t.data
        t.control &= ~AT_REST
        while True:
            d5 = data[t.ptr]
            t.ptr += 1
            if d5 < 0xE0:
                break
            self._coord_flag(t, d5)
        self._fm_note_off(t)
        if d5 & 0x80:                               # a note
            self._fm_set_freq(t, d5)
            d5 = data[t.ptr]
            t.ptr += 1
            if d5 & 0x80:                           # no duration follows: keep the last one
                t.ptr -= 1
                return self._finish_track_update(t)
        self._set_duration(t, d5)
        self._finish_track_update(t)

    def _fm_set_freq(self, t, d5):
        d5 = (d5 - 0x80) & 0xFF
        if d5 == 0:                                 # a rest (TrackSetRest falls into FinishTrackUpdate)
            t.control |= AT_REST
            t.freq = 0
            return self._finish_track_update(t)
        d5 = (d5 + t.transpose) & 0xFF
        t.freq = FM_FREQUENCIES[d5 & 0x7F]

    def _set_duration(self, t, d5):
        """SetDuration: the length of a note = the byte x the track's tempo divider (8 bit, like the original)."""
        divider = t.divider if t.divider else 256
        t.saved_duration = t.duration = (d5 * divider) & 0xFF

    def _finish_track_update(self, t):
        t.duration = t.saved_duration
        if t.control & NO_ATTACK:
            return
        t.note_timeout = t.note_timeout_master
        t.volenv = 0
        if t.control & MODULATION:
            d, m = t.data, t.mod_ptr
            t.mod_wait = d[m]
            t.mod_speed = d[m + 1]
            t.mod_delta = d[m + 2]
            t.mod_steps = d[m + 3] >> 1
            t.mod_val = 0

    def _note_timeout_update(self, t):
        """NoteTimeoutUpdate: returns True when the note was just cut off (the caller must stop here)."""
        if t.note_timeout == 0:
            return False
        t.note_timeout -= 1
        if t.note_timeout:
            return False
        t.control |= AT_REST
        if t.vc & 0x80:
            self._psg_note_off(t)
        else:
            self._fm_note_off(t)
        return True

    def _do_modulation(self, t):
        """DoModulation (vibrato).  Returns the new frequency, or None when the pitch does not change this frame."""
        if not (t.control & MODULATION):
            return None
        if t.mod_wait:
            t.mod_wait -= 1
            return None
        t.mod_speed = (t.mod_speed - 1) & 0xFF
        if t.mod_speed:
            return None
        d, m = t.data, t.mod_ptr
        t.mod_speed = d[m + 1]
        if t.mod_steps == 0:
            t.mod_steps = d[m + 3]
            t.mod_delta = (-t.mod_delta) & 0xFF
            return None
        t.mod_steps -= 1
        t.mod_val = (t.mod_val + _s8(t.mod_delta)) & 0xFFFF
        return (t.mod_val + t.freq) & 0xFFFF

    def _fm_prepare_note(self, t):
        if t.control & AT_REST:
            return
        d6 = t.freq
        if d6 == 0:
            t.control |= AT_REST                    # FMSetRest
            return
        if t.control & MODULATION:
            d6 = (d6 + t.mod_val) & 0xFFFF
        self._fm_update_freq(t, d6)

    def _fm_update_freq(self, t, d6):
        d6 = (d6 + _s8(t.detune)) & 0xFFFF
        if t.control & OVERRIDDEN:
            return
        self._write_fm_i_or_ii(t, 0xA4, d6 >> 8)
        self._write_fm_i_or_ii(t, 0xA0, d6 & 0xFF)

    def _fm_note_on(self, t):
        if t.control & (AT_REST | OVERRIDDEN):
            return
        self.chip.fm(0, 0x28, t.vc | 0xF0)          # key on, all four operators

    def _fm_note_off(self, t):
        if t.control & (NO_ATTACK | OVERRIDDEN):
            return
        self.chip.fm(0, 0x28, t.vc)

    def _write_fm_i_or_ii(self, t, reg, value):
        """WriteFMIorII: a write to the channel of track `t` (voice control bit 2 selects chip part II)."""
        vc = t.vc
        if vc & 4:
            self.chip.fm(1, (reg + (vc & 3)) & 0xFF, value)
        else:
            self.chip.fm(0, (reg + vc) & 0xFF, value)

    def _write_fm_i_or_ii_main(self, t, reg, value):
        if not (t.control & OVERRIDDEN):
            self._write_fm_i_or_ii(t, reg, value)

    # --- voices ---------------------------------------------------------------------------------
    def _set_voice(self, t, vptr, n):
        """SetVoice: send voice number `n` (25 bytes at vptr + 25 * n) to the FM channel of track `t`."""
        if vptr is None:                            # no song was ever loaded (the original reads address 0)
            return
        data, off = vptr
        off += VOICE_SIZE * n
        feedback_algo = data[off]
        off += 1
        t.feedback = feedback_algo
        self._write_fm_i_or_ii(t, 0xB0, feedback_algo)
        for reg in FM_INSTRUMENT_REGS:              # everything but the total levels
            self._write_fm_i_or_ii(t, reg, data[off])
            off += 1
        mask = FM_SLOT_MASK[feedback_algo & 7]
        volume = t.volume
        for reg in FM_TL_REGS:
            d1 = data[off]
            off += 1
            carry = mask & 1
            mask >>= 1
            if carry:
                d1 = (d1 + volume) & 0xFF           # the track's volume makes the carrier operators quieter
            self._write_fm_i_or_ii(t, reg, d1)
        self._write_fm_i_or_ii(t, 0xB4, t.pan)

    def _voice_pointer_for(self, t):
        selector = self.voice_selector
        if selector == 0:
            return self.voice_ptr
        return t.voice_ptr

    def _send_voice_tl(self, t):
        """SendVoiceTL: only the total levels of the voice again (after the volume changed)."""
        if t.control & OVERRIDDEN:
            return
        vptr = self._voice_pointer_for(t)
        if vptr is None:
            return
        data, off = vptr
        off += VOICE_SIZE * t.voice + 21
        mask = FM_SLOT_MASK[t.feedback & 7]
        volume = t.volume
        if volume & 0x80:
            return
        for reg in FM_TL_REGS:
            d1 = data[off]
            off += 1
            carry = mask & 1
            mask >>= 1
            if carry:
                d1 += volume
                if d1 > 0xFF:
                    continue                        # overflow: the original sends nothing
                self._write_fm_i_or_ii(t, reg, d1)

    # ==========================================================================================
    # PSG tracks
    # ==========================================================================================
    def _psg_update_track(self, t):
        t.duration = (t.duration - 1) & 0xFF
        if t.duration == 0:
            t.control &= ~NO_ATTACK
            self._psg_do_next(t)
            self._psg_do_note_on(t)
            return self._psg_do_vol_fx(t)
        if self._note_timeout_update(t):
            return
        if t.voice:
            self._psg_do_vol_fx(t)                  # PSGUpdateVolFX
        d6 = self._do_modulation(t)
        if d6 is None:
            return
        self._psg_update_freq(t, d6)

    def _psg_do_next(self, t):
        data = t.data
        t.control &= ~AT_REST
        while True:
            d5 = data[t.ptr]
            t.ptr += 1
            if d5 < 0xE0:
                break
            self._coord_flag(t, d5)
        if d5 & 0x80:
            self._psg_set_freq(t, d5)
            d5 = data[t.ptr]
            t.ptr += 1
            if d5 & 0x80:
                t.ptr -= 1
                return self._finish_track_update(t)
        self._set_duration(t, d5)
        self._finish_track_update(t)

    def _psg_set_freq(self, t, d5):
        d5 -= 0x81
        if d5 < 0:                                  # $80: a rest
            t.control |= AT_REST
            t.freq = 0xFFFF                         # invalid frequency
            self._finish_track_update(t)
            return self._psg_note_off(t)
        d5 = (d5 + t.transpose) & 0xFF
        t.freq = PSG_FREQUENCIES[d5 & 0x7F]
        self._finish_track_update(t)

    def _psg_do_note_on(self, t):
        d6 = t.freq
        if d6 & 0x8000:                             # invalid: a rest
            t.control |= AT_REST
            return
        if t.control & MODULATION:
            d6 = (d6 + t.mod_val) & 0xFFFF
        self._psg_update_freq(t, d6)

    def _psg_update_freq(self, t, d6):
        d6 = (d6 + _s8(t.detune)) & 0xFFFF
        if t.control & (OVERRIDDEN | AT_REST):
            return
        d0 = t.vc
        if d0 == 0xE0:                              # the noise track plays its tone on PSG3's frequency
            d0 = 0xC0
        self.chip.psg(d0 | (d6 & 0xF))              # latch + low 4 bits
        self.chip.psg((d6 >> 4) & 0x3F)             # high 6 bits

    def _psg_do_vol_fx(self, t):
        """PSGDoVolFX: the volume of the next step of the tone's envelope."""
        d6 = t.volume
        tone = t.voice
        if tone:
            env = PSG_ENVELOPES[(tone - 1) & 0xF]
            while True:
                d0 = env[t.volenv]
                t.volenv = (t.volenv + 1) & 0xFF
                if d0 == 0x80:                      # hold: stay on the last value
                    t.volenv = (t.volenv - 2) & 0xFF
                    continue
                d6 = (d6 + d0) & 0xFF
                break
        self._set_psg_volume(t, d6)

    def _set_psg_volume(self, t, d6):
        if t.control & (AT_REST | OVERRIDDEN):
            return
        if t.control & NO_ATTACK:                   # PSGCheckNoteTimeout
            if t.note_timeout_master and t.note_timeout == 0:
                return
        d6 &= 0xFF
        if d6 >= 0x10:
            d6 = 0xF                                # silence
        self.chip.psg(((d6 | t.vc) + 0x10) & 0xFF)  # 1 cc 1 vvvv

    def _psg_note_off(self, t):
        if t.control & OVERRIDDEN:
            return
        d0 = t.vc | 0x1F                            # maximum attenuation
        self.chip.psg(d0)
        if d0 == 0xDF:                              # PSG3: the noise channel too
            self.chip.psg(0xFF)

    # ==========================================================================================
    # the DAC (drum) track
    # ==========================================================================================
    def _dac_update_track(self, t):
        t.duration = (t.duration - 1) & 0xFF
        if t.duration:
            return
        self.updating_dac = 0x80
        data = t.data
        while True:
            d5 = data[t.ptr]
            t.ptr += 1
            if d5 >= 0xE0:
                self._coord_flag(t, d5)
                continue
            break
        if d5 & 0x80:                               # a new sample
            t.saved_dac = d5
            d5 = data[t.ptr]
            t.ptr += 1
            if d5 & 0x80:                           # no duration follows: keep the last one
                t.ptr -= 1
                t.duration = t.saved_duration
            else:
                self._set_duration(t, d5)
        else:
            self._set_duration(t, d5)
        if t.control & OVERRIDDEN:
            return
        if t.saved_dac == 0x80:                     # a rest
            return
        self.chip.dac(t.saved_dac)

    # ==========================================================================================
    # coordination flags
    # ==========================================================================================
    def _coord_flag(self, t, d5):
        index = d5 - 0xE0
        if index < len(self._cf):
            self._cf[index](t)

    def _build_flag_table(self):
        return (self._cf_panning, self._cf_detune, self._cf_communication, self._cf_return,
                self._cf_fade_in_to_previous, self._cf_tempo_divider, self._cf_fm_volume, self._cf_hold_note,
                self._cf_note_timeout, self._cf_transpose, self._cf_set_tempo, self._cf_tempo_divider_all,
                self._cf_psg_volume, self._cf_clear_push, self._cf_stop_special_fm4, self._cf_set_voice,
                self._cf_modulation, self._cf_enable_modulation, self._cf_stop_track, self._cf_psg_noise,
                self._cf_disable_modulation, self._cf_psg_tone, self._cf_jump, self._cf_loop,
                self._cf_gosub, self._cf_op_f9)

    @staticmethod
    def _byte(t):
        b = t.data[t.ptr]
        t.ptr += 1
        return b

    def _cf_panning(self, t):                       # $E0 smpsPan: pan, AMS, FMS
        d1 = self._byte(t)
        if t.vc & 0x80:
            return
        t.pan = d1 | (t.pan & 0x37)
        self._write_fm_i_or_ii_main(t, 0xB4, t.pan)

    def _cf_detune(self, t):                        # $E1
        t.detune = self._byte(t)

    def _cf_communication(self, t):                 # $E2 (unused by the game)
        self.communication = self._byte(t)

    def _cf_return(self, t):                        # $E3 smpsReturn
        if not t.stack:
            raise _TrackExit
        t.ptr = t.stack.pop() + 2                   # skip the jump target of the gosub

    def _cf_fade_in_to_previous(self, t):           # $E4 smpsFade: the 1-up jingle is over, go back to the music
        if self.backup is None:                     # (the jingle was not started with sound id $88, so nothing was kept: the
            self._stop_all_sound()                  #  ROM would "restore" an empty RAM copy, which ends the music)
            raise _TrackExit
        self._restore_backup()
        self.music[0].control |= OVERRIDDEN         # keep the DAC quiet during the fade in
        d6 = (0x28 - self.fadein_counter) & 0xFF    # a fade that is already running adjusts the volume
        for m in self.music[1:7]:
            if not (m.control & PLAYING):
                continue
            m.control |= AT_REST
            m.volume = (m.volume + d6) & 0xFF
            if m.control & OVERRIDDEN:
                continue
            self._set_voice(m, self.voice_ptr, m.voice)
        for m in self.music[7:10]:
            if not (m.control & PLAYING):
                continue
            m.control |= AT_REST
            self._psg_note_off(m)
            m.volume = (m.volume + d6) & 0xFF
            if m.vc == 0xE0:
                self.chip.psg(m.noise)              # restore the noise setting
        self.fadein_flag = 0x80
        self.fadein_counter = 0x28
        self.f_1up_playing = 0
        raise _TrackExit

    def _cf_tempo_divider(self, t):                 # $E5 smpsSetTempoDivider (this track)
        t.divider = self._byte(t)

    def _cf_fm_volume(self, t):                     # $E6 smpsAlterVol (FM)
        t.volume = (t.volume + self._byte(t)) & 0xFF
        self._send_voice_tl(t)

    def _cf_hold_note(self, t):                     # $E7 smpsNoAttack
        t.control |= NO_ATTACK

    def _cf_note_timeout(self, t):                  # $E8 smpsNoteFill
        t.note_timeout = t.note_timeout_master = self._byte(t)

    def _cf_transpose(self, t):                     # $E9 smpsAlterNote
        t.transpose = (t.transpose + self._byte(t)) & 0xFF

    def _cf_set_tempo(self, t):                     # $EA smpsSetTempo
        self.tempo = self.tempo_timeout = self._byte(t)

    def _cf_tempo_divider_all(self, t):             # $EB smpsSetTempoDivider (all tracks)
        d0 = self._byte(t)
        for m in self.music:
            m.divider = d0

    def _cf_psg_volume(self, t):                    # $EC smpsPSGAlterVol
        t.volume = (t.volume + self._byte(t)) & 0xFF

    def _cf_clear_push(self, t):                    # $ED
        self.f_push_playing = 0

    def _cf_stop_special_fm4(self, t):              # $EE smpsStopSpecial: the waterfall sound is over
        t.control &= ~(PLAYING | NO_ATTACK)
        self._fm_note_off(t)
        if not (self.sfx[1].control & PLAYING):     # is a sound effect using FM4?
            m = self.music[4]                       # no: give FM4 back to the music
            m.control &= ~OVERRIDDEN
            m.control |= AT_REST
            self._set_voice(m, self.voice_ptr, m.voice)
        raise _TrackExit

    def _cf_set_voice(self, t):                     # $EF smpsSetvoice
        d0 = self._byte(t)
        t.voice = d0
        if t.control & OVERRIDDEN:
            return
        self._set_voice(t, self._voice_pointer_for(t), d0)

    def _cf_modulation(self, t):                    # $F0 smpsModSet: wait, speed, delta, steps
        t.control |= MODULATION
        t.mod_ptr = t.ptr
        d, p = t.data, t.ptr
        t.mod_wait = d[p]
        t.mod_speed = d[p + 1]
        t.mod_delta = d[p + 2]
        t.mod_steps = d[p + 3] >> 1
        t.mod_val = 0
        t.ptr = p + 4

    def _cf_enable_modulation(self, t):             # $F1
        t.control |= MODULATION

    def _cf_stop_track(self, t):                    # $F2 smpsStop
        t.control &= ~(PLAYING | NO_ATTACK)
        vc = t.vc
        if vc & 0x80:
            self._psg_note_off(t)
        else:
            if self.updating_dac & 0x80:            # the DAC track ends: nothing to silence
                raise _TrackExit
            self._fm_note_off(t)
        if not (self.voice_selector & 0x80):        # a music track: done
            raise _TrackExit
        # a sound effect ended: give its channel back to the music
        self.sndprio = 0
        if not (vc & 0x80):
            m = self._music_for_fm(vc)
            if m.control & PLAYING:
                m.control &= ~OVERRIDDEN
                m.control |= AT_REST
                self._set_voice(m, self.voice_ptr, m.voice)
        else:
            m = self._music_for_psg(vc)
            m.control &= ~OVERRIDDEN
            m.control |= AT_REST
            if m.vc == 0xE0:
                self.chip.psg(m.noise)
        raise _TrackExit

    def _cf_psg_noise(self, t):                     # $F3 smpsPSGform
        t.vc = 0xE0
        t.noise = self._byte(t)
        if not (t.control & OVERRIDDEN):
            self.chip.psg(t.noise)

    def _cf_disable_modulation(self, t):            # $F4 smpsModOff
        t.control &= ~MODULATION

    def _cf_psg_tone(self, t):                      # $F5 smpsPSGvoice
        t.voice = self._byte(t)

    def _cf_jump(self, t):                          # $F6 smpsJump
        d = t.data
        offset = (d[t.ptr] << 8) | d[t.ptr + 1]
        if offset & 0x8000:
            offset -= 0x10000
        t.ptr += 2 + offset - 1                     # relative to the byte after the offset, minus one

    def _cf_loop(self, t):                          # $F7 smpsLoop: counter number, count, target
        index = self._byte(t)
        count = self._byte(t)
        loops = t.loops
        if index >= len(loops):
            loops.extend([0] * (index + 1 - len(loops)))
        if loops[index] == 0:
            loops[index] = count
        loops[index] = (loops[index] - 1) & 0xFF
        if loops[index]:
            self._cf_jump(t)
        else:
            t.ptr += 2                              # done: skip the target

    def _cf_gosub(self, t):                         # $F8 smpsCall
        t.stack.append(t.ptr)                       # (the address of the jump target: $E3 skips it on return)
        self._cf_jump(t)

    def _cf_op_f9(self, t):                         # $F9
        self.chip.fm(0, 0x88, 0x0F)
        self.chip.fm(0, 0x8C, 0x0F)


def _copy_track(t):
    c = Track()
    c.copy_from(t)
    return c
