"""The data of the special stage: what tools/export_special_stage.py wrote into data/ss/ (the stage mazes, the art, the item table, the sprite
mappings, the palette and the little level of the slot machine and the sky).

    data = SpecialData(folder)           folder = data/ss
    data.stages[1]                       the maze (4096 bytes = 64 x 64 cells; the ROM loads the one at index 1 every time, see stage.py)
    data.tiles[n]                        the 64 pixels (0-15) of VDP tile number n - one table for everything the stage draws, like the VRAM
    data.items[v]                        what cell value v looks like: {"map": label, "frame": number, "art": tile word}  (v = 1 ... $4D)
    data.maps[label][frame]              the pieces of a sprite frame: [(y, size, tile word, x), ...]
    data.slot_tables                     the slot machine's tables: pay (what each picture pays), picks (the results that come up more often than
                                         chance), reel1 / reel2 / reel3 (which picture each of a reel's 8 places shows)
    data.slot_pictures                   the 8 pictures of the reels, 16 tiles each, as the ROM keeps them (4 bits a pixel, a tile column after another)
    data.palette                         the 64 colour words of the four palette lines (Genesis $0BGR)

Reading is all it does - nothing here changes while the stage runs (the stage copies what it changes).
"""
import json
import os
import struct

from engine import level as L

BLANK_TILE = bytes(64)
VRAM_TILES = 0x800                 # a tile number is 11 bits


class SpecialDataError(Exception):
    pass


class SpecialData:
    def __init__(self, folder):
        self.folder = folder
        try:
            with open(os.path.join(folder, "special.json"), "r", encoding="utf-8") as fh:
                info = json.load(fh)
        except OSError as exc:
            raise SpecialDataError("the special stage data is missing (%s) - run  python tools/export_special_stage.py <Conquest folder>" % exc)
        self.info = info

        def read(name):
            with open(os.path.join(folder, name), "rb") as fh:
                return fh.read()

        self.stages = [read(name) for name in info["stages"]]
        for n, maze in enumerate(self.stages):
            if len(maze) != 0x1000:
                raise SpecialDataError("%s is %d bytes, a maze has 4096" % (info["stages"][n], len(maze)))

        # the "VRAM": one list of tiles for the walls, the items, the machine and the sky alike
        self.tiles = [BLANK_TILE] * VRAM_TILES
        for art in info["art"]:
            self.put_tiles(art["tile"], read(art["file"]))
        self.put_tiles(info["emeralds"]["tile"], read(info["emeralds"]["file"]))
        self.slot_pictures = read(info["slot_pictures"]["file"])         # the reel pictures: 8 of them, 16 tiles (512 bytes) each
        self.slot_picture_tiles = list(info["slot_pictures"]["tiles"])   # where the three reels' pictures go (tiles 1, $11, $21)
        slots = info["slots_level"]
        self.put_tiles(0, read(slots["tiles"]))
        self.put_tiles(slots["bg_tile"], read(slots["tiles_bg"]))
        for first in self.slot_picture_tiles:                            # SpecialStage: three DMAs of the first picture, one into each reel's tiles - AFTER the level's
            self.put_tiles(first, self.slot_pictures[:0x200])            # own art (which has tiles 1 - $30 too: they are the windows the reels are drawn into)
        self.blocks = L.read_blocks(read(slots["blocks"]))
        self.chunks = L.read_chunks(read(slots["chunks"]))
        self.fg, self.bg = L.read_layout(read(slots["layout"]))

        raw = read(info["palette"])
        self.palette = [w for (w,) in struct.iter_unpack(">H", raw[: len(raw) & ~1])]
        if len(self.palette) < 64:
            raise SpecialDataError("the special stage palette has %d colours, it needs 64" % len(self.palette))

        self.items = [dict(item) for item in info["items"]]
        self.maps = {label: [[tuple(piece) for piece in frame] for frame in frames] for label, frames in info["maps"].items()}
        self.start_locations = [tuple(p) for p in info["start_locations"]]
        self.slot_machine_locations = [tuple(p) for p in info["slot_machine_locations"]]
        self.wall_palette_rows = list(info["wall_palette_rows"])
        self.slot_tables = {name: list(values) for name, values in info["slot_tables"].items()}      # the slot machine's pay, picks, reel1 / 2 / 3

    def put_tiles(self, first, raw):
        """Writes the tiles of an art file into the VRAM table, from tile number `first` on."""
        tiles = L.decode_tiles(raw)
        if first + len(tiles) > VRAM_TILES:
            raise SpecialDataError("art that starts at tile $%X and has %d tiles does not fit in the VRAM ($%X tiles)" % (first, len(tiles), VRAM_TILES))
        self.tiles[first:first + len(tiles)] = tiles


_cache = {}


def load(folder):
    """SpecialData for `folder`, read once."""
    folder = os.path.abspath(folder)
    if folder not in _cache:
        _cache[folder] = SpecialData(folder)
    return _cache[folder]
