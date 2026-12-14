"""The special stage as a game mode: what main.py runs while Game_Mode is the special stage (GAME_MODE_SPECIAL_STAGE).

    mode = SpecialStageMode(root, assets, width, height)            # reads data/ss (the files tools/export_special_stage.py made)
    mode.enter(rings=12, extra_life_flags=0, lives=3, continues=0)  # starts it; the sound says the entry sound (vint_base, rng_seed: the dice of the slot machine)
    mode.step(pad.held, pad.pressed)                                # once per frame; True when the stage is over
    mode.draw(surface)                                              # the picture
    mode.sound.take()                                               # what the stage said to the sound driver this frame (like world.sound.take())
    mode.result                                                     # when it is over: what Sonic leaves with

Like the level select this knows nothing of the level the player came from: main.py hands the rings, the lives and the continues in and takes
them out again, and the cave door that started the stage (game/objects/cavesegmenter.py) is not touched.

What the ROM does around the stage (SpecialStage in s2.asm, ~13369):  the sound effect sfx_EnterSS, the screen fades to black, the stage's art is
loaded, the song bgm_SS starts, the stage fades in (the first 22 frames), and `Level_Inactive_flag` ends it (ExitSS).  The `stage` argument is the
number of the maze:  the ROM always loads the second one (S1SS_Load: `moveq #1,d0`), so 1 is the default and the only one a player gets; the other
five (data/ss/stage1.bin ... stage6.bin) are there for `python main.py --special-stage N`.
"""
import os

from engine.assets import Assets
from game.sound import Sound
from game.special import data as special_data
from game.special import stage as special_stage
from game.special import view as special_view

DATA_FOLDER = os.path.join("data", "ss")
MUSIC_AT = 1                           # the song starts on this frame of the stage (after the art is loaded, in the ROM)


class SpecialStageMode:
    def __init__(self, root, assets, width, height, data_folder=None):
        self.root = root
        self.width, self.height = width, height
        self.data = special_data.load(data_folder or os.path.join(root, DATA_FOLDER))
        sheet, anims = assets.sonic()
        roll = [step[0] for step in anims["roll"].steps]
        self.view = special_view.SpecialView(self.data, width, height, sheet, roll)
        self.sound = Sound()
        self.stage = None
        self.result = None
        self.collected = []                # Emerald_count: the emeralds got so far (they stay between two visits to the stage, like the ROM's RAM)

    # ------------------------------------------------------------------------------------------------------------------------------------
    @property
    def active(self):
        return self.stage is not None and not self.stage.finished

    def enter(self, rings=0, extra_life_flags=0, lives=3, continues=0, stage=special_stage.STAGE_INDEX, emeralds=None, vint_base=0, rng_seed=0):
        """Starts the stage.  `rings`, `extra_life_flags` are Saved_ring_count and Saved_extra_life_flags: Obj09 copies them in when it starts."""
        if not 0 <= stage < len(self.data.stages):
            raise ValueError("there is no special stage %r (the files have %d: 0 ... %d)" % (stage, len(self.data.stages), len(self.data.stages) - 1))
        self.sound = Sound()
        self.result = None
        self.stage = special_stage.SpecialStage(
            self.data, stage=stage, sound=self.sound, rings=rings, extra_life_flags=extra_life_flags, lives=lives, continues=continues,
            centre=(self.width // 2, self.height // 2), emeralds=self.collected if emeralds is None else emeralds,
            vint_base=vint_base, rng_seed=rng_seed)
        self.sound.play_name("enter_ss")                          # PlaySfxSpecial sfx_EnterSS
        return self.stage

    def step(self, held, pressed):
        """One frame.  Returns True on the frame the stage is over (and then `result` says what Sonic leaves with)."""
        stage = self.stage
        if stage is None:
            return False
        if stage.finished:
            return True
        stage.step(held, pressed)
        if stage.frame == MUSIC_AT:
            self.sound.play_name("ss_music")                      # PlaySfx bgm_SS
        if stage.finished:
            self.collected = list(stage.emeralds)
            self.result = dict(rings=stage.ring_count, extra_life_flags=stage.extra_life_flags, lives=stage.lives, continues=stage.continues,
                               emeralds=list(stage.emeralds), frames=stage.frame, rng_seed=stage.rng_seed)
            return True
        return False

    def draw(self, surface=None):
        if self.stage is None:
            return surface
        return self.view.draw(self.stage, surface)
