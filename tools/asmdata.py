"""A very small reader for the DATA parts of 68k asm files: `dc.b` / `dc.w` / `dc.l` lines with labels and simple expressions.

The special stage's sprite mappings, item table and start places are written as data in your asm project (`mappings/misc/GeneralSonic1mappings.asm`,
`level/Slots/Misc Object Data/*.asm`, `S1SS_StartLoc` in s2.asm ...).  `tools/export_special_stage.py` uses this file to read them, so a change you
make in those asm files reaches the game the next time you run the exporter.

    data, labels = assemble(text)               bytes of every dc.b / dc.w / dc.l / ds.b / even in `text`, and {label: offset}
    value = evaluate("$F0+Label2-Label", labels)

What it understands: labels (a name at the start of a line, with or without ":"), `dc.b` `dc.w` `dc.l` with numbers (`$FF` hex, `%101` binary, decimal), labels
and + - * / << >> & | ^ ~ ( ), `ds.b/w/l N`, `even`, `align`-free.  Everything else on a line (`include`, `binclude`, `rept`, code ...) is ignored, comments (`;`) are
dropped.  A name it does not know in an expression is an error that says which one - it never guesses.
"""
import re

NUMBER = re.compile(r"\$[0-9A-Fa-f]+|%[01]+|\d+")
NAME = re.compile(r"[A-Za-z_.][A-Za-z_0-9.]*")
TOKEN = re.compile(r"\s*(\$[0-9A-Fa-f]+|%[01]+|\d+|[A-Za-z_.][A-Za-z_0-9.]*|<<|>>|[-+*/&|^~()])")


class AsmDataError(Exception):
    pass


def strip_comment(line):
    """The line without its `;` comment (a `;` inside quotes stays)."""
    quote = None
    for i, ch in enumerate(line):
        if quote:
            if ch == quote:
                quote = None
        elif ch in "\"'":
            quote = ch
        elif ch == ";":
            return line[:i]
    return line


def split_operands(text):
    """`a, b+(c,d), e`  ->  ["a", "b+(c,d)", "e"]  (commas inside parentheses or quotes do not split)."""
    out, depth, quote, current = [], 0, None, []
    for ch in text:
        if quote:
            current.append(ch)
            if ch == quote:
                quote = None
        elif ch in "\"'":
            quote = ch
            current.append(ch)
        elif ch == "(":
            depth += 1
            current.append(ch)
        elif ch == ")":
            depth -= 1
            current.append(ch)
        elif ch == "," and depth == 0:
            out.append("".join(current).strip())
            current = []
        else:
            current.append(ch)
    last = "".join(current).strip()
    if last or out:
        out.append(last)
    return out


def evaluate(expr, names=None):
    """The value of an asm expression.  `names` maps labels / constants to numbers.  Unknown names are an error."""
    names = names or {}
    expr = expr.strip()
    pos, parts = 0, []
    while pos < len(expr):
        m = TOKEN.match(expr, pos)
        if not m:
            raise AsmDataError("cannot read %r in the expression %r" % (expr[pos:pos + 12], expr))
        tok = m.group(1)
        pos = m.end()
        if tok[0] == "$":
            parts.append(str(int(tok[1:], 16)))
        elif tok[0] == "%":
            parts.append(str(int(tok[1:], 2)))
        elif tok[0].isdigit():
            parts.append(str(int(tok)))
        elif tok[0].isalpha() or tok[0] in "_.":
            if tok not in names:
                raise AsmDataError("the name %r in %r is not defined" % (tok, expr))
            parts.append(str(int(names[tok])))
        elif tok == "/":
            parts.append("//")
        else:
            parts.append(tok)
    if not parts:
        raise AsmDataError("an empty expression")
    try:
        return int(eval("".join(parts), {"__builtins__": {}}, {}))
    except Exception as exc:                          # (only digits and operators got through)
        raise AsmDataError("cannot calculate %r: %s" % (expr, exc))


def _lines(text):
    for raw in text.splitlines():
        line = strip_comment(raw).rstrip()
        if line.strip():
            yield line


def _label_and_rest(line):
    """A name at column 0 is a label (the ':' is optional); what follows is an instruction.  An indented line has no label unless it has a ':'."""
    m = re.match(r"([A-Za-z_.][A-Za-z_0-9.]*)\s*:?(.*)$", line) if line[0] not in " \t" else None
    if m:
        word = m.group(1).lower()
        if word in ("even", "dc", "ds", "include", "binclude", "rept", "endm", "endr", "align", "cnop") and not line.rstrip().endswith(":"):
            return None, line.strip()
        return m.group(1), m.group(2).strip()
    m = re.match(r"\s+([A-Za-z_.][A-Za-z_0-9.]*):(.*)$", line)
    if m:
        return m.group(1), m.group(2).strip()
    return None, line.strip()


def _size_of(op):
    return {"b": 1, "w": 2, "l": 4}[op]


def assemble(text, names=None, base=0):
    """(data, labels): the bytes the data lines of `text` make and the offset of every label (added to `base`).  Two passes, so a label may be
    used before it is defined (the offset tables of the mapping files do that)."""
    names = dict(names or {})
    items, labels, offset = [], {}, 0
    for line in _lines(text):
        label, rest = _label_and_rest(line)
        if label:
            labels[label] = base + offset
        if not rest:
            continue
        m = re.match(r"(dc|ds)\.([bwlBWL])\s*(.*)$", rest)
        if m:
            kind, size, args = m.group(1).lower(), _size_of(m.group(2).lower()), m.group(3)
            if kind == "dc":
                ops = split_operands(args)
                items.append(("dc", size, ops))
                offset += size * len(ops)
            else:
                count = evaluate(args, {**names, **labels})
                items.append(("ds", size, count))
                offset += size * count
        elif re.match(r"even\b", rest, re.I):
            if offset & 1:
                items.append(("pad", 1, 1))
                offset += 1
    scope = {**names, **labels}
    out = bytearray()
    for kind, size, arg in items:
        if kind == "dc":
            for op in arg:
                value = evaluate(op, scope)
                if not -(1 << (8 * size - 1)) <= value < (1 << (8 * size)):
                    raise AsmDataError("%s does not fit in %d byte%s" % (op, size, "" if size == 1 else "s"))
                out += (value & ((1 << (8 * size)) - 1)).to_bytes(size, "big")
        elif kind == "ds":
            out += bytes(size * arg)
        else:
            out += bytes(arg)
    return bytes(out), labels


# ---------------------------------------------------------------------------------------------------------------------------------------
# Sonic 1 sprite mappings: an offset table, then per frame one count byte and 5 bytes a piece (y, size, tile word, x)
# ---------------------------------------------------------------------------------------------------------------------------------------
def s1_mapping(data, table):
    """The frames of the Sonic 1 style mapping table at offset `table` of `data`: a list of frames, each a list of pieces (y, size, tile, x) with
    y and x signed.  The first offset of the table is its size, so it tells how many frames there are (a table that starts with 0 has one frame with no
    pieces: `Map_Offscreen: dc.w 0`)."""
    first = (data[table] << 8) | data[table + 1]
    count = first // 2 if first else 1
    frames = []
    for i in range(count):
        off = (data[table + 2 * i] << 8) | data[table + 2 * i + 1]
        at = table + off
        pieces = []
        if first:
            n = data[at]
            for k in range(n):
                y, size, hi, lo, x = data[at + 1 + 5 * k: at + 6 + 5 * k]
                pieces.append((y - 256 if y > 127 else y, size, (hi << 8) | lo, x - 256 if x > 127 else x))
        frames.append(pieces)
    return frames


def s3k_mapping(data, table):
    """The frames of the Sonic 3 & Knuckles style mapping table at offset `table` of `data` (what the slot machine's cage, its spikes and the ring
    that flies into Sonic use): the table is a list of word offsets (relative to the table), a frame is a word with the number of pieces and then
    6 bytes a piece: y (signed byte), size, the tile word, x (signed WORD).  Same result as s1_mapping: a list of frames, each a list of pieces
    (y, size, tile, x)."""
    first = (data[table] << 8) | data[table + 1]
    count = first // 2
    frames = []
    for i in range(count):
        off = (data[table + 2 * i] << 8) | data[table + 2 * i + 1]
        at = table + off
        n = (data[at] << 8) | data[at + 1]
        pieces = []
        for k in range(n):
            y, size, th, tl, xh, xl = data[at + 2 + 6 * k: at + 8 + 6 * k]
            x = (xh << 8) | xl
            pieces.append((y - 256 if y > 127 else y, size, (th << 8) | tl, x - 0x10000 if x > 0x7FFF else x))
        frames.append(pieces)
    return frames
