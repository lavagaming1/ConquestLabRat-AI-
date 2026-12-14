"""The debug mode.  Press F1 in the game.   (This replaces the original "A + Start" placement mode.)

It is a small set of tools that all work while the game is running - you never have to leave the level:

  LOOK        F2 chunk grid     F3 collision shapes (the path Sonic is on)    F4 object boxes + names
              F5 touch boxes    F6 sensors (every floor / wall probe of the last frame)    F7 camera box
              1-8 hide / show: background, foreground, objects, rings, HUD, BGB layer, FGF layer, silhouettes (the white figure of things behind a layer)
              B   the next scroll code of the stage's table (Shift+B the one before): levels.py  backgrounds=[...]
  TIME        P pause           . one frame forward      , one frame BACK (rewinds, up to 10 seconds)
              - and =  slow motion (1/2, 1/4, 1/8 ...) or back to normal speed
  SONIC       G god mode        F free-fly (arrows, no collision)      R +50 rings
              H hurt            K kill                                 Home restart the level
  TOOLS       Tab cycles the mouse tool:
                SELECT    click an object to inspect it (all its variables show on the right), drag it to move it,
                          Delete removes it, C copies it, arrows nudge it while paused (Shift = 8 pixels)
                PLACE     mouse wheel or Q / E picks an object type, [ and ] change its subtype (Shift = 16),
                          X / Y flip it, click puts it in the level
                TELEPORT  click to put Sonic there
  FILE        Ctrl+S saves the object list as  Objects.edited.bin  - in the format of your object editor (ObjEditorFinal.py): 8 bytes per
              object, sorted by x, ended by an x = $FFFF entry (the same file format as data/avz/Objects.bin), so you can open it there.
              The name follows the level's own file: the cave of Arid Valley (Objects1.1.bin) saves Objects1.1.edited.bin
  SOUND       F8 sound test (the game stops while it is open):  Up / Down choose, Left / Right change the list
              (songs by name / song ids / sound effects / MP3 files), Enter plays it, Space = stop all sound,
              F = fade out, PageUp / PageDown jump by 10;  * = a sound the game re-points while it plays
              U = the underwater flag (everything muffled).  In the MP3 list 1-4 plays the chosen file on that channel
              (music 1-3, sound effects 1-4) - the three music channels share one clock
  HELP        F12 shows this list in the game
"""
import os
from collections import deque

import pygame

import config
from engine import pixelfont
from engine.level import OBJECT_MAX_Y, ObjectEntry, write_objects
from engine.wide import block_number
from game.objects import REGISTRY, create_from_entry
from levels_info import OBJECT_NAMES, object_name

S = config.SCALE
W, H = config.SCREEN_W, config.SCREEN_H

TOOLS = ("SELECT", "PLACE", "TELEPORT")
SLOW_STEPS = (1, 2, 4, 8, 16)
HISTORY_FRAMES = 600                 # 10 seconds of rewind

CYAN, YELLOW, WHITE, RED, GREEN, MAGENTA, ORANGE, GREY = (
    (80, 255, 255), (255, 238, 0), (255, 255, 255), (255, 70, 60), (90, 255, 110), (255, 80, 255), (255, 150, 40),
    (150, 150, 150))

HELP = __doc__.split("\n", 2)[2].rstrip().split("\n")


# what the object inspector lists first (everything else follows in alphabetical order)
INSPECTOR_FIRST = ("code", "x_l", "y_l", "x_vel", "y_vel", "status", "render_flags", "subtype", "collision_flags",
                   "boss_hitcount", "frame", "priority", "alive", "visible")


def LAYER_KEYS(K):
    """Keys 1-8 -> the Renderer switch they flip (K is the pygame module)."""
    return {K.K_1: "show_bg", K.K_2: "show_fg", K.K_3: "show_objects", K.K_4: "show_rings", K.K_5: "show_hud",
            K.K_6: "show_bgb", K.K_7: "show_fgf", K.K_8: "show_silhouette"}


class Debug:
    def __init__(self, game):
        self.game = game
        self.on = False
        self.tool = 0
        self.paused = False
        self.slow = 0                          # index into SLOW_STEPS
        self._slow_phase = 0
        self.history = deque(maxlen=HISTORY_FRAMES)
        self.selected = None
        self.dragging = False
        self.drag_offset = (0, 0)
        self.place_types = [i for i in sorted(set(OBJECT_NAMES) | set(REGISTRY)) if not getattr(REGISTRY.get(i), "removed", False)]     # (a removed object cannot be placed)
        self.place_index = self.place_types.index(0x07) if 0x07 in self.place_types else 0
        self.place_subtype = 0
        self.place_flags = 0
        self.show_grid = self.show_collision = self.show_objects = False
        self.show_touch = self.show_sensors = self.show_camera = False
        self.show_help = False
        self.show_sound = False                # the sound test panel (F8)
        self.sound_page = 0                    # 0 = songs by name, 1 = song ids ($81-$98), 2 = sound effects ($A0-), 3 = MP3 files
        self.sound_cursor = [0, 0, 0, 0]       # the chosen entry of each page
        self.sound_names = None                # pages 0-2: one list of (what to play, text) per page, made when the panel first opens
        self.sound_files = []                  # page 3: [((kind, file name), text)], read again every time the panel opens
        self.sound_underwater = False          # the underwater flag as the panel last set it (the U key)
        self.sound_mp3_used = False            # the panel started an MP3 channel or the flag: closing it puts them back
        self.toast_text, self.toast_time = "", 0
        self.step_requests = 0                 # frames to advance while paused
        self.mask_cache = {}
        self.last_trace = []                   # the probes of the last logic step (for F6)
        self.mouse = (0, 0)

    # ------------------------------------------------------------------------------------------
    @property
    def world(self):
        return self.game.world

    def toast(self, text, frames=120):
        self.toast_text, self.toast_time = text, frames

    # ------------------------------------------------------------------------------------------
    # the game loop asks these every displayed frame
    # ------------------------------------------------------------------------------------------
    def want_step(self):
        """Should the world advance by one logic step now?"""
        if not self.on:
            return True
        if self.show_sound:
            return False
        if self.step_requests:
            self.step_requests -= 1
            return True
        if self.paused:
            return False
        self._slow_phase = (self._slow_phase + 1) % SLOW_STEPS[self.slow]
        return self._slow_phase == 0

    def before_step(self):
        """Called right before the world steps: remember the state (for rewinding) and arm the probe recorder."""
        if self.on:
            self.history.append(self.world.clone())
        self.world.collision.trace = [] if (self.on and self.show_sensors) else None

    def after_step(self):
        if self.on and self.show_sensors:
            self.last_trace = self.world.collision.trace or []
        self.world.collision.trace = None
        if self.on and self.selected is not None and not self.selected.alive:
            self.selected = None

    def rewind(self, frames=1):
        for _ in range(frames):
            if not self.history:
                self.toast("NOTHING TO REWIND")
                return
            self.game.world = self.history.pop()
        self.selected = None
        self.world.collision.trace = None
        # (sound is not rewound - the song plays on - but the underwater flag must be the one of the world we are back in:
        # without this a dive that is rewound away would leave the sound muffled)
        self.game.audio.send([("underwater", bool(self.world.sound.underwater))])

    # ------------------------------------------------------------------------------------------
    # events
    # ------------------------------------------------------------------------------------------
    def handle_event(self, e):
        """Returns True when the debug mode used the event."""
        if e.type == pygame.KEYDOWN:
            if e.key == pygame.K_F1:
                self.on = not self.on
                self.toast("DEBUG MODE ON  (F12 = HELP)" if self.on else "DEBUG MODE OFF")
                if not self.on:
                    self.history.clear()
                    self.paused = False
                    self.world.debug.fly = False
                    self.close_sound_test()
                return True
            if self.on:
                return self.key_down(e.key, pygame.key.get_mods())
        elif self.on:
            if e.type == pygame.MOUSEBUTTONDOWN and e.button == 1:
                self.mouse_down(e.pos)
                return True
            if e.type == pygame.MOUSEBUTTONUP and e.button == 1:
                self.mouse_up(e.pos)
                return True
            if e.type == pygame.MOUSEMOTION:
                self.mouse_move(e.pos)
            if e.type == pygame.MOUSEWHEEL:
                self.cycle_type(-e.y)
                return True
        return False

    def key_down(self, key, mods=0):
        K = pygame
        shift = bool(mods & K.KMOD_SHIFT)
        ctrl = bool(mods & K.KMOD_CTRL)
        w = self.world
        if self.show_sound and self.sound_key(key):
            return True
        if key == K.K_F2:
            self.show_grid = not self.show_grid
        elif key == K.K_F3:
            self.show_collision = not self.show_collision
        elif key == K.K_F4:
            self.show_objects = not self.show_objects
        elif key == K.K_F5:
            self.show_touch = not self.show_touch
        elif key == K.K_F6:
            self.show_sensors = not self.show_sensors
        elif key == K.K_F7:
            self.show_camera = not self.show_camera
        elif key == K.K_F8:
            if self.show_sound:
                self.close_sound_test()
            else:
                self.open_sound_test()
        elif key == K.K_F12:
            self.show_help = not self.show_help
        elif key in LAYER_KEYS(K):
            r = self.game.renderer
            name = LAYER_KEYS(K)[key]
            setattr(r, name, not getattr(r, name))
            self.toast("%s %s" % (name[5:].upper(), "ON" if getattr(r, name) else "OFF"))
        elif key == K.K_b:
            number = w.next_background(-1 if shift else 1)
            self.toast("SCROLL CODE %d of %d: %s" % (number, len(w.scroll_codes), w.scroll_codes.names[number]))
        elif key == K.K_TAB:
            self.tool = (self.tool + 1) % len(TOOLS)
            self.toast("TOOL: " + TOOLS[self.tool])
        elif key == K.K_p:
            self.paused = not self.paused
            self.toast("PAUSED" if self.paused else "RUNNING")
        elif key == K.K_PERIOD:
            self.paused = True
            self.step_requests += 1
        elif key == K.K_COMMA:
            self.paused = True
            self.rewind(1)
        elif key == K.K_MINUS:
            self.slow = min(self.slow + 1, len(SLOW_STEPS) - 1)
            self.toast("SPEED 1/%d" % SLOW_STEPS[self.slow])
        elif key == K.K_EQUALS:
            self.slow = max(self.slow - 1, 0)
            self.toast("SPEED 1/%d" % SLOW_STEPS[self.slow])
        elif key == K.K_g:
            w.debug.god_mode = not w.debug.god_mode
            self.toast("GOD MODE " + ("ON" if w.debug.god_mode else "OFF"))
        elif key == K.K_f:
            self.toggle_fly()
        elif key == K.K_r:
            w.rings.count = min(w.rings.count + 50, 999)
            self.toast("+50 RINGS")
        elif key == K.K_h:
            w.sonic.hurt(None)
        elif key == K.K_k:
            was = (w.debug.god_mode, w.debug.fly)
            w.debug.god_mode = w.debug.fly = False
            w.sonic.kill()
            w.debug.god_mode, w.debug.fly = was
        elif key == K.K_HOME:
            w.level_inactive = True
            self.history.clear()
            self.toast("RESTART")
        elif key == K.K_s and ctrl:
            self.save_objects()
        elif key == K.K_DELETE and self.selected is not None:
            self.delete_selected()
        elif key == K.K_c and self.selected is not None:
            self.clone_selected()
        elif key in (K.K_LEFT, K.K_RIGHT, K.K_UP, K.K_DOWN) and self.paused and self.selected is not None:
            step = 8 if shift else 1
            dx = {K.K_LEFT: -step, K.K_RIGHT: step}.get(key, 0)
            dy = {K.K_UP: -step, K.K_DOWN: step}.get(key, 0)
            self.move_selected(self.selected.x + dx, self.selected.y + dy)
        elif key == K.K_q:
            self.cycle_type(-1)
        elif key == K.K_e:
            self.cycle_type(1)
        elif key == K.K_LEFTBRACKET:
            self.place_subtype = (self.place_subtype - (16 if shift else 1)) & 0xFF
        elif key == K.K_RIGHTBRACKET:
            self.place_subtype = (self.place_subtype + (16 if shift else 1)) & 0xFF
        elif key == K.K_x:
            self.place_flags ^= 1
        elif key == K.K_y:
            self.place_flags ^= 2
        else:
            return False
        return True

    # ------------------------------------------------------------------------------------------
    # mouse
    # ------------------------------------------------------------------------------------------
    def world_pos(self, pos):
        cam = self.world.camera
        return cam.x + pos[0] // S, cam.y + pos[1] // S

    def mouse_move(self, pos):
        self.mouse = pos
        if self.dragging and self.selected is not None:
            wx, wy = self.world_pos(pos)
            self.move_selected(wx - self.drag_offset[0], wy - self.drag_offset[1])

    def mouse_down(self, pos):
        self.mouse = pos
        wx, wy = self.world_pos(pos)
        tool = TOOLS[self.tool]
        if tool == "SELECT":
            self.selected = self.pick(wx, wy)
            if self.selected is not None:
                self.dragging = True
                self.drag_offset = (wx - self.selected.x, wy - self.selected.y)
        elif tool == "PLACE":
            self.place_at(wx, wy)
        else:
            self.teleport_sonic(wx, wy)

    def mouse_up(self, pos):
        if self.dragging and self.selected is not None:
            self.sync_layout(self.selected)
        self.dragging = False

    def pick(self, wx, wy):
        """The object under a world position (the nearest one when several overlap).  Sonic is not pickable."""
        best, best_d = None, 1 << 30
        for o in self.world.objects.all():
            if o is self.world.sonic:
                continue
            hw, hh = max(o.width, 8), max(o.height, 8)
            if abs(o.x - wx) <= hw and abs(o.y - wy) <= hh:
                d = (o.x - wx) ** 2 + (o.y - wy) ** 2
                if d < best_d:
                    best, best_d = o, d
        return best

    # ------------------------------------------------------------------------------------------
    # what the tools do
    # ------------------------------------------------------------------------------------------
    def move_selected(self, x, y):
        o = self.selected
        o.x, o.y = x, y
        o.x_l &= ~0xFFFF          # whole pixels
        o.y_l &= ~0xFFFF

    def sync_layout(self, o):
        """Write an object's position back into its Objects.bin entry (what unloading does in the asm)."""
        if o.layout is not None:
            o.layout.x, o.layout.y = o.x, o.y
            o.layout.render_flags = o.render_flags

    def delete_selected(self):
        o = self.selected
        if o.layout is not None:
            self.world.objects.remove_entry(o.layout)
        o.delete()
        self.selected = None
        self.toast("DELETED")

    def clone_selected(self):
        o = self.selected
        wx, wy = self.world_pos(self.mouse)
        self._new_object(o.obj_id, wx, wy, o.subtype, o.render_flags)

    def place_at(self, wx, wy):
        oid = self.place_types[self.place_index]
        self._new_object(oid, wx, wy, self.place_subtype, self.place_flags)

    def _new_object(self, oid, x, y, subtype, render_flags):
        w = self.world
        entry = ObjectEntry(x, y & OBJECT_MAX_Y, oid, subtype, 0, render_flags)
        w.objects.add_entry(entry)
        obj = create_from_entry(w, entry)
        self.selected = obj
        self.toast("PLACED %02X:%02X %s" % (oid, subtype, object_name(oid)))

    def cycle_type(self, step):
        self.place_index = (self.place_index + step) % len(self.place_types)

    def teleport_sonic(self, wx, wy):
        w = self.world
        s = w.sonic
        s.x, s.y = wx, wy
        s.x_l &= ~0xFFFF
        s.y_l &= ~0xFFFF
        s.x_vel = s.y_vel = s.inertia = 0
        s.status |= 2                      # in the air: he falls until he finds ground
        s.angle = 0
        s.reset_position_history()
        w.camera.place(wx, wy)
        w.background.reset(w.camera.y)

    # ------------------------------------------------------------------------------------------
    # sound test (F8): plays any song or sound effect through the real sound driver
    # ------------------------------------------------------------------------------------------
    def open_sound_test(self):
        if self.sound_names is None:
            from audio import ids
            from audio.data import open_library
            folder = getattr(config, "AUDIO_ASM_FOLDER", "SoundDriver")
            lib = open_library(getattr(config, "AUDIO_SOURCE", "asm"),                  # (the names of the asm files, the same list the
                               exported=os.path.join(self.game.root, "assets", "audio"),  # sound process plays from; only the names are
                               asm=folder if os.path.isabs(folder) else os.path.join(self.game.root, folder),   # needed here, so nothing is assembled)
                               assemble=False)
            mark = lambda sound_id: " *" if sound_id in ids.GAME_SLOTS else ""
            # page 0: every song by its name - the hack's own songs first (some of them have no sound id: the game puts
            # them into slot $81 or $82 before it plays them, and so does this list)
            own = sorted(n for n in lib.music if n.startswith("MusicAVZ"))
            slotted = [n for n in lib.music_slots if n not in own]
            rest = sorted(n for n in lib.music if n not in own and n not in slotted)
            by_name = [(n, lib.music_title(n)) for n in own + slotted + rest]
            label = lambda sound_id, text: ("%02X %s" % (sound_id, text))[:31] + mark(sound_id)     # (the * must survive the cut)
            by_id = [(0x81 + i, label(0x81 + i, lib.music_title(n))) for i, n in enumerate(lib.music_slots)]
            effects = [(0xA0 + i, label(0xA0 + i, ids.describe(0xA0 + i))) for i in range(len(lib.sound_slots))]
            self.sound_names = (by_name, by_id, effects)
        self.sound_files = self.list_mp3_files()               # (read every time: a file you added a minute ago is in the list)
        self.sound_cursor[3] = max(0, min(self.sound_cursor[3], len(self.sound_files) - 1))
        self.sound_underwater = bool(self.world.sound.underwater)
        self.show_sound = True

    def mp3_folders(self):
        """Where the MP3 channels look for files: assets_custom/mp3 (yours) first, then assets/mp3 - what main.py tells the audio process."""
        from audio.clips import default_folders
        return default_folders(self.game.root)

    def list_mp3_files(self):
        """Page 4 of the sound test: the files of assets_custom/mp3 and assets/mp3 - the music first, then the sound effects.
        [((kind, name), text)]: the name is what the game would give play_mp3_music() / play_mp3_sfx()."""
        try:
            from audio.clips import list_files
            folders = self.mp3_folders()
        except ImportError:                                    # (numpy is missing: there is no sound at all)
            return []
        # (the pixel font shows capitals only, and a lower case x is its "times" sign - so the text is capitals; `what` keeps the real name)
        return [((kind, name), ("%s/%s" % (kind, name)).upper()[:36]) for kind in ("music", "sfx") for name, _, _ in list_files(kind, folders)]

    def sound_entries(self, page):
        return self.sound_files if page == 3 else self.sound_names[page]

    def mp3_stop_ops(self):
        """Stops what the panel started on the MP3 channels (nothing, when it did not start anything)."""
        return [("sfx_stop", None), ("music_stop", None)] if self.sound_mp3_used else []

    def play_mp3_file(self, what, channel):
        """Enter / 1-4 on page 4.  `channel` None: music on channel 1, a sound effect on the first free channel."""
        kind, name = what
        if kind == "music" and channel is not None and channel > 3:
            self.toast("MUSIC HAS CHANNELS 1-3")
            return
        self.sound_mp3_used = True
        if kind == "music":
            self.game.audio.send([("music", channel or 1, name, 1.0)])
        else:
            self.game.audio.send([("sfx", name, channel, 1.0, False)])

    def close_sound_test(self):
        if self.show_sound:
            self.show_sound = False
            ops = [("play", 0xE4)]                             # stop all sound ...
            if self.sound_mp3_used:                            # ... the MP3 channels the panel started, and the flag back as the game has it
                ops += self.mp3_stop_ops() + [("underwater", bool(self.world.sound.underwater))]
                self.sound_mp3_used = False
            self.game.audio.send(ops)
            self.world.play_music_level()                      # ... and the level's song starts again

    def sound_key(self, key):
        """Keys of the sound test panel.  Returns True when it used the key."""
        K = pygame
        entries = self.sound_entries(self.sound_page)
        cursor = self.sound_cursor[self.sound_page]
        channel_keys = {K.K_1: 1, K.K_2: 2, K.K_3: 3, K.K_4: 4}
        if key == K.K_UP:
            cursor -= 1
        elif key == K.K_DOWN:
            cursor += 1
        elif key == K.K_PAGEUP:
            cursor -= 10
        elif key == K.K_PAGEDOWN:
            cursor += 10
        elif key in (K.K_LEFT, K.K_RIGHT):
            self.sound_page = max(0, min(3, self.sound_page + (1 if key == K.K_RIGHT else -1)))
            return True
        elif key in (K.K_RETURN, K.K_KP_ENTER):
            if not entries:
                return True
            what = entries[cursor][0]
            if self.sound_page == 0:        # a song by name: slot $81 is pointed at it, as the game does for the level's song
                self.game.audio.send([("mslot", 0x81, what), ("play", 0x81)])
            elif self.sound_page == 1:
                self.game.audio.send([("play", what)])
            elif self.sound_page == 2:
                self.game.audio.send([("special", what)])
            else:
                self.play_mp3_file(what, None)
            return True
        elif key in channel_keys and self.sound_page == 3:
            if entries:
                self.play_mp3_file(entries[cursor][0], channel_keys[key])
            return True
        elif key == K.K_SPACE:
            self.game.audio.send([("play", 0xE4)] + self.mp3_stop_ops())
            return True
        elif key == K.K_f:
            self.game.audio.send([("play", 0xE0)])
            return True
        elif key == K.K_u:                  # the underwater flag, on every page
            self.sound_underwater = not self.sound_underwater
            self.sound_mp3_used = True
            self.game.audio.send([("underwater", self.sound_underwater)])
            return True
        else:
            return key not in (K.K_F8, K.K_F1, K.K_F12)           # (the other keys do nothing while the panel is open)
        self.sound_cursor[self.sound_page] = max(0, min(len(entries) - 1, cursor))
        return True

    def toggle_fly(self):
        w = self.world
        w.debug.fly = not w.debug.fly
        if not w.debug.fly:
            s = w.sonic
            s.status |= 2
            s.x_vel = s.y_vel = s.inertia = 0
            s.angle = 0
        self.toast("FLY " + ("ON" if w.debug.fly else "OFF"))

    @staticmethod
    def edited_name(objects_file):
        """The name Ctrl+S saves an object list under: the name of the level's own object file with ".edited" before the extension -
        "avz/Objects.bin" -> "Objects.edited.bin", the cave's "avz/Objects1.1.bin" -> "Objects1.1.edited.bin".  (The cave shares the folder of
        act 1: both could not be saved as Objects.edited.bin without one overwriting the other.)"""
        stem, ext = os.path.splitext(os.path.basename(objects_file))
        return stem + ".edited" + ext

    def save_objects(self):
        objects_file = self.world.level.spec["objects"]
        folder = os.path.dirname(objects_file)                            # the folder of this level's files in data/ ("avz")
        path = os.path.join(self.game.root, "data", folder, self.edited_name(objects_file))
        with open(path, "wb") as fh:
            fh.write(write_objects(self.world.level.objects))
        self.toast("SAVED " + os.path.relpath(path, self.game.root), 240)

    # ------------------------------------------------------------------------------------------
    # drawing: everything is drawn on the window (3x the game picture) so the text stays sharp
    # ------------------------------------------------------------------------------------------
    def to_screen(self, x, y):
        cam = self.world.camera
        return (x - cam.x) * S, (y - cam.y) * S

    def draw(self, screen):
        if self.toast_time > 0:
            self.toast_time -= 1
        if not self.on:
            if self.toast_time:
                self._text(screen, self.toast_text, 8, 8, YELLOW)
            return
        if self.show_grid:
            self.draw_grid(screen)
        if self.show_collision:
            self.draw_collision(screen)
        if self.show_objects:
            self.draw_objects(screen)
        if self.show_touch:
            self.draw_touch(screen)
        if self.show_sensors:
            self.draw_sensors(screen)
        if self.show_camera:
            self.draw_camera(screen)
        self.draw_selection(screen)
        self.draw_panels(screen)

    def _text(self, screen, text, x, y, colour=WHITE, scale=2):
        pixelfont.draw_text(screen, text, x, y, colour, scale)

    def _rect(self, screen, colour, x0, y0, x1, y1, width=1):
        pygame.draw.rect(screen, colour, (int(x0), int(y0), max(int(x1 - x0), 1), max(int(y1 - y0), 1)), width)

    # ---- overlays -------------------------------------------------------------------------------
    def draw_grid(self, screen):
        cam = self.world.camera
        lv = self.world.level
        for cx in range(cam.x >> 7, ((cam.x + W - 1) >> 7) + 1):
            x = (cx * 128 - cam.x) * S
            pygame.draw.line(screen, MAGENTA, (x, 0), (x, H * S))
        for cy in range(cam.y >> 7, ((cam.y + H - 1) >> 7) + 1):
            y = (cy * 128 - cam.y) * S
            pygame.draw.line(screen, MAGENTA, (0, y), (W * S, y))
            for cx in range(cam.x >> 7, ((cam.x + W - 1) >> 7) + 1):
                self._text(screen, "%03X" % lv.chunk_at(cx * 128, cy * 128), (cx * 128 - cam.x) * S + 4, y + 4, MAGENTA, 1)

    def _mask(self, shape, xflip, yflip, solid, path_colour):
        key = (shape, xflip, yflip, solid, path_colour)
        mask = self.mask_cache.get(key)
        if mask is None:
            lv = self.world.level
            mask = pygame.Surface((16 * S, 16 * S), pygame.SRCALPHA)
            colour = {1: (255, 230, 60), 2: (255, 140, 40), 3: (255, 50, 50)}.get(solid, (255, 255, 255))
            if path_colour:
                colour = {1: (80, 220, 255), 2: (80, 140, 255), 3: (170, 90, 255)}.get(solid, (255, 255, 255))
            colour = colour + (150,)
            heights = lv.col_heights[shape * 16: shape * 16 + 16]
            for col in range(16):
                h = heights[col]
                h = h - 256 if h > 127 else h
                if h > 0:
                    pygame.draw.rect(mask, colour, (col * S, (16 - min(h, 16)) * S, S, min(h, 16) * S))
                elif h < 0:
                    pygame.draw.rect(mask, colour, (col * S, 0, S, min(-h, 16) * S))
            if xflip or yflip:
                mask = pygame.transform.flip(mask, bool(xflip), bool(yflip))
            self.mask_cache[key] = mask
        return mask

    def draw_collision(self, screen):
        w = self.world
        cam, lv = w.camera, w.level
        path2 = w.sonic.top_solid_bit != 0x0C
        blits = []
        for by in range(cam.y >> 4, ((cam.y + H - 1) >> 4) + 1):
            for bx in range(cam.x >> 4, ((cam.x + W - 1) >> 4) + 1):
                word = lv.block_word_at(bx * 16, by * 16)
                block = block_number(word)
                solid = (word >> (14 if path2 else 12)) & 3
                i = block * 2 + (1 if path2 else 0)
                shape = lv.col_index[i] if i < len(lv.col_index) else 0
                if shape and solid:
                    blits.append((self._mask(shape, word & 0x400, word & 0x800, solid, path2),
                                  ((bx * 16 - cam.x) * S, (by * 16 - cam.y) * S)))
        screen.blits(blits, False)

    def draw_objects(self, screen):
        w = self.world
        cam = w.camera
        for e in w.level.objects:                          # entries that are not alive: dim
            if e.loaded:
                continue
            sx, sy = self.to_screen(e.x, e.y)
            if -50 < sx < W * S + 50 and -50 < sy < H * S + 50:
                self._rect(screen, GREY, sx - 8 * S, sy - 8 * S, sx + 8 * S, sy + 8 * S)
                self._text(screen, "%02X:%02X" % (e.id, e.subtype), sx - 8 * S, sy - 8 * S - 14, GREY, 1)
        for o in w.objects.all():
            sx, sy = self.to_screen(o.x, o.y)
            hw, hh = max(o.width, 4) * S, max(o.height, 4) * S
            colour = CYAN if o is not self.selected else YELLOW
            self._rect(screen, colour, sx - hw, sy - hh, sx + hw, sy + hh)
            pygame.draw.line(screen, colour, (sx - 6, sy), (sx + 6, sy))
            pygame.draw.line(screen, colour, (sx, sy - 6), (sx, sy + 6))
            if o is not w.sonic:
                self._text(screen, "%s %02X:%02X S%d" % (o.name, max(o.obj_id, 0), o.subtype, o.slot),
                           sx - hw, sy - hh - 14, colour, 1)

    def draw_touch(self, screen):
        w = self.world
        colours = {0x00: RED, 0x40: YELLOW, 0x80: MAGENTA, 0xC0: ORANGE}
        for o in w.objects.all():
            if o is w.sonic:
                continue
            box = o.hitbox()
            if box:
                x0, y0 = self.to_screen(box[0], box[1])
                x1, y1 = self.to_screen(box[2], box[3])
                self._rect(screen, colours[o.collision_flags & 0xC0], x0, y0, x1, y1, 2)
        s = w.sonic
        box = s.hitbox()
        x0, y0 = self.to_screen(box[0], box[1])
        x1, y1 = self.to_screen(box[2], box[3])
        self._rect(screen, GREEN, x0, y0, x1, y1, 2)                     # his touch box
        x0, y0 = self.to_screen(s.x - s.x_radius, s.y - s.y_radius)
        x1, y1 = self.to_screen(s.x + s.x_radius + 1, s.y + s.y_radius + 1)
        self._rect(screen, WHITE, x0, y0, x1, y1)                        # his solid body (radii)
        # the rings' boxes
        cam = w.camera
        for x, y, _frame in w.rings.visible(cam.x, cam.y, W, H):
            x0, y0 = self.to_screen(x - 6, y - 6)
            x1, y1 = self.to_screen(x + 6, y + 6)
            self._rect(screen, YELLOW, x0, y0, x1, y1)

    def draw_sensors(self, screen):
        for kind, x, y, dist in self.last_trace:
            sx, sy = self.to_screen(x, y)
            sx, sy = sx + S // 2, sy + S // 2
            colour = GREEN if dist >= 0 else RED
            if kind == "floor":
                pygame.draw.line(screen, colour, (sx, sy), (sx, sy + dist * S), 2)
            else:
                pygame.draw.line(screen, colour, (sx, sy), (sx + dist * S, sy), 2)
            pygame.draw.rect(screen, WHITE, (sx - 2, sy - 2, 5, 5))

    def draw_camera(self, screen):
        w = self.world
        cam = w.camera
        x0 = (W // 2 - 16) * S
        self._rect(screen, GREEN, x0, 0, x0 + 16 * S, H * S)                      # the horizontal dead zone
        y = cam.bias * S
        pygame.draw.line(screen, YELLOW, (0, y), (W * S, y))                      # where he is kept on the ground
        pygame.draw.line(screen, ORANGE, (0, y - 0x20 * S), (W * S, y - 0x20 * S))   # the air window
        pygame.draw.line(screen, ORANGE, (0, y + 0x20 * S), (W * S, y + 0x20 * S))
        self._text(screen, "CAM %04X,%04X" % (cam.x, cam.y), W * S // 2 - 40, H * S - 22, GREEN, 1)

    def draw_selection(self, screen):
        if TOOLS[self.tool] == "PLACE":
            wx, wy = self.world_pos(self.mouse)
            sx, sy = self.to_screen(wx, wy)
            self._rect(screen, GREEN, sx - 8 * S, sy - 8 * S, sx + 8 * S, sy + 8 * S)
            oid = self.place_types[self.place_index]
            self._text(screen, "%02X:%02X %s" % (oid, self.place_subtype, object_name(oid)), sx - 8 * S, sy - 8 * S - 18, GREEN)

    # ---- text panels ----------------------------------------------------------------------------
    def draw_panels(self, screen):
        if self.show_help:                                  # the key list covers everything else
            self.draw_help(screen)
            return
        if self.show_sound:
            self.draw_sound_test(screen)
            return
        w = self.world
        s = w.sonic
        wx, wy = self.world_pos(self.mouse)
        word = w.level.block_word_at(wx, wy)
        flags = []
        if self.paused:
            flags.append("PAUSED")
        if self.slow:
            flags.append("1/%d" % SLOW_STEPS[self.slow])
        if w.debug.god_mode:
            flags.append("GOD")
        if w.debug.fly:
            flags.append("FLY")
        lines = [
            ("DEBUG  TOOL %s  %s" % (TOOLS[self.tool], " ".join(flags)), YELLOW),
            ("FRAME %05d  REWIND %d" % (w.frame, len(self.history)), WHITE),
            ("SONIC %04X,%04X  V %d,%d  GV %d" % (s.x & 0xFFFF, s.y & 0xFFFF, s.x_vel, s.y_vel, s.inertia), WHITE),
            ("  ANGLE %02X STATUS %02X  %s %s" % (s.angle, s.status, s.anim, s.frame), WHITE),
            ("MOUSE %04X,%04X  CHUNK %03X BLOCK %03X" % (wx & 0xFFFF, wy & 0xFFFF, w.level.chunk_at(wx, wy), block_number(word)), CYAN),
            ("OBJECTS %d ALIVE  %d IN LEVEL" % (len(w.objects.all()), len(w.level.objects)), WHITE),
            ("RINGS %d  LIVES %d" % (w.rings.count, w.lives), WHITE),
            (("SFX " + " ".join(n for _, n in w.sfx_log[-3:]))[:34], GREY),         # the latest sounds the game asked for
        ]
        top = 140                                        # (the game's own HUD uses the top left corner)
        self._backdrop(screen, 4, top - 4, 34 * 12 + 8, len(lines) * 16 + 24)
        for i, (text, colour) in enumerate(lines):
            self._text(screen, text, 8, top + i * 16, colour)
        if self.selected is not None:
            self.draw_inspector(screen)
        self._text(screen, "F12 HELP", 8, top + len(lines) * 16, GREY, 1)
        if self.toast_time:
            self._text(screen, self.toast_text, W * S // 2 - pixelfont.text_width(self.toast_text, 2) // 2, H * S - 40, YELLOW)

    def draw_inspector(self, screen):
        o = self.selected
        rows = [("%s  %02X:%02X  SLOT %d" % (o.name, max(o.obj_id, 0), o.subtype, o.slot), YELLOW)]
        shown = 0
        mine = vars(o)
        first = [n for n in INSPECTOR_FIRST if n in mine]            # the usual suspects on top, the rest A-Z below
        for name in first + sorted(n for n in mine if n not in INSPECTOR_FIRST):
            value = mine[name]
            if name.startswith("_") or name in ("world", "sheet", "layout", "parent", "anims", "animator"):
                continue
            if isinstance(value, bool) or value is None:
                text = str(value).upper()
            elif isinstance(value, int):
                text = "%d" % value if abs(value) < 16 else "%d (%s)" % (value, ("-%X" % -value) if value < 0 else "%X" % value)
            elif isinstance(value, str):
                text = value
            elif callable(value) and hasattr(value, "__name__"):
                text = value.__name__ + "()"
            else:
                continue
            if name in ("x_l", "y_l"):
                text = "%08X" % (value & 0xFFFFFFFF)
            rows.append(("%s = %s" % (name, text), WHITE))
            shown += 1
            if shown >= 36:
                break
        x = W * S - 8 - 36 * 12
        self._backdrop(screen, x - 6, 4, 36 * 12 + 8, 28 + len(rows) * 14)
        for i, (text, colour) in enumerate(rows):
            self._text(screen, text[:36], x, 8 + (i * 14 + 6 if i else 0), colour, 2 if i == 0 else 1)

    def draw_sound_test(self, screen):
        audio = self.game.audio
        self._backdrop(screen, 16, 16, W * S - 32, H * S - 32, 225)
        self._text(screen, "SOUND TEST      (F8 closes it)", 28, 24, YELLOW)
        if audio.alive:
            st = audio.stats or {}
            now = st.get("song") or "-"
            info = "PLAYING %s   UNDERRUNS %s   BACKLOG %s   %.1f MS/FRAME" % (
                now, st.get("underruns", "?"), st.get("backlog", "?"), st.get("ms_per_frame", 0.0))
            self._text(screen, info[:70], 28, 44, GREEN, 1)
        else:
            self._text(screen, "NO SOUND: " + (audio.error.strip().splitlines()[-1][:60] if audio.error else "OFF (--no-sound, or config.py)"),
                       28, 44, RED, 1)
        titles = ("SONGS (Enter = play by name)", "SONG IDS (Enter = PlaySound)", "EFFECTS (Enter = PlaySfxSpecial)",
                  "MP3 FILES (Enter = play)")
        for page, title in enumerate(titles):
            x = 28 + page * 300
            self._text(screen, title, x, 62, CYAN if page == self.sound_page else GREY, 1)
            entries = self.sound_entries(page)
            cursor = self.sound_cursor[page]
            first = max(0, min(cursor - 10, len(entries) - 21))
            for row, (_, text) in enumerate(entries[first:first + 21]):
                chosen = first + row == cursor
                colour = YELLOW if chosen and page == self.sound_page else (WHITE if chosen else GREY)
                self._text(screen, (("> " if chosen else "  ") + text)[:36], x, 76 + row * 12, colour, 1)
            if page == 3 and not entries:
                for row, line in enumerate(("NO FILES YET.", "PUT .MP3 / .OGG / .WAV FILES IN", "assets_custom/mp3/music", "assets_custom/mp3/sfx")):
                    self._text(screen, line.upper()[:36], x, 76 + row * 12, GREY, 1)
        self.draw_mp3_status(screen, audio, 28, 340)
        self._text(screen, "UP/DOWN CHOOSE  LEFT/RIGHT LIST  ENTER PLAY  SPACE STOP  F FADE  U UNDERWATER  1-4 MP3 CHANNEL      "
                           "* = THE GAME RE-POINTS IT", 28, H * S - 40, GREY, 1)

    def draw_mp3_status(self, screen, audio, x, y):
        """What the MP3 channels are doing (the audio process reports it once a second)."""
        self._text(screen, "MP3 CHANNELS", x, y, CYAN, 1)
        water = "ON" if self.sound_underwater else "OFF"
        self._text(screen, "UNDERWATER (U): " + water, x + 200, y, ORANGE if self.sound_underwater else GREY, 1)
        mp3 = (audio.stats or {}).get("mp3") if audio.alive else None
        if mp3:
            clock = "SHARED MUSIC CLOCK %.1f / %.1f S" % (mp3.get("music_clock", 0.0), mp3.get("music_length", 0.0))
            self._text(screen, clock, x + 420, y, WHITE, 1)
            music = "   ".join("%d: %s" % (i + 1, (name or "-")[:16]) for i, name in enumerate(mp3.get("music", ())))
            sfx = "   ".join("%d: %s" % (i + 1, (name or "-")[:12]) for i, name in enumerate(mp3.get("sfx", ())))
            self._text(screen, ("MUSIC  " + music)[:90], x, y + 16, WHITE, 1)
            self._text(screen, ("SFX    " + sfx)[:90], x, y + 28, WHITE, 1)
        for i, note in enumerate(list(getattr(audio, "notes", ()))[-4:]):
            self._text(screen, note.splitlines()[0][:110], x, y + 48 + i * 12, RED, 1)

    def draw_help(self, screen):
        self._backdrop(screen, 16, 150, W * S - 32, H * S - 190, 225)
        for i, line in enumerate(HELP):
            self._text(screen, line, 24, 156 + i * 12, WHITE, 1)

    def _backdrop(self, screen, x, y, w, h, alpha=170):
        """A dark see-through box behind text, so it stays readable on top of the game."""
        key = (w, h, alpha)
        panel = self.mask_cache.get(("panel",) + key)
        if panel is None:
            panel = pygame.Surface((w, h), pygame.SRCALPHA)
            pygame.draw.rect(panel, (0, 0, 0, alpha), (0, 0, w, h))
            self.mask_cache[("panel",) + key] = panel
        screen.blit(panel, (x, y))
