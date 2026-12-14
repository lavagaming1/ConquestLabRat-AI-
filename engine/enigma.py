"""Enigma decompression - the asm's EniDec (the special stage's layouts are stored this way: art/Stage_1.eni ... Stage_6.eni).

    words = decompress(data, start_tile=0)       a list of 16-bit numbers
    raw   = decompress_bytes(data)               the same words as big-endian bytes (what the special stage uses: 64 x 64 cell bytes)

How the format works (s2.asm EniDec; this is written from that routine, not copied from a table):

    byte 0      N     how many bits an "inline" value has (see below)
    byte 1      flags bit 4 = priority ($8000), 3 = palette high ($4000), 2 = palette low ($2000), 1 = flip y ($1000), 0 = flip x ($0800):
                an inline value has one extra bit for every flag that is set here, read BEFORE its N low bits
    word 2      the first value of the "incrementing" run   (+ start_tile)
    word 4      the value of the "repeat this" run          (+ start_tile)
    then a bit stream, most significant bit first.  Every entry starts with 7 bits:

        window >= $40   a 7-bit entry:  kind = window >> 4 (4 - 7), count = window & $F
        window <  $40   a 6-bit entry (the 7th bit is given back): kind = window >> 4 (0 - 3), count = (window >> 1) & $F

        kind 0, 1   count+1 words that go up from the "incrementing" counter (which keeps going up)
        kind 2, 3   count+1 times the "repeat this" word
        kind 4      one inline value, count+1 times
        kind 5      one inline value, then count more that each go up by one
        kind 6      one inline value, then count more that each go down by one
        kind 7      count+1 inline values, each one read separately  -  but count = $F means "the end"

    inline value = start_tile + (the flag bits that are set, as $8000 ... $0800) + the next N bits of the stream
"""

END_COUNT = 0xF


class EnigmaError(Exception):
    pass


class _Bits:
    """The stream, most significant bit first.  Reading past the end gives zero bits (the asm reads whatever is there)."""

    def __init__(self, data, byte_pos):
        self.data = data
        self.pos = byte_pos * 8

    def read(self, n):
        value = 0
        for _ in range(n):
            at = self.pos >> 3
            byte = self.data[at] if at < len(self.data) else 0
            value = (value << 1) | ((byte >> (7 - (self.pos & 7))) & 1)
            self.pos += 1
        return value

    def give_back(self, n):
        self.pos -= n

    def at_end(self):
        return (self.pos >> 3) > len(self.data) + 2


def decompress(data, start_tile=0, limit=0x100000):
    """EniDec: the words of `data` (bytes).  `limit` stops a damaged file that never says "end"."""
    if len(data) < 8:
        raise EnigmaError("an Enigma file has at least 8 bytes (this one has %d)" % len(data))
    inline_bits, flags = data[0], data[1]
    incr = (((data[2] << 8) | data[3]) + start_tile) & 0xFFFF
    literal = (((data[4] << 8) | data[5]) + start_tile) & 0xFFFF
    bits = _Bits(data, 6)
    out = []

    def inline_value():
        value = start_tile & 0xFFFF
        for mask, add in ((0x10, 0x8000), (0x08, 0x4000), (0x04, 0x2000), (0x02, 0x1000), (0x01, 0x0800)):
            if flags & mask and bits.read(1):
                value += add
        value += bits.read(inline_bits)
        return value & 0xFFFF

    while True:
        window = bits.read(7)
        if window >= 0x40:
            count = window & 0xF
        else:
            bits.give_back(1)                       # a 6-bit entry
            count = (window >> 1) & 0xF
        kind = window >> 4
        if kind < 2:
            for _ in range(count + 1):
                out.append(incr)
                incr = (incr + 1) & 0xFFFF
        elif kind < 4:
            out.extend([literal] * (count + 1))
        elif kind == 4:
            out.extend([inline_value()] * (count + 1))
        elif kind == 5:
            value = inline_value()
            for _ in range(count + 1):
                out.append(value)
                value = (value + 1) & 0xFFFF
        elif kind == 6:
            value = inline_value()
            for _ in range(count + 1):
                out.append(value)
                value = (value - 1) & 0xFFFF
        else:
            if count == END_COUNT:
                return out
            for _ in range(count + 1):
                out.append(inline_value())
        if len(out) > limit or bits.at_end():
            raise EnigmaError("the Enigma data does not end (%d words so far)" % len(out))


def decompress_bytes(data, start_tile=0):
    """The words as big-endian bytes."""
    out = bytearray()
    for word in decompress(data, start_tile):
        out.append(word >> 8)
        out.append(word & 0xFF)
    return bytes(out)
