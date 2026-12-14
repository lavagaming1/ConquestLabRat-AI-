assets_custom/mp3/  -  YOUR sounds for the MP3 channels
=======================================================

Next to the original sound driver (the hack's own songs and effects) the game has
4 sound-effect channels and 3 music channels that play ordinary sound files.
Put your files here:

    assets_custom/mp3/music/     songs          (music channels 1, 2 and 3)
    assets_custom/mp3/sfx/       sound effects  (effect channels 1, 2, 3 and 4)

The game's own demo files are in assets/mp3/ (the same layout).  A file here with the same
name is used INSTEAD of the one in assets/mp3/, so you can always go back by deleting yours.

FILES
    .mp3  .ogg  .wav  .flac   (a name without an extension is looked for in that order)
    Sub-folders are fine:  music/boss/phase1.mp3  is called  "boss/phase1".
    Any length, any sample rate, mono or stereo - the game converts them once, when they are
    first needed.  A .wav (44100 Hz, 16 bit) is read by the game itself and always plays.
    .mp3 / .ogg / .flac are read by pygame (normal pygame can do all three) or, when pygame
    cannot, by ffmpeg if it is installed - see "IF A FILE DOES NOT PLAY".

HOW TO TRY THEM (no code needed)
    python main.py   ->   F1 (debug mode)   ->   F8 (sound test)   ->   Right, Right, Right
    The fourth list shows every file in assets_custom/mp3 and assets/mp3.
        Enter        plays the file (music: channel 1, effect: the first free channel)
        1 2 3 4      plays it on that channel (music has 1-3)
        U            underwater on / off - everything you hear is muffled
        Space        stops all sound (the level's own song keeps playing under the panel:
                     press Space once first, to hear only your files)
    The panel shows what every channel plays and where the shared music clock is.

HOW A GAME OBJECT PLAYS THEM   (self.world.sound is the object that talks to the audio process)
    sound = self.world.sound
    sound.play_mp3_sfx("coin")                          # an effect on the first free channel
    sound.play_mp3_sfx("laser", channel=2, volume=0.5)  # exactly channel 2, half as loud
    sound.play_mp3_sfx("alarm", loop=True)              # repeats until stop_mp3_sfx()
    sound.stop_mp3_sfx(2)                               # channel 2   (no number: all four)
    sound.play_mp3_music(1, "drums")                    # music channel 1
    sound.play_mp3_music(2, "bass", 0.8)                # channel 2 at 80 %
    sound.set_mp3_music_volume(3, 0.0)                  # channel 3 silent (it keeps its place)
    sound.stop_mp3_music(1)                             # channel 1   (no number: all three)
    sound.preload_mp3_sfx("laser")                      # read the file now: no delay at its first play
    sound.underwater = True                             # the flag: everything sounds like it is under water
    sound.underwater = False
  Names are the file's name without the folder (music/ or sfx/) and, usually, without the extension.

THE THREE MUSIC CHANNELS SHARE ONE CLOCK
    Channel 1 is at second 10 of its song and you start a file on channel 2: channel 2 does not
    begin at its second 0, it begins at ITS second 10 - exactly in step with channel 1.  When the
    song on channel 1 ends and repeats, channels 2 and 3 repeat at the same moment.
    So: make the files that belong together the same length (cut them as layers of one song),
    start them whenever you like, and they always fit.
    - The lowest-numbered channel that is playing decides how long a round is.
    - A file that is shorter than the round is silent for the rest of it; a longer one is cut off.
    - When all three channels are stopped the clock goes back to 0.
    - Playing the file that is already on a channel only changes its volume.
  Make the demo layers once more with:   python tools/make_demo_audio.py

IF A FILE DOES NOT PLAY
    python tools/check_audio_file.py assets_custom/mp3/music/mysong.mp3
  tries every way the game has of reading the file and says which one works (or why none does).
  The game also prints "Sound: ..." for a missing or unreadable file and goes on; the F8 panel
  shows the last of those messages in red.
  MP3 files start with about 25 milliseconds of silence that the encoder adds (some readers cut it
  off, some do not).  For a loop that has to be exact, use .ogg or .wav.
