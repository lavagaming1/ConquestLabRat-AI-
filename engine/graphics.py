"""Turns decoded level data into pygame pictures, and remembers them (a cache).

Why a cache?  Making a picture of a tile or a chunk takes time, but the level only has a few
hundred different ones.  So every picture is made once, the first time it is needed, and
reused.  When the palette changes (palette cycling, fades, night mode) the colours inside the
pictures are wrong, so the whole cache is thrown away and rebuilt on demand.  That is the
`version` number on Palette.

Animated tiles (the sand) work the same way, but only the pictures that contain such a tile are thrown away,
and only when the animation moves on to its next picture (every 4th frame): see set_animation().
"""
import pygame

from . import tileanim
from .level import tile_pixels
from .wide import block_number, tile_number

BLANK_TILE = bytes(64)            # a tile with every pixel transparent
MISSING_COLOUR = bytes((255, 0, 255, 255))     # what a palette colour that does not exist looks like (the level has a tile that uses a
                                               # palette line the palette does not have; check_level_data reports that when it loads)


class Palette:
    """The colours of the level: palette lines of 16 colours, like the Mega Drive's CRAM - but not limited to 4 lines
    (a "wide" level, engine/wide.py, can have any number, and any RGB colour).

    Anything that changes a colour (palette cycling, fade to black, water) must go through
    set() / set_all() so the graphics cache knows it has to redraw."""

    def __init__(self, colours):
        self.colours = list(colours)
        self.version = 0

    def set(self, index, rgb):
        if self.colours[index] != rgb:
            self.colours[index] = rgb
            self.version += 1

    def set_all(self, colours):
        if list(colours) != self.colours:
            self.colours = list(colours)
            self.version += 1

    @property
    def backdrop(self):
        """Colour 0 of line 0 is what shows wherever nothing else is drawn."""
        return self.colours[0]


class GfxCache:
    """Pictures of tiles, chunks and the background plane for one level + palette."""

    def __init__(self, level, palette):
        self.level = level
        self.palette = palette
        self._version = -1
        self._rgba = []              # palette index -> 4 bytes
        self._tiles = {}             # tile word (no priority bit) -> 8x8 surface
        self._chunks = {}            # chunk number -> (low picture, high picture or None)
        self._plans = {}             # chunk number -> where each tile goes (never changes)
        self._bg_plane = None
        self.stats = {"tiles_built": 0, "chunks_built": 0}
        # animated tiles (engine/tileanim.py)
        self._anim_numbers = frozenset(n for script in level.tile_scripts for n in script.numbers)
        self._anim_state = None      # which picture each script is showing (None: set_animation() has not run yet)
        self._anim_tiles = {}        # tile number -> pixels of the picture that is showing now
        self._anim_chunks = None     # the chunks that contain animated tiles (worked out the first time it is needed)
        self._anim_in_bg = False     # ... and does the background plane use one of them?

    # ---- keeping the cache in step with the palette ------------------------------------
    def refresh(self):
        """Call once per frame, before drawing."""
        if self._version != self.palette.version:
            self._version = self.palette.version
            self._tiles.clear()
            self._chunks.clear()
            self._bg_plane = None
            self._rgba = [b"\x00\x00\x00\x00"] + [
                bytes((r, g, b, 255)) for (r, g, b) in self.palette.colours[1:]]

    # ---- animated tiles -------------------------------------------------------------------
    def set_animation(self, ticks):
        """Show the animated tiles as they look `ticks` frames after the level started (World.anim_ticks).

        Call once per frame, before drawing.  Most calls change nothing (a sand picture lasts 4 frames).  When the picture
        does change, only what contains a sand tile is thrown away: those tile pictures and the (very few) chunks that
        use them, so the chunks are painted again the next time they are drawn.  Nothing is stored except what is
        showing, so going back in time (the debug rewind) just works."""
        scripts = self.level.tile_scripts
        if not scripts:
            return
        state = tileanim.state_at(scripts, ticks)
        if state == self._anim_state:
            return
        self._anim_state = state
        self._anim_tiles = tileanim.tiles_at(scripts, ticks)
        if self._anim_chunks is None:
            self._find_animated_chunks()
        for key in [k for k in self._tiles if tile_number(k) in self._anim_numbers]:
            del self._tiles[key]
        for chunk_id in self._anim_chunks:
            self._chunks.pop(chunk_id, None)
        if self._anim_in_bg:
            self._bg_plane = None

    def _find_animated_chunks(self):
        """Which chunks contain at least one animated tile?  (Looked at once, the first time the animation moves.)"""
        level = self.level
        # first the blocks that hold an animated tile, then the chunks that hold such a block (a flip never changes a tile number)
        blocks = {i for i, tiles in enumerate(level.blocks) if any(tile_number(word) in self._anim_numbers for word in tiles)}
        self._anim_chunks = {
            chunk_id for chunk_id, chunk in enumerate(level.chunks) if any(block_number(word) in blocks for word in chunk)}
        self._anim_in_bg = any(chunk_id in self._anim_chunks for row in level.bg for chunk_id in row)

    # ---- tiles --------------------------------------------------------------------------
    def tile(self, word):
        """An 8x8 picture for a tile word (palette line and flips are part of the word)."""
        key = word & ~0x8000                     # the priority bit does not change the picture
        surf = self._tiles.get(key)
        if surf is None:
            number = tile_number(key)
            pixels = self._anim_tiles.get(number)         # a tile of the sand animation?  its picture of this frame
            if pixels is None:
                tiles = self.level.tiles
                pixels = tiles[number] if number < len(tiles) else BLANK_TILE
            px = tile_pixels(pixels, key)
            colours = self._rgba
            try:
                rgba = b"".join([colours[i] for i in px])
            except IndexError:                   # a palette line the palette does not have: those colours show as magenta
                rgba = b"".join([colours[i] if i < len(colours) else MISSING_COLOUR for i in px])
            surf = pygame.image.frombuffer(rgba, (8, 8), "RGBA").convert_alpha()
            self._tiles[key] = surf
            self.stats["tiles_built"] += 1
        return surf

    # ---- chunks -------------------------------------------------------------------------
    def _plan(self, chunk_id):
        """For one chunk: [(tile word, (x, y)), ...] for low priority and for high priority."""
        plan = self._plans.get(chunk_id)
        if plan is None:
            low, high = [], []
            words = self.level.tile_words_of_chunk(chunk_id)
            tiles = self.level.tiles
            for i, word in enumerate(words):
                number = tile_number(word)
                if number >= len(tiles) or (tiles[number] == BLANK_TILE and number not in self._anim_numbers):
                    continue                      # an empty tile: nothing to draw  (the plan is never redone, so an
                                                  # animated tile always stays in it, whatever its pictures look like)
                pos = ((i & 15) * 8, (i >> 4) * 8)
                (high if word & 0x8000 else low).append((word, pos))
            plan = self._plans[chunk_id] = (low, high)
        return plan

    def chunk(self, chunk_id):
        """(low priority picture, high priority picture or None) for a 128x128 chunk."""
        pics = self._chunks.get(chunk_id)
        if pics is None:
            low_plan, high_plan = self._plan(chunk_id)
            pics = (self._paint(low_plan), self._paint(high_plan) if high_plan else None)
            self._chunks[chunk_id] = pics
            self.stats["chunks_built"] += 1
        return pics

    def _paint(self, plan):
        surf = pygame.Surface((128, 128), pygame.SRCALPHA)
        surf.blits([(self.tile(word), pos) for word, pos in plan], False)
        return surf

    # ---- drawing the foreground ---------------------------------------------------------
    def draw_fg(self, target, cam_x, cam_y, high=False):
        """Draw the visible chunks of the foreground.  `high` picks the high-priority tiles
        (those are drawn after the sprites, so sprites can pass behind them).  Returns how many chunk pictures were drawn
        (0 = nothing at all, which is how the renderer knows that no high-priority tile is in sight)."""
        self.refresh()
        fg = self.level.fg
        w, h = target.get_width(), target.get_height()
        first_x, last_x = max(cam_x, 0) >> 7, (cam_x + w - 1) >> 7
        row_mask = self.level.row_mask
        blits = []
        if row_mask is not None:
            # a level that loops vertically: the camera may be above the top (down to -$100) or the picture may run past the bottom of
            # the loop, and the rows come round - chunk row 16 is row 0 again (Layout_row_index_mask)
            for cy in range(cam_y >> 7, ((cam_y + h - 1) >> 7) + 1):
                number = cy & row_mask
                if number >= len(fg):
                    continue
                row = fg[number]
                for cx in range(first_x, min(last_x, len(row) - 1) + 1):
                    pic = self.chunk(row[cx])[1 if high else 0]
                    if pic is not None:
                        blits.append((pic, (cx * 128 - cam_x, cy * 128 - cam_y)))
            target.blits(blits, False)
            return len(blits)
        first_y, last_y = max(cam_y, 0) >> 7, (cam_y + h - 1) >> 7
        for cy in range(first_y, min(last_y, len(fg) - 1) + 1):
            row = fg[cy]
            for cx in range(first_x, min(last_x, len(row) - 1) + 1):
                pic = self.chunk(row[cx])[1 if high else 0]
                if pic is not None:
                    blits.append((pic, (cx * 128 - cam_x, cy * 128 - cam_y)))
        target.blits(blits, False)
        return len(blits)

    def draw_layer(self, target, rows, off_x, off_y, wrap_x=False, wrap_y=False, top=0, bottom=None):
        """Draw one of the extra layers (FGF / BGB: engine/layers.py) onto `target`.

        `rows` is the layer's layout (rows of chunk numbers) and (off_x, off_y) the pixel of the LAYER that is at the top left of the
        target - the camera for the foreground, the camera times the scroll factor for a slower layer.  Both the low and the high
        priority tiles are drawn (low first): a layer is a single picture, there are no sprites in between.  With `wrap_x` /
        `wrap_y` the layer repeats; without, nothing is drawn outside it.  Only the chunks that can be seen are touched.

        `top` and `bottom` (screen lines of the target) draw only that strip of the picture - the lines `top` up to, not including,
        `bottom` - and leave the rest of the target alone; with the defaults the whole target is drawn.  (A layer with scroll bands
        is drawn one strip at a time, every strip with the x offset of its band.)

        Returns how many chunk pictures were drawn (0 = nothing of the layer is in sight)."""
        self.refresh()
        w, h = target.get_width(), target.get_height()
        if bottom is None:
            bottom = h
        top, bottom = max(top, 0), min(bottom, h)
        if bottom <= top:
            return 0
        columns, count = len(rows[0]), len(rows)
        first_x, last_x = off_x >> 7, (off_x + w - 1) >> 7
        first_y, last_y = (off_y + top) >> 7, (off_y + bottom - 1) >> 7
        if not wrap_x:
            first_x, last_x = max(first_x, 0), min(last_x, columns - 1)
        if not wrap_y:
            first_y, last_y = max(first_y, 0), min(last_y, count - 1)
        blits = []
        for cy in range(first_y, last_y + 1):
            row = rows[cy % count]
            for cx in range(first_x, last_x + 1):
                low, high = self.chunk(row[cx % columns])
                pos = (cx * 128 - off_x, cy * 128 - off_y)
                blits.append((low, pos))
                if high is not None:
                    blits.append((high, pos))
        if top > 0 or bottom < h:                      # only a strip: nothing outside it may be touched
            target.set_clip(pygame.Rect(0, top, w, bottom - top))
            try:
                target.blits(blits, False)
            finally:
                target.set_clip(None)
        else:
            target.blits(blits, False)
        return len(blits)

    # ---- the background plane -----------------------------------------------------------
    BG_PLANE_MAX_PIXELS = 8 * 1024 * 1024         # a background bigger than this (a 2900 x 2900 pixel picture is 32 MB) is not made into one picture

    def bg_fits_one_picture(self):
        """Is the background small enough to be painted as ONE picture (bg_plane)?  Arid Valley's is 512 x 1024.  A bigger one is
        drawn chunk by chunk (draw_bg_strip) - the same picture, a little slower, and it can be as big as you like."""
        bg = self.level.bg
        return len(bg[0]) * len(bg) * 128 * 128 <= self.BG_PLANE_MAX_PIXELS

    def draw_bg_strip(self, target, screen_y, plane_y, height, x_offset):
        """Exactly what blitting `height` lines of bg_plane() to screen line `screen_y` does - the lines that start at line `plane_y`
        of the background, the picture moved `x_offset` pixels to the left and repeated sideways - but straight from the chunk
        pictures (so a background of any size works).  Lines below the end of the picture are not drawn, like the plane."""
        self.refresh()
        bg = self.level.bg
        columns, rows = len(bg[0]), len(bg)
        plane_w, plane_h = columns * 128, rows * 128
        top_line = plane_y % plane_h
        lines = min(height, plane_h - top_line)
        width = target.get_width()
        x0 = -(x_offset % plane_w)
        while x0 < width:                                       # the background repeats sideways
            for cx in range(max(0, (-x0) >> 7), min(columns - 1, (width - 1 - x0) >> 7) + 1):
                sx = x0 + cx * 128
                for cy in range(top_line >> 7, ((top_line + lines - 1) >> 7) + 1):
                    first, last = max(top_line, cy * 128), min(top_line + lines, cy * 128 + 128)
                    area = (0, first - cy * 128, 128, last - first)
                    dest = (sx, screen_y + (first - top_line))
                    low, high = self.chunk(bg[cy][cx])
                    target.blit(low, dest, area)
                    if high is not None:
                        target.blit(high, dest, area)
            x0 += plane_w

    def bg_plane(self):
        """The whole background layout as one picture (512 x 1024 in Arid Valley)."""
        self.refresh()
        if self._bg_plane is None:
            bg = self.level.bg
            surf = pygame.Surface((len(bg[0]) * 128, len(bg) * 128), pygame.SRCALPHA)
            blits = []
            for cy, row in enumerate(bg):
                for cx, cid in enumerate(row):
                    low, high = self.chunk(cid)
                    blits.append((low, (cx * 128, cy * 128)))
                    if high is not None:
                        blits.append((high, (cx * 128, cy * 128)))
            surf.blits(blits, False)
            self._bg_plane = surf
        return self._bg_plane
