"""The level select: the game mode that lets you pick a zone and an act, and starts it.

The original game has one too (a game mode of its own, GameModeID_LevelSelect): a list of zones, Up / Down move the cursor, Start writes the
chosen zone and act into (Current_zone).w and the game goes into the level mode, which loads whatever that word says.  This is the same thing:

    UP / DOWN              the next / the previous zone (it goes round: Up on the first one lands on the last)
    LEFT / RIGHT           the act of that zone (every zone remembers the act you chose for it).  An act that has sections (the cave of Arid
                           Valley act 1) lists them right after it: ACT 1, ACT 1 SEC 2, ACT 2
    ENTER, Space, Z, X, C  Start: write (Current_zone).w and play
    PAGE UP / PAGE DOWN    one page up / down       HOME / END   the first / the last zone
    ESC                    quit the game (main.py handles it)

The list is levels.ZONES, one row per zone in the order of the table - the place in the list is the zone number, and the number is written in
hex in the row ($04) the way the asm and the level editor write it.  A table that has more zones than fit on the screen scrolls.

How it is used (main.py has the real thing):

    select = LevelSelect(levels.ZONES)
    select.enter(game.current_zone, pygame.key.get_pressed())    # open it with the cursor on the zone you were in
    word = select.step(pygame.key.get_pressed())                # once per frame; None, or the (Current_zone).w that was chosen
    select.draw(surface)                                        # the picture of the screen

Nothing in here touches the game itself: it only turns key presses into a word.  The buttons come from a game.input.Pad, so the screen reads
Up / Down / Start the way the asm reads Ctrl_1_Held and Ctrl_1_Press.  (pygame's own key repeat is not used: it would repeat Enter and F1 in the
levels too.  The screen repeats a held direction itself.)
"""
import pygame

import config
from engine import pixelfont, zones
from game import input as pad

W, H = config.SCREEN_W, config.SCREEN_H

ROW_H = 9                     # one row of the list: 7 pixels of letters and 2 of air
LIST_TOP = 30                 # where the first row of the list is
FOOT_H = 40                   # what is kept free under the list: the line that says what Start writes, and the help
REPEAT_FIRST = 18             # a direction that is held starts to repeat after this many frames (0.3 seconds) ...
REPEAT_EVERY = 3              # ... and then moves every 3 frames (20 rows a second)

BACKGROUND, BAR, CURSOR = (10, 10, 36), (34, 34, 96), (62, 62, 150)
YELLOW, WHITE, GREY, CYAN, DIM = (255, 238, 0), (255, 255, 255), (150, 150, 170), (80, 255, 255), (110, 110, 140)

NAME_X = 52                   # where the zone's name starts (after the cursor and the number)


class LevelSelect:
    def __init__(self, zone_table, width=W, height=H):
        self.zones = zone_table
        self.count = min(len(zone_table), 0x100)        # the zone number is one byte of the word
        self.width, self.height = width, height
        self.pad = pad.Pad()
        self.row = 0                                    # the zone the cursor is on (its number)
        self.acts = [1] * self.count                    # the act chosen for every zone
        self.sections = [0] * self.count                # ... and its section (CurrentIndoorSection: 0 = the act itself)
        self.top = 0                                    # the zone in the first row of the screen
        self._held = {"v": [0, 0], "h": [0, 0]}         # per axis: [the direction that is held, how many frames it has been held]

    # ------------------------------------------------------------------------------------------
    # what the list looks like
    # ------------------------------------------------------------------------------------------
    @property
    def visible(self):
        """How many rows of the list fit on the screen."""
        return max(3, (self.height - LIST_TOP - FOOT_H) // ROW_H)

    def selected_word(self):
        """What Start writes: (Current_zone).w of the zone and act the cursor is on."""
        return zones.zone_word(self.row, self.acts[self.row])

    def selected_section(self):
        """What Start writes into CurrentIndoorSection: 0 for an act, the section's number for one of its sections."""
        return self.sections[self.row]

    def selected_level(self):
        """The name of the level that word is ("acts2", or "avz1s2" for a section)."""
        return zones.level_for_word(self.zones, self.selected_word(), self.selected_section())

    def stages(self, row):
        """[(act, section)] of a zone, in the order Left / Right visits them (engine/zones.py stages_of_zone)."""
        return zones.stages_of_zone(self.zones[row])

    # ------------------------------------------------------------------------------------------
    # moving
    # ------------------------------------------------------------------------------------------
    def enter(self, word=0, keys=None, section=0):
        """Opens the screen with the cursor on the zone and act of `word` (a (Current_zone).w), and on its section when `section` is not 0.
        `keys` = pygame.key.get_pressed(): buttons that are down at this moment (the key that opened the screen, a jump button ...) do not
        count as presses."""
        zone, act = zones.split_zone_word(word)
        self.row = min(zone, self.count - 1)
        self.acts[self.row] = min(max(act, 1), len(self.zones[self.row]["acts"]))
        self.sections[self.row] = section if (self.acts[self.row], section) in self.stages(self.row) else 0
        self.top = self.row - self.visible // 2             # (the cursor in the middle of the list)
        self._clamp_top()
        self._held = {"v": [0, 0], "h": [0, 0]}
        if keys is not None:                                    # (the pad now knows these buttons are down: the next frame sees no NEW press)
            self.pad.update_from_keyboard(keys, pygame)
            self._held["v"][0] = self._axis(pad.UP, pad.DOWN)
            self._held["h"][0] = self._axis(pad.LEFT, pad.RIGHT)

    def _axis(self, minus, plus):
        held = self.pad.held
        return (-1 if held & minus else 0) + (1 if held & plus else 0)

    def _autorepeat(self, axis, direction):
        """The direction (-1, 0, +1) the cursor moves on THIS frame.  A direction counts when it goes down, and again - after a pause - every
        few frames while it stays down."""
        state = self._held[axis]
        if direction == 0:
            state[:] = [0, 0]
            return 0
        if state[0] != direction:
            state[:] = [direction, 0]
            return direction
        state[1] += 1
        if state[1] >= REPEAT_FIRST and (state[1] - REPEAT_FIRST) % REPEAT_EVERY == 0:
            return direction
        return 0

    def _clamp_top(self):
        self.top = max(0, min(self.top, self.count - self.visible))

    def _go(self, row):
        """The cursor to zone `row`, and the list scrolls just far enough to show it."""
        self.row = row
        if row < self.top:
            self.top = row
        elif row >= self.top + self.visible:
            self.top = row - self.visible + 1
        self._clamp_top()

    def change_act(self, step):
        """The next (+1) / the previous (-1) place of the zone under the cursor - an act, or a section of one - it goes round."""
        stages = self.stages(self.row)
        here = stages.index((self.acts[self.row], self.sections[self.row])) if (self.acts[self.row], self.sections[self.row]) in stages else 0
        self.acts[self.row], self.sections[self.row] = stages[(here + step) % len(stages)]

    def key_down(self, key):
        """The keys the pad does not have: PageUp / PageDown move one page, Home / End go to the first / the last zone."""
        page = max(1, self.visible - 1)
        if key == pygame.K_PAGEUP:
            self._go(max(0, self.row - page))
        elif key == pygame.K_PAGEDOWN:
            self._go(min(self.count - 1, self.row + page))
        elif key == pygame.K_HOME:
            self._go(0)
        elif key == pygame.K_END:
            self._go(self.count - 1)

    def step(self, keys):
        """One frame.  `keys` = pygame.key.get_pressed().  Returns the (Current_zone).w when Start or a jump button went down this frame, else None."""
        p = self.pad
        p.update_from_keyboard(keys, pygame)
        up_down = self._autorepeat("v", self._axis(pad.UP, pad.DOWN))
        left_right = self._autorepeat("h", self._axis(pad.LEFT, pad.RIGHT))
        if up_down:
            self._go((self.row + up_down) % self.count)
        if left_right:
            self.change_act(left_right)
        if p.pressed & (pad.START | pad.JUMP):
            return self.selected_word()
        return None

    # ------------------------------------------------------------------------------------------
    # the picture
    # ------------------------------------------------------------------------------------------
    def draw(self, surface):
        """Draws the screen on `surface` (a Surface of width x height) and gives it back."""
        w, h = self.width, self.height
        text, width_of = pixelfont.draw_text, pixelfont.text_width
        surface.fill(BACKGROUND)
        pygame.draw.rect(surface, BAR, (0, 0, w, 22))
        text(surface, "LEVEL SELECT", 10, 4, YELLOW, scale=2)
        zones_text = "%d ZONES" % self.count
        text(surface, zones_text, w - 10 - width_of(zones_text), 8, GREY)

        act_right = w - 14                                      # the act column ends here (a scroll bar is to the right of it)
        act_left = act_right - width_of("< ACT 9 SEC 9 >")
        name_chars = (act_left - NAME_X - 8) // pixelfont.ADVANCE
        for i in range(self.top, min(self.top + self.visible, self.count)):
            y = LIST_TOP + (i - self.top) * ROW_H
            zone, selected = self.zones[i], i == self.row
            if selected:
                pygame.draw.rect(surface, CURSOR, (6, y - 1, w - 12, ROW_H))
            ink = YELLOW if selected else WHITE
            text(surface, ">" if selected else " ", 10, y, ink)
            text(surface, "$%02X" % i, 22, y, ink if selected else GREY)
            name = zone["name"].upper()
            if len(name) > name_chars:
                name = name[:max(1, name_chars - 2)] + ".."
            text(surface, name, NAME_X, y, ink)
            many = len(self.stages(i)) > 1
            label = "ACT %d" % self.acts[i] + (" SEC %d" % self.sections[i] if self.sections[i] else "")
            act = ("< %s >" if selected and many else "%s") % label
            text(surface, act, act_right - width_of(act), y, ink if many or selected else DIM)

        if self.count > self.visible:                           # a scroll bar: where the screen is in the table
            track_y, track_h = LIST_TOP - 1, self.visible * ROW_H
            pygame.draw.rect(surface, BAR, (w - 9, track_y, 3, track_h))
            thumb_h = max(6, track_h * self.visible // self.count)
            thumb_y = track_y + (track_h - thumb_h) * self.top // (self.count - self.visible)
            pygame.draw.rect(surface, GREY, (w - 9, thumb_y, 3, thumb_h))

        foot = h - FOOT_H
        pygame.draw.rect(surface, BAR, (6, foot, w - 12, 1))
        word = self.selected_word()
        text(surface, "CURRENT_ZONE = $%04X    LEVEL %s" % (word, (self.selected_level() or "?").upper()) +
             ("    SECTION %d" % self.sections[self.row] if self.sections[self.row] else ""), 10, foot + 6, CYAN)
        text(surface, "UP DOWN: ZONE    LEFT RIGHT: ACT", 10, foot + 18, GREY)
        text(surface, "ENTER OR JUMP: PLAY    ESC: QUIT", 10, foot + 28, GREY)
        return surface
