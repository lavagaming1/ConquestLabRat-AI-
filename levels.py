"""The zone table, and which files make up each act - the Python version of S3KLVL.ini and of the asm's zone tables
(StartLocations_S3K, LevelSizeArryForS3K, Offs_BackgroundInit, Offs_BackgroundEvent ... each of them one row per zone and act).

    ZONES   a list of zones.  The PLACE in the list is the zone number (Current_Zone): Arid Valley is zone 0 ($00), the last of the 24 zones that
            come with the engine is zone 23 ($17).  Every zone has a key (a short name), a name, and a list of acts: the place in that list is
            the act (1, 2 ...).
    LEVELS  made from ZONES at the bottom of this file ({"avz1": ..., "scroll1": ...}: zone key + act number); it is what the rest of the game reads.

Play one with   python main.py --zone 1  --act 1   (a zone number - 7, $07 or 0x07 - or key; --act left out = 1),  or  python main.py --level scroll1,
and  python main.py --list  prints the table.  README.md: "Zones, acts and scroll codes" says how to add a zone.

EVERY ZONE HAS ITS OWN FOLDER in data/ (data/avz/, data/scroll/, data/alpha/ ...) with the same file names - Tiles.bin, Blocks.unc, Chunks.unc,
Layout.bin, Palette.bin, Objects.bin, Rings.bin ... - and an S3KLVL.ini, so the level editor lists the zone and your object editor opens its
Objects.bin without ever touching another zone.  Zones 4 - 23 are flat test floors you can turn into real levels (tools/make_zone.py makes such a folder).

Every act is a dict like a section of S3KLVL.ini: the files, where Sonic starts, the camera limits, the music and the scroll codes of the background.
All paths are relative to the `data` folder.  If you re-export a level with SonLVL, copy the new .bin / .unc files over the ones in data/avz/ and the
game picks them up.  Nothing else has to change.
"""
from engine import zones

DATA_ROOT = "data"

# Where tools/level_editor.py saves your edited copies of the level files - under the same names as in data/ (data_custom/avz/Tiles.bin
# is used instead of data/avz/Tiles.bin).  Nothing in data/ is ever changed by the editor.
CUSTOM_ROOT = "data_custom"

# The three collision files are shared by the whole hack.  For Arid Valley the engine
# picks them in GetLevelCollsionArray (s2.asm ~8215):  AVZ -> "Sonic2CollsionSets", i.e.
# ColArray / ColArray2 / ColCurveMap from the collision/ folder - NOT the Collision.bin
# that sits next to the level in SonLVL.  (They agree for every collision index Act 1 uses.)
COLLISION_FILES = {
    "colarr1": "collision/Collision array 1.bin",            # heights  (ColArray)
    "colarr2": "collision/Collision array 2.bin",            # widths   (ColArray2)
    "angles": "collision/Curve and resistance mapping.bin",  # angles   (ColCurveMap)
}

# ==================================================================================================================================
# ZONE 0: ARID VALLEY
# ==================================================================================================================================
AVZ_ACT1 = dict(
    COLLISION_FILES,
    name="Arid Valley Zone Act 1",
    # The scroll codes of this stage: a TABLE, numbered 0, 1, 2 ... (engine/background.py says what each name is).  Number 0 runs when the stage
    # starts (background_start= picks another).  Number 1 is the second branch of SwScrl_AVZ, the one for CurrentIndoorSection <> 0: nothing in the
    # level switches to it yet (the cave is not in this port), but the debug mode's B key shows it, and  world.set_background(1)  is the line the
    # cave door will use.  background_regions=[(x_from, x_to, code), ...] would switch by the camera's x (the test zone "scroll" does).
    backgrounds=["avz", "avz_indoor"],
    music="MusicAVZ",                   # PlayGameMusic: AVZ1BGMInfo (s2.asm ~7928).  (the cave section: MusicAVZ11)
    tiles="avz/Tiles.bin",              # KosinskiM compressed
    blocks="avz/Blocks.unc",
    chunks="avz/Chunks.unc",
    layout="avz/Layout.bin",
    palette="avz/Palette.bin",
    night_palette="avz/PaletteNightBoss.bin",     # what the Sonic 4 boss event loads over the whole palette
    objects="avz/Objects.bin",          # the 8-byte-per-object file of your object editor (ObjEditorFinal.py): README.md "The object file"
    rings="avz/Rings.bin",
    colind="avz/IndexesSKAct1.bin",     # per block: primary byte, secondary byte (interleaved)
    # the sand of the quicksand pits: Animated_AVZ (s2.asm ~77431), run by Dynamic_Normal every frame.
    #   zoneanimdecl 3, ArtUnc_AVZQuicksand, ArtTile_ArtUnc_AVZQuicksand, 4, $C   +   dc.b 0, $C, $18, $24
    #   (duration 3 = a picture lasts 4 frames; art copied to tile $2F; 4 pictures of $C = 12 tiles)
    animated_tiles=[
        dict(art="avz/Sand Showers from AVZUnc.bin", first_tile=0x2F, tiles=0xC, duration=3,
             offsets=(0, 0xC, 0x18, 0x24)),
    ],
    start=(0x2A8, 0x0CC),               # StartLocations_S3K (s2.asm ~16172)
    # level_size: x min, x max, y min, y max  (LevelSizeArryForS3K, s2.asm ~16038)
    level_size=(0x0, 0x6000, 0x0, 0x1200),
    # SECTIONS: other parts of this act that the game switches to while the zone and the act stay the same - the asm's CurrentIndoorSection.
    # The door of this level (object $1B, subtype $01) asks for section 2: the cave.  A section is this act with the lines of its dict put over it
    # (engine/zones.py: LEVELS["avz1s2"] is the finished level; the level select lists it after the act).  What the cave changes:
    #   layout / palette / objects / rings   LayoutSec2.bin, PaletteNight.bin, Objects1.1.bin, RingsSec1.bin
    #                                        (SegmentsListAVZ[1], LevelCustomPalLoad = PalleteAVZCave, OffIndoorSelections[1], OffIndoorSelectionsRings[1])
    #   start                                IntriorPositions: ($2A0, $0EC)
    #   music                                (nothing here: Level_PlayBgm swaps MusicAVZ11 in by itself when the section starts - the world's
    #                                        `indoor_section` is not 0 - and the original brings the OUTDOOR song back when a power-up's song
    #                                        ends inside the cave.  This port copies that.  Write music="MusicAVZ11" below if you want the
    #                                        cave's song to be the level's song for good.)
    #   player_max_y                         PlayerMaxYBounds = $818: Sonic dies below this line (AVZBackgroundInit)
    #   backgrounds                          the "avz_indoor" code only (SwScrl_AVZ's second branch)
    #   theme                                "cave": the sprites are drawn with the cave's palette (engine/sprites.py)
    sections={
        2: dict(
            name="Arid Valley Zone Act 1 - Cave",
            layout="avz/LayoutSec2.bin",
            palette="avz/PaletteNight.bin",
            objects="avz/Objects1.1.bin",
            rings="avz/RingsSec1.bin",
            start=(0x2A0, 0x0EC),
            player_max_y=0x818,
            backgrounds=["avz_indoor"],
            theme="cave",
        ),
    },
)

# ----------------------------------------------------------------------------------------------------------------------------------
# ACT 2 of Arid Valley (the asm's AridValley_zone_act_2 = $0701).  It is a level that LOOPS UPWARDS and Sonic is carried through it in "tunnel mode":
#
#   wrap_height=0x800      the level loops vertically every $800 = 16 chunk rows.  The asm's AVZBackgroundInit (and GHZScreenInit) set three numbers when
#                          Current_Act <> 0 - Screen_Y_wrap_value $7FF, Camera_Y_pos_mask $7F0, Layout_row_index_mask $3C - and this one line is all three
#                          (height - 1, that without its low 4 bits, and the number of rows - 1 times 4).  It has to be a power of two from $400 to $8000.
#                          The camera, the collision, the drawing of the tiles, of the rings and of every object wrap with it; an act without this line
#                          has Screen_Y_wrap_value = -1 (LevelSizeLoad): nothing wraps.  The camera also has to be allowed to go up to -$100
#                          (level_size's third number): that is how the asm's ScrollVerti knows the level wraps.
#   tunnel_start=(0xC0, 0x5E0)   Sonic is the tunnel Sonic (SpawnLevelMainSprites_SpawnPlayers -> LevelTunnelModePlayers: Obj_SonicinTunnel at this place):
#                          he rises 2 pixels a frame by himself and follows a wall to his left or to his right (game/sonic_tunnel.py says how).
#                          start=(0x30, 0x10) is still where the CAMERA is put first, like in the asm (StartLocations_S3K).
#   music="MusicAVZ2", the palette, the tiles, the blocks, the chunks, the layout, the objects, the rings and the collision index are the ones named
#          "Act 2 ..." in data/avz/; the collision shapes are the same three files as act 1's.
# ----------------------------------------------------------------------------------------------------------------------------------
AVZ_ACT2 = dict(
    COLLISION_FILES,
    name="Arid Valley Zone Act 2",
    backgrounds=["avz"],                # SwScrl_AVZ: the same routine in both acts (AVZBackgroundInit only differs in the wrap numbers)
    music="MusicAVZ2",                  # AVZ2BGMInfo (s2.asm ~7933)
    tiles="avz/Act 2 Tiles.bin",
    blocks="avz/Act 2 Blocks.unc",
    chunks="avz/Act 2 Chunks.unc",      # 250 chunks; the layout names chunk numbers up to 303 (the game draws those as chunk 0 and says so: Level._cover_missing_chunks)
    layout="avz/Act 2 Layout.bin",      # 112 x 20 chunks; only the first 16 rows are ever seen (Layout_row_index_mask $3C)
    palette="avz/PaletteAct2.bin",      # the same as act 1's apart from colour 0 of lines 0 and 1: black instead of brown
    objects="avz/Act 2 Objects.bin",
    rings="avz/Act 2 Rings.bin",
    colind="avz/IndexesSKAct2.bin",
    animated_tiles=AVZ_ACT1["animated_tiles"],      # Animated_AVZ is the table entry of both acts
    start=(0x30, 0x10),                 # StartLocations_S3K: where the camera is first put
    level_size=(0x0, 0x6000, -0x100, 0x680),        # LevelSizeArryForS3K (the -$100 is what makes the camera wrap)
    wrap_height=0x800,
    tunnel_start=(0xC0, 0x5E0),
)

# ==================================================================================================================================
# THE FOLDER OF A ZONE.  Zone 0 reads data/avz/.  Every other zone reads data/<its key>/ - the same file names as in data/avz/, so the level editor,
# your object editor and the game all find the files of a zone in ONE folder that belongs to it.  zone_act() writes the act dict that reads such a
# folder; tools/make_zone.py makes the folder.
# ==================================================================================================================================
FILE_KEYS = ("tiles", "blocks", "chunks", "layout", "palette", "night_palette", "objects", "rings", "colind")      # the lines of an act that name a file


def in_folder(folder, path):
    """"avz/Tiles.bin" -> "<folder>/Tiles.bin": the same file in another zone's folder."""
    return folder + "/" + path.split("/", 1)[1]


def zone_act(folder, **changes):
    """Act 1 of Arid Valley with every file taken from data/<folder>/ instead of data/avz/, and `changes` on top of it:
            zone_act("xyz", name="Xyz Zone Act 1", start=(0x100, 0x200))
    is a copy of AVZ_ACT1 with those two lines different and the files of data/xyz/.  (name=..., start=... are keyword arguments: `changes`
    collects them in a dict, and the last line puts them over the copy - any line of an act can be changed this way.)"""
    act = dict(AVZ_ACT1)
    act.pop("name", None)                           # (Arid Valley's name is not this act's: without name=... the act is called "<zone name> Act <n>", see engine/zones.py)
    act.pop("sections", None)                       # (the cave's files are in data/avz/ only: a test zone has the outdoor part, its door says "no cave here")
    for key in FILE_KEYS:
        act[key] = in_folder(folder, AVZ_ACT1[key])
    act["animated_tiles"] = [dict(a, art=in_folder(folder, a["art"])) for a in AVZ_ACT1["animated_tiles"]]
    act.update(changes)
    return act


def flat_act(folder, columns=64, **changes):
    """A FLAT test level in data/<folder>/ (tools/make_zone.py writes its layout: a floor `columns` chunks wide, 128 pixels each): Sonic starts above
    the floor, the camera stops at the end of the floor, ten rings, no objects.  `changes` are lines of the act to change, like in zone_act()."""
    act = zone_act(folder, backgrounds=["avz", "locked"], start=(0x100, 0x1C0), level_size=(0x0, columns * 128, 0x0, 0x1A0))
    act.update(changes)
    return act


def flat_zone(key, name, columns=64, **changes):
    """One row of ZONES for a flat test zone: its folder is data/<key>/ and it has one act."""
    return dict(key=key, name=name, acts=[flat_act(key, columns, **changes)])


# ==================================================================================================================================
# THE TEST ZONES 1, 2 and 3: they exist to try the table out.  Play them with   python main.py --zone 1   (or 2, 3)  or   --list.
# Each has its own folder (data/scroll/, data/acts/, data/sandbox/); zones 1 and 2 start as a copy of the whole Arid Valley level.
# ==================================================================================================================================

# Zone 1: several scroll codes in one stage.  The camera's x picks the code (background_regions), the debug mode's B key picks it by hand.
SCROLL_TEST_ACT1 = zone_act(
    "scroll",
    name="Test Zone 1 - scroll codes",
    backgrounds=["avz", "avz_indoor", "locked", "drift"],           # numbers 0, 1, 2, 3
    background_start=0,
    background_regions=[                                            # (camera x from, camera x to, code number)
        (0x0000, 0x0600, 0),                                        #   outdoors
        (0x0600, 0x0C00, 1),                                        #   the indoor branch: the upper bands stand still
        (0x0C00, 0x1200, 2),                                        #   "locked": no parallax
        (0x1200, 0x1800, 3),                                        #   "drift": every band slides by itself
        (0x1800, 0x6000, 0),                                        #   outdoors again
    ],
)

# Zone 2: two acts of one zone that differ in their rows of the table: where Sonic starts, how far the camera may go, the music, the scroll code.
# (Both read the same folder, data/acts/: they share one layout.  A zone whose acts have different layouts lists different files in each act.)
ACTS_TEST_ACT1 = zone_act(
    "acts",
    name="Test Zone 2 - act 1 (a short level)",
    level_size=(0x0, 0x1800, 0x0, 0x1200),                         # the camera stops at x = $1800
)
ACTS_TEST_ACT2 = zone_act(
    "acts",
    name="Test Zone 2 - act 2 (the far end)",
    start=(0x1A40, 0x150),
    music="MusicAVZ11",                                             # another song
    backgrounds=["drift"],                                          # a stage with ONE scroll code that is not the avz one
)

# Zone 3: a flat floor with ten rings - a place to try things on.  Press F1, Tab to the PLACE tool, put objects in, Ctrl+S: data/sandbox/Objects.edited.bin
# is a file your object editor opens.
SANDBOX_ACT1 = flat_act("sandbox", name="Test Zone 3 - sandbox")

# ==================================================================================================================================
# THE TABLE.  The place in the list is the zone number.  Zones 4 - 23 ($04 - $17) are flat test floors, each in its own folder (data/alpha/ ...):
# edit them into real levels whenever you like - change the row (key, name, an act written with zone_act()) and the files in the folder.
# To add a zone: python tools/make_zone.py KEY "Name"   makes the folder in data/ and prints the row; paste it at the END of the list (the numbers
# of the zones above do not change).
# ==================================================================================================================================
ZONES = [
    dict(key="avz", name="Arid Valley Zone", acts=[AVZ_ACT1, AVZ_ACT2]),                              # zone 0   ($00)
    dict(key="scroll", name="Test Zone 1 - scroll codes", acts=[SCROLL_TEST_ACT1]),                   # zone 1   ($01)
    dict(key="acts", name="Test Zone 2 - two acts", acts=[ACTS_TEST_ACT1, ACTS_TEST_ACT2]),           # zone 2   ($02)
    dict(key="sandbox", name="Test Zone 3 - sandbox", acts=[SANDBOX_ACT1]),                           # zone 3   ($03)
    flat_zone("alpha", "Test Zone Alpha"),                                                            # zone 4   ($04)
    flat_zone("bravo", "Test Zone Bravo"),                                                            # zone 5   ($05)
    flat_zone("charlie", "Test Zone Charlie"),                                                        # zone 6   ($06)
    flat_zone("delta", "Test Zone Delta"),                                                            # zone 7   ($07)
    flat_zone("echo", "Test Zone Echo"),                                                              # zone 8   ($08)
    flat_zone("foxtrot", "Test Zone Foxtrot"),                                                        # zone 9   ($09)
    flat_zone("golf", "Test Zone Golf"),                                                              # zone 10   ($0A)
    flat_zone("hotel", "Test Zone Hotel"),                                                            # zone 11   ($0B)
    flat_zone("india", "Test Zone India"),                                                            # zone 12   ($0C)
    flat_zone("juliet", "Test Zone Juliet"),                                                          # zone 13   ($0D)
    flat_zone("kilo", "Test Zone Kilo"),                                                              # zone 14   ($0E)
    flat_zone("lima", "Test Zone Lima"),                                                              # zone 15   ($0F)
    flat_zone("mike", "Test Zone Mike"),                                                              # zone 16   ($10)
    flat_zone("november", "Test Zone November"),                                                      # zone 17   ($11)
    flat_zone("oscar", "Test Zone Oscar"),                                                            # zone 18   ($12)
    flat_zone("papa", "Test Zone Papa"),                                                              # zone 19   ($13)
    flat_zone("quebec", "Test Zone Quebec"),                                                          # zone 20   ($14)
    flat_zone("romeo", "Test Zone Romeo"),                                                            # zone 21   ($15)
    flat_zone("sierra", "Test Zone Sierra"),                                                          # zone 22   ($16)
    flat_zone("tango", "Test Zone Tango"),                                                            # zone 23   ($17)
]

LEVELS = zones.build_levels(ZONES)          # {"avz1": ..., "scroll1": ..., "acts1": ..., "acts2": ..., "sandbox1": ..., "alpha1": ...}: what the rest of the game reads
