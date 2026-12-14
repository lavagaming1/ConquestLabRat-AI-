"""Settings you may want to change.  Everything else in the project reads them from here."""

# The Mega Drive screen is 320x224.  A PC is not limited to that: 400 wide shows a little
# more of the level.  Set SCREEN_W = 320 to see exactly what the console showed.
SCREEN_W = 400
SCREEN_H = 224

# How many window pixels one game pixel takes (3 -> a 1200x672 window with 400x224).
SCALE = 3

FPS = 60            # the game logic always runs at exactly 60 steps a second, like the console

# True = a plain  python main.py  opens the LEVEL SELECT (the list of zones, game/levelselect.py) instead of playing Arid Valley at once.
# (--zone / --act / --level still play that level directly; python main.py --level-select opens the list whatever this says.)
# Press L in a level to get back to the list.
START_IN_LEVEL_SELECT = False

# While Sonic is invulnerable (after being hurt) he blinks.  In the original asm only his ANIMATION is skipped on the
# "off" frames, the sprite builder still draws him, so he would not visibly blink.  True = flash like Sonic 2 does
# (what players expect), False = copy the asm exactly.
BLINK_HIDES_SONIC = True

# The Flying Worm's flames are drawn by a helper object.  The asm also draws one flame "for the helper itself"
# (`move.b d6,mapping_frame(a1)` in IncludeSyncedSubSprites), and the helper never moves from the spot where the worm was
# created - so a small flame hangs in the air there, even when the worm has flown away.  False = leave that stray flame out
# (the default); True = copy the asm exactly.
WORM_SPAWN_FLAME = False

# The PoshBee's two chains end in a ball with the collision value $87 ("hurts you"), but the asm never adds the balls to the
# list of things Sonic can touch (PoshBeeChainScatter does not call Add_SpriteToCollisionResponseList), so in the ROM they are
# harmless.  True = the balls hurt Sonic (what was meant, and the default); False = copy the asm exactly.
POSHBEE_BALL_HURTS = True

# When a Caterpillar is destroyed its four body pieces become flickering debris, run by DisplayAndFall - which deletes a piece
# as soon as it has fallen below the row stored in its `anim` byte.  The Caterpillar never sets that byte, so in the original
# the pieces are deleted on their first frame (they vanish with the head).  True = give them a row below Sonic's like the
# Caterpede's pieces get, so they visibly fly apart; False = copy the asm exactly (the default).
CATERPILLAR_DEBRIS_FIX = False

# The Sonic 4 boss's big spike ball has the collision value $86 ("hurts you") in the asm, but nothing ever puts the ball into the
# list of things Sonic can touch - so in the original it is harmless, and so is the whole chain.  False = copy that (the default);
# True = the spike ball hurts Sonic, which is clearly what the author meant it to do.
S4_BALL_HURTS = False


# ---- Sound ------------------------------------------------------------------------------------------------------------
# The game runs the hack's own sound driver (audio/smps.py) and makes the Mega Drive's sound chips with numpy
# (audio/ym2612.py, audio/psg.py).  Start with  python main.py --no-sound  to play without it.
AUDIO_ENABLED = True
AUDIO_VOLUME = 0.8              # 0.0 (silent) ... 1.0 (as loud as the mix can get without clipping)
AUDIO_MODE = "process"          # "process": the sound is made in a second Python process, so a slow game frame cannot make it
                                # stutter (the safest).  "thread": the same in a thread of the game (if processes do not work).
AUDIO_CHUNK_FRAMES = 2          # The sound is made in pieces of this many 1/60 s.  Bigger = safer against hiccups, smaller = less
                                # delay between "Sonic jumps" and the sound.  (2 = 33 ms; try 1 on a fast computer, 3-4 on a slow one)
AUDIO_BUFFER = 512              # pygame's own sound card buffer, in samples (512 = 11 ms at 44100 Hz)
AUDIO_DAC_BITS = 9              # the YM2612's DAC is 9 bit (the grainy sound of the console).  14 = clean.
AUDIO_FM_GAIN = 1.0             # how loud the FM channels are ...
AUDIO_PSG_GAIN = 2.0            # ... and the square-wave / noise channels, relative to each other

# Where the songs come from.  "asm" (the default): the game reads your smps2asm files - SoundDriver/music/*.asm, sfx/*.asm,
# the tables in s1.sounddriver.asm, the drums in MegaPCM.asm / dac - and assembles them when the sound starts (a second or so,
# in the sound process; audio/asmsource.py).  Change a song in asm, start the game, hear it.  If one file does not assemble, the
# game says which line is wrong (on the screen and in the console) and plays the saved copy of that one song.
# "exported": only the saved copy in assets/audio (tools/export_audio.py writes it from the asm files).
AUDIO_SOURCE = "asm"
# The folder with s1.sounddriver.asm.  The copy next to main.py is used by default; point this at the SoundDriver folder of your
# asm project (r"C:\hack\Conquest\SoundDriver") to hear the songs you are working on without copying anything.
AUDIO_ASM_FOLDER = "SoundDriver"

# The MP3 channels (audio/mp3_channels.py): 4 sound-effect channels and 3 music channels that share one clock, playing MP3 / OGG / WAV
# files from assets_custom/mp3/sfx and assets_custom/mp3/music, next to the driver above.  And the underwater flag:
# world.sound.underwater = True muffles everything that is heard - the driver and the MP3 channels - with a low-pass filter.
AUDIO_UNDERWATER_CUTOFF = 800   # Hz: sounds above this get quieter (-3 dB at this pitch, -24 dB at twice it).  Lower = more muffled.
AUDIO_UNDERWATER_FADE = 0.2     # seconds the effect takes to fade in or out (0 = at once)
AUDIO_MP3_CACHE_MB = 400        # decoded files are kept in memory (a 3-minute song takes about 30 MB); past this the oldest are dropped

# START (Enter) pauses the game and the music, like the pause screen of the original (PauseGame, s2.asm ~1470).
PAUSE_WITH_START = True
