"""Draws a World onto the game picture (400 x 224 pixels).  Nothing in here changes the game.

The order is the one the Mega Drive's VDP gives you with the original sprite table, plus the two extra layers of this port
(engine/layers.py: they only draw when the level switches them on):

    0. BGB: the "background back" layer, behind everything (the background's transparent pixels show it)
    1. background (the sky, with its parallax rows)
    2. foreground tiles that are NOT "high priority"
       (FGF too, when its setting over_objects is False: in front of the foreground but behind the objects)
    3. objects with a normal priority, furthest back first            (each object draws itself)
    4. the rings                                                     (built first in the original -> in front)
    5. foreground tiles that ARE "high priority"   (loops, tunnels: Sonic runs behind them)
    6. objects with the high-priority bit (e.g. Sonic while he is dying)
    6b. FGF: the "foreground front" layer (the default: in front of all of the above)
    7. the HUD

The silhouette trick (engine/layers.py, settings `silhouette`): right after the high-priority foreground tiles (step 5) and again right
after FGF (step 6b), the objects and rings that are BEHIND that layer are drawn once more as a plain white shape, but only where the
layer has a pixel - so a character behind a sand fall shows up on it as a white figure, like the Shadow Sonic object did on the Mega
Drive.  (The high-priority objects of step 6 are in front of the foreground tiles, so only FGF can cover them.)

Inside 3 and 6 objects are sorted by their `priority` number (lower = more in front) and then by their slot
(lower slot = more in front), which is what the original's display queues do.
"""
import pygame

import config
from engine import layers, pixelfont, sprites
from engine.background import AvzBackground  # noqa: F401  (type of world.background)
from engine.graphics import GfxCache, Palette

W, H = config.SCREEN_W, config.SCREEN_H
YELLOW, RED, WHITE = (255, 238, 0), (255, 60, 40), (255, 255, 255)
# the brightness of colour levels 0 ... 7 (3 bits per channel, scaled to 0-255 the way engine/level.py does it)
LEVEL_VALUE = (0, 36, 73, 109, 146, 182, 219, 255)


class Renderer:
    def __init__(self, level, assets):
        self.level = level
        self.assets = assets
        self.palette = Palette(level.palette)
        self.night = False                           # which palette the Palette object holds now (see _follow_palette)
        self.patches = ()                            # ... and which single colours of it a boss has written over (world.palette_patches)
        self.gfx = GfxCache(level, self.palette)
        self.scene = pygame.Surface((W, H))
        self.ring_sheet = assets.sheet("objects/rings")
        # layer switches (the debug screen flips these)
        self.show_bg = True
        self.show_fg = True
        self.show_objects = True
        self.show_rings = True
        self.show_hud = True
        self.show_bgb = True                         # the two extra layers (they still need `enabled` in the level's settings)
        self.show_fgf = True
        self.show_silhouette = True                  # the white figure of objects behind a layer (the layers' own `silhouette` settings must be on too)
        self._layer_buf = None                       # a see-through picture the size of the screen, for layers with an opacity
        self._cover_buf = None                       # the silhouette trick: the pixels a layer covers ...
        self._shape_buf = None                       # ... and the shapes of the objects behind it

    # ------------------------------------------------------------------------------------------
    def draw(self, world):
        """Draw one frame of `world`; returns the 400x224 picture."""
        scene = self.scene
        cam = world.camera
        cx, cy = cam.x, cam.y
        self._follow_palette(world)
        self.gfx.set_animation(world.anim_ticks)     # the sand: which of its pictures shows at this frame
        self.gfx.refresh()
        scene.fill(self.palette.backdrop)
        if self.show_bgb:
            self._draw_extra_layer(world, "bgb")
        if self.show_bg:
            self._draw_background(world)
        if self.show_fg:
            self.gfx.draw_fg(scene, cx, cy, high=False)
        if self.show_fgf and not self.level.layer_settings["fgf"]["over_objects"]:
            self._draw_extra_layer(world, "fgf")     # FGF between the foreground and the objects
        low, high = world.objects.draw_lists()
        if self.show_objects:
            for obj in low:
                obj.draw(scene, cx, self._camera_y_for(obj, cy))
        if self.show_rings:
            self._draw_rings(world)
        if self.show_fg:
            self.gfx.draw_fg(scene, cx, cy, high=True)
            self._silhouette(world, "fg", low)       # what is behind the high-priority tiles shows up on them as a white shape
        if self.show_objects:
            for obj in high:
                obj.draw(scene, cx, self._camera_y_for(obj, cy))
        if self.show_fgf and self.level.layer_settings["fgf"]["over_objects"]:
            self._draw_extra_layer(world, "fgf")     # FGF over everything but the HUD
            self._silhouette(world, "fgf", low + high)
        if self.show_hud:
            self._draw_hud(world)
        if world.darken:
            self._darken(world.darken)
        if world.notice_time:
            self._draw_notice(world.notice_text)
        return scene

    def _camera_y_for(self, obj, cam_y):
        """The camera's y to draw `obj` with.  In a level that loops vertically (levels.py wrap_height: Arid Valley act 2) an object at the
        bottom of the loop is also just above its top, and the sprite builder takes the one that is near the camera: it keeps
        `(y - Camera_Y + h) and Screen_Y_wrap_value` and draws what is left.  Here the object's offset from the camera is brought into
        -$100 ... $700 and the camera y that gives exactly that offset is returned - so an object draws itself the way it always does
        (`obj.y - cam_y`) and still lands in the right place.  A level that does not loop: the camera, as it is."""
        wrap = self.level.y_wrap
        if wrap == 0xFFFF:
            return cam_y
        rel = ((obj.y - cam_y + 0x100) & wrap) - 0x100
        return obj.y - rel

    # ------------------------------------------------------------------------------------------
    def _follow_palette(self, world):
        """The world says whether it is day or night (the Sonic 4 boss event switches it); make the tile palette and the
        sprite pictures match.  (Sprites have their colours baked into their PNG: engine/sprites.py keeps two pictures.)"""
        night = bool(world.night) and self.level.night_palette is not None
        patches = tuple(sorted(getattr(world, "palette_patches", None).items())) if getattr(world, "palette_patches", None) else ()
        if night != self.night or patches != self.patches:
            self.night = night
            self.patches = patches
            colours = list(self.level.night_palette if night else self.level.palette)
            for index, rgb in patches:                  # (a boss's PalLoad_Line1 / colour flash: single colours written over the palette)
                colours[index] = rgb
            self.palette.set_all(colours)
        sprites.set_theme("night" if night else getattr(self.level, "theme", "day"))      # (the cave has its own colours: levels.py theme="cave")

    def _darken(self, steps):
        """What `steps` runs of RoutineGradualShade do to the picture.

        The asm takes 1 off every colour NIBBLE ($0BGR: 0, 2, 4 ... $E) of all 64 palette entries in each step.  The VDP only
        looks at the top 3 bits of a nibble, so the first step turns level n (nibble 2n) into n-1 (nibble 2n-1), the second
        step leaves it there (2n-2), the third makes it n-2 ...: every two steps cost one brightness level, rounding up, and
        nothing goes below black.  Everything on screen is a palette colour, so this is done on the finished picture."""
        levels = (steps + 1) // 2
        v = LEVEL_VALUE[min(levels, 7)]
        self.scene.fill((v, v, v), special_flags=pygame.BLEND_RGB_SUB)

    # ------------------------------------------------------------------------------------------
    def _draw_background(self, world):
        strips = world.background.strips(world.camera.x, H)
        if not self.gfx.bg_fits_one_picture():            # a huge background: drawn chunk by chunk (the same picture)
            for screen_y, plane_y, height, x_offset in strips:
                self.gfx.draw_bg_strip(self.scene, screen_y, plane_y, height, x_offset)
            return
        plane = self.gfx.bg_plane()
        pw, ph = plane.get_width(), plane.get_height()
        for screen_y, plane_y, height, x_offset in strips:
            x = -(x_offset % pw)
            area = pygame.Rect(0, plane_y % ph, pw, height)
            while x < W:                                  # the background repeats sideways
                self.scene.blit(plane, (x, screen_y), area)
                x += pw

    def _draw_extra_layer(self, world, name, target=None, solid=False):
        """FGF or BGB (engine/layers.py): the layer's chunks, shifted by the camera times the layer's scroll factor plus its drift (a layer with
        scroll bands: strip by strip, every strip with the speed of its band).  Nothing happens when the level has no picture for the layer
        or has not switched it on.  `target` is where it goes (the game picture); `solid` ignores the opacity (used to find out which pixels
        the layer covers).  Returns how many chunk pictures were drawn."""
        rows = getattr(self.level, name)
        settings = self.level.layer_settings[name]
        if rows is None or not settings["enabled"] or settings["opacity"] <= 0:
            return 0
        target = self.scene if target is None else target
        cam, ticks = world.camera, world.anim_ticks               # (anim_ticks never wraps and goes back with the debug rewind)
        off_y = layers.offset(settings["scroll_y"], settings["auto_y"], cam.y, ticks)
        if solid or settings["opacity"] >= 255:
            return self._draw_layer_pictures(target, rows, settings, cam.x, off_y, ticks)
        if self._layer_buf is None:
            self._layer_buf = pygame.Surface((W, H), pygame.SRCALPHA)
        self._layer_buf.fill((0, 0, 0, 0))
        drawn = self._draw_layer_pictures(self._layer_buf, rows, settings, cam.x, off_y, ticks)
        self._layer_buf.set_alpha(settings["opacity"])
        target.blit(self._layer_buf, (0, 0))
        return drawn

    def _draw_layer_pictures(self, target, rows, settings, cam_x, off_y, ticks):
        """The pictures of an extra layer onto `target`, whole or in bands.  Returns how many chunk pictures were drawn."""
        wrap = (settings["repeat_x"], settings["repeat_y"])
        bands = settings["bands"]
        if not bands:
            off_x = layers.offset(settings["scroll_x"], settings["auto_x"], cam_x, ticks)
            return self.gfx.draw_layer(target, rows, off_x, off_y, *wrap)
        # scroll bands: the layer's lines 0 .. height are cut into strips, each with an x offset of its own.  With repeat_y the whole
        # cut picture repeats up and down, bands included.
        height, lines = len(rows) * 128, target.get_height()
        spans = layers.band_spans(bands, height, settings["scroll_x"], settings["auto_x"], cam_x, ticks)
        copies = range(off_y // height, (off_y + lines - 1) // height + 1) if settings["repeat_y"] else (0,)
        drawn = 0
        for copy in copies:
            base = copy * height - off_y                  # the screen line where this copy of the layer starts
            for top, bottom, off_x in spans:
                y0, y1 = max(base + top, 0), min(base + bottom, lines)
                if y1 > y0:
                    drawn += self.gfx.draw_layer(target, rows, off_x, off_y - copy * height, settings["repeat_x"], False, y0, y1)
        return drawn

    def _draw_rings(self, world, target=None):
        cam = world.camera
        sheet = self.ring_sheet
        target = self.scene if target is None else target
        for x, y, frame in world.rings.visible(cam.x, cam.y, W, H):
            sheet.draw(target, frame, x - cam.x, y - cam.y)

    # ------------------------------------------------------------------------------------------
    # the silhouette trick
    # ------------------------------------------------------------------------------------------
    def _silhouette(self, world, name, objects):
        """Whatever is behind the layer `name` ("fg": its high-priority tiles, "fgf") shows up on it as a white shape.

        `objects` are the objects drawn BEFORE that layer (the rings always are).  The layer is drawn once into a see-through picture to find
        the pixels it covers (any pixel with a colour), the objects draw themselves white onto another one (sprites.MASK_MODE), the shapes
        are multiplied with the covered pixels - so only the part of an object that is really hidden is left - and the result goes onto the
        game picture (as solid as the layer's `silhouette_opacity` times the layer's own `opacity`).  Nothing is drawn, and nothing costs
        anything, when the level has the trick switched off for this layer."""
        settings = self.level.layer_settings[name]
        # how solid the white shape is: its own opacity times the layer's (a figure printed on a half see-through fog is half see-through)
        strength = (settings["silhouette_opacity"] * settings.get("opacity", 255) + 127) // 255
        if not (self.show_silhouette and settings["silhouette"] and strength > 0):
            return
        if not (self.show_objects or self.show_rings):
            return
        if self._cover_buf is None:
            self._cover_buf = pygame.Surface((W, H), pygame.SRCALPHA)
            self._shape_buf = pygame.Surface((W, H), pygame.SRCALPHA)
        cover, shape = self._cover_buf, self._shape_buf
        cover.fill((0, 0, 0, 0))
        cam = world.camera
        if name == "fg":
            covered = self.gfx.draw_fg(cover, cam.x, cam.y, high=True)
        else:
            covered = self._draw_extra_layer(world, name, target=cover, solid=True)
        if not covered:
            return                                   # the layer has no pixel on this screen: nothing can be behind it
        shape.fill((0, 0, 0, 0))
        sprites.set_mask_mode(True)
        try:
            if self.show_objects:
                for obj in objects:
                    if obj.silhouette:
                        obj.draw(shape, cam.x, self._camera_y_for(obj, cam.y))
            if self.show_rings:
                self._draw_rings(world, shape)
        finally:
            sprites.set_mask_mode(False)
        cover.fill((255, 255, 255, 0), special_flags=pygame.BLEND_RGB_ADD)                  # (the colours of the layer do not matter, only where it is)
        shape.blit(cover, (0, 0), special_flags=pygame.BLEND_RGBA_MULT)
        if strength < 255:
            shape.fill((255, 255, 255, strength), special_flags=pygame.BLEND_RGBA_MULT)
        self.scene.blit(shape, (0, 0))

    # ------------------------------------------------------------------------------------------
    # HUD (a simplified version of the original's: the text is drawn with the built-in pixel font)
    # ------------------------------------------------------------------------------------------
    def _draw_hud(self, world):
        s = self.scene
        t = pixelfont.draw_text
        shift = getattr(world, "hud_shift", 0)          # the worm boss slides the HUD out to the left (BossObjectMoveHud)
        t(s, "SCORE", 16 - shift, 8, YELLOW)
        t(s, "%7d" % world.score, 64 - shift, 8, WHITE)
        t(s, "TIME", 16 - shift, 20, YELLOW)
        t(s, world.time_text, 64 + 4 * 6 - shift, 20, WHITE)
        flash = world.rings.count == 0 and (world.frame & 8) == 0      # the label flashes red when you have no rings
        t(s, "RINGS", 16 - shift, 32, RED if flash else YELLOW)
        t(s, "%3d" % world.rings.count, 64 + 4 * 6 - shift, 32, WHITE)
        t(s, "SONIC x %d" % max(world.lives, 0), 16, H - 16, WHITE)
        if world.game_over:
            t(s, "GAME OVER", W // 2 - pixelfont.text_width("GAME OVER", 2) // 2, H // 2 - 14, WHITE, scale=2)
            t(s, "PRESS ENTER", W // 2 - pixelfont.text_width("PRESS ENTER") // 2, H // 2 + 6, YELLOW)

    def _draw_notice(self, text):
        """World.say(): a box with one or two lines of text, near the top, clear of Sonic."""
        s = self.scene
        lines = text.split("\n")
        w = max(pixelfont.text_width(line) for line in lines) + 12
        h = 10 * len(lines) + 6
        x0, y0 = W // 2 - w // 2, 28
        pygame.draw.rect(s, (0, 0, 0), (x0, y0, w, h))
        pygame.draw.rect(s, WHITE, (x0, y0, w, h), 1)
        for i, line in enumerate(lines):
            pixelfont.draw_text(s, line, W // 2 - pixelfont.text_width(line) // 2, y0 + 5 + 10 * i, YELLOW)
