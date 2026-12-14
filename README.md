# Conquest - Arid Valley Zone (Python port)

Your SHC 2025 hack, *Eggman's Conquest*, rebuilt as a native PC game in Python + Pygame, one stage at a time.

**Stage 15 (this zip): the special stage - the rotating maze, the slot machine that catches Sonic, the cave's door `$FE` - and `--special-stage`.**

* **It plays.**  In Arid Valley act 1 go into the cave (the door at $36A0, $1F0), walk to the second door at ($149F, $3F2) and press **UP** in front of it: that is the asm's door `$FE`.  Or start it straight away: `python main.py --special-stage` (`--special-stage 0` ... `5` picks one of the six mazes; the ROM itself always loads maze **1** - `S1SS_Load` does `moveq #1,d0` - so that is what the door and a plain `--special-stage` give).  Keys are the level's: **Left / Right** speed Sonic up and brake him (he runs along the maze, the maze turns around him), **Space / Z / X / C** jump, **Enter** pauses.
* **What is in it, all read from your asm (`SpecialStage:` and `Obj09` in `s2.asm`, `S1SS_Load`, `S1SS_ShowLayout`, `SS_AniItems`, the slot machine `Slots_CycleOptions`):** the 64 x 64 maze of 24-pixel cells (walls whose colours slide, bumpers, UP / DOWN / R blocks with their cooldowns, ghost blocks and their switch, glass that breaks in four touches, rings with the 50th ring = a continue and the 100th = an extra life, 1UPs, one emerald per maze, GOAL blocks), Sonic's own movement and collision (`Obj09_Move`, `Obj09_Fall`, the 2 x 2 cell probe), the exit (the maze speeds up and the stage ends 155 frames after a GOAL), the 22-frame fade-in, the clouds and the **slot machine**: touch its cage and it catches Sonic, the maze turns 16 times as fast, three reels spin and stop one by one, and it pays in rings (2 ... 120 in the rounds I ran) flying in from a circle - or throws **100 spikes** that take a ring each if the Eggman picture comes up.  When the maze is lined up again he is let go.
* **The way back.**  When the stage ends the cave is exactly where it was (the level waits, frozen, while the stage runs) and the game shows "END OF THE DEMO (the PC version just carries on)" and starts the level's song again.  **The rings, lives and continues go into the stage and come back out** (that is how the asm does it: `Saved_ring_count`, `Saved_extra_life_flags`; the PC version also keeps the dice - `RNG_seed` - over the stage).
* **The files of the stage are made from YOUR asm** by `python tools/export_special_stage.py <your Conquest folder>` (the 20 files in `data/ss/` are what it made from the files you sent me; run it again after you change a maze, a wall colour, a mapping or the item table).  `engine/enigma.py` is the Enigma decompressor the mazes need.
* **Things I would rather say first - please read them.**  (1) **Nobody has played it with hands on a keyboard, and I could not compare it with your ROM**: everything ran against my Pillow stand-in for Pygame; I looked at pictures it drew (the maze in several turns, the machine, a ring payout, a spike payout) but how it FEELS - the speeds, the turn, the machine's timing - is untested, and so is every sound.  (2) **The ROM only ever loads maze 1**; the other five mazes are in the files and play with `--special-stage N`, but your game never shows them.  (3) **The picture is 400 pixels wide**: the maze is drawn over the whole width, the ROM's window of 16 x 16 cells and its limit of about 80 sprites per frame are not copied.  (4) The ROM's screen fades to black on the way in and out; the PC version cuts (`Pal_FadeToBlack` is not ported), and there is **no ring counter on the screen because your asm draws none**.  (5) The ROM would **hang** loading maze 1 a second time with its emerald already collected (`S1SS_Load` loops looking for a free cell); the port takes a collected emerald out of the maze instead.  (6) The slot machine's cage is where the ROM's table really puts it for maze 1 - ($430, $580), two bytes into the table - not where the table's own row for that maze says.
* **Checked:** the new `tests/specialstage_checks.py` (53 checks) and every older suite, one at a time - the numbers are in "How I know it works".  I broke the new code on purpose 56 ways, one change at a time: 55 made a check fail; the 56th changes nothing (a >= against a > in the braking code, which give the same number at the exact boundary).  **Not checked:** how anything sounds, a real Pygame window, any comparison with your ROM.  **A real bug the checks found:** the slot machine's first reel pictures were put into the tile table before the machine's own art, which wiped them out (the ROM does it the other way round) - fixed, and a check pins the order.

**Stage 14 (the zip before this one): Arid Valley ACT 2 - a level that loops upwards, Sonic in his tunnel, the hang line `$16`, the worm boss `$19` - and a `--no-tunnel` switch.**

* **Act 2 plays.**  `python main.py --level avz2` (or `--zone 0 --act 2`), or in the level select: Arid Valley, **Right** until it says `ACT 2` (the order is `ACT 1`, `ACT 1 SEC 2` = the cave, `ACT 2`).  It reads your `Act 2 ...` files in `data/avz/` (layout, tiles, blocks, chunks, objects, rings, `PaletteAct2.bin`, `IndexesSKAct2.bin`), plays `MusicAVZ2` and has 38 objects.  **Your Act 2 layout names 10 chunk numbers (97 cells, the highest is 303) that `Act 2 Chunks.unc` does not have** (it has 250 chunks): the game draws those cells as chunk 0 and says so when the level starts.  It looks like an unfinished layout, so I left it alone.
* **A level that loops.**  One line in the act's entry in `levels.py` - `wrap_height=0x800` - makes a level loop vertically, like the three numbers `AVZBackgroundInit` sets in the asm (`Screen_Y_wrap_value`, `Camera_Y_pos_mask`, `Layout_row_index_mask`): the collision, the drawing of the tiles, the rings, the objects near the seam and the camera all go round the top and the bottom.  An act without that line (all the others) is as before: **the physics comparison with the stage 9b zip is still byte for byte the same** (15,000 frames in 10 places).
* **The tunnel Sonic** (`tunnel_start=(0xC0, 0x5E0)` in the act's entry; `game/sonic_tunnel.py`).  Act 2 does not make the ordinary Sonic: it makes `Obj_SonicinTunnel`.  Sonic rises 2 pixels every frame by himself (the loop is 1024 frames long), runs along the wall on his left (LEFT) or on his right (RIGHT), and **nothing touches him and he touches nothing**: no rings, no enemies, no hurt, no death.
* **Two objects.**  `$16`, the **wacky hang line** (an invisible wire: roll onto it and you hang from it, LEFT / RIGHT move you along it, a new press of a jump button lets go), and `$19`, the **worm boss** (`ObjDustHillCaterPillarBoss`: a tower of five balls and a head that sways, a jaw that spits two balls at you, Eggman in his dome; touch a ball twice and it breaks, the worm sinks, throws a bomb and comes up 416 pixels to one side; eight hits on the head end the fight; its own song, palette colours and sounds, and the HUD slides out of the screen).
* **Two things you will meet at once - please read them.**  (1) **Act 2 stops at the first spring:** the tunnel Sonic reaches the solid sideways spring at ($8A, $4A2) after about 444 frames and the port holds him on top of it for ever.  That is what the code I ported does with your level files; **I could not check it against a ROM**, and your Act 2 looks unfinished (those 10 missing chunks, a boss arena with no floor), so it is not the last word on what the original does.  (2) **The tunnel Sonic cannot touch the hang line or the worm** (he has no touch response and never rolls), so you cannot play those two with him.  **`python main.py --level avz2 --no-tunnel`** gives Act 2 the ordinary Sonic instead: he starts at the tunnel's start place in the debug free-fly (there is no floor under it) - fly to the wire at ($10C0, $5BE) or to the boss at ($21C1, $41D), press **F1, then F**, and he lands.
* **The boss ends the demo:** after the 8th hit the pieces fall away and the game shows the "END OF THE DEMO (the PC version just carries on)" notice, like the cave's last door (the asm sets `GameModeID_NOCHAOS` there).
* **Checked:** the new `tests/act2_checks.py` (20 checks) and every older suite, one at a time - the numbers are in "How I know it works".  I broke the new code on purpose 36 ways, one change at a time, and 35 of them made a check fail (the 36th changes nothing: it alters a counter that is never read again).  **Not checked:** how anything sounds, a real Pygame window, any comparison with your ROM.  **Still not ported: the special stage** - its door ($FE in the cave) still says so on the screen; it is the next stage.

**Stage 13 (two zips ago): your asm music is read directly, the cave of Arid Valley act 1 is in (section 2 of the act, through the cave door), and four new objects - a button, a trap door, a zip line and the sandworm.**

* **The music comes from your asm files.**  When the game starts it reads `SoundDriver/` - `s1.sounddriver.asm` (its `MusicIndex` / `SoundIndex` tables and every `include`) and the songs and sound effects written with the smps2asm macros (`smpsHeaderFM`, `smpsSetvoice`, `smpsLoop` ... plus `dc.b` note lines) - and assembles them itself (`audio/asmsource.py` reads the project, `audio/smps_asm.py` is a small assembler that knows the macros of `_smps2asm_inc.asm`; no 68k assembler is needed).  Change a song in asm, start the game, hear the change.
  `config.py`: **`AUDIO_SOURCE = "asm"`** (the new default; `"exported"` plays the saved copy in `assets/audio` as before) and **`AUDIO_ASM_FOLDER`** (`"SoundDriver"` = the copy next to `main.py`; point it at your own folder, `r"C:\hack\Conquest\SoundDriver"`, to hear the songs you are working on without copying anything).
  **A file that does not assemble is named** - `Mus - AVZ1.asm:41: unknown macro 'smpsNoSuchMacro' - MusicAVZ plays from the saved copy in assets/audio instead` - on the screen and in the console, and **only that one song** plays from the saved copy; everything else keeps coming from your files.  A missing file, a missing drum or a folder that cannot be used at all are handled the same way (each says what was wrong).
  What is proved: all 30 songs, 53 sound effects, 13 drums, the SEGA chant, every slot and every title come out of your files **byte for byte** like the saved copy; a song changed in asm is the song that plays (I measured the pitch the driver makes).  **What I could not do: listen** - there is no sound card here, so how it sounds is as untested as in stage 4.  `tools/export_audio.py` still writes the saved copy (`assets/audio/`) from the asm files, and a test checks that the shipped copy is up to date.
* **The cave.**  The door of Arid Valley act 1 ($36A0, $1F0) works now.  UP in front of it: the door animation (62 frames), then the level is **rebuilt as section 2 of the act** (the asm's `CurrentIndoorSection = 2`): `LayoutSec2.bin`, `Objects1.1.bin` (51 objects), `RingsSec1.bin`, the night palette, Sonic at ($2A0, $EC), the death line at y $818 (`PlayerMaxYBounds`), the indoor scroll code, the cave's song (`MusicAVZ11`) and every sprite sheet that has one in **the cave's colours** (`<name>.cave.png`).  Lives and score are kept, rings and time start again, like after a death.
  The zone table has **sections** now (`sections={2: dict(...)}` in the entry of an act - "Sections of an act" below): `python main.py --level avz1s2` starts the cave, the **level select** lists it as `ACT 1 SEC 2` (Left / Right visits `ACT 1`, `ACT 1 SEC 2`, then act 2 ...), and **L** in the cave opens the list on it.  The debug rewind works across the door.
* **Four objects only the cave has** (all four read from the asm like the others; each file starts with a long comment):  **`$0B` button** + **`$09` wooden trap door** (stand on the button and a door of wooden balls far away swings open in 42 frames; the button writes a flag into the door's entry in the object list, so a door that is made again stays open), **`$14` zip line** (grab the handle: it crawls, then carries you about 1500 pixels along a wire and falls apart), **`$95` sandworm** (a head and five balls that jump out of the sand every 3 seconds, with sand puffs and splashes; the head can be destroyed, the balls hurt).
* **What is NOT in yet, and I would rather say it first:** **the two doors inside the cave** ($FF at ($1420, $6F0) = "end of the demo", $FE at ($149F, $3F2) = the special stage) say so on the screen and give Sonic back where he stood.  **Arid Valley Act 2 and the special stage are not ported** - you asked for them in the same message, and they are each a big piece of work (Act 2 loops vertically, has its own tunnel mode for Sonic, a second zip line and the caterpillar boss; the special stage is a game mode of its own).  They are the next stages; the cave's doors are where they will plug in (`World.enter_section`).
* **Things the original does that you may notice** (all kept on purpose, see "ROM behaviours I kept"): the button sinks 4 pixels every time it is made again; after invincibility or the speed shoes run out inside the cave the OUTDOOR song comes back; the sandworm jumps 96 pixels sideways in its first frame (the asm hides it behind the sand splash); the camera lags behind the zip line when it is fast.
* **Checked:** the whole battery ran once, **one suite at a time, on the files of the zip extracted into an empty folder** (with `OBJ_EDITOR` set to the `ObjEditorFinal.py` you uploaded), and every suite passed - the numbers are in "How I know it works" below (new: section 20, sandworm 13, asm music 14; the older suites that learned about sections and the cave pictures: level select 19, zone 27, level editor 11 + 66 + 28, importer 15 + 9 + 15).  The physics comparison with the stage 9b zip is byte for byte the same file as before (15,000 frames in 10 places).  **The first full run found two mistakes of mine** (the sprite importer would have lost the cave pictures of a sheet you re-drew, and two sound tests waited for a message that no longer comes first and hung); both are fixed and the whole run was done again from a fresh copy.  **Not checked:** I have never heard any of the music, and the game has not been run in a real Pygame window (everything ran against my Pillow stand-in).

**Stage 12 (three zips ago): a level select inside the game - a new game mode that writes `(Current_zone).w` - and a fix for the window title of the new zones.**

* **The level select.**  `python main.py --level-select` opens a list of every zone of `levels.py` (24 now: the number in hex like your editors, the name, the act).  **Up / Down** pick the zone (it goes round, and a held key repeats), **Left / Right** pick the act (a zone with two acts, like `acts`, shows `< ACT 2 >`; every zone remembers its own act),
  **Enter, Space, Z, X or C** play it, PageUp / PageDown / Home / End jump along the list, Esc quits.  **In a level press `L`** to come back to the list (the cursor is on the zone you were in).  `START_IN_LEVEL_SELECT = True` in `config.py` makes a plain `python main.py` open the list, and `python main.py --level-select --zone 17` opens it with the cursor on November.
  A zone you add to `ZONES` is in the list by itself, and a table longer than the screen scrolls.  Details: "The level select (stage 12)" below.
* **`(Current_zone).w`, and the game mode.**  Like the original, the program is always in ONE game mode (`game.game_mode`, your `Game_Mode`) and every frame runs the routine of that mode - the jump table is `Game.MODE_TICKS` in `main.py`: mode 0 is the level (everything the game did before), mode 1 is the level select (`game/levelselect.py`).
  Start in the list writes the zone word - **zone in the high byte, act in the low byte, the act counted from 0** (`$0201` = zone 2, act 2) - into `game.current_zone`, and the level mode starts the level that word means.  The screen shows the word it is going to write (`CURRENT_ZONE = $0400    LEVEL ALPHA1`), and your objects can read the same word from **`world.zone_and_act`** (`world.zone` and `world.act` are still the two halves).
  **I took the layout of Sonic 2's `Current_ZoneAndAct` - you wrote `(current_zone).w`; if your hack lays its word out differently, tell me.**  The layout is in three small functions in `engine/zones.py` (`zone_word`, `split_zone_word`, `level_for_word`) and nowhere else.
* **What Start does:** a new `Level`, `World` and debug mode - 3 lives, no rings, score 0, the objects created again, Sonic at the start, the debug mode off (a button that is still down when the level starts is not a new press, so Sonic does not jump because Space chose the zone).  The window, the sprite sheets and the sound player stay.
  Opening the list stops the music (a pause is lifted first), the list is silent, and the level you choose starts its own song.
* **A bug I put in stage 11 and found while testing this:** the window title of zones 4 - 23 said "Arid Valley Zone Act 1", because `zone_act()` copied Arid Valley's act name together with its files.  One line in `levels.py` (`act.pop("name", None)`) fixes it: the flat zones are called "Test Zone Alpha Act 1" and so on, and a test now checks that all 25 levels have a name of their own.
* **Checked:** the new `tests/levelselect_checks.py` (19 checks: the word; the cursor, its wrap-around and its held-key repeat; the page, act, Home and End keys; Start with every button, and a button that was already down not counting; tables of 1 to 300 zones; the text of the picture against the pixel font; the game starting as before; `--level-select` and the config flag; Start = a fresh game; every one of the 25 levels reached with the keys a person uses; L, the pause and the sound commands; a level started from the list playing exactly like one started from the command line; a word the table has no level for), and `tests/levelselect_sound_run.py` (the real audio process and a WAV: the level's song, **silence** while the list is open - for as long as it is open - and the song again in the level you chose).  I broke my new code on purpose in 31 ways (one change each).  Of the first 30, 28 were caught at the first try: the two that were not were a line that did nothing and a line that repeated another one (I removed both), and I made the held-button check stricter; then all 30 were caught.  The 31st (L read before the debug mode gets the key) was caught by the F8-panel check I added afterwards.  The sound test was broken two more ways (the list not stopping the music; the new level's song thrown away) and caught both.  Every older suite ran again and passed (numbers in "How I know it works"), and **the physics comparison with the stage 9b zip is byte for byte the same** (15,000 frames in 10 places).  One test of stage 11 (the PNG export) failed in my full run - **on the stage 11 files too, so not because of this change**: it read a message of the page after a long comparison, and the page removes that message after 4 seconds.  It now keeps a record of the messages, and I broke the page's message on purpose to see that it still fails when the message is wrong.

**Stage 11 (four zips ago): 24 zones ($00 - $17), each in a folder of its own that your editors open, a zone box in the level editor, and "Save as PNG" for a whole layer.**

* **24 zones.**  You wrote "at least $18 zones"; I read `$18` as hex, which is 24, so the table has zones **$00 - $17**.  (If you meant decimal 18, 24 covers it.)  `ZONES` in `levels.py`: zone 0 is Arid Valley, zones 1 - 3 are the test zones of stage 10 (`scroll`, `acts`, `sandbox`), and
  **zones $04 - $17 are 20 new test zones named after the NATO alphabet: `alpha` `bravo` `charlie` `delta` `echo` `foxtrot` `golf` `hotel` `india` `juliet` `kilo` `lima` `mike` `november` `oscar` `papa` `quebec` `romeo` `sierra` `tango`.**  All 20 are the same flat floor (64 chunks = 8192 pixels long, ten rings, no objects,
  Arid Valley's art copied in, two scroll codes: `avz` and `locked`).  They are places to build in, not levels: you turn one into a real level by changing the files of its folder, and its name if you like (see "Turning a test zone into a real one").  `python main.py --zone 17`, `--zone 0x11` and `--zone november` all play zone $11; `python main.py --list` prints all 24.
* **Every zone has a folder of its own, and zones share nothing** (in stage 10 zones 1 - 3 still read Arid Valley's files): `data/<key>/` holds `Tiles.bin`, `Blocks.unc`, `Chunks.unc`, `Palette.bin`, `PaletteNightBoss.bin`, `IndexesSKAct1.bin`, `Sand Showers from AVZUnc.bin`, `Layout.bin`, `Objects.bin`, `Rings.bin` (the names of `data/avz/`) and an `S3KLVL.ini`.
  **Your object editor** opens `data/<key>/Objects.bin` (the 8-byte layout of stage 10; a flat zone has one entry, the end entry) and **the level editor** lists the zone.  Saving in one zone never writes into another.  Only the three collision files (`data/collision/`) are still one set for the whole hack, like in your project.  A folder is about 90 KB.
* **The level editor has a zone box now** (top left of the page): the 24 zones in the order of `levels.py`, with their number (`$0A` or `10`, like the rest of the page), key and name.  Pick one and the page opens that folder; a save goes into `data_custom/<key>/` of that zone only.  A zone with changes that are not saved cannot be left (the page says so and stays: save or undo first).
* **"Save the layer as PNG"** (Level layout screen, right-hand panel).  One button writes the **whole layer** - the foreground, or the background, FGF or BGB, whichever you have open - as ONE PNG file (`avz1_foreground.png`; Arid Valley's is 19968 x 3072 pixels), drawn the way the game draws it: with the palette and the sand picture chosen at the top of the page, and with what is in the editor right now
  (unsaved edits too).  A tick box decides what happens where nothing is drawn: the palette's colour 0 (a normal picture) or see-through (a PNG with an alpha channel).  No grid, rings or collision.  The page does not draw the whole picture at once (a browser canvas stops at 32767 pixels across, and the editor allows layers 32768 across): it writes the file one row of chunks at a time,
  so the browser's canvas limit does not apply (the biggest I ran: 256 x 72 chunks, see below).  It needs a browser from 2023 or later (it uses the browser's own `CompressionStream`).
* **`tools/make_zone.py`** (it replaces `tools/make_sandbox.py`, which is gone): `python tools/make_zone.py KEY "Name"` writes the folder of a zone - a flat floor, or `--copy-level` for a copy of Arid Valley's level (or of another zone's, `--from OTHER`) - and prints the row to paste at the END of `ZONES`.  It refuses to overwrite a folder without `--force`.  The sandbox (zone 3) has the same three level files as in stage 10.
* **Checked** (the numbers are in "How I know it works"): all the suites, one after the other, and all passed - zone 27, object format 16, object 154, debug, loader 5, wide 19, sprite rotation 11, silhouette 21, band 17, audio 32, sound 32, mp3 35, level editor 11 + 66 + 28, **zone box and PNG export 6 (new)**, importer 15 + 9 + 13, the random-input run (146 starts, 102,200 frames, 0 crashed, with the sound driver), the sound recording of the real game loop (0 underruns), and the physics comparison with the stage 9b zip (15,000 frames in 10 places, the two result files identical).  **Your real `ObjEditorFinal.py` (the one you uploaded, run through its own `load_layout` and `save_file`) read the `Objects.bin` of all 25 levels like the game does, and its Save wrote each one back byte for byte.**  I also broke the new code on purpose 5 times (the PNG's red and blue swapped, its backdrop colour made black, the last row of chunks left out, one wrong checksum in the file, and the zone box's "unsaved changes" guard switched off) and every one made a check fail.
  **Not tried:** a real Pygame window (everything ran with my Pillow stand-in), your ROM, SonLVL (it has never opened the `S3KLVL.ini` files I wrote for the zones), Firefox or Safari for the PNG export (Chromium only), and a PNG of the very biggest layer (256 x 256 chunks = 32768 x 32768 pixels, a billion pixels):
  the biggest I exported was 256 x 72 chunks (32768 x 9216 pixels, 302 million, a 21 MB file, about 6 seconds in headless Chromium here).

**Stage 10 (five zips ago): the object file exactly as YOUR EDITOR reads it, a zone table (Arid Valley is zone 0), several scroll codes per stage, and three test zones.**

* **I got the `Objects.bin` layout wrong in stages 9 and 9b - and I told you it was your format.**  I had put a count word in front of the objects and written ids and flags the way I read them in `SpritesLoadManager.asm`, and I never ran those files through
  your editor.  Your `ObjEditorFinal.py` reads **8 bytes per object from the very first byte, no header**, and an entry whose x is $FFFF ends the list - so it showed the first object of my file as a different object (x $0091 ...) and every one after it
  shifted.  That is why the file "did not seem to be read properly".  **The files in `data/avz/` and the game's own reader and writer are now exactly what `load_layout` and `save_file` of your editor read and write:**
  x word, y word (bits 0-13 = y, bit 15 = mirrored), id word (the number your editor shows as "Object ID": the object number x 4), subtype byte, subtype-2 byte (bits 0-6, bit 7 = flipped), sorted by x, then one more 8-byte entry whose x is $FFFF.
  **How I know:** `tests/objformat_checks.py` takes the real `load_layout` and `save_file` out of your file (with Python's `ast`; no window opens) and runs them on the shipped files: your editor reads 146 / 51 / 38 objects the way the game does, and its
  Save button writes every file back **byte for byte**.  (Put `ObjEditorFinal.py` next to the project, or set `OBJ_EDITOR=path`, to run that check on your own copy; without it the check says SKIPPED and the other 15 still run.)
* **What I cannot verify: your ROM.**  `SpritesLoadManager.asm` (`move.w (a0)+,d0` ... `dbf d0`) starts reading with a **count word**, and your editor writes none.  So either your build adds it, or the ROM includes another file.  I followed your editor, because that is
  the file you showed me working.  If the ROM does need the count word, it is a one-line change in `write_objects` (`engine/level.py`) - tell me.
* **A file from stage 9 / 9b** (an `Objects.edited.bin` that the debug mode's Ctrl+S wrote) has the count word in front.  The game refuses it with a message that says so, and **`python tools/fix_objects.py FILE`** makes a file of the right layout out of it (`FILE.fixed.bin`;
  the original is not touched).  It is a rescue tool for those files only - the game still reads ONE layout.
* **Zones, acts and scroll codes.**  `levels.py` has a table now, **`ZONES`**: the place in the list is the **zone number** (Arid Valley is **zone 0**; the three test zones are 1, 2 and 3), and every zone has a list of **acts** (act 1, 2 ...).  It is the Python version of
  the asm's zone tables (`Offs_BackgroundInit`, `Offs_BackgroundEvent`, `StartLocations_S3K`, `LevelSizeArryForS3K` ...: one row per zone and act).  `python main.py --zone 1 --act 1` plays a zone and act (a number or the zone's key), `python main.py --level scroll1` the same by name,
  `python main.py --list` prints the table.  `world.zone` and `world.act` are the asm's `Current_Zone` / `Current_Act` for your objects.  `LEVELS` (what the rest of the game reads) is made from the table, so `--level avz1` and every older line of code still work.
* **Several scroll codes per stage.**  Your `SwScrl_AVZ` already has two: the outdoor one and the branch for `CurrentIndoorSection <> 0`.  Both are in `engine/background.py` now (`"avz"` and `"avz_indoor"`; the indoor one checked word by word against a transcription of your asm), plus `"locked"` (no parallax) and
  `"drift"` (every band slides by itself - an example of a code of your own).  A stage lists its codes in a **table** (`backgrounds=["avz", "avz_indoor"]`: number 0, number 1 ...), says which one starts (`background_start`), and can switch by the camera's position
  (`background_regions=[(x from, x to, code), ...]`: the moment the camera enters a row, that code starts).  Objects and events change it by code with `world.set_background(1)`, and **the debug mode's B key steps through the stage's table** (Shift+B backwards) so you can look at every code on any stage.
  See "Zones, acts and scroll codes" and "The background scroll" below.
* **Three test zones** (in stage 10 they all reused Arid Valley's art; since stage 11 each has a folder of its own): **zone 1 `scroll`** - Arid Valley with four scroll codes that switch as you run; **zone 2 `acts`** - two acts that differ in their rows of the table (a short level, another start,
  another song, another scroll code); **zone 3 `sandbox`** - a flat floor with ten rings in **its own folder `data/sandbox/`** (its own layout, an empty `Objects.bin`, its own rings), made by `tools/make_zone.py` (stage 10 had `tools/make_sandbox.py`; it is gone).  Press F1, Tab to the PLACE tool, put objects in, Ctrl+S: `data/sandbox/Objects.edited.bin`
  is a file your editor opens.  Arid Valley's Act 2 is **not** in the table (the cave section is, since stage 13): Act 2 is a level that loops vertically (`AVZBackgroundInit` sets `Screen_Y_wrap_value`), and this port's camera and collision do not wrap yet.
* **One thing the table changed in the level editor**: it matches the files of an `S3KLVL.ini` section to the entries of `levels.py`, and several entries now use Arid Valley's files; the editor takes the **first** one in the table (`avz1`), so its start marker, camera limits and layer settings stay Arid Valley's.
  *(Stage 11 added the zone box to the editor, and an `S3KLVL.ini` to every zone.)*
* **Checked** (all suites, one after the other - the numbers are in "How I know it works"): the object suites, the new `tests/zone_checks.py` (24 checks; I also broke the code in 17 deliberate ways and every one was caught), loader, debug, band, silhouette, wide, rotation, sound, audio, MP3, editor and importer suites, and the physics comparison with stage 9b.
  **Not tried:** a real Pygame window (everything ran with my Pillow stand-in), your ROM, SonLVL, and the sandbox in your level editor.

**Stage 9b (four zips ago): zone slots - and an object file I described wrongly (see Stage 10).**

* **Zone slots.**  A zone is a folder of `data/` plus an entry of `levels.py`, and `python main.py --level KEY` plays the entry called KEY.  A level entry can say **`background="avz"`** - the name of a scroll class registered in `engine/background.py`
  (`@register_background("xyz")`, like `@register(id)` for an object) - the window title and Ctrl+S follow the level, and an unknown level or background name stops the game with the list of names there are.  *(Stage 10 put these entries into a zone table and
  turned `background=` into a table of scroll codes; both older ways of writing it still work.)*
* **The object file:** the old 6-byte format of stages 1 - 8 was taken out of the game in 9b (no reader, no writer, no converter, `tools/show_objects.py` lists a file).  *The layout I put in its place - a count word and 15-bit y - was wrong, see Stage 10.*

**Stage 9 (five zips ago): an object file format of my own reading of your asm (wrong, see Stage 10), the white shape for every object (what Shadow Sonic did), scroll bands for FGF and BGB, a picture importer and
a "select many cells" tool in the level editor, and the purple box is gone.**

* **A new object manager** (`SpritesLoadManager.asm`).  *(Stage 9 also changed the `Objects.bin` layout to a count word and 15-bit y, which was wrong - Stage 10 above has the layout of your editor.)*  The object manager already sorted the objects into
  256 x 256 pixel rooms like your asm; what changed is the distance: an object is created when Sonic is **less than $110 pixels** away (the number in your new asm - the old manager used $128), and that is the one change you can see: a few objects appear 24 pixels
  later than in stage 8 (`LOAD_DISTANCE` in `game/objmanager.py` is the number to change back).  See "The object file" below.
* **The white shape, for every object.**  An object or a ring that is *behind* the high-priority tiles of the foreground (a sand fall, the front of a tunnel) or behind an FGF layer shows up on
  that layer as a **white shape** wherever the layer has pixels - the trick the Shadow Sonic object did for Sonic on the Mega Drive, now for everything.  It is on by default for the foreground and
  for FGF, per layer you can turn it off or make it fainter, and one object can opt out (`silhouette = False`).  See "The white shape" below.
* **Scroll bands** for FGF and BGB: cut a layer into horizontal strips that each move at a speed of their own (or stand still, or drift by themselves) - the way the background scrolls.  A
  settings panel on the Layout screen edits them.  See "Scroll bands" below.
* **Level editor - Chunks screen.**  **Import a picture**: a PNG of 128 x 128 pixels (or bigger: several chunks) becomes tiles, blocks and a chunk in one undo step, with the palette line chosen per
  tile and blocks the level already has used again.  A chunk can also be downloaded as a PNG, changed in a paint program and brought back with "Replace chunk".  And a **Select tool** (key **M**):
  drag a rectangle over several cells of a chunk (Shift adds, Ctrl turns cells over), then **set their solidity** for path 1 / path 2 in one go, or **give their blocks a collision shape number** - either only for
  these cells (their blocks are copied first, so other chunks keep theirs) or everywhere - or fill / clear all of them.  See "The level editor" below.
* **The purple box is gone.**  When you gained a shield or lost one, the new object (the shield, the insta-shield) is made in the middle of a frame and has no picture until the next frame, and
  the game drew its "this object has no art" magenta box for that one frame.  An object that has art but no picture yet now draws nothing for that frame, as in the asm.
* **One more thing I changed on the way**: the object manager's table of rooms has the asm's 16 rows (4096 pixels) - and now grows by itself for a taller level (there is no vertical distance test, so a
  row that wrapped round would have created objects 4096 pixels away).  Arid Valley is not that tall, so nothing changes there.

**I could not try it in your browser or in a real Pygame window** (same as before): the white shapes, the bands and the new object manager were run with my Pillow stand-in for Pygame (blending, clipping and
per-surface alpha are the part a stand-in cannot prove), and the editor was clicked through in headless Chromium only.  What I could not check is listed at the end of "How I know it works".

**Stage 8 (the zip before): no more Mega Drive limits in the level data, two new layers (FGF and BGB), rings in the level editor, sprites you can turn
by code.**

* **No limits.**  The game and the level editor no longer stop at the console's numbers: any number of **tiles, blocks, chunks, collision shapes, palette
  lines** (with any colour, not only the 8 shades per channel of the console) and **rings**, and layers as big as you like (up to 256 x 256 chunks for the
  foreground, 1024 x 1024 for the others).  Physics and everything else stay as they were.  A level that still fits the console's files is saved in exactly
  those files; one that does not is saved as `.wide` files, which the PC game and the editor read (SonLVL and your ROM project cannot).  I played 15,000
  frames of the stage 7 game and of this one in 10 places and every physics number is the same on every frame.  See "No more Mega Drive limits" below.
* **FGF and BGB.**  Two new layers of chunks.  **FGF** is drawn *in front of* the foreground (fog, rain, a grating ...), **BGB** *behind* the background
  (it shows through the background's see-through pixels).  Both scroll (a factor of the camera, plus a drift of their own), can repeat and be see-through,
  and are switched on or off **per level**: in the editor, in `levels.py` or in `data_custom/layers.json`.  Debug keys **6** and **7** hide them.
  See "FGF and BGB" below.
* **Rings in the level editor**: a Rings tool on the layout screen (place, move, delete, lay a line of rings, round them to a grid; every action one undo
  step).  `Rings.bin` keeps its format, so your ROM project reads what the editor writes.
* **The collision view is like SonLVL's**: flat colours (white = solid from the top only, yellow = sides and bottom only, black = solid all around) and
  stripes for a block that *has* a shape on that path but whose chunk switched it off.
* **Sprites can be turned by code**: `self.rotation = 30` in an object turns its picture 30 degrees clockwise around its origin while it is drawn - no
  extra frames.  See "Turning a picture" under "Writing an object".
* **Shadow Sonic (object `$22`) is gone.**  On the console it printed a copy of Sonic over the sand falls so you could see what is behind them; the PC
  port does not need that trick.  The placement in `Objects.bin` is read and ignored (no object, no slot).

**I could not try it in your browser or in a real Pygame window** (same as before): Chromium clicked through every screen and the game's own loader and
renderer (with my Pillow stand-in for Pygame) read and drew what the editor saved.  What I could not check is listed at the end of "How I know it works".

**Stage 7 (two zips ago): the level editor.**  `python tools/level_editor.py` opens a page in your web browser (the same way as the sprite
importer) where you edit **everything about a stage except the objects**, the way SonLVL does: **draw your own tiles** (or bring them in from
a picture), put four of them in a **block** (flips, palette line, priority), put 8 x 8 blocks in a **chunk** (flips and the solid bits of path 1
and path 2), lay the chunks out in the **foreground and background layout** (any size, up to 32 rows), give every block its **collision shapes**
and **draw the shapes** themselves (16 heights, 16 widths, the angle), and change the **palettes**.  Everything has undo / redo, and the
pictures are drawn by the same rules the game uses.  Saving writes into the new `data_custom/` folder with the **same file names and formats as
`data/`** - so the files can go straight back into your ROM project or SonLVL - and the game reads `data_custom/` first; `data/` is never
changed.  See "The level editor" below.  **I could not try it in your browser or in a real Pygame window**: I had Chromium click through every
screen, and I loaded what it saved with the game's own loader and drew it again with the game's own renderer (the pictures are identical) - but
please use it on a real level and tell me what is awkward.

**Stage 6 (three zips ago): MP3 channels and an underwater flag.**  Next to the original sound driver the game now has **4 sound-effect
channels** and **3 music channels** that play ordinary sound files (`.mp3`, and `.ogg` / `.wav` / `.flac`), and a **flag that
makes everything you hear - the driver's music and effects and the MP3 channels - sound like you are listening from under water**.
The special part: the three music channels **share one clock**.  Start a file on channel 2 while channel 1 is at second 10 and it
plays from *its* second 10, not from 0; when channel 1's song repeats, channels 2 and 3 repeat with it.  The sound test (F8) has a
fourth list with your MP3 files, `U` switches the flag, and `assets/mp3/` comes with a small demo song in three layers to try it on.
See "The MP3 channels and the underwater flag" below.  **I could not listen to any of it** - please play with the demo layers
(F1, F8, Right three times) and tell me what you hear.  The original sound driver is not changed (a test checks that its output
is bit for bit the same when no MP3 channel plays and the flag is off).

**Stage 5b (four zips ago): the sprite importer.**  `python tools/sprite_importer.py` opens a page in your web browser that helps you bring
your own pictures into the game: open a sprite sheet (or a handful of PNG files), let it find the sprites or cut a grid, name the frames,
put each frame's origin where you want it, build animations (the preview runs on the game's own timing), and press Save.  You can also
**re-draw one of the game's own sheets** - the miner, the springs, Sonic ...: the frame names stay, every frame you do not touch stays
exactly as it was, and the game uses your version instead of its own.  Your files go in the new `assets_custom/` folder; `assets/` is
never touched.  See "Using your own sprites" below.  The game itself changed in one small way: its loader looks in `assets_custom/`
before `assets/`.

**Stage 5 (five zips ago): the fixes from your first test run.**  Sonic's **dust** (`Obj08`: the cloud under a spin dash or a
peel-out, and the puffs that skidding and running leave behind), the **insta-shield**, and the **PoshBee's balls** in the list
of things that hurt (the bug in your ROM, kept behind a switch).  The "tiny sprite" you saw is most likely the stray flame the
Flying Worm's helper draws where the worm was made - the ROM does that too, so the port had copied it; it is left out by default
now (`WORM_SPAWN_FLAME`, see "ROM behaviours I kept on purpose").  Sonic's dust and shield object now sit in the slots right after
Sonic, the way the asm's object RAM orders them, so they run before every ordinary object.

Stage 4 (six zips ago): the sound driver.  Your hack's own SMPS driver (`SoundDriver/s1.sounddriver.asm`, with Mega PCM for the
drums) is ported to Python and runs on the exact song and sound-effect bytes of your project; the Mega Drive's sound chips
(YM2612 FM + DAC, SN76489 PSG) are made with numpy.  The game says "play sound $A0" at the same places the 68000 code does, the
level music starts / fades / changes for the power-ups like the ROM does, and there is a sound test in the debug mode (F8).
**I could not listen to any of it** (see "How I know it works - and what I could not test"), so the first thing to do is to
start the game and tell me what you hear.

Stage 3 (seven zips ago): every object of the first outdoor part of Arid Valley Act 1, and the animated sand.  All 146 entries of
`Objects.bin` (21 different objects) did what the asm does: the PoshBee and the other multi-part badniks, the vines, the swinging
platform, the quicksand, Shadow Sonic (taken out again in stage 8), the cave door and the Sonic 4 boss.  A 60 fps logic loop, no Genesis limits (no byte / word /
long wrap-around, no `$FF` frame limit, no 80-object table), and everything is split into small files that name the asm routine
they came from.

## Run it

1. Install Python 3.9 or newer.
2. `pip install pygame numpy`   (numpy makes the sound; without it the game says so and runs silently)
3. `python main.py`           (`python main.py --no-sound` plays without sound; `python main.py --zone 1 --act 1` or `--level scroll1` plays another zone / act of the table in `levels.py`, `python main.py --list` prints it: see "Zones, acts and scroll codes"; **`python main.py --level-select` opens the list of zones**, and **L** in a level goes back to it: see "The level select (stage 12)"; **`python main.py --level avz2` plays Arid Valley's Act 2**, and `--no-tunnel` gives it the ordinary Sonic: see "Act 2 of Arid Valley (stage 14)"; **`python main.py --special-stage`** starts the special stage (or go through the second door of the cave): see "The special stage (stage 15)")

| Key | What it does |
|---|---|
| Arrows / WASD | move |
| Space, Z, X, C | jump (all three pad buttons do the same, like the original) |
| Down + jump (tap, tap, tap) | spin dash, let go of Down to launch |
| Up + jump (hold), let go | peel-out |
| Up (standing in front of the cave door) | goes in: the door animation, then the cave (stage 13); the cave's second door starts the **special stage** (stage 15: Left / Right, jump, Enter pauses) |
| Enter | start: **pauses the game and the music** (restarts after GAME OVER) |
| **F1** | **debug mode** (F12 inside it lists every key; **F8** is the sound test) |
| **L** | **level select**: leave the level for the list of zones (stage 12) |
| F11 / Esc | full screen / quit |

If the game crashes it saves the details in `crash_log.txt` next to `main.py` - send me that file.  If the sound has a problem
(no sound card, ...) the game says so, goes on without sound, and writes the details to `sound_log.txt`.

Screen size, window scale and a few "copy the asm or do what players expect" switches are in `config.py`
(`SCREEN_W = 320` gives the real Mega Drive width; the default 400 shows a bit more of the level).

## The new debug mode (F1)

It replaces the A+Start placement mode.  Everything works **while the game runs** - you never leave the level.

| | |
|---|---|
| **Look** | F2 chunk grid + chunk numbers - F3 collision shapes of the path Sonic is on - F4 object boxes with `name id:subtype slot` - F5 touch boxes (red enemy, yellow item, magenta hurt, orange special, green Sonic) - F6 every floor / wall probe of the last frame - F7 camera dead zone and the vertical window. 1-8 hide background / foreground / objects / rings / HUD / **BGB / FGF** (the two layers of stage 8) / **the white shapes** (stage 9) |
| **Time** | **P** pause - **.** one frame forward - **,** one frame **back** (the whole world is snapshotted every frame: up to 10 s of rewind) - **-** / **=** slow motion 1/2 ... 1/16 |
| **Sonic** | G god mode - F free-fly (no collision) - R +50 rings - H hurt - K kill - Home restart the level - the TELEPORT tool |
| **Select tool** | click an object: **every variable of it** shows on the right (hex + decimal). Drag it to move it, arrows nudge it while paused (Shift = 8 px), C copies it, Delete removes it |
| **Place tool** | wheel or Q / E picks the object id, [ ] the subtype (Shift = 16), X / Y flip it, click puts it in the level - ids that are not ported yet appear as a labelled box |
| **Sound** | **F8** sound test (the game stops while it is open): four lists - every song by name (the hack's own AVZ songs first), the original song ids, the sound effects, and **your MP3 files**. Up / Down / PageUp / PageDown choose, Left / Right change the list, Enter plays it, Space stops all sound, F fades out. A `*` marks a sound the game re-points while it runs (the level song, the invincibility song ...). In the MP3 list **1-4 plays the file on that channel** (music 1-3, effects 1-4) and **U** switches the underwater flag (it works in every list); the panel shows what each channel plays and where the shared music clock is. F8 again closes it, stops what you started, and the level's song starts again |
| **File** | **Ctrl+S** writes `Objects.edited.bin` into the folder of the level you play (`data/avz/` for Arid Valley) in exactly the format of your project's `Objects.bin` (checked: reading and writing the real file gives it back byte for byte), so what you place here can go straight back into SonLVL / the hack |

Tab cycles Select -> Place -> Teleport.  The top-left panel shows Sonic's position, speeds, angle, the block under
the mouse, and the last sounds the game played (by name).  Handy for the new
objects: F-fly to the boss at x $4C70, or teleport next to the cave door at $36A0,$1F0, then F4 to see the object boxes.

## What is ported

**Sonic (Obj01)** - ported from `ObjSonic.asm`: walking, running, skidding, rolling, jumping (variable height),
spin dash, peel-out, balancing / looking up / ducking, springs, hurt (rings scatter and bounce), death and the level
reload, lives and game over, loops and slopes through the full sensor routines (`FindFloor`, `FindWall`,
`DoAnglePos`, ...), the camera (`ScrollHoriz` / `ScrollVerti`), path swappers, and the speed-shoes / invincibility timers.  Sonic's
dust (`game/objects/dust.py`) and his shield slot are fixed-slot objects like in the asm: the slot holds the **insta-shield**
(`InstaShield` in `game/objects/shield.py`) from the start of the level and whenever a shield is lost, and a fire / lightning /
bubble shield while he has one.

**Level objects** - all 146 entries of `Objects.bin` (the outdoor part of Act 1; the cave has its own file and its own table below) are read; 145 of them make an object (the 146th is
Shadow Sonic, see below):

| id | object | placed | notes |
|---|---|---|---|
| 01 | Monitor | 21 | every content the level uses (super ring, the three shields, speed shoes, invincibility, Robotnik); solid, breakable from above and below |
| 02 | PathSwapper | 19 | all subtypes used in the level |
| 05 | BreakableRock | 10 | plain boulder (subtype 0) and the breakable one (4), speed rules + shield breaking from the asm tables |
| 07 | Spring | 23 | yellow and red, up / down / left / right, strengths from the subtype |
| 11 | **PoshBee** | 4 | flies like the Tonbo, with two swinging chains of 17 linked pieces under it (the ball at the end of each chain hurts - the asm forgets to put it in the collision list, `POSHBEE_BALL_HURTS`); pops when you jump on it, the chains fly off as debris |
| 12 | **Flying Worm** | 7 | head + three balls + flames (not the stray one the asm leaves at the spawn point: `WORM_SPAWN_FLAME`), turns round every 255 frames, can be killed through the head or through a ball, drops a ring |
| 13 | AngryMiner | 10 | rolls up to $60 px, throws 7 sticks of dynamite (aimed at Sonic), blows itself up on the 8th; one hit kills it |
| 17 | MiscGimmicks | 17 | spike ball on a chain, scrolling cacti, still cactus |
| 18 | AvzPlatforms | 4 | subtype $0C (the only one the level uses) |
| 1A | TonBoBee | 5 | the flying badnik: patrol, bobbing wave, flapping wings that fly off when it is destroyed |
| 1B | **Cave segmenter** | 1 + 2 | the door at $36A0,$1F0: box, UP check, snap, the 62-frame door animation, then **the cave** (stage 13).  The cave has two more: $FF = end of the demo (says so and gives Sonic back), $FE = **the special stage** (stage 15: a game mode of its own, `game/special/`) |
| 1C | **Eght platform** | 1 | a column of nine platforms that ripple through a 256-frame loop |
| 1D | **Horizontal spring vine** | 2 | a bridge of ten balls: sags under Sonic, a jump on it throws him $480-$F00 high, a spin dash destroys it |
| 22 | ~~Shadow Sonic~~ | 1 | **removed in stage 8**: the entry is read and ignored - no object, no slot, nothing drawn (it was a Mega Drive trick for the sand falls, see below) - **the trick itself is back in stage 9 as an effect on every object**, see "The white shape" |
| 23 | **Sonic 4 boss** | 2 | the *event* (music request, 6 darkening steps, then the night palette) and the *boss* (a ship with a chain and a spike ball; one hit) |
| 38 | **Quicksand** | 1 | catches a falling Sonic, he sinks, jump to get out (the $C0 version - the only one the level uses) |
| 3F | **Spring vine** | 1 | a diagonal rope of eight balls that sags under you and slings you away |
| 43 | **Swinging platform** | 2 | a lift on a chain: stand on it and it swings you half way round its pivot, waits, swings back |
| 94 | **Skorp** | 5 | a scorpion that walks, sees you and lashes its six-piece tail at where you were |
| 9E | **Caterpede** | 4 | sits still until you are near, lunges at where you were, comes back; seven balls follow the head |
| A0 | **Caterpillar** | 6 | a head and four balls that bob in a wave; the head only crawls while its jaw is open |

Every one of them has its own file in `game/objects/` with a long comment at the top: what it does, how the asm does it, and
the odd things in the asm that were copied on purpose.

**The cave** (stage 13; `python main.py --level avz1s2`, or the door) places 18 kinds of object: the ones above - monitors, path swappers, rocks, springs, flying worms, the gimmick, the vines, the swinging platform, quicksand, the skorp, the caterpede and the caterpillar - and four of its own:

| id | object | placed | notes |
|---|---|---|---|
| 09 | **Wooden trap door** | 1 | eight wooden balls on a pivot: a solid wall while closed (54 wide, 254 high); when the button was pressed it turns $180 a frame until the angle's high byte is $3F (42 frames) and lies open to the right - no longer solid.  The 1 the button wrote lives in the object list entry, so the door is open every time it is made again |
| 0B | **Button** | 1 | a floor button (32 wide): the first time Sonic stands on it, a sound, the pressed picture, and a 1 in the second subtype of every id-$09 entry of one room of the level; its own entry becomes $FF, so a button made again starts pressed |
| 14 | **Zip line** | 1 | a handle on a wire: touch it and it crawls $40 pixels, then carries Sonic along the wire - ($0D2C,$02E6) then ($1285,$02D0) - speeding up and slowing down by the distance to the next point, lets him go with the unfold animation and breaks up into debris |
| 95 | **Sandworm** | 4 | a head and five balls: wait 128 frames, jump 130 pixels (65 frames), wait 64, turn round ...; the head is an enemy in the air, the balls hurt and cannot be destroyed; puffs and splashes of sand; gone when Sonic is 296 pixels away |


**Level graphics:** the foreground, background and parallax from stage 1, and now **the animated sand** (`Animated_AVZ`, the
`Sand Showers from AVZUnc.bin` art that the sand-falls and the quicksand pits use): four pictures of 12 tiles, a new one every
4th frame, exactly like `Dynamic_Normal` does it.  Palette cycling: Arid Valley has none (`PalCycle_AVZ` is a bare `rts`),
so there was nothing to port.

Also: rings (placed, sparkling, dropped when hurt, the 100-ring 1UP), enemy explosions, freed animals, score pop-ups
with the chain bonus, the timer and the (simplified) HUD.

**Not in yet - and what happens instead:**

* **Nothing of the level's own game is left out any more** (stage 13 did the cave, stage 14 Act 2, stage 15 the special stage).  The door $FF at ($1420, $6F0) - "the end of the demo" - and the end of Act 2's boss show the "END OF THE DEMO" notice and the game carries on; the door $FE at ($149F, $3F2) starts the special stage ("The special stage (stage 15)" below).
* **Sound that nothing in the outdoor part of Arid Valley plays:** the Mega CD / MSU music paths of the driver, the "special
  sound" list ($D2-$DF) and the "SEGA" chant are not ported.  The song of the cave (`MusicAVZ11`) plays since stage 13 and Act 2's (`MusicAVZ2`) since stage 14; the underwater song
  is in the sound library and in the sound test, and the game will play it when a level with water is ported.
* Small things: Super Sonic, the water splash (the other half of `Obj08` - Arid Valley has no water), the invincibility stars,
  the original HUD art (the HUD is drawn with a built-in pixel font), diagonal springs (the level does not use any), the second
  player (Tails) - the objects' "Sidekick" passes are left out.
* **Shadow Sonic (object `$22`) was taken out in stage 8**, on purpose.  On the Mega Drive it printed a copy of Sonic's picture over a sand fall (or a
  waterfall) so that you could see which objects are behind it - a trick for a machine that cannot draw something see-through.  The PC port does not need
  it as an object (an FGF layer can be see-through, see below) - and **stage 9 does the white figure for every object**, in the renderer: see "The white shape".  Act 1 still places one at `$02B0,$01C8`; the object manager marks that entry as loaded and makes nothing, so
  every object after it in the level sits one slot lower than in the ROM (the order the placed objects run in is the same; an object made while the game runs - an explosion,
  a bullet - takes the lowest free slot as before, and that can now be the one Shadow Sonic held).  `game/objects/shadowsonic.py` is only a stub
  (`removed = True`) so that an older `game/objects/__init__.py` that still imports it keeps working (that old file does not know `removed`, so it makes the object after all:
  it takes a slot again but draws nothing); the debug placement tool does not offer it.
* Three places where the port is *not* exactly the asm, on purpose or because it can not be: quicksand versions $00 / $40 / $80
  (not placed in Arid Valley) are inert; a few things the asm does by writing outside an object's memory (a swinging
  platform with 0 or more than 9 chain pieces, the Angry Miner garbling VRAM) are not reproduced; and the skid / running puffs ask
  for their picture from the dust's tile slot, which the spin dash cloud overwrites - on the console a puff that is still on screen
  when a spin dash starts turns into a bit of cloud for a moment, here it does not (the art is baked into every picture).

## The sound (stage 4)

The hack's sound driver (`SoundDriver/s1.sounddriver.asm`, "Modified SMPS 68k Type 1b") is ported line by line, together with the
chips it writes to.  **Nothing is converted:** `tools/export_audio.py` copied the exact bytes of every song (30), sound effect
(53: 50 have a sound id, the other three - the Miner's, the Flying Worm's and the Horizontal Vine's - are pointed into a slot by those
objects while they run) and drum sample of your project into `assets/audio/` (0.8 MB), and `audio/smps.py` walks through them the way the 68000
did - notes, lengths, the coordination flags `$E0-$F9`, voices, tempo dividers, loops and calls.  The routines have the asm's names
and order, so you can read the Python next to the `.asm`.

How a sound gets from the game to your speakers:

```
game code: world.play_sfx("jump")
  -> game/sound.py     one list of one-byte commands per frame ("play $A0", "clear the pitch")   (the game never waits for sound)
  -> main.py           hands the list to the audio player once per frame
  -> audio process     audio/smps.py = the driver, one step per 1/60 s -> writes to the chips:
                       audio/ym2612.py (6 FM channels + drums) and audio/psg.py (3 square waves + noise), made with numpy
  -> audio/mixer.py    stereo, 44100 Hz  ->  pygame.mixer, a gapless stream of 1/30 s pieces
```

It runs in a **second process** on purpose: Python threads share one lock, so one slow game frame (a big level load, the debug
mode's snapshots) could make a thread stutter; a process cannot be held up by the game.  Making the sound costs about 1.5 ms of
CPU per 1/60 s (budget: 16.7 ms), on its own core.  In my simulation of the speakers a command is heard about 70 ms after the
game sent it (pieces of 1/30 s are queued two deep); a real sound card adds its own buffer on top (`AUDIO_BUFFER`, 11 ms by
default).  `AUDIO_CHUNK_FRAMES = 1` in `config.py` shortens the delay on a fast computer.

| File | What it does | asm equivalent |
|---|---|---|
| `audio/smps.py` | **the driver.**  The three sound queues with the priorities (one new sound a frame, a second one is put back for the next frame, like `CycleSoundQueue`), music on 6 FM + 3 PSG channels and the drums, sound effects that borrow the music's FM3-5 / PSG channels and give them back, the ring sound that alternates between the speakers, the spin dash's rising pitch (and the jump that resets it), pause, fade out, the 1-up jingle that hands back to the song, stop all sound, the sound slots that objects re-point | `s1.sounddriver.asm` |
| `audio/ym2612.py`, `audio/psg.py` | the chips: FM (hardware-style phase and envelope maths, the DAC) and the square waves / noise | the YM2612, the SN76489 |
| `audio/mixer.py` | the drum player, mixing, conversion to 44100 Hz | `MegaPCM.asm` + the console's analog mixer |
| `audio/player.py` | the audio process, the speakers (`pygame.mixer`), the loop that keeps them fed, what to do when something goes wrong | - |
| `audio/ids.py` | **every sound the game plays:** its name, sound id and queue, with the asm line it comes from.  Start here | `PlaySfx`, `PlaySfxSpecial` ... |
| `game/sound.py` | the commands the game gives the driver, and what the asm does around them (level start, power-up songs) | `move.b #id,v_soundqueue0` |
| `tools/export_audio.py`, `tools/render_song.py` | asm project -> `assets/audio/`;  any song or sound effect -> a `.wav` file | - |

**What the game plays, and where your ROM is not what you might expect** (each one is in `audio/ids.py` with the asm line):

* **Level start:** `clr.l DefaultSoundPitch`, slot `$81` gets the level's song, `PlaySound $81`.  When Sonic dies the level reloads
  with the fade command `$E0` and the song starts again a moment later.  The ROM has no fixed time for that (it depends on the
  loading); I use 60 frames (`LEVEL_RESTART_MUSIC_DELAY` in `game/sound.py`) - **that number is a guess.**
* **Invincibility and the speed shoes** play their own songs (`Music87`, `MusicAVZSpeed`).  When the time runs out the level
  song returns - not during a boss fight, not while drowning, and not when the other power-up is still running (the asm's rules).
* **Silent on purpose, because they are silent in your ROM:** the Super Ring and the 1-up monitor (they call `PlayMusic`, which is
  a bare `rts` in this hack), the speed shoes' tempo change (`Change_Music_Tempo`: `rts`), and every shield sound (the calls are
  commented out in `ObjSonic.asm`).  The 100th ring plays the extra-life *sound effect* ($C5), not the jingle.
* **There is no separate "hurt" sound in the hack:** being hit plays `sfx_Death` ($A3), plus the ring-loss sound if you had
  rings; an object in the spike range plays `sfx_HitSpikes` ($A6) instead.  The Robotnik monitor writes the spikes sound and then
  the hurt sound into the *same* one-byte queue, so the spikes sound is never heard.
* **START pauses the music too** (`f_pausemusic`).  The Sonic 4 boss event points slot `$85` at the Sonic 1 boss song and plays it.
  Game over plays `bgm_GameOver` ($8F).

### Music straight from your asm (stage 13)

Until stage 12 the game played the **saved copy** in `assets/audio/` (the bytes `tools/export_audio.py` had read out of your project once).  Now it reads the asm itself:

```
SoundDriver/s1.sounddriver.asm      the tables: MusicIndex / SoundIndex / SpecSoundIndex (which sound id is which label), the `include "..."` line of every
                                    song and effect, the `Music81_Name: dc.b "Underground Zone",-1` name lines, the drum table of MegaPCM.asm
SoundDriver/Music/*.asm, sfx/*.asm  the songs and effects, written with the smps2asm macros and `dc.b` lines
  -> audio/asmsource.py             read_project(folder): finds the files the way the asm project writes the paths (backslashes, any letter case, Windows line endings,
                                    a UTF-8 byte order mark an editor may have put in front)
  -> audio/smps_asm.py              assemble(text): the macros of _smps2asm_inc.asm, for the Sonic 1 driver this hack uses (pointers relative to the start of the song,
                                    jumps relative to themselves, big-endian words); songs written for the Sonic 3 driver (`smpsHeaderStartSong 3`) are converted the way the macros do
  -> audio/data.py                  open_library("asm", exported="assets/audio", asm="SoundDriver"): the same SoundLibrary the driver always used - bytes, titles, slots, drums
```

* **`AUDIO_SOURCE`** in `config.py`: `"asm"` (the default) or `"exported"`.  **`AUDIO_ASM_FOLDER`**: the folder with `s1.sounddriver.asm` - or the folder of the asm project that has a `SoundDriver` folder in it - under any name.  Reading and assembling all 30 songs, 53 effects and 13 drums takes about 0.8 seconds; the F8 sound test's list is read without assembling (10 ms).
* **When something is wrong** the game does not stop: a song that does not assemble is named with its file and line (`Mus - AVZ1.asm:41: unknown macro 'smpsNoSuchMacro'`), **that one song** is taken from the saved copy, and the player says so once on the screen and in the console.  A missing song file, the SEGA chant, the drum table, or a folder with no `s1.sounddriver.asm` are handled the same way, each with its own sentence.  With `"exported"` the asm folder is never looked at.
* **The saved copy is a back-up**, no longer the source: `python tools/export_audio.py` writes it from the asm files (a test runs the exporter on the shipped asm and compares every file with `assets/audio/`, so the copy is up to date in this zip).  Run it again after you change a song if you want the back-up to follow.
* **A song with no `_Name` line** is listed by its label (`MusicAVZ2`); the credits song borrows the name of `Music91`.
* **Not done:** the macros nobody in your project uses are not all known to the little assembler - an unknown one is an error with its file and line (that is the "named song" case above), not a guess.  And, again: **I cannot hear it.**

**Settings and tools**

* `config.py`: `AUDIO_ENABLED`, `AUDIO_VOLUME` (0.8), `AUDIO_FM_GAIN` / `AUDIO_PSG_GAIN` (how loud the FM and the square-wave
  channels are, relative to each other - **my best estimate, I could not listen**: if the buzzy instruments or the hi-hats are
  too loud or too quiet, this is the knob), `AUDIO_DAC_BITS` (9 = the console's slightly grainy drums, 14 = clean),
  `AUDIO_CHUNK_FRAMES`, `AUDIO_BUFFER`, `AUDIO_MODE`, `PAUSE_WITH_START`.
* **F8 in the debug mode** is a sound test (see above): every song by name, including the AVZ songs that have no sound id.
* `python tools/render_song.py MusicAVZ -s 30` writes 30 seconds of a song to `MusicAVZ.wav`; `--sfx 2:0xA0` adds the jump sound
  at 2 s; `--list` shows every song, id and effect.  `python main.py --record-sound game.wav` plays the game silently and writes
  what it *would* play when you quit.  If the WAV sounds right and the game does not, the problem is between the mixer and your
  sound card, not in the music code.
* If you hear clicks or drop-outs: try `AUDIO_CHUNK_FRAMES = 3`, then `AUDIO_BUFFER = 1024`, then `AUDIO_MODE = "thread"`.  The
  debug panel's sound test shows the underrun counter.

## The MP3 channels and the underwater flag (stage 6)

The hack's own sound driver is untouched.  Next to it the audio process has a second, small mixer - `audio/mp3_channels.py` - with
**4 sound-effect channels** and **3 music channels** that play sound files, and the **underwater flag**
(`audio/underwater.py`).  Everything is added up in the one audio process, in numpy, and then goes to the speakers through the
same stream as before.  (I did not use pygame's own channels on purpose: they cannot start a file in the middle, they drift
apart from each other, and they cannot be filtered.  Here every voice reads the same sample counter, so the layers stay together
to the sample.)

```
game code: world.sound.play_mp3_music(2, "bass")        (game/sound.py: one command per call, nothing waits)
  -> main.py -> audio process -> AudioEngine.step():
       the SMPS driver + the chips      (audio/smps.py ... exactly as before)
     + audio/mp3_channels.py            4 effect voices + 3 music voices on ONE clock
     -> audio/underwater.py             the low-pass filter, only while the flag is on (it works on the SUM: everything is muffled)
     -> master volume -> speakers
```

**The shared clock** - this is the part you asked for:

| What happens | What you hear |
|---|---|
| channel 1 plays a song and is at second 10; you start a file on channel 2 or 3 | the new file starts at **its own second 10**, exactly in step with channel 1 (it fades in over 1/60 s, so there is no click) |
| the song on channel 1 reaches its end and repeats | channels 2 and 3 **repeat in the same instant**, each from the start of its file |
| a file is shorter than the round | it is silent for the rest of the round; a longer file is cut off at the loop point - so cut the layers of a song to the same length |
| channel 2 plays and you start channel 1 (or channel 1 stops again) | the lowest-numbered channel that plays decides how long a round is; the clock itself is not moved - only a clock that is past the end of a new, shorter round goes back to 0 |
| every music channel is stopped | the clock goes back to 0, the next song starts at its beginning |
| you start the file that already plays on that channel | nothing restarts, only the volume changes (a 1/60 s ramp) |
| you start another file on a channel that is playing | the old one fades out over 1/60 s while the new one is already at the clock position |
| the game is paused (Enter) | the MP3 channels freeze with the driver |

The three channels are independent of the driver's own commands (`stop all sound`, the fade-out ...); `("music_stop", None)` /
`stop_mp3_music()` stops the MP3 music.  The game's volume setting (`AUDIO_VOLUME`) scales them too.

**The effects:** `play_mp3_sfx("coin")` takes the first free of the 4 channels; if all four are busy it takes the one that started
longest ago.  `channel=1..4` picks one (what it was playing is cut off with a 1/60 s fade), `volume=` is a number (0 = silent, 1.0 = the
file as it is, up to 4 - a number outside that is clamped, and above 1 can clip), `loop=True` repeats until you stop it.

**Calling it from the game** (an object reaches the sound through `self.world.sound`; every call only writes a command, so it never
slows a frame down):

```python
sound = self.world.sound
sound.play_mp3_sfx("coin")                          # the first free effect channel
sound.play_mp3_sfx("laser", channel=2, volume=0.5)  # exactly channel 2, half as loud
sound.play_mp3_sfx("alarm", loop=True)              # until stop_mp3_sfx()
sound.stop_mp3_sfx(2)                               # channel 2   (no number: all four)
sound.play_mp3_music(1, "demo_drums")               # music channel 1
sound.play_mp3_music(2, "demo_bass", 0.8)           # channel 2, 80 %: joins at the clock
sound.set_mp3_music_volume(3, 0.0)                  # channel 3 silent - it keeps its place in the song
sound.stop_mp3_music(1)                             # channel 1   (no number: all three)
sound.preload_mp3_sfx("laser")                      # read the file now, so its first play has no delay
sound.underwater = True                             # THE FLAG - and False to switch it off
```

A wrong channel number, name or volume is an error **in the game, at the line that made it** (`ValueError` / `TypeError`) - not a
silent nothing.  A *file* that is missing or cannot be read is only a message (`Sound: cannot find the music file ...` on the
console, in red in the F8 panel); the game goes on.

**Files:** `assets_custom/mp3/{music,sfx}/` (yours; read `assets_custom/mp3/README.txt`) and `assets/mp3/{music,sfx}/` (the game's:
the demo files).  A name is the file's name without the folder and usually without the extension (`"boss/phase1"` is
`music/boss/phase1.mp3`); `.mp3` `.ogg` `.wav` `.flac`, any length, rate or channel count.  A file is read **once**, when it is first
asked for (in a background thread: the game and the other channels do not wait for it), converted to 44100 Hz stereo and kept in
memory (`AUDIO_MP3_CACHE_MB`, 400 MB by default; a 3-minute song is about 30 MB).  A music file that is still loading starts at the
clock position of the moment it is ready.  `preload_mp3_...` reads a file early; a file you change on disk is read again.
How a file is read: a `.wav` by Python itself; anything else by pygame (`pygame.mixer.Sound`, which uses SDL_mixer), and when
that cannot, by `ffmpeg` if it is installed.  **`python tools/check_audio_file.py yourfile.mp3 [--play]`** tries each of those
separately and tells you which one works, how long the file is, how loud, and its main pitch.

**The underwater flag:** `world.sound.underwater = True` and everything you hear - the driver's music and effects *and* the MP3
channels - goes through a low-pass filter (4th order, 800 Hz: -3 dB at 800 Hz, -24 dB at 1.6 kHz, -49 dB at 3.2 kHz, so the bass
and the low voices stay and the hi-hats, the brightness and the high notes drown), fading in or out over 0.2 s.  The switches are in `config.py`:
`AUDIO_UNDERWATER_CUTOFF` (lower = more muffled) and `AUDIO_UNDERWATER_FADE`.  With the flag off the filter costs nothing and the driver's
sound is returned untouched.  Three things I made it do on purpose: a **level start puts the flag back to dry** (dying under water
must not leave the next life muffled - set it again if a level starts under water), the debug mode's **rewind** sets the flag to
the one of the world you are back in, and a sound engine that crashed and was rebuilt gets the flag again.  **Nothing in the game sets
the flag yet**: the first outdoor segment has no water.  When the water is ported, one line does it:
`world.sound.underwater = bool(world.sonic.status & 0x40)` each frame (bit 6 is the asm's "underwater" status bit; the flag only
writes a command when the value *changes*).

**Try it** (no code): `python main.py`, F1, F8, Right three times.  `assets/mp3/music/` holds one little song cut into three layers -
`demo_drums`, `demo_bass`, `demo_lead`, each exactly 8.000 s (4 bars at 120 BPM) - and `assets/mp3/sfx/` four effects (`demo_coin`,
`demo_hit`, `demo_laser`, `demo_siren`).  Play `demo_drums` with Enter, wait a few seconds, then put the cursor on `demo_bass` and
press 2, on `demo_lead` and press 3: both come in on the beat, not from their beginning.  Press U: all of it gets muffled.
(The level's own song keeps playing under the panel: press Space once first to hear only the MP3 channels.)  Play an
effect with Enter several times quickly: they pile up on the four channels.  `python tools/make_demo_audio.py` (re)makes these seven
files (`--wav` writes WAV files instead of MP3 - no ffmpeg needed); it is a short, readable script of sine waves and noise.

| File | What it does |
|---|---|
| `audio/mp3_channels.py` | **the channels**: 4 effect voices, 3 music voices and their clock, loading and pending starts, the commands (`sfx`, `sfx_stop`, `music`, `music_stop`, `music_volume`, `preload`, `underwater`), the stats the F8 panel shows |
| `audio/clips.py` | reading files (WAV / pygame / ffmpeg), converting to 44100 Hz stereo, the memory of decoded files, the loader thread, where the folders are |
| `audio/underwater.py` | the low-pass filter and its fade (a 4th-order Butterworth as a short convolution - no scipy needed) |
| `game/sound.py` | `play_mp3_sfx`, `play_mp3_music`, `stop_...`, `set_mp3_music_volume`, `preload_...`, `underwater` |
| `tools/check_audio_file.py`, `tools/make_demo_audio.py` | "why does my file not play?" and the demo sounds |
| `tests/mp3_checks.py` | the checks below |

## The sprite system (the "no $FF limit" part)

The old system: frame numbers (`$00-$FF`) that index mapping tables which must stay in the same order as the art,
art that is loaded into VRAM by DPLCs, animation scripts of bytes.  The new one:

* **A sheet is a PNG + a JSON file** (`assets/objects/spring.png` + `spring.json`).  Every frame is a rectangle of
  the PNG with the position of the object origin inside it.  Frames have **names**: `up_0`, `walk45_3`, `miner_27`.
  A sheet can hold thousands of frames.
* **Animations are JSON** (`assets/objects/miner_anims.json`): a name, a list of frame names, how many ticks each
  frame stays, and optionally `loop` / `then`.  Adding an animation = adding four lines of JSON; no code changes.
* `engine/sprites.py` draws frames (`sheet.draw(surface, "up_0", x, y, flip_x)`) and plays animations (`Animator`,
  and `ObjAnimator` for objects).  The timing copies the asm (a delay of N shows the picture for N+1 ticks).
* Sheets whose colours change when the Sonic 4 boss turns the world to night have a second PNG next to them
  (`name.night.png`, same layout) - the sprites have their colours baked in, so the tiles are not the only thing to recolour.
  **Stage 13: 17 sheets have a third one for the cave** (`name.cave.png`, the same layout, `"cave_image"` in the json; made by `tools/export_objects.py` with the
  cave's palette, `PaletteNight.bin`).  A sheet without one is drawn in its day colours in the cave.  A sheet of YOURS that names a cave picture
  has to have the file (like the night picture), or the game says so and uses its own sheet.
* If a sheet is missing the game does not crash: you get a magenta box, so an object can be written before its art.
* **Your own art**: a sheet (or an animation file) in `assets_custom/` is used instead of the one with the same name in `assets/`.  A broken
  file of yours never stops the game: it prints `WARNING: ...` with the reason and uses its own.  `python tools/sprite_importer.py` makes these
  files for you - see "Using your own sprites".
* **Re-exporting from your asm project**: `python tools/export_objects.py <your Conquest folder> [sheet ...]`.
  A new object's art is one new `Sheet(...)` entry in `tools/export_objects.py` (art file, mapping file, DPLC file
  and style, palette lines) - the exporter understands Nemesis / KosinskiM / raw art, S2 and S3K-style mappings,
  and both DPLC formats.  `tools/export_sonic.py` does the same for Sonic.  The game itself never reads the asm.

## Using your own sprites (the sprite importer)

```
python tools/sprite_importer.py
```

It starts a small web server **on your own computer** (it answers only to this computer, and only to the page it opens) and opens the page in
your browser.  Nothing to install: it is plain Python on one side and plain HTML / JavaScript on the other, and it works without internet.
The Close button on the page (or Ctrl+C in the terminal) stops it; `--no-browser` only prints the address, `--port 8000` picks the port.

The page has four steps (the tabs at the top):

| Step | What you do there |
|---|---|
| **1 Pictures** | Open a sprite sheet - or several single pictures at once (PNG, GIF, JPG; dropping files on the page works too).  *Background*: if the picture has one solid colour as its background (magenta, say), tick "Make one colour see-through" and pick the colour with the eyedropper; "Only the outside" keeps that colour where it is *inside* a sprite (a hole, an eye).  *Cut into pieces*: **Find sprites** (separate shapes on a see-through background; "Join parts up to" keeps a spark or a gun with its sprite, "Ignore specks" drops dust), **Grid** (equal cells: size, start, gaps, columns / rows) or **Whole picture**.  Click a piece to skip it.  *Pieces*: "Resize to ..%" (the game's picture is 400 x 224 pixels, so big art has to shrink: *sharp* for pixel art, *smooth* for drawings), "Trim empty edges", and how the frames are named. |
| **2 Frames** | Every piece is a frame with a name.  Click in the picture to put the **origin** (the point that sits on the object's x / y) on the nearest pixel corner, or use the nine buttons (centre, feet ...), the numbers or the arrows - for several frames at once with Shift / Ctrl-click.  "Show the game's picture (ghost)" and "Show the previous frame" line your drawing up by origin. |
| **3 Animations** | A list of frames, each shown for N ticks (1 tick = 1/60 s, like the game); `x3` repeats a frame; "when it ends": start again / stay on the last frame / continue with another animation.  The preview is a copy of the game's own animator, run at the game's speed (with a slow motion switch). |
| **4 Save** | What will be written, a list of mistakes if there are any (the Save button stays grey and says why), the night picture choice (and, for the 17 sheets that have a cave picture, a note about it), and the files of yours that already exist (continue editing / delete). |

**Two ways to use it**

*Re-draw a sheet the game already has.*  "Start from" -> "Re-draw one of the game's own sheets" -> for example `objects/miner`.  The game's frames
appear with a lock: their **names cannot change** (the object's code looks them up by name), but their picture and origin can.  Select a frame and
click one of your pieces to put it there (the next frame is selected for you), or press **Fill in order** (piece 1 into the selected frame, piece 2
into the next one ...), or **Match by file name** (`miner_3.png` goes into `miner_3`).  The old origin is kept in proportion (feet stay feet);
fine-tune it with the ghost switched on.  Everything you do not touch is written back exactly as it was - pixel for pixel, with its night picture
(I checked that for all 26 sheets).  Your files go to `assets_custom/objects/miner.png` + `.json`; the game uses them instead of its own and says
`Using your own art from assets_custom/: objects/miner` when it starts.  "Go back to the game's own" on the Save tab deletes them again.

*A new sheet for a new object.*  Leave "Start from" on "A new, empty sheet", type a name, cut and add the pieces, make the animations, save.  The Save
tab then shows the lines the object needs - this is all the code there is:

```python
self.sheet = world.assets.sheet("objects/mything")
self.anim = ObjAnimator(world.assets.animations("objects/mything_anims"), "walk")
# every tick: self.anim.step()   then   self.frame = self.anim.frame
```

**Good to know**

* **Palette variants.**  Four sheets (`spring`, `spring_h`, `springvine`, `tonbo`) hold some frames twice: `up_0` and `up_0@1` (the same frame
  drawn with palette line 1 - the weaker spring has other colours).  When you re-draw `up_0` the page tells you that `up_0@1` still has the game's
  picture; "Use this picture for it too" copies yours into it.  "Fill in order" skips the `@` frames, so a row of pictures lands on `up_0 up_1 up_2 ...`.
* **Shared animation files.**  `spring_anims.json` also plays `spring_h`'s frames: the page keeps those steps (you can retime or reorder them, not draw
  them).  `shield_anims.json` (four shield sheets share it) and Sonic's `sonic/anims.json` do not belong to one sheet, so the importer does not edit
  them - their frames you can still re-draw - and a new sheet cannot take the name `shield`.  An animation file the importer makes is called
  `<sheet>_anims.json`; the game only uses it if the object asks for that name (the Save tab shows the line).
* **Night.**  While the Sonic 4 boss event has turned the world dark the game draws a sheet's `.night.png`.  Frames you did not touch keep the game's own
  night pictures; for the frames you bring in you choose *the same as in daylight* or *darker, at N %* (every colour times N / 100).  A hand-drawn
  second picture per frame is **not** built.
* **The cave (stage 13).**  The cave of Arid Valley act 1 draws 17 of the game's sheets in their own colours from `<name>.cave.png`.  The importer keeps the cave
  picture of every frame you did not touch (pixel for pixel - a test opens and saves all 28 of the game's sheets and compares them), writes `<name>.cave.png` and
  `"cave_image"` when any frame has one, and removes a stale `.cave.png` when none has.  **A frame you bring in has no cave picture: it is drawn in its own colours in
  the cave** (there is no "darker" option for it; the colours of the cave are a palette swap that only the game's own pictures have).  *Put the game's picture back*
  gives the frame its night and cave pictures back.  (The full test run caught this before the zip was made: a first version of the importer wrote your re-drawn
  sheets with a `cave_image` entry copied from the game's sheet but no `.cave.png`, and the game would have refused every re-drawn sheet of those 17 - 3 checks of the
  importer's browser suite went red.  Fixed, and checked by new tests.)
* **Hitboxes are not in the sheets.**  They are numbers in the object's code (`self.collision_flags`, the width a solid object uses ...): a bigger
  picture does not give a bigger hitbox.
* **Size.**  The screen is 400 x 224 pixels (`SCREEN_W`, `SCREEN_H` in `config.py`); a 1000-pixel render does not fit - use "Resize to".  The game draws a
  picture as it is: no palette, no 16 colours; partly see-through pixels are kept (see "What these checks can not tell you").
* **Only object and Sonic sheets.**  Level tiles, the animated sand, the background and the sound do not go through this: the level art still comes
  from the level data in `data/` (tiles, blocks, chunks), exactly as before.  A 3D model is not drawn live - render the frames you want and import those as pictures.
* An animated GIF gives you its first picture only (cut the frames out first); a JPG has noisy edges, a PNG is better.
* **Safety.**  The importer writes only inside `assets_custom/`, only files with the sheet's own names (`<name>.png`, `.json`, `.night.png`, `.cave.png`,
  `_anims.json`), and checks everything the game's loader checks *before* writing, so a bad sheet is refused instead of crashing the game in the middle
  of a level.  The pictures are written first and the `.json` last, each through a temporary file, so an interrupted save cannot leave a half sheet.

## No more Mega Drive limits (stage 8)

The console stores a level in words and bytes of a fixed size, so it has fixed limits.  The PC game does not need them, so they are gone - for every
part of the level data, not only the ones you listed:

| | Mega Drive / SonLVL | the PC game and the level editor |
|---|---|---|
| tiles | 2047 (an 11 bit tile number) | any number |
| blocks | 1024 (10 bit) | any number |
| chunks | 2000 (`chunkmax` of SonLVL) | any number |
| palette | 4 lines of 16 colours, 8 shades per channel | any number of lines of 16 colours, any colour (8 bits per channel) |
| palette line of a tile | 0 - 3 | any line |
| collision shapes | 256 | any number (the three collision files grow together) |
| layout | 32 rows per layer, the file under 64 KB, chunk numbers up to 65535 | foreground up to 256 x 256 chunks, the other layers up to 1024 x 1024, any chunk number |
| layers | foreground and background | foreground, background, **FGF** and **BGB** |
| rings | what fits the ROM's table | any number, at positions 0 - 32767 |

"Any number" means: up to a **sanity cap** of 1,048,576 tiles / blocks / chunks / shapes / rings or 4096 palette lines, so that a typing mistake cannot ask the
editor for a billion of them.  Two limits are real: **positions are 16 bit** in the game's physics (so the foreground is at most 256 chunks = 32768 pixels
each way, and rings are at 0 - 32767), and an object's y position keeps its 12 bits.

**The physics and the objects are not changed.**  A number that fits the old format *is* the old number - the new bits sit above the old ones - so the
collision code, which looks at the solid and flip bits, never notices.  I checked it: Sonic was played for 15,000 frames in 10 places of the stage 7 game and of
this one (`tests/physics_trace.py`), and position, speed, angle, status, animation, camera, rings and score are the same on every one of the 15,000 frames.  The one thing
that differs is the object you asked me to remove: Shadow Sonic was alive in 6,195 of those frames in stage 7, so the number of live objects and 107 of the 500 compared pictures
differ - every one of those pictures is at a frame where stage 7 had a Shadow Sonic (details under "How I know it works").  I also made a copy of Arid Valley that I **renumbered** to be beyond every limit (3721 tiles, 2886 blocks, 4314 chunks, 304 palette lines,
956 collision shapes, a foreground 64 rows high): all its pictures come out pixel for pixel the same as the original's, and Sonic plays it exactly like the
original.

**`.wide` files.**  A level file that fits the console's format is written as the ordinary file with the ordinary name (`avz/Tiles.bin`), byte for byte
like before, so SonLVL and your ROM project can read it.  A file that does not fit is written as `avz/Tiles.bin.wide`: a small container (the letters
`WIDE`, a version, what it holds, then the data compressed with zlib - `engine/wide.py` explains the words).  Only the PC game and the level editor read
`.wide` files.  The Save window says which of your files became `.wide` and **why** ("2400 tiles (an ordinary Tiles.bin holds 2047)", "colours the Mega
Drive cannot show", "the level has an FGF or BGB layer ..."), so you can keep a level inside the console's numbers when it has to keep working in SonLVL.
When a file fits again, saving writes the ordinary file and puts the `.wide` one aside as `.previous` (an old copy cannot come back to life); "Go back to
the originals" deletes both.  For every level file the game takes the first it finds of: `data_custom/<name>.wide`, `data_custom/<name>`,
`data/<name>.wide`, `data/<name>`; and the rule "the files have to fit together, or ALL of them are ignored" still holds.

## FGF and BGB: two more layers (stage 8)

A level has the **foreground** (FG: what Sonic walks on) and the **background** (BG).  Stage 8 adds two more layers of chunks:

* **FGF** ("foreground front") is drawn **in front of** the foreground: fog, rain, a grating, leaves that pass in front of Sonic ...
* **BGB** ("background back") is drawn **behind** the background and shows through its see-through pixels (colour 0 of a tile): a far sky or a second parallax
  plane behind a background that has holes.  **Arid Valley's own background has no see-through pixel where you can see it, so a BGB is hidden behind it
  until you make holes in the background** - paint a chunk of the background with tiles whose colour 0 shows.

Both are made of chunks like the others (blocks, flips, palette lines and the **priority** bit work as in the foreground) and are pictures only: **no
collision**.  Each has settings **per level**:

| setting | what it does | FGF | BGB |
|---|---|---|---|
| `enabled` | the game draws the layer (False: as if the level had none; the picture stays in the file) | False | False |
| `scroll_x`, `scroll_y` | how far it moves when the camera moves: 1 = like the foreground, 0.5 = half as fast, 0 = stuck to the screen, 2 = faster, negative = the other way | 1.0 | 0.5 |
| `auto_x`, `auto_y` | pixels it drifts by itself **every frame** (0.5 = one pixel every two frames): clouds, fog, rain | 0 | 0 |
| `repeat_x`, `repeat_y` | a small layer is repeated sideways / up and down to cover the whole level | False | False |
| `opacity` | 0 (invisible) - 255 (solid) | 255 | 255 |
| `over_objects` | FGF only: True = over Sonic, the objects and the rings; False = over the foreground but **behind** the objects | True | - |

**Where to set them** (later ones win): the defaults above, then `levels.py` - `layers=dict(fgf=dict(enabled=True, scroll_x=1.2), bgb=dict(enabled=True))`
in the level's entry - then `data_custom/layers.json` - `{"avz1": {"fgf": {"enabled": true, "opacity": 100}}}`, one entry per level name of `levels.py`;
the level editor writes this one (and a layer you **add** in the editor is switched on at once).  A value that is wrong (a typo in a key, a speed of 1000,
an opacity of 300) is reported when the game starts (`Level.problems`) and ignored on its own: it never stops the level and never costs you the other
settings.  Speeds are kept between -64 and 64.  A level without a picture for a layer, or with the layer switched off, is drawn exactly as before.

**The draw order**, back to front: BGB - BG - FG (low priority tiles) - [FGF when `over_objects` is False] - objects and rings - FG (high priority tiles) -
high priority objects - [FGF when `over_objects` is True, the default] - the HUD.  Debug keys **6** hides the BGB, **7** the FGF (like 1 - 5 hide the other parts).
Because a layer is a layout with the same chunks, the chunks you use in an FGF are chunks of the level: a "see-through grating" is a chunk whose blocks have
mostly colour 0.

### Scroll bands (stage 9)

FGF and BGB can be cut into **bands**: horizontal strips, counted from the top line of the layer's own picture, that each move sideways at a speed of their own - the way the
background's strips do.  In `levels.py`:

```python
layers=dict(bgb=dict(enabled=True, scroll_x=0.5,
                     bands=[dict(height=64, scroll_x=0.25),                  # the top 64 lines: far away, a quarter of the camera's speed
                            dict(height=32, scroll_x=0.5, auto_x=0.25),      # the next 32: half the speed, and drifting by itself
                            dict(height=64, scroll_x=0, auto_x=0)]))         # the next 64: standing still on the screen
```

* The bands go one under the other in the order of the list.  **Below the last band the layer goes on with the layer's own `scroll_x` / `auto_x`**, so a list with only the strips you care about is enough.
* A band that leaves out `scroll_x` or `auto_x` uses the layer's own; `scroll_x = 0` and `auto_x = 0` make a strip stand still; a negative `scroll_x` moves it the other way.
  `scroll_y` and `auto_y` belong to the whole layer (the strips move up and down together).
* Limits: up to 256 bands, a band is at most 131,072 lines tall, speeds between -64 and 64 (as for the layer).  A band list with anything wrong in it (a band without a height, a speed that is not a
  number ...) is reported when the game starts and **the whole list is ignored** - never half of it.  `bands=[]` (or no `bands`) is the layer as it was in stage 8, picture for picture.
* **In the editor**: Layout screen, pick FGF or BGB, "Scroll bands" in the settings panel on the right: "Add a band" (32 lines, then type its height and speeds), arrows to move a band, a cross to remove it,
  "Remove all bands".  An empty Scroll X / Drift X box means "the layer's own" (the box shows that number in grey).  The panel says which lines each band covers and what happens below the last one; it does
  **not** draw the strips on the map - the game does that.  Every change is one undo step and ends up in `data_custom/layers.json` like the other settings.

### The white shape: what is behind a layer (stage 9)

On the Mega Drive the Shadow Sonic object printed a white copy of Sonic over a sand fall, so that you could see what was behind it - a machine that cannot draw something see-through has to do it by hand.  You asked
for that effect for **every** object (and ring), so the renderer does it now:

* An object or a ring that is drawn **behind** a layer shows up on that layer as a **white shape**, but only where the layer has a pixel.  Two layers can do it: **the foreground** (what is behind its *high priority*
  tiles - a sand fall, the front of a tunnel - that is, every object and ring drawn before those tiles) and **FGF** (everything behind it; with `over_objects = True`, the default, that is every object).
  Objects that are in front of the foreground's high-priority tiles (Sonic while he is dying, say) are only covered by FGF.
* **It is on by default for both.**  The settings are `silhouette` (True / False) and `silhouette_opacity` (0 - 255, 255 = pure white), per layer: `layers=dict(fg=dict(silhouette=False), fgf=dict(silhouette_opacity=128))`
  in `levels.py`, `"fg": {"silhouette": false}` in `data_custom/layers.json`, or on the editor's Layout screen ("Objects behind this layer" in the settings panel; the Foreground button has only these two settings).
  Where a layer is itself see-through (an FGF with an `opacity` below 255) the two numbers **multiply**: 128 and 128 make a shape that is about a quarter solid - a figure printed on a thin fog is thin.
  *(This is how I read "when any layer is drawn on it"; if you would rather have the shape as solid as the settings say whatever the layer's own opacity, it is one line in `Renderer._silhouette`.)*
* **One object can opt out**: `silhouette = False` as a class variable of the object (see `game/objbase.py`) and the objects of that class are simply hidden behind the layer.
* Debug key **8** hides the white shapes (1 - 7 hide the other parts).  Nothing is drawn, and nothing costs anything, when the layer has the trick switched off, when no object is behind the layer on this screen, or when
  the layer has no pixel on this screen.
* The shape is the object's own picture turned white (flips, rotation and all), so it needs no extra art.

## The object file (the layout of your object editor, since stage 10)

`Objects.bin` has the layout your object editor (`ObjEditorFinal.py`) reads and writes - and **no other**.  The game's reader and writer (`read_objects` / `write_objects` in `engine/level.py`) are the loops of the editor's `load_layout` and `save_file`.

| | `Objects.bin` |
|---|---|
| header | **none** - the first 8 bytes are the first object |
| one object | **8 bytes**: x word - y word - id word - subtype byte - subtype-2 byte (`>HHHBB`) |
| y word | bits 0-13 = y (at most $3FFF); **bit 15 = mirrored** left / right (the editor's "X Flip"); bit 14 is not used (your editor drops it, so a file that has it is refused) |
| id word | the number your editor shows as "Object ID" = **object number x 4** (the asm's `adda.w` into `Obj_Index`, a table of longs); at most $7FFC (object $1FFF) |
| subtype | the byte the objects read as `self.subtype` |
| subtype 2 | bits 0-6 = the second subtype; **bit 7 = flipped upside down** (the editor's "Y Flip"); the whole byte goes to the object as `subtype2` |
| order | **sorted by x** (the editor's Save button sorts, and so does `write_objects`) |
| end | **one more 8-byte entry whose x is $FFFF** (the editor writes `FF FF 00 00 00 00 00 00`); an empty list is just that entry |
| how many | no limit |

* **A file is accepted when its size is a multiple of 8** (`why_objects_unusable` in `engine/level.py`); a file that stops without the end entry is read too (like the editor does).  What stands after the end entry is not read.  Anything else is refused with a message that names the file and
  says what the game expected: an empty file, a size that is not a multiple of 8 (the 6-byte layout of stages 1 - 8 lands here), an id word that is not a multiple of 4 or is above $7FFC, a y word with bit 14 set - and a file with a **count word** in front (what stages 9 and 9b wrote), which also says
  `python tools/fix_objects.py FILE`.  The debug mode's Ctrl+S writes `Objects.edited.bin` (in the cave: `Objects1.1.edited.bin`, named after the level's own file so the two never overwrite each other) in this layout, into the folder of the level you are playing (`data/avz/` for Arid Valley, `data/sandbox/` for the sandbox) - open it in your editor.
* **The editor also writes `Objects_scripts.json`** next to a file (a note per object, by place in the sorted list).  The game does not read it.
* **`python tools/show_objects.py data/avz/Objects.bin`** shows what is inside a file: how many objects, one line per object (`--lines 10` = only the first ten); **`--raw`** adds the 8 bytes of every object exactly as they are in the file, so
  you can see the "number x 4" with your own eyes.  It only shows.
* **`python tools/fix_objects.py FILE [OUT]`** rescues a file of stage 9 / 9b (count word in front, 15-bit y): it takes the count word off and writes `FILE.fixed.bin`.  It refuses anything else, and never overwrites its input.
* **How the manager works** (`game/objmanager.py`, the asm's `SpriteLayoutprocess`; the room scheme is the one of stage 8, the distance and the file are new): the objects are sorted into rooms of 256 x 256 pixels (`x >> 8`, `y >> 8`) when the level starts; every frame it looks at the
  4 x 4 rooms around Sonic (one before, two after), and creates every object in them that is not loaded yet and is **less than $110 pixels** away in x (`cmpi.w #$110,d3`) - there is no test in y.  An object more than $128 away
  unloads itself and remembers where it was; a destroyed one never comes back.  I copied the asm's loop quirk too (a `dbf` that runs one entry too many, so the first entry of the next room is looked at as well) because it decides
  when a few objects appear.  The **$110** is the one difference to stage 8 (which used $128) that changes what happens.  I played the stage 8 game and this one for 15,000 frames in 10 places (`tests/physics_trace.py`):
  with the distance set back to $128 **every physics number and every live-object count is the same on every frame**, with the white shapes on or off; with $110 an object is created 24 pixels later, the
  number of live objects differs on hundreds of frames, and in 3 of the 10 runs (the ones that start at x $3100, $7500 and $16300) Sonic meets an object at another moment of its pattern, so one physics
  number differs from frame 1160 / 317 / 134 on (at frame 1160 of the x $3100 run he bounces off a badnik and scores 100 in stage 9 and not in stage 8); the scripted inputs do not react, so those runs then drift
  apart and the number of differing frames says nothing about the size of the cause.  I did not follow which objects they are.  Details under "How I know it works".
* The room table has the asm's 16 rows (4096 pixels); a **taller level** gets as many rows as it needs (the asm has no vertical distance test, so a row that wrapped round would create objects 4096 pixels away).  Columns
  wrap at 64 rooms like the asm's (`andi.b #$3F`); the test in x keeps that from creating an object that is far away.  Arid Valley is 78 rooms wide and has always run that way.

## Zones, acts and scroll codes (stages 10 and 11)

`levels.py` holds **the zone table**.  It is the Python version of what the asm keeps in tables with one row per zone and act (`StartLocations_S3K`, `LevelSizeArryForS3K`, `Offs_BackgroundInit`, `Offs_BackgroundEvent`, the music table ...) and of the sections of `S3KLVL.ini`:

```python
ZONES = [
    dict(key="avz",     name="Arid Valley Zone",        acts=[AVZ_ACT1]),                               # zone 0   ($00)
    dict(key="scroll",  name="Test Zone 1 - scroll codes", acts=[SCROLL_TEST_ACT1]),                    # zone 1   ($01)
    dict(key="acts",    name="Test Zone 2 - two acts",  acts=[ACTS_TEST_ACT1, ACTS_TEST_ACT2]),         # zone 2   ($02)
    dict(key="sandbox", name="Test Zone 3 - sandbox",   acts=[SANDBOX_ACT1]),                           # zone 3   ($03)
    flat_zone("alpha", "Test Zone Alpha"),                                                              # zone 4   ($04)
    ...                                                                                                 # bravo ... sierra: zones 5 - 22
    flat_zone("tango", "Test Zone Tango"),                                                              # zone 23  ($17)
]
```

The **place in the list is the zone number** (the asm's `Current_Zone`; **Arid Valley is 0**), the place in `acts` is the act (1, 2 ...).  Each act is a dict like a section of `S3KLVL.ini`.  At the bottom of the file `LEVELS = zones.build_levels(ZONES)` makes the flat dictionary the rest of the
game reads, with one entry per act called **zone key + act number**: `avz1`, `scroll1`, `acts1`, `acts2`, `sandbox1`, `alpha1` ... `tango1` (25 levels).  Every entry also gets `zone`, `act`, `zone_key`, `zone_name` (and the name "<zone name> Act <n>" when the act has none); a level knows its place (`world.zone`, `world.act`).

| you type | it plays |
|---|---|
| `python main.py` | act 1 of zone 0 (`DEFAULT_LEVEL`) |
| `python main.py --zone 1 --act 1` | zone 1, act 1 (`--zone` takes a number or the key: `--zone scroll`; `--act` left out = 1) |
| `python main.py --level acts2` | the level called `acts2` (zone 2, act 2) |
| `python main.py --list` | prints the table: zones, acts, and the scroll codes of every stage that has more than one |
| `python main.py --level-select` | opens the **level select** instead of a level (the cursor is on the zone `--zone` / `--level` names, or on zone 0): see "The level select (stage 12)" |

A zone or act that is not in the table stops the game with a message that lists what there is.  `build_levels` refuses a table that cannot work (a zone without a key, name or acts, two zones with the same key, an act that has no `tiles=` ...) and says which zone and what.

### The entry of an act

Needed: the files - `tiles`, `blocks`, `chunks`, `layout`, `palette`, `objects`, `rings`, `colind` (`"avz/Tiles.bin"` ...: paths inside `data/`) and the three collision files (`dict(COLLISION_FILES, ...)` fills them in).  Optional: `name` (the window title), `music` (a song name from `assets/audio`;
`MusicAVZ` when left out), `start` (where Sonic begins; `(0, 0)`), `level_size` (x min, x max, y min, y max; `(0, $6000, 0, $1200)`), `night_palette`, `animated_tiles`, `layers` (FGF / BGB), `wrap_height` and `tunnel_start` (stage 14: a level that loops vertically, a tunnel Sonic - see "Act 2 of Arid Valley"), and the scroll codes: `backgrounds`, `background_start`, `background_regions` (below).
`zone_act("xyz", start=(0x1A40, 0x150), music="MusicAVZ11")` is Arid Valley's act 1 with every file taken from `data/xyz/` instead of `data/avz/` and those two lines changed - that is how the test zones are written (`dict(AVZ_ACT1, ...)` is the same without the change of folder, and `flat_zone("xyz", "Xyz Zone")` is a whole row of `ZONES` for a flat test floor).  A file that is missing stops the game with its path.

### Adding a zone

1. **The folder.**  `python tools/make_zone.py xyz "Xyz Zone"` makes `data/xyz/` with every file the editors and the game read (the names of `data/avz/`, Arid Valley's art copied in, a flat floor as the level, an `S3KLVL.ini`) and prints the row for `levels.py`.  `--copy-level` copies Arid Valley's whole level instead of the flat floor, `--from alpha` takes the art (and with `--copy-level` the level) from another
   zone's folder, `--columns 96` makes the floor longer, `--force` writes a folder that is there already (without it the tool refuses).  You can also put the files of a level of your own into a folder by hand (what SonLVL exports).  The `S3KLVL.ini` is for the level editor and SonLVL; **the game never reads it** (it reads `levels.py`).
2. **The row.**  Paste what the tool printed at the **END** of `ZONES` in `levels.py` (`flat_zone("xyz", "Xyz Zone")`, or a `dict(key=..., name=..., acts=[zone_act("xyz", ...)])` for an act of your own).  It gets the next zone number - **24 = $18** now - and its levels are called `xyz1`, `xyz2` ...; the numbers of the zones above it do not change.
3. **Play it:** `python main.py --zone xyz`.  The level editor lists it in its zone box the next time it starts, and your object editor opens `data/xyz/Objects.bin`.  Ctrl+S in the debug mode writes `Objects.edited.bin` into the folder of the level's own `Objects.bin`, and `data_custom/layers.json` keeps the FGF / BGB settings of the level under its key (`"xyz1"`).

What a new zone does **not** bring by itself: the objects it needs (one class in `game/objects/` with `@register(id)` - see "Writing an object"), its art (`assets_custom/`), and whatever the asm does for a zone in code (water, the zone's boss, doors): that is written like the Arid Valley ones.

### Turning a test zone into a real one

The 20 flat zones are only a folder and a row, so changing one is ordinary work.  These are the steps I tried on a scratch copy of the project (`golf`, zone 10 / $0A, became `desert`):

1. **The files.**  Edit them with the tools that read them: the level editor (zone box, pick the zone; Ctrl+S writes `data_custom/<key>/...`, which the game reads first) and your object editor (`data/<key>/Objects.bin`).  To make what the level editor saved the real file, copy `data_custom/<key>/<file>` over `data/<key>/<file>` and delete the copy in `data_custom/`.
2. **The row.**  `flat_zone("golf", "Test Zone Golf")` is a whole row of `ZONES`.  `flat_zone("desert", "Desert Zone", columns=96, music="MusicAVZ11")` is the same row with another name, another song and a camera limit of 96 x 128 pixels (`columns` only sets the camera's limit; how wide the layout is, is what you drew in the editor).  Any line of an act can follow (`start=`, `level_size=`, `backgrounds=`, ... see "The entry of an act").
   For a zone that is not a flat floor write `dict(key="desert", name="Desert Zone", acts=[zone_act("desert", ...)])` instead.
3. **The name.**  The key is also the name of the folder, so a new name means **renaming the folder in `data/` and the key in the row together** (`data/golf/` -> `data/desert/`; the files are found through the key).  The zone keeps its number - the place in the list.  After that `--zone desert`, `--zone 10` and `--zone 0x0a` play it as `desert1`, `--zone golf` is refused, and the level editor's zone box says `$0A  desert - Desert Zone`.
   The name the editor shows for the level inside the zone is the `[Test Zone Golf Act 1]` line of `data/desert/S3KLVL.ini` - change that line by hand.  If you had already saved edits: the game looks for `data_custom/desert/...` and for the key `desert1` in `data_custom/layers.json`, so rename `data_custom/golf/` and that key as well (I did not try this part).

### Several scroll codes per stage

A stage (an act) has a **table of scroll codes** - background routines like your `SwScrl_AVZ`.  `engine/background.py` says what each name is (see "The background scroll"):

```python
backgrounds=["avz", "avz_indoor", "locked", "drift"],     # the table: number 0 is "avz", number 1 "avz_indoor", ...
background_start=0,                                       # which one runs when the stage starts: a number or a name (left out: number 0)
background_regions=[                                      # optional: (camera x from, camera x to, code)
    (0x0000, 0x0600, 0),
    (0x0600, 0x0C00, 1),
],
```

Three ways to change the code while the game runs:

* **By position:** the moment the camera's x **enters** a row of `background_regions` (`x_from <= x < x_to`; the first row that fits wins), that row's code starts.  It is a trigger, not a rule for every frame: inside a row you can still change the code by hand and it stays until the camera enters another
  row.  No row fits = nothing happens.  A stage that starts inside a row starts with its code.
* **By code:** `world.set_background(1)` (or `world.set_background("avz_indoor")`) - what the cave door will call.  `world.next_background(1)` goes to the next one and round.  Asking for the code that already runs changes nothing; a number or name that is not in the table raises an error that lists the table.
* **By hand, in the debug mode:** **B** = the next code of the table, **Shift+B** = the one before, with a message ("SCROLL CODE 1 of 4: avz_indoor").  It works on every stage - the real Arid Valley has two codes in its table, so you can look at the indoor one there.

**What a switch does** is up to the new code: it gets `inherit(old, cam_y)` when it has one, else `reset(cam_y)` (= your `BackgroundInit`).  The codes of the avz family (`avz`, `avz_indoor`, `locked`, `drift`) carry on with the position and the clouds of the one before - like the asm, where it is ONE routine that
branches on `CurrentIndoorSection`, so the picture does not jump - and any other kind of background starts like a new level.  A level restart always begins again with `background_start`.

**The old way of writing it still works:** `background="avz"` (one name) is a table of one; an entry without any of the keys gets `"avz"`.  Writing both `background=` and `backgrounds=` is refused.

### The test zones

| `--zone` | key | what it tries |
|---|---|---|
| 1 | `scroll` | Arid Valley (a copy of its files in `data/scroll/`) with 4 scroll codes (`avz`, `avz_indoor`, `locked`, `drift`) and rows that switch them while you run (camera x $0600, $0C00, $1200, $1800).  Press B anywhere. |
| 2 | `acts` | **two acts** (one folder, `data/acts/`, a copy of Arid Valley's files) with their own rows: act 1 is a short level (the camera stops at x $1800), act 2 starts at the far end (`start`), plays another song (`MusicAVZ11`) and has a table of one code (`drift`).  `--zone 2 --act 2` |
| 3 | `sandbox` | a **flat floor in a folder of its own**: `data/sandbox/Layout.bin` (64 x 8 chunks), an empty `Objects.bin` (8 bytes: only the end entry), `Rings.bin` (ten rings), Arid Valley's art.  Made by `tools/make_zone.py` (`--columns 96` = a longer floor; the tool also shows how to build a level from Python with `write_layout`, `write_objects`, `write_rings`). |
| 4 - 23 (`$04` - `$17`) | `alpha`, `bravo`, `charlie`, `delta`, `echo`, `foxtrot`, `golf`, `hotel`, `india`, `juliet`, `kilo`, `lima`, `mike`, `november`, `oscar`, `papa`, `quebec`, `romeo`, `sierra`, `tango` | **20 flat test floors, one folder each** (`data/alpha/` ... `data/tango/`): the same level files as the sandbox (64 x 8 chunks, no objects, ten rings), Arid Valley's art, an `S3KLVL.ini`, scroll codes `avz` and `locked`.  They are the places to edit into real levels. |

**Arid Valley's Act 2** is the second act of zone 0 since stage 14 (it loops vertically: see "Act 2 of Arid Valley (stage 14)"), and the cave is a *section* of act 1 since stage 13 (see "Sections of an act").
Their files, start positions and level sizes are listed in a comment in `levels.py`.  **The level editor** lists every zone in its zone box (stage 11).
`tests/zone_checks.py` (27 checks) tests all of this; see "How I know it works".

### Sections of an act (stage 13)

The asm's act can be more than one level: `CurrentIndoorSection` says which part of the act you are in (0 = the act itself, 2 = the cave of Arid Valley act 1, the number the cave door writes), and every part has its own layout, objects, rings and palette.  The zone table has the same idea - an act may have **`sections={2: dict(...)}`**:

```python
AVZ_ACT1 = dict(... ,
    sections={2: dict(name="Arid Valley Zone Act 1 - Cave", layout="avz/LayoutSec2.bin", palette="avz/PaletteNight.bin",
                      objects="avz/Objects1.1.bin", rings="avz/RingsSec1.bin", start=(0x2A0, 0x0EC), player_max_y=0x818,
                      backgrounds=["avz_indoor"], theme="cave")})
```

* **A section is the act with the lines of its dict put over it** - whatever it does not say (the tiles, the blocks, the chunks, the collision files, the song ...) it takes from the act.  `build_levels` makes a `LEVELS` entry of its own for it, called **zone key + act + `s` + number**: `avz1s2`.  It has the same `zone` and `act` as its act (the cave is IN act 1: `(Current_zone).w` does not change), plus `section` (2) and `key_of_act` (`avz1`), and the act's entry gets `sections` (a dict number -> entry) so a level can start one without looking anything up.  The order is the act first, then its sections (`avz1`, `avz1s2`, `scroll1` ...).
* The number is one byte, 1 - 255 (a section cannot have sections of its own).  `engine/zones.py problems()` refuses a table with a number that is not an int in that range, a section that is not a dict, or a `sections=` that is not a dict - each with its reason.  `stages_of_zone(zone)` lists the places a zone has in the order Left / Right visits them: `[(1, 0), (1, 2), (2, 0)]` = act 1, act 1 section 2, act 2.  `level_for_word(ZONES, word, section)` gives the level of a word AND a section (`($0000, 2)` -> `"avz1s2"`).
* New keys of an act: **`player_max_y`** (`PlayerMaxYBounds`: Sonic dies when he is below this y; without it the line is the lowest the camera goes + $E0, like before) and **`theme`** (`"cave"`: the sprite sheets draw their `<name>.cave.png` when they have one; `"day"` is the default, the Sonic 4 boss event switches to `"night"`).
* **What a door does:** the cave segmenter (`$1B`, `game/objects/cavesegmenter.py`) asks `World.enter_section(target)` when its animation is over: subtype + 1 is the section (the door of Arid Valley has subtype 1, so section 2), $FF means "the end of the demo", $FE "the special stage" (stage 15: `World.special_stage_request`, which `Game.tick_level` turns into the game mode of the special stage; the level waits where it is).  A section that exists makes `World.pending_level` and the world reloads at the end of that very frame, like after a death (`World.reload`): lives and score stay, rings and time start again, the objects, rings, walls, camera, scroll code and song are made again from the new level.  A section that does not exist (a test zone with a door in it, a subtype nobody wrote) or the door of "the end of the demo" give Sonic back where he stood, with a message on the screen (so does the special stage's door when the stage is over); **UP still held does not take him in again** until it has been let go.
* **`Game.follow_level()`** (main.py) is how the picture follows: when the world's level has another `uid` than the game's, the renderer is built again, the window title changes, and `current_section` / `current_zone` follow.  A debug **rewind** across the door brings back a copy of the outdoor level (a copy keeps the `uid`), and the picture follows back.
* **The cave's colours.**  The cave is drawn with the night palette, so every sprite sheet that has colours of its own needs the cave's version: `tools/export_objects.py` writes `<name>.cave.png` next to `<name>.png` (the same layout, so the frames and origins are shared) and the sheet's `.json` says so (`"cave_image"`).  17 sheets have one; a sheet that has none (rings, dust, shields ...) draws its day picture in the cave.  The sandworm sheet has two palette lines (`sandworm_0` / `sandworm_0@2`, `lines=(0, 2)` in the exporter): line 2 is the sand, yellow in the day and red-brown in the cave.
* **Not changed on purpose:** the song of the cave is not a key of the section - it comes from the sound code's indoor swap (`Level_PlayBgm`, see "The sound"), exactly like in the asm.
### Act 2 of Arid Valley: the loop, the tunnel Sonic, `--no-tunnel` (stage 14)

Act 2 is `AVZ_ACT2` in `levels.py`: the second act of zone 0 (`avz2`; `python main.py --level avz2` or `--zone 0 --act 2`; the level select shows it after the cave).  Its entry has two keys no other act has:

| key | what it does | asm |
|---|---|---|
| `wrap_height=0x800` | the level **loops vertically** every `$800` pixels (16 chunk rows).  It has to be a power of two from `$400` to `$8000` (`engine/zones.py` refuses anything else and says why).  This one number gives the three the asm sets for this level - `Screen_Y_wrap_value` (`$7FF`), `Camera_Y_pos_mask` (`$7F0`) and `Layout_row_index_mask` - so there is one line to change instead of three.  `level_size`'s third number (the smallest y the camera may have) is `-$100`: that is how the asm's `ScrollVerti` knows that the level wraps. | `AVZBackgroundInit`, `LevelSizeLoad` |
| `tunnel_start=(0xC0, 0x5E0)` | the player is the **tunnel Sonic**, and he starts here.  `start=(0x30, 0x10)` is still where the camera is put first, like `StartLocations_S3K`. | `LevelTunnelModePlayers`, `Obj_SonicinTunnel` |

**What goes round the loop:** the collision (`engine/collision.py`: the chunk row above the top is the bottom row), the drawing of the foreground (`engine/graphics.py`), the rings (`game/rings.py`), every object near the seam (it is seen at the top and at the bottom of the loop) and the camera (`game/camera.py`: it follows Sonic round the seam, goes up to `-$100` and comes out at the bottom).  A level without `wrap_height` is as it was: `Screen_Y_wrap_value` is `$FFFF` there, like `LevelSizeLoad` makes it.

**The tunnel Sonic** (`game/sonic_tunnel.py`; the comment at the top of the file explains every number):

* He rises 2 pixels a frame **by himself**: his y is a counter (`TunnelSonicYCam`) that goes `$7FD`, `$7FB` ... `$1` and then starts again at `$7FF`, so one round of the loop is 1024 frames.  The camera catches up with him 24 pixels a frame (`Fast_V_scroll_flag`).
* He sticks to a wall.  Every frame he moves sideways by the distance he found the frame before, then looks for a wall `$10` pixels to his left (or, when he looks right, to his right) with the same probes the badniks use.  **LEFT** on the pad makes him look at the left wall, **RIGHT** (when LEFT is not held) at the right wall; he starts looking left.  Nothing else on the pad does anything.
* **He has no touch response, no physics, no hurt and no death** - the asm's `HurtCharacter` / `KillCharacter` only change a byte of his object that his code never reads.  So rings, enemies and bosses can neither be reached nor reach him; the debug free-fly (F1, F) works for him.

**Playing the rest of Act 2: `python main.py --level avz2 --no-tunnel`.**  The hang line and the worm boss only react to the ORDINARY Sonic (he has to roll onto the wire, and touch the boss), so this switch makes the level with the ordinary Sonic.  He starts at the tunnel's start place **in the debug free-fly**, because there is no floor under it (an ordinary Sonic who just stands there falls out of the level and dies in about two seconds - the original never put him there): the arrows fly him through everything; **F1, then F** turns the free-fly off and he lands wherever he is.  Where to go: the hang line is at ($10C0, $5BE) - a rolling Sonic at or below y $558, x from $FAA to $1255, takes hold; the worm boss is at ($21C1, $41D) and starts when you come within $110 pixels of it (the usual loading distance), in an arena that has no floor in the layout, only quicksand objects.  Dying starts the level again with the ordinary Sonic; the level select keeps the switch for the whole run (`--level-select --no-tunnel`).

**The objects.**  `$16` `WackyHangLine` (`game/objects/wackyhang.py`) and `$19` `WormBoss` with its parts (`game/objects/wormboss.py`); the comment at the top of each file says what the asm does, step by step, and `tests/act2_checks.py` pins the numbers.  Sprites: `assets/objects/wormboss.*` and `wormegg.*` (made by `tools/export_objects.py`; the white / black hit-flash frames are called `..._flash` because the sprite importer page does not accept a `!` in a frame name).  Sounds: the boss song is slot `$8C`, "hit" `$AC`, the collapse `$B9` (`audio/ids.py`).

**Two other things that came with Act 2:** the camera has a "target lowest place" (`Camera.target_max_y`, the asm's `Camera_target_max_Y_pos`) that a boss can set - the lowest the camera may go then creeps towards it, 2 pixels a frame (8 in the air at the limit) - and the world can patch single colours of the palette (`World.palette_patches`: the worm boss writes its own colours over line 1 and flashes one of them when its head is hit).  `RandomNumber` (`engine/m68k.py`) is the asm's routine; the boss uses it for its smoke puffs.

## The special stage (stage 15)

The special stage of your hack is the Sonic 1 rotating maze, ported into Sonic 2's engine, with a **slot machine** built into the maze (`SpecialStage:` in `s2.asm`, about line 13369; Sonic is `Obj09`).  In the PC version it is a **game mode of its own**: `GAME_MODE_SPECIAL_STAGE` (2) next to the level (0) and the level select (1), with `tick_special_stage` in `Game.MODE_TICKS` - like the level select it knows nothing of the level it came from; `main.py` hands the rings, lives and continues in and takes them out again.

### How you get there

| way | what happens |
|---|---|
| **the door `$FE` in the cave** (at ($149F, $3F2), UP in front of it) | `CaveSegmenter` asks `World.enter_section("special")`, which sets `world.special_stage_request`.  `Game.tick_level` finishes that frame and calls `open_special_stage()`: the level is kept exactly as it is (not stepped, not drawn), the stage starts with the player's rings, `Saved_extra_life_flags`, lives and continues (and the level's frame count and random seed for the machine's dice), says its entry sound at once and starts its song one frame later |
| `python main.py --special-stage [N]` | starts in the stage (the level behind it is the one a plain `python main.py` starts: you land there when the stage ends).  `N` = 0 ... 5 picks one of the six mazes in `data/ss`; without it you get the one the ROM loads (maze 1) |

Keys are the level's: **Left / Right** (arrows or A / D) speed Sonic up along the maze and brake him, **Space / Z / X / C** jump, **Enter** pauses the stage and its sound.  There is no ring counter on the screen: your asm draws none.

### What the stage is made of

The maze is 64 x 64 one-byte cells of 24 x 24 pixels in the middle of a 128 x 128 map (`RAM+$3000`); it **turns around Sonic**, who is always in the middle of the picture.  The cell values (`game/special/stage.py` has the table in its docstring):

| cell | what | what it does |
|---|---|---|
| 0 | nothing | - |
| 1 - $24 | walls | solid; their colours slide round every few frames |
| $25 | bumper | throws Sonic away from its middle at speed $700 |
| $27 | GOAL | the maze speeds up and the stage ends 155 frames later (157 if the maze was turning the other way) |
| $28 | 1UP | +1 life |
| $29 / $2A | UP / DOWN blocks | touching one turns it into the other kind (the speed change they have in Sonic 1 is commented out in your asm) with the item sound; 30 frames before another can be used |
| $2B | R block | reverses the way the maze turns, flashes, and cannot be used again for 30 frames |
| $2C | solid block | - |
| $2D - $30 | glass | breaks in four touches, with the four cracked pictures drawn |
| $3A | ring | counts; the **50th** gives a continue (`sfx_Continue`), the **100th** and the **200th** an extra life each |
| $3B - $40 | emerald | ends the stage; each maze has its own (maze *n* has emerald *n*), collected emeralds are kept between visits |
| $41 / $4A | ghost block / its switch | the block can be walked through; if Sonic touches the switch while he is in ghost blocks, then when he comes out of them **every ghost block of the maze turns solid** ($2C) |
| $42 - $49, $4B - $4E | sparks and breaking glass | what a taken ring / 1UP / emerald and a broken glass turn into for a few frames (the glass frames are solid) |

Everything that is a number in the asm is a number in `game/special/stage.py`, with the asm's label in the comment: Sonic's speed ($C a frame up to $800, braking $40), the jump ($680 along the screen's up), gravity ($2A towards the bottom of the SCREEN at any angle), the 2 x 2 cell probe `sub_4BD5A` ((y + $44) / 24, (x + $14) / 24), the item cell `sub_4BDCA` ((y + $50) / 24, (x + $20) / 24), the 32 animation slots of `SS_AniItems`, the 22-frame fade-in of `Animate_Palette`.

**The slot machine** (`game/special/slots.py`): a cage somewhere in the maze (maze 1: ($430, $580)).  When Sonic comes within 24 pixels of it (-$18 ... +$17 both ways), is free and the machine is not in use, the cage catches him: the maze turns **16 times as fast**, the three reels spin and stop one by one (the machine's first 74 of 256 dice values pick a result from a table, the rest are random pictures), then the pay is worked out from the three pictures: the pay table, pairs (JACKPOT counts x4 or x2 in some pairs), bars (2 rings each) - or the **Eggman** picture: 100 spikes, each takes one ring.  Rings (or spikes) fly in from a circle around the cage, one every other frame, at most 16 at a time (in practice 13 rings or 15 spikes, because of how long they fly), and when the last has arrived and the maze is lined up Sonic is let go and the maze turns the other way.  The rounds I ran paid 0, 2, 8, 10, 20, 25, 30, 32, 40, 60, 80, 100 and 120 rings, or took 100.  The picture of the machine and the sky behind the maze are a little level of their own (`data/ss/slots_*`), scrolled by the cage's position and the cloud numbers.

### After the stage

`close_special_stage()`: the rings (`world.rings.count`), the extra life flags, the lives, the continues (`Game.continues` - there is no continue screen in the PC version, the number is just kept) and the random seed come back; the stage's song is stopped; the level plays on **from the same frame** with the notice "END OF THE DEMO (the PC version just carries on)" (the ROM goes on to a mode that does not exist here) and its own song starts again.  Sonic is back in front of the door, in control; a jump or UP button that is still down is not a new press.

### The pieces

| file | what |
|---|---|
| `game/special/stage.py` | the rules: `SpecialStage` (the map, Obj09 `sonic_main` / `move` / `jump` / `fall` / `collide`, `check_items`, `SS_AniItems`, the exit, the fade, `screen_events`).  No pygame in it |
| `game/special/slots.py` | the cage, the reels (`SlotMachine`: `cycle` runs the states $00 - $18), the pay table, the flying rings and spikes |
| `game/special/view.py` | draws one picture: the clouds, the machine's picture, the cells as sprites put where the maze's angle turns them (`S1SS_ShowLayout`), Sonic, the cage |
| `game/special/mode.py` | `SpecialStageMode`: what `main.py` runs - `enter(...)`, `step(held, pressed)`, `draw(surface)`, `sound.take()`, `result` |
| `game/special/data.py` | reads `data/ss/` once (`SpecialData`); a missing or damaged file raises `SpecialDataError` and the door then gives Sonic back with a message |
| `data/ss/` | the 20 files the stage loads: `stage1.bin` ... `stage6.bin` (the mazes), the art, `palette.bin`, `slots_*` (the machine's little level), `special.json` (where everything goes, the item table, the sprite mappings, the start places, the pay / picks / reel tables) |
| `tools/export_special_stage.py`, `tools/asmdata.py`, `engine/enigma.py` | make `data/ss` **from your asm** (Enigma, Kosinski and Nemesis decompression, the `dc.b` / `dc.w` tables of `s2.asm`); `python tools/export_special_stage.py "C:\hack\Conquest"` after you change a maze or a mapping |
| `audio/ids.py` | the stage's sounds: `enter_ss` ($CA), `ss_music` ($89), `ss_jump`, `ss_goal_hit`, `ss_item` ($A9), `ss_glass` ($BA), `ss_continue` ($BF), `ss_1up`, `ss_emerald` ($93), `ss_electric` ($B1), `ss_spike_hit` |
| `tests/specialstage_checks.py` | the checks (see "How I know it works") |

### Where the port differs from the ROM - on purpose, or because there is nothing to copy

* **Only maze 1 is the game's.**  `S1SS_Load` loads index 1 every time; mazes 0, 2 - 5 are exported and run (all six are tested), but only `--special-stage N` shows them.
* **A 400-pixel picture.**  The ROM draws a window of 16 x 16 cells and about 80 sprites; the port draws every cell on screen (`CELL_RANGE = 11` around Sonic).
* **No fade to black on the way in or out** (`Pal_FadeToBlack` is not ported; the fade-IN of the stage's first 22 frames is).  The ROM's own screen has no ring counter and no cycling palette; the port adds neither.
* **The `S1SS_Load` hang.**  With maze 1's emerald already collected the ROM loops forever looking for a cell to put it in when the stage is loaded again.  The port removes a collected emerald from the maze (`SpecialStage.emeralds`, `mode.collected` = `Emerald_count`).
* **The cage's place** for maze 1 is the ROM's - ($430, $580), because `LoadSlotMechine` starts reading `SS_SlotMechine_Locs` two bytes in - not the ($580, $600) the table has in that row.
* **A cage that catches Sonic before the machine has drawn its reels** (the first 4 frames) holds him but does not start it (`loc_4C026` starts only a machine in state $18).  That cannot happen in the real maze (the cage is far from where Sonic starts); the port does what the code says.
* **What carries over** (rings, lives, continues, the dice's seed) is my reading of how `Saved_ring_count` and friends are used; the return to the level (with a notice, no "no chaos emeralds" mode) is the PC version's own.

## The level select (stage 12)

The program has **game modes** now, like the original (`Game_Mode`): it is in exactly one of them, and every displayed frame runs the routine of that mode.  `Game.MODE_TICKS` in `main.py` is the jump table (`GameModes` in the asm):

| mode | number | what it does | code |
|---|---|---|---|
| `GAME_MODE_LEVEL` | 0 | a level is running - everything the game did before stage 12 | `Game.tick_level` |
| `GAME_MODE_LEVEL_SELECT` | 1 | the list of zones: pick a zone and an act | `Game.tick_level_select`, `game/levelselect.py` |

**Getting there.**  `python main.py --level-select` starts in the list.  `--zone N` / `--level KEY` then say where the cursor starts (`--level-select --zone 17`), and `--list`, `--no-sound` and the others work as before.  In a level, **`L`** leaves the level for the list (the world is kept but does not run; the cursor is on the zone and act you were in).
`START_IN_LEVEL_SELECT = True` in `config.py` makes a plain `python main.py` open the list - a `--zone`, `--act` or `--level` of your own still plays that level at once.  (A `config.py` without that line works too: `main.py` reads it with a default.)

**The keys.**  Up / Down (or W / S): the zone - it goes round (Up on the first zone lands on the last) and a held key repeats after 0.3 seconds, then 20 times a second.  Left / Right (A / D): the act, which goes round too; every zone remembers the act you chose for it.
Enter, Space, Z, X or C: play.  PageUp / PageDown: one page; Home / End: the first / the last zone.  F11: full screen.  Esc and the window's close box: quit.  A key that is already down when the list opens (the jump button you were holding, the L itself) does not count.  The repeat is counted by the screen itself, in frames:
pygame's own key repeat would repeat Enter and F1 in the levels too.

**The list** is `levels.ZONES`: one row per zone in the order of the table, the zone number in hex (`$04`), its name, and `ACT 1`.  So a zone you add (README "Adding a zone") is in the list by itself; a table with more zones than fit on the screen (17 rows at 224 pixels) scrolls with a bar at the right.  The colours are at the top of `game/levelselect.py`.

**`(Current_zone).w`.**  Start writes the word the asm keeps its place in the game in: **the zone number in the HIGH byte, the act in the LOW byte, and the act counted from 0** like the asm's `Current_Act` (`$0000` = Arid Valley act 1, `$0201` = zone 2 act 2, `$1700` = zone 23).  The screen shows the word under the list (`CURRENT_ZONE = $0201    LEVEL ACTS2`).
`game.current_zone` holds it, `world.zone_and_act` gives it to your objects, and `engine/zones.py` builds and reads it: `zone_word(zone, act)` (the act is counted from 1 there, like everywhere else in the port), `split_zone_word(word)`, `level_for_word(ZONES, word)` (None for a zone or act the table does not have).
**This layout is my reading of Sonic 2's `Current_ZoneAndAct` / Sonic 3 & Knuckles' `Current_zone_and_act`**; if the word of your hack is laid out another way, those three functions are the only place to change.

**What Start does.**  `start_zone(word)` finds the level of the word and calls `start_level(key)`: a new `Level`, `Renderer`, `World` and `Debug`, so Sonic has 3 lives, no rings and 0 points, the objects and rings are created again, the pause is off and the debug mode is off (the same as starting the game with `--zone`).
The window, the sprite sheets (`assets`) and the sound player stay.  The window title becomes the level's name (`Conquest - Test Zone Alpha Act 1 (Python port)`), and the files of `data_custom/` that the level uses are named in the console, as at the start of the game.
**The sound:** opening the list sends "stop all sound" (and `unpause` first when the game was paused, because the pause stopped the sound player too); the list sends nothing; the level you choose starts its own song with the same commands as a level started from the command line.

**Adding a mode** (a title screen, a special stage ...): one more number next to the two above, a `tick_...` method that runs one frame of it, one row in `MODE_TICKS`, and a branch in `Game.draw()`.

**What it does not do (yet):** there is no title screen; after GAME OVER, Enter still restarts the level (the original goes back to its title screen - that would be a one-line change to go to the list instead); Esc quits from the list, it does not go back to the level you left; there is no sound-test line in the list (the debug mode's F8 has it); no mouse.

## The background scroll (`engine/background.py`)

The background is a picture of 512 x 1024 pixels (the background layout) that is drawn in **strips**: it is cut into 17 horizontal bands and every band is shifted sideways by its own amount - that is the sense of depth.  This is the port of
`SwScrl_AVZ` (`s2.asm ~9183`) and `AVZBackgroundInit`.  The class `AvzBackground` has one method for each thing the asm does, and every scroll code has the same three (a fourth, `inherit`, is optional: below):

| method | when | what it does | asm |
|---|---|---|---|
| `reset(cam_y)` | at every level start | puts the background where it belongs for a camera at height `cam_y`: `d0 = cam_y >> 2`, minus a quarter of that (3/16 of the camera's height), + 1; both clouds back to 0 | `AVZBackgroundInit` |
| `update(cam_y_diff)` | once per frame, after the camera moved | moves the background down by **3/16 of what the camera moved** (`cam_y_diff * 48` in 16.16 numbers) but never past line `BG_Y_LIMIT` ($1A0); the two cloud rows drift on by $1800 and $800 (0.09 and 0.03 pixels per frame) | `SwScrl_AVZ`, called from `DeformBgLayer` |
| `strips(cam_x, screen_h)` | when the picture is drawn | says what to draw, top to bottom: `(screen_y, plane_y, height, x_offset)` = copy `height` lines that start at line `plane_y` of the background to screen line `screen_y`, shifted `x_offset` pixels (it wraps round) | the `HScroll_table` fill, `.findTopRowLoop_AVZ` |

The bands are the list **`ROW_HEIGHTS`** (= `SwScrl_AVZ_RowHeights`) and the list that `speeds(cam_x)` returns (= the block of `asr.w #n,d4` lines), in the same order:

| band | height | what it is | speed (how far it is shifted) |
|---|---|---|---|
| 0 | $60 | sun / moon | 0 |
| 1, 2 | $08, $08 | the two cloud rows | `cloud1`, `cloud2`: they drift by themselves |
| 3 | $40 | buildings | `cam_x >> 7` |
| 4, 5, 6 | $10, $14, $14 | sand near the fence | `cam_x >> 6`, `>> 5`, `>> 4` |
| 7, 8 | $40, $38 | fence, triangular clay | `cam_x >> 3`, `>> 2` |
| 9 | $28 | metal things | `cam_x >> 7` |
| 10 | $08 | distant pixels | `cam_x >> 6` |
| 11, 12 | $10, $10 | mine pipes, rocks | `cam_x >> 5`, `>> 4` |
| 13, 14 | $20, $60 | larger rail, second triangular clay | `cam_x >> 3`, `>> 2` |
| 15 | $80 | cacti | `cam_x` (1:1 with the foreground) |
| 16 | $80 | the brown fill (it goes on to the end of the picture) | 0 |

`asr(value, n)` is the 68000's `asr` (a shift right that keeps the sign).  **To change it:** a band moves faster or slower when you change its entry in `speeds()` (`asr(cam_x, 1)` instead of `cam_x` makes the cacti half as fast
as the ground); a band is taller or shorter when you change its number in `ROW_HEIGHTS` (the last band has no end, so the sum does not have to match anything); the clouds are faster when `self.cloud1 += 0x1800` is bigger; the background
follows the camera up and down more when `* 48` is bigger (`* 96` = 3/8), and `BG_Y_LIMIT` is the lowest line it may reach.  The renderer never needs to know: it only asks `strips()`.  `tests/loader_checks.py` (check 5) holds the one
fact that must stay true for any version: the strips cover all 224 lines.

### The scroll codes in the file

A stage chooses its codes by name (`backgrounds=[...]`, see "Zones, acts and scroll codes").  Each name is a class with `@register_background("name")` above it:

| name | class | what it does |
|---|---|---|
| `avz` | `AvzBackground` | `SwScrl_AVZ` outdoors: the `.NotIndoors` half - the table above |
| `avz_indoor` | `AvzIndoorBackground` | the other half of the same routine, for `CurrentIndoorSection <> 0`: **sun, both cloud rows, buildings, the three sand rows, fence and triangular clay stand still** (`moveq #0,d5` and six `move.w d5,(a2)+`), the lower bands use the shifts `>> 7, 5, 5, 4, 3, 2`, the cacti run with the camera.  Everything else (the vertical movement, `reset`) is the same code. |
| `locked` | `LockedBackground` | no parallax: every band at the foreground's speed (one line: `return [cam_x] * len(self.ROW_HEIGHTS)`) |
| `drift` | `DriftBackground` | an example of a code of your own: every band slides sideways by itself (band n at n x `RATE`, 16.16 numbers like the clouds), and the camera adds 1/16 of its movement |

`tests/zone_checks.py` checks `avz` and `avz_indoor` against a transcription of the asm: every one of the 16 words `SwScrl_AVZ` writes into `HScroll_table`, for 310 camera positions, in both branches.  (The 17th band, the brown fill, has no word in the asm's routine; it is 0.)

### `inherit`: what happens when the code changes

`world.set_background(n)` makes a new object of the code and calls `new.inherit(old, cam_y)` if the class has that method, else `new.reset(cam_y)` (= `BackgroundInit`).  `AvzBackground.inherit` copies the vertical position and the two clouds of the old code when that was an avz-family code too (the asm has ONE
routine, so nothing jumps when `CurrentIndoorSection` flips), and resets otherwise.  A code of your own that wants to carry over more writes its own `inherit(self, old, cam_y)`.

### Writing a scroll code of your own

1. Copy a class (`DriftBackground` is the short one) into `engine/background.py`, give it a name with `@register_background("xyz")`.
2. A **different background picture** has other bands: write `ROW_HEIGHTS = [...]` in the class (the heights of the bands from the top; the last one has no end) and make `speeds(cam_x)` return one number per band.  `strips()` uses `self.ROW_HEIGHTS` and `self.BG_Y_LIMIT`, so nothing else has to change.
3. Put the name in a stage's table: `backgrounds=["xyz"]`, and press **B** in the debug mode to look at it.

```python
@register_background("drift")
class DriftBackground(AvzBackground):
    RATE = 0x1000                                  # 16.16: $10000 = one pixel per frame; band n slides n * RATE
    def __init__(self):
        AvzBackground.__init__(self)
        self.slide = [0] * len(self.ROW_HEIGHTS)   # numbers of its own, one per band
    def reset(self, cam_y):
        AvzBackground.reset(self, cam_y)
        self.slide = [0] * len(self.ROW_HEIGHTS)
    def update(self, cam_y_diff):
        AvzBackground.update(self, cam_y_diff)     # (the vertical movement of the asm's routine)
        self.slide = [pos + self.RATE * band for band, pos in enumerate(self.slide)]
    def speeds(self, cam_x):
        return [((pos >> 16) + asr(cam_x, 4)) & 0xFFFF for pos in self.slide]
```

## The level editor

```
python tools/level_editor.py
```

Like the sprite importer it starts a small web server **on your own computer** (it answers only to this computer, and only with the secret token that
is part of the address it prints) and opens the page in your browser.  Nothing to install, no internet.  The Close button on the page (or Ctrl+C in
the terminal) stops it; `--no-browser` only prints the address, `--port 8000` picks the port.  It edits **stages and rings - no objects** (your other editor
does those).  It opens Arid Valley; the **zone box** at the top left lists every zone of `levels.py` (stage 11: pick one and the page opens that zone's own folder), and the lists after it have the levels of the zone (Act 2 ...) and the palette every picture is drawn with (so you can
look at the night palette).

**How a stage is built** - the same steps SonLVL shows:

| | What it is | The file |
|---|---|---|
| **tile** | 8 x 8 pixels, a colour number 0-15 each (0 is see-through) | `Tiles.bin` (KosinskiM compressed) |
| **block** | 16 x 16 = four tiles; each tile has "flip left-right", "flip up-down", a palette line and "priority" (drawn in front of Sonic) | `Blocks.unc` |
| **chunk** | 128 x 128 = 8 x 8 blocks, each with flips and two pairs of **solid** bits: path 1 and path 2, each *none / top / sides (left, right, bottom) / all* | `Chunks.unc` |
| **layout** | the grids of chunks: foreground and background (they can have different sizes) and the new **FGF** and **BGB** layers | `Layout.bin` |
| **collision** | every block has a **shape** for path 1 and path 2; a shape is 16 heights + 16 widths + 1 angle | `IndexesSKAct1.bin`, and the three files of `data/collision/` |
| **palette** | lines of 16 colours (the console has 4 lines and 8 shades per channel; here there is no limit) | `Palette.bin`, `PaletteNight.bin` ... |
| **rings** | an x and a y position in pixels each | `Rings.bin` |

**The six screens** (the tabs at the top; a dot on a tab means "changed, not saved yet"; the number is how many tiles / blocks / chunks / shapes / palette lines there are):

| Screen | What you do there |
|---|---|
| **Level layout** | Four layers - **Foreground, Background, FGF (in front), BGB (behind)** - the buttons at the top.  FGF and BGB start as "none": give one a size (up to 1024 x 1024 chunks) and add it; it is switched on for the game at once, and the settings panel on the right (scroll, drift, repeat, opacity, **scroll bands**, "draw over Sonic and the objects", "Draw this layer in the game", and for FGF **and the Foreground button** the **white shape** of objects behind the layer) is what ends up in `data_custom/layers.json`.  *Show the foreground under it* / *Show the background over it* show a ghost of the layer you are lining up with.  Pick a chunk on the right and paint it into the layer (drag to paint, right button picks the chunk under the mouse, *Fill*, or *Select* a rectangle and copy / paste / fill / clear it).  Resize a layer and choose which corner (or the centre) the picture stays at.  Zoom, grid, chunk numbers, the level's camera limits and start position, the rings and the **collision view** can be shown over the map.  **Rings (R)** switches to the ring tool (below). |
| **Chunks** | Pick a block, choose its flips and its solidity for path 1 / path 2 (*None / Top / Sides / All*) and click it into the 8 x 8 grid; the *solidity only* tool changes just the solid bits of the cells you click.  Mirror, copy / paste, fill, new / duplicate, and "Show in the layout" (opens the layout with this chunk marked everywhere it is used).  **New in stage 9:** the **Select tool** (key M: pick many cells, set their solidity and collision shapes at once) and **Pictures** (import a PNG as chunks, download a chunk as a PNG) - both below. |
| **Blocks** | Four corners.  Pick a tile, its palette line (any line the palette has; a number box when there are many), flips and priority and click a corner (or type the tile number); right-click picks what is in a corner.  The block's collision shapes (both paths) and the chunks that use the block are on the same screen. |
| **Tiles** | A pixel editor: pencil, eraser, fill, colour picker, flip / turn / shift, the 16 colours of any palette line, copy / paste, new / duplicate.  **Import a picture**: any picture your browser can open (I tried PNG) becomes tiles (every pixel turns into the nearest colour of the palette line you are looking at, see-through pixels become colour 0; the size is padded to 8) - added at the end or put over the tiles from the selected one.  **Download all tiles as a PNG** to draw in another program. |
| **Collision** | The shapes (**New shape** adds one at the end - there is no limit; **Remove unused at the end** takes unused ones off again, never below the 256 of the ordinary files).  Draw the floor (the 16 heights) and the wall numbers (the 16 widths) are made to match, or edit one of them alone; the angle can be typed, taken from a list of the usual ones, or guessed from the floor.  *Make slope*, mirror, copy / paste, *Copy to a free shape* (a new shape when none is free).  In "assign" mode a click or drag on the blocks on the right gives them the selected shape (path 1, path 2 or both). |
| **Palettes** | Any number of lines of 16 colours, shown 16 lines to a page.  Three sliders (0-255 per channel), the web colour (`#RRGGBB`, `RGB` or `r, g, b`), the colour picker, or the colour word `$0BGR`.  The box *Mega Drive colours only* rounds every colour you choose to the nearest the console has (leave it off and a palette with other colours is saved as a `.wide` file).  Add a black line, add a copy of the selected line, remove the last line; copy / paste a colour or a whole line; *Fade* fills the colours between this one and another with a smooth ramp.  A dot on a line means "a block this level draws uses it". |

**The zone box (stage 11).**  The first list in the header.  It shows every zone that has a folder with an `S3KLVL.ini` in `data/`, in the order of `ZONES` (zone 0 first; a folder that is not in the table comes after them), like `$0A  golf - Test Zone Golf` (the number follows the "Numbers" box: hex or decimal).  Picking a zone opens its files - its tiles, blocks, chunks, layout, palette and rings - and starts a new undo list.
**A save writes only the open zone**: its files go to `data_custom/<key>/` (like the folder in `data/`); the other 23 are not touched.  While the open zone has changes that are not saved, picking another zone does nothing but say so (save with Ctrl+S, or undo), so an edit can not end up in the wrong zone or get lost without a word.  The three collision files are the only ones the zones share.

**A layer as a PNG (stage 11).**  Level layout screen, right-hand panel, "Picture of the foreground layer" (it says background / FGF / BGB for the layer you have open).  The button **Save the foreground layer as PNG** writes the whole layer as one picture, `<level>_<layer>.png` (`avz1_foreground.png`, `alpha1_background.png`, `avz1_fgf.png`), with your browser's usual download.
It is the layer as the game draws it - every chunk with its blocks, flips and palette lines, with the palette and the sand-animation picture chosen at the top of the page, and **with the edits you have made and not saved** - and nothing else: no grid, rings, collision or camera frame (the priority bit of tiles is not drawn either; it only matters for objects).  "See-through where nothing is drawn" off: those places get colour 0 of the palette
(the picture is RGB, like the map on the page); on: they stay empty (the picture is RGBA).  A chunk number the level does not have is left empty.  The page shows the size first (Arid Valley: 19968 x 3072 pixels) and the progress while it works.  **A browser canvas cannot hold the biggest layers** (it stops at 32767 pixels across and about 268 million pixels in all, and the editor lets a layer be 32768 across), so the page never builds the whole picture:
it draws one row of chunks (128 lines) at a time, hands it to the browser's `CompressionStream` (zlib) and wraps the output in PNG chunks itself (`tools/level_editor/export_png.js`, with its own CRC-32).  What it keeps in memory is one row of chunks (about 12 MB for a layer 256 chunks wide), the chunk pictures it has made (at most about 65 MB) and the finished file (21 MB for the 302-million-pixel picture) - never the raw picture, which would be about 0.9 GB - and the file is an ordinary PNG - Pillow opens it, and I compared it with the game's own picture of the layer.  It needs a browser that has `CompressionStream` (2023 or later):
on an older one the page's message says so (I did not run an old browser, so that message is untested).

**The Rings tool** (key **R**, or the "Rings (R)" button on the layout screen; the layout view has a "Show the rings" box).  Three sub-tools: **Place** (a click puts a ring,
snapped to the grid you pick: 1, 2, 4, 8, 16, 24 or 32 pixels), **Move / select** (click a ring, Shift adds, a rubber band selects the rings inside it, drag moves them,
the arrow keys nudge - Shift = 8 pixels - and the x and y boxes take exact numbers; right button deletes the ring under the mouse) and **Line** (drag: rings are laid along it, about
*Spacing* pixels apart, both ends included).  Plus *Select all*, *Delete* (also the Delete key), *Round to the grid*.  Every action is one undo step, a ring stays between 0 and 32767, and
there is no limit on how many there are.  The file keeps the format of `Rings.bin` (sorted by x, a dummy ring first, `$FFFF,$FFFF` last), so your ROM project reads it.  A level
that has no `Rings.bin` in its section of `S3KLVL.ini` shows no ring tool.

**Pictures into chunks (stage 9)** - the Chunks screen, "Pictures" at the bottom of the right-hand panel.  Choose a PNG (any picture your browser can open): it is cut into
chunks of 128 x 128 pixels, each chunk into blocks of 16 x 16 and each block into tiles of 8 x 8 - the steps you would do by hand on the Tiles, Blocks and Chunks screens, all at once.  A picture that is not a
multiple of 128 is padded with see-through pixels; a bigger one makes several chunks in reading order (at most 64 per picture, 8 x 8 of them = 1024 x 1024 pixels).

* **Colours**: every pixel takes the nearest colour of a palette line (see-through pixels - alpha under 128 - become colour 0, and a solid pixel never becomes colour 0).  "Best palette line for every tile" tries the
  **first 16 lines** of the palette for each 8 x 8 piece and takes the one with the smallest error (a tie takes the first); unchecked, the whole picture uses the one line you choose.  It never creates palette
  colours - draw with the colours of the palette, or the preview tells you how many pixels were only *nearly* a palette colour.
* **"Use tiles and blocks the level already has"** (on by default): a tile or block that looks the same - or the same mirrored - is used again instead of added, also inside the picture itself.  So a chunk
  you downloaded and brought back adds nothing, and the blocks of a changed chunk that you did not change keep their collision shapes.  The sand tiles the game animates are never used again (they would change while
  the game runs).  What is new is added at the **end** of the tile, block and chunk lists.
* **"In front of Sonic and the objects (high priority)"**: a PNG cannot carry the priority bit, so you choose it for the whole picture (tiles that hold something are drawn over Sonic; a block with tiles in front is
  a different block from one without).
* **Add as N new chunks** puts the chunks at the end of the list; **Replace chunk N (to M)** writes over the chunk that is selected (and the ones after it).  Replace keeps the solidity the cells had; new cells get the
  solidity of the **brush** on the right.  **New blocks have empty collision shapes** (path 1 and path 2 both 0): give them shapes on the Blocks screen, or with the Select tool.  One undo step for the whole import.
* **"Download chunk N as a PNG"** saves the picture of the chunk the editor shows (see-through where nothing is drawn); the file is called `chunk_` plus the chunk number in the style the page uses (hex or decimal).  Change it in
  a paint program and bring it back with "Replace chunk".

**The Select tool (stage 9)** - the Chunks screen, key **M** or the Select button: the 8 x 8 grid of a chunk becomes a map you select cells on.

* **Selecting**: drag a rubber band (the cells under the rectangle are selected, the rest is not); **Shift** adds a rectangle to the selection, **Ctrl** (Cmd on a Mac) toggles the cells of the rectangle, a drag that
  leaves the grid stops at its border; right button picks the block under the mouse into the brush; **Esc** selects nothing (and cancels a drag); **Ctrl+A** or "Select all 64" selects the chunk.  The selection belongs to
  **one chunk of one chunk file**: another chunk (or a level with another chunk file) starts with nothing selected.  The panel "Selected cells" says how many cells and which blocks are selected.
* **Solidity**: a list for path 1 and one for path 2 (*keep / None / Top / Sides / All*) and "Set solidity of N cells" - the same as painting the solid bits cell by cell, in one undo step.
* **Collision shape numbers**: type a shape number for path 1, path 2 or both (an empty box keeps that path) and "Set shape of N blocks".  This is the number the Blocks screen shows as "Path 1 shape" / "Path 2 shape" and the Collision
  screen draws, so it is the "collision number" of those cells' blocks.  **A block is shared by every cell and chunk that uses it**, so there are two ways, chosen by the box **"Only for these cells"** (on by default):
  * **on**: a block that other cells use too is **copied first** (new blocks at the end of the list, with the same tiles, and the same shapes in every collision index the block's original has); the selected cells get the copies, the shape
    goes onto the copies, and everything else in the level keeps what it had.  A block that nothing else uses is changed in place.  The panel tells how many of the selected blocks are used elsewhere.
  * **off**: the blocks are changed where they are - **everywhere they are used** (the panel warns).
  * The empty block (0) never gets a shape.  A shape number has to exist (0 to the number of shapes - 1; the Collision screen adds more).
  * **Only the collision index of the level you have open gets the new number** (the table that holds the shape numbers of every block); another level that uses the same blocks but has a table of its own keeps its
    numbers, except that the copies get their original's shapes there.  The Collision screen's note about shared files applies.
* **Fill the selected cells with the block** (the block, flips and solidity of the brush) and **Clear the selected cells** (the empty block, no solidity).  Every action is one undo step.

**The collision view** (layout, chunks and blocks screens) is drawn like SonLVL draws it: flat silhouettes - **white** = solid from the top only, **yellow** = solid from the
left, right and bottom only, **black** = solid all around - and **stripes** where the block has a shape on this path but the chunk has its solid bits switched off for that path, so
Sonic walks through it.  Pick path 1 or path 2; the legend on the screen says the same.

**Keys** (typing in a box never triggers them):

| | |
|---|---|
| everywhere | Ctrl+Z undo, Ctrl+Y or Ctrl+Shift+Z redo, Ctrl+S save |
| Layout | P paint, I pick, F fill, S select, **R rings**, G grid, `[` `]` previous / next chunk, Delete clears the selection, Esc, Ctrl+C / X / V.  Ring tool: Delete / Backspace deletes, Esc selects nothing, arrows nudge |
| Chunks | B paint blocks, S solidity only, **M select cells**, I pick, H / V flip, `[` `]` previous / next block, `,` `.` previous / next chunk.  Select tool: Shift / Ctrl (Cmd) with the rubber band adds / removes cells, Esc selects nothing (also while dragging), Ctrl+A all 64 cells (**only with the Select tool**: elsewhere Ctrl+A is left to the browser), right button picks the block under the mouse |
| Blocks | 1-4 corner, H / V flip, P priority, `[` `]` previous / next tile |
| Tiles | P pencil, E eraser, F fill, I pick, H / V flip, R turn, 0-9 and A-F colour, arrows shift the picture, `[` `]` previous / next tile |
| Collision | A assign mode, 1 / 2 / 3 path, `[` `]` previous / next shape |
| Palettes | Left / Right walk through the colours of a line, Up / Down through the lines, Page Up / Page Down 16 lines |

**Saving** (Ctrl+S or the Save button).  The window lists the files that will be written and the levels that use each of them.  **As soon as it opens it asks the editor's
server what a save would do** (a dry run: nothing is written): which files become `.wide` files and **why**, and whether everything still fits together (every block a chunk
uses exists, every chunk a layer uses exists, every palette line a block of the level uses exists ...).  A save that would make a level **worse** than it is now is
refused, with the reason, and the Save button stays grey; problems the original files already have do not stop you (the hack's Act 2 layout points at chunk 303 of 250).
Your files go to `data_custom/` with **the same name and format as in `data/`** when they fit the console (`data_custom/avz/Tiles.bin` is KosinskiM compressed like the original) and
as `.wide` files when they do not (see "No more Mega Drive limits"); the file that was there before is kept as `<name>.previous`, and **`data/` is never changed**.  The FGF / BGB settings (scroll bands included) and the foreground's white-shape settings of all
levels are one small text file, `data_custom/layers.json`.  A `README.txt` in `data_custom/` says the same.

* **The game reads `data_custom/` first** and says `Using your edited level files from data_custom/: ...` when it starts.  The files have to fit together:
  if they do not (a chunk that uses a block that is not there ...) the game ignores **all** of them, starts with the originals and prints why.
* **Going back**: "Go back to the originals..." in the Save window (it asks first; it lists the edited files, `.wide` ones marked) or just delete a file in `data_custom/`.
* **Using your edits in your ROM project / SonLVL**: copy the files over the ones with the same name.  The three collision files
  (`data_custom/collision/`) are `ColArray`, `ColArray2` and `ColCurveMap`.  **A `.wide` file cannot be used there** - the Save window tells you which ones are.

**Limits**: the editor and the game have none at the console's numbers (see "No more Mega Drive limits"); they stop at the sanity caps and at 16 bit positions, and the page says so when you
reach one.  I do not know how big the buffers in your ROM's RAM are (`Block_table`, `Level_layout` ...), so a layout or chunk count that the editor accepts may still be too big for the
**ROM** - if a level has to run in your ROM as well, keep it inside the console's numbers (the Save window shows when a file stops being an ordinary one).

**Things to know**

* **The three collision files are shared by the whole game**: changing a shape changes it in every level that uses it.  The Collision screen says so.
* **Levels share files** (Act 1, its second part and one Act 2 use the same `Tiles.bin` ...): an edit shows in all of them, and the Save window lists them.  **A palette line only has to
  exist for the blocks a level really draws** - Act 1 and Act 2 share a block file but have palettes of their own, so a block that only Act 2 draws may use line 7 while Act 1 has 4 lines.
* **There is no "delete" in the middle of a list** - it would renumber everything after it, and every block, chunk and layout that points there.
  Unused tiles / blocks / chunks are dimmed and "Remove unused at the end" takes them away from the end of the list; or clear one and reuse it.
* **Animated tiles**: the sand (tile `$2F`, 12 tiles) is replaced by pictures from `Sand Showers from AVZUnc.bin` while the game runs.  The page shows the
  placeholder art or any of the 4 pictures ("Animated tiles" at the top); those pictures themselves cannot be edited here.
* **Hex or decimal**: the "Numbers" box at the top.  `$2F` and `0x2F` always mean hex, a bare `2F` or `47` follows the box.
* A whole column or row of a collision shape is written as `+16`, never `-16`: that is what your own files do (the game treats both the same).
* Undo goes back as far as you started (it is not cleared by saving); closing the page throws it away, and the page asks first when something is not saved.

## Writing an object (this is the part to learn Python from)

Every object is a small class in its own file.  For an asm programmer the translation is:

| asm | Python |
|---|---|
| an SST (`x_pos(a0)`, `objoff_34(a0)`) | an instance: `self.x`, `self.turn_timer` - name your own variables |
| `move.l #Routine,(a0)` | `self.code = self.routine` - the next frame runs that method |
| `bset #7,status(a0)` / `btst` | `self.status \|= 0x80` / `if self.status & 0x80:` |
| `move.w d0,x_vel(a0)` wrapping at 16 bits | no wrap: use `s16(value)` when the asm relies on it |
| `jsr ObjectMove` | `self.move()` (16.16 positions: `x_l`; velocities 8.8: `x_vel`) |
| `jsr AnimateSprite` | `self.anim.step()` then `self.frame = self.anim.frame` |
| `MarkObjGone` | `self.check_onscreen()` |
| `Create_New_Sprite` | `self.world.objects.add(Child(...))` (lowest free slot, like the asm) |
| `Obj_Index` entry | `@register(0x1A)` above the class |

The Tonbo's main routine, trimmed (`game/objects/tonbo.py`):

```python
@register(0x1A)
class TonBo(GameObject):
    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/tonbo")       # PNG + JSON
        self.collision_flags = 0x0A                            # enemy, hit box size $A
        self.code = self.init

    def fly(self):
        self.turn_timer -= 1
        if self.turn_timer < 0:                                # turn round
            self.turn_timer = self.turn_delay
            self.x_vel = s16(-self.x_vel)
            self.status ^= 1
        self.anim.step()
        self.swing_up_and_down()                               # the bobbing wave
        self.move()
        self.check_onscreen()                                  # unload when Sonic is far away
```

The object manager (`game/objmanager.py`) creates objects from `Objects.bin` as Sonic comes near, runs them in slot
order (Sonic is slot 0, objects made by objects take the lowest free slot) and the renderer sorts them by `priority`.
Objects that are made of several objects (the Skorp is a body plus six tail pieces, the Flying Worm a head, three balls and a
flame helper) are the best examples of how the asm's "one object makes more objects" turns into Python: start with
`game/objects/skorp.py`.  `tests/object_checks.py` shows how to put Sonic next to any object and run the real game loop
headlessly.

### Turning a picture (stage 8)

An object can turn its picture by any angle while it is drawn.  You do **not** make extra frames for it - the game turns the one
picture it already has:

```python
@register(0x30)
class Spinner(GameObject):
    def __init__(self, world, x, y, subtype=0, flags=0):
        GameObject.__init__(self, world, x, y, subtype, flags)
        self.sheet = world.assets.sheet("objects/spinner")
        self.frame = "spinner"
        self.code = self.spin

    def spin(self):
        self.rotation += 4            # 4 degrees clockwise every frame: one full turn in 90 frames
```

| Name | What it does |
|---|---|
| `self.rotation` | degrees, **clockwise** on the screen (a negative number turns the other way; 360 is no turn; any number is fine, also 3000 or 12.5) |
| `self.rotation_pivot` | `(dx, dy)`: the spot of the picture that stays where it is while it turns, counted from the object's x, y.  `(0, 0)` = the object itself.  A pendulum that hangs from a point 16 pixels above its own origin: `self.rotation_pivot = (0, -16)` |
| `self.rotation_smooth` | `False` (default) keeps hard pixels like the rest of the art; `True` smooths the edges |

* The picture is flipped first (`ST_XFLIP`, `ST_YFLIP` of the object) and turned after that.
* It changes **the picture only**: the hitbox, `solid`, `touch` and everything else the asm does with `x_pos` / `y_pos` stay exactly as they were.  If your
  object should hurt where it points, move its hitbox in code (the asm way) - the turn does not do that for you.
* Angles are rounded to whole degrees, so there are at most 360 turned pictures per frame; each is made the first time it is needed and then
  remembered (`ROTATION_STEP` and `MAX_TURNED` at the top of `engine/sprites.py` are the two knobs: 5.0 would turn in steps of 5 degrees; a sheet forgets all turned pictures
  when it holds 4096).  Day and night pictures (the Sonic 4 boss) are turned separately.
* Anything else that draws a sheet can do the same without an object: `sheet.draw(surface, "frame", x, y, rotation=30, pivot=(0, -16), smooth=True)`
  (`flip_x`, `flip_y` come before them in that call).  `rotation=0` takes exactly the old path, so nothing that does not turn is slower or different.
* `tests/sprite_rotation_checks.py` (11 checks) shows how it was tested: the turned picture is compared with Pillow turning a whole canvas about a point.

## Where things are (read in this order)

| File | What it does | asm equivalent |
|---|---|---|
| `main.py` | window, keys, the 60 Hz loop, **the game modes** (`Game.MODE_TICKS`: the level, the level select, the special stage), `--zone N --act N` / `--level KEY` / `--level-select` / `--list` / `--no-tunnel` | `Game_Mode`, `GameModes` |
| `game/special/stage.py`, `slots.py`, `view.py`, `mode.py`, `data.py` | **the special stage** (stage 15): the rules (Sonic, the maze, the items), the slot machine, the picture, the game mode main.py runs, the reader of `data/ss` | `SpecialStage`, `Obj09`, `S1SS_ShowLayout`, `SS_AniItems`, `Slots_CycleOptions` |
| `engine/enigma.py`, `tools/export_special_stage.py`, `tools/asmdata.py` | the Enigma decompressor, and the exporter that makes `data/ss` from your asm | `EniDec`, `S1SS_Load` |
| `game/levelselect.py` | **the level select**: the list of zones, the cursor, the held-key repeat, the picture; it only turns key presses into a `(Current_zone).w` | the level select game mode |
| `levels.py` | **the zone table** (`ZONES`: the place in the list is the zone number, Arid Valley is 0; 24 zones since stage 11, rows written with `zone_act()` / `flat_zone()`) and the dict of every act - its files, music, start, size, scroll codes, FGF / BGB settings (see "Zones, acts and scroll codes") | `S3KLVL.ini`, `StartLocations_S3K`, `LevelSizeArryForS3K`, `AVZ1BGMInfo`, `Offs_BackgroundEvent` |
| `engine/zones.py` | what the table means: `build_levels` (one `LEVELS` entry per act - and one per section, `avz1s2`, since stage 13: zone key + act number, with `zone`, `act`), the checks of the table, `find_zone`, the listing of `--list`, and **`(Current_zone).w`**: `zone_word`, `split_zone_word`, `level_for_word` | the zone pointer tables, `Current_ZoneAndAct` |
| `game/world.py` | **one frame of the game** in order, level restart, snapshots (`clone`) | `Level_MainLoop` |
| `game/sonic.py` + `sonic_ground/air/anim.py` | the player | `ObjSonic.asm` |
| `game/sonic_tunnel.py` | the **tunnel Sonic** of Arid Valley act 2 (stage 14): rises 2 pixels a frame, follows a wall; a mixin of `Sonic`, switched on by `tunnel_start=` | `Obj_SonicinTunnel`, `TunnelSonicAction` |
| `engine/collision.py` | floor / wall / ceiling sensors | `FindFloor`, `DoAnglePos`, ... |
| `game/solid.py`, `game/touch.py` | standing on / bumping into objects; enemy / hurt / item overlap | `SolidObject`, `TouchResponse` |
| `game/objmanager.py` | when objects exist (rooms, the $110 distance, the room table that grows with a tall level), slot order | `SpriteLayoutprocess`, `Process_Sprites` |
| `game/objbase.py`, `game/objects/*.py` | the object base class; one file per object (`common.py` holds what several share: multi-part drawing, debris) | `Obj_Index` + each `Obj_*` |
| `game/rings.py`, `game/camera.py`, `game/render.py` | rings, camera, drawing (and the white shape of things behind a layer, `Renderer._silhouette`) | `RingsManager`, `ScrollHoriz`, `Draw_Sprite` |
| `engine/sprites.py`, `engine/assets.py` | PNG sheets + animations (and `sheet.draw(..., rotation=)`, the turning of pictures) | `AnimateSprite`, DPLC |
| `engine/kosinski.py` | KosinskiM reading (`Tiles.bin`) - and writing, for the level editor | `KosDec` |
| `engine/level.py`, `engine/graphics.py` | the level data from stage 1 (`engine/level.py` also WRITES the files, for the level editor, reads `data_custom/` first - `.wide` files before ordinary ones - and checks that a set of files fits together; it reads and writes the object file: 8 bytes per object) | `Load_Level` |
| `engine/background.py` | **the scroll codes**: `AvzBackground` (17 bands, the clouds, 3/16 of the camera's height), `AvzIndoorBackground` (the indoor half of the same routine), `LockedBackground`, `DriftBackground` (an example), the registry (`@register_background`) and `ScrollCodes`, the table of one stage - see "The background scroll" | `SwScrl_AVZ`, `AVZBackgroundInit` |
| `engine/wide.py` | the **`.wide` file formats** (no more Mega Drive limits) and the rules for when a level file has to be one: `tile_number(word)`, `block_number(word)`, `tile_line(word)`, `*_reasons(...)` | - |
| `engine/layers.py` | the **FGF and BGB layers**: their settings (defaults, `levels.py`, `data_custom/layers.json`), the scroll maths, the scroll **bands** and the white-shape settings of FGF and the foreground | `SwScrl_AVZ` |
| `engine/tileanim.py` | the animated sand: which of its pictures shows at which frame | `Animated_AVZ`, `Dynamic_Normal` |
| `game/sound.py`, `audio/ids.py` | what the game says to the sound driver, and the name of every sound | `PlaySfx`, `PlaySound`, `PlayGameMusic` |
| `audio/smps.py`, `ym2612.py`, `psg.py`, `mixer.py`, `player.py` | the sound driver, the chips, the speakers (see "The sound") | `s1.sounddriver.asm`, `MegaPCM.asm` |
| `audio/asmsource.py`, `audio/smps_asm.py`, `audio/data.py` | **your asm music** (stage 13): reads `SoundDriver/` - the tables, the includes, the names, the drums - and assembles the smps2asm songs and effects; `data.py` picks "asm" or the saved copy and keeps the notes about what was wrong | `s1.sounddriver.asm`, `_smps2asm_inc.asm` |
| `audio/mp3_channels.py`, `clips.py`, `underwater.py` | the 4 + 3 MP3 channels with their shared clock, reading sound files, the underwater filter (see "The MP3 channels") | - |
| `game/debug.py` | the debug mode (and the sound test) | - |
| `tools/` | exporters (asm project -> PNG sheets, -> `assets/audio`), a whole-level PNG renderer, `render_song.py`, `check_audio_file.py`, `make_demo_audio.py`, **`show_objects.py`** (a list of what is inside an `Objects.bin`), **`fix_objects.py`** (rescues a file of stage 9 / 9b), **`make_zone.py`** (writes the folder of a zone: every file the editors and the game read; stage 11, it replaced `make_sandbox.py`) | - |
| `tools/sprite_importer.py`, `tools/sprite_importer/` | the sprite importer: the small local server (Python) and its page (HTML / JavaScript, one file per step: `view_pictures.js`, `view_frames.js`, `view_anims.js`, `view_save.js`) | - |
| `tools/level_editor.py`, `tools/level_editor/` | the level editor: the small local server (reads and writes the level files, checks they fit together, says what a save would do) and its page (HTML / JavaScript: `model.js` data, `render.js` / `gfx.js` pictures, `ops.js` edits, `history.js` undo, `collision.js` / `collview.js` shapes, `quantize.js` picture import, `chunk_import.js` picture -> chunks, `export_png.js` a whole layer as a PNG file (stage 11), `cell_selection.js` the Select tool's rectangles, `layout_rings.js` and `layout_settings.js` for the rings tool and the FGF / BGB settings, and one `view_*.js` per screen) | `SonLVL` |
| `data_custom/` | your edited level files, made by the level editor, same names as in `data/` (or with `.wide` added when they are too big for the old format), and `layers.json` (the FGF / BGB settings, their bands, the white-shape settings); read first by `engine/level.py` | - |
| `assets_custom/` | your own sheets, made by the importer, and your own sounds (`assets_custom/mp3/`); used instead of the file of the same name in `assets/` | - |
| `tests/` | the checks below (`physics_trace.py` is the tool that proved stages 8 and 9 changed no physics, see below; `layer_model.py` is a second, plain-Python version of the layer maths the tests compare the game with; `objformat_checks.py` (rewritten in stage 10: the editor's layout), `silhouette_checks.py` and `band_checks.py` are the stage 9 suites, `zone_checks.py` the stage 9b one, rewritten in stage 10 for the zone table and extended in stage 11 to the 24 zones and their folders; `leveledit_zones_png_checks.py` (stage 11) drives the zone box and the PNG export in a browser; **`levelselect_checks.py` (stage 12) tests the level select and the game modes, `levelselect_sound_run.py` plays them with the real audio process**) | - |

Every function says which asm routine it came from.  Positions in the debug view are in hex, like in a debugger.

## How I know it works - and what I could not test

`python tests/object_checks.py`, `python tests/debug_checks.py`, `python tests/loader_checks.py` (need Pillow),
`python tests/audio_checks.py`, `python tests/sound_checks.py` and `python tests/mp3_checks.py` (need numpy), `python tests/fuzz_run.py 700 --sound` and
`python tests/record_run.py`; for stage 8 `python tests/wide_checks.py` and `python tests/sprite_rotation_checks.py` (Pillow) and `python tests/physics_trace.py` (below); for stage 9 `python tests/silhouette_checks.py` and `python tests/band_checks.py` (Pillow + numpy); for stage 10 `python tests/objformat_checks.py` (Pillow; it also runs the real
`load_layout` and `save_file` of your `ObjEditorFinal.py` when it finds the file - next to the project, in `tools/`, or named by `OBJ_EDITOR=path`) and `python tests/zone_checks.py`; for stage 12 `python tests/levelselect_checks.py` (Pillow + numpy) and `python tests/levelselect_sound_run.py` (numpy; about 12 seconds, it listens to a real clock);
for stage 13 `python tests/section_checks.py`, `python tests/sandworm_checks.py` and `python tests/asm_music_checks.py` (Pillow + numpy; each takes about 12 seconds or less);
for stage 14 `python tests/act2_checks.py` and `python tests/act2_fuzz_run.py` (Pillow + numpy; a few seconds each);
for stage 15 `python tests/specialstage_checks.py [part of a name]` (Pillow + numpy; 53 checks, about 50 seconds; `--golden` prints the numbers of its recorded rounds, and the exporter check needs `CONQUEST_SRC` to name your Conquest folder - without it that one check says SKIPPED);
for the level editor `python tests/leveledit_checks.py` (Pillow), `python tests/leveledit_js_checks.py` (Node.js + Pillow) and
`python tests/leveledit_browser_checks.py` (Playwright + a browser + Pillow; each says SKIPPED without its tool); for the sprite importer `python tests/importer_checks.py` (Pillow), `python tests/importer_js_checks.py` (needs Node.js; says
SKIPPED without it) and `python tests/importer_browser_checks.py` (needs Playwright with a browser; says SKIPPED without it).  Stage 10 ran as one full run after the last code change, **one suite at a time**, and all of them passed: object 154, debug, loader 5, **objformat 16, zone 24**, band 17, silhouette 21, wide 19, sprite rotation 11, audio 32, sound 32, mp3 35, level editor 11 + 65 + 28, importer 15 + 9 + 13, the random-input run (146 starts, 102,200 frames, 0 runs crashed, with the sound driver) and the sound recording of the real game loop (1,730 frames, 0 underruns); plus the physics comparison with the stage 9b zip (15,000 frames in 10 places, the two result files byte for byte identical).  (After that run I changed only comments, docstrings and text files, and ran the object, debug, loader, objformat and zone suites once more on the final zip, extracted into an empty folder.)

Stage 15 ran as one full run - **one suite at a time, with `OBJ_EDITOR` set to the `ObjEditorFinal.py` you uploaded** - on the files of the project folder the zip was made from.  Three suites were red in that run for reasons that came with this stage (the sound suite did not know the 11 new sound names, the level-select suite expected two game modes, the zone suite expected no folder but the zones' in `data/`); I changed their numbers (they are in the list of changed files) and ran those three again on the final files, together with the special stage's own suite, and **all of them passed**: **special stage 53**, section 20, sandworm 13, act 2 20, asm music 14, level select 19, zone 27, objformat 16, object 154, debug, loader, wide, sprite rotation 11, silhouette 21, band 17, audio 32, sound 32, mp3 35, level editor 11 + its JavaScript suite + 28 in a browser, zone box and PNG export 6, importer 15 + its JavaScript suite + 15 in a browser, the sound recording of the real game loop (2,184 frames, 0 underruns), the level select with the real audio process (a 7.44 second recording, 0 underruns), the random-input run (146 starts, 102,200 frames, 0 crashed, with the sound driver: peak 29,379 of 32,767), and the physics comparison with your stage 9b zip (`--compare`: 15,000 frames in 10 places, **IDENTICAL**; the result file of this build has the same md5 as the recorded one).  After that run I only wrote README.md, CLAUDE.md and the notes file.

Stage 14 ran as one full run - **one suite at a time, with `OBJ_EDITOR` set to the `ObjEditorFinal.py` you uploaded** - on the files of the project folder the zip was made from, and all of them passed: **act 2 20**, sandworm 13, section 20, asm music 14, level select 19, zone 27, objformat 16, object 154, debug, loader 5, wide 19, sprite rotation 11, silhouette 21, band 17, audio 32, sound 32, mp3 35, level editor 11 + 66 + 28, zone box and PNG export 6, importer 15 + 9 + 15, the random-input run (146 starts, 102,200 frames, 0 runs crashed, with the sound driver: peak 29,379 of 32,767), the sound recording of the real game loop (1,759 frames, 0 underruns), the level select with the real audio process (a 7.6 second recording, 0 underruns), and the physics comparison with the stage 9b zip (`--compare`: 15,000 frames in 10 places, "IDENTICAL", picture fingerprints included; the result file has the same md5 as the recorded one).  **It was the second full run of this stage**: the first ran on the same code before the `--no-tunnel` switch existed, and everything ran again after `main.py` changed.  After the second run I only wrote `README.md`, `CLAUDE.md` and `UPDATE_NOTES_stage14.txt` and added `tests/act2_fuzz_run.py`; the files of the zip are compared with the tested folder one by one.  `tests/act2_fuzz_run.py` (new; 30 starts, 63,000 frames, 0 crashed) plays Act 2 itself with random buttons - the older random-input run only plays the places of Act 1's objects, so it never met the loop, the tunnel, the wire or the boss.

Stage 13 ran as one full run - **one suite at a time, with `OBJ_EDITOR` set to the `ObjEditorFinal.py` you uploaded** - on the files of the zip, extracted into an empty folder, and all of them passed: **section 20, sandworm 13, asm music 14**, level select 19, level select with the real audio process 1 (a 7.6 second recording, 0 underruns), zone 27, objformat 16, object 154, debug, loader 5, wide 19, sprite rotation 11, silhouette 21, band 17, audio 32, sound 32, mp3 35, level editor 11 + 66 + 28, zone box and PNG export 6, importer 15 + 9 + 15, the random-input run (146 starts, 102,200 frames, 0 runs crashed, with the sound driver: peak 29,379 of 32,767, every block the right size), the sound recording of the real game loop (2,027 frames, 0 underruns), and the physics comparison with the stage 9b zip (`--compare`: 15,000 frames in 10 places, "IDENTICAL", picture fingerprints included; the two result files have the same md5).  **It was the second full run.**  The first one, on the same stage, stopped at two suites: the browser test of the sprite importer failed 3 of its 13 checks (a real bug of mine - the importer did not know the cave pictures; see "The cave (stage 13)" in the importer part), and the audio suite hung, because two sound tests (audio and mp3) waited for the player's first message to be "ready" while the player now says which music library it loaded first (the player was right; the tests read both messages in order now and cannot hang any more).  Everything ran again from a new copy after the fixes.  (After that I changed only `README.md` and `UPDATE_NOTES_stage13.txt`; every other file of the zip - `CLAUDE.md` included - is byte for byte the one that was tested; I compared them file by file.)

Stage 12 ran as one full run - **one suite at a time, with `OBJ_EDITOR` set to the `ObjEditorFinal.py` you uploaded** - on the files of the zip, extracted into an empty folder, and all of them passed: **level select 19, level select with the real audio process 1**, zone 27, objformat 16, object 154, debug, loader 5, wide 19, sprite rotation 11, silhouette 21, band 17, audio 32, sound 32, mp3 35, level editor 11 + 66 + 28, zone box and PNG export 6, importer 15 + 9 + 13, the random-input run (146 starts, 102,200 frames, 0 runs crashed, with the sound driver), the sound recording of the real game loop (0 underruns), and the physics comparison with the stage 9b zip (`--compare`: 15,000 frames in 10 places, "IDENTICAL", picture fingerprints included; the two result files have the same md5).

Stage 11 ran as one full run after the last code change - **one suite at a time, with `OBJ_EDITOR` set to the `ObjEditorFinal.py` you uploaded** - and all of them passed: object 154, debug, loader 5, wide 19, sprite rotation 11, silhouette 21, band 17, audio 32, sound 32, mp3 35, **objformat 16, zone 27**, level editor 11 + 66 + 28, **zone box and PNG export 6**, importer 15 + 9 + 13, the random-input run (146 starts, 102,200 frames, 0 runs crashed, with the sound driver),
the sound recording of the real game loop (2,181 frames, 0 underruns), and the physics comparison with the stage 9b zip (`--compare`: 15,000 frames in 10 places, "IDENTICAL", picture fingerprints included; the result file of this build is byte for byte the file recorded from the stage 9b zip).  (Afterwards I changed `tests/zone_checks.py` so that it also runs your real editor code on every zone's file when it can find `ObjEditorFinal.py`, and ran the zone and object-format suites again.)
(The audio check "player in a real second process" listens to a real clock, so it can report one underrun when
the computer is busy with something else - it did once, while two other test jobs were running, and passed when run alone.)

* **Stage 15 - the special stage: one new suite (53 checks), and three older suites that had to learn about it.**  *`tests/specialstage_checks.py` (53 checks, about 50 seconds; the game runs against my Pillow stand-in for Pygame):* **the data** - six mazes of 64 x 64 cells with only cell values the item table knows, emerald *n* in maze *n*, GOAL blocks, a free start place; the start and cage places; the exporter makes `data/ss` byte for byte from your asm again (needs `CONQUEST_SRC`, otherwise that one check says SKIPPED); the arctangent table of `Tails.asm` is `misc/angles.bin`; the reels' first picture is in the tile table on top of the level's own art.  **Sonic and the maze, one rule at a time with the asm's numbers** - walking and braking, the jump (and no second jump in the air), gravity at every quarter turn, landing and standing on a floor, walls, which of the 256 cell values are solid, the ring's exact sparkle, the 50th / 100th / 200th / 999th ring, 1UPs, emeralds, GOAL (155 / 157 frames), the ghost block and its switch, UP / DOWN / R blocks with their 30-frame cooldowns, bumpers in four directions, glass (the exact picture of every frame), the limit of 32 animation slots, the sliding wall colours, the 22-frame fade, `Pal_AddColor`, the clouds, the machine picture's 32-pixel steps, and the cage's hold (the maze turns exactly 16 times as fast).  **A second, literal version of Sonic's code** (Obj09, the items, the animation, the exit) written as close to the 68000 text as I could - word and long sizes, wrap-around, the asm's addresses - and run next to the real code frame by frame: 102 runs of up to 700 frames in all six mazes (about 61,000 frames), every kind of item and sound met, the same result every frame; a deliberate change of one number in the real code is found by it.  It finds sign, wrap-around and rounding mistakes; it cannot find a place where I misread your asm the same way both times (I also read the movement, items, animation, exit and machine code against `s2.asm` line by line twice; the second reading found no mismatch).  **The slot machine** - the pay for all 512 combinations of pictures, the machine's first 4 frames, the catch window (-$18 ... +$17), 40 whole rounds (the states $C, $10, $18; rings after = rings before + the pay; let go on a lined-up maze with speed (sin, cos) x 4), the pictures in the windows are the ones the pay is worked out from, all 256 dice values (the first 74 give the table's results exactly), the flying rings and spikes (26 / 30 frames, one on every odd frame, the angle moving on by $89 / $90), exactly 100 spikes, a cage that is not idle does not start the machine, no more than 16 flying; and **six whole rounds recorded frame by frame** (every variable of the machine, the cage, the flyers, Sonic and the picture queue) - that last check only says "the same as before", it cannot say the first run was right, but any change to the machine shows up in it.  **The game around it** - the picture is a full screen, fades in and changes when the maze turns, all six mazes start / run / draw; the cave door starts the stage with the player's rings, lives and continues and gets them back (and the dice seed), with the notice and the level song; the cave's own two doors, walked into at their real places (`$FE` at ($149F, $3F2) opens the stage, `$FF` at ($1420, $6F0) says END OF THE DEMO); Enter pauses; a collected emerald is out of the maze the next time; `--special-stage`; a missing `data/ss` is said and the door gives Sonic back; and a random-input run of the real game loop with sound (6 mazes x 2 seeds x 1,000 frames).  *Older suites that changed:* `sound_checks.py` (the 11 new names and `play_name("...")` calls), `levelselect_checks.py` (three game modes), `section_checks.py` (door `$FE` is a game mode now, no longer "nowhere to go").  **I broke the new code on purpose 56 ways** (one change each, in a scratch copy, then all the checks of the stage had to go red; I ran the lists again on the final files): **55 made a check fail**, the other one changes nothing (`>=` against `>` where both give 0 at the boundary).  **The first round caught only 20 of 43** - Sonic's numbers were well covered but the slot machine's constants (reel speed, number of spikes, the angle step of the thrown rings, the cage's turn speed, ...) were not; I wrote exact checks for the 23 that got through, and that is where the exact-number checks above come from.  **That round also found one real mistake**: the machine's first reel pictures were put into the tile table BEFORE the level's own art, which wiped them out - the ROM does it the other way round (`s2.asm` 13590) - fixed, with a check.  An earlier run had found that a missing `data/ss/special.json` would have crashed the cave door (an exception nothing caught) instead of giving Sonic back - fixed.

* **Stage 14 - Act 2: one new suite (20 checks), one new random-input run, and four older suites that had to learn about Act 2.**  *`tests/act2_checks.py` (20 checks, about 2 seconds; the game runs against my Pillow stand-in for Pygame):* the table entry (second act of zone 0, its own files, `MusicAVZ2`, a loop of `$800`; act 1 has no loop); 8 bad `wrap_height` and 8 bad `tunnel_start` values are refused, each with its reason; **the loop** - the collision reads round the seam, the foreground, rings and objects are drawn round it, and the camera goes round it (1,250 frames, Sonic stays exactly `$60` below the camera's top through the seam); **the tunnel Sonic** - 2 pixels a frame, a round of 1024 frames, the walls (LEFT, RIGHT, LEFT beats RIGHT, the first move of `$C0`, the probe of `$10`), no touch response, nothing hurts him; **the spring that holds him at y `$480`, named KNOWN BEHAVIOUR** (a pin on what the port does, not a rule of the original); **`--no-tunnel`** (the ordinary Sonic in free-fly, F lands him, a death restarts him as an ordinary Sonic, the table and the other levels are not touched); **the hang line** - taken at the exact limits (`x - $116`, `y - $66`, `x + $196`) and not a pixel outside, 2 pixels a frame, a new picture every 5 frames, letting go; **the camera's lowest place** creeping to `$348`; **the worm** - it starts when Sonic comes near and shuts the camera in, the HUD slides out, the tower (5 balls, head, jaw, Eggman), the jaw's two balls every 135 frames and **their speeds against the asm's formula**, two hits break a ball and the worm sinks, throws a bomb, jumps `$1A0` and comes up, 8 head hits end it and the notice comes, the hit flash; `RandomNumber` against an independent copy of the asm routine.  *The older suites:* `levelselect_checks.py` (19) counts 27 levels and walks the new stop of Arid Valley's Right key; `zone_checks.py` (27) knows Act 2's 38 objects, its start in the tunnel and its 10 missing chunks; `section_checks.py` (20) follows `ACT 1 -> ACT 1 SEC 2 -> ACT 2`; `sound_checks.py` (32) knows the three boss sounds.  **I broke the new code on purpose, one change at a time in a scratch copy, 36 ways** (the tunnel's numbers and walls, the loop, the camera, the hang line's limits, the worm's numbers, the jaw's aim and speed, the random number, the sound ids, the `--no-tunnel` switch): **35 made a check fail.**  The 36th changes nothing (the jaw adds 16 to a counter after the second ball, and nothing reads it again).  **One was not caught at first** - changing the speed of the jaw's balls - because the jaw check did not look at their speeds; it does now (it makes the first pair and compares both speeds with the formula, using the places the jaw and Sonic had when each ball was made), and that change and three like it are caught.

* **Stage 13 - the cave and the asm music: three new suites (20 + 13 + 14 = 47 checks), four older suites that had to learn about sections, and the two importer suites that had to learn about the cave pictures.**  *`tests/section_checks.py` (20 checks, about 12 seconds; the game runs against my Pillow stand-in for Pygame):* a section is the act with the lines of its entry put over it and gets a level of its own (`avz1s2`: after its act, the same zone and act number, a name of its own wins); 7 kinds of bad `sections=` entry are refused, each with its reason; Arid Valley's act 1 has the cave (layout, objects, rings, palette, start, death line, indoor background) and the two test copies of the act have none; `Level.for_section` makes a new level of the cave (51 objects, the act has 146); a layout that names chunks the chunk table does not have is padded and the level says so (Act 2's layout does that); **the door** - UP in front of it, the cave starts 62 - 64 frames later, lives and score stay, rings, time and frame start again, every object that comes from a file comes from the cave's file, the door is gone; the cave's own colours, background and songs, and **the outdoor song coming back after a power-up inside the cave** (what the asm does); **the death line, exactly** (alive on y $818, dead one pixel below it, the restart stays in the cave and costs a life); a rewind across the door brings the desert and its picture back; **the cave entered through the door plays exactly like the cave started from the level select** (400 frames, then Sonic put next to the worms, the button and the trap door, the whole state compared frame by frame); Ctrl+S in the cave writes `Objects1.1.edited.bin` and leaves `Objects.edited.bin` alone; the doors that have nowhere to go ($FF, $FE, a section the level does not have) give Sonic back, say why on the screen, and take him again only after UP was let go; the level select lists `ACT 1 SEC 2` and Start plays it; L in the cave opens the list on it; all 17 `.cave.png` sheets have the frames of their day picture, and **every theme draws the file of its own theme**; the button (what it writes into the trap door's entry, its own entry becoming $FF, the sound), the trap door (a wall until the button was pressed, then 42 frames of swinging with the angle bytes and the balls' places of the asm) and the zip line (the frames of grab, carry, break-up and delete, four pieces of debris).  *`tests/sandworm_checks.py` (13 checks):* four worms in the cave, a head makes five balls and eight puffs; the timetable of the asm (128 frames, jump, 64 frames, turn round ...); the jump pops 96 pixels sideways, flies 130 and comes down to the same height (speeds, gravity, frame counts); only the flying head and the balls have a collision box; the head pops when rolled into and its balls fall apart (the debris speeds are exact); a ball hurts even when rolled into, the head hurts when walked into; nothing can be touched while the worm waits; $128 (296) pixels away sideways the head is removed and comes back waiting at the place the FILE says; the puffs wait as many frames as they are pixels away, rise 8 and sink 8; three splashes at the start and the end of the jump; every picture the worm uses is in the day, night and cave sheet; **the priorities of the asm** ($180 for head and balls, $100 for puffs, $200 for splashes, seen in the draw order) and **no white shape behind the sand** (0 pure-white pixels around the head in three frames).  *`tests/asm_music_checks.py` (14 checks):* **every song, sound effect, drum, the SEGA chant, slot and title from the asm files equals the saved copy byte for byte**; a song with no `_Name` line is listed by its label; the songs of the new sections exist; reading only the names is quick and finds the same titles; **a song changed in asm is the song that plays** (an octave up, the pitch measured at the driver's output); a song that does not assemble, a missing file, a missing drum and an unusable folder are each named and replaced by the saved copy of that song; `exported` never touches the asm folder; the folder may have any name and the project folder itself works; Windows files (CRLF line ends, byte order mark) work; the player says where the songs came from and what went wrong; **the saved copy in `assets/audio` matches the shipped asm** (a test runs `tools/export_audio.py` on it); `config.py` and `main.py` pass the settings.  *The older suites:* `levelselect_checks.py` (19) counts acts and levels now, spells `ACT 1 SEC 2`, shows the arrows when a zone has more than one stage and reaches all 26 levels with the keys a person uses; `zone_checks.py` (27) is the zone table; `leveledit_checks.py` (11) and `leveledit_js_checks.py` (66) had two numbers that were true only while the cave was not a level (one playable level in Arid Valley's zone; the chunk count of Act 2's art set - the game pads it to 304, the file has 250) and now expect the cave; the editor itself did not change.
  **I broke the new code on purpose in 41 different ways** (one change each, in a scratch copy, then the suite for that part had to go red; I ran the lists again on the final files): **39 made a check fail**.  2 did not and cannot: one set a title that is set again right after it, the other changed an integer division into one that gives the same number.  **The first round found three checks that were too weak** and I made them exact: the zip line's numbers (a speed cap that was never reached), the cave's death line (the check only pushed Sonic far below it) and the worm's debris speeds (an `or` that was always true); three things nobody tested at all got checks (the priorities, the white-shape trick, the title fallback to the label).  **The tests also found a real bug of mine** - with the cave playable, Ctrl+S in the debug mode would have written the cave's objects over your saved `Objects.edited.bin` (fixed; the file is named after the level's own object file now).  **The importer's cave pictures were broken on purpose in 17 more ways** (the page's code, the server's checks, the game's loader; one change each in a scratch copy): **all 17 made a check fail** - but 2 of them only after I made a check stricter, because the first version of the test let them through (a revert that left the cave picture behind, and a loader that accepted a missing cave picture without saying so; the messages the loader gives are checked word for word now).  **The full run found a second real bug of mine** - the sprite importer wrote the day and night pictures of a re-drawn sheet but not its cave picture, so the game would have refused your sheet (fixed, with the cave cases in `importer_checks.py` and `importer_browser_checks.py`: the round trip of all 28 sheets compares the cave pictures, a re-drawn frame, the variants, "put the game's picture back", and a sheet with no cave pictures).
* **Stage 12 - the level select: 19 checks** (`tests/levelselect_checks.py`, about 12 seconds; the game runs against my Pillow stand-in for Pygame, and the sound player is a spy that keeps what the game sends it).  *The word:* `zone_word` / `split_zone_word` / `level_for_word` give `$0000`, `$0201`, `$1700`, `$FFFF` for the zone high byte / act low byte layout and take only the low 16 bits; each of the 25 levels has its own word and finds its level again; a word the table has no level for (zone 24, zone 255, act 3 of a one-act zone, act 2 of the sandbox) gives None; 8 wrong arguments are refused; `world.zone_and_act` is the word of every level at its start.  *The list:* one press moves one zone; a held direction moves at frame 0 and then at 18, 21, 24 ... (15 zones in 60 frames); Up and Down together do nothing; W / S = Up / Down; it goes round both ways and the cursor is on the screen for 2 laps down and 1 up; PageUp / PageDown stop at the ends, Home / End jump; Left / Right and A / D change the act and go round, a one-act zone ignores them, and every zone remembers its act; Enter, Space, Z, X and C each choose once per press (holding does not choose again); a button or direction that was down when the list opened is not a press; the direction keys alone never choose; tables of 1, 3, 24, 60 and 300 zones work (300 are cut at 256, the zone number is one byte).  *The picture, at 400 and 320 pixels wide:* the title, and for every row on the screen its number, its name and its act are compared with what the pixel font alone draws on that colour (so the colours of a chosen and a not chosen row are checked too); the cursor bar covers exactly the 9 lines of the cursor row, for all 24 cursor positions; the `CURRENT_ZONE = $0201    LEVEL ACTS2` line and the two help lines; the scroll bar's thumb is at the top, then at the bottom, and a list that fits has none; a name that is too long is cut with two dots and leaves the gap before the act column empty.  *The modes:* a game with no flag starts in mode 0 with the word `$0000` and runs; `--level-select`, the config line (also a `config.py` without it) and `--zone` / `--act` / `--level` do what the table above says; every level knows its word when it starts; with the flag the list opens on the level asked for (4 levels tried), the world waits for 40 frames, the title says "Level select" and the sound player was told to stop all sound; **Start loads the level the word means and it is a fresh game** (name, window title, zone, act, frame 0, Sonic at the level's start, 3 lives, 0 points, 0 rings, debug off, no pause), and it runs; the title of all 25 levels is that level's own name (25 different names); all 25 levels are reached from the list with the keys a person uses (Home, Down, Right, Enter), run for 20 frames, drawn, and L goes back each time; **a level started from the list plays like one started from the command line**: after Arid Valley with 77 rings, 1 life and 12340 points, the next level (alpha1) runs 150 frames with the same buttons and ends every frame in the same state as a fresh alpha1 (Sonic's position, speeds and status, the camera, rings, score, lives, the number of objects), and Arid Valley again does the same for 120 frames; L opens the list on the level you were in, lifts a pause first (the sound player gets "unpause", then "stop all sound"), freezes the world and works with the debug mode on (and does nothing while the debug mode's F8 sound panel is open, which takes the keys); F11, Esc and the window's close box work in the list; the window is exactly the list picture scaled, with nothing of the debug overlay; the list sends nothing to the sound player for 60 frames and the level chosen sends the same song commands a fresh game of it sends; a jump button still held when the level starts is held and never pressed for Sonic (on each of the first 4 frames), and a jump button held while L is pressed does not choose at once; a word with no level gives a message and changes nothing; the names of your own art and level files are said once per level and the art once.  *`tests/levelselect_sound_run.py` (1 check, the real chain to a WAV file):* a level (3 s of its song), L, the list (2 s), 4 x Down, Enter, the new level (3 s): the recording has **one stretch of silence as long as the list was open** (within 0.8 s), loud before it and loud after it, 0 underruns.  *I broke it on purpose:* 31 one-change breakages of the level select code (28 of the first 30 were caught at the first try; the other two were a line that did nothing and a line that repeated another, I removed both and made the held-button check stricter, and then all 30 were caught; the 31st, L read before the debug mode, is caught by the F8-panel part of the L check), and the sound run in two ways (the list not stopping the music: no silence at all; the new level's song thrown away: the silence goes on to the end of the recording).  The script that makes the breakages is not in the zip.
* **Stage 11 - the zones and the PNG export.**  *`tests/zone_checks.py` (27 checks; the zone part):* the table has 24 zones and makes 25 levels; **every zone reads `data/<its key>/` and no zone reads another's folder** (24 folders, each with its `S3KLVL.ini` and the 10 files of Arid Valley's act 1); the 21 flat zones are 64 x 8 chunks with no objects and ten rings, the same bytes in all of them, and the camera limit is the floor's width;
  `tools/make_zone.py` (a flat zone, a copy of a level, the same folder twice: refused, then `--force`; 7 refusals; the zone number it says is the next free one); every one of the 25 levels loads and runs (Sonic lands on the floor of the flat ones) and **its `Objects.bin` is read by your editor's code** - my line-for-line copy of your `load_layout` always, and **your real `ObjEditorFinal.py` too** when the test finds the file
  (next to the project, in `tools/`, or `OBJ_EDITOR=path`; without it the line says SKIPPED instead of claiming it ran); a new zone made with the tool plus one row at the end of `ZONES` becomes zone 24, loads from its folder, `--zone` finds it, and Ctrl+S writes beside its own `Objects.bin`; and the editor's server lists the 24 zones in the order of `levels.py` and finds each level that has files of its own (24 of the 25: act 2 of the `acts` zone shares act 1's files) in exactly one zone, with no problem in the files of any new zone.
  *`tests/leveledit_js_checks.mjs` (1 new check, 66 in all) - the PNG writer in Node:* the CRC-32 check value ($CBF43926), the file name, the size of the picture, and a layer of 3 x 2 chunks (one chunk number the level does not have) made opaque and see-through, unpacked with Node's `zlib` and compared pixel by pixel, every chunk's CRC checked, one progress call per row of chunks.
  *`tests/leveledit_zones_png_checks.py` (6 checks, Chromium):* the zone box lists the 24 zones in order with `$` numbers (and decimal ones) and **each zone opens with the tile, chunk, ring and layout counts the game reads from the same files**; a zone with an unsaved edit cannot be left, and after the undo another zone opens with its own layout; a save writes `data_custom/<zone>/` of the open zone only (the game reads each, the others and `data/` are unchanged);
  **the PNG of Arid Valley's whole foreground (19968 x 3072) equals the game's own picture pixel for pixel** (made with `tools/render_level_png.py`'s chunk pictures and numpy, compared one row of chunks at a time with a PNG reader that needs only `zlib`; Pillow opens the file and its pixels equal `render_level_png`'s picture of the layer) - opaque, see-through, with the sand-animation picture, and for a flat zone; the picture contains an unsaved edit and leaves a chunk number the level lacks empty, saves no level file, and works for the background and an added FGF layer;
  and a layer of 256 x 72 chunks (32768 x 9216 pixels = 302 million, more than a browser canvas holds) comes out as a valid PNG equal to the game's pictures in every row.  The 5 deliberate breakages are listed in "Checked" at the top.
* **Stage 10 - the object file, checked against your editor: 16 checks** (`tests/objformat_checks.py`, written again).  *The layout:* 8-byte entries (x word, y word, object number x 4, subtype, subtype 2), no header, the list ends with an entry whose x is $FFFF; the mirror flag is bit 15 of the y word (the editor's "X Flip") and the flip flag is bit 7 of subtype 2 (its "Y Flip"), and they and the 7 low bits of subtype 2 stay out of each other's way; $1FFF gives $7FFC and $2000 is refused; y has 14 bits (a y of $4000 is refused, and so is a file with bit 14 set - your editor would drop it); `write_objects` sorts by x with a stable sort and puts the end entry last, like your editor's Save; no objects is one end entry (8 bytes); 70,000 objects are fine; a file cut off at the last object, or with something after the end entry, is read the way your editor reads it; **300 random lists** are written, read and written again byte for byte.  *A file that is not an `Objects.bin`* (empty, cut off, padded, noise, the 6-byte layout of stages 1 - 8, a count word in front) is refused with the reason and the file's name - the last kind with the hint to `tools/fix_objects.py` (30 random objects rescued; an empty list, a y over 14 bits and 5 other files handled; the input is never changed) - and the engine reads no other layout (a check asserts it).  `tools/show_objects.py` is run for real.  *Your editor itself:* the check takes `load_layout` and `save_file` out of `ObjEditorFinal.py` (it parses the file and runs those two methods as they are, without Tk) and gives them the three shipped files: **your editor reads 146 / 51 / 38 objects, the same as the engine, and Save writes back the same 1176 / 416 / 312 bytes**; a random file made by `write_objects` is read and saved by your editor unchanged.  (Where the editor file is: next to the project, in `tools/`, or named by `OBJ_EDITOR=path`; without it that one check says SKIPPED.)  The manager creates an object at $10F pixels and not at $110 (10 objects, both sides), and a level 20 rows of rooms tall keeps its rooms apart.  *Not checked: your ROM.*  `SpritesLoadManager.asm` starts with a count word (`move.w (a0)+,d0` and a `dbf`) and your editor writes none - see "The object file" - and which bit the asm means by "flipped" (its code and its comments disagree; your editor and I follow the code).
* **Stage 10 - zones, acts and scroll codes: 24 checks** (`tests/zone_checks.py`, written again).  *The table:* `ZONES` (the place in the list is the zone number, Arid Valley is 0; 4 zones, 5 acts), `LEVELS` made from it (zone key + act number), every entry knows its zone and act; `build_levels` refuses 15 kinds of mistake, each with the zone and the reason, and two mistakes are listed together; `find_zone` takes a number or a key; `--level`, `--zone N [--act N]`, nothing, and 13 wrong ways of asking (they stop and print the table); `--list`.  *The scroll codes:* `@register_background` (`avz`, `avz_indoor`, `locked`, `drift`; a new name works and goes away again; an unknown one is refused with the list); `ScrollCodes.from_spec` (3 ways to write a table, 14 mistakes refused with the reason); the region rows (from is in, to is out, the first row that fits wins, no row = the running code stays); **`avz` and `avz_indoor` against a line-by-line model of the two branches of `SwScrl_AVZ`: all 16 words of the HScroll table at 310 camera positions each, and the 17th (the fill band) is 0**; `locked` and `drift`; the switch (the avz family carries on, any other code starts like a new level, a class may write its own `inherit`); the old `background="avz"` still works; `background_start` and the restart; `world.set_background(number or name)` (by number and by name, 5 wrong values refused, next / previous go round); the regions in the real game (the code changes at the exact pixel where the camera enters a row, a code chosen by hand stays inside a row, no row = the code stays); the **B / Shift+B** keys of the debug mode; `World.clone()` (the debug rewind) keeps the code and its state.  *The zones:* every level of the table (title, first frames, 150 frames of running, and every scroll code of its table draws a full picture); zone 2's two acts (act 1 stops the camera at $1800, act 2 starts at the far end with another song and the drift code); the sandbox zone (the three files are what `tools/make_sandbox.py` writes and the tool rebuilds the same bytes; Sonic lands, runs 1160 frames, collects its 10 rings; Ctrl+S writes a file your editor's reader lists); and **a whole new zone**: a folder in `data/` and one dict at the end of `ZONES` give it the next number, load from ITS folder, `--zone 4` finds it and Ctrl+S writes beside ITS `Objects.bin` and nowhere else.  And the level editor page's server takes the first table entry that uses a set of files, so the test zones that share Arid Valley's files do not hijack `avz1`'s start and limits.
* **Stage 10 - I broke it on purpose, 17 times.**  The same kind of check as before: change one line, run the suite, it has to fail.  The breakages: indoor band shift 5 -> 6, the clouds of the indoor code not 0, the regions applied every frame instead of when the camera enters a row, `>` instead of `>=` at the edge of a row, the switch not carrying the avz state over, a switch to the same code restarting it, a restart that keeps the code the player switched to, the level editor taking the last matching entry, `build_levels` not copying the entries, zone number and act swapped, `--act` ignored, `--zone` taking keys only, Shift+B going forward, the wrong floor chunk in the sandbox, `drift` ignoring `reset`, a table written both ways accepted, and `Level.zone` ignored.  Each one made a check fail.  (The script that does it is not in the zip.)
* **Stage 9 - the white shape: 21 checks** (`tests/silhouette_checks.py`).  Every picture is compared pixel for pixel with an independent model (`tests/layer_model.py`: it builds the layers with numpy from the tile words and the palette and
  never calls the renderer's drawing code).  An object behind high-priority tiles turns white **only where the tiles are** (281 pixels turned white of the 694 the objects cover in the first scene); switched off - by the setting, by an opacity
  of 0 or by key 8 - nothing is drawn a second time, not even looked at; without a high-priority tile (or FGF) on the screen nothing is drawn a second time either; an object in front of the tiles (the dying Sonic) gets no white from them;
  an object with no art (the magenta debug box) adds nothing; mirrored, flipped and turned objects (9 combinations of flip, angle, pivot and smoothing) give the shape that is on the screen; rings; the object opt-out; objects over each
  other give the union of their shapes; soft (partly see-through) edges give soft white; `silhouette_opacity` and the layer's own opacity multiply; FGF over the objects, FGF behind them (nothing to show), a tile **and** FGF over the same object;
  the night picture; **the real sand fall of Arid Valley** (chunks 81, 82 and 84) at 5 moments of its animation, 3 different pictures; a crash inside an object's `draw()` does not leave the game in "white" mode; `get_white()` gives the same
  pixels as the picture for every frame of all 26 sheets; the settings (defaults, validation, per layer, and the shipped level has the trick on for the foreground and FGF unless you switch it off).
* **Stage 9 - scroll bands: 17 checks** (`tests/band_checks.py`).  The strips of **500 random band lists** cover every line of the layer exactly once, in order; FGF and BGB with random bands, cameras, speeds and repeat settings: **120 pictures
  against the model** (73 of them show part of the layer; all identical); bands that start and end at chunk borders and screen edges (7 lists x 4 cameras x 4 repeat settings); **bands that move at the layer's own speed give exactly the picture of a layer
  without bands**; a band with both speeds 0 stays put when the camera moves; `repeat_y` with bands; the white shape follows the shifted strips; bands with opacity; a BGB with bands only shows where the background has no pixel; a thin strip draws
  only the chunks that reach it, the clip rectangle comes off again even if drawing raises; what the `bands` setting accepts and refuses (with the reason), lists are copied and never shared with the defaults; bands from `levels.py` and
  `layers.json`; **the level as shipped has no bands, so its pictures are what they were**.
* **Stage 9 - the purple box** (4 of the 154 object checks).  Gaining and losing each of the three shields (fire, lightning, bubble) is drawn frame by frame (14 frames each) and the "no art" box never appears; a real shield monitor, a hit and an
  explosion for 60 frames: no box; **5 places x 1,200 frames of scripted running, jumping and rolling: 53,053 object draws of 30 classes, 0 boxes for an object that has art**; an object that really has no art still gets the box, and an invisible one nothing.
* **Stage 9 - the editor's new tools** (in the editor suites; numbers in the next bullet).  *The picture importer:* 19 checks in Node - a chunk of the level, drawn as a picture and imported again, is the same chunk and adds nothing; art in other colours takes the nearest colour
  of the best palette line (**checked against a brute-force version**), with and without reuse, one line only, the alpha cutoff, padding and the biggest picture; what repeats in a picture - also mirrored - is added once (and uses flip bits); priority; the
  sand tiles are never reused; a tile or block is found by how it **looks**, on whichever palette line, mirrored or not; ties go to the first line; the count of cells that reuse a block is exact; the bulk adds stop at exactly the limit; Replace reaches the very last chunk
  and not one beyond; one undo step; and **random pictures** (sizes, alpha, colours in the palette or not, any lines, reuse on / off) always look like the brute-force version and leave the level valid.  *The Select tool:* 7 checks on the operations (the rectangle between two cells and how
  Shift and Ctrl join it to the selection, against a brute-force version; solid bits path by path; fill / clear; which blocks the cells hold and who else uses them in every chunk file of every level that has those blocks; **own copies** of shared blocks - same tiles, same shapes in every
  collision index, flips and solidity kept; shapes path by path, never for block 0; "set the shapes" changes the collision of those cells and of nothing else) and a page test in Chromium with a real mouse: the rubber band live (either way round, past the border, Esc while dragging, a cancelled drag), Shift / Ctrl,
  Ctrl+A only with the tool, one chunk at a time and across level switches, solidity per path, shapes with own copies / everywhere / in place / mixed, the refusals ("100", "zz", "-1", empty) with the toast text, decimal mode, a selection of only empty blocks, fill and clear, then a save and a reload by the game's own `Level`.
  *The bands and white-shape panel:* the page judges a band list like the game, add / change / move / remove are undo steps that reach the payload, nothing is shared.
* **Stage 10 compared with stage 9b, frame by frame** (`tests/physics_trace.py`, the same tool, the same 10 places and 1500 frames each).  The stage 9b **zip** was extracted into an empty folder and recorded as it is; then this folder.  `--compare` says **IDENTICAL: 15000 frames in 10 places** - and the two result files have the same md5, so the physics numbers, the live-object counts and the 500 picture fingerprints are all the same.  Two things follow: the converted `data/avz/Objects*.bin` describe the same objects at the same places as the stage 9b files (position, id, subtypes, flips), and the scroll code table, the zone table and the changes in the world did not move anything in Arid Valley.
* **Stage 9 compared with stage 8, frame by frame** (`tests/physics_trace.py`, the same tool as for stage 8: Sonic in 10 places of Arid Valley, 1500 frames each, a fixed mix of running, jumping, rolling and spin dashing).  The trace of the real
  stage 8 folder was recorded twice (byte-identical files, so the recording is deterministic).  Then the stage 9 game, in the three combinations that tell the two changes apart:
  * **distance $128, white shapes off: the same file, byte for byte** - physics numbers on all 15,000 frames, the live-object counts, and the fingerprint of the picture every 30th frame (500 pictures);
  * **distance $128, white shapes on: physics identical on all 15,000 frames and the same object counts; 56 of the 500 pictures differ** - the white shapes (the same 15,000 frames with the shapes on or off at $110 are physics-identical too, so drawing the shapes changes nothing);
  * **as shipped ($110, white shapes on): different, on purpose.**  The distance changes *when* objects exist: the number of live objects differs from frame 0 (8 in stage 8, 7 here) and on hundreds of frames in every run.  In 7 of the 10 runs that never
    changes a physics number.  In 3 (the runs that start at x $3100, $7500 and $16300) Sonic meets an object at another moment of its pattern and a physics number differs from frame 1160, 317 and 134 on; at frame 1160 of the first he bounces off a badnik and scores 100 in
    stage 9 and not in stage 8.  The scripted inputs do not react to what happens, so such a run drifts apart afterwards (340, 1183 and 1366 frames differ) - that count says nothing about the size of the cause.  I did not follow which objects they are.
* **154 object checks.**  Every number in them comes from the asm.  Most objects have a second, independent copy of
  their asm routine written in the test file - register by register, on plain dictionaries, not sharing any code with
  the port - and the port is run against it frame by frame, often on tens of thousands of random situations.
  Examples: the swinging platform's angle goes $4000 -> $C000 in exactly 128 frames, waits $1E frames while you stand
  on it, and its chain pieces sit where the asm's 32-bit maths (with its sign quirks) puts them; the quicksand's catch / sink / jump
  against 60,000 random Sonics around the box; the cave door's 62-frame timeline, one frame at a time; that Shadow Sonic's placement makes no object and takes no
  slot (the objects after it sit one slot lower, it cannot be placed in the debug mode, and the stub that an old `__init__.py` would still make draws nothing); the sand animation against a run of `Dynamic_Normal` for 70,000 frames, and every sand tile, with every flip
  and palette line, pixel by pixel; Sonic's dust against a byte-level copy of `Obj08` + `AnimateSprite` over 8 made-up lives of
  Sonic (5,600 frames, 115,000 puff-frames compared), and the insta-shield against a copy of its animation script and main routine
  (7,200 frames, with invincibility and every press of the button).  Plus: unload distances and respawn positions, and that every object survives
  `World.clone()` (the debug rewind) and stays in step with the original.
* **A random-input run over the whole level:** for each of the 146 placed objects (Shadow Sonic's makes nothing any more), Sonic is dropped next to it and a random
  set of buttons is held for 700 frames while the game draws now and then (102,200 frames in all): no crashes - and this time the sound driver and the chips ran on every frame's commands as well (22 different
  kinds of command came out of it: jumps, skids, spin dashes, rings, monitors, springs, hurt, game over, the boss song ...); every block of
  audio had the right size and the loudest moment reached 90 % of full scale, so it never clipped)
* The debug mode: every key and the mouse tools are driven with the same events pygame sends; rewinding 8 frames and
  replaying gives identical results; `Objects.bin` -> read -> write is byte-identical.
* The level loader (stage 1): the Act 2 background is identical pixel for pixel to SonLVL's own export.
* **32 audio checks** (`tests/audio_checks.py`, about 20 s).  *The chips:* the fast YM2612 gives exactly the same numbers as a slow,
  obvious version of the chip (`tests/ym2612_reference.py`) on 30 random register programs, every sample and every envelope /
  phase / feedback state; pitch is measured with an FFT (within 0.4 % of the formula), volume steps (8 steps of total level = half
  the amplitude, 2 dB per PSG step), detune, panning, the drum player's commands, the sample-rate conversion against exact fraction
  arithmetic.  *The driver:* a sound effect takes a music channel and gives it back, priorities (lower is dropped, equal plays), two
  writes to one queue byte in a frame keep the last, the ring sound alternates speakers, the spin dash pitch goes 0..11 and wraps,
  pause / unpause, the fade-out (157 frames), the 1-up jingle and the song coming back, sound slots re-pointed by objects; **all
  30 songs play for 4 minutes each** with no exception and the pointers staying inside the data; a one-note song played through
  driver, chip and mixer comes out at the pitch the note table says (123.1 Hz).  *The player:* 4 s of simulated playback with the
  speakers polled every millisecond (no underrun), a flood of commands cannot make the delay grow, a crash in the sound code is
  reported once and the stream goes on, the whole thing in a real second process, and a computer with no sound device.  *The
  speakers' code* (`PygameDevice`) runs line by line against a stand-in that behaves like `pygame.mixer` as its documentation
  describes it: 4 s of the song come out of the stand-in's channel sample for sample as the chips made them (nothing lost, nothing
  cut off, no gap), a stream that runs dry is counted as an underrun, a sound card that gives another sample rate is refused, an
  old pygame without `allowedchanges` works, a mixer that `pygame.init()` had already opened is reopened with our settings.
* **The sprite importer: 15 + 9 + 13 checks.**  *The game's side and the server* (`tests/importer_checks.py`, 15): a sheet in `assets_custom/` wins over the
  one in `assets/`, a sheet that exists only there is found and preloaded, a broken file of yours (10 kinds: a frame outside its picture, a fraction where
  a whole number belongs, a missing picture ...) never stops the game and is listed in `Assets.problems`, and without `assets_custom/` the 26 sheets load
  exactly as before.  The server hands out only `.png` / `.json` files of exactly `<folder>/<file>` (12 ways to escape that are refused), wants the
  secret token and this computer's own address, refuses 53 kinds of bad save with nothing written, writes the pictures first and the json last, and what it
  writes is opened by the game's own loader; the real command `python tools/sprite_importer.py` is started as a separate process, prints its address,
  serves the page and stops when the page's Close button is used.  *The page's code* (`tests/importer_js_checks.py`, 9 checks in Node): finding sprites (merging, specks,
  reading order), background removal, resizing, the atlas packer (nothing overlaps, nothing sticks out), and the animation preview - run against the real
  `ObjAnimator` of `engine/sprites.py` on 156 animation files x 400 ticks, tick by tick, with restarts and switches.  *The page itself*
  (`tests/importer_browser_checks.py`, 13 checks in a real headless Chromium that clicks and types like a person): a new sheet from a grid (names, origins by
  click and by button, an animation, save) - then the pixels, the frame table and the animation file are read back and the game's loader draws them;
  "find sprites" with a skipped piece and resizing; background colour and eyedropper; re-drawing the miner (the other 33 frames keep the game's exact pixels
  and night pictures, the original file is untouched, "go back" deletes the copy); the night option; the palette variants and the shared spring animation
  file; **all 26 of the game's own sheets opened and saved unchanged - not one pixel, origin, night picture or extra key different**; partly see-through
  pixels; a damaged PNG, a text file, an animated GIF, a JPEG and a dropped file; a 4096 x 2048 sheet with 240 sprites (opened and cut in under a second);
  bad names and the wrong token.  While I wrote them these checks found two real bugs in my own page - the game's `@` frame names and the shared spring
  animation file both blocked saving - and both are fixed.
* **35 MP3-channel checks** (`tests/mp3_checks.py`, about 40 s; the files are made out of noise, so a sound that is one sample too early or
  late is noticed).  *The files:* WAV of every common kind (8 / 16 / 24 bit, mono, stereo), a WAV at another rate is converted, a bad file says why each reader
  failed, the readers are tried in order, real `.mp3` files (44.1 kHz stereo, 22.05 kHz mono, 48 kHz) decoded through ffmpeg, the pygame reader against a stand-in,
  the cache (oldest dropped first) and the loader thread (a changed file is read again, a failed one is tried again).  *The effects:* a file comes out sample for sample as it
  is in the file, four channels at once, the fifth sound takes the oldest, mixing, loops and volume, a new sound on a busy channel makes no click, mistakes are only notes.
  *The clock:* the example of your request - channel 1 at second 10, channel 2 starts, and it plays from second 10 and stays in step to the sample (channel 3 too) -
  the loop restarts every channel together (also when the loop ends in the middle of a block), files that are shorter or longer than the round, pause, stopping,
  a new leader, the same file again, volume ramps, a replaced song, a file that is slow to load.  *The flag:* the filter against the Butterworth formula
  (and against scipy's version of the same filter, to 1e-6), off = costs nothing, fades without a click, the same sound for any block size, the driver's output
  is **bit for bit unchanged over 300 frames when no channel plays and the flag is off**, with the flag on the driver and the MP3 channels both lose everything above
  3 kHz (about -56 dB / -63 dB) and nothing below 300 Hz, the master volume and pause reach the channels.  *The plumbing:* commands and stats through the pump, a
  rebuilt engine gets the flag again, the game's own calls and their error messages (and a level start puts the flag back), the real command queue, a **real second
  process** playing a WAV and a real MP3 with the flag (a 1.6 kHz beep comes out 24 dB quieter under water), `tools/check_audio_file.py`.  *The demo:* the three
  layers started at different moments and joined at 3.0 s stay in step through two loop points, the four effects play together, and `tools/make_demo_audio.py`
  makes the same files every time.  The F8 panel's new list, keys and read-out are in `tests/debug_checks.py`, together with the rewind that puts the flag back.
* **The level editor: 11 + 65 + 28 checks, and 553 deliberate breakages.**  *The Python side* (`tests/leveledit_checks.py`, 11): the KosinskiM compressor is run on
  224 inputs (empty, runs, copies from exactly 8192 bytes back, module borders, 64 KB) and everything it writes is read back by the engine's decoder AND by
  a second decoder (`tests/reference/kosinski_asm_model.py`, a line-by-line model of the `KosDec` routine); the hack's own `Tiles.bin` files compress to 96 %
  of the size the original tool made; every writer is the exact inverse of its reader on the hack's own files (the layout file comes back **byte for byte**);
  `check_level_data` names every kind of broken file (and has no upper limit at the console's numbers, only the sanity caps; a palette line only counts for blocks
  a layer draws); the game's loader (`Level` with `data_custom/`) uses one edited file alone, refuses a set that does
  not fit together **as a whole**, survives garbage, ignores files of other levels, and prefers a `.wide` file to an ordinary one that is next to it; save and revert (all-or-nothing on
  26 kinds of bad request - **each one is checked for the reason it is refused**, because a bad save that some other check happens to refuse proves nothing; `.previous`
  copies, nothing written or deleted outside the level files, `data/` never changes); **`.wide` files through the server** (a count the Mega Drive cannot hold gives
  a `.wide` file with the reasons, a dry run writes nothing, the ordinary file comes back when everything fits again and the other form is put aside, `layers.json` is validated
  and keeps the settings of levels a save does not mention, 5000 rings, going back removes every form of every file); and the server itself (token, Host and Origin checks, only the
  page's own files are served, bad bodies are refused, a dry run answers like a save, Close stops it); and the real command `python tools/level_editor.py`, started as a separate process
  from another folder (it prints its address, stops by itself on Close and on Ctrl+C, explains a busy port and a folder that is not a game folder, and
  changes nothing by itself).  The server check found one real weakness while I wrote it - the second lock
  on file names accepted `../x` (the page never sends such a name, and the first lock refused it anyway) - and it is fixed.
  *The page's code* (`tests/leveledit_js_checks.py`, 65 checks in Node, two of them save what the page makes through the real server): every chunk of every art set of the hack is
  drawn by the page and by the game's own renderer and the pictures are identical pixel for pixel; undo / redo of 150 random edits of every kind (pixels, blocks, chunks, layout,
  resizing, collision shapes, palette lines, rings, layers, layer settings ...) puts every array back exactly; the page's `wideReasons` say what `engine/wide.py` says - the same words - for
  "this file stops being an ordinary file", and its constants are the game's; the 64 KB layout rule agrees with the Python writer at its border; the collision mirrors agree with
  the game's own flip rule; the colours of the collision view are what the game does with every chunk cell of the real level; a level edited with the page's own functions
  goes through the real server save, is loaded by the game's `Level` and is drawn again by the game - the same picture - and so does a **wide** one (2222 tiles, 1086 blocks,
  2114 chunks, 10 palette lines, 356 shapes, FGF and BGB, rings, settings).  *The page itself* (`tests/leveledit_browser_checks.py`,
  28 checks in headless Chromium, which clicks and types like a person): the page opens and every screen draws; **a whole level built with the mouse**
  (a tile drawn pixel by pixel, a block, a chunk, layout cells, a collision shape, a palette colour) with every number checked and all 22 steps undone and
  redone exactly; the saved files loaded by the game, which draws all 315 chunks exactly like the page; going back to the originals; a save that would break
  a level is explained and refused by the page and by the server; levels that share files; and a check per screen (drawing, painting, fills, mirrors, copy /
  paste, resizing a layer, the collision view with its stripes, drawing a collision shape with its matching wall numbers, picture import and export of tiles, palette sliders
  where a whole drag is ONE undo step, fades, animated tiles, hex / decimal typing, shortcuts that must not fire inside a text box, the question before closing with unsaved
  changes, a page with the wrong token) and, new in stage 8, **a palette of 304 lines with a block on line 303 and a colour the console cannot show, 258 collision shapes, an FGF and a BGB layer (adding
  one switches it on in the same undo step), the rings tool (place, select, move, line, round to the grid, delete: four lines of 601 rings dragged with the mouse take the level past the old 2000, and 120,000 more
  added through the page's own edit step are saved in `Rings.bin` and read back by the game) and the Save window's
  dry run (which files become `.wide` and why)**, each saved, loaded and drawn by the game (the rings are the one exception to `.wide`: `Rings.bin` has the same format as before, only longer).  *The checks themselves*: I broke the editor and the engine on purpose in **553 places in all**
  (stages 7 to 9: a rounding, an off-by-one, a missing token check, a path check, a limit, a shortcut guard, a bit shift in a word, the order the loader looks for files, a layer's draw
  order, a flag bit of an object file, the load distance, a strip that is one line too tall ...) and ran the checks on each broken copy: **538 were caught, 15 change nothing anyone can see, and none got through.**
  Those 15 are written down one by one with the reason (a second guard behind the first one, a shortcut that only saves time, a button that is disabled so the function is never reached that way, a mask that is applied twice,
  a comparison with NaN that already refuses it, a layer with opacity 0 that is skipped instead of being drawn invisibly), so none of them is a hole.  What the breakages found: in stage 8 **six holes in my own new tests** (a ring's y below 0 would have wrapped round to a huge
  number and no check tried it; the layer settings of a level that does not exist were refused only because the same save was refused for another reason; `layers.json` would have forgotten the
  settings of other levels; the loader could have preferred an ordinary file to a `.wide` one; two rules about which blocks a level draws were not tested in the page) and
  **four more in the engine's checks** (a `.wide` file with a byte too many, a tile of colour 16 inside a `.wide` file, a layer speed of exactly 64, an opacity of 256) - all ten closed.  In stage 9 the first test of the manager's table of rooms was too weak
  (the breakage "an entry is filed with the old row mask" got through it, because the manager's fall-back for an empty room hid it) and was rewritten until that breakage was caught; and **nine entries of the breakage list itself no longer applied**
  once the white shape and the bands had moved the lines they were meant to break (an entry that breaks nothing checks nothing), so each was rewritten for the new code and run again - all are caught, by the check that is meant to catch them.
* **Stage 8, the engine: 19 + 11 checks** (`tests/wide_checks.py`, about 25 s, and `tests/sprite_rotation_checks.py`).  *No more limits:* Arid Valley is renumbered to 3721 tiles,
  2886 blocks, 4314 chunks, 304 palette lines, 956 collision shapes and 64 foreground rows - far beyond every Mega Drive limit - and written as `.wide` files; the game loads it and all 314
  chunk pictures (day and night palette) are **pixel for pixel the same**, 2,419,768 floor and wall probes answer the same, and Sonic plays 1,200 frames in 5 places with every physics
  number and picture fingerprint equal; 3000 random tile words and block words come apart into the same numbers, and a word that fits the old format IS the old word; 23 kinds
  of damaged `.wide` file are refused with a sentence; the load order (`data_custom` wide, `data_custom` ordinary, `data` wide, `data` ordinary) and a refusal of an inconsistent set;
  `check_level_data` names every fault and accepts 5000 tiles, 3000 blocks, 4500 chunks, 100 x 100 layers, 40 palette lines, 5000 shapes.  *FGF and BGB:* 12,000 random pixels of 200 random
  frames (random camera, frame counter, speeds, drift, repeat, on / off, debug keys) agree with a model of the rules written separately in the test; BGB shows through the see-through part of the background and is hidden by
  its solid part; FGF is over the objects but under the HUD (or between the foreground and the objects with `over_objects=False`); layers draw high priority tiles, flipped tiles and the
  colours of palette line 40; a layer that is off, or has no picture, changes nothing (six whole pictures byte for byte); the settings come from the defaults, `levels.py` and `layers.json`
  in that order and a wrong value is reported and ignored alone (borders: speeds of exactly -64 and 64 are fine, 64.001 is not, opacity 0 and 255 are fine, 256 and -1 are not); a background too big for one picture is drawn chunk by chunk byte for byte like the one-picture way (6 camera positions, drifting clouds, the
  sand animation going both ways), and a 100 x 100 chunk background (12800 x 12800 pixels) plays: 2000 sampled pixels of 25 pictures agree with the layout.  *Rings:* the file round-trips byte for byte, writing sorts by x, six kinds of unusable
  `Rings.bin` are refused, 30,000 rings play (collected and drawn), 250,000 go through the file format.  *Turning pictures* (11): the turned picture is compared with Pillow turning a canvas
  around the origin (5 frame shapes x 4 flip combinations x 10 angles: exactly the same for quarter turns, within a rounding of the position otherwise - the worst outline
  difference was 9.1 % of a picture), +90 puts what was on the right below the origin, 177 marker positions are where a clockwise turn puts them (both signs, angles past 360), a night picture turns by night, the
  pivot point stays where it is, `smooth=True` turns around the same point as the hard-pixel turn, 0 / 360 / -720 draw exactly the old picture,
  nan / infinity / huge angles do not crash, a turned picture is made once and the memory is emptied at its limit.
* **The physics did not change** (`tests/physics_trace.py`).  The tool plays Arid Valley with the Pillow stand-in, starting Sonic at the level start and every 2200 pixels along the level,
  with a fixed pseudo-random mix of running, jumping, rolling and spindashing, 1500 frames in each of 10 places = 15,000 frames, and writes down every frame (position, 16.16 position,
  speeds, status, angle, animation, camera, rings, score, number of live objects) and a fingerprint of the picture every 30th frame.  I recorded it on the real stage 7 folder and on this version:
  `python tests/physics_trace.py --compare --physics-only old.json new.json` says **PHYSICS IDENTICAL: 15000 frames in 10 places** - not one number of Sonic, the camera, the rings or the score differs in any frame.
  What does differ is exactly what you asked for: Shadow Sonic was alive in 6,195 of those frames in stage 7 and is not now (so the number of live objects differs in 5,117 frames, and 107 of
  the 500 picture fingerprints differ, every one of them at a frame in which stage 7 had a Shadow Sonic); I compared the list of live objects frame by frame as well (id, class, x, y, order): with
  Shadow Sonic taken out of the old list, all 15,000 frames are identical.  (My very first comparison used a baseline that was not really stage 7 and said "identical" including the object
  count - that was wrong, I noticed it when the numbers for the start of the level looked too good, and redid it with the real stage 7 folder.)
* **32 sound checks** (`tests/sound_checks.py`): the game's side.  Every in-game event is made to happen and the commands it sends are
  compared with the asm - jump (and the pitch reset), skid, roll, every spin dash rev, rings and the extra lives at 100 and 200, being
  hurt with and without rings, by spikes, with a shield, being killed, game over, every kind of monitor (silent ones included), the
  Robotnik monitor's overwritten sound (checked through the driver: the spikes sound never starts), invincibility and speed-shoes songs
  and the exact rules for when the level song comes back, the objects that re-point sound slots, the Sonic 4 boss song, the level
  restart (fade, then the song 60 frames later), Enter pausing the music, and the F8 sound test (every entry of it is played through the
  driver).  Plus a 700-frame run of the real game into the real driver and chips.  And a text search of the whole game for sound
  names, so a misspelt one cannot crash the game half way through a level.

**What these checks can not tell you:**

* **The importer in a browser of yours.**  I ran the page only in Chromium (headless, through Playwright, at 1280 and narrower widths, light and dark theme;
  I looked at the screenshots).  Chrome and Edge use the same engine; Firefox and Safari should work - the page uses only standard features (ES modules,
  canvas, file inputs) - but I have not seen them.  A file dropped on the page is simulated, not dragged from a real file manager, and I could not feel
  how the mouse or a trackpad behaves.  If something looks or works wrong, tell me the browser and what you did.
* **The level editor in a browser of yours - and in a real Pygame window.**  Same as the importer: I ran the page only in headless Chromium (at 1500 x 950),
  I have not seen Firefox or Safari, I could not feel how the mouse or a trackpad behaves, and file pickers were driven by the test, not by a real file dialog.
  The game drew your edited levels only through my Pillow stand-in for Pygame.  **I could not run your ROM or SonLVL on what the editor writes**: the files have
  the formats of `data/` (the writers undo the readers on all your files, the layout byte for byte; the compressed `Tiles.bin` is read by two decoders), but I
  never loaded one in SonLVL or in a built ROM.  Please try that once with a small edit.  A `.wide` file (a level that went past the console's numbers) can not
  be opened by SonLVL or put into a ROM at all - that is the price of the "no limits" part, and the Save window tells you which files it concerns.  The RAM buffers of the ROM are not in what I was given, so I
  could not check the limits of *your ROM* (see "Limits" above).
* **Stage 8 in a real Pygame window.**  Three things are drawn by Pygame calls that my Pillow stand-in only imitates, so I have never seen them done by real Pygame.
  (1) The opacity of FGF and BGB uses `Surface.set_alpha` on a see-through (`SRCALPHA`) picture - Pygame 2 combines that with the per-pixel see-through values, Pygame 1.9 ignored it
  (`requirements.txt` asks for Pygame 2; with 1.9 a layer would always be fully opaque).  (2) The turned sprites use `pygame.transform.rotate` and, for `rotation_smooth`, `rotozoom`.  I worked out
  where the turned picture goes assuming that Pygame turns about the middle and makes the new picture just big enough; if your Pygame pads it by one pixel more, a turned sprite sits one pixel off -
  tell me and it is a one-line fix.  The checks compare with Pillow's turn and accept a rounding of the position (the worst outline difference was 9.1 % of a small picture).  (3) A background
  of 100 x 100 chunks is a 12800 x 12800 picture, so the game draws such backgrounds chunk by chunk; I could not measure how fast that is in a real window, nor how a very big level (thousands of rings on screen,
  a layer of 300 palette lines) runs on a slow computer - only the logic was timed.
* **The editor and the game agree, SonLVL and the ROM were not asked.**  The `.wide` format is mine; the only readers of it are `engine/wide.py` and the page's JavaScript, and I tested that
  they say the same (the same reasons, the same numbers, byte for byte on 3000 random words).  Another program would need to learn the format first.
* **The physics comparison is 15,000 frames, not the whole game.**  Ten places in Arid Valley with a scripted mix of buttons: running, jumping, rolling, spin dashing, every object near those places.  The comparison is strict
  (every number, every frame), but a rare combination that the script never reached is not covered; the stage 8 changes do not touch the physics code, and the 150 object checks and 19 + 11 stage 8 checks
  agree - that is the reason I believe it, not the trace alone.
* **A slot shift.**  Shadow Sonic's entry in `Objects.bin` makes no object now, so the objects after it sit one slot lower than in stage 7 (and in the ROM) near the start of the level.
  The port runs the objects in slot order, like the asm, and gives a newly made object (an explosion, a bullet ...) the lowest free slot - so such an object can now take the slot
  that Shadow Sonic used to hold, and run at a different place in the order of one frame.  The order of the placed objects among themselves does not change, and in the 15,000 frames of
  the trace the list of live objects (with the order they run in) is identical, but I can not promise that a rare case never runs an explosion before or after its neighbour
  differently from stage 7.  An object of yours that looks at "the object in slot N" would see another one.  If you want the old slot numbers back, tell me - a removed entry would then keep an empty slot.
* **Your own art in a real Pygame window.**  The files the importer writes are opened by the game's own loader and compared pixel for pixel - with my Pillow
  stand-in for Pygame, not with Pygame.  Pictures with partly see-through pixels (smooth edges) in particular were never drawn by a real `blit`; the loader
  uses `convert_alpha()`, so they should be right.  The game's own sheets contain no partly see-through pixels at all, so for those I could only check
  the importer's part: the see-through values and what a pixel looks like on a black screen come out identical.  (A browser keeps such pictures
  "premultiplied", so the raw colour numbers of almost-invisible pixels can change by a hair; what you see does not.)
* **The importer does not look at the game's code.**  It does not know which frame names an object really uses, how big its hitbox is, or that a bigger
  picture needs a bigger origin or hitbox to behave - those are in the object's file.  A re-drawn sheet that is much bigger than the original is drawn
  as it is, while the hitbox stays whatever the code says.
* **Stage 9 in a real Pygame window.**  The white shape needs `BLEND_RGBA_MULT` and `BLEND_RGB_ADD` on see-through surfaces, `Surface.fill(..., special_flags=...)` and `Surface.blit(..., special_flags=...)`; the scroll bands need `Surface.set_clip`.
  My Pillow stand-in does what I read in the Pygame 2 documentation - but it is my reading.  What can go wrong in the real thing is the look, not the logic: the white shape a few levels off white, a faint line at the edge of a band, or a
  different rounding in a half see-through shape.  **Please look at the first sand fall once** (README "Try it" in the update notes: debug mode, free-fly to x $07C0, y $0300) and at a layer with bands.
* **Your ROM and your tools.**  The object file is checked against **the real `load_layout` and `save_file` of your object editor** (taken out of `ObjEditorFinal.py` and run on the three shipped files and on random files: same objects, same bytes) - not against your ROM:
  `SpritesLoadManager.asm` starts with a count word and your editor writes none (see Stage 10 at the top).  I only know the 21 objects of Arid Valley, so "object number x 4" is checked for them, not for the ones other zones use.  SonLVL was not run on the sandbox zone.
* **Stage 10: the zone table in a real window, and in the level editor.**  The three test zones and the scroll codes ran against my Pillow stand-in for Pygame like everything else (so `python main.py --list` was run through the stand-in; it prints plain text and should be the same with real Pygame, but I have not seen it).  *(Stage 11 changed the level editor part: it has the zone box now and every zone has an `S3KLVL.ini` - see the stage 11 notes below.)*  Arid Valley's Act 2 and the cave section are not in the table (Act 2 loops vertically; the port's camera and collision do not wrap).  The test zones show Arid Valley's art, so a test of a *different* zone's art, palette or objects is still to do the first time you add a real second zone.
* **The editor's new tools in your browser.**  Driven by scripted clicks in headless Chromium (the rubber band, Shift / Ctrl / Esc / Ctrl+A, the importer, the shape numbers) - never by a person and a real mouse, and never in Firefox or Safari.  The importer matches colours by
  nearest-colour distance (the same rule as the Tiles screen's import): a picture in the palette's own colours is exact, anything else is a guess that you should look at in the preview before you press the button.
* **How the sound sounds.**  I can not listen.  I measure what can be measured - pitch, volume steps, timing, that the driver does
  what the asm does - but whether the mix is balanced (the FM / PSG loudness is my estimate), whether the drums are right, whether
  anything is unpleasantly harsh, I do not know.  The chips are written from the well-known integer model of the YM2612 and the
  SN76489 (the one Genesis Plus GX uses, written from memory - I had no network) and compared with *my own* slower version of the
  same model, not with a real console or another emulator.  **Please play the game and tell me what you hear** - "the drums are too
  quiet", "this song sounds wrong from 0:40" is exactly the kind of report I can act on.
* **`pygame.mixer` itself.**  My workspace has no Pygame, so the last step - handing the pieces of sound to `Channel.queue` so they
  play without a gap - runs only against a stand-in that I wrote from pygame's documentation.  I rely on `Channel.queue` starting
  the next piece the moment the current one ends (that is what the documentation says, and why `requirements.txt` asks for pygame
  2); whether it is really gapless on your computer I could not check.  Everything before it (the process, the queues, the timing,
  the driver and chips, and `tests/record_run.py`: the real game loop writing 5 seconds of its sound to a WAV file) was run for
  real.  If the sound crackles, see "Settings and tools" above and send me the underrun counter from the sound test.
* **The MP3 channels, as sound.**  Same as above: I can not listen.  I measured that the layers are one sample apart or less, that the filter does what the formula
  says and that the demo's notes are at the pitches I wrote, but I do not know how the demo *sounds*, whether 800 Hz / 4th order feels like "under water" to you
  (that is my guess: `AUDIO_UNDERWATER_CUTOFF` is the knob), or whether the demo layers are balanced.
* **MP3 decoding by pygame on your computer.**  My workspace has no pygame.  The MP3 files in my tests were decoded by ffmpeg, and the pygame reader (`pygame.mixer.Sound(path)`
  then `get_raw()`) only ran against a stand-in written from the documentation.  SDL_mixer, which pygame uses, is documented to read MP3, OGG, FLAC and WAV, so it should work - but
  **please run `python tools/check_audio_file.py assets/mp3/music/demo_drums.mp3` once**: it says which reader worked on your computer.  If none can read an MP3,
  `python tools/make_demo_audio.py --wav` makes WAV versions that always work (and delete the `.mp3` ones so each sound is listed once).  Another thing that depends on the
  reader: an MP3 encoder adds about 25 ms of silence at the start of a file; ffmpeg cuts it off (the files come out exactly 8.000 s), a reader that does not makes a loop
  start that much late - for an exact loop use `.ogg` or `.wav`.
* **A first play can be late.**  A file that was not preloaded is read when it is first asked for; a 3-minute MP3 can take a second or more, and the sound starts when it is ready
  (a music file at the clock position of that moment).  `preload_mp3_...` at the level start avoids it.  Whether pygame's decoder lets the game's own thread run meanwhile (the audio
  process is separate, but its loader thread shares the GIL with its own mixing) I could not measure; the worst case is a short stall of the MP3 sounds while the file is read.
* **The F8 panel in a real window.**  Drawn only by the Pillow stand-in (I looked at the screenshots); the keys were driven with the same events pygame sends.
* Chip features that are **not emulated** (the low-frequency oscillator, the timers, channel 3's special mode, SSG-EG, the DAC's
  analog distortion): I scanned every register write of every song (10 minutes each) and sound effect, and **none of them is used**.
  The "SEGA" chant (not used by this port) plays at an approximate rate.

* **Stage 15: what I could not check.**  **The ROM**: I read your asm and ported what it says; I could not run the original, so "like the asm" means "like what I read in `s2.asm`".  My second, literal copy of Sonic's code agrees with the real code on 61,000 frames - that shows I did not slip in the arithmetic, not that I read the asm right (two line-by-line readings found no difference).  **Listening**: the entry sound, the song, the item sounds and the machine's sounds were checked as ids and as "said on this frame", not heard.  **A real Pygame window**: the whole stage ran only against my Pillow stand-in, I looked at pictures it drew (the maze at several turns, the machine, both kinds of payout) but have not seen it move on a screen, so how it FEELS - Sonic's speed, how fast the maze turns, the machine's rhythm - is untested.  **Maze 1 only is what the door gives** (`moveq #1,d0` in the ROM); the other five mazes ran in tests and in the random run, nobody has played them.  **What carries in and out** (rings, lives, continues, the dice seed) and the **return to the level** are my reading of how the asm uses `Saved_ring_count` and friends - the ROM goes to a mode this port does not have.  **The fades** to black are not ported.
* **Stage 14: what I could not check.**  **The ROM**: I read your asm and ported what it says; I could not run the original, so "like the asm" means "like what I read in `s2.asm` and `ObjSonic.asm`".  The one place where it matters most is the **spring at ($8A, $4A2)** that holds the tunnel Sonic: it is what the port's `SolidObject` does with a tunnel Sonic whose status bits are cleared every frame, and a test pins it as KNOWN BEHAVIOUR - if your ROM lets him through, tell me what it does there.  **Listening**: the boss song, the hit, the collapse and the other sounds were checked as ids in a table (the right numbers), not heard.  **A real Pygame window**: Act 2 ran only against my Pillow stand-in; I looked at pictures it drew, but I have not seen the loop scroll, the wire swing or the worm move on a screen, so how they FEEL (the speed of the tunnel, where the worm pops up, the camera lock) is untested - **and nobody has played Act 2 with hands on the keys**.  **The worm's jumps off the screen** and **the arena without a floor** are what the asm and your layout say; I did not change them.  **The level editor and Act 2**: it lists Act 2, but your `S3KLVL.ini` names `Palette.bin` for it where the game reads `PaletteAct2.bin`, so the editor cannot pair them; the editor's own checks ran with Act 2 in the table and passed.
* **Stage 13: what I could not check.**  **Listening**: I never heard any of the music, in either source.  What is proved is bytes (the asm gives the same bytes as the saved copy, a changed song makes the pitch it should) - how it sounds is as untested as the driver was in stage 4.  If a song sounds wrong now and sounded right in stage 12, set `AUDIO_SOURCE = "exported"` and tell me which song.  **A real Pygame window**: the door, the cave, the worms, the button, the trap door and the zip line ran only against my Pillow stand-in; I looked at pictures it drew (the cave's first screen, the worm in six frames) but have not seen them move on a screen, so how they FEEL (the zip line's speed, the lag of the camera behind it, where the worm pops up) is untested.  **Your ROM**: I could not run the original, so "like the asm" means "like what I read in `s2.asm`"; the zip line's frame numbers (grab at 0, carried for 129 frames, breaks up at 377, deleted at 378) are what the port does, pinned by a test - not measured in the original - and the hang animation at the very first frame of the grab differs slightly from what I read.  **The cave's camera limits** are the act's (as far as I read it the asm's level size does not depend on the section); if the cave scrolls wrongly at an edge, that is the first place to look.  **The level editor and the cave**: the editor's Python, JavaScript and Chromium checks ran with the cave in the zone table and passed, but I did not look at the cave in the editor myself.  **Not ported at all**: Arid Valley Act 2 and the special stage.
* **Stage 12: what I could not check.**  **A real Pygame window**: the level select was drawn and driven only by my Pillow stand-in (the text, bars and colours of the picture were compared with what the game's own pixel font and colour constants draw, but I have not seen it on a screen).  **How it feels**: the held-key repeat is counted in frames (18, then every 3) and I have not held a real key on a real keyboard, so the speed - the one thing I would change if it feels wrong - is `REPEAT_FIRST` and `REPEAT_EVERY` at the top of `game/levelselect.py`.  **Listening**: the real audio process wrote a WAV file and I measured it (silent while the list is open, the song again afterwards); I did not hear it, and the step to the speakers (`pygame.mixer`) is the one thing that sound test does not run.  **The word's layout**: zone high byte, act low byte counted from 0 is my reading of Sonic 2's `Current_ZoneAndAct`, not something I have seen in your hack.  **The blank lists in the level editor** you reported before stage 12 (and wrote "never mind it works" about): I never reproduced it and do not know what caused it; if it comes back, the text of the browser's console (F12) would help.
* **Stage 11: what I could not check.**  The zone box and the PNG export ran in headless **Chromium** only - not in Firefox or Safari (the PNG export needs `CompressionStream`; as far as I know Chrome / Edge 80, Firefox 113 and Safari 16.4 have it) - and I did not run a browser that lacks it, so the message the page would show there is untested.  **SonLVL**: the `S3KLVL.ini` of every zone has the header and one section like `data/avz/S3KLVL.ini`, with only the lines the level editor reads
  (`tiles=`, `blocks=`, `chunks=`, `layout=`, `palette=`, `objects=`, `rings=`, `colind=`, the zone's own file names); Arid Valley's also has `colarr1`, `colarr2`, `angles` and `objlst` lines that point to files this zip does not have, and I did not copy those.  SonLVL has never opened any of them.  **The biggest layer the editor allows** (256 x 256 chunks = 32768 x 32768 pixels, a billion pixels, about 3 GB of raw pixel data to pack)
  was not exported; the biggest I ran was 256 x 72.  **Your ROM**: whether it accepts the files the editors write for a zone is unknown to me (the count-word question of stage 10 is still open).  The editor's header stays on one line from about 1366 pixels wide upward; on a narrower window it wraps onto two lines.
* The independent copies of the asm were written by me, from the same source, so they catch slips in the port but not a
  misreading of the asm that I made twice.  I had no emulator and no built ROM to run the original side by side.  If something
  behaves differently from your ROM, tell me what you see and which object: it is most likely one number.
* I could not open a real Pygame window.  My workspace has no Pygame and no network, so everything above runs against a small
  stand-in that draws with Pillow (`tests/fake_pygame.py`).  I went through the ~40 different Pygame calls the game makes and
  compared them with the Pygame 2 API from memory, and I timed the logic (the mean is 0.05 ms a step, the slowest 1 % of steps
  take less than 0.12 ms; one step in the scenes I tried took 10 ms, the first time a sheet was loaded - which is why all sheets are
  now loaded when the game starts; the debug mode's snapshots add about 2.5 ms while it is on) - but the first run on your PC
  is the first real run.  If it prints an error, send me the message - it will most likely be a one-line fix.

## ROM behaviours I kept on purpose (and where to switch them)

These are things the ROM really does that you may not have intended.  Each is a one-line switch (the ones in `config.py` are
documented there; the first three are constants at the top of their object's file).

* `DYNAMITE_FREES_AN_ANIMAL` (`game/objects/miner.py`): the stick turns into `Obj27` when it lands, so it lets an animal
  out and floats a "100" up.  False = a plain puff of smoke.
* `SCROLLING_CACTI_DRIFT` (`game/objects/gimmicks.py`): the scrolling cactus saves its *screen-relative* x when it
  unloads, so it comes back shifted every time.  False = it keeps its real position.
* `FIRE_COPIES_AIR_BIT` (`game/objects/shield.py`): the fire shield is flipped upside down in the air.
* `BLINK_HIDES_SONIC` (`config.py`): in the asm only Sonic's animation is skipped on the blink frames; the sprite is
  still drawn, so he never visibly blinks.  True = he flashes (what players expect).
* `WORM_SPAWN_FLAME` (`config.py`): the Flying Worm's flame helper draws one flame at the spot where the worm was created and
  never moves it, so a small flame hangs in the air there even when the worm is gone.  False = left out (the default, because it
  looks like a stray sprite); True = as in the asm.
* `POSHBEE_BALL_HURTS` (`config.py`): the ball at the end of each of the PoshBee's chains has the "hurts you" value $87, but the
  asm never adds it to the list of things Sonic can touch, so in the ROM the whole PoshBee is harmless apart from its body.
  True = the balls hurt (what was meant, and the default); False = as in the asm.
* **The insta-shield is only a picture** (no switch for this one yet): in your source `Sonic_InstaShield` sets the shield object's
  animation and nothing else - the Sonic 3 line that sets `double_jump_flag` (which grows the hitbox and hurts enemies) is not there,
  and the sound is commented out.  So the swish plays when you press a jump button in the air without a shield, it changes nothing
  about how Sonic moves, and you can press again later in the same jump.  The big-hitbox code in `TouchResponse` is still in the
  asm, but nothing switches it on, so it is not in the port.
* `CATERPILLAR_DEBRIS_FIX` (`config.py`): a destroyed Caterpillar's body pieces are deleted on their first frame (the byte
  that tells them where to stop is never set), so they vanish with the head.  False = as in the asm (default); True = they
  fly apart like the Caterpede's.
* `S4_BALL_HURTS` (`config.py`): the Sonic 4 boss's spike ball has the "hurts you" value but is never put in the list of things
  Sonic can touch, so in the ROM it is harmless (and so is the whole chain).  False = as in the asm (default); True = it hurts.
* `LOAD_DISTANCE` (`game/objmanager.py`, stage 9): an object is created when Sonic is less than **$110** pixels away - the number in your new `SpritesLoadManager.asm`
  (the manager of the stages before used $128).  Set it to `0x128` to get the old distance (a test does that to compare with stage 8).
* **Which bit is "flipped" in `Objects.bin`** (no switch): in `GetFlipFlags` the code takes the mirror flag from bit 15 of the y word and the flip flag from bit 7 of subtype 2, and the comments next to it say the opposite.  Your object editor settles it: its
  "X Flip" is bit 15 of the y word and its "Y Flip" is bit 7 of subtype 2 - the port follows both (`engine/level.py`, above `OBJECT_ID_SCALE`).  Not checked against your ROM.

Sound, the same idea (these are in `audio/ids.py` and `game/sound.py`, with the asm line): the Super Ring monitor, the 1-up monitor, the
speed shoes' tempo change and the shield sounds are silent because the routines they call are `rts` or commented out; after the invincibility
song ends *inside the cave* the outdoor song comes back (the call that restores the music does not pick the cave song - reachable since stage 13, a test checks it);
the Robotnik monitor's spikes sound is overwritten by the hurt sound; being hit plays the death sound.


**The cave (stage 13), the same idea** - things the asm does that look like mistakes, kept (each is in the comment at the top of its file, and a test pins the numbers):

* **The button sinks.**  Every time the button is made from its entry its init adds 4 to y and unloading writes y back to the entry, so a button you leave and come back to again and again sinks into the floor.  (The pressed button is made again as a pressed button: `$FF` in its entry.)
* **The button does not know its door.**  The room (x $142C, y $0387 -> room $14, $03) is written into its init code; it writes the flag into every id-`$09` entry of that room (and, like the asm's loop, one entry more than it finds - harmless here).
* **After invincibility or the speed shoes run out inside the cave the outdoor song comes back**: `PlayGameMusic` is called without the `Level_PlayBgm` swap that only the level start does.
* **The sandworm teleports 96 pixels** in the first frame of its jump (the sand splash hides it); a ball copies the head's mirror flag only once, when it is made, and every part turns round at its own landing; when Sonic goes 296 pixels away the worm is removed without a note in the object list, so it comes back as a new worm at its start place; the sounds of its splashes are commented out in the asm.
* **The zip line**: the table its pieces use for the base sag is read as bytes with a step of two but holds words, so the sag it was meant to add is never there; it does not check Sonic's state when he touches the handle; it is deleted (not unloaded), so it stays gone until the level restarts.  The camera lags behind a fast ride - the original's camera does too.
* **The trap door** is a wall 254 pixels high but its balls hang only below the pivot, so half of the wall cannot be seen.
* **Not the asm's:** the cave doors that have nowhere to go give Sonic back (the original always rebuilds the level), and **UP held** does not take him in a second time.

**The special stage (stage 15), the same idea** - things in the asm that look like mistakes, kept (the comment next to each and a test pin them):

* **The cage of maze 1 is at ($430, $580), not at the ($580, $600) the table has for it**: `LoadSlotMechine` does `moveq #1,d0 / add.w d0,d0 / lea SS_SlotMechine_Locs(pc,d0.w)`, which starts reading the table two bytes in.
* **UP and DOWN blocks do not change the maze's speed** - the lines that did in Sonic 1 are commented out in your asm.  A block only turns into the other kind and plays the sound (30 frames before the next).
* **A cage that catches Sonic before the machine has drawn its reels holds him and starts nothing**: `loc_4C026` starts the machine only when its state is $18, and it reaches that in the 4th frame.  (It cannot happen in the real maze.)
* **The Eggman result throws 100 spikes whatever the player has**; a spike takes a ring only if there is one.  **The bars pay 2 rings each**, and some pairs with the JACKPOT picture pay x4 or x2 - the pay code is `loc_4C7E0` ... `sub_4C88E`, the tests compare all 512 combinations with an independent reading of it.
* **The ROM always loads maze 1** (`S1SS_Load`: `moveq #1,d0`), the maze index is not read from anywhere else.  The port has the other five mazes and `--special-stage N`, but the door and a plain `--special-stage` give maze 1.
* **Something the port does NOT copy:** loading maze 1 again with its emerald collected hangs the ROM (`S1SS_Load` looks for a free cell in a loop that never ends); the port takes the collected emerald out of the maze.

**Act 2 (stage 14), the same idea** - things the asm does that look like mistakes (or that only an unfinished level has), kept; the comment at the top of each file and a test pin the numbers:

* **The tunnel Sonic cannot be hurt, cannot die, has no rings and touches nothing.**  `HurtCharacter` and `KillCharacter` only change the `routine` byte of his object, which his code never reads, and `TouchResponse` is never called for him.
* **The hang line is only for a ROLLING Sonic.**  It tests `cmpi.b #AniIDSonAni_Roll,anim(a1)` - the Roll animation, not Roll2 - and the tunnel Sonic never rolls.  Its left end is `x - $118` in the comments and `0` in the code (it compares with 0), so there is none.
* **The worm jumps `$1A0` = 416 pixels sideways after a break** (`SnakePattrensIndex`: `$1A0`, `-$1A0`, then "again"), more than the strip the camera is locked into (48 pixels), so every other time it comes up OFF the screen to the left, where Sonic cannot follow (the camera's left limit is his).  The jaw keeps shooting while the worm is being beaten, the tower is tested against Sonic only every 9th frame (a quick touch can go by without counting), the balls have no touch box (touching one does not hurt you), and the boss arena has no floor in the layout - only quicksand objects.
* **The boss ends the demo**: `Game_Mode = NOCHAOS` a moment after the last piece falls.  The PC version shows the "END OF THE DEMO" notice and carries on.
* **The boss paints over line 1 of the level's palette** (`PalLoad_Line1`), so the level's own tiles that use that line change colour during the fight, and the hit flash toggles one colour every frame.  The port does that for the tiles and for the boss's own pictures; the sprites that were drawn in advance with the level's colours (rings, the red spring ...) keep them.
* **The random numbers of the fight are not the ROM's**: `RandomNumber` is the asm's routine (a test compares it with an independent copy), but its seed is moved only by the objects of this port that ask for a number, so the smoke puffs are not where a run of the ROM puts them.

Smaller findings: the Angry Miner ignores its subtype (the blue variant is never used); after the 8th throw the asm
keeps running the pattern code on the freed slot, which garbles VRAM (not reproduced); the Tonbo's wings use palette
lines 0 and 1, so in Arid Valley they are white/green and orange dither (probably the art was made for another zone's
palette); the Sonic 4 boss is unfinished in the ROM too (no hit points, one hit kills it; its debris reads the machine code
after a table for its speed and is gone in 2-3 frames; the "targetter" is drawn with the Tonbo's body and ship tiles loaded
over the same video memory); the cave door's "can't be trapped" safety is new (the original had no way back: it rebuilds the level);
the object loader looks at one entry too many in each room (`dbf` off by one) and the port keeps that;
`BuildPyoligons` is dead code; the platforms use Act 2's tile art; Act 1 is a multi-segment level (cave and indoor
parts are separate segments with their own object lists) and only the first outdoor segment is playable;
Arid Valley uses the **global** collision files (`collision/Collision array 1.bin`, ...), not the ones next to the
level, and the collision index is interleaved (byte 0 = path 1, byte 1 = path 2).

## Roadmap

1. ~~Level viewer~~  2. ~~Sonic, object manager, first objects, debug mode~~  3. ~~The rest of the objects + animated tiles~~
4. ~~**The sound driver**~~: the hack's own SMPS driver ported to Python, played through a YM2612 + SN76489 + DAC emulation.
5. ~~**Fixes from the first test run**~~: Sonic's dust, the insta-shield, the PoshBee's balls, the Flying Worm's stray flame.
5b. ~~**The sprite importer**~~: bring your own sprite sheets in, re-draw the game's own sheets, `assets_custom/`.
5c. ~~**MP3 channels + the underwater flag**~~: 4 effect channels, 3 music channels with one shared clock, `assets_custom/mp3/`.
5d. ~~**The level editor**~~: tiles, blocks, chunks, layout, collision and palettes, saved in `data_custom/`.
5e. ~~**No more Mega Drive limits (stage 8)**~~: unlimited tiles / blocks / chunks / palette lines / collision shapes / rings (`.wide` files), the FGF and BGB layers,
    rings in the editor, Shadow Sonic removed, turning sprites with an angle, clearer collision colours.
5f. ~~**The new object manager, the white shape, scroll bands, chunk pictures, the Select tool (stage 9)**~~: the $110 distance of
    `SpritesLoadManager.asm`, the Shadow Sonic trick for every object, scroll bands for FGF / BGB, a PNG importer for chunks and a Select
    tool for many cells in the editor, the purple box.
5g. ~~**Zone slots (stage 9b)**~~: `python main.py --level KEY`, a background class per zone (`@register_background`), the window title and Ctrl+S follow the level.  (Its object layout was wrong.)
5h. ~~**The editor's object file, the zone table, scroll codes (stage 10)**~~: `Objects.bin` exactly as `ObjEditorFinal.py` reads it, `ZONES` with Arid Valley as zone 0, acts, `--zone` / `--act` / `--list`, a table of scroll codes per stage (the indoor code of `SwScrl_AVZ`, switching by
    position / by code / with B), three test zones, `tools/fix_objects.py`, `tools/make_sandbox.py` (replaced by `tools/make_zone.py` in stage 11).
5i. ~~**24 zones in folders of their own, the zone box, layers as PNG (stage 11)**~~: `ZONES` with $00 - $17, a folder per zone that the level editor and your object editor open, `tools/make_zone.py`, the level editor's zone box and "Save the layer as PNG".
5j. ~~**The level select, game modes, `(Current_zone).w` (stage 12)**~~: `python main.py --level-select`, **L** in a level, `START_IN_LEVEL_SELECT`, `game/levelselect.py`, `Game.MODE_TICKS`, `world.zone_and_act`; the window title of the flat zones fixed.
5k. ~~**Asm music, the cave and its objects (stage 13)**~~: `AUDIO_SOURCE = "asm"` (`audio/asmsource.py`, `audio/smps_asm.py`), `sections=` in the zone table (`avz1s2`), `World.enter_section`, `Game.follow_level`, the cave theme, the button, trap door, zip line and sandworm.
5l. ~~**Arid Valley Act 2 (stage 14)**~~: `wrap_height` (a level that loops vertically), the tunnel Sonic, the hang line `$16`, the worm boss `$19`, `MusicAVZ2`, `--no-tunnel`.
5m. ~~**The special stage (stage 15, this zip)**~~: `game/special/` (rules, slot machine, picture, game mode), `data/ss` made from your asm by `tools/export_special_stage.py`, the cave's door `$FE`, `--special-stage [N]`, `GAME_MODE_SPECIAL_STAGE`.
6. (next) The original HUD art and the fade-in at the start of the level (and the fades of the special stage).
