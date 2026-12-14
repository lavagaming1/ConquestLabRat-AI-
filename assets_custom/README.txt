assets_custom/  -  YOUR pictures for the game
==============================================

Anything you put in this folder is used INSTEAD of the game's own file with the same
name in assets/.  Nothing in assets/ is ever changed, so you can always go back:
delete your file here (or press "Go back to the game's own" in the sprite importer)
and the game's original is used again.

The easy way to make these files:

    python tools/sprite_importer.py

It opens a page in your web browser (no internet, nothing to install - it only needs
Python).  You open a sprite sheet or some PNG files, cut them into frames, put each
frame's origin where you want it, build animations, press Save - and the files appear
in this folder.  The README.md of the game explains the whole thing
("Using your own sprites").

What is in here (the same layout as assets/):

    assets_custom/objects/miner.png          all the frames of the sheet in one picture
    assets_custom/objects/miner.json         where every frame is, and its origin
    assets_custom/objects/miner.night.png    the same, darker, for the Sonic 4 boss event (optional)
    assets_custom/objects/miner_anims.json   the animations (optional)
    assets_custom/sonic/...                  the same for Sonic's own sheets

When the game starts it says what it found:

    Using your own art from assets_custom/: objects/miner

If one of your files is broken (a frame outside its picture, a name that is missing ...)
the game prints   WARNING: ...   with the reason and uses its own file for that sheet, so
a mistake here can never stop the game from starting.

You can also write the .png / .json files by hand or with another tool: the format is
described in the game's README.md under "The sprite system".
