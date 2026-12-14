"""The background scrolls: the Arid Valley one is a port of SwScrl_AVZ (s2.asm ~9183), and the scroll codes of your other zones go in this file too.

The background is cut into horizontal bands.  Every band scrolls sideways at its own speed,
which gives the sense of depth.  `ROW_HEIGHTS` is SwScrl_AVZ_RowHeights, and `speeds()` is the
block of `asr.w #n,d4` lines that fills HScroll_table.

A scroll code is a small class with three methods - the three things the background code of a zone does in the asm:

    reset(cam_y)              AVZBackgroundInit: place the background for a camera that has just appeared at cam_y
    update(cam_y_diff)        SwScrl_AVZ, once per frame (the asm calls it from DeformBgLayer): move the background
    strips(cam_x, screen_h)   the HScroll table: what to draw, top to bottom

and, when it matters, a fourth:

    inherit(old, cam_y)       the stage changes its scroll code while it runs (World.set_background): `old` was running until now.
                              Without this method the new code gets reset(cam_y), like the asm's BackgroundInit does.

`@register_background("avz")` above the class gives it a name.  A STAGE (an act of a zone in levels.py) has a table of scroll codes, numbered 0, 1, 2 ...:

    backgrounds=["avz", "avz_indoor", "drift"]        the table: number 0 is "avz", number 1 "avz_indoor" ...
    background_start=0                                which one runs when the stage starts (a number or a name; left out = number 0)
    background_regions=[(0x1000, 0x2000, 1), ...]     optional: the moment the camera's x ENTERS a row's range, that code starts to run

and the game can change it at any time: `world.set_background(1)` (or by name), the debug mode's B key.  `ScrollCodes` below reads those three keys
(an older  background="avz"  with one name is still understood: a table of one code).

The codes that are in this file:  "avz" = SwScrl_AVZ outdoors,  "avz_indoor" = the same routine for CurrentIndoorSection <> 0 (the second branch
of SwScrl_AVZ),  "locked" = no parallax at all,  "drift" = every band slides by itself (an example of a code of your own, see the end of the file).

This file has no pygame in it: `strips()` only says *what* to draw (which lines of the
background, at which screen line, shifted by how much).  engine/graphics.py's picture is
cut up and drawn by main.py.
"""

# SwScrl_AVZ_RowHeights (the outdoor version; the indoor section uses other speeds)
ROW_HEIGHTS = [0x60,        # sun / moon
               0x08, 0x08,  # clouds (they drift by themselves)
               0x40,        # buildings
               0x10, 0x14, 0x14,   # sand near the fence
               0x40,        # fence
               0x38,        # triangular clay
               0x28,        # metal things
               0x08,        # distant pixels
               0x10, 0x10,  # mine pipes, rocks
               0x20,        # larger rail
               0x60,        # second triangular clay
               0x80,        # cacti (moves 1:1 with the foreground)
               0x80]        # the plain brown fill below

BG_Y_LIMIT = 0x1A0          # "cmpi.w #$1A0,Camera_BG_Y_pos"


def asr(value, n):
    """Arithmetic shift right, like the 68000's asr (rounds toward minus infinity)."""
    return value >> n


BACKGROUNDS = {}                    # name -> class: what  background="..."  in a level of levels.py can say


def register_background(name):
    """`@register_background("avz")` above a class: levels.py can then say  background="avz"  (like `@register(0x1A)` for an object)."""
    def add(cls):
        BACKGROUNDS[name] = cls
        return cls
    return add


def make_background(name):
    """A new background of the kind `name` (the world makes one at every level start).  An unknown name says which names there are."""
    if name not in BACKGROUNDS:
        raise ValueError("levels.py asks for background=%r, but the backgrounds are: %s" % (name, ", ".join(sorted(BACKGROUNDS)) or "(none)"))
    return BACKGROUNDS[name]()


@register_background("avz")
class AvzBackground:
    """SwScrl_AVZ for CurrentIndoorSection = 0 (outdoors).  A scroll code of your own can be a copy of this class with other numbers:
    `ROW_HEIGHTS` (how the picture of the background is cut into bands) and `speeds()` (how fast each band moves) are the two
    things that make a zone's background look the way it does."""

    ROW_HEIGHTS = ROW_HEIGHTS       # (a class variable: a subclass for another background picture says  ROW_HEIGHTS = [...]  itself)
    BG_Y_LIMIT = BG_Y_LIMIT

    def __init__(self):
        self.bg_y16 = 0              # Camera_BG_Y_pos: a long, pixels in the high word
        self.cloud1 = 0              # BGCloudVelType1: a long, pixels in the high word
        self.cloud2 = 0              # BGCloudVelType2

    # ---- AVZBackgroundInit ---------------------------------------------------------------
    def reset(self, cam_y):
        """Place the background for a camera that has just appeared at cam_y."""
        d0 = cam_y >> 2
        d0 -= d0 >> 2                # 1/4 - 1/16 = 3/16
        self.bg_y16 = (d0 + 1) << 16
        self.cloud1 = self.cloud2 = 0

    def inherit(self, old, cam_y):
        """The stage switched to this scroll code while it was running (World.set_background).  The asm has ONE routine whose
        indoor branch is taken when CurrentIndoorSection changes, so the picture does not jump: a code of this family carries on
        with the position and the clouds of the one before it.  Anything else (another kind of background) starts like a new
        level: reset()."""
        if isinstance(old, AvzBackground):
            self.bg_y16, self.cloud1, self.cloud2 = old.bg_y16, old.cloud1, old.cloud2
        else:
            self.reset(cam_y)

    # ---- one frame of SwScrl_AVZ ----------------------------------------------------------
    def update(self, cam_y_diff):
        """cam_y_diff = how far the camera moved down this frame, in 8.8 fixed point (256 = one pixel):
        the value the camera object keeps in `y_diff` (the asm's Camera_Y_pos_diff)."""
        # the background moves 3/16 as far as the camera:  (diff << 8) * 3/16  in 16.16 fixed point
        step = cam_y_diff * 48
        new_y = self.bg_y16 + step
        if ((new_y >> 16) & 0xFFFF) < self.BG_Y_LIMIT:    # unsigned compare, like `blo`
            self.bg_y16 = new_y
        self.cloud1 += 0x1800                        # the two cloud rows drift at different speeds
        self.cloud2 += 0x800

    @property
    def bg_y(self):
        return (self.bg_y16 >> 16) & 0xFFFF

    def speeds(self, cam_x):
        """The sideways offset of each band, same order as ROW_HEIGHTS (outdoors: the `.NotIndoors` half of SwScrl_AVZ)."""
        cloud1 = (self.cloud1 >> 16) & 0xFFFF
        cloud2 = (self.cloud2 >> 16) & 0xFFFF
        near = [asr(cam_x, 7), asr(cam_x, 6), asr(cam_x, 5), asr(cam_x, 4), asr(cam_x, 3), asr(cam_x, 2)]
        return ([0, cloud1, cloud2]
                + near                       # buildings, 3 sand rows, fence, triangular clay
                + near                       # metal things ... second triangular clay (same speeds again)
                + [cam_x, 0])                # cacti: full camera speed; the last fill band

    def strips(self, cam_x, screen_h):
        """Which pieces of the background to draw, top to bottom.

        Returns a list of (screen_y, plane_y, height, x_offset): copy `height` lines that start at
        line `plane_y` of the background picture to screen line `screen_y`, taking the picture
        `x_offset` pixels to the right (it wraps around at the picture's width)."""
        speeds = self.speeds(cam_x)
        out = []
        plane_y = self.bg_y
        # find the band that contains the first visible line (the .findTopRowLoop_AVZ loop)
        heights = self.ROW_HEIGHTS
        top = 0
        band = 0
        while band < len(heights) - 1 and plane_y >= top + heights[band]:
            top += heights[band]
            band += 1
        screen_y = 0
        line = plane_y
        while screen_y < screen_h:
            band_end = top + heights[band] if band < len(heights) - 1 else 1 << 30
            height = min(band_end - line, screen_h - screen_y)
            out.append((screen_y, line, height, speeds[band]))
            screen_y += height
            line += height
            if line >= band_end:
                top = band_end
                band = min(band + 1, len(heights) - 1)
        return out


@register_background("avz_indoor")
class AvzIndoorBackground(AvzBackground):
    """SwScrl_AVZ for CurrentIndoorSection <> 0: the `tst.b CurrentIndoorSection / beq.s .NotIndoors` branch.  Nothing in the upper part of the
    picture moves (sun, both cloud rows, buildings, the three sand rows, fence, triangular clay: `moveq #0,d5 / move.w d5,(a2)+` six times
    after the two cloud rows), the lower bands use their own, slower list of shifts (d6 >> 7, 5, 5, 4, 3, 2), and the cacti run with the camera.
    Everything else - the vertical position, AVZBackgroundInit - is the same code."""

    def speeds(self, cam_x):
        return ([0, 0, 0]                                        # sun, and the two cloud rows (not even their drift)
                + [0] * 6                                        # buildings, three sand rows, fence, triangular clay
                + [asr(cam_x, 7), asr(cam_x, 5), asr(cam_x, 5), asr(cam_x, 4), asr(cam_x, 3), asr(cam_x, 2)]
                + [cam_x, 0])                                    # cacti: full camera speed; the last fill band


@register_background("locked")
class LockedBackground(AvzBackground):
    """No parallax at all: every band moves exactly with the foreground, so the background looks like part of the level (the simplest
    scroll code there is: one line)."""

    def speeds(self, cam_x):
        return [cam_x] * len(self.ROW_HEIGHTS)


@register_background("drift")
class DriftBackground(AvzBackground):
    """AN EXAMPLE OF A CODE OF YOUR OWN: every band slides sideways by itself, a little faster each band down, and the camera adds 1/16 of
    its movement.  It shows the three things a scroll code can do:  keep numbers of its own (`slide`, one per band, 16.16 fixed point like
    the asm's BGCloudVelType1),  change them every frame (`update`, which also runs AvzBackground's own update: the vertical movement),  and
    turn them into the shift of every band (`speeds`)."""

    RATE = 0x1000                   # how far the first band slides per frame (16.16: $10000 = one pixel); band n slides n * this (band 15, the cacti: 1 pixel in 1/4 s)

    def __init__(self):
        AvzBackground.__init__(self)
        self.slide = [0] * len(self.ROW_HEIGHTS)

    def reset(self, cam_y):
        AvzBackground.reset(self, cam_y)
        self.slide = [0] * len(self.ROW_HEIGHTS)

    def update(self, cam_y_diff):
        AvzBackground.update(self, cam_y_diff)
        self.slide = [pos + self.RATE * band for band, pos in enumerate(self.slide)]

    def speeds(self, cam_x):
        return [((pos >> 16) + asr(cam_x, 4)) & 0xFFFF for pos in self.slide]


# ------------------------------------------------------------------------------------------------------------------------------
# the table of scroll codes of one stage
# ------------------------------------------------------------------------------------------------------------------------------
class ScrollCodes:
    """The scroll codes of one stage (one act of a zone in levels.py) and the rules for choosing between them.

        names     ["avz", "avz_indoor", ...]   the table: the number of a code is its place in this list
        start     the number of the code that runs when the stage starts
        regions   [(x_from, x_to, number), ...]   the moment the camera's x gets into a row's range (x_from <= x < x_to), that code starts (the
                  first row that fits wins).  It is a trigger, not a rule for every frame: inside the row the code can be changed by hand
                  (the debug mode's B key, world.set_background) and stays so until the camera enters another row.  No row fits = nothing
                  happens: the code that is running stays.

    `ScrollCodes.from_spec(spec)` reads them from the keys  backgrounds / background_start / background_regions  of a levels.py entry
    (or from  background="avz",  one name, the way earlier stages wrote it).  Wherever a code is asked for, a number or a name does."""

    def __init__(self, names, start=0, regions=()):
        names = list(names)
        if not names:
            raise ValueError("levels.py: backgrounds=[] is empty - a stage needs at least one scroll code (the backgrounds are: %s)" % ", ".join(sorted(BACKGROUNDS)))
        for name in names:
            if not isinstance(name, str) or name not in BACKGROUNDS:
                raise ValueError("levels.py asks for background=%r, but the backgrounds are: %s" % (name, ", ".join(sorted(BACKGROUNDS)) or "(none)"))
        self.names = names
        self.start = self.number(start)
        self.regions = []
        for row in regions:
            if not isinstance(row, (tuple, list)) or len(row) != 3:
                raise ValueError("levels.py: background_regions rows are (x_from, x_to, scroll code), not %r" % (row,))
            x_from, x_to, which = row
            if not all(isinstance(v, int) and not isinstance(v, bool) for v in (x_from, x_to)) or x_from >= x_to:
                raise ValueError("levels.py: background_regions row %r: x_from and x_to have to be whole numbers with x_from < x_to" % (tuple(row),))
            self.regions.append((x_from, x_to, self.number(which)))

    @classmethod
    def from_spec(cls, spec):
        if "backgrounds" in spec and "background" in spec:
            raise ValueError("levels.py: this entry has both  background=  and  backgrounds=  - write only backgrounds=[...] (background=\"avz\" is the "
                             "short way of saying backgrounds=[\"avz\"])")
        if "backgrounds" in spec:
            names = spec["backgrounds"]
            if isinstance(names, str):
                raise ValueError("levels.py: backgrounds=%r has to be a list of names, like  backgrounds=[%r]" % (names, names))
        else:
            names = [spec.get("background", "avz")]
        return cls(names, spec.get("background_start", 0), spec.get("background_regions", ()))

    def __len__(self):
        return len(self.names)

    def number(self, which):
        """The number of a code, given as a number or as a name (the first place of that name)."""
        if isinstance(which, str):
            if which not in self.names:
                raise ValueError("levels.py: the scroll code %r is not in this stage's list; the list is: %s" % (which, ", ".join(self.names)))
            return self.names.index(which)
        if isinstance(which, bool) or not isinstance(which, int) or not 0 <= which < len(self.names):
            raise ValueError("levels.py: there is no scroll code number %r in this stage - it has %d: %s" % (
                which, len(self.names), ", ".join("%d = %s" % (i, n) for i, n in enumerate(self.names))))
        return which

    def make(self, which):
        """A new background object of that code (the world makes one at every level start and every change)."""
        return make_background(self.names[self.number(which)])

    def region_row_at(self, cam_x):
        """The place in `regions` of the first row that fits this camera x, or None when no row fits."""
        for place, (x_from, x_to, _number) in enumerate(self.regions):
            if x_from <= cam_x < x_to:
                return place
        return None

    def region_at(self, cam_x):
        """The number of the code the regions ask for at this camera x, or None when no row fits."""
        place = self.region_row_at(cam_x)
        return None if place is None else self.regions[place][2]
