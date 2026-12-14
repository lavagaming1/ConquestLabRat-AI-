"""The camera: follows Sonic.  Port of ScrollHoriz / ScrollVerti (s2.asm ~18135 and ~18220).

How it feels, in plain words
    Horizontal   There is a 16 pixel wide "dead zone" in the middle of the screen.  While Sonic is inside it
                 the camera stands still; when he leaves it the camera moves after him, at most 16 pixels a
                 frame.
    Vertical     On the ground the camera wants Sonic `bias` ($60) pixels from the top of the screen and
                 creeps there slowly (6 px a frame, or 2 px if he is looking up/down).  Running very fast
                 ($800+) or flying through the air lets the camera catch up faster (up to $18 px a frame).

The asm keeps the camera's Y as a 32-bit number (pixel in the top word, fraction in the low word), so
vertical moves smaller than a pixel add up - `y_sub` is that low word.

This hack sets Screen_Y_wrap_value to -1 (LevelSizeLoad), which makes the bottom clamp of the original
S2 code do nothing: the camera is NOT stopped by Camera_Max_Y_pos, Sonic is killed by the bottom
boundary instead (PlayerMaxYBounds).  The port keeps that.

A LEVEL THAT LOOPS (Arid Valley act 2: levels.py wrap_height=$800) has Screen_Y_wrap_value $7FF, and ScrollVerti knows it by the camera's
top limit being -$100 (`cmpi.w #-$100,(Camera_min_Y_pos).w`).  Then
    * the difference between Sonic and the camera is taken modulo the height (`and.w Screen_Y_wrap_value,d0`), so a Sonic who went round the top
      is "just below" the camera, not a whole level away;
    * the camera may go up past the top as far as -$100 (the picture shows the bottom of the level there); when it would go further it comes
      round to the same place at the bottom (`and.w Screen_Y_wrap_value,d1`);
    * going down it is held at Camera_Max_Y_pos, or - when it is already a whole loop past it - brought back by one loop (loc_1C202).
The number the background reads, y_diff, is the asm's 16 bit word: the jump from -$100 to $700 is a whole loop, which does not fit in it, so it
reads 0 - the background does not hear of it.
"""
from engine.m68k import s16, u16

ST_ROLL, ST_AIR = 0x04, 0x02


class Camera:
    def __init__(self, screen_w, screen_h, level_size, y_wrap=0xFFFF):
        self.screen_w = screen_w
        self.screen_h = screen_h
        self.x = 0
        self.y = 0
        self.y_sub = 0                 # low word of the 32-bit Camera_Y_pos
        self.min_x, self.max_x, self.min_y, self.max_y = level_size
        self.y_wrap = y_wrap           # Screen_Y_wrap_value: $FFFF = the level does not loop, $7FF = it loops every $800 pixels
        self.bias = 0x60               # Camera_Y_pos_bias ("Distance_from_top")
        self.h_delay = 0               # Horiz_scroll_delay_val: high byte = frames of "lag"
        self.fast_v_scroll = False     # Fast_V_scroll_flag
        self.max_y_changing = False    # Camera_Max_Y_pos_changing
        self.target_max_y = self.max_y  # Camera_target_max_Y_pos: LevelSizeLoad's long write also puts the level's lowest y here.  A boss that
                                        # wants a smaller arena changes it, and _follow_target_max_y() walks Camera_max_Y_pos towards it
        self.locked = False            # Scroll_lock
        self.x_diff = 0                # how far the camera moved this frame (8.8; the background reads these)
        self.y_diff = 0

    # ---- placing it ------------------------------------------------------------------------
    def place(self, x, y):
        """LoadPlayerPositionAndCamera: Sonic is put at the screen's centre column, $60 from the top."""
        self.x = max(self.min_x, min(x - self.screen_w // 2, self.max_x))
        # CharacterPosAdjustCamera: `subi.w #$60,d0 / bcc.s + / moveq #0,d0` - never above 0, even when the level's top limit is -$100 - and
        # `cmp.w Camera_max_Y_pos,d0 / blt.s + / move.w Camera_max_Y_pos,d0`: never below the camera's lowest place
        y = y - 0x60
        if y < 0:
            y = 0
        if y >= self.max_y:
            y = self.max_y
        self.y = y
        self.y_sub = 0

    # ---- one frame ------------------------------------------------------------------------
    def update(self, sonic):
        """DeformBgLayer: scroll horizontally, then vertically - and then the level events move the lowest place the camera may go to."""
        self.x_diff = self.y_diff = 0
        if not self.locked:
            self._scroll_horiz(sonic)
            self._scroll_verti(sonic)
        self._follow_target_max_y(sonic)            # (DeformBgLayerAfterScrollVert: reached with Scroll_lock set as well)

    def _follow_target_max_y(self, sonic):
        """RunDynamicLevelEventsPointers, the half after the zone's own routine (s2.asm 20108): Camera_max_Y_pos creeps towards
        Camera_target_max_Y_pos, 2 pixels a frame.

          * the target is higher (smaller) than the limit: if the camera is below the target, the limit is first brought up to the camera's
            own row (rounded down to an even number), then it goes up by 2;
          * the target is lower: the limit goes down by 2 - by 8 when the camera is within 8 pixels of it and Sonic is in the air
            (so a falling Sonic is not held up by a limit that is only just moving).

        Nothing happens when the two are equal, which is always the case unless a boss (the worm of Arid Valley act 2) changes the target:
        the level start sets both to the level's lowest y.  (An odd difference would make the limit step over the target and come back, as
        in the original.)"""
        d1 = 2
        if self.target_max_y == self.max_y:
            return
        if (self.target_max_y & 0xFFFF) < (self.max_y & 0xFFFF):          # sub.w / bcc: the target is the smaller number
            d1 = -2
            if (self.y & 0xFFFF) > (self.target_max_y & 0xFFFF):          # cmp.w target,cam_y / bls
                self.max_y = (self.y & 0xFFFF) & ~1                       # move.w d0,max_y / andi.w #-2
        elif ((self.y + 8) & 0xFFFF) >= (self.max_y & 0xFFFF) and (sonic.status & ST_AIR):
            d1 <<= 2                                                      # lsl.w #2,d1: 8 pixels a frame
        self.max_y += d1
        self.max_y_changing = True

    def _scroll_horiz(self, sonic):
        if sonic.teleporting:
            return
        if self.h_delay:
            # the camera looks at where Sonic WAS a few frames ago (set after a spindash release etc.)
            self.h_delay = (self.h_delay - 0x100) & 0xFFFF
            px, _py = sonic.position_history(((self.h_delay >> 8) & 0xFF) + 1)
        else:
            px = sonic.x
        d0 = s16(px - self.x) - (self.screen_w // 2 - 16)     # asm: subi.w #(320/2)-16 - the centre of the screen
        if d0 < 0:                                              # too far left of the dead zone
            new_x = max(self.x + max(d0, -16), self.min_x)      # <= 16 pixels a frame, never past the limit
        else:
            d0 -= 16
            if d0 < 0:                                          # inside the dead zone: stand still
                return
            new_x = min(self.x + min(d0, 16), self.max_x)
        self.x_diff = (new_x - self.x) << 8
        self.x = new_x

    def _scroll_verti(self, sonic):
        bias = self.bias
        d0 = u16(sonic.y - self.y)
        if self.min_y == -0x100:                       # `cmpi.w #-$100,(Camera_min_Y_pos).w / bne.s`: a level that loops
            d0 &= self.y_wrap                          # and.w Screen_Y_wrap_value,d0
        if sonic.status & ST_ROLL:
            d0 = u16(d0 - 5)
        if sonic.status & ST_AIR:
            # In the air the camera only follows when Sonic leaves a window of +-$20 around the bias.
            d0 = u16(d0 + 0x20)
            below_window = d0 < bias               # asm: sub.w bias,d0 / bcs
            d0 = u16(d0 - bias)
            if below_window:
                speed, limit = 0x1800, 0x18         # loc_1C1B0 "fast" (S3K levels)
            else:
                above_window = d0 < 0x40            # asm: subi.w #$40,d0 / bcc
                d0 = u16(d0 - 0x40)
                if above_window:
                    self.max_y_changing = False     # (no effect in this hack, see the docstring)
                    self.y_diff = 0
                    return
                speed, limit = 0x1800, 0x18
        else:
            d0 = u16(d0 - bias)
            if d0 == 0:
                self.max_y_changing = False
                self.y_diff = 0
                return
            if bias != 0x60:                        # looking up / down: creep
                speed, limit = 0x200, 2
            elif self.fast_v_scroll or abs(s16(sonic.ground_vel)) >= 0x800:
                speed, limit = 0x1800, 0x18
            else:
                speed, limit = 0x600, 6
        self._move_y(s16(d0), speed, limit)

    def _move_y(self, d0, speed, limit):
        """loc_1C1FA / loc_1C1D8 / loc_1C1C8: move by `speed` (8.8 pixels) when far away, else exactly d0."""
        old = (self.y << 16) | self.y_sub
        if d0 > limit:                               # scroll down
            new_long = old + (speed << 8)
            new_y, new_sub = new_long >> 16, new_long & 0xFFFF
            new_y, old = self._clamp_bottom(new_y, old)
        elif d0 < -limit:                            # scroll up
            new_long = old - (speed << 8)
            new_y, new_sub = new_long >> 16, new_long & 0xFFFF
            new_y = self._clamp_top(new_y)
        else:                                        # close enough: exactly there (fraction is dropped)
            new_y, new_sub = s16(d0 + self.y), 0
            if d0 < 0:
                new_y = self._clamp_top(new_y)
            else:
                new_y, old = self._clamp_bottom(new_y, old)
        # y_diff is the asm's word `ror.l #8,d3 / move.w d3,(a4)`: bits 8-23 of the move.  A move of a whole loop (the camera comes round
        # from -$100 to $700) is $80000 in 8.8 pixels: it does not fit, the word is 0 - and the background that reads it hears nothing.
        self.y_diff = s16(((((new_y << 16) | new_sub) - old) >> 8) & 0xFFFF)
        self.y, self.y_sub = new_y, new_sub

    def _clamp_top(self, y):
        """loc_1C1E2: the camera went up to `y`."""
        if y > self.min_y:
            return y
        if y > -0x100:
            return self.min_y
        if self.y_wrap == 0xFFFF:
            return y                                 # (a level that does not loop: a move of 256 pixels in one frame never happens)
        return y & self.y_wrap                       # at -$100 or less: round the top and out at the bottom (and.w Screen_Y_wrap_value,d1)

    def _clamp_bottom(self, y, old):
        """loc_1C202: the camera went down to `y`; `old` is the long it came from.  Returns (y, old).

        Below Camera_Max_Y_pos the camera is either held there or - when it is a whole loop past it - brought back by one loop (the old
        position with it, so the move does not count as a move).  In a level that does not loop Screen_Y_wrap_value + 1 is 0: nothing happens
        at all, the camera is NOT stopped by Camera_Max_Y_pos (see the top of this file)."""
        if y < self.max_y:
            return y, old
        loop = (self.y_wrap + 1) & 0xFFFF
        if loop == 0:
            return y, old
        if (y & 0xFFFF) < loop:                      # sub.w d3,d1 / bcs.s loc_1C216: not a whole loop past the limit
            return self.max_y, old
        return (y - loop), old - (loop << 16)        # sub.w d3,d1 / sub.w d3,(a1)
