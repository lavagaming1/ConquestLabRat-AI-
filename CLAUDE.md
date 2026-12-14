# Eggman's Conquest - Python port (Arid Valley Zone)

A native Python + Pygame port of the user's SHC 2025 Sonic 2 ROM hack "Eggman's Conquest" (68k asm, Sonic 2 base + S3K-style engine).
Arid Valley Zone Act 1 is playable - the outdoor part and, through its door, the cave (section 2). Done: level, Sonic, every object of that segment, the sound
driver, the fixes from the first test run, the sprite importer, the MP3 channels with the underwater flag, the level editor and (stage 8) level data with no
Mega Drive limits, the FGF / BGB layers, rings in the editor and turning sprites by an angle, and (stage 9) the user's new 8-byte Objects.bin format, the white shape of objects behind a layer, scroll bands for FGF / BGB, a picture-to-chunks importer and a Select tool in the level editor,
and (stage 10) Objects.bin in EXACTLY the layout of the user's own object editor (no header; an end entry with x = $FFFF), a zone table (`ZONES` in `levels.py`: Arid Valley = zone 0, acts), several scroll codes per stage
(`backgrounds=[...]`, regions, `world.set_background`, debug key B) and three test zones, and (stage 11) 24 zones $00-$17 each with its own folder `data/<key>/` (S3KLVL.ini, `tools/make_zone.py`), a zone box in the level editor and "Save the layer as PNG" there, and (stage 12) a LEVEL SELECT game mode (`game/levelselect.py`; `main.py` has game modes now: `Game.game_mode` = the asm's Game_Mode, jump table `Game.MODE_TICKS`; Start writes `(Current_zone).w` = zone high byte, act low byte counted from 0, `engine/zones.py` `zone_word` / `split_zone_word` / `level_for_word`; key **L** in a level, `--level-select`, `START_IN_LEVEL_SELECT` in config.py). Next:
and (stage 12) a level select game mode that writes `(Current_zone).w`, and (stage 13) the sound driver reading the user's asm music directly (`AUDIO_SOURCE = "asm"`), the **cave** of Arid Valley act 1 (a *section* of the act, `sections={2: ...}` in the zone table, level key `avz1s2`, `World.enter_section`) and its four objects (button, trap door, zip line, sandworm). and (stage 14) **Arid Valley Act 2** (`wrap_height` = a level that loops vertically, the tunnel Sonic, wacky hang line $16, worm boss $19, `MusicAVZ2`, `python main.py --level avz2 [--no-tunnel]`). and (stage 15) the **special stage** (`game/special/`, `GAME_MODE_SPECIAL_STAGE`, the cave door `$FE`, `python main.py --special-stage [N]`, `data/ss` made from the asm by `tools/export_special_stage.py`).  Nothing from the original level game is left unported (README.md "Roadmap" has what is next). README.md is long and accurate - read "Where things are" and "Writing an object" before changing code.

## The user
- Wrote the hack in 68k assembly and is comfortable with it. Is NOT a Python programmer and wants to learn Python from this code.
  Explain Python through the asm (README has the table: SST -> instance, `move.l #Routine,(a0)` -> `self.code = self.routine`, ...).
- Wants a native PC game: 60 fps, no Genesis limits (no byte/word wrap, no $FF frame limit, no 80-object table), easy debug tools.
- Keep the style: small files, every function says which asm routine it came from, hex numbers like a debugger.
- Has only Python. Work in small steps, one thing at a time, in plain words.
- Wants honest reports: say what you ran, what you could not run, what you changed. Never say "works" for something you did not run.
- **Stage 9 / 9b mistake, do not repeat it:** I described an `Objects.bin` layout as "the user's format" after reading only their asm, never ran it through THEIR editor, and the editor could not read the file ("you're just lying to me ... dont lie to me next time").
  Rule: a file format, a tool's behaviour or a number that belongs to the user's own tool is checked against THAT tool's code whenever they gave it to you (`ObjEditorFinal.py`: parse it with `ast`, run the real methods with stubs, no Tk - see `tests/objformat_checks.py`).
  When you cannot check it (their ROM, SonLVL), say so in the first lines of the report, not at the end.

## Run and test
- Python 3.9+, `pip install pygame numpy`, then `python main.py` (`--no-sound` = silent, `--zone N [--act N]` / `--level KEY` = another zone or act of the table in `levels.py`; `--list` prints the table, `--level-select` opens the level select; **L** in a level goes back to it). A crash writes `crash_log.txt` next to
  main.py (read it first when the user reports an error); sound trouble writes `sound_log.txt`.
- `config.py`: SCREEN_W 400 (320 = the real Mega Drive width), SCREEN_H 224, SCALE 3, FPS 60, and the switches for
  "copy the asm" vs "what players expect".
- F1 = debug mode (F12 lists every key). Tab cycles Select / Place / Teleport. Place: Q/E (or wheel) picks the object id, [ ] the
  subtype, X/Y flip, click places. Ctrl+S writes `Objects.edited.bin` into the folder of the level you play (`data/avz/`; the cave writes `Objects1.1.edited.bin`: the name follows the level's own object file). P pauses, `.` / `,` step forward / back,
  F4 shows object boxes + names, F8 is the sound test.
- Tests run headless: they replace pygame with `tests/fake_pygame.py` (a Pillow stand-in), so they work with or without pygame.
  `python tests/object_checks.py [part of a name]`, `debug_checks.py`, `loader_checks.py` (Pillow), `audio_checks.py`,
  `sound_checks.py` and `mp3_checks.py` (numpy; run it as `cd /tmp && python3 -I <project>/tests/mp3_checks.py [name]`), `importer_checks.py` (Pillow), `importer_js_checks.py` (Node.js), `importer_browser_checks.py`
  (Playwright + a browser), `leveledit_checks.py` (Pillow), `leveledit_js_checks.py` (Node.js + Pillow), `leveledit_browser_checks.py` (Playwright + a browser + Pillow),
  `leveledit_zones_png_checks.py` (stage 11: the zone box and the PNG export in Chromium, against pictures made by the game's own code; needs Playwright + Pillow + numpy),
  `levelselect_checks.py` (stage 12: (Current_zone).w, the list's cursor / repeat / scrolling / picture, the game modes in `main.py`, L, the sound commands, a level started from the list = a fresh game; Pillow + numpy; ~12 s),
  `levelselect_sound_run.py` (stage 12: the real audio process + a WAV through level -> L -> list -> Enter -> level: silence exactly while the list is open; numpy; ~12 s, listens to a real clock - run it alone),
  `wide_checks.py` (stage 8: wide files, FGF / BGB, rings, validator; takes several name parts), `sprite_rotation_checks.py` (Pillow),
  stage 9: `silhouette_checks.py` and `band_checks.py` (both compare whole pictures with the independent numpy model in `tests/layer_model.py`),
  stage 10: `objformat_checks.py` (the Objects.bin layout of the user's editor; it also runs the REAL `load_layout` / `save_file` of `ObjEditorFinal.py` when that file is next to the project, in `tools/`, or named by `OBJ_EDITOR=path`;
  `show_objects.py`, `fix_objects.py`, the manager's distance and rooms) and `zone_checks.py` (the zone table, `--zone / --act / --level / --list`, the scroll-code table, regions, the B key, `tools/make_zone.py`, a new zone made with it, all 24 zones and their folders, the editor's zone list),
  `physics_trace.py [ROOT] out.json` (records the physics of 10 scripted runs; `--compare a.json b.json` proves two versions of the game move Sonic identically; `--physics-only` ignores the object counts),
  `fuzz_run.py 700 --sound`, `record_run.py`. A test that prints SKIPPED only lacks a tool.
  Run the ones that touch your change and say which you ran. `tests/screenshot_run.py <folder>` saves PNGs of a scripted session.
- The `.mjs` runner takes a name part in the environment variable `CHECK_ONLY` (test-only: it runs the checks whose name contains it). Suites that start servers or browsers have
  timeouts; run them ONE AT A TIME on a quiet machine - two heavy suites together can make `check_the_real_command` or the audio underrun check fail for no reason.
- The earlier work was written and tested in a workspace with no real pygame window and no sound hardware. The user plays on a real PC and
  reports back. Sound has never been judged by ear by the author; the importer was only tried in Chromium.

## Where things are
`main.py` (window, 60 Hz loop, the game modes `GAME_MODE_LEVEL` / `GAME_MODE_LEVEL_SELECT`, `--level`) - `game/levelselect.py` (the level select screen) - `game/world.py` (one frame, restart, snapshots) - `game/sonic*.py` (player) - `game/objmanager.py` (when
objects exist, slot order) - `game/objbase.py` (GameObject) - `game/objects/*.py` (one file per object) - `game/solid.py`, `game/touch.py` -
`game/render.py` - `engine/` (collision, level, sprites, assets, tile animation) - `audio/` (SMPS driver + chips; `mp3_channels.py`,
`clips.py`, `underwater.py` = the MP3 channels) - `game/debug.py` -
`levels.py` (the zone table `ZONES`; `LEVELS` is built from it), `engine/zones.py` (what the table means: `build_levels`, checks, `find_zone`, `describe`), `engine/background.py` (the scroll codes of a stage, `@register_background`, `ScrollCodes`),
`levels_info.py` (OBJECT_NAMES, names only for the debug view) - `data/` (level data of the user's project: ONE FOLDER PER ZONE, 24 since stage 11, `data/<zone key>/`; `tools/make_zone.py` makes one) - `tools/`
(exporters asm -> PNG/audio, the sprite importer, the level editor, `make_zone.py` = writes the folder of a zone, `show_objects.py` = lists what is inside an Objects.bin, `fix_objects.py` = rescues a stage 9 / 9b file) - `assets/` (the game's own art + sound, never edit) - `assets_custom/` (the user's own art) -
`data_custom/` (the user's edited level files, written by the level editor, read first by `engine/level.py`).

## The game modes (stage 12)
- `main.py` is always in ONE game mode (`Game.game_mode`); `Game.tick()` runs `Game.MODE_TICKS[mode]`. `tick_level` is the old `tick` body (plus the L key); do not change what it does to the world - `tests/physics_trace.py --compare` and the debug / object suites depend on it.
- A level is (re)started by `Game.start_level(key)` (new Level, Renderer, World, Debug; window, assets and the sound player stay). `Game.current_zone` is `(Current_zone).w`; the level select returns a word, `start_zone(word)` maps it to a level with `zones.level_for_word`.
- Sound at a mode change: opening the list sends `("unpause",)` if paused, then `("play", ids.BGM_STOP)`; the new level's `World` queues its own song (sent by its first `tick_level`). The audio player ignores empty frames, so the list needs no per-frame sending.
- The word's layout (zone high, act low, act from 0) is my reading of Sonic 2's `Current_ZoneAndAct`; the user wrote `(current_zone).w`, never confirmed it - ask if it matters.

## Adding or changing an object
- One class per file in `game/objects/`, `@register(<id>)` above it, subclass `GameObject`. A NEW module must also be imported at the very
  bottom of `game/objects/__init__.py` (`from game.objects import name  # noqa: E402,F401`) or the id stays an empty labelled box.
- The id is the OBJECT NUMBER = the index into `Sprite_ListingK` in the user's s2.asm (not the old `Obj_Index`). In Objects.bin (the editor's layout, below) the file holds number x 4 in a word (an
  offset into a table of longs) and `read_objects` divides it, so `entry.id` is always the number.
  `register` silently REPLACES a class that already has that id, so look at `REGISTRY` first. Unused ids (ObjNull in Sprite_ListingK and not in
  the level): $58-$66. The user may already have taken some of them for objects of their own.
- Style: `self.code = self.next_routine`; main routine ends with `self.check_onscreen()` (MarkObjGone); `self.anim.step()` then
  `self.frame = self.anim.frame` (`ObjAnimator` is in `engine/sprites.py`); positions are pixels (`x_l` / `y_l` = 16.16), velocities 8.8, use `s16()` where the asm
  relies on a 16-bit wrap; `self.priority`: lower = drawn in front (Sonic is $100, default $180).
- Art: `world.assets.sheet("objects/name")` and `world.assets.animations("objects/name_anims")` look in `assets_custom/` first, then `assets/`.
- Failure modes: no such sheet -> a magenta 16x16 box; a frame NAME that is not in the sheet -> nothing is drawn and no error (look at the
  names in the .json); `self.frame = None` -> the magenta box (choose a first frame in `__init__`); a missing `_anims.json` -> FileNotFoundError;
  an animation name that is not in the file -> KeyError.
- A class variable `silhouette = False` keeps an object out of the white shape it would print behind a layer (stage 9, below). Objects that have art but no picture yet (`frame is None`,
  made in the middle of a frame) draw NOTHING for that frame; only an object with no art at all gets the magenta box.

## Art and the sprite importer
- A sheet is `<name>.png` (atlas) + `<name>.json`: `{"image", "frames": {name: {x, y, w, h, ox, oy}}}`; (ox, oy) is where the object's position
  lies inside the frame. Optional: `<name>.night.png` (the Sonic 4 boss event), `<name>.cave.png` (stage 13: the cave's colours, 17 sheets; `"cave_image"`; the importer keeps them for frames you
  do not touch, a brought-in frame has none) and `<name>_anims.json` (name -> ticks, frames, loop ...).
- `python tools/sprite_importer.py` opens a local page in the browser (no internet needed): cut or import pictures, name frames, set origins,
  build animations, Save -> `assets_custom/`. It can also re-draw the game's own sheets (their frame names stay). `python main.py` prints
  `Using your own art from assets_custom/: ...` and a WARNING (then falls back to the game's file) for a broken custom file.

## Levels and the level editor
- `python tools/level_editor.py` = a local server (stdlib, 127.0.0.1, token in the address, Host / Origin checks, writes only inside `data_custom/`) + a page in
  `tools/level_editor/` (ES modules, no dependencies, one `view_*.js` per screen). It edits tiles, blocks, chunks, the layout, collision (block -> shape and the
  any number of shapes), palettes (any number of 16-colour lines) and RINGS (stage 8) - NO objects (the user has another editor). Rules: README "The level editor".
- Saves go to `data_custom/` with the SAME names and formats as `data/` WHEN THEY FIT the Mega Drive format (Tiles.bin = KosinskiM via `engine/kosinski.py
  compress_moduled`, the rest via the writers in `engine/level.py`) and as `<name>.wide` when they do not (below); `data/` is never written. A save writes one form
  and moves the other aside as `<name>.previous`. `Level(data_root, spec, custom_root=None, key=None)` reads `data_custom/` first (`.wide` before ordinary, `data/` last),
  but only when the whole set fits together (`check_level_data`); otherwise it uses the originals for EVERYTHING and puts the reason in `Level.problems` (main.py prints
  it). `key` ("avz1") is needed for `data_custom/layers.json`. The Save window asks the server first what a save WOULD do (`/api/check`, a dry run: which files,
  which become `.wide` and why); a save that makes a level WORSE than it is now is refused.
- Classic formats: tile word `P CC V H TTTTTTTTTTT`; block = 4 tile words; chunk = 64 words (bits 0-9 block, 10 flip x, 11 flip y, 12/13 path 1 top / sides, 14/15 path 2);
  layout = custom (header, 32 row offsets of 16 bit, so the file stays under 64 KB, fg rows then bg rows); colind = 2 bytes per block (path 1, path 2 shape);
  collision files are shared by the whole game (heights, widths, angles); a full row / column is written +16, never -16 (the hack's own files do that).
- Known limits / not done: no "delete in the middle" (renumbering), the animated sand pictures are not editable, the ROM's RAM buffer sizes are unknown,
  never tried in SonLVL or a built ROM, only Chromium. The Act 2 levels of the hack have a layout that points at chunk 303 of 250 (reported, not blocking).
- Stage 9 additions: (a) the Chunks screen's **picture importer** (`chunk_import.js`, pure functions, a registry cached on `app.ws` / `ws.rev` / tile and block identity / palette rgba;
  tiles take the palette line with the least weighted error among the first 16, ties to the first; reuse by exact visual identity incl. mirrors; sand tiles never reused; new cells take
  the brush's solidity, Replace keeps the old bits; new blocks have empty shapes; one undo step) and PNG export of a chunk; (b) the **Select tool** (key M; `cell_selection.js` +
  the "multi-cell" section of `ops.js`): selection = a Set of cells 0-63 of ONE chunk of ONE chunk file, rubber band / Shift add / Ctrl or Cmd toggle / Esc / Ctrl+A (only with the tool),
  solidity per path, collision SHAPE numbers per path for the cells' blocks - "Only for these cells" (default) copies shared blocks first (copies get the original's shapes in every
  collision index), otherwise the blocks change everywhere; block 0 never gets a shape; the number is set only in the CURRENT level's collision index; (c) the settings panel has scroll
  bands and the white-shape settings (FG and FGF). `main.js` has a document-level `dragstart` guard (a native drag of a canvas after Ctrl+A would cancel strokes with `pointercancel`).
- Stage 11 additions: the **zone box** (above) and **"Save the layer as PNG"** (`export_png.js`, the box in the right pane of `view_layout.js`): the whole foreground / background / FGF / BGB as ONE PNG, drawn with the Renderer's chunk pictures (page palette + animated-tile picture, unsaved edits included, no grid / rings / collision, priority ignored, chunk numbers the level lacks left empty), RGB with colour 0 of the palette as backdrop or RGBA see-through.
  It never holds the picture whole (a canvas stops at 32767 px across / ~268 Mpx; a foreground may be 256 chunks = 32768 px): one row of chunks (128 scanlines, filter byte 0) at a time into `CompressionStream('deflate')` (zlib), the output wrapped as IDAT with a CRC-32 written in JS, a per-chunk-number byte cache. Needs CompressionStream (Chrome 80+, Firefox 113+, Safari 16.4+; only Chromium was run; the error for an old browser was not run). The Node test decodes with zlib; the browser tests compare with `tools/render_level_png.py` pictures.
- Tests: `leveledit_checks.py` (Python: compressor vs a second decoder model in `tests/reference/`, writers, validator, loader, save / revert, wide files through the
  server, server security; every refusal in the bad-save list is checked for its REASON - a bad save refused by some other check proves nothing),
  `leveledit_js_checks.py` (Node: the page's pure modules vs the game's Python code), `leveledit_browser_checks.py` and `leveledit_zones_png_checks.py` (Chromium drives the page). After changing the
  editor run all four, and break your own change on purpose once to see that a check notices (the author's mutation harnesses are not in the zip).

## No Mega Drive limits (stage 8) - `engine/wide.py`
- Everything a level is made of has no Mega Drive limit any more, but a word that FITS the old format IS the old word, so the physics did not change
  (`tests/physics_trace.py --compare` proved it: 15,000 frames in 10 places identical). Wide words: tile word = classic low 16 bits + bits 16-35 (tile number high) + bits 36-52
  (palette line high), 53-bit words (`MAX_WORD`; the page holds them in doubles); chunk cell = classic low 16 bits + bits 16-31 (block number high); layout cells u32;
  palette = RGB colours (any number of 16-colour lines); collision = any number of shapes. Use `wide.tile_number(word)`, `block_number`, `tile_line` - never mask a word with
  0x7FF / 0x3FF / 0x6000 yourself.
- `.wide` container: big-endian, `WIDE`, u16 version, u8 kind, zlib. A file is written as `.wide` ONLY when it cannot be an ordinary file (`wide.*_reasons`, mirrored in the
  page's `wideReasons`; a test compares the words). It cannot be read by SonLVL or the ROM - say so when you touch this.
- Sanity caps instead of infinity: 1,048,576 tiles / blocks / chunks / shapes / rings, 4096 palette lines, 1024 chunks per side of FGF / BGB / BG, 256 for the FG (positions are 16
  bit: 32768 px), ring x / y 0-32767. Every one is a constant in `engine/wide.py` (and `tools/level_editor/model.js MAX`) and tested to agree.
- A palette line only has to exist for the blocks a level really DRAWS (reachable from any of its four layers): levels share block files but have palettes of their own.

## FGF and BGB (stage 8) - `engine/layers.py`
- Two optional extra layers: BGB behind the background (shows through its colour-0 pixels), FGF in front of the foreground. Both draw and scroll; per level settings
  `enabled, scroll_x, scroll_y, auto_x, auto_y, repeat_x, repeat_y, opacity` (+ `over_objects` for FGF). Sources, later wins: defaults (off!) < `layers=dict(fgf=dict(...))` in
  `levels.py` < `data_custom/layers.json` (`{"avz1": {"fgf": {...}}}`, written by the editor). The editor switches a layer on when you add it; the engine default is off.
- Draw order (game/render.py): BGB, BG, FG low, [FGF if not over_objects], objects and rings, FG high, high objects, [FGF if over_objects (default)], HUD. Debug keys 6 / 7 toggle BGB / FGF.
- The layout has four layers in memory (`Level.fg/.bg/.fgf/.bgb`, the last two None when absent); the classic Layout.bin has two, so a level with FGF/BGB is a `.wide` layout.
- Stage 9 settings: `bands` (FGF / BGB: `[{height, scroll_x?, auto_x?}]`, up to 256 bands, all-or-nothing validation; below the last band the layer's own speeds apply) and
  `silhouette` / `silhouette_opacity` (FGF and "fg", the foreground: default ON, 255). `data_custom/layers.json` therefore stores `fg` too. A layer is drawn in strips by
  `GfxCache.draw_layer(top, bottom)`; the white shape is `Renderer._silhouette` (right after the FG high-priority tiles and after FGF): objects/rings that were drawn BEFORE the layer are drawn again
  as white (`sprites.MASK_MODE`, `get_white()`) and multiplied with the pixels the layer covers; strength = `silhouette_opacity` x the layer's `opacity`. Debug key 8 hides it.
  Real pygame has never run it (blend flags, `set_clip`, SRCALPHA fills only ran against the Pillow stand-in).

## The Objects.bin format (the user's editor's layout, stage 10; the ONLY one) - `engine/level.py`
- Source of truth: `load_layout` / `save_file` of the user's `ObjEditorFinal.py` (a Tk editor that is NOT in this folder; `tests/objformat_checks.py` runs those two methods from the user's file when it is available). **No header.** 8 bytes per object, `>HHHBB`:
  x word, y word (bits 0-13 = y, bit 15 = mirrored = the editor's "X Flip"; bit 14 is dropped by the editor, so a file with it is refused), id word = object number x 4 (shown by the editor as "Object ID"; max $7FFC), subtype byte,
  subtype 2 byte (bits 0-6, bit 7 = flipped = "Y Flip"). The list ends with an entry whose x is $FFFF (`OBJECT_END_X`); the editor's Save sorts by x (stable) and appends `FF FF 00 00 00 00 00 00`; it also reads a file without the end entry and ignores a trailing partial entry.
  `read_objects(raw)` / `write_objects(entries)` (sorted by (x, index) + end entry) / `why_objects_unusable(raw)` (the reason a file is refused; a file that looks like stage 9 / 9b's - a count word in front - gets a hint to `tools/fix_objects.py`);
  `Level` names the file in the message; `tools/show_objects.py [--lines N] [--raw]` only LISTS a file. Do not bring a second format back (the 6-byte one of stages 1-8 and the count-word one of stages 9 / 9b are gone from the engine; `fix_objects.py` is a one-shot rescue tool).
  The shipped `data/avz/Objects*.bin` (1176 / 416 / 312 bytes) read the same through the user's real editor code as through the engine and Save writes the same bytes. The editor also keeps a sidecar `<file>_scripts.json` (per-object `script` text) that the engine ignores; the debug mode's Ctrl+S writes `Objects.edited.bin` in the played level's folder in this layout.
- **NOT verified: the user's ROM.** `SpritesLoadManager.asm` (`SpritesLayoutSetup`) does `move.w (a0)+,d0` (a count word) and `dbf` over 8-byte entries, and the editor writes no count word - the build may add it or use another file. The user was told (README Stage 10). If they say the ROM needs it: one line in `write_objects`.
- The asm's COMMENTS in `GetFlipFlags` say the opposite of its CODE about which bit is mirror and which is flip; the port follows the code, and the user's editor agrees (X Flip = bit 15 of y, Y Flip = bit 7 of subtype 2).
- `game/objmanager.py`: rooms of 256 x 256 px, the 4 x 4 rooms around Sonic, `LOAD_DISTANCE = 0x110` (the old manager $128; the physics comparison with stage 8 is identical only with $128), no vertical test,
  the `dbf` one-entry-too-many quirk copied, columns wrap at 64 rooms like the asm, rows at 16 - or more for a taller level (`y_mask`, from the level height and the lowest object).

## Zones, acts and scroll codes (stages 10 and 11) - `levels.py`, `engine/zones.py`, `engine/background.py`, `main.py`
- `levels.ZONES` is a list of zone dicts (`key`, `name`, `acts=[act dict, ...]`): **the place in the list is the zone number (Current_Zone), Arid Valley = 0**, the position in `acts` + 1 is the act number (Current_Act); the table is the Python form of the asm's per-zone / per-act tables
  (`Offs_BackgroundInit`, `Offs_BackgroundEvent`, `StartLocations_S3K`, `LevelSizeArryForS3K`). Zones now: 24 ($00-$17): avz (0), scroll (1), acts (2, two acts), sandbox (3), and 20 flat test zones alpha ... tango (4-23, NATO alphabet; the user asked for "$18 zones", read as hex = 24). `zones.build_levels(ZONES)` makes `LEVELS` (key = zone key + act number: avz1, scroll1, acts1, acts2, sandbox1, alpha1 ... tango1 = 25 levels;
  each entry is a COPY with `zone`, `act`, `zone_key`, `zone_name` added) and refuses a table that cannot work with the zone and the reason. New zone = `python tools/make_zone.py KEY "Name"` (makes `data/KEY/` and prints the row) + that row at the END of `ZONES` (it gets the next number, 24 = $18 now; never insert in the middle, the numbers are the asm's table rows). The helpers in `levels.py`: `zone_act(folder, **changes)` = Arid Valley's act 1 with every file taken from `data/<folder>/`, `flat_act`, `flat_zone(key, name, columns=64, **changes)`.
  `python main.py --zone N [--act N]` (number or key) / `--level KEY` / `--list`; `DEFAULT_LEVEL = zones.first_level(ZONES)`; unknown values stop with the table. `World.zone` / `World.act`, `Level.zone` / `Level.act`.
- Act entry keys: required name, tiles, blocks, chunks, layout, palette, objects, rings, colind, colarr1, colarr2, angles (`dict(COLLISION_FILES, ...)` fills the collision ones); optional: music (default "MusicAVZ"), start (0, 0), level_size (0, 0x6000, 0, 0x1200), night_palette, animated_tiles, layers,
  **backgrounds** (a list of scroll code names = the stage's table, number 0, 1, ...), **background_start** (number or name), **background_regions** (`[(x_from, x_to, code), ...]`), and the old single **background** (a table of one; default "avz"; giving both `background` and `backgrounds` is refused).
- `engine/background.py`: `@register_background("name")` + `make_background(name)`; a scroll class has `reset(cam_y)` (level start / debug jump), `update(cam_y_diff)` (every frame, after the camera moved), `strips(cam_x, screen_h)` -> `[(screen_y, plane_y, height, x_offset)]` (the renderer asks nothing else),
  optionally `inherit(old, cam_y)` (what to take from the code that was running when the stage switches; the avz family carries over bg_y16 and the clouds, any other class gets `reset`). `AvzBackground` = `SwScrl_AVZ` outdoor branch + `AVZBackgroundInit` (17 bands `ROW_HEIGHTS`,
  `speeds(cam_x)`: `asr(cam_x, 7 ... 2)`, two cloud rows drifting by $1800 / $800 per frame in 16.16, cacti 1:1, sun and fill 0; the background follows the camera by 3/16 up to `BG_Y_LIMIT` $1A0); `AvzIndoorBackground` = the `CurrentIndoorSection <> 0` branch (checked word by word against a line-by-line model);
  `LockedBackground`, `DriftBackground` (examples). `ScrollCodes` (from_spec, make, region_row_at) is the stage's table; `World.set_background(n | name)`, `next_background(step)`; regions are TRIGGERS (fire when the camera's x enters a row; the first row that fits wins; inside a row a code chosen by hand stays);
  debug key B / Shift+B steps through the table. A restart starts with `background_start` again.
- EVERY zone owns a folder `data/<key>/` with the file names of `data/avz/` (Tiles.bin, Blocks.unc, Chunks.unc, Palette.bin, PaletteNightBoss.bin, IndexesSKAct1.bin, "Sand Showers from AVZUnc.bin", Layout.bin, Objects.bin, Rings.bin) and an `S3KLVL.ini` (header and one section copied from avz's; only the lines the level editor reads - no colarr / angles / objlst; SonLVL never tried).
  Only `data/collision/` is shared by all. `tools/make_zone.py` writes a folder (flat floor: chunk 0 sky x4 rows, chunk 77 floor, chunk 1 fill x3 rows; or `--copy-level`; `--from`, `--columns 8-1000`, `--act-name`, `--force`; refuses an existing folder, a bad key, a missing source). Objects.bin of a flat zone = the 8-byte end entry only (`FF FF 00 00 00 00 00 00`).
  The level editor's SERVER lists the zones in `ZONES` order (`Project.zone_names()` / `zone_list()`: folders with an `S3KLVL.ini`, table order, strays after) and matches the sections of each ini to `levels.py` entries by file names (first table entry that uses a set of files wins); `/api/info` returns `zones` and `zone_list` ([{key, number, name}]).
  Its PAGE has a zone box (`#zone-select`, `main.js openZone`): picking a zone with unsaved changes is refused with a toast (the box goes back), saves go to `data_custom/<key>/` only. FGF / BGB settings live in `data_custom/layers.json` under the game level key (`alpha1`).
  Renaming a zone = rename the folder + the key in its row (checked on a scratch copy); `data_custom/<oldkey>/` and the `layers.json` key would have to be renamed by hand.
- Arid Valley's Act 2 is the second act of zone 0 since stage 14 (`AVZ_ACT2`, key `avz2`; it loops vertically: see "Act 2 of Arid Valley (stage 14)" below). The cave is a SECTION of act 1 since stage 13 (next section). README "Zones, acts and scroll codes" and "The background scroll" explain all of this to the user (the video v2 is to show them).
- Not done: the objects / art / zone code (water, bosses) of a NEW zone - a zone only makes the files, the music, the start and the scroll codes selectable.

## Objects taken out of the game, and turning pictures (stage 8)
- A class with `removed = True` (Shadow Sonic, id $22, `game/objects/shadowsonic.py` is a stub) is read from Objects.bin and ignored: no object, no slot (the following
  objects therefore take the slots they would have had without it), not placeable in the debug mode (`objects.is_removed`). The user's own `game/objects/__init__.py` must get
  the same `is_removed` / `create_object` / `create_from_entry` changes - tell them in the notes (with an OLD `__init__.py` the stub is made after all, takes a slot, and its `draw()` draws nothing, so no magenta box).
- `self.rotation` (degrees CLOCKWISE), `self.rotation_pivot` ((dx, dy) from x, y), `self.rotation_smooth` on every `GameObject`; `sheet.draw(..., rotation=, pivot=, smooth=)` underneath.
  Picture only: hitboxes do not turn. Angles are rounded to `ROTATION_STEP` degrees (default 1), turned pictures are cached (`MAX_TURNED`). `rotation=0` takes the old path.
- Never run in a real pygame window: `pygame.transform.rotate` / `rotozoom` and `Surface.set_alpha` on SRCALPHA surfaces (needs pygame 2) only ran against the Pillow stand-in.

## Sections, the cave and the asm music (stage 13) - `engine/zones.py`, `engine/level.py`, `game/world.py`, `main.py`, `game/objects/{cavesegmenter,trapdoor,hangerzip,sandworm}.py`, `audio/{asmsource,smps_asm,data}.py`
- **Sections:** an act entry may have `sections={2: dict(...)}` (the asm's `CurrentIndoorSection`). A section = the act with those lines put over it; `build_levels` makes its own `LEVELS` entry `avz1s2` (zone key + act + "s" + number; order: the act, then its sections), with the same `zone`/`act` as the act plus `section` and `key_of_act`;
  the act's entry gets `sections` (number -> entry). New act keys: `player_max_y` (PlayerMaxYBounds: Sonic dies when y is BELOW it; default camera max_y + $E0), `theme` ("day" / "night" / "cave": which `<sheet>.cave.png` the sprite sheets draw, `engine/sprites.set_theme`, set by `game/render.py`).
  `zones.stages_of_zone(zone)` = `[(act, section)]` in the order the level select's Left / Right visits them; `level_for_word(ZONES, word, section)`. `problems()` checks the numbers (1-255, no nesting).
- **The door:** `CaveSegmenter` ($1B) asks `World.enter_section(target)`: subtype + 1 = the section, $FF = "end" (says so, returns False -> the door gives Sonic back, UP must be let go before it takes him again) and $FE = "special" (sets `world.special_stage_request`, returns False; `Game.tick_level` opens the special stage after that frame). A real section sets `World.pending_level` + `level_inactive`; `World.reload()` swaps `self.level`, `self.collision`, `indoor_section`
  and calls `_setup(restart=True)` (lives and score stay). `Game.follow_level()` (main.py) compares `Level.uid`s (a rewind's clone keeps the uid) and rebuilds the renderer, the window title, `current_zone`, `current_section`. Level select: `LevelSelect.sections[]`, `selected_section()`, labels "ACT 1 SEC 2".
- **Cave objects:** $0B `ButtonDoor` + $09 `WoodenTrapDoor` (the button writes `subtype2 = 1` into the object-list ENTRIES of id $09 in room ($14, $03); its own entry becomes $FF), $14 `HangerZip` (+ `HangerPiece`), $95 `Sandworm` (+ `WormBall`, `SandPuff`, `SandSplash`; `silhouette = False` for all of them: the worm lives behind the sand, the port's white-shape trick must not draw it).
  `tools/export_objects.py` writes the cave colour sheets (`*.cave.png`); the sandworm sheet has two palette lines (`lines=(0, 2)`: frames `sandworm_N` and `sandworm_N@2`). Debug Ctrl+S names its file after the level's own object file (`Objects1.1.edited.bin` in the cave) so the cave never overwrites the outdoor `Objects.edited.bin`.
- **Asm music:** `config.AUDIO_SOURCE = "asm"` (default) reads `SoundDriver/` (`AUDIO_ASM_FOLDER`): `audio/asmsource.py` parses `s1.sounddriver.asm` (MusicIndex, SoundIndex, includes, `_Name` lines, drum table), `audio/smps_asm.py` assembles the smps2asm macros (Sonic 1 driver; S3 songs converted like the macros do), `audio/data.py open_library("asm"|"exported", ...)` returns the same SoundLibrary as before.
  A song that does not assemble -> named (file:line) in `library.notes`, the player shows it once, THAT song comes from the saved copy `assets/audio/` (`tools/export_audio.py` rewrites the copy; a test keeps it equal to the shipped asm). I cannot hear any of it - say so.
- **Tests:** `tests/section_checks.py` (20), `tests/sandworm_checks.py` (13), `tests/asm_music_checks.py` (14); `tests/levelselect_checks.py` and `zone_checks.py` know the section stage. Every new test was mutation-checked in a scratch copy (break the code on purpose, the test must go red) - and three weak ones were found and made exact that way; keep doing it.
- **Not done in stage 13:** Act 2 (stage 14 did it) and the special stage (stage 15 did it: `GAME_MODE_SPECIAL_STAGE`, door $FE at ($149F, $3F2) in the cave; the $FF door at ($1420, $6F0) is "end of the demo").

## Act 2 of Arid Valley (stage 14) - `levels.py AVZ_ACT2`, `engine/{zones,level,collision,graphics,m68k}.py`, `game/{camera,world,render,rings,sonic,sonic_tunnel}.py`, `game/objects/{wackyhang,wormboss}.py`, `main.py`
- **Two new act keys:** `wrap_height=0x800` (the level loops vertically; power of two $400-$8000, `zones.problems()` checks it; `Level.wrap_height / y_wrap / row_mask` = Screen_Y_wrap_value / Layout_row_index_mask - the asm's three numbers from one) and `tunnel_start=(x, y)` (the player is the tunnel Sonic; `start` stays the camera's first place). Without `wrap_height`, `y_wrap = $FFFF`, `row_mask = None`: nothing wraps and the physics comparison against the stage 9b trace is byte for byte the same (md5 `a41e851f236ca89e2782902155fc4b16` of `/tmp/trace_s14.json`; run `tests/physics_trace.py --compare` after ANY change to collision, camera, world or sonic).
- **Wrapping** lives in `Collision` (chunk row `& row_mask`), `engine/graphics.py` (foreground), `game/rings.py`, `game/render.py` (`Renderer._camera_y_for`: an object is drawn at the copy of the loop that is near the camera; the object manager is unchanged) and `game/camera.py` (follows Sonic round the loop, minimum y -$100, `fast_v_scroll` 24 px a frame, `target_max_y` = Camera_target_max_Y_pos: the lowest allowed y creeps 2 px a frame, 8 in the air at the limit).
- **Tunnel Sonic** = a mixin (`game/sonic_tunnel.py`, `TunnelMixin`): `Level.tunnel_start` -> `World._setup` calls `sonic.enter_tunnel(x, y)`, `code = tunnel_action`. y counter $7FF -2 a frame (1024-frame round), x from the wall probes ($10), LEFT beats RIGHT, no touch response (`touch_response` is never called), `hurt()` / `kill()` return at once, debug free-fly still works. **It cannot touch $16 or $19 (nor roll)** - so `python main.py --level avz2 --no-tunnel` (`Game.no_tunnel`, `start_level` copies the spec with `tunnel_start=None, start=<tunnel start>` and turns the debug free-fly on: there is no floor at that start) is the way for the user to meet them; tests use a spec copy with `tunnel_start=None` (`act2_checks.Arena`).
- **Objects:** `$16` `WackyHangLine` (rolling Sonic at/below y-$66, x-$116..x+$196; `object_control`; script of Sonic frames $12-$15; new A/B/C press lets go), `$19` `WormBoss` (main + 5 `WormSegment` + `WormHead` / `WormJaw` / `WormEggman` + `WormShot`, egg bomb, sparks; 8 head hits; ends with the end-of-demo notice via `World.enter_section("end")`'s message). Sprites `assets/objects/wormboss.*`, `wormegg.*` (flash twins are named `*_flash`: the importer page rejects "!"). Palette patches: `World.palette_patches` + `render.py` (line 1 of the level is overwritten by the boss's own colours). `m68k.random_number` + `World.random_number()` = RandomNumber.
- **Known behaviour, NOT verified against the ROM:** with the level's objects loaded the solid sideways spring at ($8A, $4A2) holds the tunnel Sonic at y $480 for ever (a test is named KNOWN BEHAVIOUR). Act 2's layout names 10 chunk numbers (97 cells, up to 303) that its chunk file (250) does not have - drawn as chunk 0, said in `level.problems`. The worm's $1A0 jumps leave the arena (as the asm does).
- **Tests:** `tests/act2_checks.py` (20 checks; Pillow stand-in, ~2 s); `levelselect_checks`, `section_checks`, `zone_checks`, `sound_checks` know the 27 levels / the third stop of Arid Valley's Right key / `tunnel_start`. Mutation-checked: 36 deliberate breakages, 35 caught; the 36th (`d2 += 0x10` in `WormJaw.spit`, after the last ball) changes nothing. The general fuzz suite only plays Act 1's objects; a separate 24-start random run on Act 2 and the boss arena (48,000 frames) crashed nothing but is not in the repo.
- **Not checked:** how anything sounds, a real pygame window, the ROM. **Next:** see README "Roadmap" (the original HUD art, the fade-in at the start of a level).

## The special stage (stage 15) - `game/special/{stage,slots,view,mode,data}.py`, `data/ss/`, `tools/{export_special_stage,asmdata}.py`, `engine/enigma.py`, `main.py`, `game/world.py`, `audio/ids.py`
- **A game mode of its own:** `GAME_MODE_SPECIAL_STAGE = 2` (`Game.MODE_TICKS`, `tick_special_stage`).  The cave door `$FE` -> `World.enter_section("special")` sets `world.special_stage_request` (returns False: the door gives Sonic back as before); `Game.tick_level` calls `open_special_stage()` after that frame; `close_special_stage()` brings back rings / extra life flags / lives / `Game.continues` / `world.rng_seed`, stops the stage's song, shows the notice "END OF THE DEMO ..." and restarts the level song.  The level is frozen (not stepped, not drawn) while the stage runs.  `python main.py --special-stage [N]` (N 0 - 5; none = the ROM's maze 1).
- **Rules without pygame:** `stage.py` `SpecialStage(data, stage=1, sound, rings, extra_life_flags, lives, continues, centre, emeralds, vint_base, rng_seed)`, `step(held, pressed)`; every number carries its asm label (`sub_4BD5A`, `Obj09_ChkItems2`, `loc_4C026` ...).  `slots.py`: `SlotMachine` (states $00 - $18), `Cage`, `SpikePayout` / `RingPayout`.  `view.py`: `SpecialView.draw(stage, surface)`.  `mode.py`: `SpecialStageMode(root, assets, w, h)` is what main.py runs (`enter`, `step`, `draw`, `sound.take()`, `result`, `collected` = Emerald_count).  `data.py`: `load(folder)`, `SpecialDataError` (main.py catches it: the door then gives Sonic back with a message).
- **Data:** `data/ss/` (20 files) is made from the user's asm by `python tools/export_special_stage.py <Conquest folder>` (Enigma / Kosinski / Nemesis, the `dc.b` / `dc.w` tables through `tools/asmdata.py`); a test regenerates it and compares byte for byte when `CONQUEST_SRC` (or `/tmp/conquest_src/Conquest`) exists, else it says SKIPPED.  The tile table gets the level's art FIRST and the reels' first picture on top (a mutation check found it the other way round).
- **Decisions the user was not asked about (tell them, do not change quietly):** maze 1 only is reachable in the game (the ROM's `moveq #1,d0`); cage of maze 1 at ($430, $580) (ROM quirk, two bytes into the table); rings / lives / continues / RNG seed go in and come out; "END OF THE DEMO" notice after the stage (the ROM goes to a mode the port lacks); a collected emerald is removed from the maze (the ROM's `S1SS_Load` hangs); the picture is as wide as the level's (all cells drawn, no 16 x 16 window, no sprite limit); no fade to black on the way in or out; no HUD (the asm draws none); UP / DOWN blocks do not change the speed (commented out in the asm).
- **Tests:** `tests/specialstage_checks.py` (53 checks, ~50 s; `python tests/specialstage_checks.py [substring]`; `--golden` prints new numbers for `GOLDEN_SPINS` after an INTENDED change to the machine).  It holds `Lit`, a literal second implementation of Obj09 compared frame by frame with the real code (finds sign / wrap mistakes only, not a shared misreading), and golden digests of six whole slot-machine rounds (regression only: "the same as before").  Mutation-checked: 56 deliberate breakages, 55 caught, one changes nothing.  `tests/sound_checks.py` knows the 11 `ss_...` / `enter_ss` names and scans `play_name("...")`; `levelselect_checks.py` expects three game modes; `section_checks.py`: `$FE` is not "nowhere to go" any more.
- **Not checked:** how anything sounds, a real pygame window, the ROM.  Nobody has played it.  Say so; do not claim it plays right.

## Sound: the MP3 channels and the underwater flag
- 4 effect channels + 3 music channels play .mp3/.ogg/.wav/.flac in the AUDIO PROCESS (numpy, `audio/mp3_channels.py`), next to the untouched SMPS
  driver; not with pygame's channels (they cannot join a file mid-way, drift, and cannot be filtered). The 3 music channels share ONE sample clock
  (a channel that starts late joins at the clock position; the lowest-numbered playing channel sets the loop length). Rules: README "The MP3 channels".
- Game side: `world.sound.play_mp3_sfx / play_mp3_music / stop_... / set_mp3_music_volume / preload_...` and the flag `world.sound.underwater`
  (`game/sound.py`; it must not import numpy or pygame). Commands are tuples: `sfx, sfx_stop, music, music_stop, music_volume, preload, underwater`.
  `audio/` does not import `config`: `main.py start_audio` passes the settings (AUDIO_UNDERWATER_CUTOFF / _FADE / AUDIO_MP3_CACHE_MB).
- The flag is game state: a level start puts it back to dry, the debug rewind re-sends it, a rebuilt audio engine gets it again (tests for all three).
  With no MP3 channel playing and the flag off the SMPS output must stay bit-identical (`engine_is_unchanged_when_the_channels_are_idle`).
- Files: `assets_custom/mp3/{music,sfx}` (the user's) before `assets/mp3/{music,sfx}` (the demo, made by `tools/make_demo_audio.py`; a test compares
  the shipped .mp3 files with what the tool makes today - run the tool again, needs ffmpeg, after you change it).
- F8 sound test: 4th list = the MP3 files, 1-4 = channel, U = flag. Nobody has listened to any of this; pygame's own MP3 decoding was never run
  (ffmpeg stood in). `tools/check_audio_file.py` shows the user which reader works on their PC. Say so; do not claim it sounds right.

## Careful
- The user plays on their OWN copy of the project, with edits of their own (their `Masher` object, the import line at the bottom of
  `game/objects/__init__.py`, maybe `config.py`, `levels_info.py`, `assets_custom/`, `data_custom/`, a saved `Objects.edited.bin`; `config.py` lost `SHADOW_SONIC_VISIBLE`
  in stage 8 - an old copy that still has it does no harm). They asked for the ENTIRE
  source in every delivery (a zip with only the changed files confused them): ship a FULL-project zip, and in the update notes say which of their own files to
  keep or merge (the lines to add to `game/objects/__init__.py`, ...) so that copying it over theirs does not silently erase their work. Say which files changed.
- The port copies what the asm does, bugs included. The deliberate quirks have switches (README "ROM behaviours I kept on purpose",
  `config.py`). Do not "fix" one without asking.
- The user's asm project is NOT in this folder. Comments cite it ("s2.asm ~23494", `Sprite_ListingK`). Ask the user where it is when you need
  it; do not guess what a routine does.
- Things the user added themselves (new objects in `game/objects/`, sheets in `assets_custom/`, edited Objects) are not described here: look
  in the folder before assuming anything about them.
