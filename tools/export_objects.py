"""Exports the art of the OBJECTS (rings, springs, monitors, badniks ...) from your asm project into PNG atlases.

    python tools/export_objects.py  <path to the Conquest folder>  [sheet names to export, default = all]

Every entry of SHEETS below becomes   assets/objects/<name>.png  +  assets/objects/<name>.json
(the same format the Sonic exporter writes: one picture per frame, a name instead of a frame number, so there is no
$FF frame limit and nothing has to stay in the same order as the art).

Adding the art of another object is one new entry in SHEETS - you do not need to touch any other code:

    "spring": Sheet(
        art=[("HPZ/Springs.bin", 0)],                      # art file + the tile it starts at (the mapping's tile numbers)
        maps=[Map("up", "mappings/MapNormalSprings.asm"),  # frame names become  up_0, up_1, ...
              Map("horiz", "mappings/MapHorizSprings.asm")],
        lines=(0, 1)),                                     # palette lines to bake (see below)

dplc      Map(prefix, file, dplc="...")  - the art is loaded per frame by a DPLC (the shields do this): the mapping's tile
          numbers then count the tiles the DPLC loads for that frame, not the tiles of the art file.
          `dplc_style="obj"` is the format of the generic Perform_DPLC routine (badniks use it); the default "s2" is
          the one the shields use.
          extra=[(file, tile)] adds art that is always there (the lightning shield's sparks live at tile $1F).
          `dplc_as={frame: other}` draws a frame with the tiles loaded for another frame (the dust's skid puffs).
art       list of (file, first_tile): Nemesis or raw 4bpp tile art, placed one after another at those tile numbers.
          (Nemesis is detected automatically.)  The tile numbers in the mappings count from `first_tile`.
maps      Map(prefix, file)           - a Sonic-3-style mapping file (offset table, then per frame: piece count + 6-byte pieces)
          Map(prefix, pieces=[...])   - the pieces written out by hand, for the few mappings the asm builds in code
lines     the colours come from the palette line stored in each mapping piece PLUS this base line.  Giving two lines
          (0, 1) exports every frame twice: "up_0" with line 0 and "up_0@1" with line 1 (the red spring uses line 1).
palette   which Palette.bin to read the colours from (default: Arid Valley Act 1's)
          Sheets that use the default palette are also painted with the NIGHT palette (the one the Sonic 4 boss event loads) and
          with the CAVE palette (PaletteNight.bin, the cave of act 1).  When one of them looks different, the picture goes into
          <name>.night.png / <name>.cave.png (same layout, same JSON); the game switches to it when that palette is loaded
          (see engine/sprites.py).
flash     (line, colour): every frame is painted a second time with that one colour black and named "<frame>_flash" (the worm boss's hit flash)
Frame names: <prefix>_<frame number>, or just <prefix> when the mapping has one frame.
"""
import os
import re
import struct
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import nemesis  # noqa: E402
sys.path.insert(0, os.path.join(HERE, ".."))
from engine import kosinski  # noqa: E402
import sprite_tools as T  # noqa: E402

OUT = os.path.join(HERE, "..", "assets", "objects")
AVZ_PALETTE = "level/Arid Valley Zone Act 1/Palette.bin"
NIGHT_PALETTE = "level/Arid Valley Zone Act 1/PaletteNightBoss.bin"     # what the Sonic 4 boss event loads (the whole palette)
CAVE_PALETTE = "level/Arid Valley Zone Act 1/PaletteNight.bin"          # the cave of Arid Valley act 1 (PalleteAVZCave): its own palette


class Map:
    def __init__(self, prefix, file=None, pieces=None, frames=None, dplc=None, extra=None, dplc_style="s2", dplc_as=None):
        self.prefix = prefix
        self.file = file
        self.pieces = pieces            # {frame number: [(y, size, tile word, x), ...]}
        self.frames = frames            # only export these frame numbers (default: all)
        self.dplc = dplc                # a DPLC file: each frame has its own list of tiles to load
        self.dplc_style = dplc_style    # "s2" = the shields' format (count, then `nnnn ssssssssssss` words),
                                        # "obj" = what Perform_DPLC reads (count-1, then `ssssssssssss nnnn` words)
        self.extra = extra              # [(art file, tile)] put at that tile on top of the DPLC tiles (fixed art)
        self.dplc_as = dplc_as or {}    # {frame: other frame}: this frame is drawn with the tiles the DPLC loads for the OTHER frame
                                        # (the dust's skid puffs have no DPLC entry of their own: they use what frame $15 loaded)


class Sheet:
    def __init__(self, art, maps, lines=(0,), palette=AVZ_PALETTE, flash=None):
        self.art, self.maps, self.lines, self.palette = art, maps, lines, palette
        self.flash = flash              # (palette line, colour): every frame is painted a second time with that colour black, as "<frame>_flash"


# ------------------------------------------------------------------------------------------------
# the table: every object sheet the game uses
# ------------------------------------------------------------------------------------------------
# CMap_Ring (s2.asm ~39055).  The asm keeps the 8 ring frames as 4 words each: y, size, tile word, x.
RING_FRAMES = {
    0: [(-8, 5, 0x0000, -8)],       # ring, facing us
    1: [(-8, 5, 0x0004, -8)],       # ring, turning
    2: [(-8, 1, 0x0008, -4)],       # ring, edge on (8 x 16)
    3: [(-8, 5, 0x0804, -8)],       # ring turning back (frame 1 mirrored)
}
SPARKLE_FRAMES = {                  # the collected ring: four rotations of the same tiles
    0: [(-8, 5, 0x000A, -8)],
    1: [(-8, 5, 0x180A, -8)],
    2: [(-8, 5, 0x080A, -8)],
    3: [(-8, 5, 0x100A, -8)],
}

SHEETS = {
    # all rings use palette line 1 (make_art_tile(ArtTile_Ring,1,0))
    "rings": Sheet(art=[("art/nemesis/Ring.bin", 0)], maps=[Map("ring", pieces=RING_FRAMES), Map("sparkle", pieces=SPARKLE_FRAMES)],
                  lines=(1,)),
    # up/down spring (frames 0-3) and the horizontal one (0-3); the red spring is palette line 1
    # the monitor box and its icons (9 frames: box, broken box, then one icon per monitor type) - Obj26_MapUnc_12D36
    "monitor": Sheet(art=[("HPZ/Monitors/art.bin", 0)], maps=[Map("mon", "HPZ/Monitors/mappings.bin")]),
    # the replacement icon some monitors use (subtype high nibble set): ArtUncExtraMonitor + MonitorsExtraMap
    "monitor_extra": Sheet(art=[("HPZ/Monitors/artextra.bin", 0)], maps=[Map("extra", "HPZ/Monitors/mappingsextra.bin")]),
    # explosion (Obj27): 5 frames
    "explosion": Sheet(art=[("art/nemesis/Explosion.unc", 0)], maps=[Map("boom", "mappings/sprite/obj27.bin")]),
    # the freed animal (Obj28, "Mouse" is what Arid Valley uses - Obj28_ZoneAnimals / PlrList_HtzAnimals): 3 frames
    "animal": Sheet(art=[("art/nemesis/Mouse.bin", 0)], maps=[Map("mouse", "mappings/sprite/obj28_b.bin")]),
    # the score popups (Obj29): 100 / 200 / 500 / 1000 / 10000 ... (the HUD's number art, palette line 1)
    "points": Sheet(art=[("art/nemesis/Numbers.bin", 0)], maps=[Map("pts", "mappings/sprite/obj29.bin")], lines=(1,)),
    "spring": Sheet(art=[("HPZ/Springs.bin", 0)],
                    maps=[Map("up", "mappings/MapNormalSprings.asm")], lines=(0, 1)),
    "spring_h": Sheet(art=[("art/nemesis/Horizontal spring.bin", 0)],
                      maps=[Map("horiz", "mappings/MapHorizSprings.asm")], lines=(0, 1)),
    # the shields: their art is loaded frame by frame by a DPLC (PLCLoad_Shields).  Palette line 0 = Sonic's colours.
    # Lightning frames 12, 13 and 23 are the sparks (tile $1F and up = art/Sparks.bin)
    "shield_lightning": Sheet(art=[("art/uncompressed/unc-light-shield.bin", 0)],
                              maps=[Map("lt", "art/maps/Map-light-shield.asm", dplc="art/dplc/DPLC - light Shield.asm",
                                        extra=[("art/Sparks.bin", 0x1F)])]),
    "shield_bubble": Sheet(art=[("HPZ/Bubble_Shield/Bubble Shield.bin", 0)],
                           maps=[Map("bub", "HPZ/Bubble_Shield/Map - Bubble Shield.asm",
                                     dplc="HPZ/Bubble_Shield/DPLC - Bubble Shield.asm")]),
    # the Insta-Shield (Obj_Insta_Shield): the swish you get from pressing jump in mid-air without a shield.  Frames 0-2 use the first
    # block of tiles its DPLC loads, 3-5 the second; 6 and 7 are empty (the animation shows them while nothing is there).
    "shield_insta": Sheet(art=[("art/Insta-Shield.bin", 0, "unc")],
                          maps=[Map("insta", "art/maps/Map - Insta-Shield.asm", dplc="art/dplc/DPLC - Insta-Shield.asm")]),
    # the smashable rock (Obj_AIZLRZEMZRock, Arid Valley's art): frame 0 = the whole rock, frames 3-6 = its pieces
    # (palette line 2: make_art_tile(ArtTile_ArtNem_AVZSmashableRock,2,0))
    "rock": Sheet(art=[("HPZ/AIZAVZSmashableRock/NemAVZSmashableRock.bin", 0)],
                  maps=[Map("rock", "HPZ/AIZAVZSmashableRock/MapAVZSmashableRock.bin")], lines=(2,)),
    # the button of the cave (Obj_ButtonAVZDoor, id $0B): frame 0 = up, frame 1 = pressed.  make_art_tile(ArtTile_ArtNemButton,0,0)
    "button": Sheet(art=[("HPZ/Button/art.bin", 0)], maps=[Map("button", "HPZ/Button/mappings.bin")]),
    # the hanger of the cave (ObjAvzHangerZipObj, id $14): frame 0 = the handle Sonic holds on to, frame 1 = a piece of the line above it
    # (make_art_tile(ArtTile_AVZNemHangerSprite,0,0), ObjDatAVZZipSprites)
    "hanger": Sheet(art=[("level/Arid Valley Zone Act 1/MiscAssets/NemHanger.bin", 0)],
                    maps=[Map("hanger", "level/Arid Valley Zone Act 1/MiscAssets/MapHanger.bin")]),
    # the gimmicks of Arid Valley (id $17, AVZMiscObjsLoad): frames 0-2 trap door, 3 cactus, 4 spike ball
    "misc": Sheet(art=[("level/Arid Valley Zone Act 1/MiscAssets/MiscAct2GimmcksNem.bin", 0)],
                  maps=[Map("misc", "level/Arid Valley Zone Act 1/MiscAssets/MapMiscAct2Gimmicks.asm")]),
    # the floating platform (ObjAvzPlatforms, id $18).  The asm draws it with tiles of the LEVEL's own art
    # (make_art_tile(ArtTile_ArtKos_LevelArt,2,0)); its tile numbers are the ones of Act 2's tile set (that is what the
    # SonLVL definition uses too: `Act 2 Tiles.bin`), where they make a metal platform.  Frame 2 is the one the asm shows.
    "platform": Sheet(art=[("level/Arid Valley Zone Act 1/Act 2 Tiles.bin", 0, "kosm")],
                      maps=[Map("ptfm", "level/Arid Valley Zone Act 1/MiscAssets/MiscLevelPtfm.bin")], lines=(2,)),
    # the Angry Miner (ObjAVZAngryMiner, id $13): frames 0-4 the miner, 5-9 its wheel, $1B-$1E the dynamite it throws
    # (all drawn with palette line 0 + the lines inside the mapping pieces).  Art is loaded by the generic Perform_DPLC.
    "miner": Sheet(art=[("HPZ/AVZMiner/ArtUnc.bin", 0, "unc")],
                   maps=[Map("miner", "HPZ/AVZMiner/mappings.bin", dplc="HPZ/AVZMiner/DPLC.bin", dplc_style="obj")]),
    # the Tonbo / "TTZ Buzz" (Obj_TTZ_Buzz, id $1A): frame 1 = body (palette line 1), 2 and 3 = the wings it carries
    # (palette line 0), 4.. = the PoshBee's pieces.  The art is KosM, loaded at ArtTile_ArtKosM_PoshBee.
    "tonbo": Sheet(art=[("HPZ/WZ/TonBo_TTZ_Perfect.bin", 0, "kosm")],
                   maps=[Map("tonbo", "HPZ/WZ/WZ_Buzzer-Tidal_tempist-mappings.asm")], lines=(0, 1)),
    # the Flying Worm (Obj_FlayinWorm, id $12): frames 0-3 = the head and the three balls (palette line 2 inside the
    # mapping), 4-6 = the little flames under the balls (line 1), 7 = the head mirrored.  KosM art loaded at tile $500.
    "flyingworm": Sheet(art=[("HPZ/FlyingWormArt-KosM.bin", 0, "kosm")],
                        maps=[Map("worm", "mappings/FlyingWorm.asm")]),
    # ... and the head after a ball has been hit (Map_FlyingWormBroken; Nemesis art loaded at tile $3B4)
    "flyingworm_broken": Sheet(art=[("HPZ/FlyingWormBrokenHead.bin", 0)],
                               maps=[Map("brokenworm", "mappings/BrokenFlyingWormHead_Map.asm")]),
    # the Skorp (Obj_Skorp, id $94): frames 0-2 = the scorpion's body (walking), 3 = a tail segment, 4 = the stinger tip.
    # KosM art loaded at ArtTile_ArtKosM_Skorp; drawn with palette line 1 (make_art_tile(ArtTile_ArtKosM_Skorp,1,0)).
    "skorp": Sheet(art=[("HPZ/Skorp/Skorp.bin", 0, "kosm")],
                   maps=[Map("skorp", "HPZ/Skorp/Map - Skorp.asm")], lines=(1,)),
    # the "Sandworm" art, which the Sandworm itself (id $95), the Caterpillar (id $A0) and the Caterpede (id $9E) of Arid Valley use:
    # frames 0-2 = head, ball and a big body, 3-4 = the sand mounds and 5-8 = the columns of the sand splash.  The head, the ball and
    # the caterpillars use palette line 0 (ObjDat3_8ED44), the pieces carry the rest; the sand puffs and splashes use palette line 2
    # (word_8ED50 / word_8ED58: make_art_tile(ArtTile_ArtKosM_SandWorm,2,0)) - "sandworm_3@2" ... "sandworm_8@2"
    "sandworm": Sheet(art=[("HPZ/Sandworm/Sandworm.bin", 0, "kosm")],
                      maps=[Map("sandworm", "HPZ/Sandworm/Map - Sandworm.asm")], lines=(0, 2)),
    # the spring vine family (Map_SOZSpringVine, art "Misc Art.bin" at tile $3C9): frames 0-2 = a 16 x 16 ball (0 = the
    # vine's own colours, 1 and 2 = line +2 inside the mapping), 3 = the 64 x 48 platform of the wave / swinging
    # platforms.  The objects add their own palette line to the one in the mapping: the horizontal vine's balls use
    # line 3, the springy vine line 2, the wave and swinging platforms line 0 -> frames "vine_N", "vine_N@2", "vine_N@3".
    "springvine": Sheet(art=[("level/Arid Valley Zone Act 1/MiscAssets/Misc Art.bin", 0)],
                        maps=[Map("vine", "level/Arid Valley Zone Act 1/Enemy/Map - Spring Vine.asm")], lines=(0, 2, 3)),
    # the Sonic 4 styled boss's Egg Mobile (ObjS4Boss*, id $23): frames $D-$14 of Map_Main_Game_EggMobile = its tilt animation.
    # The art is loaded by Perform_DPLC2 (ArtUncEggMobile + DPLCEggMobile) at ArtTile_ArtKosM_PoshBee, palette line 0.
    "s4boss": Sheet(art=[("mappings/spriteDPLC/EggManShipMainArt.bin", 0, "unc")],
                    maps=[Map("egg", "mappings/Map-Eggmobile_Main_Game.asm", dplc="mappings/spriteDPLC/DPLCShip.bin",
                              dplc_style="obj", frames=range(0xD, 0x15))]),
    # Obj08, Sonic's dust: frames $A-$10 are the spin dash dust (a puff that grows), $11-$14 the little puffs that skidding and
    # running leave behind.  The art is loaded by a DPLC (ArtUnc_SplashAndDust + Obj08_MapRUnc_1E074); the skid puffs have an
    # empty DPLC entry - they show what frame $15 loaded (Sonic's code sets `Sonic_Dust+mapping_frame` to $15 for them).
    # Palette line 0 = Sonic's colours (make_art_tile(ArtTile_ArtNem_SonicDust,0,0)).  Frames 1-9 are the water splash
    # (not used: Arid Valley has no water), so they are left out.
    "dust": Sheet(art=[("art/uncompressed/Splash and skid dust.bin", 0, "unc")],
                  maps=[Map("dust", "mappings/sprite/obj08.bin", dplc="mappings/spriteDPLC/obj08.bin",
                            frames=range(0x0A, 0x15), dplc_as={0x11: 0x15, 0x12: 0x15, 0x13: 0x15, 0x14: 0x15})]),
    "shield_fire": Sheet(art=[("art/Fire Shield.bin", 0)],
                         maps=[Map("fire", "art/maps/Map - Fire Shield.asm", dplc="art/dplc/DPLC - Fire Shield.asm")]),
    # the worm boss of Arid Valley act 2 (ObjDustHillCaterPillarBoss, id $19): MapCaterKillerEggman, Nemesis art loaded at ArtTile_WormEgmmanBody.
    # Frames 0-2 = Eggman in his cockpit (0 = beaten, 1 = hit, 2 = normal), 4-8 = the head and the jaw, 9 and $A = the body balls ... see
    # game/objects/wormboss.py.  It has a palette of its own (PalleteWormEggMan, 2 lines): the boss copies the second line over
    # line 1 of the level's palette when it starts.
    # Boss_HandleHits makes colour 1 of palette line 1 (white) flash black while the boss is hit: "worm_4_flash" is "worm_4" in that moment.
    "wormboss": Sheet(art=[("HPZ/WormBoss/DustHillNem.bin", 0)],
                      maps=[Map("worm", "HPZ/WormBoss/MapDustWorm.bin")], palette="HPZ/WormBoss/Palette.bin", flash=(1, 1)),
    # ... and its Egg Mobile pieces (Map_Main_Game_EggMobile, KosM art loaded at ArtTile_WormEgmmanAssets): frame $B = the bomb Eggman
    # throws up, $C = the little ball the jaw spits out and the bomb's sparks.
    "wormegg": Sheet(art=[("HPZ/KosM_TRS2_Eggmobile.bin", 0, "kosm")],
                     maps=[Map("egg", "mappings/Map-Eggmobile_Main_Game.asm", frames=(0xB, 0xC))]),
}


# ------------------------------------------------------------------------------------------------
def load_art(root, art):
    """[(file, first_tile)] or [(file, first_tile, "kosm")] -> one bytes object holding all the tiles (gaps are blank
    tiles).  The third item names the compression when it can not be told from the file name / contents."""
    bank = bytearray()
    for item in art:
        rel, first = item[0], item[1]
        path = T.find_file(root, rel)
        if path is None:
            raise FileNotFoundError(rel)
        raw = open(path, "rb").read()
        if len(item) > 2 and item[2] == "kosm":                  # Kosinski Moduled (the level's own tile art)
            data = kosinski.decompress_moduled(raw)
        elif len(item) > 2 and item[2] == "kos":
            data = kosinski.decompress(raw)
        elif len(item) > 2 and item[2] == "unc":                 # raw 4bpp tiles, say so instead of guessing
            data = raw
        else:
            data = _decode(raw, rel)
        if len(bank) < first * 32:
            bank += bytes(first * 32 - len(bank))
        bank[first * 32:first * 32 + len(data)] = data
    return bytes(bank)


def _decode(raw, name=""):
    """.unc = raw tiles, .kos = Kosinski, anything else: Nemesis if it decodes cleanly and uses (nearly) the whole
    file, otherwise raw tiles."""
    low = name.lower()
    if low.endswith(".unc"):
        return raw
    if low.endswith(".kos"):
        return kosinski.decompress(raw)
    try:
        data, tiles, bitpos = nemesis.decompress(raw)
        used = (bitpos + 7) // 8
        if len(data) == tiles * 32 and used <= len(raw) and len(raw) - used <= 2:
            return data
    except Exception:
        pass
    return raw


def map_frames(root, m):
    """Map -> {frame number: pieces}"""
    if m.pieces is not None:
        return dict(m.pieces)
    frames = T.parse_mappings(T.load_blob(root, m.file))
    return {i: p for i, p in enumerate(frames)}


def export_sheet(root, name, sheet, out_dir=OUT):
    bank = load_art(root, sheet.art)
    palettes = {"day": T.read_palette_lines(T.find_file(root, sheet.palette))}
    if sheet.palette == AVZ_PALETTE:
        palettes["night"] = T.read_palette_lines(T.find_file(root, NIGHT_PALETTE))
        palettes["cave"] = T.read_palette_lines(T.find_file(root, CAVE_PALETTE))
    frames = {theme: {} for theme in palettes}
    for m in sheet.maps:
        table = map_frames(root, m)
        dplc = T.load_blob(root, m.dplc) if m.dplc else None
        extra = load_art(root, m.extra) if m.extra else b""
        for n, pieces in table.items():
            if m.frames is not None and n not in m.frames:
                continue
            if not pieces:                                  # an empty frame (the flicker's "nothing")
                continue
            fname = m.prefix if len(table) == 1 else "%s_%d" % (m.prefix, n)
            fbank = bank
            if dplc is not None:
                fbank = (T.dplc_bank if m.dplc_style == "obj" else T.dplc_bank_s2)(bank, dplc, m.dplc_as.get(n, n))
                if extra:                                   # fixed art sits at its own tile, above what the DPLC loaded
                    merged = bytearray(extra)
                    merged[:len(fbank)] = fbank
                    fbank = bytes(merged)
            for line in sheet.lines:
                key = fname if line == sheet.lines[0] else "%s@%d" % (fname, line)
                for theme, palette in palettes.items():
                    res = T.render_frame(pieces, fbank, palette, base_line=line)
                    if res is not None:
                        frames[theme][key] = res
                    if sheet.flash is not None:                 # the boss's hit flash: Boss_HandleHits swaps one palette colour black <-> white
                        dark = [list(colours) for colours in palette]
                        dark[sheet.flash[0]][sheet.flash[1]] = (0, 0, 0)
                        res = T.render_frame(pieces, fbank, dark, base_line=line)
                        if res is not None:
                            frames[theme][key + "_flash"] = res
    atlas, meta = T.write_atlas(out_dir, name, frames["day"], night=frames.get("night"), cave=frames.get("cave"))
    print("%-10s %3d frames, atlas %dx%d%s%s" % (name, len(meta), atlas.width, atlas.height,
                                                 "  (+ night)" if os.path.exists(os.path.join(out_dir, name + ".night.png")) else "",
                                                 "  (+ cave)" if os.path.exists(os.path.join(out_dir, name + ".cave.png")) else ""))
    return meta


def export_s4_target(root, out_dir=OUT):
    """The marker the Sonic 4 boss drops its ball on (BossTargetter): the Tonbo's body, Map_TTZ_Tonbo frame 1, palette line 1.

    The marker shares its tiles with the boss: both are drawn from ArtTile_ArtKosM_PoshBee, and the boss's DPLC (Perform_DPLC2)
    copies the tiles of its current Egg Mobile frame over the first 34-39 of them - the Tonbo's own art is left in the rest.
    So the marker is the Tonbo's body with its left part replaced by pieces of the ship, and it changes with the boss's frame.
    One picture per boss frame: target_13 ... target_20 (13 = $D).  Painted with the Egg Mobile frame's tiles over the Tonbo's."""
    tonbo_art = load_art(root, [("HPZ/WZ/TonBo_TTZ_Perfect.bin", 0, "kosm")])
    egg_art = load_art(root, [("mappings/spriteDPLC/EggManShipMainArt.bin", 0, "unc")])
    dplc = T.load_blob(root, "mappings/spriteDPLC/DPLCShip.bin")
    pieces = T.parse_mappings(T.load_blob(root, "HPZ/WZ/WZ_Buzzer-Tidal_tempist-mappings.asm"))[1]
    palettes = {"day": T.read_palette_lines(T.find_file(root, AVZ_PALETTE)),
                "night": T.read_palette_lines(T.find_file(root, NIGHT_PALETTE))}
    frames = {theme: {} for theme in palettes}
    for f in range(0xD, 0x15):
        loaded = T.dplc_bank(egg_art, dplc, f)
        vram = bytearray(tonbo_art)
        vram[:len(loaded)] = loaded
        for theme, palette in palettes.items():
            frames[theme]["target_%d" % f] = T.render_frame(pieces, bytes(vram), palette, base_line=1)
    atlas, meta = T.write_atlas(out_dir, "s4target", frames["day"], night=frames["night"])
    print("%-10s %3d frames, atlas %dx%d" % ("s4target", len(meta), atlas.width, atlas.height))


SPECIAL = {"s4target": export_s4_target}               # sheets made by a function of their own


def main(root, only=()):
    for name, sheet in SHEETS.items():
        if only and name not in only:
            continue
        export_sheet(root, name, sheet)
    for name, function in SPECIAL.items():
        if not only or name in only:
            function(root)


if __name__ == "__main__":
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    main(sys.argv[1], sys.argv[2:])
