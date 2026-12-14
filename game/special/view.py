"""Draws the special stage: the clouds, the slot machine's picture, the maze turning around Sonic, Sonic, the cage.

The Mega Drive draws this with its two scrolling planes and its sprites:

    plane B (back)     the sky: a layout of clouds (the little level of data/ss), scrolled by the cloud numbers of the stage
    plane A            the picture of the slot machine and the birds around it (the same layout file's foreground)
    sprites            every cell of the maze, Sonic and the cage - the cells are sprites, put where the maze's angle turns them to
                       (S1SS_ShowLayout); the pieces of a sprite are laid out like the 68000 code lays them out
    high priority      a tile of a plane that has its priority bit set is drawn in front of the sprites

The order of drawing is the VDP's: plane B, plane A, the sprites (the ones in front in the sprite list last), the high priority tiles of B and A.

`SpecialView.draw(stage, surface)` draws one picture.  The pictures of tiles, chunks and sprite pieces are made once and remembered; a change of the
palette (the fade in at the start) throws them away, a change of a tile (the slot machine's reels) throws away the chunks that have the tile.
"""
import pygame

from engine import m68k
from engine.level import decode_tiles, read_palette, tile_pixels
from game.special import stage as S

CHUNK = 128
BLANK = bytes(64)
CELL_RANGE = 11                       # cells (24 pixels) that are looked at around Sonic in every direction: 264 px, more than half the screen's diagonal


class SpecialView:
    def __init__(self, data, width, height, sonic_sheet=None, roll_frames=()):
        self.data = data
        self.width, self.height = width, height
        self.sonic_sheet = sonic_sheet
        self.roll_frames = list(roll_frames)
        self.tiles = list(data.tiles)             # the view's VRAM: the stage may change tiles (the reels' pictures)
        self.scene = pygame.Surface((width, height))
        self._version = None
        self._rgba = []
        self._tile_pics = {}                      # tile word without the priority bit -> 8 x 8 picture
        self._chunk_pics = {}                     # chunk number -> (low priority picture or None, high priority picture or None)
        self._chunk_tiles = {}                    # chunk number -> the tile numbers it has
        self._piece_pics = {}                     # (size, tile word) -> picture of a sprite piece
        self._cell_pics = {}                      # (map label, frame, art word) -> [(piece picture, x, y)]
        self.drawn_cells = 0

    # ------------------------------------------------------------------------------------------------------------------------------------
    # the palette and the tiles
    # ------------------------------------------------------------------------------------------------------------------------------------
    def set_palette(self, words, version):
        """The four palette lines (64 words $0BGR).  Anything that was drawn with other colours is forgotten."""
        if version == self._version:
            return
        self._version = version
        raw = b"".join(w.to_bytes(2, "big") for w in words)
        self._rgba = [b"\x00\x00\x00\x00"] + [bytes((r, g, b, 255)) for (r, g, b) in read_palette(raw)[1:]]
        self._tile_pics.clear()
        self._chunk_pics.clear()
        self._piece_pics.clear()
        self._cell_pics.clear()

    @property
    def backdrop(self):
        """Register 7 = $20: the colour behind everything is colour 0 of palette line 2."""
        return (0, 0, 0)

    def set_tiles(self, first, pixel_list):
        """Writes tiles into the view's VRAM (a list of 64-byte pictures) from tile number `first` on, and forgets what used them."""
        changed = set()
        for i, px in enumerate(pixel_list):
            n = first + i
            if self.tiles[n] != px:
                self.tiles[n] = px
                changed.add(n)
        if not changed:
            return
        for key in [k for k in self._tile_pics if (k & 0x7FF) in changed]:
            del self._tile_pics[key]
        for chunk_id in [c for c, numbers in self._chunk_tiles.items() if numbers & changed]:
            self._chunk_pics.pop(chunk_id, None)
        self._piece_pics.clear()
        self._cell_pics.clear()

    def tile(self, word):
        """The 8 x 8 picture of a tile word (the palette line and the flips are in the word)."""
        key = word & ~0x8000
        pic = self._tile_pics.get(key)
        if pic is None:
            number = key & 0x7FF
            px = tile_pixels(self.tiles[number] if number < len(self.tiles) else BLANK, key)
            colours = self._rgba
            pic = pygame.image.frombuffer(b"".join([colours[i] for i in px]), (8, 8), "RGBA").convert_alpha()
            self._tile_pics[key] = pic
        return pic

    # ------------------------------------------------------------------------------------------------------------------------------------
    # chunks (the planes)
    # ------------------------------------------------------------------------------------------------------------------------------------
    def chunk(self, chunk_id):
        """(low, high): the pictures of a 128 x 128 chunk - the tiles with the priority bit and those without."""
        pics = self._chunk_pics.get(chunk_id)
        if pics is not None:
            return pics
        data = self.data
        low = pygame.Surface((CHUNK, CHUNK), pygame.SRCALPHA)
        high = pygame.Surface((CHUNK, CHUNK), pygame.SRCALPHA)
        has_high = False
        numbers = set()
        if 0 <= chunk_id < len(data.chunks):
            for i, block_word in enumerate(data.chunks[chunk_id]):
                number = block_word & 0x3FF
                if number >= len(data.blocks):
                    continue
                block = data.blocks[number]
                h_flip, v_flip = bool(block_word & 0x400), bool(block_word & 0x800)
                for ty in range(2):
                    for tx in range(2):
                        word = block[(1 - ty if v_flip else ty) * 2 + (1 - tx if h_flip else tx)]
                        if h_flip:
                            word ^= 0x0800
                        if v_flip:
                            word ^= 0x1000
                        numbers.add(word & 0x7FF)
                        target = high if word & 0x8000 else low
                        if word & 0x8000:
                            has_high = True
                        target.blit(self.tile(word), ((i % 8) * 16 + tx * 8, (i // 8) * 16 + ty * 8))
        pics = (low, high if has_high else None)
        self._chunk_pics[chunk_id] = pics
        self._chunk_tiles[chunk_id] = numbers
        return pics

    def draw_layer(self, target, rows, off_x, off_y, high=False):
        """The layer `rows` (lists of chunk numbers) seen through a window whose top left corner is at (off_x, off_y) of the layer."""
        if not rows:
            return
        width, height = len(rows[0]), len(rows)
        first_x, first_y = off_x // CHUNK, off_y // CHUNK
        for cy in range(first_y, (off_y + self.height - 1) // CHUNK + 1):
            if not 0 <= cy < height:
                continue
            for cx in range(first_x, (off_x + self.width - 1) // CHUNK + 1):
                if not 0 <= cx < width:
                    continue
                chunk_id = rows[cy][cx]
                if not chunk_id:
                    continue
                pic = self.chunk(chunk_id)[1 if high else 0]
                if pic is not None:
                    target.blit(pic, (cx * CHUNK - off_x, cy * CHUNK - off_y))

    # ------------------------------------------------------------------------------------------------------------------------------------
    # sprites
    # ------------------------------------------------------------------------------------------------------------------------------------
    def piece(self, size, word):
        """The picture of one sprite piece: (size >> 2) + 1 tiles wide, (size & 3) + 1 tall, the tiles go down the columns like the VDP's."""
        key = (size, word)
        pic = self._piece_pics.get(key)
        if pic is None:
            w, h = ((size >> 2) & 3) + 1, (size & 3) + 1
            pic = pygame.Surface((w * 8, h * 8), pygame.SRCALPHA)
            h_flip, v_flip = bool(word & 0x800), bool(word & 0x1000)
            base = word & 0x7FF
            for col in range(w):
                for row in range(h):
                    tile_word = (word & 0x7800) | ((base + col * h + row) & 0x7FF)          # palette line and flips go to every tile of the piece
                    pic.blit(self.tile(tile_word), (((w - 1 - col) if h_flip else col) * 8, ((h - 1 - row) if v_flip else row) * 8))
            self._piece_pics[key] = pic
        return pic

    def sprite(self, label, frame, art):
        """[(picture, x, y)]: the pieces of frame `frame` of the mapping `label`, with the art word added to every tile word (add.w a3,d0)."""
        key = (label, frame, art)
        pieces = self._cell_pics.get(key)
        if pieces is None:
            frames = self.data.maps.get(label, [])
            pieces = []
            if 0 <= frame < len(frames):
                for (y, size, word, x) in frames[frame]:
                    pieces.append((self.piece(size, (word + art) & 0xFFFF), x, y))
            self._cell_pics[key] = pieces
        return pieces

    def draw_cells(self, stage, target):
        """S1SS_ShowLayout: every cell of the maze near Sonic is put where the angle turns it to.  Cell (row, column) is at (column * 24 - 20,
        row * 24 - 68) in the maze, Sonic is at (x, y) there; the offset between them is turned by the angle and added to the middle of the
        screen.  (The asm adds up (cos * x - sin * y) in a long and shifts it right by 8: the same number.)"""
        sin, cos = m68k.calc_sine(stage.angle >> 8)
        sx, sy = stage.x, stage.y
        cx, cy = stage.centre
        row_s, col_s = (sy + 0x44) // S.CELL, (sx + 0x14) // S.CELL
        w, h = self.width, self.height
        found = []
        for row in range(max(0, row_s - CELL_RANGE), min(S.MAP_W, row_s + CELL_RANGE + 1)):
            base = row * S.MAP_W
            for col in range(max(0, col_s - CELL_RANGE), min(S.MAP_W, col_s + CELL_RANGE + 1)):
                v = stage.cells[base + col]
                if v == 0 or v > 0x4E:
                    continue
                dx = col * S.CELL - 0x14 - sx
                dy = row * S.CELL - 0x44 - sy
                px = cx + ((cos * dx - sin * dy) >> 8)
                py = cy + ((sin * dx + cos * dy) >> 8)
                if -16 <= px < w + 16 and -16 <= py < h + 16:                   # (the asm: $70 <= x + $120 < $1D0 and the same for y)
                    found.append((v, px, py))
        self.drawn_cells = len(found)
        for v, px, py in reversed(found):                                      # the sprite list's first sprite is on top: draw the last first
            label = stage.item_map[v]
            if label is None:
                continue
            for pic, x, y in self.sprite(label, stage.item_frame[v], stage.item_art[v]):
                target.blit(pic, (px + x, py + y))

    def draw_sonic(self, stage, target):
        """Sonic is always in the middle, rolling.  (Facing: status bit 0.)  The frame is the roll animation's, counted by Sonic_Animate's timer."""
        if self.sonic_sheet is None or not self.roll_frames:
            return
        cx, cy = stage.centre
        name = self.roll_frames[stage.roll_count % len(self.roll_frames)]
        self.sonic_sheet.draw(target, name, cx, cy, flip_x=bool(stage.status & 1))

    # ------------------------------------------------------------------------------------------------------------------------------------
    # the whole picture
    # ------------------------------------------------------------------------------------------------------------------------------------
    def draw(self, stage, surface=None):
        """One picture of the stage, on `surface` (or on the view's own `scene`, which is returned)."""
        target = self.scene if surface is None else surface
        self.set_palette(stage.palette, stage.palette_version)
        if stage.cage is not None and stage.cage.machine.updates:                  # the slot machine redrew a reel (its DMA)
            for first, raw in stage.cage.machine.updates.items():
                self.set_tiles(first, decode_tiles(raw))
            stage.cage.machine.updates.clear()
        target.fill(self.backdrop)
        data = self.data
        self.draw_layer(target, data.bg, stage.bg_x, stage.bg_y)                  # plane B
        self.draw_layer(target, data.fg, stage.fg_x, stage.fg_y)                  # plane A: its layout's middle ($580, $580) is where the cage is
        self.draw_cells(stage, target)                                            # sprites, last in the list = at the back
        if stage.cage is not None:
            stage.cage.draw_behind(self, target, stage)                           # the payout rings and spikes (priority queue 4)
        self.draw_sonic(stage, target)
        if stage.cage is not None:
            stage.cage.draw(self, target, stage)                                  # the cage (priority queue 1): in front of Sonic
        self.draw_layer(target, data.bg, stage.bg_x, stage.bg_y, high=True)
        self.draw_layer(target, data.fg, stage.fg_x, stage.fg_y, high=True)
        return target
