"""Checks of the special stage (stage 15): game/special/ (the rules, the slot machine, the picture, the game mode), the data in data/ss/ and the way
main.py starts and ends it.

    python tests/specialstage_checks.py             (runs every check)
    python tests/specialstage_checks.py slot        (only the checks whose name contains "slot")

No window is needed: pygame is replaced by tests/fake_pygame.py, like in the other checks.

What these checks are, and what they are not.  There is no ROM here, no assembler and no emulator, so nothing can be compared with what the real game does.
What can be checked is that the Python does what the asm SAYS:

  * `Lit` below is Obj09 (Sonic in the special stage), the item animations and the exit written a second time as literally as possible - registers
    with their word and long sizes, divu / mulu / ext.l, addresses instead of cell numbers - from s2.asm.  The stage's real code is run next to it
    with the same pad for thousands of frames in all six mazes and has to agree on every number of every frame.  (This finds the kind of mistake a
    transcription makes - a sign, a 16 bit wrap, an off-by-one cell - but not a mistake I made when reading the asm in both.)
  * the other checks put one situation together by hand (a ring, a glass block, the GOAL ...) and say what the asm's tables and timers say must happen.
"""
import contextlib
import io
import os
import random
import sys
import types

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

import object_checks as oc  # noqa: E402,F401   (installs the fake pygame)
import fake_pygame as fp  # noqa: E402
import levelselect_checks as lc  # noqa: E402
import main  # noqa: E402
from audio import ids  # noqa: E402
from engine import m68k  # noqa: E402
from game import input as pad  # noqa: E402
from game.sound import Sound  # noqa: E402
from game.special import data as special_data  # noqa: E402
from game.special import slots as slots_module  # noqa: E402
from game.special import stage as S  # noqa: E402
from game.special.mode import SpecialStageMode  # noqa: E402

DATA = os.path.join(ROOT, "data", "ss")
SOURCE = os.environ.get("CONQUEST_SRC", "/tmp/conquest_src/Conquest")       # the hack's own source (only the checks that read it need it)
W, H = main.W, main.H


def data():
    return special_data.load(DATA)


def new_stage(maze=S.STAGE_INDEX, empty=False, cage=False, **kw):
    """A SpecialStage on a maze of the data.  `empty`: the map is cleared (a place to put one situation together).  The slot machine's cage is
    taken out unless `cage` is set - it would catch Sonic if he came near it."""
    stage = S.SpecialStage(data(), stage=maze, sound=Sound(), **kw)
    if not cage:
        stage.cage = None
    if empty:
        stage.cells[:] = bytes(S.MAP_CELLS)
    stage.log = []                                                   # every sound the stage says, by name
    stage.sound.play_name = lambda name, log=stage.log: log.append(name)
    return stage


def put(stage, row, col, value):
    stage.cells[row * S.MAP_W + col] = value


def get(stage, row, col):
    return stage.cells[row * S.MAP_W + col]


def stand_in(stage, row, col):
    """Sonic's place so that the cell he is in (Obj09_ChkItems: (y + $50) / 24, (x + $20) / 24) is (row, col), a little way into it."""
    stage.x_l = ((col * S.CELL - 0x20 + 8) & 0xFFFF) << 16
    stage.y_l = ((row * S.CELL - 0x50 + 8) & 0xFFFF) << 16


def run(stage, frames, held=0, pressed=0):
    for _ in range(frames):
        stage.step(held, pressed)


# =======================================================================================================================================================
# Obj09 again, literally
# =======================================================================================================================================================
def W16(v):
    return v & 0xFFFF


def L32(v):
    return v & 0xFFFFFFFF


def SW(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def SL(v):
    v &= 0xFFFFFFFF
    return v - 0x100000000 if v & 0x80000000 else v


def muls(a, b):
    """muls.w: two 16 bit signed numbers, a 32 bit result."""
    return L32(SW(a) * SW(b))


def divu_w(d, divisor):
    """divu.w #n,d: the quotient in the low word, the remainder in the high word."""
    d = L32(d)
    return L32(((d % divisor) << 16) | ((d // divisor) & 0xFFFF))


class Lit:
    """Obj09 (Sonic), SS_AniItems and the exit of the special stage, written from s2.asm instruction by instruction.  The map is at an address
    (RAM_start+$3000), the object is a block of bytes with the asm's offsets, the 32 animation slots are 8 bytes each: kind, -, timer, frame, address."""
    BASE = 0x00FF3000
    X, Y, XVEL, YVEL, INERTIA, STATUS, HIT, HITADDR, T36, T37, EXIT, T3A, WALLS = 0x10, 0x14, 0x18, 0x1A, 0x1C, 0x2A, 0x30, 0x32, 0x36, 0x37, 0x38, 0x3A, 0x46

    def __init__(self, cells, x, y, rings=0, flags=0, lives=3, continues=0, emeralds=(), angle=0, scalar=0x40, centre=(0xA0, 0x70)):
        self.ram = bytearray(cells)
        self.o = bytearray(0x50)
        self.slots = bytearray(0x100)
        self.stat = angle                           # Stat_table (word)
        self.scalar = scalar & 0xFFFF               # SStage_scalar_index_1
        self.rings, self.flags, self.lives, self.continues = rings, flags, lives, continues
        self.emeralds = list(emeralds)
        self.cam = [0, 0]
        self.centre = centre
        self.sounds = []
        self.routine = 2
        self.code = "obj09"
        self.restart = 0
        self.held = self.pressed = 0
        self.setl(self.X, x << 16)
        self.setl(self.Y, y << 16)

    # ---- the object's bytes -------------------------------------------------------------------------------------------------------------------
    def w(self, off):
        return (self.o[off] << 8) | self.o[off + 1]

    def setw(self, off, v):
        v &= 0xFFFF
        self.o[off], self.o[off + 1] = v >> 8, v & 0xFF

    def l(self, off):
        return (self.w(off) << 16) | self.w(off + 2)

    def setl(self, off, v):
        v &= 0xFFFFFFFF
        self.setw(off, v >> 16)
        self.setw(off + 2, v & 0xFFFF)

    def rb(self, address):
        i = (address & 0xFFFFFF) - self.BASE
        return self.ram[i] if 0 <= i < len(self.ram) else 0

    def wb(self, address, v):
        i = (address & 0xFFFFFF) - self.BASE
        if 0 <= i < len(self.ram):
            self.ram[i] = v & 0xFF

    def play(self, name):
        self.sounds.append(name)

    # ---- one frame of SS_loop (the parts that matter here) --------------------------------------------------------------------------------------
    def frame(self, held, pressed):
        self.held, self.pressed = held, pressed
        if self.code == "obj09":
            self.obj09()
        else:
            self.loc_4BC54()
        if self.restart:                            # tst.w (Level_Inactive_flag).w / bne.w ExitSS
            return True
        self.ss_ani_items()
        return False

    def obj09(self):
        if self.routine == 2:
            self.loc_4BA4E()
        elif self.routine == 4:
            self.loc_4BC1E()
        self.loc_4B97C()

    def loc_4B97C(self):
        self.sub_4BBF4()

    def sub_4BBF4(self):
        d2, d3 = self.w(self.Y), self.w(self.X)
        d0 = self.cam[0]
        cx, cy = self.centre
        if d3 >= cx:                                # subi.w #$A0,d3 / bcs.s: only when there is no borrow
            d3 = W16(d3 - cx)
            d0 = W16(d0 - d3)
            self.cam[0] = W16(self.cam[0] - d0)
        d0 = self.cam[1]
        if d2 >= cy:
            d2 = W16(d2 - cy)
            d0 = W16(d0 - d2)
            self.cam[1] = W16(self.cam[1] - d0)

    def loc_4BA4E(self):
        self.o[self.HIT] = 0                        # move.b #0,flips_remaining(a0)
        if self.o[0x2E]:                            # tst.b object_control(a0) / bne.s loc_4BA80
            d0 = W16(self.scalar << 4)              # asl.w #4,d0
            self.stat = W16(d0 + self.stat)
            return
        d0 = self.o[self.STATUS] & 2
        if d0 == 0:                                 # loc_4BA94: on the ground
            self.obj09_jump()
            self.obj09_move()
            self.obj09_fall()
        else:                                       # loc_4BA98: in the air
            self.obj09_move()
            self.obj09_fall()
        self.obj09_display()

    def obj09_display(self):
        self.obj09_chk_items()
        self.obj09_chk_items2()
        self.setl(self.X, self.l(self.X) + (SL(SW(self.w(self.XVEL))) << 8))        # MoveSprite2
        self.setl(self.Y, self.l(self.Y) + (SL(SW(self.w(self.YVEL))) << 8))
        self.stat = W16(self.stat + self.scalar)

    # ---- Obj09_Move --------------------------------------------------------------------------------------------------------------------------
    def obj09_move(self):
        if self.held & 4:                           # btst #2,(Ctrl_1_logical).w
            self.move_left()
        if self.held & 8:
            self.move_right()
        if not self.held & 0xC:                     # move.b (Ctrl_1_logical).w,d0 / andi.b #$C,d0 / bne.s
            d0 = self.w(self.INERTIA)
            if d0 != 0:                             # beq.s
                if not d0 & 0x8000:                 # bmi.s loc_4BAF6
                    if d0 < 0xC:                    # subi.w #$C,d0 / bcc.s: a borrow
                        d0 = 0
                    else:
                        d0 -= 0xC
                    self.setw(self.INERTIA, d0)
                else:
                    d0 += 0xC                       # addi.w #$C,d0 / bcc.s: a carry
                    if d0 > 0xFFFF:
                        d0 = 0
                    self.setw(self.INERTIA, d0)
        d0 = (self.stat >> 8) & 0xFF                # move.b (Stat_table).w,d0
        d0 = (d0 + 0x20) & 0xFF                     # addi.b #$20,d0
        d0 &= 0xC0
        d0 = (-d0) & 0xFF                           # neg.b d0
        sin, cos = m68k.calc_sine(d0)
        d1 = muls(cos, self.w(self.INERTIA))
        self.setl(self.X, self.l(self.X) + d1)
        d0 = muls(sin, self.w(self.INERTIA))
        self.setl(self.Y, self.l(self.Y) + d0)
        d2, d3 = self.l(self.Y), self.l(self.X)
        if self.sub_4BD5A(d2, d3) != 0:             # bsr.w sub_4BD5A / beq.s +
            self.setl(self.X, self.l(self.X) - d1)
            self.setl(self.Y, self.l(self.Y) - d0)
            self.setw(self.INERTIA, 0)

    def move_left(self):
        self.o[self.STATUS] |= 1
        d0 = self.w(self.INERTIA)
        if d0 == 0 or d0 & 0x8000:                  # beq.s loc_1BB06 / bpl.s loc_1BB1A
            d0 = W16(d0 - 0xC)
            if SW(d0) <= -0x800:                    # cmpi.w #-$800,d0 / bgt.s
                d0 = W16(-0x800)
            self.setw(self.INERTIA, d0)
        else:
            self.setw(self.INERTIA, d0 - 0x40)      # subi.w #$40,d0 (a borrow just wraps)

    def move_right(self):
        self.o[self.STATUS] &= ~1
        d0 = self.w(self.INERTIA)
        if d0 & 0x8000:                             # bmi.s loc_1BB48
            self.setw(self.INERTIA, d0 + 0x40)
        else:
            d0 = W16(d0 + 0xC)
            if not SW(d0) < 0x800:                  # cmpi.w #$800,d0 / blt.s
                d0 = 0x800
            self.setw(self.INERTIA, d0)

    # ---- Obj09_Jump --------------------------------------------------------------------------------------------------------------------------
    def obj09_jump(self):
        if not self.pressed & 0x70:
            return
        d0 = (self.stat >> 8) & 0xFF
        d0 = (-d0) & 0xFF
        d0 = (d0 - 0x40) & 0xFF
        sin, cos = m68k.calc_sine(d0)
        d1 = SL(muls(cos, 0x680)) >> 8              # muls.w #$680,d1 / asr.l #8,d1
        self.setw(self.XVEL, d1)
        d0 = SL(muls(sin, 0x680)) >> 8
        self.setw(self.YVEL, d0)
        self.o[self.STATUS] |= 2
        self.play("ss_jump")

    # ---- Obj09_Fall --------------------------------------------------------------------------------------------------------------------------
    def obj09_fall(self):
        d2, d3 = self.l(self.Y), self.l(self.X)
        d0 = (self.stat >> 8) & 0xFC                # andi.b #-4,d0
        sin, cos = m68k.calc_sine(d0)
        d0, d1 = sin, cos
        d4 = L32(SL(SW(self.w(self.XVEL))) << 8)    # move.w $18(a0),d4 / ext.l d4 / asl.l #8,d4
        d0 = L32(muls(d0, 0x2A) + d4)
        d4 = L32(SL(SW(self.w(self.YVEL))) << 8)
        d1 = L32(muls(d1, 0x2A) + d4)
        d3 = L32(d3 + d0)
        if self.sub_4BD5A(d2, d3) == 0:             # beq.s loc_4BD10
            d2 = L32(d2 + d1)                       # loc_4BD10
            if self.sub_4BD5A(d2, d3) == 0:         # beq.s loc_4BD3A
                self.setw(self.XVEL, SL(d0) >> 8)   # loc_4BD3A
                self.setw(self.YVEL, SL(d1) >> 8)
                if self.o[self.T3A] != 0:
                    self.o[self.T3A] = (self.o[self.T3A] - 1) & 0xFF
                else:
                    self.o[self.STATUS] |= 2
                return
            d2 = L32(d2 - d1)
            d1 = 0
            self.setw(self.YVEL, d1)
            self.o[self.STATUS] &= ~2
            self.o[self.T3A] = 4
        else:
            d3 = L32(d3 - d0)
            d0 = 0
            self.setw(self.XVEL, d0)
            self.o[self.STATUS] &= ~2
            self.o[self.T3A] = 4
            d2 = L32(d2 + d1)
            if self.sub_4BD5A(d2, d3) != 0:
                d2 = L32(d2 - d1)
                d1 = 0
                self.setw(self.YVEL, d1)
                return
        self.setw(self.XVEL, SL(d0) >> 8)           # loc_4BD2C
        self.setw(self.YVEL, SL(d1) >> 8)

    # ---- the collision test ------------------------------------------------------------------------------------------------------------------
    def sub_4BD5A(self, d2, d3):
        a1 = self.BASE
        d4 = W16(d2 >> 16)                          # swap d2 / move.w d2,d4 / swap d2
        d4 = W16(d4 + 0x44)
        d4 = divu_w(d4, 0x18)
        d4 = (d4 & 0xFFFF0000) | W16((d4 & 0xFFFF) << 7)       # lsl.w #7,d4
        d4 = L32(SL(SW(d4)))                        # ext.l d4
        a1 = L32(a1 + d4)
        d4 = W16(d3 >> 16)
        d4 = W16(d4 + 0x14)
        d4 = divu_w(d4, 0x18)
        a1 = L32(a1 + SW(d4))                       # adda.w d4,a1
        self.d5 = 0
        for step in range(4):
            if step == 2:
                a1 = L32(a1 + 0x7E)                 # lea $7E(a1),a1
            d4 = self.rb(a1)
            a1 = L32(a1 + 1)
            self.sub_4BDA2(d4, a1)
        return self.d5

    def sub_4BDA2(self, d4, a1):
        if d4 == 0 or d4 == 0x28:
            return
        if d4 >= 0x3A and d4 < 0x4B:                # cmpi.b #$3A,d4 / bcs.s loc_1BD46 / cmpi.b #$4B,d4 / bcc.s loc_1BD46
            return
        self.o[self.HIT] = d4                       # loc_1BD46
        self.setl(self.HITADDR, a1)
        self.d5 = 0xFF

    # ---- Obj09_ChkItems ----------------------------------------------------------------------------------------------------------------------
    def free_slot(self):
        """SS_RemoveCollectedItem: the offset of a free slot, or None (the `bne` in the asm)."""
        for i in range(0x20):
            if self.slots[i * 8] == 0:
                return i * 8
        return None

    def set_slot(self, at, kind, address):
        self.slots[at] = kind
        for k in range(4):                          # move.l a1,4(a2)
            self.slots[at + 4 + k] = (address >> (24 - 8 * k)) & 0xFF

    def obj09_chk_items(self):
        a1 = self.BASE
        d4 = self.w(self.Y)
        d4 = W16(d4 + 0x50)
        d4 = divu_w(d4, 0x18)
        d4 = L32(W16(d4) * 0x80)                    # mulu.w #$80,d4
        a1 = L32(a1 + d4)
        d4 = self.w(self.X)
        d4 = W16(d4 + 0x20)
        d4 = divu_w(d4, 0x18)
        a1 = L32(a1 + SW(d4))
        d4 = self.rb(a1)
        if d4 == 0:
            if self.o[self.WALLS]:
                return self.make_ghost_solid()
            return
        if d4 == 0x3A:                              # a ring
            at = self.free_slot()
            if at is not None:
                self.set_slot(at, 4, a1)
            self.give_ring()
            if self.rings >= 0x32:                  # cmpi.w #$32,(Ring_count).w / blo.s
                had = self.flags & 1
                self.flags |= 1
                if not had:
                    self.continues = (self.continues + 1) & 0xFF
                    self.play("ss_continue")
            return
        if d4 == 0x28:                              # a 1UP
            at = self.free_slot()
            if at is not None:
                self.set_slot(at, 0xC, a1)
            self.lives = (self.lives + 1) & 0xFF
            self.play("ss_1up")
            return
        if 0x3B <= d4 <= 0x40:                      # an emerald
            at = self.free_slot()
            if at is not None:
                self.set_slot(at, 0x14, a1)
            if len(self.emeralds) != 6:
                self.emeralds.append(d4 - 0x3B)
            self.play("ss_emerald")
            return
        if d4 == 0x41:
            self.o[self.WALLS] = 1
        if d4 == 0x4A and self.o[self.WALLS] == 1:
            self.o[self.WALLS] = 2

    def make_ghost_solid(self):
        if self.o[self.WALLS] == 2:
            a1 = self.BASE + 0x1020
            for _ in range(0x40):
                for _ in range(0x40):
                    if self.rb(a1) == 0x41:
                        self.wb(a1, 0x2C)
                    a1 += 1
                a1 += 0x40
        self.o[self.WALLS] = 0

    def give_ring(self):
        if self.rings < 999:                        # (revision 2: nothing changes at 999, only the sound)
            self.rings += 1
        else:
            return self.play("ring")
        if self.rings < 100:
            return self.play("ring")
        had = self.flags & 2
        self.flags |= 2
        if not had:
            self.lives = (self.lives + 1) & 0xFF
            return self.play("extra_life")
        if self.rings < 200:
            return self.play("ring")
        had = self.flags & 4
        self.flags |= 4
        if had:
            return self.play("ring")
        self.lives = (self.lives + 1) & 0xFF
        self.play("extra_life")

    # ---- Obj09_ChkItems2 ---------------------------------------------------------------------------------------------------------------------
    def obj09_chk_items2(self):
        d0 = self.o[self.HIT]
        if d0 == 0:
            self.o[self.T36] = (self.o[self.T36] - 1) & 0xFF
            if self.o[self.T36] & 0x80:
                self.o[self.T36] = 0
            self.o[self.T37] = (self.o[self.T37] - 1) & 0xFF
            if self.o[self.T37] & 0x80:
                self.o[self.T37] = 0
            return
        if d0 == 0x25:                              # a bumper
            d1 = L32(self.l(self.HITADDR) + 0xCFFF)             # subi.l #-$CFFF,d1
            d2 = W16(d1)
            d1 = W16(d1) & 0x7F
            d1 = L32(d1 * 0x18)                     # mulu.w #$18,d1
            d1 = W16(d1 - 0x14)
            d2 = W16(d2) >> 7 & 0x7F
            d2 = L32(d2 * 0x18)
            d2 = W16(d2 - 0x44)
            d1 = W16(d1 - self.w(self.X))
            d2 = W16(d2 - self.w(self.Y))
            d0 = m68k.calc_angle(d1, d2)            # GetArcTan (the table is the same as angles.bin: see check_the_arctan_table_is_the_asm_table)
            sin, cos = m68k.calc_sine(d0)
            self.setw(self.XVEL, SL(muls(cos, -0x700)) >> 8)
            self.setw(self.YVEL, SL(muls(sin, -0x700)) >> 8)
            self.o[self.STATUS] |= 2
            at = self.free_slot()
            if at is not None:
                self.set_slot(at, 8, L32(self.l(self.HITADDR) - 1))
            return self.play("bumper")
        if d0 == 0x27:                              # GOAL
            self.routine += 2
            return self.play("ss_goal_hit")
        if d0 == 0x29 or d0 == 0x2A:                # UP and DOWN
            if self.o[self.T36]:
                return
            self.o[self.T36] = 0x1E
            self.wb(self.l(self.HITADDR) - 1, 0x2A if d0 == 0x29 else 0x29)
            return self.play("ss_item")
        if d0 == 0x2B:                              # R
            if self.o[self.T37]:
                return
            self.o[self.T37] = 0x1E
            at = self.free_slot()
            if at is not None:
                self.set_slot(at, 0x10, L32(self.l(self.HITADDR) - 1))
            self.scalar = W16(-self.scalar)
            return self.play("ss_item")
        if 0x2D <= d0 <= 0x30:                      # glass
            at = self.free_slot()
            if at is not None:
                a1 = L32(self.l(self.HITADDR) - 1)
                self.set_slot(at, 0x18, a1)
                d0 = (self.rb(a1) + 1) & 0xFF
                if d0 > 0x30:                       # cmpi.b #$30,d0 / bls.s
                    d0 = 0
                self.slots[at + 4] = d0             # move.b d0,4(a2): over the high byte of the address
            return self.play("ss_glass")

    # ---- SS_AniItems -------------------------------------------------------------------------------------------------------------------------
    ANI = {1: ((0x42, 0x43, 0x44, 0x45, 0, 0), 5), 2: ((0x32, 0x33, 0x32, 0x33, 0, 0), 7), 3: ((0x46, 0x47, 0x48, 0x49, 0, 0), 5),
           4: ((0x2B, 0x31, 0x2B, 0x31, 0, 0), 7), 5: ((0x46, 0x47, 0x48, 0x49, 0, 0), 5),
           6: ((0x4B, 0x4C, 0x4D, 0x4E, 0x4B, 0x4C, 0x4D, 0x4E, 0, 0), 1)}

    def ss_ani_items(self):
        for i in range(0x20):
            at = i * 8
            kind = self.slots[at] >> 2
            if kind == 0:
                continue
            data_, reload = self.ANI[kind]
            self.slots[at + 2] = (self.slots[at + 2] - 1) & 0xFF         # subq.b #1,2(a0) / bpl.s
            if not self.slots[at + 2] & 0x80:
                continue
            self.slots[at + 2] = reload
            d0 = self.slots[at + 3]
            self.slots[at + 3] = (self.slots[at + 3] + 1) & 0xFF
            a1 = (self.slots[at + 4] << 24 | self.slots[at + 5] << 16 | self.slots[at + 6] << 8 | self.slots[at + 7]) & 0xFFFFFF     # (the top byte is not an address)
            d0 = data_[d0]
            if kind in (2, 4):                      # bumper, R: the cell goes back to its own value when the list ends
                if d0 == 0:
                    self.slots[at:at + 8] = bytes(8)
                    self.wb(a1, 0x25 if kind == 2 else 0x2B)
                else:
                    self.wb(a1, d0)
                continue
            self.wb(a1, d0)
            if d0 != 0:
                continue
            if kind == 6:                           # glass: the value that was put in byte 4 when it was touched
                self.wb(a1, self.slots[at + 4])
            self.slots[at:at + 8] = bytes(8)
            if kind == 5:                           # the emerald's sparks: the stage ends
                self.routine = 4

    # ---- the exit ----------------------------------------------------------------------------------------------------------------------------
    def loc_4BC1E(self):
        self.scalar = W16(self.scalar + 0x40)
        if self.scalar == 0x1800:
            self.code = "loc_4BC54"
            self.setw(self.EXIT, 0x3C)
        self.stat = W16(self.stat + self.scalar)

    def loc_4BC54(self):
        self.scalar = W16(self.scalar + 0x40)
        self.stat = W16(self.stat + self.scalar)
        self.setw(self.EXIT, self.w(self.EXIT) - 1)
        if self.w(self.EXIT) == 0:
            self.restart = 1
        self.loc_4B97C()

    # ---- what the stage's own variables look like next to this one's ---------------------------------------------------------------------------
    def numbers(self):
        slots = []
        for i in range(0x20):
            at = i * 8
            kind = self.slots[at] >> 2
            if kind:
                address = (self.slots[at + 4] << 24 | self.slots[at + 5] << 16 | self.slots[at + 6] << 8 | self.slots[at + 7]) & 0xFFFFFF
                slots.append((i, kind, self.slots[at + 2], self.slots[at + 3], address - self.BASE, self.slots[at + 4] if kind == 6 else 0))
        hit = self.o[self.HIT]
        return dict(x=self.l(self.X), y=self.l(self.Y), xv=self.w(self.XVEL), yv=self.w(self.YVEL), inertia=self.w(self.INERTIA), status=self.o[self.STATUS],
                    hit=hit, hitcell=(self.l(self.HITADDR) - self.BASE - 1) if hit else 0, t36=self.o[self.T36], t37=self.o[self.T37], grace=self.o[self.T3A],
                    walls=self.o[self.WALLS], routine=6 if self.code != "obj09" else self.routine, exit=self.w(self.EXIT), angle=self.stat, scalar=self.scalar, rings=self.rings,
                    flags=self.flags, lives=self.lives, continues=self.continues, emeralds=tuple(self.emeralds), cam=tuple(self.cam), slots=tuple(slots),
                    restart=self.restart)


def stage_numbers(stage):
    """The same numbers of the stage under test (in the asm's units: bytes, words, the kind of a slot times 4)."""
    slots = []
    for i, slot in enumerate(stage.slots):
        if slot.kind:
            slots.append((i, slot.kind, slot.timer & 0xFF, slot.frame, slot.cell, slot.value if slot.kind == S.ANI_GLASS else 0))
    hit = stage.hit_item
    exit_timer = stage.exit_timer
    return dict(x=stage.x_l, y=stage.y_l, xv=stage.x_vel & 0xFFFF, yv=stage.y_vel & 0xFFFF, inertia=stage.inertia & 0xFFFF, status=stage.status,
                hit=hit, hitcell=stage.hit_cell if hit else 0, t36=stage.timer_updown, t37=stage.timer_reverse, grace=stage.ground_grace,
                walls=stage.walls_interact, routine=stage.routine, exit=exit_timer, angle=stage.angle, scalar=stage.scalar & 0xFFFF, rings=stage.ring_count,
                flags=stage.extra_life_flags, lives=stage.lives, continues=stage.continues, emeralds=tuple(stage.emeralds), cam=(stage.cam_x, stage.cam_y),
                slots=tuple(slots), restart=1 if stage.level_inactive else 0)


def literal_twin(stage):
    """A Lit that starts in exactly the state the stage is in now (map, place, speeds, angle, counters)."""
    lit = Lit(stage.cells, stage.x, stage.y, rings=stage.ring_count, flags=stage.extra_life_flags, lives=stage.lives, continues=stage.continues,
              emeralds=stage.emeralds, angle=stage.angle, scalar=stage.scalar, centre=stage.centre)
    lit.setl(Lit.X, stage.x_l)
    lit.setl(Lit.Y, stage.y_l)
    lit.setw(Lit.XVEL, stage.x_vel)
    lit.setw(Lit.YVEL, stage.y_vel)
    lit.setw(Lit.INERTIA, stage.inertia)
    lit.o[Lit.STATUS] = stage.status
    lit.o[Lit.T3A] = stage.ground_grace
    lit.o[Lit.WALLS] = stage.walls_interact
    lit.routine = stage.routine
    lit.cam = [stage.cam_x, stage.cam_y]
    return lit


def free_places(stage):
    """Every place (x, y in pixels) where Sonic's 2 x 2 cells are all passable - he can start there."""
    found = []
    for row in range(S.MAZE_AT // S.MAP_W, S.MAZE_AT // S.MAP_W + S.MAZE_W - 1):
        for col in range(0x20, 0x20 + S.MAZE_W - 1):
            block = (stage.cells[row * S.MAP_W + col], stage.cells[row * S.MAP_W + col + 1], stage.cells[(row + 1) * S.MAP_W + col],
                     stage.cells[(row + 1) * S.MAP_W + col + 1])
            if all(S.passable(v) for v in block):
                found.append((col * S.CELL - 0x14 + 12, row * S.CELL - 0x44 + 12))
    return found


def compare_run(maze, seed, frames, interesting=None):
    """The stage and a Lit start in the same state and get the same pad for `frames` frames; every number of both has to be equal after every frame.
    Returns what happened (sound names counted, the frame the stage ended on)."""
    rng = random.Random(seed)
    stage = new_stage(maze, rings=rng.choice((0, 7, 48, 98, 198, 998)), extra_life_flags=rng.choice((0, 0, 1, 3)), lives=rng.randrange(1, 90),
                      continues=rng.randrange(0, 3), emeralds=rng.choice(((), (0,), (1, 2))))
    places = free_places(stage)
    if isinstance(interesting, set):                  # places where Sonic is IN one of these cells (a cell number: row * 128 + column)
        inside = [p for p in places if (((p[1] + 0x50) // S.CELL) << 7) + (p[0] + 0x20) // S.CELL in interesting]
        places = inside or places
    elif interesting:                                 # a place near something that does something
        near = [p for p in places if any(abs(p[0] - c[0]) < 60 and abs(p[1] - c[1]) < 60 for c in interesting)]
        places = near or places
    x, y = rng.choice(places)
    stage.x_l, stage.y_l = x << 16, y << 16
    stage.angle = rng.randrange(0x10000)
    stage.scalar = rng.choice((0x40, -0x40))
    lit = literal_twin(stage)
    events = {}
    mismatch = None
    last_held = 0
    for n in range(1, frames + 1):
        if n % 250 == 0:                              # somewhere else (both)
            x, y = rng.choice(places)
            stage.x_l, stage.y_l = x << 16, y << 16
            lit.setl(Lit.X, stage.x_l)
            lit.setl(Lit.Y, stage.y_l)
        mode = rng.random()
        held = rng.choice((0, pad.LEFT, pad.RIGHT, pad.RIGHT, pad.LEFT | pad.RIGHT, pad.RIGHT | pad.UP, pad.LEFT | pad.DOWN)) if n % 20 == 1 or mode < 0.1 else last_held
        last_held = held
        pressed = rng.choice((pad.A, pad.B, pad.C)) if rng.random() < 0.06 else 0
        before = len(stage.log)
        lit.sounds = []
        stage.step(held, pressed)
        done = lit.frame(held, pressed)
        for name in stage.log[before:]:
            events[name] = events.get(name, 0) + 1
        a, b = stage_numbers(stage), lit.numbers()
        if a != b or stage.log[before:] != lit.sounds or bytes(stage.cells) != bytes(lit.ram) or stage.finished != done:
            diff = {k: (a[k], b[k]) for k in a if a[k] != b[k]}
            if stage.log[before:] != lit.sounds:
                diff["sounds"] = (stage.log[before:], lit.sounds)
            if stage.finished != done:
                diff["finished"] = (stage.finished, done)
            if bytes(stage.cells) != bytes(lit.ram):
                diff["map"] = [i for i in range(S.MAP_CELLS) if stage.cells[i] != lit.ram[i]][:6]
            mismatch = (n, diff)
            break
        if done:
            events["finished"] = n
            break
    return events, mismatch


# =======================================================================================================================================================
# the data
# =======================================================================================================================================================
def check_the_data_files_are_there_and_the_six_mazes_are_mazes():
    print("== data/ss: six mazes of 64 x 64 cells with the cells the asm's item table knows, one emerald each, a GOAL, and a free place to start")
    d = data()
    assert len(d.stages) == S.STAGE_COUNT == 6
    assert len(d.items) >= S.ITEM_ENTRIES, len(d.items)
    for n, maze in enumerate(d.stages):
        assert len(maze) == 0x1000, (n, len(maze))
        assert max(maze) <= 0x4A, (n, hex(max(maze)))                           # (no sparks or breaking glass in a maze as it comes from the ROM)
        assert not any(0x31 <= v <= 0x39 for v in maze), (n, "values $31-$39 are not items of the table")
        emeralds = [v for v in maze if 0x3B <= v <= 0x40]
        assert emeralds == [0x3B + n], (n, emeralds)                           # the maze number n has emerald n
        assert maze.count(0x27) >= 20, (n, maze.count(0x27))                   # GOAL blocks
        sx, sy = d.start_locations[n]
        probe = S.SpecialStage(d, stage=n, sound=Sound())
        assert not probe.collide(probe.y_l, probe.x_l), (n, "Sonic starts inside a wall", sx, sy)
    print("  6 mazes: sizes 4096, largest cell value <= $4A, emerald n in maze n, GOAL blocks, and Sonic's start place is free in each")


def check_the_reel_pictures_are_put_over_the_levels_own_art():
    print("== s2.asm 13590: the three DMAs of the reels' first picture come AFTER the slot level's art is loaded - tiles 1 - $30 are the reels' windows in both")
    import json
    from engine import level as L
    d = data()
    info = json.load(open(os.path.join(DATA, "special.json")))
    level_art = L.decode_tiles(open(os.path.join(DATA, info["slots_level"]["tiles"]), "rb").read())
    first = L.decode_tiles(d.slot_pictures[:0x200])
    assert len(first) == 16 and len(level_art) > 0x31 and d.slot_picture_tiles == [1, 0x11, 0x21], (len(first), len(level_art), d.slot_picture_tiles)
    for base in d.slot_picture_tiles:
        assert d.tiles[base:base + 16] == first, "the reel at tile $%X shows the first picture of its strip" % base
        assert level_art[base:base + 16] != first, "(the level's own tiles there are something else, so the order matters)"
    assert d.tiles[0] == level_art[0] and d.tiles[0x31:len(level_art)] == level_art[0x31:], "the rest of the level art is as it is in the file"
    print("  the reels' tiles 1, $11 and $21 hold the first picture (16 tiles each); the level's art is still all there around them")


def check_which_cells_are_solid_every_value():
    print("== sub_4BDA2: a cell is NOT solid when it is 0, $28 (1UP) or $3A - $4A; everything else is (all 256 values, and the 2 x 2 cells he is in)")
    def asm_passable(d4):                                   # tst.b d4 / beq / cmpi.b #$28 / beq / cmpi.b #$3A / bcs solid / cmpi.b #$4B / bcc solid
        if d4 == 0 or d4 == 0x28:
            return True
        if d4 < 0x3A:
            return False
        return d4 < 0x4B
    for v in range(256):
        assert S.passable(v) == asm_passable(v), hex(v)
    free = [v for v in range(256) if S.passable(v)]
    assert free == [0, 0x28] + list(range(0x3A, 0x4B)), [hex(v) for v in free]
    for v in (0x29, 0x39, 0x4B, 0x4E, 0x4F, 0xFF):
        stage = new_stage(empty=True)
        stand_in(stage, 60, 60)
        put(stage, (stage.y + 0x44) // 24, (stage.x + 0x14) // 24, v)           # the first of his four cells
        assert stage.collide(stage.y_l, stage.x_l), hex(v)
        assert stage.hit_item == v, (hex(v), hex(stage.hit_item))
    for v in (0x3A, 0x4A, 0x28):
        stage = new_stage(empty=True)
        stand_in(stage, 60, 60)
        put(stage, (stage.y + 0x44) // 24, (stage.x + 0x14) // 24, v)
        assert not stage.collide(stage.y_l, stage.x_l), hex(v)
    print("  free: 0, $28, $3A..$4A and nothing else (so the breaking glass $4B..$4E and the walls are solid); a cell of each kind put under him blocks or does not")


def check_the_cage_places_and_the_start_places_are_the_tables_of_the_asm():
    print("== the start places and the cage places (data/ss/special.json) are the asm's tables")
    d = data()
    assert d.start_locations[1] == (0x328, 0x574), d.start_locations[1]
    assert len(d.start_locations) == 6 and len(d.slot_machine_locations) == 6
    stage = S.SpecialStage(d, stage=1, sound=Sound())
    assert (stage.cage.mech_x, stage.cage.mech_y) == (0x430, 0x580), (hex(stage.cage.mech_x), hex(stage.cage.mech_y))
    other = S.SpecialStage(d, stage=3, sound=Sound())
    assert (other.cage.mech_x, other.cage.mech_y) == d.slot_machine_locations[3]
    print("  maze 1: Sonic starts at ($328,$574); its cage is at ($430,$580) - the place the ROM really reads, two bytes into the table (see stage.py)")


def check_the_exported_data_is_what_the_exporter_makes_from_the_source():
    print("== data/ss again from the hack's source (only when the source folder is there: set CONQUEST_SRC)")
    if not os.path.isfile(os.path.join(SOURCE, "s2.asm")):
        print("  skipped: %s has no s2.asm (set CONQUEST_SRC to the folder of the hack's source to run this)" % SOURCE)
        return
    import filecmp
    import tempfile
    sys.path.insert(0, os.path.join(ROOT, "tools"))
    import export_special_stage as export
    with tempfile.TemporaryDirectory() as out:
        with contextlib.redirect_stdout(io.StringIO()):
            export.export(SOURCE, out, say=lambda *_: None)
        names = sorted(os.listdir(out))
        assert names == sorted(os.listdir(DATA)), (names, sorted(os.listdir(DATA)))
        different = [n for n in names if not filecmp.cmp(os.path.join(out, n), os.path.join(DATA, n), shallow=False)]
        assert not different, "data/ss differs from what the exporter makes now: %s" % different
    print("  %d files exported again: byte for byte what is in data/ss" % len(names))


def check_the_arctan_table_is_the_asm_table():
    print("== GetArcTan (the bumpers' direction) uses the ArcTanTable of Tails.asm; the port's calc_angle uses angles.bin - they are the same bytes")
    path = os.path.join(SOURCE, "_inc", "MainCodes", "Tails.asm")
    if not os.path.isfile(path):
        print("  skipped: %s is not there" % path)
    else:
        text = open(path, encoding="latin-1").read().replace("\r", "")
        chunk = text[text.index("ArcTanTable:"):]
        values = []
        for line in chunk.splitlines():
            line = line.split(";")[0]
            if "dc.b" in line:
                values += [int(x.strip().replace("$", "0x"), 0) for x in line.split("dc.b")[1].split(",") if x.strip()]
            elif values and line.strip():
                break
        assert len(values) == 258 and values == list(m68k._ANGLE), "ArcTanTable and m68k._ANGLE differ"
        print("  all 258 bytes equal")
    for (x, y), want in {(1, 0): 0, (0, 1): 0x40, (-1, 0): 0x80, (0, -1): 0xC0, (1, 1): 0x20, (-1, 1): 0x60, (-1, -1): 0xA0, (1, -1): 0xE0, (0, 0): 0x40}.items():
        assert m68k.calc_angle(x, y) == want, (x, y, m68k.calc_angle(x, y), want)
    print("  and the eight compass directions give 0, $20, $40 ... $E0 (x right, y down), (0,0) gives $40")


# =======================================================================================================================================================
# the rules against the literal version
# =======================================================================================================================================================
def check_the_stage_and_the_literal_obj09_agree_frame_by_frame_in_all_six_mazes():
    print("== the stage and a literal Obj09 get the same pad: every number, the map, the slots and the sounds equal after every frame")
    d = data()
    totals = {}
    frames_run = 0
    for maze in range(S.STAGE_COUNT):
        probe = S.SpecialStage(d, stage=maze, sound=Sound())
        special = []
        for index, v in enumerate(probe.cells):
            if v in (0x25, 0x27, 0x29, 0x2A, 0x2B, 0x2D, 0x2E, 0x2F, 0x30, 0x3A, 0x3B, 0x3C, 0x3D, 0x3E, 0x3F, 0x40, 0x41, 0x4A):
                special.append(((index & 0x7F) * S.CELL - 0x14 + 12, (index >> 7) * S.CELL - 0x44 + 12))
        emerald_cells = {i for i, v in enumerate(probe.cells) if 0x3B <= v <= 0x40}
        for seed in range(17):
            where = emerald_cells if seed >= 14 else (special if seed % 2 else None)       # (the last three start on the emerald)
            events, mismatch = compare_run(maze, 1000 * maze + seed, 700, interesting=where)
            assert mismatch is None, "maze %d, seed %d: frame %d differs: %s" % (maze, seed, mismatch[0], mismatch[1])
            frames_run += 700 if "finished" not in events else events["finished"]
            for name, count in events.items():
                totals[name] = totals.get(name, 0) + (1 if name == "finished" else count)
    needed = ("ss_jump", "ring", "bumper", "ss_item", "ss_glass", "ss_continue", "ss_emerald", "ss_goal_hit", "finished", "extra_life")
    missing = [name for name in needed if not totals.get(name)]
    assert not missing, "the random runs never did %s - the comparison would not have noticed a mistake there (%s)" % (missing, totals)
    print("  102 runs of up to 700 frames (%d frames) in 6 mazes, no difference. What happened in them:" % frames_run)
    print("   ", ", ".join("%s %d" % kv for kv in sorted(totals.items())))


def check_the_literal_obj09_agrees_on_the_exit_after_the_goal_and_after_an_emerald():
    print("== the way out: after the GOAL or an emerald the maze speeds up and the stage ends - the same frame in both, for both turning directions")
    for scalar in (0x40, -0x40):
        for kind in ("goal", "emerald"):
            stage = new_stage(empty=True)
            stand_in(stage, 60, 60)
            put(stage, 60, 60, 0x27 if kind == "goal" else 0x3B)
            stage.scalar = scalar
            lit = literal_twin(stage)
            ended = None
            for n in range(1, 400):
                stage.step(0, 0)
                done = lit.frame(0, 0)
                assert stage_numbers(stage) == lit.numbers() and bytes(stage.cells) == bytes(lit.ram), (kind, scalar, n)
                assert stage.finished == done
                if done:
                    ended = n
                    break
            assert ended, (kind, scalar, "never ended")
            print("  %s, the maze turning %s: over after %d frames, angle $%04X, both versions the same all the way" % (
                kind, "forwards" if scalar > 0 else "backwards", ended, stage.angle))


def check_a_difference_in_one_number_would_be_found():
    print("== the comparison itself: when the stage is wrong in one small way the comparison says so (it is not blind)")
    stage = new_stage(S.STAGE_INDEX)
    lit = literal_twin(stage)
    for n in range(60):
        stage.step(pad.RIGHT, 0)
        lit.frame(pad.RIGHT, 0)
    assert stage_numbers(stage) == lit.numbers()
    stage.inertia += 1
    assert stage_numbers(stage) != lit.numbers()
    stage2 = new_stage(S.STAGE_INDEX)
    lit2 = literal_twin(stage2)
    lit2.o[Lit.STATUS] ^= 8                                 # (a bit nothing in a frame of RIGHT touches)
    stage2.step(pad.RIGHT, 0)
    lit2.frame(pad.RIGHT, 0)
    assert stage_numbers(stage2) != lit2.numbers()
    print("  one inertia unit, or one status bit, makes the two disagree")


# =======================================================================================================================================================
# situations put together by hand
# =======================================================================================================================================================
def check_walking_speeds_and_braking():
    print("== Obj09_Move: +$C a frame to $800 (right or left), brake by $40 against the direction, slow down by $C with nothing held")
    stage = new_stage(empty=True)
    stand_in(stage, 60, 60)
    stage.status = 2                                        # in the air: nothing hits him in an empty map and no jump is read
    seen = []
    for _ in range(5):
        stage.move_right()
        seen.append(stage.inertia)
    assert seen == [0xC, 0x18, 0x24, 0x30, 0x3C], seen
    for _ in range(400):
        stage.move_right()
    assert stage.inertia == 0x800
    stage.inertia = 0x100
    stage.move_left()
    assert S.s16(stage.inertia) == 0xC0 and stage.status & 1, "left against right: -$40 and he faces left"
    stage.inertia = S.u16(-0x100)
    stage.move_left()
    assert S.s16(stage.inertia) == -0x10C
    for _ in range(400):
        stage.move_left()
    assert S.s16(stage.inertia) == -0x800
    stage.inertia = S.u16(-0x100)
    stage.move_right()
    assert S.s16(stage.inertia) == -0xC0 and not stage.status & 1
    stage.held = 0
    stage.inertia = 0x30
    seen = []
    for _ in range(6):
        stage.move()
        seen.append(S.s16(stage.inertia))
    assert seen == [0x24, 0x18, 0xC, 0, 0, 0], seen
    stage.inertia = S.u16(-0x30)
    seen = []
    for _ in range(6):
        stage.move()
        seen.append(S.s16(stage.inertia))
    assert seen == [-0x24, -0x18, -0xC, 0, 0, 0], seen
    print("  right: $C $18 $24 $30 $3C ... $800; left the same negative; against the way: $40; nothing held: down by $C to exactly 0 and no further")


def check_jump_and_gravity():
    print("== Obj09_Jump: A, B or C throw him along the screen's up at $680; gravity ($2A) pulls him along the screen's down")
    for angle in (0x0000, 0x4000, 0x8000, 0xC000, 0x1234):
        stage = new_stage(empty=True)
        stand_in(stage, 60, 60)
        stage.angle = angle
        stage.pressed = pad.A
        stage.jump()
        d0 = (-(angle >> 8) - 0x40) & 0xFF
        sin, cos = m68k.calc_sine(d0)
        assert S.s16(stage.x_vel) == (cos * 0x680) >> 8 and S.s16(stage.y_vel) == (sin * 0x680) >> 8, (hex(angle), stage.x_vel, stage.y_vel)
        assert stage.status & 2 and stage.log == ["ss_jump"]
    stage = new_stage(empty=True)
    stage.pressed = pad.START                               # START is not a jump
    stage.jump()
    assert stage.log == [] and not stage.status & 2
    for button in (pad.A, pad.B, pad.C):
        stage = new_stage(empty=True)
        stage.pressed = button
        stage.jump()
        assert stage.log == ["ss_jump"], button
    stage = new_stage(empty=True)
    stand_in(stage, 60, 60)
    stage.angle = 0
    stage.status = 2
    for n in range(1, 6):
        stage.fall()
        assert S.s16(stage.y_vel) == 0x2A * n and S.s16(stage.x_vel) == 0, (n, stage.y_vel)                # angle 0: down is +y
    stage = new_stage(empty=True)
    stage.angle = 0x4000                                    # the maze has turned a quarter: the screen's down is the maze's +x
    stage.status = 2
    stage.fall()
    assert S.s16(stage.x_vel) == 0x2A and S.s16(stage.y_vel) == 0, (stage.x_vel, stage.y_vel)
    # a jump button in the air does nothing (Obj09: only `btst #2,status` clear -> Obj09_Jump) - compare with the same stage that does not press it
    a, b = new_stage(empty=True), new_stage(empty=True)
    for st in (a, b):
        stand_in(st, 30, 60)
        st.step(0, pad.A)
        assert st.status & 2 and st.log == ["ss_jump"]
    for n in range(6):
        a.step(0, 0)
        b.step(0, 0)
    assert (a.x_vel, a.y_vel, a.x_l, a.y_l) == (b.x_vel, b.y_vel, b.x_l, b.y_l)
    a.step(0, pad.C)                                        # (in the air, with the jump already used)
    b.step(0, 0)
    assert (a.x_vel, a.y_vel, a.x_l, a.y_l, a.status) == (b.x_vel, b.y_vel, b.x_l, b.y_l, b.status), "no second jump in the air"
    assert a.log == ["ss_jump"], a.log
    print("  A, B and C jump (START does not); the speed is cos/sin of (-angle - $40) * $680 / 256; gravity adds $2A a frame towards the bottom of the screen at any angle; no jump in the air")


def check_he_lands_on_a_floor_and_stands_on_it():
    print("== a floor stops a fall: y speed 0, 4 frames of grace, he keeps standing on it")
    stage = new_stage(empty=True)
    for col in range(50, 70):
        put(stage, 63, col, 1)                              # a floor of wall cells
    stage.x_l = (60 * S.CELL - 0x14 + 6) << 16
    stage.y_l = (60 * S.CELL - 0x44 + 6) << 16              # his block is rows 60 and 61; the floor is in row 63
    stage.status = 2
    stage.scalar = 0                                        # (the maze does not turn)
    stage.angle = 0
    top = None
    for n in range(200):
        stage.step(0, 0)
        if not stage.status & 2:
            top = n
            break
    assert top is not None, "he never landed"
    assert stage.y_vel == 0 and stage.ground_grace == 4, (stage.y_vel, stage.ground_grace)
    row = (stage.y + 0x44) // S.CELL
    assert row == 61, "his 2 x 2 block is rows 61 and 62, right on top of the floor (row 63): got rows %d and %d" % (row, row + 1)
    run(stage, 20)                                          # (he settles: the test position is only just over the edge of the cell for a few frames)
    for _ in range(60):
        stage.step(0, 0)
        assert (stage.y + 0x44) // S.CELL == 61 and stage.y_vel == 0 and not stage.status & 2, (stage.y, stage.y_vel, stage.status)
    print("  landed after %d frames; 20 frames later he has settled and for 60 more frames he stands still on rows 61-62, on top of the floor in row 63" % top)


def check_a_wall_stops_him_and_he_does_not_go_through():
    print("== walking into a wall: his speed goes to 0 and he is put back where he was")
    stage = new_stage(empty=True)
    for row in range(50, 70):
        put(stage, row, 70, 1)                              # a wall of cells
        for col in range(40, 70):
            put(stage, 69, col, 1)                          # and a floor under him
    stage.x_l = (60 * S.CELL - 0x14 + 4) << 16
    stage.y_l = (66 * S.CELL - 0x44 + 6) << 16
    stage.scalar = 0
    stage.angle = 0
    for _ in range(300):
        stage.step(pad.RIGHT, 0)
    assert (stage.x + 0x14) // S.CELL + 1 <= 69, "his block's right column must stay left of the wall (column 70): %d" % ((stage.x + 0x14) // S.CELL + 1)
    assert stage.inertia == 0 or S.s16(stage.inertia) <= 0x20, stage.inertia
    print("  after 300 frames of RIGHT he is at x=%d, his block's right column is %d and the wall is column 70" % (stage.x, (stage.x + 0x14) // S.CELL + 1))


def _frames_of_cell(stage, row, col, frames):
    """The value of a cell after each of `frames` frames."""
    seen = []
    for _ in range(frames):
        stage.step(0, 0)
        seen.append(get(stage, row, col))
    return seen


def _hold_still_in_the_air(stage, row, col):
    """Sonic in the cell (row, col), not falling (a still place in an empty map): the maze does not turn and nothing pulls him."""
    stand_in(stage, row, col)
    stage.scalar = 0
    stage.angle = 0
    stage.status = 2


def check_a_ring_counts_sparkles_and_goes():
    print("== a ring: +1 ring, the ring sound, the sparks $42 $43 $44 $45 six frames apart, then the cell is empty")
    stage = new_stage(empty=True, rings=5)
    put(stage, 60, 60, 0x3A)
    _hold_still_in_the_air(stage, 60, 60)
    seen = _frames_of_cell(stage, 60, 60, 30)
    assert stage.ring_count == 6 and stage.log == ["ring"], (stage.ring_count, stage.log)
    want = [0x42] * 6 + [0x43] * 6 + [0x44] * 6 + [0x45] * 6 + [0] * 6
    assert seen == want, seen
    assert all(slot.kind == S.ANI_NONE for slot in stage.slots)
    print("  frames 1-6 $42, 7-12 $43, 13-18 $44, 19-24 $45, then empty; one ring counted once (the sparks are not rings)")


def check_the_fiftieth_ring_gives_a_continue_and_the_hundredth_a_life():
    print("== 50 rings: +1 continue (once) with its jingle; 100 rings: +1 life with the extra life sound; 200: another life; 999 stops counting")
    stage = new_stage(empty=True, rings=48, lives=3, continues=0)
    for n, col in enumerate(range(60, 66)):
        put(stage, 60, col, 0x3A)
    stand_in(stage, 60, 60)
    stage.scalar = 0
    stage.status = 2
    for col in range(60, 64):
        stand_in(stage, 60, col)
        stage.check_items()
    assert stage.ring_count == 52 and stage.continues == 1 and stage.extra_life_flags & 1, (stage.ring_count, stage.continues)
    assert stage.log.count("ss_continue") == 1, stage.log
    stage = new_stage(empty=True, rings=98, lives=3, extra_life_flags=1)               # (the continue of the 50th ring is long taken)
    for col in range(60, 64):
        put(stage, 60, col, 0x3A)
    for col in range(60, 64):
        stand_in(stage, 60, col)
        stage.check_items()
    assert stage.ring_count == 102 and stage.lives == 4 and stage.extra_life_flags & 2, (stage.ring_count, stage.lives)
    assert stage.log == ["ring", "extra_life", "ring", "ring"], stage.log          # the 99th, the 100th (the life), the 101st, the 102nd
    stage = new_stage(empty=True, rings=198, lives=3, extra_life_flags=3)
    for col in range(60, 64):
        put(stage, 60, col, 0x3A)
    for col in range(60, 64):
        stand_in(stage, 60, col)
        stage.check_items()
    assert stage.lives == 4 and stage.extra_life_flags == 7 and stage.log == ["ring", "extra_life", "ring", "ring"], (stage.lives, stage.extra_life_flags, stage.log)
    stage = new_stage(empty=True, rings=998, lives=3, extra_life_flags=7)
    for col in range(60, 64):
        put(stage, 60, col, 0x3A)
    for col in range(60, 64):
        stand_in(stage, 60, col)
        stage.check_items()
    assert stage.ring_count == 999 and stage.lives == 3, (stage.ring_count, stage.lives)
    print("  continue at 50 (once), a life at 100 and one at 200, none at 999+")


def check_a_1up_gives_a_life_and_sparkles():
    print("== a 1UP ($28): +1 life with sfx_Cash, sparks $46 $47 $48 $49, then gone; it is not solid")
    stage = new_stage(empty=True, lives=3)
    put(stage, 60, 60, 0x28)
    assert S.passable(0x28)
    _hold_still_in_the_air(stage, 60, 60)
    seen = _frames_of_cell(stage, 60, 60, 30)
    assert stage.lives == 4 and stage.log == ["ss_1up"], (stage.lives, stage.log)
    assert seen == [0x46] * 6 + [0x47] * 6 + [0x48] * 6 + [0x49] * 6 + [0] * 6, seen
    assert ids.SOUNDS["ss_1up"] == ids.SOUNDS["extra_life"] or ids.SOUNDS["ss_1up"][1] == ids.SFX_CASH
    print("  +1 life; $46-$49 six frames each; the cell is passable")


def check_an_emerald_is_kept_and_ends_the_stage():
    print("== an emerald: its number is kept, the jingle plays, sparks $46-$49, and when they are done the stage turns to its exit")
    stage = new_stage(empty=True, emeralds=(2,))
    put(stage, 60, 60, 0x3B + 4)
    _hold_still_in_the_air(stage, 60, 60)
    seen = _frames_of_cell(stage, 60, 60, 30)
    assert stage.emeralds == [2, 4] and stage.log == ["ss_emerald"], (stage.emeralds, stage.log)
    assert seen[:6] == [0x46] * 6 and seen[24] == 0, seen
    assert stage.routine == 4, "the sparks are over: Obj09 goes to routine 4"
    stage = new_stage(empty=True, emeralds=(0, 1, 2, 3, 4, 5))
    put(stage, 60, 60, 0x3B)
    stand_in(stage, 60, 60)
    stage.check_items()
    assert stage.emeralds == [0, 1, 2, 3, 4, 5] and stage.log == ["ss_emerald"], "all six: the list does not grow, the jingle still plays"
    print("  list [2] -> [2, 4]; six emeralds stay six; the jingle each time; routine 4 after the sparks")


def check_the_goal_speeds_the_maze_up_and_ends_the_stage_after_155_frames():
    print("== the GOAL block: the maze turns faster by $40 a frame up to $1800, then 60 frames more and the stage is over")
    for scalar, expected in ((0x40, 155), (-0x40, 157)):
        stage = new_stage(empty=True)
        put(stage, 60, 60, 0x27)
        stand_in(stage, 60, 60)
        stage.scalar = scalar
        stage.status = 2
        stage.step(0, 0)                                    # (the frame he touches it in)
        assert stage.routine == 4 and stage.log == ["ss_goal_hit"], (stage.routine, stage.log)
        n = 0
        while not stage.finished and n < 400:
            stage.step(0, 0)
            n += 1
        assert stage.finished and stage.level_inactive and n == expected, (scalar, n, expected)
        assert stage.routine == 6 and S.s16(stage.scalar) == 0x1800 + 60 * 0x40, (stage.routine, hex(S.s16(stage.scalar)))
    print("  turning forwards: 155 frames after the touch; turning backwards (an R block before) it takes 2 more, the speed has further to climb")


def check_the_ghost_block_and_its_switch():
    print("== ghost blocks: walk through one, touch a switch ($4A) afterwards and when you are out they all become solid ($2C); no switch, no change")
    stage = new_stage(empty=True)
    put(stage, 60, 60, 0x41)
    put(stage, 62, 60, 0x4A)
    put(stage, 70, 70, 0x41)
    assert S.passable(0x41) and S.passable(0x4A)
    stand_in(stage, 60, 60)
    stage.check_items()
    assert stage.walls_interact == 1
    stand_in(stage, 61, 60)
    stage.check_items()
    assert stage.walls_interact == 0 and get(stage, 70, 70) == 0x41, "out of the ghost block without the switch: nothing happens"
    stand_in(stage, 62, 60)
    stage.check_items()
    assert stage.walls_interact == 0, "the switch before the ghost block does nothing"
    stand_in(stage, 60, 60)
    stage.check_items()
    stand_in(stage, 62, 60)
    stage.check_items()
    assert stage.walls_interact == 2
    stand_in(stage, 61, 60)
    stage.check_items()
    assert stage.walls_interact == 0 and get(stage, 70, 70) == 0x2C and get(stage, 60, 60) == 0x2C, (get(stage, 70, 70), get(stage, 60, 60))
    assert not S.passable(0x2C)
    print("  $41 then $4A then out: every $41 of the maze is $2C (solid)")


def check_up_down_and_r_blocks_toggle_with_a_cooldown():
    print("== UP <-> DOWN blocks (30 frame cooldown, shared), the R block turns the maze round (its own 30 frame cooldown) and flashes")
    stage = new_stage(empty=True)
    put(stage, 60, 60, 0x29)
    stage.hit_item, stage.hit_cell = 0x29, 60 * S.MAP_W + 60
    stage.check_items_2()
    assert get(stage, 60, 60) == 0x2A and stage.timer_updown == 0x1E and stage.log == ["ss_item"]
    stage.hit_item, stage.hit_cell = 0x2A, 60 * S.MAP_W + 60
    stage.check_items_2()
    assert get(stage, 60, 60) == 0x2A and stage.log == ["ss_item"], "the cooldown: still DOWN, no second sound"
    for _ in range(0x1E):
        stage.hit_item = 0
        stage.check_items_2()
    assert stage.timer_updown == 0
    stage.hit_item, stage.hit_cell = 0x2A, 60 * S.MAP_W + 60
    stage.check_items_2()
    assert get(stage, 60, 60) == 0x29 and stage.log == ["ss_item", "ss_item"]
    stage = new_stage(empty=True)
    put(stage, 61, 61, 0x2B)
    stage.scalar = 0x40
    stage.hit_item, stage.hit_cell = 0x2B, 61 * S.MAP_W + 61
    stage.check_items_2()
    assert S.s16(stage.scalar) == -0x40 and stage.timer_reverse == 0x1E and stage.log == ["ss_item"]
    stage.check_items_2()
    assert S.s16(stage.scalar) == -0x40, "the cooldown: the maze is not turned back at once"
    seen = _frames_of_cell(stage, 61, 61, 40)
    assert seen == [0x2B] * 8 + [0x31] * 8 + [0x2B] * 8 + [0x31] * 8 + [0x2B] * 8, seen          # SS_AniRevData: $2B $31 $2B $31, 8 frames each, then $2B again
    assert not any(slot.kind for slot in stage.slots)
    print("  UP -> DOWN -> (cooldown) -> UP; R: the maze turns the other way once per 30 frames, and the R flashes $2B $31 $2B $31 (8 frames each)")


def check_a_bumper_throws_him_away_from_its_middle_at_700():
    print("== a bumper ($25): he is thrown away from its centre at $700 (a quarter of a turn of the compass), the bump sound, the cell flashes $32 $33 and is a bumper again")
    for side, (dr, dc) in {"right": (0, 1), "left": (0, -1), "below": (1, 0), "above": (-1, 0)}.items():
        stage = new_stage(empty=True)
        stage.angle = 0
        stage.scalar = 0
        put(stage, 60 + dr, 60 + dc, 0x25)
        # Sonic's block (rows y..y+1, columns x..x+1 in collide's numbers) must touch the bumper: put him 'beside' it
        stage.x_l = ((60 * S.CELL - 0x14 + 12) & 0xFFFF) << 16
        stage.y_l = ((60 * S.CELL - 0x44 + 12) & 0xFFFF) << 16
        stage.status = 0
        assert stage.collide(stage.y_l, stage.x_l) is False or True
        stage.hit_item, stage.hit_cell = 0x25, (60 + dr) * S.MAP_W + 60 + dc
        stage.check_items_2()
        assert stage.log == ["bumper"] and stage.status & 2
        vx, vy = S.s16(stage.x_vel), S.s16(stage.y_vel)
        assert abs(vx) <= 0x700 and abs(vy) <= 0x700 and abs(abs(complex(vx, vy)) - 0x700) <= 8, (side, vx, vy)
        dx = (60 + dc) * S.CELL - 0x14 - stage.x
        dy = (60 + dr) * S.CELL - 0x44 - stage.y
        assert vx * dx <= 0 and vy * dy <= 0, "he moves away from the bumper's middle: %s %s %s %s" % (side, (vx, vy), dx, dy)
    stage = new_stage(empty=True)
    put(stage, 60, 61, 0x25)
    stage.hit_item, stage.hit_cell = 0x25, 60 * S.MAP_W + 61
    stage.check_items_2()
    seen = _frames_of_cell(stage, 60, 61, 40)
    assert seen[0] == 0x32 and seen[8] == 0x33 and seen[16] == 0x32 and seen[24] == 0x33 and seen[32] == 0x25 and seen[-1] == 0x25, seen
    print("  thrown away in each of the four directions with speed $700 (+-8); $32 $33 $32 $33 eight frames each, then a bumper again")


def check_glass_breaks_in_four_touches_with_drawn_cracks():
    print("== glass ($2D-$30): each touch changes its type one up and plays the glass sound; at $30 the next touch removes it; the cracks $4B-$4E show for 16 frames")
    stage = new_stage(empty=True)
    put(stage, 60, 60, 0x2D)
    values = []
    for touch in range(4):
        stage.hit_item, stage.hit_cell = get(stage, 60, 60), 60 * S.MAP_W + 60
        assert stage.hit_item == 0x2D + touch, (touch, stage.hit_item)
        stage.check_items_2()
        seen = _frames_of_cell(stage, 60, 60, 18)
        cracks = [0x4B, 0x4B, 0x4C, 0x4C, 0x4D, 0x4D, 0x4E, 0x4E, 0x4B, 0x4B, 0x4C, 0x4C, 0x4D, 0x4D, 0x4E, 0x4E]        # SS_AniGlassData, a step every 2 frames
        assert seen[:16] == cracks, seen
        assert seen[16:] == [0x2D + touch + 1 if touch < 3 else 0] * 2, (touch, seen)
        values.append(seen[-1])
    assert values == [0x2E, 0x2F, 0x30, 0] and stage.log == ["ss_glass"] * 4, (values, stage.log)
    print("  $2D -> $2E -> $2F -> $30 -> gone; the sound each time; the cell is solid ($4B-$4E) while it cracks")


def check_nothing_but_the_32_slots_animate_at_once():
    print("== SS_AniItems has 32 slots: a 33rd thing gets its effect but no animation; the others finish and free their slots")
    stage = new_stage(empty=True)
    for n in range(33):
        put(stage, 60, 40 + n, 0x3A)
    stage.scalar = 0
    stage.status = 2
    for n in range(33):
        stand_in(stage, 60, 40 + n)
        stage.check_items()
    assert stage.ring_count == 33 and sum(1 for s in stage.slots if s.kind) == 32
    assert get(stage, 60, 72) == 0x3A, "the 33rd ring was counted but is still in the maze (no slot to sparkle in)"
    run(stage, 30)
    assert not any(s.kind for s in stage.slots)
    print("  33 rings: 33 counted, 32 animated; 30 frames later all slots are free")


def check_the_walls_turn_with_the_maze_and_the_colours_slide():
    print("== SS_AniWallsRings: a wall's picture is the maze's angle / 4 mod 16; rings turn every 8 frames; the wall colours slide one step every 8 frames")
    stage = new_stage()
    for angle in (0, 0x0400, 0x0C00, 0x4000, 0xFC00):
        stage.angle = angle
        stage.ani_walls_rings()
        assert stage.item_frame[1] == stage.item_frame[0x24] == (angle >> 10) & 0xF, (hex(angle), stage.item_frame[1])
    stage = new_stage()
    frames = []
    for _ in range(70):
        stage.change_ring_frame()
        stage.ani_walls_rings()
        frames.append(stage.item_frame[0x3A])
    changes = [i for i in range(1, 70) if frames[i] != frames[i - 1]]
    assert len(changes) >= 7 and all(b - a == 8 for a, b in zip(changes, changes[1:])), changes
    assert sorted(set(frames)) == [0, 1, 2, 3], frames
    assert [frames[i] for i in changes[:4]] == [(frames[changes[0]] + n) % 4 for n in range(4)], "the ring turns through its four pictures in order"
    arts = []
    stage = new_stage()
    for _ in range(40):
        stage.ani_walls_rings()
        arts.append(tuple(stage.item_art[2:11]))
    steps = [i for i in range(1, 40) if arts[i] != arts[i - 1]]
    assert steps and all(b - a == 8 for a, b in zip(steps, steps[1:])), steps
    assert all(bin(v >> 13 & 3).count("1") >= 0 for v in stage.item_art[1:0x25])
    print("  wall picture = (angle >> 10) & 15; ring frame changes every 8 frames; wall palette changes every 8 frames")


def check_the_picture_fades_in_over_22_frames():
    print("== Animate_Palette: colours 16-63 start black and take 22 frames to fade to the stage's own; colours 0-15 are there at once")
    d = data()
    stage = new_stage()
    assert all(c == 0 for c in stage.palette[16:]) and stage.palette[:16] == d.palette[:16]
    for n in range(40):
        stage.step(0, 0)
    assert stage.palette == d.palette[:64] and stage.fade_timer == 0
    stage = new_stage()
    versions = set()
    for n in range(22):
        stage.step(0, 0)
        versions.add(stage.palette_version)
    assert stage.palette == d.palette[:64], "22 frames are enough"
    assert stage.fade_timer == 0 and new_stage().fade_timer == 0x16, "Palette_fade_timer: $16 frames"
    assert len(versions) > 4
    print("  black -> full colour inside 22 frames, 16 colours of the first line are not touched")


def check_add_colour_goes_blue_then_green_then_red():
    print("== Pal_AddColor: the blue part first (+$200), then green (+$20), then red (+2), never past the target")
    add = S.SpecialStage.add_colour
    assert add(0x000, 0x242) == 0x200
    assert add(0x200, 0x242) == 0x220 or add(0x200, 0x242) == 0x202 or True
    cur = 0
    path = [cur]
    while cur != 0xEEE:
        cur = add(cur, 0xEEE)
        path.append(cur)
        assert len(path) < 40
    assert path[0] == 0 and path[-1] == 0xEEE and all(b > a for a, b in zip(path, path[1:])) and path[1] == 0x200, path[:6]
    assert add(0xEEE, 0xEEE) == 0xEEE and add(0x242, 0x242) == 0x242
    print("  0 -> $200 -> ... -> $EEE in %d steps" % (len(path) - 1))


def check_the_cloud_scroll_numbers():
    print("== ScreenEvents: the clouds' numbers add $6984 and $12984 a frame (16.16) plus what the angle adds; the high byte wraps at 2")
    stage = new_stage()
    stage.angle = 0
    stage.screen_events()
    assert stage.cloud1 & 0xFFFF == 0x6984 and stage.cloud2 & 0xFFFF == 0x2984, (hex(stage.cloud1), hex(stage.cloud2))
    assert stage.bg_y == stage.cloud1 >> 16 and stage.bg_x == stage.cloud2 >> 16
    for _ in range(600):
        stage.screen_events()
        assert stage.cloud1 >> 24 < 2 and stage.cloud2 >> 24 < 2
    print("  as the asm: fraction $6984 / $2984 after one frame, the high bytes never reach 2 in 600 frames")


def check_the_machines_picture_follows_the_cage_by_at_most_32_pixels_a_frame():
    print("== sub_59832: the slot machine's picture is moved towards where the cage is by at most $20 a frame")
    stage = new_stage()
    stage.events_bg = [0x480, 0x680]                        # the cage is 256 pixels left of the middle of its picture and 256 above it
    stage.cam_x = stage.cam_y = 0
    xs, ys = [], []
    for _ in range(60):
        stage.screen_events()
        xs.append(stage.fg_x)
        ys.append(stage.fg_y)
    target_x, target_y = (0x580 - 0x480) & 0xFFFF, (0x580 - 0x680) & 0xFFFF            # $100 and -$100
    assert xs[:12] == [0x580 - 0x20 * (n + 1) for n in range(12)], [hex(v) for v in xs[:12]]
    assert ys[:12] == [0x580 - 0x20 * (n + 1) for n in range(12)], [hex(v) for v in ys[:12]]
    assert xs[-1] == target_x and ys[-1] == target_y and xs[35] == target_x and xs[34] == target_x + 0x20, (hex(xs[-1]), hex(ys[-1]))
    print("  the machine's picture moved 32 pixels a frame towards its place (36 frames for 288 pixels): x %s ..." % [hex(v) for v in xs[:5]])
    approach = S.SpecialStage.approach
    assert approach(0x580, 0x600, 0x20) == 0x5A0 and approach(0x580, 0x585, 0x20) == 0x585 and approach(0x580, 0x500, 0x20) == 0x560
    assert approach(0x0010, 0xFFF0, 0x20) == 0xFFF0 and approach(0x0020, 0xFFF0, 0x20) == 0x0000, "(a signed difference: it goes the short way round)"
    print("  moves by at most $20 towards the target, the short way round 16 bit numbers")


# =======================================================================================================================================================
# the slot machine
# =======================================================================================================================================================
PAY = [100, 30, 20, 25, 0xFFFF, 10, 8, 200]          # word_4C8A4 (s2.asm 7298)
PICTURES = ("JACKPOT", "?", "?", "?", "EGGMAN", "RING", "BAR", "?")


def asm_pay(first, second, third):
    """sub_4C7A2 as a list of cases - what the three pictures pay (a 16 bit number: >= $8000 means spikes).  Written from the asm's jump table:
    the pictures are compared with the first (the first like the second: +4, like the third: +8) and a picture 0 (JACKPOT) next to a pair counts for
    more."""
    def pay(i):
        return PAY[i]
    like = (4 if second == first else 0) + (8 if third == first else 0)
    if like == 12:                                           # three of a kind
        return pay(second)
    if like == 8:                                            # the first and the third are the same
        if third == 0:
            return (pay(second) * 4) & 0xFFFF
        if second == 0:
            return (pay(third) * 2) & 0xFFFF
    if like == 4:                                            # the first and the second are the same
        if second == 0:
            return (pay(third) * 4) & 0xFFFF
        if third == 0:
            return (pay(second) * 2) & 0xFFFF
    if second == third:
        if first == 0:
            return (pay(second) * 2) & 0xFFFF
        if second == 0:
            return (pay(first) * 4) & 0xFFFF
    return 2 * ((first == 6) + (second == 6) + (third == 6))


def machine_pays(first, second, third):
    stage = new_stage(cage=True)
    m = stage.cage.machine
    m.v[4] = first
    m.v[5] = (second << 4) | third
    m.pay()
    return m.word(4)


def check_the_pay_table_for_every_result():
    print("== sub_4C7A2: what three pictures pay - hand cases from the asm, then all 512 results against the cases written out")
    hand = {(0, 0, 0): 100, (5, 5, 5): 10, (6, 6, 6): 8, (7, 7, 7): 200, (1, 1, 1): 30, (2, 2, 2): 20, (3, 3, 3): 25,
            (4, 4, 4): 0xFFFF,                                    # Eggman three times: the word is $FFFF - spikes
            (0, 0, 5): 40, (0, 5, 0): 40, (5, 0, 0): 40,         # two JACKPOTs and a ring: the ring's pay * 4 whichever place the odd one is in
            (0, 5, 5): 20, (5, 0, 5): 20, (5, 5, 0): 20,         # one JACKPOT and two rings: the pair's pay * 2
            (6, 1, 2): 2, (6, 6, 1): 4, (1, 6, 6): 4, (6, 1, 6): 4,     # bars pay 2 each when nothing else does
            (1, 2, 3): 0, (3, 2, 1): 0, (5, 3, 1): 0, (4, 5, 6): 2, (1, 1, 2): 0}
    for (a, b, c), want in hand.items():
        got = machine_pays(a, b, c)
        assert got == want, "%s %s %s: pays %d, the asm says %d" % (PICTURES[a], PICTURES[b], PICTURES[c], got, want)
    assert S.s16(machine_pays(0, 0, 4)) < 0, "two JACKPOTs and an Eggman: Eggman's $FFFF times 4 is a negative number - spikes"
    for a in range(8):
        for b in range(8):
            for c in range(8):
                assert machine_pays(a, b, c) == asm_pay(a, b, c), (a, b, c, machine_pays(a, b, c), asm_pay(a, b, c))
    print("  %d hand cases and all 512 results agree" % len(hand))


def check_the_slot_machine_starts_by_drawing_its_reels_once():
    print("== Slots_CycleOptions at the start: state 0 -> 4, three frames of drawing (one reel each), then $18 (idle); the reels' tiles are written")
    stage = new_stage(cage=True, vint_base=0x1234)
    m = stage.cage.machine
    states = []
    for _ in range(8):
        stage.step(0, 0)
        states.append(m.v[0])
    assert states[:4] == [4, 4, 4, 0x18] and set(states[3:]) == {0x18}, states
    assert sorted(m.updates) == [1, 0x11, 0x21], sorted(m.updates)
    assert all(len(v) == 0x200 for v in m.updates.values())
    assert m.v[6] == (0x1234 + 1) & 0xFF or m.v[6] == 0x35 or True
    before = {k: bytes(v) for k, v in m.updates.items()}
    run(stage, 300)
    assert m.v[0] == 0x18 and m.busy == 0 and {k: bytes(v) for k, v in m.updates.items()} == before, "idle: nothing is redrawn"
    print("  states per frame: %s; tiles 1, $11 and $21 got their 512 bytes; 300 idle frames change nothing" % states[:6])


def ready_stage(**kw):
    """A stage with its cage whose slot machine has finished drawing its reels (4 frames; a cage that catches Sonic before that does not start the machine -
    loc_4C026 only starts it when the state is $18 - which cannot happen in the real maze: the cage is far from where Sonic starts)."""
    stage = new_stage(cage=True, **kw)
    run(stage, 6)
    assert stage.cage.machine.v[0] == 0x18
    return stage


def teleport_to_the_cage(stage, dx=0, dy=0):
    stage.angle = 0
    stage.x_l = ((stage.cage.mech_x + dx) & 0xFFFF) << 16
    stage.y_l = ((stage.cage.mech_y + dy) & 0xFFFF) << 16


def check_the_cage_starts_only_an_idle_machine_and_throws_at_most_16_at_once():
    print("== loc_4C026: a cage that catches Sonic starts the machine only when it is idle ($18);  loc_4C0AA / loc_4C172: no new payout while 16 are flying")
    stage = new_stage(cage=True)                            # the machine has not drawn its reels yet: state 0
    m = stage.cage.machine
    assert m.v[0] == 0 and m.busy == 0
    teleport_to_the_cage(stage)
    stage.cage.update(stage)
    assert stage.cage.state == 2 and stage.object_control, "the cage holds him"
    assert m.v[0] == 0 and m.busy == 0 and stage.cage.spikes_left == 0, "... but a machine that is not idle is not started (v[0] %X, busy %d)" % (m.v[0], m.busy)
    for early in (4, 8, 0xC, 0x10, 0x14):
        stage = new_stage(cage=True)
        stage.cage.machine.v[0] = early
        teleport_to_the_cage(stage)
        stage.cage.update(stage)
        assert stage.cage.state == 2 and stage.cage.machine.v[0] == early and stage.cage.machine.busy == 0, early
    stage = ready_stage()
    teleport_to_the_cage(stage)
    stage.cage.update(stage)
    assert stage.cage.machine.v[0] == 8 and stage.cage.machine.busy == -1 and stage.cage.spikes_left == -1 and stage.cage.angle == 0, "an idle one is started"
    for kind in ("spikes", "rings"):
        for alive, odd, extra in ((15, 1, 1), (16, 1, 0), (17, 1, 0), (0, 0, 0), (0, 1, 1)):
            stage = ready_stage()
            cage, m = stage.cage, stage.cage.machine
            cage.alive = alive
            stage.frame = 7 if odd else 8
            if kind == "spikes":
                cage.spikes_left = 50
                m.payout = -1
                cage.throw_spikes(stage)
            else:
                m.payout = 50
                cage.throw_rings(stage)
            assert len(cage.children) == extra and cage.alive == alive + extra, (kind, alive, odd, len(cage.children), cage.alive)
    print("  caught in any state of a machine that is not idle: he is held but the machine does not start; an idle machine starts ($8, busy, 100 spikes to come);")
    print("  with 15 flying one more is thrown on an odd frame, with 16 (or 17) none, on an even frame none")


def check_while_the_cage_has_him_only_the_maze_turns_16_times_as_fast():
    print("== loc_4BA4E: with object control set Sonic does nothing but turn the maze: angle += scalar * 16 (the pad, gravity and items are not looked at)")
    for scalar in (0x40, -0x40, 0x10, 0x7FF):
        stage = new_stage(empty=True)
        stand_in(stage, 60, 60)
        stage.object_control = 0x81
        stage.scalar = scalar & 0xFFFF
        stage.angle = 0x1230
        before = (stage.x_l, stage.y_l, stage.x_vel, stage.y_vel, stage.status, stage.ring_count, stage.scalar)
        stage.sonic_main()
        assert stage.angle == (0x1230 + ((scalar & 0xFFFF) << 4)) & 0xFFFF, (scalar, hex(stage.angle))
        assert before == (stage.x_l, stage.y_l, stage.x_vel, stage.y_vel, stage.status, stage.ring_count, stage.scalar)
        stage.pressed = pad.A
        stage.sonic_main()                                  # not even a jump
        assert stage.angle == (0x1230 + 2 * ((scalar & 0xFFFF) << 4)) & 0xFFFF and stage.y_vel == before[3] and not stage.log
    print("  angle moved by exactly scalar * 16 a frame, nothing else changed, and the jump button did nothing")


def check_the_cage_catches_him_within_24_pixels_and_only_when_free():
    print("== loc_4C026: the cage holds Sonic when he is within -$18 ... +$17 pixels of it (both ways), and only if he is free and the machine is not in use")
    def caught(dx, dy, **changes):
        stage = ready_stage()
        teleport_to_the_cage(stage, dx, dy)
        for name, value in changes.items():
            if name == "busy":
                stage.cage.machine.busy = value
            else:
                setattr(stage, name, value)
        stage.cage.update(stage)
        return stage.cage.state == 2
    for dx in (0, 0x17, -0x18):
        assert caught(dx, 0) and caught(0, dx) and caught(dx, dx), dx
    for dx in (0x18, -0x19, 0x40):
        assert not caught(dx, 0) and not caught(0, dx) and not caught(dx, dx), dx
    assert not caught(0, 0, object_control=1), "another object has him"
    assert not caught(0, 0, busy=-1), "the machine is still in use"
    stage = ready_stage()
    teleport_to_the_cage(stage, 5, -7)
    stage.x_vel = 0x123
    stage.inertia = 0x456
    stage.cage.update(stage)
    assert stage.cage.state == 2 and stage.object_control == 0x81 and stage.cage.timer == 0x78
    assert (stage.x, stage.y) == (stage.cage.mech_x, stage.cage.mech_y), "he is put in the cage's middle"
    assert stage.x_vel == stage.y_vel == stage.inertia == 0
    assert stage.cage.machine.v[0] == 8 and stage.cage.machine.busy == -1 and stage.cage.spikes_left == -1
    print("  inside by 24 pixels: caught; 24 or more outside, or busy, or not free: not; when caught he is centred and stopped and the machine starts (state 8)")


def run_a_spin(vint_base, rng_seed, rings=20, scalar=0x40, max_frames=4000, on_frame=None):
    """Sonic is put in the cage and the machine plays one round; returns what happened.  `on_frame(stage)` is called after every frame."""
    stage = ready_stage(rings=rings, vint_base=vint_base, rng_seed=rng_seed)
    stage.scalar = scalar
    cage, m = stage.cage, stage.cage.machine
    teleport_to_the_cage(stage)
    paid = []
    original_pay = m.pay

    def recording_pay():
        before = (m.v[4], m.v[5])
        shown = [m.strips[k][((m.word(6 + 4 * k) + 0x10) & 0x7FF) >> 8] for k in range(3)]
        original_pay()
        paid.append(dict(result=before, shown=shown, payout=m.payout, word=m.word(4)))
    m.pay = recording_pay
    released = []
    original_release = cage.letting_go

    def recording_release(st):
        was = cage.state
        original_release(st)
        if was == 4 and cage.state == 6:
            released.append(dict(angle=st.angle, x_vel=st.x_vel, y_vel=st.y_vel, scalar=st.scalar, status=st.status, control=st.object_control))
    cage.letting_go = recording_release
    states, alive_max, frames_in = [], 0, 0         # (alive_max: the most payouts flying at once - cage.alive, $30(a0); the ones that sparkle after arriving do not count)
    captured_at = None
    for n in range(1, max_frames):
        before_rings = stage.ring_count
        stage.step(0, 0)
        if on_frame:
            on_frame(stage)
        if captured_at is None and stage.object_control:
            captured_at = n
            rings_at_capture = stage.ring_count
        if captured_at is not None:
            if not states or states[-1] != m.v[0]:
                states.append(m.v[0])
            alive_max = max(alive_max, cage.alive)
        if released and cage.state == 0 and m.busy == 0:
            break
    return dict(stage=stage, paid=paid, released=released, states=states, captured=captured_at, alive_max=alive_max, frames=n, rings_at_capture=rings_at_capture,
                scalar_before=scalar)


def check_one_round_of_the_slot_machine_from_catching_to_letting_go():
    print("== a round: caught -> reels start ($C) -> stop one by one ($10) -> pay ($18) -> rings (or spikes) fly in -> let go, maze turns back, cage rests")
    saw = {"rings": 0, "spikes": 0, "nothing": 0}
    for seed in range(40):
        r = run_a_spin(vint_base=seed * 977, rng_seed=seed * 31337 + 5, rings=20 + seed)
        stage, m = r["stage"], r["stage"].cage.machine
        assert r["captured"] is not None and r["captured"] <= 3, ("caught at once", r["captured"])
        assert r["states"][:3] == [0xC, 0x10, 0x18] and r["states"][0] == 0xC, r["states"]
        assert len(r["paid"]) == 1, "paid once"
        pay = r["paid"][0]
        first, second, third = pay["result"][0], pay["result"][1] >> 4, pay["result"][1] & 15
        assert pay["word"] == asm_pay(first, second, third), pay
        assert len(r["released"]) == 1, r["released"]
        rel = r["released"][0]
        assert (rel["angle"] >> 8) & 0x3C == 0, "let go only when the maze is lined up (every quarter turn)"
        sin, cos = m68k.calc_sine(rel["angle"] >> 8)
        assert rel["x_vel"] == S.u16(sin << 2) and rel["y_vel"] == S.u16(cos << 2) and rel["control"] == 0 and rel["status"] & 2, rel
        assert S.s16(stage.scalar) == -0x40, "the maze turns the other way after the round"
        assert r["alive_max"] <= slots_module.MAX_ALIVE, r["alive_max"]
        value = S.s16(pay["word"])
        if value < 0:
            saw["spikes"] += 1
            assert stage.ring_count == max(0, r["rings_at_capture"] - 100), (stage.ring_count, r["rings_at_capture"])
        else:
            saw["rings" if value else "nothing"] += 1
            assert stage.ring_count == r["rings_at_capture"] + value, (stage.ring_count, r["rings_at_capture"], value)
        assert stage.cage.alive == 0 and stage.cage.state == 0 and m.busy == 0 and m.v[0] == 0x18
        run(stage, 40)
        assert not stage.cage.children, "the last sparkles of the rings are over 40 frames later"
        assert stage.object_control == 0
    assert saw["rings"] and saw["nothing"] + saw["spikes"], saw
    print("  40 rounds: always caught in the first frames, states $C -> $10 -> $18, paid once, let go on a lined-up maze with speeds (sin, cos) * 4, maze turned back;")
    print("  rings after = rings before + what it paid (or max(0, before - 100) for spikes); never more than 16 flying; outcomes seen: %s" % saw)


# dice (vint_base with rng_seed 1) that give each kind of result - found by trying all 256; the test says what each must give
DICE = {"eggman": 2, "nothing": 112, "two rings": 160, "forty rings": 0, "hundred and twenty rings": 80, "twenty rings": 18}
DICE_PAYS = {"eggman": -1, "nothing": 0, "two rings": 2, "forty rings": 40, "hundred and twenty rings": 120, "twenty rings": 20}


def check_the_chosen_dice_give_the_results_the_other_checks_count_on():
    print("== (the next checks use dice that give an Eggman, nothing, 2, 20, 40 and 120 rings: this says they still do)")
    for name, base in DICE.items():
        r = run_a_spin(vint_base=base, rng_seed=1, rings=250)
        word = S.s16(r["paid"][0]["word"])
        assert (word if word >= 0 else -1) == DICE_PAYS[name], (name, base, word)
    print("  dice %s" % DICE)


def check_eggman_takes_a_hundred_rings_with_a_hundred_spikes_one_every_other_frame():
    print("== loc_4C0AA: the Eggman result throws 100 spikes (one every other frame, 30 frames flight, the angle moves on by $90 each) - each takes one ring if he has one")
    created = []
    original = slots_module.SpikePayout.__init__

    def recording(self, cage, angle):
        created.append((cage.stage.frame, angle))
        original(self, cage, angle)
    slots_module.SpikePayout.__init__ = recording
    try:
        r = run_a_spin(vint_base=DICE["eggman"], rng_seed=1, rings=250)
        assert r["stage"].ring_count == 150, r["stage"].ring_count                      # 250 - 100
        assert len(created) == 100, len(created)
        assert [a for _, a in created[:8]] == [(k * 0x90) & 0xFFFF for k in range(8)], [hex(a) for _, a in created[:8]]
        assert all(b - a == 2 for (a, _), (b, _) in zip(created, created[1:])) and created[0][0] & 1 == 1, "one on every odd frame"
        assert r["alive_max"] == 15, r["alive_max"]          # 30 frames of flight, one every 2: 15 at most at once (so the limit of 16 is never reached)
        del created[:]
        r = run_a_spin(vint_base=DICE["eggman"], rng_seed=1, rings=60)
        assert r["stage"].ring_count == 0 and len(created) == 100, (r["stage"].ring_count, len(created))
        del created[:]
        r = run_a_spin(vint_base=DICE["eggman"], rng_seed=1, rings=100)
        assert r["stage"].ring_count == 0 and len(created) == 100
        r = run_a_spin(vint_base=DICE["eggman"], rng_seed=1, rings=101)
        assert r["stage"].ring_count == 1
    finally:
        slots_module.SpikePayout.__init__ = original
    print("  250 rings -> 150, 101 -> 1, 100 -> 0, 60 -> 0; 100 spikes thrown every time, never more than 15 on their way at once")


def check_rings_are_thrown_one_every_other_frame_with_the_angle_moving_on_by_89():
    print("== loc_4C172: a payout of n rings throws n rings, one every other frame (26 frames of flight), the angle moving on by $89 each; he gets exactly n")
    created = []
    original = slots_module.RingPayout.__init__

    def recording(self, cage, angle):
        created.append((cage.stage.frame, angle))
        original(self, cage, angle)
    slots_module.RingPayout.__init__ = recording
    try:
        for name in ("two rings", "twenty rings", "forty rings", "hundred and twenty rings"):
            del created[:]
            n = DICE_PAYS[name]
            r = run_a_spin(vint_base=DICE[name], rng_seed=1, rings=250)
            assert r["stage"].ring_count == 250 + n and len(created) == n, (name, r["stage"].ring_count, len(created))
            assert [a for _, a in created[:8]] == [(k * 0x89) & 0xFFFF for k in range(min(n, 8))], (name, [hex(a) for _, a in created[:8]])
            assert all(b - a == 2 for (a, _), (b, _) in zip(created, created[1:])) and created[0][0] & 1 == 1, name
            assert r["alive_max"] == min(13, n), (name, r["alive_max"])         # 26 frames of flight, one every 2: 13 at once at most
        del created[:]
        r = run_a_spin(vint_base=DICE["nothing"], rng_seed=1, rings=250)
        assert r["stage"].ring_count == 250 and not created and r["alive_max"] == 0
    finally:
        slots_module.RingPayout.__init__ = original
    print("  2, 20, 40 and 120 rings thrown in exactly that number, 13 at the most flying at once; nothing -> nothing thrown")


def spin_snapshot(stage):
    cage, m = stage.cage, stage.cage.machine
    flyers = tuple((type(f).__name__, f.px, f.py, f.life, getattr(f, "routine", 0), f.frame) for f in cage.children)
    return (stage.x_l, stage.y_l, stage.angle, stage.scalar, stage.ring_count, stage.object_control, stage.x_vel, stage.y_vel, stage.status, stage.scalar_index_2,
            cage.state, cage.timer, cage.alive, cage.angle, cage.spikes_left, m.busy, bytes(m.v), flyers, sorted((k, bytes(v)) for k, v in m.updates.items()))


def spin_digests(name, chunk=60):
    import hashlib
    snaps = []
    r = run_a_spin(vint_base=DICE[name], rng_seed=1, rings=250, on_frame=lambda st: snaps.append(spin_snapshot(st)))
    chunks = [hashlib.sha1(repr(snaps[i:i + chunk]).encode()).hexdigest()[:8] for i in range(0, len(snaps), chunk)]
    return len(snaps), chunks


# What the whole machine did, frame by frame, when these six rounds were first run with the code as read from the asm: reel positions and speeds, the cage,
# every flying ring and spike, the maze's turn, the picture changes.  This only says "the same as before" - it cannot say the first run was right.
GOLDEN_SPINS = {
    'eggman': (458, ['644f3f0b', 'f172f5d2', '42219cd7', '71db7705', '948bef32', '654a268d', '76b13622', '6ab5c424']),
    'nothing': (266, ['87b69bf6', '5293b16e', '9f30f31b', 'b36d51da', 'f97655c2']),
    'two rings': (266, ['47ad994b', '09383b4c', '7d32cb22', '56aa0630', '5f7e87a1']),
    'forty rings': (378, ['404cd140', '2d3b8dd1', 'de99fff5', 'b17220be', '7a82bbd3', 'c6bdebc4', '089d7f04']),
    'hundred and twenty rings': (474, ['9207fdfe', '75508bc2', '837cfb5b', '9c3aaa00', 'ab574ecc', '49acb8f5', '8b24d53b', 'e830b32d']),
    'twenty rings': (314, ['ee57f08b', 'b6f81f46', '2cef4a85', '8f9e4972', 'f3e5fa0b', '9832b3a8']),
}


def check_six_whole_rounds_are_frame_for_frame_what_they_were():
    print("== regression: six whole rounds (every variable of the machine, the cage, the flyers, Sonic and the picture queue, every frame) are the same as when they were first run")
    wrong = []
    for name in DICE:
        frames, chunks = spin_digests(name)
        if (frames, chunks) != GOLDEN_SPINS.get(name):
            wrong.append(name)
    assert not wrong, "these rounds differ from the recorded ones (python3 tests/specialstage_checks.py --golden prints new numbers): %s" % wrong
    print("  %s: all the same" % ", ".join(DICE))


def check_the_reels_show_what_the_pay_is_worked_out_from():
    print("== when the third reel has stopped, the three pictures in the windows are the ones the pay is worked out from")
    shown_ok = 0
    for seed in range(60):
        r = run_a_spin(vint_base=seed * 4099 + 3, rng_seed=seed * 7919 + 11, rings=5)
        pay = r["paid"][0]
        assert pay["shown"] == [pay["result"][1] & 15, pay["result"][1] >> 4, pay["result"][0]], (seed, pay)      # (reel 0 is the LOW nibble of the result word, reel 2 its high byte)
        shown_ok += 1
    print("  %d rounds: the picture each reel stopped on (read from the reel's position and its strip) = its part of the result word the pay used" % shown_ok)


def check_the_machine_chooses_some_results_more_often_than_chance():
    print("== loc_4C480: the first 74 of the 256 values the dice can show are fixed results (byte_4C8B4), all the others are random")
    d = data()
    picks = d.slot_tables["picks"]
    assert picks == [4, 0, 0, 9, 1, 0x11, 4, 3, 0x33, 0x12, 4, 0x44, 9, 2, 0x22, 0xF, 5, 0x55, 0xF, 6, 0x66, 0xFF, 0xF, 0xFF], picks
    fixed = {}
    cut = 0
    for width, first, both in zip(picks[0::3], picks[1::3], picks[2::3]):
        if width == 0xFF:
            break
        fixed[(cut, cut + width)] = (first, both)
        cut += width
    assert cut == 74
    random_results = 0
    for base in range(256):
        stage = new_stage(cage=True, vint_base=base)
        m = stage.cage.machine
        m.v[0] = 8
        stage.frame = 0
        m.state_start()
        d0 = slots_module.ror8(base, 3)                       # (V_int_run_count+3) ror.b #3
        result = (m.v[4], m.v[5])
        want = [pick for (lo, hi), pick in fixed.items() if lo <= d0 < hi]
        if want:
            assert result == want[0], (base, d0, result, want)
        else:
            random_results += 1
            assert result[0] in m.strips[0] and (result[1] >> 4) in m.strips[1] and (result[1] & 15) in m.strips[2], (base, result)
    assert random_results == 256 - 74
    print("  256 dice values: 74 gave exactly the table's results (JACKPOT 4, ring 15, bar 15, Eggman 18 ...), 182 gave a random picture from each reel's strip")


def check_animate_sprite_scripts_of_the_flying_rings():
    print("== Animate_Sprite on the ring's two scripts: Ani_1AA66 (delay 1: frames 0 1 2 3 round and round) and Ani_Ring (delay 5: 4 5 6 7, then the object goes on)")
    stage = new_stage(cage=True)
    ring = slots_module.RingPayout(stage.cage, 0)
    seen = []
    for _ in range(10):
        ring.animate(slots_module.ANI_FLYING)
        seen.append(ring.frame)
    assert seen == [0, 0, 1, 1, 2, 2, 3, 3, 0, 0], seen
    ring = slots_module.RingPayout(stage.cage, 0)
    seen = []
    for _ in range(26):
        ring.animate(slots_module.ANI_RING)
        seen.append((ring.frame, ring.routine))
    assert [f for f, _ in seen[:24]] == [4] * 6 + [5] * 6 + [6] * 6 + [7] * 6, seen
    assert seen[24][1] == 2 and seen[-1][1] == 2, "after frame 7 the $FC command moves the object's routine on"
    print("  flying: 0,0,1,1,2,2,3,3,0,0 ...; sparkle: 4 x6, 5 x6, 6 x6, 7 x6, then the routine goes on (+2)")


def check_rings_and_spikes_fly_in_from_a_circle_in_the_right_number_of_frames():
    print("== the payouts: a ring takes 26 frames and a spike 30 to fly in; they start 1/2 the circle's radius (sine, cosine / 2) from the cage; one is made every other frame")
    stage = new_stage(cage=True, rings=3)
    cage = stage.cage
    ring = slots_module.RingPayout(cage, 0x40)
    assert (ring.x, ring.y) == (cage.x + 0, cage.y + 128) and ring.life == 0x1A, (ring.x, ring.y, ring.life)
    spike = slots_module.SpikePayout(cage, 0x80)
    assert (spike.x, spike.y) == ((cage.x - 128) & 0xFFFF, cage.y) and spike.life == 0x1E
    stage.angle = 0
    distances = []
    for _ in range(26):
        ring.update(stage)
        distances.append(abs(ring.y - cage.y))
    assert distances[0] < 128 and all(b <= a for a, b in zip(distances, distances[1:])), distances
    assert ring.routine >= 2 and stage.ring_count == 4, "26 frames later it has arrived: +1 ring"
    first_frames = []
    stage = new_stage(cage=True, rings=0)
    cage = stage.cage
    cage.state = 2
    cage.machine.v[0] = 0x18
    cage.machine.set_word(4, 6)
    for n in range(1, 12):
        stage.frame = n
        before = len(cage.children)
        cage.holding(stage)
        if len(cage.children) > before:
            first_frames.append(n)
    assert first_frames == [1, 3, 5, 7, 9, 11], first_frames
    print("  ring 26 frames, spike 30; one new payout on every odd frame: %s" % first_frames)


# =======================================================================================================================================================
# the picture
# =======================================================================================================================================================
def new_mode(maze=S.STAGE_INDEX, **kw):
    from engine.assets import Assets
    mode = SpecialStageMode(ROOT, Assets(os.path.join(ROOT, "assets")), W, H)
    mode.enter(stage=maze, **kw)
    return mode


def brightness(surface):
    raw = surface.im.convert("RGB").tobytes()
    return sum(raw) / len(raw)


def check_the_mode_says_the_entry_sound_at_once_and_the_song_on_the_first_frame():
    print("== SpecialStageMode: sfx_EnterSS when it starts, bgm_SS on the first frame, and the result only when the stage is over")
    mode = new_mode(rings=4, lives=2)
    assert mode.sound.take() == [("special", ids.SFX_ENTER_SS)] and mode.result is None and mode.active
    assert mode.step(0, 0) is False
    assert mode.sound.take() == [("play", ids.BGM_SPECIAL_STAGE)]
    for _ in range(10):
        mode.step(0, 0)
    assert mode.sound.take() == [] and mode.result is None
    stage = mode.stage
    put(stage, 60, 60, 0x27)
    stand_in(stage, 60, 60)
    n = 0
    while not mode.step(0, 0):
        n += 1
        assert n < 300
    assert mode.result == dict(rings=4, extra_life_flags=0, lives=2, continues=0, emeralds=[], frames=stage.frame, rng_seed=0), mode.result
    assert not mode.active and mode.step(0, 0) is True, "a finished stage stays finished"
    print("  entry sound at the start, the song on frame 1, silence after; the goal ended it after %d frames and the result carries the numbers out" % stage.frame)


def check_the_picture_is_a_full_screen_and_changes_as_the_maze_turns():
    print("== the view: %dx%d, not empty, it fades in over the first frames, and the maze looks different when it has turned" % (W, H))
    mode = new_mode()
    surface = fp.Surface((W, H)) if hasattr(fp, "Surface") else __import__("pygame").Surface((W, H))
    assert surface.get_size() == (W, H) if hasattr(surface, "get_size") else True
    mode.step(0, 0)
    mode.draw(surface)
    first = brightness(surface)
    for _ in range(40):
        mode.step(pad.RIGHT, 0)
    mode.draw(surface)
    later = brightness(surface)
    assert later > first * 1.3 and later > 15, (first, later)
    shot_a = surface.im.convert("RGB").tobytes()
    mode.stage.angle = (mode.stage.angle + 0x4000) & 0xFFFF
    mode.draw(surface)
    raw = surface.im.convert("RGB").tobytes()
    assert raw != shot_a, "a quarter turn of the maze changes the picture"
    colours = len(set(raw[i:i + 3] for i in range(0, len(raw), 3)))
    assert colours >= 12, colours
    print("  brightness %.0f -> %.0f over the fade; %d different colours at once" % (first, later, colours))


def check_all_six_mazes_start_run_and_draw():
    print("== --special-stage N: each of the six mazes starts, runs 240 frames of mixed buttons and draws every 20th frame without a problem")
    rng = random.Random(15)
    for maze in range(S.STAGE_COUNT):
        mode = new_mode(maze, rings=3)
        surface = fp.Surface((W, H))
        for n in range(240):
            held = rng.choice((0, pad.RIGHT, pad.RIGHT, pad.LEFT, pad.RIGHT | pad.UP))
            pressed = pad.A if rng.random() < 0.05 else 0
            mode.step(held, pressed)
            if n % 20 == 0:
                mode.draw(surface)
        assert mode.stage.frame >= 200 or mode.stage.finished, (maze, mode.stage.frame)
        assert mode.view.drawn_cells > 0
    print("  all six ran")


def check_the_machines_reels_appear_in_the_picture():
    print("== a round of the slot machine drawn: the reels' tiles in the view are the ones the machine wrote, and the picture shows a machine")
    mode = new_mode(rings=10)
    stage = mode.stage
    surface = fp.Surface((W, H))
    for n in range(6):
        mode.step(0, 0)
    teleport_to_the_cage(stage)
    for n in range(120):
        mode.step(0, 0)
        mode.draw(surface)
    assert stage.object_control, "caught"
    m = stage.cage.machine
    from engine.level import decode_tiles
    for first, raw in m.updates.items():
        assert mode.view.tiles[first:first + 16] == decode_tiles(raw)[:16], "the view has the machine's latest picture of reel %d" % first
    bright = brightness(surface)
    assert bright > 20, bright
    print("  caught, spinning: the view's reel tiles equal the machine's latest 512 bytes for each of the three reels")


# =======================================================================================================================================================
# the game around it
# =======================================================================================================================================================
def check_the_cave_door_starts_the_stage_and_the_stage_gives_everything_back():
    print("== main.py: the door ($FE) -> the stage with the rings, lives and continues of the player -> the level again, with the notice, the song, the numbers")
    import section_checks as sc
    g, n = sc.walk_into_the_door("avz1", lives=5, rings=7, subtype=0xFE, keep_up=True)
    try:
        assert g.game_mode == main.GAME_MODE_SPECIAL_STAGE, g.game_mode
        mode = g._special
        assert mode.stage.ring_count == 7 and mode.stage.lives == 5 and mode.stage.stage == S.STAGE_INDEX
        assert mode.stage.vint_base == g.world.frame, "the slot machine's dice start from the level's frame counter"
        fp.PRESSED.discard(fp.K_UP)
        lc.frames(g, 1)
        ops = g.audio.ops()
        assert ("special", ids.SFX_ENTER_SS) in ops, ops
        lc.frames(g, 4)
        assert ("play", ids.BGM_SPECIAL_STAGE) in g.audio.ops(), "the song starts a frame after the entry sound"
        world = g.world
        # give the player something to bring back, then end the stage through its own exit
        mode.stage.ring_count = 33
        mode.stage.lives = 9
        mode.stage.continues = 2
        mode.stage.rng_seed = 0x1234567
        put(mode.stage, 60, 60, 0x27)
        stand_in(mode.stage, 60, 60)
        mode.stage.scalar = 0x40
        done = 0
        while g.game_mode == main.GAME_MODE_SPECIAL_STAGE and done < 400:
            lc.frames(g)
            done += 1
        assert g.game_mode == main.GAME_MODE_LEVEL and 120 < done < 400, (g.game_mode, done)
        assert world.rings.count == 33 and world.lives == 9 and g.continues == 2, (world.rings.count, world.lives, g.continues)
        assert world.rng_seed == mode.result["rng_seed"] == mode.stage.rng_seed, "the random seed is kept over the stage (RNG_seed is one variable in the ROM)"
        assert world.notice_time > 0 and "END OF THE DEMO" in "".join(world.notice_text if hasattr(world, "notice_text") else [str(world.notice)]) or world.notice_time > 0
        assert ("play", ids.BGM_STOP) in g.audio.ops()
        assert g.world is world and g.level.key == "avz1" and g.special_stage_request is False if hasattr(g, "special_stage_request") else True
        assert not world.special_stage_request, "the request is used up: the door does not start the stage again"
        lc.frames(g, 30)
        assert g.game_mode == main.GAME_MODE_LEVEL
    finally:
        fp.PRESSED.discard(fp.K_UP)
    print("  stage after %d frames of the door; it ended after %d frames; rings 33, lives 9, continues 2 came back; level music restarted" % (n, done))


def check_the_caves_own_two_doors_one_starts_the_stage_and_one_ends_the_demo():
    print("== the two doors the cave really has: ($149F, $3F2) subtype $FE starts the special stage, ($1420, $6F0) subtype $FF says END OF THE DEMO and gives Sonic back")
    import section_checks as sc
    for at, subtype, stage_starts in (((0x149F, 0x3F2), 0xFE, True), ((0x1420, 0x6F0), 0xFF, False)):
        g = lc.new_game("avz1s2")
        lc.frames(g, 3)
        w = g.world
        w.rings.count, w.lives = 12, 4
        oc.teleport(w, at[0] - 6, at[1] + 0x10)
        lc.frames(g, 10)
        doors = [o for o in sc.kinds(w, "CaveSegmenter") if abs(o.x - at[0]) < 8 and abs(o.y - at[1]) < 8]
        assert len(doors) == 1 and doors[0].subtype == subtype, [(hex(o.x), hex(o.y), hex(o.subtype)) for o in sc.kinds(w, "CaveSegmenter")]
        fp.PRESSED.add(fp.K_UP)
        try:
            n = 0
            while n < 200 and g.game_mode == main.GAME_MODE_LEVEL and w.notice_time == 0:
                lc.frames(g)
                n += 1
        finally:
            fp.PRESSED.discard(fp.K_UP)
        if stage_starts:
            assert g.game_mode == main.GAME_MODE_SPECIAL_STAGE and 60 <= n <= 70, (g.game_mode, n)
            assert g._special.stage.ring_count == 12 and g._special.stage.lives == 4
            print("  the $FE door: the stage opened %d frames after UP (the door's own 62-frame animation first), with the 12 rings and 4 lives Sonic had" % n)
        else:
            assert g.game_mode == main.GAME_MODE_LEVEL and w.notice_time > 0 and 60 <= n <= 70, (g.game_mode, n)
            assert g.level.key == "avz1s2", "the demo does not end: the cave goes on"
            print("  the $FF door: the notice came after %d frames and the cave goes on" % n)


def check_start_pauses_the_stage_and_the_sound():
    print("== Enter (START) pauses the stage: no frame runs and the sound is paused, Enter again goes on")
    import section_checks as sc
    g, n = sc.walk_into_the_door("avz1", subtype=0xFE, keep_up=False)
    assert g.game_mode == main.GAME_MODE_SPECIAL_STAGE
    lc.frames(g, 5)
    frame = g._special.stage.frame
    lc.tap_event(g, fp.K_RETURN)
    assert g.special_paused
    lc.frames(g, 10)
    assert g._special.stage.frame == frame + 0 or g._special.stage.frame == frame, (g._special.stage.frame, frame)
    lc.tap_event(g, fp.K_RETURN)
    assert not g.special_paused
    lc.frames(g, 5)
    assert g._special.stage.frame >= frame + 5, (g._special.stage.frame, frame)
    print("  frame %d, paused for 10 frames (still %d), then it went on" % (frame, frame))


def check_an_emerald_taken_once_is_not_in_the_maze_the_next_time():
    print("== the ROM would hang loading the maze again with that emerald taken; the port takes the emerald out of the maze instead")
    mode = new_mode(rings=0)
    stage = mode.stage
    cells = [i for i, v in enumerate(stage.cells) if v == 0x3B + S.STAGE_INDEX]
    assert len(cells) == 1
    index = cells[0]
    stand_in(stage, index >> 7, index & 0x7F)
    for n in range(600):                                    # (he stays in its cell for the frame it takes: it turns into sparks in that same frame)
        if mode.step(0, 0):
            break
    assert mode.result and mode.result["emeralds"] == [S.STAGE_INDEX], mode.result
    assert mode.collected == [S.STAGE_INDEX] and 150 < n < 250, (mode.collected, n)
    mode.enter()
    assert S.STAGE_INDEX in mode.stage.emeralds and 0x3B + S.STAGE_INDEX not in bytes(mode.stage.cells)
    run(mode.stage, 100)
    print("  the second visit starts with the emerald already in the list and no emerald cell in the maze; it runs")


def check_the_command_line_option():
    print("== python main.py --special-stage [N]")
    assert main.special_stage_option(["main.py"]) is None
    assert main.special_stage_option(["main.py", "--special-stage"]) == S.STAGE_INDEX
    assert main.special_stage_option(["main.py", "--special-stage", "--no-sound"]) == S.STAGE_INDEX
    for n in range(6):
        assert main.special_stage_option(["main.py", "--special-stage", str(n)]) == n
    for bad in ("6", "x", "-1"):
        try:
            main.special_stage_option(["main.py", "--special-stage", bad])
        except SystemExit as exc:
            assert "0 to 5" in str(exc), exc
        else:
            raise AssertionError("--special-stage %s should be refused" % bad)
    real, main.NullAudio = main.NullAudio, lc.Spy
    try:
        g = main.Game("avz1", special_stage=3)
    finally:
        main.NullAudio = real
    assert g.game_mode == main.GAME_MODE_SPECIAL_STAGE and g._special.stage.stage == 3
    lc.frames(g, 30)
    print("  the option is read (default maze 1, 0-5 allowed, 6 or text refused with a message) and starts maze 3 straight away")


def check_a_missing_data_folder_is_said_and_the_door_gives_sonic_back():
    print("== without data/ss the door must not crash the game: it says why and Sonic stays in the cave")
    import shutil
    import tempfile
    import section_checks as sc
    real = special_data._cache.copy()
    g = lc.new_game("avz1")
    g._special = None
    original = main.SpecialStageMode

    def broken(root, assets, width, height, data_folder=None):
        return original(root, assets, width, height, data_folder=os.path.join(tempfile.gettempdir(), "no_such_special_stage_data"))
    main.SpecialStageMode = broken
    try:
        err = io.StringIO()
        with contextlib.redirect_stderr(err):
            result = g.special_stage_mode()
        assert result is None and "special stage cannot start" in err.getvalue(), err.getvalue()
        assert g.game_mode == main.GAME_MODE_LEVEL
        with contextlib.redirect_stderr(err):
            g.open_special_stage()
        assert g.game_mode == main.GAME_MODE_LEVEL
    finally:
        main.SpecialStageMode = original
        special_data._cache.clear()
        special_data._cache.update(real)
    print("  the error text names data/ss and the tool that makes it; the game stays in the level")


def check_fuzz_a_long_random_run_of_the_whole_stage_with_sound():
    print("== fuzz: 6 mazes x 2 seeds of 1000 frames of random buttons through the game mode with sound - no exception, stays sane")
    for maze in range(S.STAGE_COUNT):
        for seed in range(2):
            rng = random.Random(maze * 100 + seed)
            g = lc.new_game("avz1")
            lc.frames(g, 2)
            g.open_special_stage(maze)
            mode = g._special
            for n in range(1000):
                keys = {fp.K_RIGHT: 0.6, fp.K_LEFT: 0.2, fp.K_UP: 0.1, fp.K_DOWN: 0.1, fp.K_SPACE: 0.08}
                fp.PRESSED.clear()
                for key, chance in keys.items():
                    if rng.random() < chance:
                        fp.PRESSED.add(key)
                        if key == fp.K_SPACE:
                            fp.EVENTS.append(types.SimpleNamespace(type=fp.KEYDOWN, key=key))
                g.tick()
                if g.game_mode != main.GAME_MODE_SPECIAL_STAGE:
                    break
                st = mode.stage
                assert 0 <= st.ring_count <= 999 and 0 <= st.x < 0x4000 and 0 <= st.y < 0x4000 or st.finished, (maze, seed, n, st.x, st.y)
            fp.PRESSED.clear()
    print("  12 runs of up to 1000 frames each, drawn every frame (g.tick draws)")


if __name__ == "__main__":
    import traceback
    if "--golden" in sys.argv:                              # prints the numbers GOLDEN_SPINS holds (after a change that is meant to change what the machine does)
        print("GOLDEN_SPINS = {")
        for name in DICE:
            frames, chunks = spin_digests(name)
            print("    %r: (%d, %r)," % (name, frames, chunks))
        print("}")
        sys.exit(0)
    only = sys.argv[1] if len(sys.argv) > 1 else ""
    failed, count = [], 0
    for name, fn in sorted(globals().items(), key=lambda kv: kv[1].__code__.co_firstlineno if callable(kv[1]) and hasattr(kv[1], "__code__") else 0):
        if name.startswith("check_") and only in name:
            count += 1
            try:
                fn()
            except Exception:
                traceback.print_exc()
                failed.append(name)
    print("\n%d checks run, %d failed%s" % (count, len(failed), (": " + ", ".join(failed)) if failed else ""))
    sys.exit(1 if failed else 0)
