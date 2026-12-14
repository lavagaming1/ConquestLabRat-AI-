"""Animated level tiles - the running sand of Arid Valley.

On the Mega Drive a zone has a list of animation scripts (`Animated_AVZ` in s2.asm).  Every frame the routine
`Dynamic_Normal` (s2.asm ~77179) walks that list, and a script that has waited long enough copies its next picture into
a few tiles of VRAM.  The level's own Tiles.bin only holds a placeholder (a purple grid) for those tiles: what you see
in the game is whatever the script copied there last.

        zoneanimdecl 3, ArtUnc_AVZQuicksand, ArtTile_ArtUnc_AVZQuicksand, 4, $C
        dc.b 0, $C, $18, $24

reads: "wait 3 (so every picture lasts 4 frames); the art is `Sand Showers from AVZUnc.bin`; copy it to tile $2F;
there are 4 pictures; each is $C = 12 tiles long; picture n starts at tile 0, $C, $18, $24 of the art".

Here a script is a small object that only knows its pictures.  Which picture is showing is worked out from the number
of frames since the level started (`World.anim_ticks`), and nothing is stored: the debug rewind, a restarted level and
a screenshot taken at frame N all show the right picture without any extra bookkeeping.

(Not ported: the second kind of script, with a different duration for every picture - Arid Valley does not use it.)
"""


class TileScript:
    """One `zoneanimdecl` line.

    first_tile  the number of the first tile the pictures replace (VRAM tile $2F for the sand)
    duration    the asm's "wait" value: a picture stays for duration + 1 frames
    pictures    [[tile, tile, ...], ...]  every tile is 64 palette numbers (0-15), like Level.tiles
    """

    def __init__(self, first_tile, duration, pictures):
        assert pictures and all(len(p) == len(pictures[0]) for p in pictures), "all pictures must be the same size"
        self.first_tile = first_tile
        self.duration = duration
        self.pictures = pictures

    @property
    def numbers(self):
        """The tile numbers this script replaces."""
        return range(self.first_tile, self.first_tile + len(self.pictures[0]))

    def picture_at(self, ticks):
        """Which picture is showing after `ticks` frames of the level (0 before the first frame).

        The asm: the counters start at 0, so the very first call notices "time is up" at once and copies picture 0;
        after that the counter is reloaded with `duration` and counts down once per call, so the next copy is
        duration + 1 calls later:  call 1 -> picture 0, call 5 -> picture 1, call 9 -> 2, call 13 -> 3, call 17 -> 0 ..."""
        if ticks < 1:
            return 0
        return ((ticks - 1) // (self.duration + 1)) % len(self.pictures)

    def tiles_at(self, ticks):
        """{tile number: 64 palette numbers} for the tiles this script owns, at that frame."""
        return {self.first_tile + i: px for i, px in enumerate(self.pictures[self.picture_at(ticks)])}


def state_at(scripts, ticks):
    """A small value that changes exactly when something in the picture of the level changes."""
    return tuple(s.picture_at(ticks) for s in scripts)


def tiles_at(scripts, ticks):
    """{tile number: 64 palette numbers} for every animated tile of the level, at that frame."""
    out = {}
    for s in scripts:
        out.update(s.tiles_at(ticks))
    return out
