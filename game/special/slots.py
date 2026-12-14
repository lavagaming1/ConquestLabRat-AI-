"""The slot machine of the special stage: the cage Sonic is caught in, the three reels, what they pay, and the rings and spikes that fly into him.

In the hack the Sonic 2 casino slot machine lives inside the Sonic 1 maze.  A cage sits somewhere in the maze (a Sonic 3 style object, `loc_4BF62` in
s2.asm); when Sonic touches it he is held in its middle, the maze spins 16 times as fast, the picture of a slot machine behind the maze shows three
reels, and when they stop they pay rings (they fly into Sonic one by one) or - when Eggman comes up - throw spikes at him that take rings away.  Then the
cage lets him go in the direction the maze is turned.

This file is the asm done again line by line - the names of the asm are in the comments and the numbers are the asm's, bytes stay bytes:

    SlotMachine.cycle            Slots_CycleOptions (s2.asm 6731): the machine's state machine, once a frame at the end of the loop
    SlotMachine.update_reels     sub_4C6D6: one reel's picture is redrawn each frame (the three go round)
    SlotMachine.pay              sub_4C7A2 and sub_4C88E / 4C89C / 4C8A0: what the three pictures pay
    Cage.update                  loc_4BF9A and its four states off_4C01E (wait, spin, let go, wait)
    RingPayout / SpikePayout     loc_1A9EE / loc_4C374: the things that fly into Sonic

The machine's RAM is one little block (a4 = SStage_scalar_result_0+2 in the asm); `SlotMachine.v` is that block, byte for byte:

    v[0]        the state: 0 start, 4 draw the reels once, 8 start spinning, $C slow down, $10 stop one by one, $18 idle
    v[1]        a counter (how many rounds of pictures are left, then how many frames until the reels start to stop)
    v[3]        which reel's picture is redrawn next (0, 4, 8)
    v[4], v[5]  the result: v[4] = the first picture, v[5] = the other two (second * 16 + third); after `pay` the word v[4..5] is what it pays
    v[6..$11]   the three reels, 6 bytes each: v[6+6k..] = (position word, speed byte, state byte) - the word at v[6] is the position, v[8] the speed, v[9] the state
                (the asm indexes them as 6 + 4k: a reel is 4 bytes - word, byte, byte - and the block of one reel is at v[6 + 4k])

Reel pictures are 4 bits a pixel, 32 x 32, 16 tiles one tile column after another (the way ArtUnc_SlotOptions keeps them); a reel is a strip of 8 of them
(the tables reel1 / reel2 / reel3 say which picture is in each of the 8 places) and its position is how far the strip has turned: bits 8-10 the place,
bits 3-7 the row of the picture, bits 0-2 a fraction.  Each frame the part of the strip that is in the window is copied into the reel's 16 tiles.
"""
from engine import level as L
from engine import m68k
from game.special import stage as S

PICTURE_BYTES = 0x200               # one reel picture: 16 tiles of 32 bytes
FLY_FRAMES_RING = 0x1A              # loc_4C0AA..: how long a ring flies before it reaches Sonic ($40(a1))
FLY_FRAMES_SPIKE = 0x1E
MAX_ALIVE = 0x10                    # at most 16 rings / spikes flying at a time
SPIKES_TO_THROW = 0x64              # loc_4C0AA: Eggman throws 100 spikes
RING_ART = 0x27B2                   # make_art_tile($7B2,1,0): the ring's tiles, palette line 1
SPIKE_ART = 0x2297                  # the spike
CAGE_ART = 0x2288                   # make_art_tile($288,1,0): the cage
ANI_RING = (5, 4, 5, 6, 7, 0xFC, 0xFF)            # Ani_Ring: the ring that arrived sparkles: frames 4 - 7, then the object ends
ANI_FLYING = (1, 0, 1, 2, 3, 0xFF)                # Ani_1AA66: the ring that flies spins: frames 0 - 3, round and round


def u8(v):
    return v & 0xFF


def s8(v):
    v &= 0xFF
    return v - 0x100 if v & 0x80 else v


def ror8(v, n):
    v &= 0xFF
    n &= 7
    return ((v >> n) | (v << (8 - n))) & 0xFF if n else v


def rol8(v, n):
    return ror8(v, 8 - (n & 7))


class SlotMachine:
    """Slots_CycleOptions and everything it calls."""

    def __init__(self, stage):
        self.stage = stage
        data = stage.data
        self.tables = data.slot_tables
        self.strips = (self.tables["reel1"], self.tables["reel2"], self.tables["reel3"])    # byte_4C8CC / 8D4 / 8DC: three strips of 8, one after another
        self.v = bytearray(0x12)                    # (a4): the machine's variables, see the top of the file
        self.busy = 0                               # SStage_scalar_result_0: the machine is in use (-1) - the cage will not catch Sonic then
        self.pictures = data.slot_pictures          # ArtUnc_SlotOptions
        self.picture_tiles = data.slot_picture_tiles          # ArtTile_ArtUnc_Slot_Pic1 / 2 / 3: where the three reels' tiles are
        self.updates = {}                           # tile number -> the 512 bytes that go there (the DMA queue; game/special/view.py takes them)

    # ---- the variables ------------------------------------------------------------------------------------------------------------------
    def word(self, at):
        return (self.v[at] << 8) | self.v[at + 1]

    def set_word(self, at, value):
        self.v[at] = (value >> 8) & 0xFF
        self.v[at + 1] = value & 0xFF

    @property
    def payout(self):
        """SStage_scalar_result_1+2 = the word at v[4]: the rings to pay (positive, 0 = nothing) or a negative number: spikes."""
        return S.s16(self.word(4))

    @payout.setter
    def payout(self, value):
        self.set_word(4, value & 0xFFFF)

    @property
    def vint(self):
        return self.stage.vint

    # ---- Slots_CycleOptions ---------------------------------------------------------------------------------------------------------------
    def cycle(self):
        handler = {0x00: self.state_init, 0x04: self.state_draw, 0x08: self.state_start, 0x0C: self.state_spin, 0x10: self.state_stop,
                   0x14: self.state_pay}.get(self.v[0])
        if handler:                                 # $18 (idle) is an `rts`
            handler()

    def state_init(self):
        """loc_4C416: the reels start somewhere (it depends on the frame counter), slowly."""
        v = self.v
        for i in range(0x12):
            v[i] = 0
        d0 = u8(self.vint)                          # move.b (V_int_run_count+3).w,d0
        v[6] = d0
        d0 = ror8(d0, 3)
        v[0xA] = d0
        d0 = ror8(d0, 3)
        v[0xE] = d0
        for at in (7, 0xB, 0xF, 8, 0xC, 0x10):
            v[at] = 8
        v[1] = 1
        v[0] = u8(v[0] + 4)

    def state_draw(self):
        """loc_4C462: one round of redrawing the three pictures, then the machine waits (state $18)."""
        v = self.v
        self.update_reels()
        if v[1]:
            return
        v[0] = 0x18
        self.set_word(8, 0)
        self.set_word(0xC, 0)
        self.set_word(0x10, 0)

    def state_start(self):
        """loc_4C480: the reels get their speeds, and the result is chosen: some results come up more often (byte_4C8B4), the others are random."""
        v = self.v
        low, second = u8(self.vint), u8(self.vint >> 8)
        v[8] = u8((low & 7) - 4 + 0x30)
        v[0xC] = u8((rol8(low, 4) & 7) - 4 + 0x30)
        v[0x10] = u8((second & 7) - 4 + 0x30)
        v[1] = 2
        v[3] = 0
        v[9] = 0
        v[0xD] = 0
        v[0x11] = 0
        v[0] = u8(v[0] + 4)
        d0 = ror8(low, 3)
        picks = self.tables["picks"]
        at = 0
        while True:                                 # loc_4C4DC: d0 - (a2)+ until it borrows
            if at + 2 >= len(picks) or picks[at] == 0xFF:       # (the table ends with $FF, $F, $FF; a table without that end is read as if it had)
                at = min(at, max(len(picks) - 3, 0))
                break
            if d0 < picks[at]:
                break
            d0 = u8(d0 - picks[at])
            at += 3
        if picks[at] != 0xFF:
            v[4] = picks[at + 1]
            v[5] = picks[at + 2]
            return
        d0, self.stage.rng_seed = m68k.random_number(self.stage.rng_seed)      # loc_4C4F8: a random result
        d0 = (d0 & 0xFFFF0000) | ((d0 + (self.vint & 0xFFFF)) & 0xFFFF)       # add.w (V_int_run_count+2).w,d0
        word = d0 & 0xFFFF
        word = ((word >> 4) | (word << 12)) & 0xFFFF                           # ror.w #4,d0
        v[4] = self.strips[0][word & 7]
        word >>= 3                                                             # lsr.w #3,d0
        d2 = (self.strips[1][word & 7] << 4) & 0xFF
        word >>= 3
        d2 |= self.strips[2][word & 7]
        v[5] = d2

    def state_spin(self):
        """loc_4C540: the reels spin at full speed for a while (v[1] rounds), then get ready to stop."""
        v = self.v
        self.update_reels()
        if v[1]:
            return
        v[8] = u8(v[8] + 0x30)
        v[0xC] = u8(v[0xC] + 0x30)
        v[0x10] = u8(v[0x10] + 0x30)
        v[1] = u8((u8(self.vint) & 0xF) + 0xC)
        v[2] = 0
        v[0] = u8(v[0] + 4)

    def state_stop(self):
        """loc_4C576: the reels stop one after the other, each on its picture."""
        v = self.v
        self.update_reels()
        if v[9] == 0xC and v[0xD] == 0xC and v[0x11] == 0xC:
            return self.state_pay()
        d0 = v[3]                                   # (update_reels has moved this on: the reel looked at is the NEXT one)
        a1 = 6 + d0
        strip = self.strips[d0 // 4]
        sub = v[a1 + 3]
        if sub == 0:
            self.reel_wait(a1, strip)
        elif sub == 4:
            self.reel_slow(a1, strip)
        elif sub == 8:
            self.reel_settle(a1)

    def target(self):
        """sub_4C5C4: the picture the reel (v[3]) has to stop on - a part of the result word."""
        d0 = self.v[3]
        d1 = self.word(4)
        if d0:
            d1 >>= d0
        d1 &= 7
        if d1 > 6:
            d1 -= 2
        return d1

    def put_target(self, d1):
        """sub_4C5E0: writes a picture number into the reel's part of the result word."""
        d0 = self.v[3]
        d1 &= 0xF
        d2 = 0xFFF0
        if d0:
            d1 = (d1 << d0) & 0xFFFF
            d2 = ((d2 << d0) | (d2 >> (16 - d0))) & 0xFFFF
        self.set_word(4, (self.word(4) & d2) | d1)
        self.set_word(4, self.word(4) & 0x777)

    def reel_wait(self, a1, strip):
        """loc_4C602: the reel waits for its turn, then watches for its picture to pass."""
        v = self.v
        if v[3] == 0:
            if not v[1] & 0x80:                     # tst.b 1(a4) / bmi
                return
        elif s8(v[a1 - 1]) < 8:                     # cmpi.b #8,-1(a1) / bge: the reel before this one is not far enough
            return
        d1 = self.target()
        place = (((self.word(a1) - 0xA0) & 0xFFFF) >> 8) & 7
        if strip[place] != d1 & 0xFF:
            return
        v[a1 + 3] = u8(v[a1 + 3] + 4)               # loc_4C632
        v[a1 + 2] = 0x60

    def reel_slow(self, a1, strip):
        """loc_4C63E: the reel slows down until its picture is in the window."""
        v = self.v
        d1 = self.target()
        place = ((self.word(a1) + 0xF0) & 0x700) >> 8
        if strip[place] == d1 & 0xFF:
            return self.reel_stops(a1, strip)
        if v[a1 + 2] > 0x20:                        # bls: unsigned
            v[a1 + 2] = u8(v[a1 + 2] - 0xC)
        if s8(v[a1 + 2]) <= 0x18:                   # bgt: signed
            return
        if v[a1 + 1] > 0x80:                        # cmpi.b #-$80,1(a1) / bls
            return
        v[a1 + 2] = u8(v[a1 + 2] - 2)

    def reel_stops(self, a1, strip):
        """loc_4C67C: the picture is there: the reel is put exactly on it and begins to settle."""
        v = self.v
        d0 = (self.word(a1) + 0x80) & 0xFFFF
        d1 = ((d0 & 0x700) - 0x10) & 0xFFFF
        self.set_word(a1, d1)
        picture = strip[(d0 >> 8) & 7]
        self.put_target(picture)
        v[a1 + 2] = 0xF8
        v[a1 + 3] = u8(v[a1 + 3] + 4)

    def reel_settle(self, a1):
        """loc_4C6A8: the reel creeps on until it lies on a row boundary, then it is finished."""
        v = self.v
        if v[a1 + 1]:
            return
        v[a1 + 2] = 0
        v[a1 + 3] = u8(v[a1 + 3] + 4)

    def state_pay(self):
        """loc_4C6BC: all three have stopped: what do they pay?  (Then the machine is idle: state $18.)"""
        v = self.v
        self.set_word(8, 0)
        self.set_word(0xC, 0)
        self.set_word(0x10, 0)
        v[1] = 0
        self.pay()
        v[0] = 0x18

    # ---- the pictures of the reels ---------------------------------------------------------------------------------------------------------
    def update_reels(self):
        """sub_4C6D6: moves the reel whose turn it is by its speed and, when it has moved a row, redraws its 16 tiles from the strip."""
        v = self.v
        d0 = v[3]
        a1 = 6 + d0
        strip = self.strips[d0 // 4]
        if d0 == 0:
            v[3] = u8(v[3] + 4)
        elif d0 == 4:
            v[3] = u8(v[3] + 4)
        else:
            v[3] = 0
            v[1] = u8(v[1] - 1)
        tiles = self.picture_tiles[min(d0 // 4, 2)]
        old = self.word(a1)
        new = (old - s8(v[a1 + 2])) & 0xFFFF
        self.set_word(a1, new)
        d3 = new & 0x7F8
        if (old & 0x7F8) == d3:
            return
        buffer = bytearray(0x200)

        def source(position):                       # sub_4C77C: where row `position` of the strip is in the picture data
            picture = strip[(position >> 8) & 7] & 7
            return picture * PICTURE_BYTES + ((position & 0xF8) >> 1)
        a2 = source(d3)
        for row in range(0x20):                     # 32 rows: each is 4 bytes of each of the 4 tile columns
            for column in range(4):
                at = column * 0x80
                buffer[at + row * 4: at + row * 4 + 4] = self.pictures[a2 + at: a2 + at + 4]
            a2 += 4
            d3 = (d3 & 0xFF00) | ((d3 + 8) & 0xFF)          # addq.b #8,d3 (a byte add: no carry into the place)
            if d3 & 0xFF == 0:                      # / bne: it wrapped - past the last row of this picture: the next picture of the strip
                d3 = (d3 + 0x100) & 0x700
                a2 = source(d3)
        self.updates[tiles] = bytes(buffer)

    # ---- sub_4C7A2: the pay ---------------------------------------------------------------------------------------------------------------
    def pay(self):
        """What the result pays - the word v[4..5] becomes the rings (a number) or -1 (spikes).  v[4] is the first picture, the others are in v[5]."""
        v = self.v
        pay = self.tables["pay"]
        first = v[4]
        d2 = (v[5] & 0xF0) >> 4
        d3 = v[5] & 0xF

        def paid(number):                           # sub_4C88E: the pay of a picture
            return pay[number & 0xFFFF] if (number & 0xFFFF) < len(pay) else 0

        def result(value):
            self.set_word(4, value & 0xFFFF)

        pair = (4 if d2 == first else 0) + (8 if d3 == first else 0)
        if pair == 12:                              # all three the same
            return result(paid(d2))
        if pair == 8:                               # loc_4C7E0: the third is like the first
            if d3 == 0:
                return result(paid(d2) * 4)
            if d2 == 0:
                return result(paid(d3) * 2)
        elif pair == 4:                             # loc_4C80E: the second is like the first
            if d2 == 0:
                return result(paid(d3) * 4)
            if d3 == 0:
                return result(paid(d2) * 2)
        # loc_4C838
        if d2 == d3:
            if first == 0:
                return result(paid(d2) * 2)
            if d2 == 0:
                return result(paid(first & 0xF) * 4)
        # loc_4C86C: no pair worth anything: 2 rings for every bar (picture 6)
        bars = 2 * ((first == 6) + (d2 == 6) + (d3 == 6))
        result(bars)


class Flyer:
    """What the cage's payouts have in common: something that starts on a circle around the cage and flies into its middle - each frame it covers a sixteenth
    of the way left (positions are 16.16 numbers) - and does something when it gets there."""

    def __init__(self, cage, angle, frames, art, label, priority):
        self.cage = cage
        self.label = label
        self.art = art
        self.priority = priority
        self.life = frames                          # $40(a0)
        self.target_x, self.target_y = cage.x, cage.y         # $3C / $3E
        sin, cos = m68k.calc_sine(angle)
        self.px = (((cos >> 1) + self.target_x) & 0xFFFF) << 16      # $34: x as a 16.16 number
        self.py = (((sin >> 1) + self.target_y) & 0xFFFF) << 16      # $38
        self.dead = False
        self.frame = 0                              # mapping_frame

    @property
    def x(self):
        return (self.px >> 16) & 0xFFFF

    @property
    def y(self):
        return (self.py >> 16) & 0xFFFF

    def approach(self):
        d0 = S.s32(self.px - (self.target_x << 16)) >> 4          # sub.l d1,d0 / asr.l #4,d0 / sub.l d0,$34(a0)
        self.px = S.u32(self.px - d0)
        d0 = S.s32(self.py - (self.target_y << 16)) >> 4
        self.py = S.u32(self.py - d0)


class SpikePayout(Flyer):
    """loc_4C374: a spike flies into Sonic and takes a ring (when he has one)."""

    def __init__(self, cage, angle):
        super().__init__(cage, angle, FLY_FRAMES_SPIKE, SPIKE_ART, "Map_SlotSpike", 4)

    def update(self, stage):
        self.approach()
        self.life -= 1
        if self.life:
            return
        self.cage.alive -= 1                        # movea.l $2E(a0),a1 / subq.w #1,(a1)
        if stage.scalar_index_2 >= 5:
            stage.scalar_index_2 = 0
            stage.sound.play_name("ss_spike_hit")
        if stage.ring_count:
            stage.ring_count -= 1
        self.dead = True                            # DeleteObject.NoList


class RingPayout(Flyer):
    """loc_1A9EE: a ring flies into Sonic (3 steps: fly, sparkle, delete) and gives him one ring when it gets there."""

    def __init__(self, cage, angle):
        super().__init__(cage, angle, FLY_FRAMES_RING, RING_ART, "Obj25_MapUnc_12382", 3)
        self.routine = 0
        self.anim_frame = 0                         # anim_frame / anim_frame_duration: the state of Animate_Sprite, which both of the scripts share
        self.duration = 0

    def animate(self, script):
        """Animate_Sprite (s2.asm 84883 ...) for a one-script animation: the delay counts down; then the next frame of the script is shown."""
        if self.duration:
            self.duration -= 1
            return
        self.duration = script[0]                   # the counter had run out (subq.b #1 borrowed): reload it from the script's first byte
        at = 1 + self.anim_frame
        d0 = script[at] if at < len(script) else 0xFF
        if d0 & 0x80:
            d0 = (d0 + 1) & 0xFF
            if d0 == 0:                             # $FF: start again
                self.anim_frame = 0
                d0 = script[1]
            else:
                d0 = (d0 + 1) & 0xFF
                if d0 == 0:                         # $FE: go back n frames
                    back = script[at + 1]
                    self.anim_frame = u8(self.anim_frame - back)
                    d0 = script[1 + self.anim_frame]
                else:
                    d0 = (d0 + 1) & 0xFF
                    if d0 == 0:                     # $FD: another animation (never used here)
                        return
                    d0 = (d0 + 1) & 0xFF
                    if d0 == 0:                     # $FC: the object's routine goes on
                        self.routine += 2
                        self.duration = 0
                        self.anim_frame += 1
                    return
        self.frame = d0
        self.anim_frame += 1

    def update(self, stage):
        if self.routine == 0:
            self.approach()
            self.animate(ANI_FLYING)
            self.life -= 1
            if self.life:
                return
            self.cage.alive -= 1
            stage.give_ring()                       # jsr GiveRing
            self.routine = 2
            self.cage.machine.busy = 0              # clr.w SStage_scalar_result_0 ("new")
        if self.routine == 2:                       # loc_1AA56 (the code goes straight on into it)
            self.animate(ANI_RING)
        elif self.routine == 4:                     # loc_1AA62
            self.dead = True


class Cage:
    """The cage object (loc_4BF62 / loc_4BF9A) with the slot machine's variables."""

    def __init__(self, stage, x, y):
        self.stage = stage
        self.mech_x, self.mech_y = x & 0xFFFF, y & 0xFFFF          # Mech_X / Mech_Y: where it really is (the maze turns around Sonic: where it seems to be is x, y)
        self.x, self.y = self.mech_x, self.mech_y
        self.machine = SlotMachine(stage)
        self.state = 0                              # $34(a0): 0 waits for Sonic, 2 holds him, 4 lets him go, 6 waits a moment
        self.timer = 0                              # $36(a0)
        self.spikes_left = 0                        # $2E(a0): spikes still to throw (-1: not started)
        self.alive = 0                              # $30(a0): payouts that are flying
        self.angle = 0                              # $32(a0): where on the circle the next one starts
        self.frame = 0                              # mapping_frame
        self.frame_timer = 0                        # $24(a0)
        self.children = []                          # the rings and spikes, in the order they were made

    # ---- the frame ------------------------------------------------------------------------------------------------------------------------
    def update(self, stage):
        """loc_4BF9A: the cage's place on the turning picture, what it is doing, its animation - then the things it has thrown."""
        sin, cos = m68k.calc_sine(stage.angle >> 8)
        sx, sy = stage.x, stage.y
        dx = S.s16(self.mech_x - sx)
        dy = S.s16(self.mech_y - sy)
        self.x = (((dx * cos - dy * sin) >> 8) + sx) & 0xFFFF         # (muls.w d0,d4 ... asr.l #8) - the cage turns around Sonic like the maze
        self.y = (((dx * sin + dy * cos) >> 8) + sy) & 0xFFFF
        stage.events_bg[0], stage.events_bg[1] = self.x, self.y
        handler = (self.waiting, self.holding, self.letting_go, self.resting)[self.state // 2]
        handler(stage)
        self.frame_timer -= 1                       # subq.b #1,$24(a0) / bpl
        if self.frame_timer < 0:
            self.frame_timer = 1
            self.frame += 1
            if self.frame >= 6:
                self.frame = 0
        for child in list(self.children):
            child.update(stage)
            if child.dead:
                self.children.remove(child)

    def waiting(self, stage):
        """loc_4C026: Sonic close enough (within 24 pixels each way) and free: the cage catches him."""
        if stage.object_control or self.machine.busy:
            return
        if (S.u16(stage.x - self.x + 0x18) >= 0x30) or (S.u16(stage.y - self.y + 0x18) >= 0x30):
            return
        stage.x_l = S.u32((self.mech_x << 16) | (stage.x_l & 0xFFFF))        # move.w Mech_X(a0),$10(a1): only the pixel word
        stage.y_l = S.u32((self.mech_y << 16) | (stage.y_l & 0xFFFF))
        stage.x_vel = stage.y_vel = stage.inertia = 0
        stage.object_control = 0x81
        self.state = 2
        self.timer = 0x78
        machine = self.machine
        if machine.v[0] == 0x18:                    # the machine is idle: it starts
            machine.v[0] = 8
            self.angle = 0
            machine.busy = -1
            self.spikes_left = -1

    def holding(self, stage):
        """loc_4C21C: while the reels spin the cage hums; when they have stopped it pays (loc_4C0AA)."""
        machine = self.machine
        if machine.v[0] != 0x18:
            if stage.vint & 0xF == 0:
                stage.sound.play_name("ss_electric")
            return
        if machine.payout < 0:
            self.throw_spikes(stage)
        else:
            self.throw_rings(stage)

    def throw_spikes(self, stage):
        """loc_4C0AA: Eggman: 100 spikes, one every other frame, at most 16 on their way."""
        if self.spikes_left < 0:
            self.spikes_left = SPIKES_TO_THROW
        if self.spikes_left:
            if stage.frame & 1 and self.alive < MAX_ALIVE:
                self.children.append(SpikePayout(self, self.angle))
                self.angle = (self.angle + 0x90) & 0xFFFF
                self.alive += 1
                self.spikes_left -= 1
            else:
                stage.scalar_index_2 += 1
                return
        if self.alive == 0:
            return self.finish(stage)
        stage.scalar_index_2 += 1

    def throw_rings(self, stage):
        """loc_4C172: rings: one every other frame."""
        machine = self.machine
        if machine.payout != 0:
            if not stage.frame & 1 or self.alive >= MAX_ALIVE:
                return
            self.children.append(RingPayout(self, self.angle))
            self.angle = (self.angle + 0x89) & 0xFFFF
            self.alive += 1
            machine.payout = machine.payout - 1
        if self.alive == 0:
            self.finish(stage)

    def finish(self, stage):
        """loc_4C23E: everything has arrived."""
        self.alive = 0
        self.state = 4
        self.timer = 8

    def letting_go(self, stage):
        """loc_4C250: when the maze is lined up (every quarter turn) Sonic is let go - along the maze's own axes - and the maze turns the other way."""
        if (stage.angle >> 8) & 0x3C:
            return
        sin, cos = m68k.calc_sine(stage.angle >> 8)
        stage.x_vel = S.u16(sin << 2)
        stage.y_vel = S.u16(cos << 2)
        stage.object_control = 0
        stage.status |= 2
        stage.scalar = S.s16(-stage.scalar)
        self.state = 6
        self.timer = 8

    def resting(self, stage):
        """loc_4C292: a moment before it can catch him again."""
        self.timer -= 1
        if self.timer < 0:
            self.state = 0
            self.machine.busy = 0

    # ---- the machine -----------------------------------------------------------------------------------------------------------------------
    def cycle_options(self, stage):
        """Slots_CycleOptions, at the end of the frame."""
        self.machine.cycle()

    # ---- the picture ------------------------------------------------------------------------------------------------------------------------
    def draw_flyers(self, view, target, stage, priority):
        for child in self.children:
            if child.priority == priority:
                self.blit(view, target, stage, child.label, child.frame, child.art, child.x, child.y)

    def blit(self, view, target, stage, label, frame, art, x, y):
        cx, cy = stage.centre
        px = cx + S.s16(x - stage.x)
        py = cy + S.s16(y - stage.y)
        for pic, ox, oy in view.sprite(label, frame, art):
            target.blit(pic, (px + ox, py + oy))

    def draw_behind(self, view, target, stage):
        """The things it throws: the spikes at the back (priority queue 4), the rings in front of them (3) - both behind Sonic (2) and the cage (1)."""
        self.draw_flyers(view, target, stage, 4)
        self.draw_flyers(view, target, stage, 3)

    def draw(self, view, target, stage):
        self.blit(view, target, stage, "Map_SlotBonusCage", self.frame, CAGE_ART, self.x, self.y)
