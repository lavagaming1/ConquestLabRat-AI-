"""The World: everything that exists while a level is running, and the code that runs one frame of it.

If you want to understand how the whole game fits together, read `World.step()` - it is the Python version of
`Level_MainLoop` (s2.asm ~5341).  One call = one 1/60 second tick, always.  Nothing in here draws anything or looks
at the keyboard: main.py feeds `world.pad` and calls `step()`, game/render.py draws what the world contains.  That
split is what lets the tests run the whole game without a window.

    world = World(level, assets)
    world.pad.set(buttons)          # what the player is holding this tick
    world.step()

Things the world owns
    sonic        the player (slot 0 of the object table)
    objects      the object manager: every other object, loaded / unloaded around Sonic
    rings        the rings lying in the level + the ring counter
    camera       follows Sonic
    background   the parallax sky (one of the stage's scroll codes: engine/background.py; `set_background` changes it)
    collision    the floor / wall probes
    pad          the controller
    lives, score, time ...    the HUD values
"""
import copy

import config
from engine import m68k, zones
from engine.background import ScrollCodes
from engine.collision import Collision
from game.camera import Camera
from game.input import Pad, START
from game.objects.dust import Dust
from game.objects.shield import InstaShield
from game.objmanager import FIXED_DUST, FIXED_SHIELD, ObjectManager
from game.rings import Rings
from game.sonic import Sonic
from game.sound import Sound

START_LIVES = 3
EXTRA_LIFE_EVERY = 50000        # Next_Extra_life_score: a life every 50000 points
MAX_SCORE = 9999990


class DebugState:
    """Switches the debug tools can flip (the tools themselves are in game/debug.py)."""

    def __init__(self):
        self.god_mode = False       # hurt and death do nothing
        self.fly = False            # Sonic ignores the level and moves with the d-pad


class World:
    def __init__(self, level, assets):
        self.level = level
        self.assets = assets
        self.collision = Collision(level)
        self.debug = DebugState()
        self.pad = Pad()
        self.sound = Sound()            # what the game tells the sound driver (game/sound.py); main.py sends it to the audio player
        self.sfx_log = []               # (frame, name) of the last sounds the game asked for (the debug screen shows them)
        self.sfx_slots = {}             # SndDriverSndA5 & co: a few objects point a sound id at another sound
        self.indoor_section = level.section     # CurrentIndoorSection: 0 = the act as it is, 2 = the cave (levels.py: sections=)
        self.pending_level = None       # the Level that starts at the next reload (a door asked for another section, see enter_section)
        self.boss_id = 0                # Current_Boss_ID: no object of this port sets it (the Sonic 4 boss never does)
        self.rng_seed = 0               # RNG_seed: the worm boss's explosions use RandomNumber (the seed starts at 0 and is kept over a death)
        self.notice_text, self.notice_time = "", 0      # a short message in the middle of the picture: world.say()
        self.special_stage_request = False              # the cave door (subtype $FE) asked for the special stage: main.py starts that game mode (enter_section)
        # these survive a death
        self.lives = START_LIVES
        self.score = 0
        self.next_extra_life = EXTRA_LIFE_EVERY
        self.game_over = False
        self._setup(restart=False)

    # ------------------------------------------------------------------------------------------
    # (re)starting the level
    # ------------------------------------------------------------------------------------------
    def _setup(self, restart):
        """Everything the level start resets: time, rings, objects, Sonic, camera - and the music (game/sound.py)."""
        lv = self.level
        lv.reload_objects()
        self.frame = 0                  # Level_frame_counter / Timer_frames
        self.anim_ticks = 0             # how often Dynamic_Normal (the animated sand tiles) has run since the level started
        self.notice_text, self.notice_time = "", 0
        self.night = False              # the Sonic 4 boss event has loaded PaletteNightBoss.bin (everything is drawn in its colours)
        self.darken = 0                 # RoutineGradualShade steps the screen has had so far, while the event darkens it
        self.palette_patches = {}       # colour number (line * 16 + n) -> (r, g, b): single colours a boss writes over the level's palette
                                        # (the worm boss of act 2: PalLoad_Line1, and the white flash of Boss_HandleHits); the renderer applies them
        self.hud_shift = 0              # pixels the HUD has slid to the left (the worm boss moves it out of the way: BossObjectMoveHud)
        self.control_locked = False
        self.level_inactive = False     # Level_Inactive_flag: set when it is time to reload the level
        self.chain_bonus = 0            # Chain_Bonus_counter: enemies destroyed in one jump
        self.time_frames = 0            # the level timer, in 1/60 s
        self.timer_running = True
        self.camera = Camera(config.SCREEN_W, config.SCREEN_H, lv.level_size, lv.y_wrap)
        # the scroll codes of this stage (levels.py: backgrounds=[...], background_start, background_regions): number 0, 1, 2 ...  One runs at a
        # time; set_background() or a region of the stage changes it
        self.scroll_codes = ScrollCodes.from_spec(lv.spec)
        self.background_index = self.scroll_codes.start
        self.background = self.scroll_codes.make(self.background_index)
        self.region_row = None                      # which row of background_regions the camera was in last frame (None = in none)
        self.rings = Rings(self)
        self.objects = ObjectManager(self)
        sx, sy = lv.start
        sheet, anims = self.assets.sonic()
        self.sonic = Sonic(self, sx, sy, sheet, anims)
        self.objects.add_sonic(self.sonic)
        self.sonic.dust = Dust(self, self.sonic)        # move.l #Obj08,(Sonic_Dust).w
        self.objects.add_fixed(self.sonic.dust, FIXED_DUST)
        self.sonic.shield_obj = InstaShield(self, self.sonic)       # move.l #Obj_Insta_Shield,(Sonic_Shield).w (a shield replaces it)
        self.objects.add_fixed(self.sonic.shield_obj, FIXED_SHIELD)
        self.camera.place(sx, sy)                   # (the camera is placed from the start position ...)
        if lv.tunnel_start is not None:             # ... and only THEN does LevelTunnelModePlayers put the tunnel Sonic somewhere else
            self.sonic.enter_tunnel(*lv.tunnel_start)
        self.background.reset(self.camera.y)
        self._follow_scroll_regions()               # (a stage that starts inside one of its regions starts with that region's code)
        self.sound.level_start(self.level_song, restart, bool(self.indoor_section))

    def reload(self):
        """The level restarts after Sonic died - or a door asked for another section (Level_Inactive_flag).  What the player has (lives, score
        and the extra life that is next) is kept; everything of the level is made again, from the level that `pending_level` holds if a
        door asked for one: the walls, the objects, the rings, the camera, the music."""
        if self.game_over:
            self.lives = START_LIVES
            self.score = 0
            self.next_extra_life = EXTRA_LIFE_EVERY
            self.game_over = False
        if self.pending_level is not None:
            self.level, self.pending_level = self.pending_level, None
            self.collision = Collision(self.level)
            self.indoor_section = self.level.section        # (CurrentIndoorSection)
        self._setup(restart=True)

    # ------------------------------------------------------------------------------------------
    # one frame
    # ------------------------------------------------------------------------------------------
    def step(self):
        """Level_MainLoop: ONE tick of the game."""
        if self.game_over and self.pad.pressed & START:
            self.level_inactive = True              # (the original goes back to the title screen)
        if self.level_inactive:
            return self.reload()
        self.sound.tick()                           # (commands that were told to wait: the song after a restart)
        self.frame = (self.frame + 1) & 0xFFFF
        self.anim_ticks += 1                        # (the asm's Anim_Counters only ever count 0-3: this one never wraps)
        if self.notice_time:
            self.notice_time -= 1
        self._tick_timer()
        self.objects.load_nearby()                  # SpriteLayoutprocess: create objects near Sonic
        self.objects.update()                       # Process_Sprites: run every object (Sonic first)
        if self.level_inactive:
            return self.reload()                    # `tst.w Level_Inactive_flag / bne.w Level`
        self.camera.update(self.sonic)              # DeformBgLayer
        self._follow_scroll_regions()
        self.background.update(self.camera.y_diff)  # (SwScrl_AVZ is called from DeformBgLayer)
        self.rings.update()                         # RingsManager + ChangeRingFrame

    # ------------------------------------------------------------------------------------------
    # the scroll codes of the stage (the table `backgrounds` in levels.py)
    # ------------------------------------------------------------------------------------------
    @property
    def zone(self):
        """Current_Zone: the number of this level's zone in levels.ZONES (Arid Valley is 0)."""
        return self.level.zone

    @property
    def act(self):
        """Current_Act: 1, 2 ... (the asm counts from 0)."""
        return self.level.act

    @property
    def zone_and_act(self):
        """(Current_zone).w: the zone in the high byte, the act (counted from 0, like the asm) in the low byte.  $0201 = zone 2, act 2.
        The level select writes the same word (main.py `Game.current_zone`); engine/zones.py zone_word() builds it."""
        return zones.zone_word(self.level.zone, self.level.act)

    def set_background(self, which):
        """Change the scroll code of the background NOW.  `which` is a number of the stage's table (levels.py: backgrounds=[...]) or one of
        its names.  Returns the number.  The new code takes over from the one that ran (its `inherit` method: the AVZ codes carry on where
        the old one was, another kind of background starts like a new level); nothing happens when it is the code that is running already."""
        number = self.scroll_codes.number(which)
        if number != self.background_index:
            old = self.background
            new = self.scroll_codes.make(number)
            inherit = getattr(new, "inherit", None)
            if inherit is not None:
                inherit(old, self.camera.y)
            else:
                new.reset(self.camera.y)
            self.background, self.background_index = new, number
        return number

    def next_background(self, step=1):
        """The next code of the table (step = -1: the one before; it goes round).  The debug mode's B key."""
        return self.set_background((self.background_index + step) % len(self.scroll_codes))

    def _follow_scroll_regions(self):
        """levels.py: background_regions=[(x_from, x_to, code), ...] - the camera ENTERS a row: that code starts.  Only the moment of entering
        counts (the row the camera is in is remembered), so a code chosen by hand inside a row is not taken away again one frame later."""
        row = self.scroll_codes.region_row_at(self.camera.x)
        if row != self.region_row:
            self.region_row = row
            if row is not None:
                self.set_background(self.scroll_codes.regions[row][2])

    def _tick_timer(self):
        if not self.timer_running or self.sonic.dead:
            return
        if self.time_frames >= (9 * 60 + 59) * 60 + 59:     # 9:59:59 - the asm's `cmpi.l #$93B3B` -> TimeOver
            self.timer_running = False
            self.sonic.kill()
            return
        self.time_frames += 1

    @property
    def time_text(self):
        """The HUD time, "m:ss"  (the asm shows minutes and seconds only)."""
        seconds = self.time_frames // 60
        return "%d:%02d" % (seconds // 60, seconds % 60)

    # ------------------------------------------------------------------------------------------
    # things objects ask the world for
    # ------------------------------------------------------------------------------------------
    @property
    def player_max_y(self):
        """The bottom boundary: below this Sonic is dead (PlayerMaxYBounds).  The cave sets it by itself ($818, levels.py: player_max_y);
        every other level: the lowest the camera may go + $E0."""
        fixed = self.level.player_max_y
        return fixed if fixed is not None else self.camera.max_y + 0xE0

    def add_score(self, points):
        """AddPoints: `points` are in the asm's units - the score is shown multiplied by ten."""
        self.score = min(self.score + points * 10, MAX_SCORE)
        if self.score >= self.next_extra_life:
            self.next_extra_life += EXTRA_LIFE_EVERY
            self.lives += 1

    def is_on_screen(self, obj):
        """Would the object be on the picture?  (The asm keeps a flag for this, set by the sprite builder.)"""
        cam = self.camera
        x, y = obj.x - cam.x, obj.y - cam.y
        if self.level.y_wrap != 0xFFFF:             # a level that loops: the sprite builder's `(y - Camera_Y + height) and Screen_Y_wrap_value`
            y = ((obj.y - cam.y + obj.height) & self.level.y_wrap) - obj.height
        return -obj.width <= x < cam.screen_w + obj.width and -obj.height <= y < cam.screen_h + obj.height

    @property
    def level_song(self):
        """The song PlayGameMusic plays for this level (levels.py: `music`)."""
        return self.level.spec.get("music", "MusicAVZ")

    def play_sfx(self, name):
        """The game plays a sound: `name` is looked up in audio/ids.py (which sound id, on which queue - or silent)."""
        self._log_sfx(name)
        self.sound.play_name(name)

    def _log_sfx(self, name):
        self.sfx_log.append((self.frame, name))
        del self.sfx_log[:-16]

    def set_sfx_slot(self, slot, name):
        """`move.l #sfx_X,SndDriverSndA5.w`: from now on the sound id `slot` (0xA5 ... or a music id like 0x85) plays `name`."""
        self.sfx_slots[slot] = name
        self.sound.set_slot(slot, name)

    def play_sfx_slot(self, slot):
        """Play a sound id that objects can re-point.  A music id ($81-$98) is played with PlaySound (queue 0), a sound
        effect id with PlaySfxSpecial (queue 1) - which is what the asm does at every place that uses these slots."""
        self._log_sfx(self.sfx_slots.get(slot, "slot_%02X" % slot))
        if slot < 0xA0:
            self.sound.play(slot)
        else:
            self.sound.play_special(slot)

    def play_music_level(self):
        """PlayGameMusic: the level's song starts again (after invincibility or the speed shoes ran out)."""
        self._log_sfx("music:level")
        self.sound.game_music(self.level_song, indoor=bool(self.indoor_section))

    def play_music_invincible(self):
        self._log_sfx("music:invincible")
        self.sound.invincibility_music()

    def play_music_speed_shoes(self):
        self._log_sfx("music:speed_shoes")
        self.sound.speed_shoes_music()

    def darken_step(self):
        """RoutineGradualShade, the darken half: every colour of the palette loses one step of brightness.  (The renderer does
        the arithmetic; see game/render.py.)"""
        self.darken += 1

    def load_night_palette(self):
        """LoadPalletequick with PalleteAVZCaveBoss: the whole palette is replaced by PaletteNightBoss.bin.  The darkening that
        came before it is gone with the old colours."""
        self.night = True
        self.darken = 0

    def say(self, text, frames=240):
        """Show a short message in the middle of the picture for a few seconds (lines are separated by "\\n").

        The original has nothing like it: it is how the PC version tells you that something is not there (yet)."""
        self.notice_text, self.notice_time = text, frames

    def enter_section(self, target):
        """The cave door asks for another part of the game (what ObjChangeLevelSegmenter does when its animation is over).

            target   a number: the section of this act to load (CurrentIndoorSection; the door of Arid Valley asks for 2, the cave)
                     "end":     the demo is over (subtype $FF: Game_Mode = NOCHAOS)
                     "special": the special stage (subtype $FE)

        Returns True when the new part is starting (the level is rebuilt at the end of this very frame, like after a death: the
        door's object is gone with the old level) - and False when there is no such part: the act has no section with that number
        (a test zone with a door), or the demo ends here, or the special stage starts.  Then the door gives Sonic back.  The special stage is a game
        mode of its own (game/special/), not a part of this level: `special_stage_request` tells main.py to open it, and the level is kept and
        comes back when the stage is over."""
        if target == "end":
            self.say("END OF THE DEMO\n(the PC version just carries on)")
            return False
        if target == "special":
            self.special_stage_request = True       # `Game_Mode = SpecialStage`: main.py (Game.tick_level) opens the special stage after this frame, and the
            return False                            # level waits, frozen, where it is.  The door gives Sonic back - he is where he went in when the stage is over
        new = self.level.for_section(target) if isinstance(target, int) else None
        if new is None:
            self.say("THERE IS NO SECTION %s\nIN THIS LEVEL" % (target,))
            return False
        self.pending_level = new                    # move.b #n,CurrentIndoorSection / move.w #1,Level_Inactive_flag
        self.level_inactive = True
        return True

    def random_number(self):
        """RandomNumber: a 32 bit number (the asm's d0); the seed moves on."""
        d0, self.rng_seed = m68k.random_number(self.rng_seed)
        return d0

    def spawn(self, obj_id, x, y, subtype=0, flags=0):
        """Create an object that is not in Objects.bin (the debug placement tool uses this)."""
        from game.objects import create_object
        return create_object(self, obj_id, x, y, subtype, flags)

    # ------------------------------------------------------------------------------------------
    # snapshots (debug: rewind / quick save).  The big read-only data (tiles, art ...) is shared, never copied.
    # ------------------------------------------------------------------------------------------
    def clone(self):
        """A full independent copy of the running game."""
        return copy.deepcopy(self)
