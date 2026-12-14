"""68000-style helpers so the port does the same math as the asm.

The Genesis game stores positions as 16.16 fixed point (a long: pixels in the high
word, sub-pixels in the low word) and velocities as 8.8 fixed point (a word).
Python integers never overflow, so these helpers wrap values the way the CPU does.
"""
import os
import struct

HERE = os.path.dirname(os.path.abspath(__file__))


def s8(v):
    v &= 0xFF
    return v - 0x100 if v & 0x80 else v


def s16(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def u16(v):
    return v & 0xFFFF


def s32(v):
    v &= 0xFFFFFFFF
    return v - (1 << 32) if v & 0x80000000 else v


# misc/SineWaveOptimized.bin : 256 angles x (sine, cosine), signed words, +-$100
_sine = open(os.path.join(HERE, "data", "SineWaveOptimized.bin"), "rb").read()
SINE = struct.unpack(">512h", _sine)

# misc/OscliatingSwings.bn : 256 signed words, the pendulum angle curve
_osc = open(os.path.join(HERE, "data", "OscliatingSwings.bn"), "rb").read()
OSC = struct.unpack(">256h", _osc)


def calc_sine(angle):
    """CalcSine: angle byte -> (sin, cos) as 8.8 numbers."""
    a = angle & 0xFF
    return SINE[a * 2], SINE[a * 2 + 1]


def osc_word(d0, d4):
    """CalcUsefulOsilating: offset = (d0*2 + d4) & $1FF bytes into the table, read a word."""
    return OSC[(((d0 * 2) + d4) & 0x1FF) >> 1]


def circular(d2, d3, sin, cos, shift):
    """MoveSprite_CircularSimple_Flexable: base position (16.16) + (sin,cos) scaled.

    swap d0 / clr.w d0 makes sin a 16.16 number (sin * 65536); asr.l d5 shrinks it.
    """
    x = s32(((sin << 16) >> shift) + d2)
    y = s32(((cos << 16) >> shift) + d3)
    return x, y
