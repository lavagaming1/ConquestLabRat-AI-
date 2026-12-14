"""Kosinski and Kosinski-Moduled (KosM) decompression - and compression (the level editor needs that to save Tiles.bin).

Your level art (Tiles.bin) is KosinskiM, the format used by Sonic 3 & Knuckles.
This file is a Python version of the KosDec routine in s2.asm, plus the module loop.  The compressor at the bottom writes the
same format back (see compress() for how it works); the game itself never calls it.

Kosinski is an LZSS variant.  The stream is a series of 16-bit "description fields"
(little endian) whose bits are read from the lowest bit up:

    bit = 1                      copy one literal byte
    bit = 0, next bit = 0        "inline match":  2 more bits = count-2,  1 byte = offset
    bit = 0, next bit = 1        "full match":    2 bytes = offset + count (see below)

"""


class KosError(Exception):
    pass


def decompress(data, pos=0):
    """Decode one Kosinski stream that starts at data[pos].

    Returns (decoded_bytes, position_after_the_stream)."""
    out = bytearray()
    n = len(data)

    # --- the description field ------------------------------------------------------
    # `bits_left` counts how many of the 16 bits are still unused.
    #
    # IMPORTANT: the real decoder (KosDec in s2.asm) loads the *next* description word
    # straight after it has used the 16th bit - before it reads the data bytes that belong
    # to that bit.  So the new word sits in the file in front of those bytes.  Loading the
    # word "when it is needed" (one bit later) reads the file in the wrong order.
    desc = 0
    bits_left = 0

    def load_word():
        nonlocal desc, bits_left, pos
        if pos + 1 >= n:
            desc, bits_left = 0, 0          # end of data: nothing more to load
            return
        desc = data[pos] | (data[pos + 1] << 8)      # little endian word
        pos += 2
        bits_left = 16

    load_word()

    def next_bit():
        nonlocal desc, bits_left
        bit = desc & 1
        desc >>= 1
        bits_left -= 1
        if bits_left == 0:
            load_word()
        return bit

    while True:
        if next_bit():                                      # 1 -> literal byte
            out.append(data[pos])
            pos += 1
            continue

        if next_bit():                                      # 0,1 -> full match
            low = data[pos]
            high = data[pos + 1]
            pos += 2
            # 13-bit negative offset: top 5 bits come from the high byte
            offset = -0x2000 + (((high & 0xF8) << 5) | low)
            count = high & 7
            if count:
                count += 2
            else:
                count = data[pos]
                pos += 1
                if count == 0:                              # end of stream marker
                    return bytes(out), pos
                if count == 1:                              # "do nothing" marker
                    continue
                count += 1
        else:                                               # 0,0 -> inline match
            b1 = next_bit()
            b0 = next_bit()
            count = (b1 << 1 | b0) + 2
            offset = -0x100 + data[pos]
            pos += 1

        # copy byte by byte: the source may overlap the bytes being written (that is how
        # the format repeats a pattern)
        start = len(out) + offset
        if start < 0:
            raise KosError("match points before the start of the output")
        for i in range(count):
            out.append(out[start + i])


def decompress_moduled(data, align_from_start=False):
    """Decode a KosinskiM file (Sonic 3&K style).

    Layout of the file:
        word   total size of the decoded data in bytes (big endian)
        module Kosinski stream that decodes to $1000 bytes (the last one may be shorter)
        ...    each module starts on a 16-byte boundary

    `align_from_start` decides what the 16-byte padding is measured from.  Your files
    decode correctly with False: the padding is counted from the first module, not from the
    2-byte size word (checked: Tiles.bin and Act 2 Tiles.bin decode to exactly the size in
    their header, 721 and 622 tiles).
    """
    total = (data[0] << 8) | data[1]
    if total == 0xA000:             # S3&K quirk: $A000 really means $8000
        total = 0x8000
    pos = 2
    out = bytearray()
    while len(out) < total:
        chunk, pos = decompress(data, pos)
        out += chunk
        rel = pos if align_from_start else pos - 2
        pad = (-rel) % 16
        pos += pad
    if len(out) != total:
        raise KosError("expected %d bytes, got %d" % (total, len(out)))
    return bytes(out)


# ------------------------------------------------------------------------------------------
# compression
# ------------------------------------------------------------------------------------------
MODULE_SIZE = 0x1000                      # a KosinskiM module decodes to this many bytes (the last one may be shorter)
END_MARKER = bytes((0x00, 0xF0, 0x00))    # the data bytes behind the "0,1" bits of the end marker: a full match whose count byte is 0

# The price of every kind of token, in bits (description bits + data bits).  The compressor looks for the cheapest way to write
# the data with these prices ("optimal parsing"), so the files come out about as small as the original tool made them.
_COST_LITERAL = 1 + 8                     # bit 1, the byte
_COST_INLINE = 2 + 2 + 8                  # bits 0,0 + two count bits, the offset byte           (2-5 bytes, up to 256 back)
_COST_FULL = 2 + 16                       # bits 0,1, two bytes: offset + 3 bit count           (3-9 bytes, up to 8192 back)
_COST_FULL_LONG = 2 + 16 + 8              # the same + a count byte                             (3-256 bytes)
_MAX_BACK = 0x2000
_MAX_LENGTH = 0x100


class _BitWriter:
    """Writes the interleaved stream: 16-bit description words (little endian, lowest bit first) with the data bytes of
    the tokens in between.  Mirrors the decoder above: the NEXT description word is already in the stream when the 16th bit
    of the current one has been used, i.e. in front of the data bytes of the token that used that bit."""

    def __init__(self):
        self.out = bytearray(2)           # room for the first description word
        self.word_at = 0
        self.word = 0
        self.used = 0

    def bit(self, value):
        self.word |= (value & 1) << self.used
        self.used += 1
        if self.used == 16:
            self.out[self.word_at] = self.word & 0xFF
            self.out[self.word_at + 1] = self.word >> 8
            self.word_at = len(self.out)
            self.out += b"\0\0"
            self.word = 0
            self.used = 0

    def finish(self):
        self.out[self.word_at] = self.word & 0xFF
        self.out[self.word_at + 1] = self.word >> 8
        return bytes(self.out)


def compress(data, effort=64):
    """Kosinski-compress `data` (bytes) into ONE stream that ends with the end marker.  Returns bytes.

    How it works (the format is described at the top of this file):
      1. For every position, look for earlier places in the data that start with the same bytes (the `effort` most recent
         ones; a bigger number is slower and sometimes a little smaller).
      2. Work out the cheapest sequence of tokens that writes the whole data (a shortest path through the positions, with the
         prices above).  Tokens: one literal byte, a short copy (2-5 bytes from up to 256 back), a copy (3-9 bytes from up to
         8192 back) or a long copy (up to 256 bytes).
      3. Write the tokens, then the end marker.
    Copies may overlap what they are writing (distance 1, length 200 = one byte repeated 200 times) - the decoder copies byte
    by byte, exactly for that."""
    data = bytes(data)
    n = len(data)
    inf = 1 << 60
    cost = [inf] * (n + 1)
    came = [None] * (n + 1)               # how position i was reached: (from position, kind, distance)
    cost[0] = 0
    seen = {}                             # first two bytes -> the positions where they occur (oldest first)
    for i in range(n):
        base = cost[i]
        if base + _COST_LITERAL < cost[i + 1]:
            cost[i + 1] = base + _COST_LITERAL
            came[i + 1] = (i, 0, 0)
        left = n - i
        if left >= 2:
            key = data[i:i + 2]
            places = seen.get(key)
            if places is None:
                seen[key] = [i]
            else:
                limit = min(_MAX_LENGTH, left)
                best_len = best_dist = 0          # the longest copy, from anywhere in reach
                near_len = near_dist = 0          # the longest copy from within 256 bytes (the cheap short form)
                for j in reversed(places[-effort:]):
                    dist = i - j
                    if dist > _MAX_BACK:
                        break
                    length = 2
                    while length < limit and data[j + length] == data[i + length]:
                        length += 1
                    if length > best_len:
                        best_len, best_dist = length, dist
                    if dist <= 0x100 and length > near_len:
                        near_len, near_dist = length, dist
                    if best_len == limit and (near_len == limit or near_len >= 5):
                        break                     # nothing better can turn up
                places.append(i)
                if near_len >= 2:
                    for length in range(2, min(5, near_len) + 1):
                        c = base + _COST_INLINE
                        if c < cost[i + length]:
                            cost[i + length] = c
                            came[i + length] = (i, 1, near_dist)
                if best_len >= 3:
                    for length in range(3, min(9, best_len) + 1):
                        c = base + _COST_FULL
                        if c < cost[i + length]:
                            cost[i + length] = c
                            came[i + length] = (i, 2, best_dist)
                    for length in range(10, best_len + 1):
                        c = base + _COST_FULL_LONG
                        if c < cost[i + length]:
                            cost[i + length] = c
                            came[i + length] = (i, 3, best_dist)
    # walk back from the end to get the tokens in order
    tokens = []
    at = n
    while at > 0:
        start, kind, dist = came[at]
        tokens.append((start, at - start, kind, dist))
        at = start
    tokens.reverse()

    w = _BitWriter()
    out = w.out
    for start, length, kind, dist in tokens:
        if kind == 0:                                       # literal
            w.bit(1)
            out.append(data[start])
        elif kind == 1:                                     # short copy: 0,0 + (length-2) in two bits, then the offset byte
            w.bit(0)
            w.bit(0)
            w.bit((length - 2) >> 1)
            w.bit(length - 2)
            out.append(0x100 - dist)
        else:                                               # copy: 0,1 + low byte + (high 5 bits of the offset, 3 bit count)
            field = _MAX_BACK - dist
            w.bit(0)
            w.bit(1)
            out.append(field & 0xFF)
            if kind == 2:
                out.append(((field >> 8) << 3) | (length - 2))
            else:
                out.append((field >> 8) << 3)
                out.append(length - 1)
    w.bit(0)
    w.bit(1)
    out += END_MARKER
    return w.finish()


def compress_moduled(data, effort=64):
    """The inverse of decompress_moduled: a KosinskiM file (size word, then one stream per $1000 bytes, each starting on a
    16-byte boundary counted from the first module).  There is no padding after the last module (your files have none)."""
    data = bytes(data)
    if len(data) > 0xFFFF:
        raise KosError("a KosinskiM file can hold at most 65535 bytes (2047 tiles)")
    if len(data) == 0xA000:
        raise KosError("exactly 1280 tiles cannot be stored: the format reads that size as 1024 tiles - add or remove one tile")
    out = bytearray(len(data).to_bytes(2, "big"))
    for start in range(0, max(len(data), 1), MODULE_SIZE):
        if start:
            out += bytes((-(len(out) - 2)) % 16)
        out += compress(data[start:start + MODULE_SIZE], effort)
    return bytes(out)
