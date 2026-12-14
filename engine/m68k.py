"""Small helpers so the Python code can do the same maths as the 68000 asm.

The Mega Drive stores things in fixed sizes (a byte, a word, a long word) and numbers wrap
around when they overflow.  Python integers never overflow, so the places where the asm
*relies* on wrapping (angles are one byte, velocities one signed word ...) use the helpers
below.  Everywhere else the port just uses normal Python numbers - that is the "no Genesis
limits" part: nothing here limits how many objects, frames or sprites exist.

Naming: s8/s16/s32 = "treat as signed", u8/u16 = "wrap to unsigned".
"""
import os
import struct

HERE = os.path.dirname(os.path.abspath(__file__))
MISC = os.path.join(HERE, "..", "data", "misc")


def u8(v):
    return v & 0xFF


def u16(v):
    return v & 0xFFFF


def s8(v):
    v &= 0xFF
    return v - 0x100 if v & 0x80 else v


def s16(v):
    v &= 0xFFFF
    return v - 0x10000 if v & 0x8000 else v


def s32(v):
    v &= 0xFFFFFFFF
    return v - (1 << 32) if v & 0x80000000 else v


# misc/SineWaveOptimized.bin : 256 angles x (sine, cosine) as signed words, +-$100.
_SINE = struct.unpack(">512h", open(os.path.join(MISC, "SineWaveOptimized.bin"), "rb").read())
# misc/angles.bin : the arctangent table CalcAngle uses (257 entries + padding byte)
_ANGLE = open(os.path.join(MISC, "angles.bin"), "rb").read()


def calc_sine(angle):
    """CalcSine / GetSineCosine: angle byte (256 = a full turn) -> (sin, cos), each +-$100."""
    a = angle & 0xFF
    return _SINE[a * 2], _SINE[a * 2 + 1]


def calc_angle(x, y):
    """CalcAngle (s2.asm ~4254): the angle byte of the direction (x, y); (0,0) gives $40."""
    x, y = s16(x), s16(y)
    if x == 0 and y == 0:
        return 0x40
    ax, ay = abs(x) & 0xFFFF, abs(y) & 0xFFFF
    if ay < ax:
        d0 = _ANGLE[(ay << 8) // ax]
    else:
        d0 = (0x40 - _ANGLE[(ax << 8) // ay]) & 0xFF
    if x < 0:
        d0 = (-d0 + 0x80) & 0xFFFF
    if y < 0:
        d0 = (-d0 + 0x100) & 0xFFFF
    return d0 & 0xFF


def hi_byte(word):
    """The high byte of a signed word, signed.  `move.b x_vel(a0),d0` reads exactly this."""
    return s8(word >> 8)


def muls(a, b):
    """muls.w - signed 16 x signed 16 -> 32 (Python ints are already big enough)."""
    return s16(a) * s16(b)


def random_number(seed):
    """RandomNumber (s2.asm 4208): returns (d0, new seed).  The seed is multiplied by 41, and the new seed and the result are made of
    the halves of that product; a seed of 0 is replaced by $2A6D365A.  The high word of the result is the high word of the OLD seed."""
    d1 = seed & 0xFFFFFFFF or 0x2A6D365A
    d0 = d1
    d1 = (d1 << 2) & 0xFFFFFFFF                    # asl.l #2
    d1 = (d1 + d0) & 0xFFFFFFFF
    d1 = (d1 << 3) & 0xFFFFFFFF                    # asl.l #3
    d1 = (d1 + d0) & 0xFFFFFFFF                    # = seed * 41
    low, high = d1 & 0xFFFF, d1 >> 16
    total = (low + high) & 0xFFFF
    return (d0 & 0xFFFF0000) | total, (total << 16) | low
