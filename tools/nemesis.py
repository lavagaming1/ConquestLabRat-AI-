"""Nemesis art decompressor (the compression Sonic 1/2/3&K use for tile art).

Ported from the NemDec routine in the Sonic 2 disassembly:
  header word : bit 15 = XOR mode, bits 0-14 = number of 8x8 tiles
  code table  : bytes >= $80 start a new pixel value (low nibble),
                other bytes define one code:  0RRR LLLL  then a code byte
                (RRR = run length - 1, LLLL = code length in bits)
                $FF ends the table
  data        : bit stream; the six bits 111111 mean "inline": the next 7 bits
                are RRRPPPP (run - 1, pixel). Every 8 pixels make one 32-bit row.
Returns the raw 4bpp tile data (32 bytes per tile).
"""


class _Bits:
    def __init__(self, data, pos):
        self.data = data
        self.bitpos = pos * 8

    def peek(self, n):
        v = 0
        for i in range(n):
            p = self.bitpos + i
            byte = self.data[p >> 3] if (p >> 3) < len(self.data) else 0
            v = (v << 1) | ((byte >> (7 - (p & 7))) & 1)
        return v

    def read(self, n):
        v = self.peek(n)
        self.bitpos += n
        return v


def decompress(data):
    header = (data[0] << 8) | data[1]
    xor_mode = bool(header & 0x8000)
    tiles = header & 0x7FFF
    pos = 2

    table = {}  # (code length, code value) -> (pixel, run length)
    b = data[pos]
    pos += 1
    while b != 0xFF:
        pixel = b & 0x0F
        while True:
            b = data[pos]
            pos += 1
            if b >= 0x80:
                break
            run = ((b >> 4) & 7) + 1
            length = b & 0x0F
            code = data[pos]
            pos += 1
            table[(length, code)] = (pixel, run)

    bits = _Bits(data, pos)
    out = bytearray()
    total_rows = tiles * 8
    rows = 0
    row = 0
    pix = 0
    prev = 0
    while rows < total_rows:
        if bits.peek(6) == 0b111111:
            bits.read(6)
            v = bits.read(7)
            pixel, run = v & 0x0F, ((v >> 4) & 7) + 1
        else:
            code = 0
            length = 0
            while True:
                code = (code << 1) | bits.read(1)
                length += 1
                if (length, code) in table:
                    pixel, run = table[(length, code)]
                    break
                if length > 8:
                    raise ValueError("bad Nemesis code at bit %d" % bits.bitpos)
        for _ in range(run):
            row = (row << 4) | pixel
            pix += 1
            if pix == 8:
                if xor_mode:
                    prev ^= row
                    out += prev.to_bytes(4, "big")
                else:
                    out += row.to_bytes(4, "big")
                rows += 1
                row = 0
                pix = 0
                if rows == total_rows:
                    break
    return bytes(out), tiles, bits.bitpos
