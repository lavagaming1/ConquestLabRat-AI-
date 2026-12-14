"""A second, independent Kosinski decoder for the checks: a line-by-line model of the KosDec routine of s2.asm (68000), with
d5 = the description word, d4 = the dbf counter and the registers as 16 / 32 bit masks - NOT derived from engine/kosinski.py.

kos_dec(data, pos) -> (decoded bytes, position after the end marker)        one Kosinski stream
kosm_dec(data)     -> bytes                                                  a KosinskiM file: a size word, then one stream per module,
                                                                             each module on a 16-byte boundary counted from the first one
The checks use them to prove that what engine/kosinski.py compresses is what the real decoder in the game's ROM would read."""


def kos_dec(data, pos=0):
    a0 = pos
    out = bytearray()

    def byte():
        nonlocal a0
        b = data[a0]
        a0 += 1
        return b

    def load_word():                          # move.b (a0)+,1(sp) ; move.b (a0)+,(sp) ; move.w (sp),d5   = a little endian word
        lo = byte()
        hi = byte()
        return (hi << 8) | lo

    d5 = load_word()
    d4 = 15

    def lsr_bit():
        nonlocal d5, d4
        carry = d5 & 1
        d5 >>= 1
        d4 -= 1                               # dbf d4,+ : count down, and when it runs out load the next word
        if d4 == -1:
            d5 = load_word()
            d4 = 15
        return carry

    while True:
        if lsr_bit():                         # carry set -> a literal byte
            out.append(byte())
            continue
        if lsr_bit():                         # bcs FullMatch
            d0 = byte()
            d1 = byte()
            d2 = (0xFF00 | d1)                # moveq #-1,d2 ; move.b d1,d2
            d2 = (d2 << 5) & 0xFFFF           # lsl.w #5,d2
            d2 = (d2 & 0xFF00) | d0           # move.b d0,d2
            d1 &= 7
            if d1:
                d3 = d1 + 1
            else:
                d1 = byte()
                if d1 == 0:
                    return bytes(out), a0     # the end marker
                if d1 == 1:
                    continue                  # (a "long" form the compressor never writes)
                d3 = d1
        else:
            b1 = lsr_bit()
            b0 = lsr_bit()
            d3 = ((b1 << 1) | b0) + 1
            d2 = 0xFF00 | byte()
        offset = d2 - 0x10000 if d2 >= 0x8000 else d2          # a word-sized displacement, sign extended
        for _ in range(d3 + 1):                                 # dbf d3 loop: d3 + 1 bytes
            out.append(out[len(out) + offset])


def kosm_dec(data):
    total = (data[0] << 8) | data[1]
    if total == 0xA000:
        total = 0x8000                        # (the S3&K quirk)
    pos = 2
    out = bytearray()
    while len(out) < total:
        piece, pos = kos_dec(data, pos)
        out += piece
        pos += (-(pos - 2)) % 16
    assert len(out) == total, (len(out), total)
    return bytes(out)
