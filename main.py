"""Conquest - Arid Valley Zone, Python / Pygame port.        Run:  python main.py

Controls
    Arrows / WASD     move                 Space / Z / X / C   jump (all three buttons do the same, like the pad)
    Down + jump       spin dash (hold down, tap jump a few times, let go of down)
    Up + jump         peel-out (hold up, hold jump, let go)
    Enter             start: pauses the game and the music (restarts after GAME OVER)
    F1                DEBUG MODE (F12 inside it lists every key, F8 is the sound test)
    L                 LEVEL SELECT: leaves the level for the list of zones (the game mode of game/levelselect.py)
    F11               full screen              Esc   quit

    python main.py --zone 1 --act 1         plays that zone and act of the table in levels.py (a zone number or its key; --act left out = 1;
                                            no --zone = zone 0, Arid Valley).  --level scroll1 says the same with the name of the level
    python main.py --list                   prints the table: the zones, their acts and their scroll codes
    python main.py --level-select           starts in the LEVEL SELECT game mode instead of in a level (the cursor is on the zone that
                                            --zone / --level names, or on zone 0): Up / Down zone, Left / Right act, Enter or jump plays it
                                            (START_IN_LEVEL_SELECT = True in config.py does the same for a plain  python main.py)
    python main.py --special-stage [N]      starts in the SPECIAL STAGE game mode (game/special/): left / right turn Sonic's speed, jump throws him, the maze
                                            turns around him.  N = 0 ... 5 picks one of the six mazes of data/ss; left out it is the one the ROM loads (1).
                                            In the game you get there through the door of the cave (Arid Valley act 1, section 2); Enter pauses it
    python main.py --level avz2 --no-tunnel Arid Valley act 2 with the ORDINARY Sonic instead of the tunnel Sonic: the only way to roll onto the hang
                                            line or to fight the worm boss (the tunnel Sonic has no touch response).  He starts where the tunnel Sonic
                                            starts, in the debug free-fly because there is no floor there: fly to the place you want, F1 then F lands him
    python main.py --no-sound               plays without sound (config.py has the sound settings)
    python main.py --record-sound out.wav   plays silently and writes what the game WOULD play to out.wav when you quit
                                            (to hear the sound without a sound card, or to tell whether a problem is in the
                                            music code or in the speakers)
    python main.py --crash-test             an error on purpose: shows what a crash looks like on your computer (crashlog.py: crash_log.txt + a message box)
    python main.py --hang-test              an endless loop on purpose: crash_log.txt + a message box say where the game is stuck, after crashlog.HANG_SECONDS

The file is short on purpose - the game itself lives in game/world.py (what happens each frame) and
game/render.py (how it is drawn).  This file only opens the window, feeds the keyboard to the pad and
calls those two 60 times a second.  The sound is made by a second process (audio/player.py); this file only hands it
what the game said to the sound driver (game/sound.py) once per frame.

GAME MODES.  Like the original, the program is always in one game mode (`Game.game_mode`, the asm's Game_Mode) and every displayed frame runs the
routine of that mode - the jump table is `Game.MODE_TICKS`.  There are three so far:  GAME_MODE_LEVEL (playing; `tick_level`),
GAME_MODE_LEVEL_SELECT (the zone list of game/levelselect.py; `tick_level_select`) and GAME_MODE_SPECIAL_STAGE (the turning maze of game/special/;
`tick_special_stage`).  `Game.current_zone` is (Current_zone).w: the zone in the high byte, the act in the low byte (engine/zones.py zone_word).
The level select writes it, `start_zone` reads it and starts that level.  The special stage keeps the level it was started from, frozen, and goes
back to it.  A title screen would be one more number, one more `tick_...` method and one more row of MODE_TICKS.
"""
import crashlog                                 # FIRST of all imports: from here on an error anywhere - also in a file imported below - is saved in crash_log.txt and shown
import multiprocessing
import os
import sys

import pygame

import config
import levels
from audio import ids
from engine import zones
from engine.assets import Assets
from engine.level import Level
from game.debug import Debug
from game.input import Pad
from game.levelselect import LevelSelect
from game.render import Renderer
from game.sound import NullAudio
from game.special import stage as special_stage_rules
from game.special.data import SpecialDataError
from game.special.mode import SpecialStageMode
from game.world import World

HERE = os.path.dirname(os.path.abspath(__file__))
W, H, SCALE = config.SCREEN_W, config.SCREEN_H, config.SCALE
DEFAULT_LEVEL = zones.first_level(levels.ZONES)     # what starts when you say nothing: act 1 of zone 0 (Arid Valley: "avz1")

# the game modes (the asm's Game_Mode; see the docstring above)
GAME_MODE_LEVEL = 0                 # GameModeID_Level: a level is running
GAME_MODE_LEVEL_SELECT = 1          # GameModeID_LevelSelect: the list of zones (game/levelselect.py)
GAME_MODE_SPECIAL_STAGE = 2         # GameModeID_SpecialStage: the turning maze (game/special/)
LEVEL_SELECT_KEY = pygame.K_l       # in a level: the key that goes to the level select


class Game:
    # The jump table of the game modes (GameModes in the asm): Game_Mode picks the row, the row names the method that runs ONE displayed frame.
    MODE_TICKS = {GAME_MODE_LEVEL: "tick_level", GAME_MODE_LEVEL_SELECT: "tick_level_select", GAME_MODE_SPECIAL_STAGE: "tick_special_stage"}

    def __init__(self, level_key=DEFAULT_LEVEL, level_select=False, no_tunnel=False, special_stage=None):
        self.root = HERE
        self.no_tunnel = no_tunnel                  # --no-tunnel: every level that has a tunnel Sonic (Arid Valley act 2) gets the ordinary Sonic instead
        pygame.init()
        try:                                        # the sound is made (and opened) by the audio process: free the sound card here
            pygame.mixer.quit()
        except Exception:
            pass
        self.fullscreen = False
        self.screen = pygame.display.set_mode((W * SCALE, H * SCALE))
        self.clock = pygame.time.Clock()
        self.assets = Assets(os.path.join(HERE, "assets"))
        self.assets.preload()                       # (after the window exists: the pictures are converted to its format)
        self.audio = NullAudio()                    # the sound player; start_audio() replaces it
        self.running = True
        self._said_art = set()                      # the art problems / sheets say_custom_art() has told about already
        self.game_mode = GAME_MODE_LEVEL            # Game_Mode
        self.current_zone = 0                       # (Current_zone).w: zone in the high byte, act (from 0) in the low byte - start_level sets it
        self.current_section = 0                    # CurrentIndoorSection: 0 = the act itself, 2 = the cave (levels.py: sections=)
        self.level_select = LevelSelect(levels.ZONES)
        self.select_scene = pygame.Surface((W, H))  # what the level select draws on
        self._special = None                        # the special stage's game mode (made the first time it is needed: it reads data/ss)
        self.special_scene = pygame.Surface((W, H)) # what the special stage draws on
        self.special_paused = False
        self.special_pad = Pad()                    # the stage's own pad: its `pressed` bits are the stage's, not the level's
        self.continues = 0                          # Continue_count (the special stage can give one for 50 rings)
        self.start_level(level_key)
        if level_select:
            self.open_level_select()
        if special_stage is not None:
            self.open_special_stage(special_stage)

    # ---- the level mode: starting a level ------------------------------------------------------------------------------------------------
    def start_level(self, level_key):
        """Level mode: loads the level `level_key` (a name of levels.LEVELS) and starts it from the beginning - a new Level, Renderer, World and
        debug mode, 3 lives, no rings, Sonic at the start.  The window, the art sheets and the sound player stay.  (The level select ends in here.)"""
        spec = levels.LEVELS[level_key]
        ordinary_sonic = bool(self.no_tunnel and spec.get("tunnel_start") is not None)
        if ordinary_sonic:
            spec = dict(spec, start=spec["tunnel_start"], tunnel_start=None)       # the ordinary Sonic stands where the tunnel Sonic would
        self.level = Level(os.path.join(HERE, levels.DATA_ROOT), spec,
                           custom_root=os.path.join(HERE, levels.CUSTOM_ROOT),        # data_custom/: what tools/level_editor.py saves
                           key=level_key)                                              # (the layer settings are kept per level name)
        pygame.display.set_caption("Conquest - %s (Python port)" % self.level.name)
        self.renderer = Renderer(self.level, self.assets)
        self.world = World(self.level, self.assets)
        if ordinary_sonic:                          # (there is no floor under him there: he starts in the debug free-fly, F1 then F lands him)
            self.world.debug.fly = True
            print("--no-tunnel: the ordinary Sonic starts in free-fly (arrows move him through everything).  F1, then F lands him.")
        self.debug = Debug(self)
        self.paused = False                         # START pauses (Game_paused)
        self.game_mode = GAME_MODE_LEVEL
        self.current_zone = self.world.zone_and_act
        self.current_section = self.level.section
        self.say_custom_art()

    def follow_level(self):
        """The world can change its level by itself: a door that leads to another section of the act (the cave) rebuilds the level, like
        a death does, and keeps lives and score.  The picture and the window's title follow.  (The sound and the debug mode go on.)"""
        if self.world.level.uid == self.level.uid:          # (a rewind brings back a COPY of the same level: nothing to follow then)
            return
        self.level = self.world.level
        pygame.display.set_caption("Conquest - %s (Python port)" % self.level.name)
        self.renderer = Renderer(self.level, self.assets)
        self.current_zone = self.world.zone_and_act
        self.current_section = self.level.section
        self.say_custom_art()

    def say_custom_art(self):
        """assets_custom/ (see engine/assets.py): say which of your own sheets are in use - and which could not be used, and why.
        (Sonic's sheet is opened by the World above, so this comes after it.)  Each sheet and each problem is said once; the files of the
        level (data_custom/) are said every time a level starts."""
        a = self.assets
        new = sorted(set(a.custom_used) - self._said_art)
        if new:
            print("Using your own art from assets_custom/: " + ", ".join(new))
            self._said_art.update(new)
        for line in a.problems:
            if line not in self._said_art:
                self._said_art.add(line)
                sys.stderr.write("WARNING: %s\n" % line)
        if self.level.custom_used:                                    # data_custom/ (the level editor's files), see engine/level.py
            print("Using your edited level files from data_custom/: " + ", ".join(f[len("data_custom/"):] for f in self.level.custom_used))
        for line in self.level.problems:
            sys.stderr.write("WARNING: %s\n" % line)

    # ---- the level select mode ----------------------------------------------------------------------------------------------------------------
    def open_level_select(self):
        """Game_Mode := LevelSelect.  The level stops (the world is kept, not stepped), the music stops, and the list of zones opens with the cursor
        on the zone and act of Current_zone."""
        ops = [("unpause",)] if self.paused else []              # (the pause froze the sound player too)
        ops.append(("play", ids.BGM_STOP))                       # stop all sound
        self.audio.send(ops)
        self.world.sound.take()                                  # (what the level had said but not sent is not heard)
        self.paused = False
        self.game_mode = GAME_MODE_LEVEL_SELECT
        self.level_select.enter(self.current_zone, pygame.key.get_pressed(), self.current_section)
        pygame.display.set_caption("Conquest - Level select (Python port)")

    # ---- the special stage mode -----------------------------------------------------------------------------------------------------------------
    def special_stage_mode(self):
        """The special stage (game/special/mode.py), made the first time it is needed.  Returns None - and says why - when its files (data/ss) are
        not there: the cave door then just gives Sonic back."""
        if self._special is None:
            try:
                self._special = SpecialStageMode(HERE, self.assets, W, H)
            except (OSError, ValueError, KeyError, SpecialDataError) as exc:
                sys.stderr.write("The special stage cannot start: %s\n(its files are data/ss/ - python tools/export_special_stage.py makes them from the asm)\n" % exc)
                self.world.say("THE SPECIAL STAGE'S FILES\nARE MISSING (data/ss)")
                return None
        return self._special

    def open_special_stage(self, stage=None):
        """Game_Mode := SpecialStage (the cave door asks for it, or --special-stage).  The level is kept where it is, not stepped; the stage starts with
        the rings, the extra life flags, the lives and the continues of the player, and says its entry sound (the song starts a frame later).  `stage` is
        the number of the maze (None = the one the ROM loads)."""
        mode = self.special_stage_mode()
        if mode is None:
            return
        world = self.world
        ops = [("unpause",)] if self.paused else []                  # (the pause froze the sound player too)
        self.audio.send(ops)
        world.sound.take()                                           # (what the level had said but not sent is not heard)
        self.paused = False
        self.special_paused = False
        self.special_pad = Pad()
        self.special_pad.update_from_keyboard(pygame.key.get_pressed(), pygame)
        self.special_pad.pressed = 0                                 # (the buttons that are down now - Up at the door - are not new presses for the stage)
        extra = {} if stage is None else {"stage": stage}
        mode.enter(rings=world.rings.count, extra_life_flags=world.rings.extra_life_flags, lives=world.lives, continues=self.continues,
                   vint_base=world.frame, rng_seed=world.rng_seed, **extra)      # (the slot machine's dice: the frame count and the random seed)
        self.game_mode = GAME_MODE_SPECIAL_STAGE
        pygame.display.set_caption("Conquest - Special stage (Python port)")

    def close_special_stage(self):
        """The stage is over (Level_Inactive_flag: ExitSS).  The ROM goes on to the 'no chaos emeralds' mode, which this port does not have: the level
        comes back instead, with what Sonic got (rings, lives, continues) and a notice.  The level song starts again."""
        mode, world = self._special, self.world
        result = mode.result or {}
        world.rings.count = result.get("rings", world.rings.count)
        world.rings.extra_life_flags = result.get("extra_life_flags", world.rings.extra_life_flags)
        world.lives = result.get("lives", world.lives)
        self.continues = result.get("continues", self.continues)
        world.rng_seed = result.get("rng_seed", world.rng_seed)
        self.audio.send(mode.sound.take() + [("play", ids.BGM_STOP)])
        self.game_mode = GAME_MODE_LEVEL
        pygame.display.set_caption("Conquest - %s (Python port)" % self.level.name)
        world.say("END OF THE DEMO\n(the PC version just carries on)")
        world.play_music_level()
        pad = world.pad                                              # (a button that is still down is not a new press for Sonic)
        pad.update_from_keyboard(pygame.key.get_pressed(), pygame)
        pad.pressed = 0

    def start_zone(self, word, section=0):
        """(Current_zone).w := word, CurrentIndoorSection := section, and the level that means starts (what Start does in the level select).
        A word the table has no level for is refused with a message and nothing changes."""
        key = zones.level_for_word(levels.ZONES, word, section)
        if key is None:
            sys.stderr.write("There is no level for (Current_zone).w = $%04X, section %d in levels.py.\n" % (word, section))
            return
        self.start_level(key)                                    # (sets Current_zone: the word of the level that was made is `word`)
        pad = self.world.pad                                     # (a button that is still down from the menu is not a new press for Sonic)
        pad.update_from_keyboard(pygame.key.get_pressed(), pygame)
        pad.pressed = 0

    # ---- sound ---------------------------------------------------------------------------------
    def start_audio(self):
        """Starts the sound (a second process, see audio/player.py).  The game never needs it: whatever goes wrong - numpy
        missing, no sound card - it says so and carries on without sound.  (The tests do not call this.)"""
        if not config.AUDIO_ENABLED or "--no-sound" in sys.argv:
            return
        try:
            from audio.clips import default_folders
            from audio.player import AudioPlayer
        except ImportError as exc:
            sys.stderr.write("Sound is off: %s\n  (the sound chips need numpy:  pip install numpy)\n" % exc)
            return
        record = None                               # --record-sound [file.wav]
        if "--record-sound" in sys.argv:
            at = sys.argv.index("--record-sound") + 1
            record = sys.argv[at] if at < len(sys.argv) and not sys.argv[at].startswith("--") else "conquest_sound.wav"
        asm_folder = getattr(config, "AUDIO_ASM_FOLDER", "SoundDriver")             # (getattr: an older config.py still works)
        self.audio = AudioPlayer(dict(
            directory=os.path.join(HERE, "assets", "audio"), fps=config.FPS, volume=config.AUDIO_VOLUME,
            source=getattr(config, "AUDIO_SOURCE", "asm"),
            asm_folder=asm_folder if os.path.isabs(asm_folder) else os.path.join(HERE, asm_folder),
            mode=config.AUDIO_MODE, chunk_frames=config.AUDIO_CHUNK_FRAMES, buffer=config.AUDIO_BUFFER,
            dac_bits=config.AUDIO_DAC_BITS, fm_gain=config.AUDIO_FM_GAIN, psg_gain=config.AUDIO_PSG_GAIN,
            mp3_folders=default_folders(HERE),      # assets_custom/mp3 first, then assets/mp3 (the MP3 channels, audio/mp3_channels.py)
            underwater_cutoff=getattr(config, "AUDIO_UNDERWATER_CUTOFF", 800.0),    # (getattr: an older config.py still works)
            underwater_fade=getattr(config, "AUDIO_UNDERWATER_FADE", 0.2),
            mp3_cache_mb=getattr(config, "AUDIO_MP3_CACHE_MB", 400),
            device="wav" if record else "pygame", wav_path=record))

    def poll_audio(self):
        """Reads what the audio process reported.  A song file that does not assemble (SoundDriver/music/*.asm) is said on the
        screen - the same words are in the console - so a typo in a song is not found by wondering why it sounds old."""
        self.audio.poll()
        take = getattr(self.audio, "take_unseen", None)         # (a stand-in for the player may not have it)
        notes = take() if take else []
        if notes:                                   # (one line only: the font has no line breaks, and the console has all of it)
            self.debug.toast(("SONG FILES: %d PROBLEMS - SEE THE CONSOLE" % len(notes)) if len(notes) > 1
                             else ("SONG: " + notes[0])[:98], 60 * 12)

    def toggle_pause(self):
        """START in the level: the original stops the game and pauses the music (PauseGame, s2.asm ~1470) - but not when
        there are no lives left."""
        if not config.PAUSE_WITH_START or self.world.game_over:
            return
        self.paused = not self.paused
        (self.world.sound.pause if self.paused else self.world.sound.unpause)()
        self.debug.toast("PAUSED" if self.paused else "", 10 ** 9 if self.paused else 0)

    # ---- one frame of the program ------------------------------------------------------------
    def tick(self):
        """One displayed frame of the game mode the program is in (the jump table MODE_TICKS)."""
        getattr(self, self.MODE_TICKS[self.game_mode])()

    def tick_level(self):
        """GAME_MODE_LEVEL: one displayed frame = (usually) one logic step."""
        for e in pygame.event.get():
            if e.type == pygame.QUIT:
                self.running = False
            elif self.debug.handle_event(e):
                pass
            elif e.type == pygame.KEYDOWN:
                if e.key == pygame.K_ESCAPE:
                    self.running = False
                elif e.key == pygame.K_F11:
                    self.toggle_fullscreen()
                elif e.key in (pygame.K_RETURN, pygame.K_KP_ENTER):
                    self.toggle_pause()
                elif e.key == LEVEL_SELECT_KEY:
                    self.open_level_select()                    # (the other events of this frame are still handled: Esc and the close box work in every mode)
        if self.game_mode != GAME_MODE_LEVEL:
            return self.tick_level_select_frame()               # the key above changed the game mode: this frame is the level select's, the level's frame does not run
        if not self.paused and self.debug.want_step():
            self.world.pad.update_from_keyboard(pygame.key.get_pressed(), pygame)
            self.debug.before_step()
            self.world.step()
            self.follow_level()
            self.debug.after_step()
        self.audio.send(self.world.sound.take())    # what the game said to the sound driver this frame
        if self.world.special_stage_request:        # the cave door's `Game_Mode = SpecialStage`: this frame is the level's last, the next is the stage's
            self.world.special_stage_request = False
            self.open_special_stage()
        self.poll_audio()
        self.draw()

    def tick_level_select(self):
        """GAME_MODE_LEVEL_SELECT: the events, then one frame of the screen; Start ends it with a level (start_zone)."""
        for e in pygame.event.get():
            if e.type == pygame.QUIT:
                self.running = False
            elif e.type == pygame.KEYDOWN:
                if e.key == pygame.K_ESCAPE:
                    self.running = False
                elif e.key == pygame.K_F11:
                    self.toggle_fullscreen()
                else:
                    self.level_select.key_down(e.key)
        self.tick_level_select_frame()

    def tick_special_stage(self):
        """GAME_MODE_SPECIAL_STAGE: the events, then one frame of the stage (SS_loop).  Enter pauses it (PauseGame is the loop's first call)."""
        mode = self._special
        for e in pygame.event.get():
            if e.type == pygame.QUIT:
                self.running = False
            elif e.type == pygame.KEYDOWN:
                if e.key == pygame.K_ESCAPE:
                    self.running = False
                elif e.key == pygame.K_F11:
                    self.toggle_fullscreen()
                elif e.key in (pygame.K_RETURN, pygame.K_KP_ENTER) and config.PAUSE_WITH_START:
                    self.special_paused = not self.special_paused
                    mode.sound.pause() if self.special_paused else mode.sound.unpause()
        done = False
        if not self.special_paused:
            self.special_pad.update_from_keyboard(pygame.key.get_pressed(), pygame)
            done = mode.step(self.special_pad.held, self.special_pad.pressed)
        self.audio.send(mode.sound.take())
        self.poll_audio()
        if done:
            self.close_special_stage()
        self.draw()

    def tick_level_select_frame(self):
        chosen = self.level_select.step(pygame.key.get_pressed())
        if chosen is not None:
            self.start_zone(chosen, self.level_select.selected_section())     # Current_zone := chosen; Game_Mode := Level
        self.poll_audio()
        self.draw()

    def draw(self):
        if self.game_mode == GAME_MODE_LEVEL_SELECT:
            scene = self.level_select.draw(self.select_scene)
        elif self.game_mode == GAME_MODE_SPECIAL_STAGE:
            scene = self._special.draw(self.special_scene)
        else:
            scene = self.renderer.draw(self.world)
        self.screen.blit(pygame.transform.scale(scene, (W * SCALE, H * SCALE)), (0, 0))
        if self.game_mode == GAME_MODE_LEVEL:
            self.debug.draw(self.screen)
        pygame.display.flip()

    def toggle_fullscreen(self):
        self.fullscreen = not self.fullscreen
        flags = pygame.FULLSCREEN | pygame.SCALED if self.fullscreen else 0
        self.screen = pygame.display.set_mode((W * SCALE, H * SCALE), flags)

    def run(self):
        crashlog.watch()                            # (a game that stops answering is reported too: crashlog.py)
        try:
            while self.running:
                crashlog.beat()
                self.tick()
                self.clock.tick(config.FPS)
        finally:
            self.audio.close()
        pygame.quit()


def option(argv, name):
    """The word after `name` in the command line, or None when the option is not there.  An option without a word after it stops the program."""
    if name not in argv:
        return None
    at = argv.index(name) + 1
    if at >= len(argv) or argv[at].startswith("--"):
        sys.exit("%s needs a value after it (python main.py --list shows the zones)" % name)
    return argv[at]


def pick_level(argv):
    """Which entry of levels.py to play, from the command line:

        --level scroll1          the level of that name (zone key + act number)
        --zone 1 [--act 2]       zone number 1 (or its key: --zone scroll), act 2 of it (left out: act 1)
        nothing                  DEFAULT_LEVEL: act 1 of zone 0

    Anything that is not in the table stops the program and says what there is."""
    level, zone, act = option(argv, "--level"), option(argv, "--zone"), option(argv, "--act")
    if level is not None and (zone is not None or act is not None):
        sys.exit("Use --level KEY, or --zone N [--act N] - not both.")
    if level is not None:
        if level not in levels.LEVELS:
            sys.exit("There is no level %r in levels.py.  The levels are: %s" % (level, ", ".join(levels.LEVELS)))
        return level
    if zone is None and act is None:
        return DEFAULT_LEVEL
    number = 0 if zone is None else zones.find_zone(levels.ZONES, zone)
    if number is None:
        sys.exit("There is no zone %r in levels.py.  The zones are (a number or a key):\n%s" % (zone, "\n".join(zones.describe(levels.ZONES))))
    if act is not None and not act.isdigit():
        sys.exit("--act needs a number (1, 2 ...), not %r" % act)
    act = 1 if act is None else int(act)
    entry = levels.ZONES[number]
    if not 1 <= act <= len(entry["acts"]):
        sys.exit("Zone %d (%s: %s) has %d act%s, so there is no act %d.  (python main.py --list shows the table)" % (
            number, entry["key"], entry["name"], len(entry["acts"]), "" if len(entry["acts"]) == 1 else "s", act))
    return zones.level_key(entry["key"], act)


def wants_level_select(argv):
    """Does the game start in the level select mode instead of in a level?  Yes for  --level-select  (--zone / --level then say where its cursor
    starts), and - when config.py says  START_IN_LEVEL_SELECT = True  - for a plain  python main.py  (a --zone, --act or --level of your own still
    plays that level at once).  A config.py without the line works too: it is read with a default."""
    if "--level-select" in argv:
        return True
    asked_for_a_level = any(name in argv for name in ("--zone", "--act", "--level"))
    return bool(getattr(config, "START_IN_LEVEL_SELECT", False)) and not asked_for_a_level


def special_stage_option(argv):
    """--special-stage [N]: None when the game does not start in the special stage, else the number of the maze (the ROM's own when N is left out)."""
    if "--special-stage" not in argv:
        return None
    at = argv.index("--special-stage") + 1
    if at >= len(argv) or argv[at].startswith("--"):
        return special_stage_rules.STAGE_INDEX
    if not argv[at].isdigit() or int(argv[at]) >= special_stage_rules.STAGE_COUNT:
        sys.exit("--special-stage needs a maze number from 0 to %d (or nothing: the maze the ROM loads, %d), not %r" % (
            special_stage_rules.STAGE_COUNT - 1, special_stage_rules.STAGE_INDEX, argv[at]))
    return int(argv[at])


def main():
    """Run the game; if anything crashes, crashlog.py saves the details to crash_log.txt and shows them (the errors that happen before this
    function runs - a typo in a file that is imported at the top - are caught by crashlog.py's own hook)."""
    if "--list" in sys.argv:
        print("The zones of levels.py (the number is the zone number; python main.py --zone N --act N plays one):")
        print("\n".join(zones.describe(levels.ZONES, levels.LEVELS)))
        return
    try:
        game = Game(pick_level(sys.argv), level_select=wants_level_select(sys.argv), no_tunnel="--no-tunnel" in sys.argv,
                    special_stage=special_stage_option(sys.argv))
        print("Press L in a level for the level select (python main.py --level-select opens it at the start).")
        game.start_audio()
        if "--crash-test" in sys.argv:              # (see what a crash looks like on this computer)
            raise RuntimeError("this is only a test of the crash report - nothing is wrong with the game")
        if "--hang-test" in sys.argv:               # (the same for an endless loop: the report comes after crashlog.HANG_SECONDS seconds)
            crashlog.watch()
            while True:
                pass
        game.run()
    except Exception:
        crashlog.crashed(*sys.exc_info(), cleanup=pygame.quit)
        sys.exit(1)


if __name__ == "__main__":
    multiprocessing.freeze_support()                # (needed when the game is packed into an .exe; harmless otherwise)
    main()
    sys.exit(0)
