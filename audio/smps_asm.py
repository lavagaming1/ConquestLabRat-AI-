"""A tiny assembler for the SMPS song files of the Mega Drive game (SoundDriver/music/*.asm and SoundDriver/sfx/*.asm).

Why it exists: the songs are not binary files, they are text written with the macros of `_smps2asm_inc.asm`
(smpsHeaderFM, smpsSetvoice, smpsLoop ...) plus plain `dc.b` lines of notes.  The original build turns that text into bytes
with the AS assembler.  The PC port wants the same bytes (the sequencer in audio/smps.py reads them the way the 68k driver
does), and no 68k assembler is needed for that: the files only use a small set of macros, and this module knows each of
them.  The bytes come out identical to the ROM's (tests/audio_checks.py compares against a known song).

The game itself uses this module: audio/asmsource.py reads your SoundDriver folder with it every time the game starts, so a
song you change in asm is what you hear (config.py: AUDIO_SOURCE).  tools/export_audio.py uses it to write the back-up
copies in assets/audio.

The driver variant of this hack is "Sonic 1" (SonicDriverVer = 1): pointers are relative to the start of the song,
jumps are relative to themselves, all words are big-endian.  A few songs were written for the Sonic 3 driver
(`smpsHeaderStartSong 3`); the macros convert their tempo, PSG pitch and modulation to the Sonic 1 way, and so does this
module.

Use:  assemble(text) -> Assembled(data, labels, source_driver)
"""

import re

# ------------------------------------------------------------------------------------------------------------------
# The equates of _smps2asm_inc.asm
# ------------------------------------------------------------------------------------------------------------------
PSG_DELTA = 12

NOTE_BASE = {"C": 0, "Cs": 1, "Db": 1, "D": 2, "Ds": 3, "Eb": 3, "E": 4, "Fb": 4, "Es": 5, "F": 5, "Fs": 6, "Gb": 6,
             "G": 7, "Gs": 8, "Ab": 8, "A": 9, "As": 10, "Bb": 10, "B": 11, "Cb": 11, "Bs": 12}


def _equates():
    eq = {"nRst": 0x80}
    for octave in range(0, 8):
        for name, semis in NOTE_BASE.items():
            value = 0x81 + 12 * octave + semis
            if name == "Cb":                  # Cb1 is the B of octave 0 (nCb1=nB0): "Cb<n>" = B of octave n-1
                continue
            eq["n%s%d" % (name, octave)] = value
    # nCb1..nCb6 are named after the octave ABOVE the B they mean
    for octave in range(1, 8):
        eq["nCb%d" % octave] = 0x81 + 12 * (octave - 1) + 11
    # the table stops at nBb7
    for name in [k for k in eq if k.startswith("n") and eq[k] > 0xDF]:
        del eq[name]
    pitch = {"smpsPitch10lo": 0x88, "smpsPitch09lo": 0x94, "smpsPitch08lo": 0xA0, "smpsPitch07lo": 0xAC,
             "smpsPitch06lo": 0xB8, "smpsPitch05lo": 0xC4, "smpsPitch04lo": 0xD0, "smpsPitch03lo": 0xDC,
             "smpsPitch02lo": 0xE8, "smpsPitch01lo": 0xF4, "smpsPitch00": 0x00, "smpsPitch01hi": 0x0C,
             "smpsPitch02hi": 0x18, "smpsPitch03hi": 0x24, "smpsPitch04hi": 0x30, "smpsPitch05hi": 0x3C,
             "smpsPitch06hi": 0x48, "smpsPitch07hi": 0x54, "smpsPitch08hi": 0x60, "smpsPitch09hi": 0x6C,
             "smpsPitch10hi": 0x78}
    eq.update(pitch)
    for i in range(1, 14):
        eq["fTone_%02X" % i] = i
    eq.update(secTone_01=0x0E, secTone_02=0x0F, secTone_03=0x10)
    eq["nMaxPSG"] = eq["nA5"]                   # SonicDriverVer <= 2
    eq["nMaxPSG1"] = eq["nA5"] + PSG_DELTA
    eq["nMaxPSG2"] = eq["nA5"] + PSG_DELTA
    # DAC
    dac = ["DanceKick", "DanceSnare", "DanceClap", "DanceHiTom", "DanceMidTom", "DanceLowTom", "DanceFloorTom",
           "DanceOHat", "DanceCrash", "HiTimpani", "MidTimpani", "LowTimpani", "VLowTimpani"]
    for i, name in enumerate(dac):
        eq["d" + name] = 0x81 + i
    eq.update(dKick=0x81, dSnare=0x82, dClap=0x83, dHiTom=0x84, dMidTom=0x85, dLowTom=0x86, dFloorTom=0x87,
              dCrashCymbal=0x89)
    # channel ids of the sound effects, panning
    eq.update(cPSG1=0x80, cPSG2=0xA0, cPSG3=0xC0, cNoise=0xE0, cFM3=2, cFM4=4, cFM5=5, cFM6=6)
    eq.update(panNone=0x00, panRight=0x40, panLeft=0x80, panCentre=0xC0, panCenter=0xC0)
    eq["smpsNoAttack"] = 0xE7
    return eq


EQUATES = _equates()


def conv0to256(n):
    return ((n == 0) << 8) | n


def s2_tempo_to_s3(n):
    return (0x100 - ((n == 0) | n)) & 0xFF


def s2_tempo_to_s1(n):
    return (((768 - n) >> 1) // (256 - n)) & 0xFF


def s3_tempo_to_s1(n):
    return s2_tempo_to_s1(s2_tempo_to_s3(n))


class AsmError(Exception):
    pass


class Assembled:
    """data: the bytes; labels: {name: offset}; source_driver: the number after smpsHeaderStartSong."""

    def __init__(self, data, labels, source_driver):
        self.data = bytes(data)
        self.labels = labels
        self.source_driver = source_driver


# ------------------------------------------------------------------------------------------------------------------
_HEX = re.compile(r"\$([0-9A-Fa-f]+)")
_LABEL_LINE = re.compile(r"^([A-Za-z_][\w\.]*):?(?=\s|$)(.*)$")
_PLAIN_NUMBER = re.compile(r"^(?:\$[0-9A-Fa-f]+|\d+)$")


def _split_args(text):
    """Split "a, b, (c, d)" at the commas that are not inside parentheses."""
    out, depth, cur = [], 0, []
    for ch in text:
        if ch == "(":
            depth += 1
        elif ch == ")":
            depth -= 1
        if ch == "," and depth == 0:
            out.append("".join(cur).strip())
            cur = []
        else:
            cur.append(ch)
    last = "".join(cur).strip()
    if last or out:
        out.append(last)
    return out


class _Pass:
    """One assembly pass; `labels` is the table from the previous pass (empty in the first)."""

    def __init__(self, labels, filename, final=False):
        self.labels_in = labels
        self.final = final
        self.labels = {}
        self.out = bytearray()
        self.filename = filename
        self.source_driver = 1
        self.song_start = 0
        self.voice = dict(fb=0, alg=0, unused=0)
        self.cache = {}
        self.line_no = 0

    # --- values -------------------------------------------------------------------------------------------------
    def value(self, text):
        text = text.strip()
        if _PLAIN_NUMBER.match(text):
            return int(text[1:], 16) if text[0] == "$" else int(text)
        if text in EQUATES:
            return EQUATES[text]
        code = self.cache.get(text)
        if code is None:
            expr = _HEX.sub(lambda m: "0x" + m.group(1), text)
            expr = expr.replace("/", "//")
            code = compile(expr, "<smps>", "eval")
            self.cache[text] = code
        names = {}
        for name in code.co_names:
            if name in EQUATES:
                names[name] = EQUATES[name]
            elif name in self.labels_in:
                names[name] = self.labels_in[name]
            elif name == "songStart":
                names[name] = self.song_start
            else:
                names[name] = 0          # a label that the first pass has not seen yet
        return eval(code, {"__builtins__": {}}, names)

    def db(self, *values):
        for v in values:
            if not -128 <= v <= 255:
                raise AsmError("%s:%d: byte out of range: %r" % (self.filename, self.line_no, v))
            self.out.append(v & 0xFF)

    def dw(self, v):
        if not -32768 <= v <= 65535:
            # In the first pass the labels are not known yet (they count as 0), so a jump in a long song can look
            # too far; only the second pass has real values.
            if self.final:
                raise AsmError("%s:%d: word out of range: %r" % (self.filename, self.line_no, v))
        self.out += bytes([(v >> 8) & 0xFF, v & 0xFF])

    # --- the macros of _smps2asm_inc.asm (SonicDriverVer = 1) ------------------------------------------------------
    def tempo_mod(self, mod):
        sd = self.source_driver
        if sd == 1:
            if mod == 1:
                raise AsmError("Invalid main tempo of 1 in song from Sonic 1")
            self.db(mod)
        elif sd == 2:
            self.db(s2_tempo_to_s1(mod))
        else:
            self.db(s3_tempo_to_s1(mod))

    def psg_pitch(self, pitch):
        self.db(((pitch - PSG_DELTA) & 0xFF) if self.source_driver >= 3 else pitch)

    def macro(self, name, args):
        v = self.value
        out = self.out
        if name in ("smpsHeaderStartSong", "smpsHeaderStartSongConvert"):
            self.source_driver = v(args[0])
            self.song_start = len(out)
        elif name == "smpsHeaderVoiceNull":
            self.dw(0)
        elif name == "smpsHeaderVoice":
            self.dw(v(args[0]) - self.song_start)
        elif name == "smpsHeaderChan":
            self.db(v(args[0]), v(args[1]))
        elif name == "smpsHeaderTempo":
            self.db(v(args[0]))
            self.tempo_mod(v(args[1]))
        elif name == "smpsHeaderDAC":
            self.dw(v(args[0]) - self.song_start)
            if len(args) > 1 and args[1]:
                self.db(v(args[1]))
                self.db(v(args[2]) if len(args) > 2 and args[2] else 0)
            else:
                self.dw(0)
        elif name == "smpsHeaderFM":
            self.dw(v(args[0]) - self.song_start)
            self.db(v(args[1]), v(args[2]))
        elif name == "smpsHeaderPSG":
            self.dw(v(args[0]) - self.song_start)
            self.psg_pitch(v(args[1]))
            self.db(v(args[2]), v(args[3]), v(args[4]))
        elif name == "smpsHeaderTempoSFX":
            self.db(v(args[0]))
        elif name == "smpsHeaderChanSFX":
            self.db(v(args[0]))
        elif name == "smpsHeaderSFXChannel":
            chan = v(args[0])
            self.db(0x80, chan)
            self.dw(v(args[1]) - self.song_start)
            if chan & 0x80:
                self.psg_pitch(v(args[2]))
            else:
                self.db(v(args[2]))
            self.db(v(args[3]))
        # ---- coordination flags -------------------------------------------------------------------------------
        elif name == "smpsPan":
            self.db(0xE0, v(args[0]) + v(args[1]))
        elif name == "smpsAlterNote":
            self.db(0xE1, v(args[0]))
        elif name == "smpsNop":
            self.db(0xE2, v(args[0]))
        elif name == "smpsReturn":
            self.db(0xE3)
        elif name == "smpsFade":
            self.db(0xE4)
        elif name == "smpsChanTempoDiv":
            self.db(0xE5, v(args[0]))
        elif name == "smpsAlterVol":
            self.db(0xE6, v(args[0]))
        elif name == "smpsFMAlterVol":
            self.db(0xE6, v(args[0]))
        elif name == "smpsNoteFill":
            self.db(0xE8, v(args[0]))
        elif name == "smpsAlterPitch":
            self.db(0xE9, v(args[0]))
        elif name == "smpsSetTempoMod":
            self.db(0xEA)
            self.tempo_mod(v(args[0]))
        elif name == "smpsSetTempoDiv":
            self.db(0xEB, v(args[0]))
        elif name == "smpsPSGAlterVol":
            self.db(0xEC, v(args[0]))
        elif name == "smpsClearPush":
            self.db(0xED)
        elif name == "smpsStopSpecial":
            self.db(0xEE)
        elif name == "smpsSetvoice":
            self.db(0xEF, v(args[0]))
        elif name == "smpsModSet":
            wait, speed, change, step = (v(a) for a in args[:4])
            self.db(0xF0)
            if self.source_driver >= 3:
                self.db(wait - 1, speed, change, conv0to256(step) // conv0to256(speed) - 1)
            else:
                self.db(wait, speed, change, step)
        elif name == "smpsModOn":
            self.db(0xF1)
        elif name == "smpsStop":
            self.db(0xF2)
        elif name == "smpsPSGform":
            self.db(0xF3, v(args[0]))
        elif name == "smpsModOff":
            self.db(0xF4)
        elif name == "smpsPSGvoice":
            self.db(0xF5, v(args[0]))
        elif name == "smpsJump":
            self.db(0xF6)
            self.dw(v(args[0]) - len(out) - 1)
        elif name == "smpsLoop":
            self.db(0xF7, v(args[0]), v(args[1]))
            self.dw(v(args[2]) - len(out) - 1)
        elif name == "smpsCall":
            self.db(0xF8)
            self.dw(v(args[0]) - len(out) - 1)
        elif name == "smpsWeirdD1LRR":
            self.db(0xF9)
        # ---- FM voices ----------------------------------------------------------------------------------------
        elif name == "smpsVcFeedback":
            self.voice["fb"] = v(args[0])
        elif name == "smpsVcAlgorithm":
            self.voice["alg"] = v(args[0])
        elif name == "smpsVcUnusedBits":
            self.voice["unused"] = v(args[0])
        elif name in ("smpsVcDetune", "smpsVcCoarseFreq", "smpsVcRateScale", "smpsVcAttackRate", "smpsVcAmpMod",
                      "smpsVcDecayRate1", "smpsVcDecayRate2", "smpsVcDecayLevel", "smpsVcReleaseRate"):
            self.voice[name] = [v(a) for a in args[:4]]
        elif name == "smpsVcTotalLevel":
            self.voice_bytes([v(a) for a in args[:4]])
        else:
            raise AsmError("%s:%d: unknown macro %r" % (self.filename, self.line_no, name))

    def voice_bytes(self, tl):
        vc = self.voice
        alg = vc["alg"]
        self.db((vc["unused"] << 6) + (vc["fb"] << 3) + alg)
        dt, cf = vc["smpsVcDetune"], vc["smpsVcCoarseFreq"]
        rs, ar = vc["smpsVcRateScale"], vc["smpsVcAttackRate"]
        am, d1r = vc["smpsVcAmpMod"], vc["smpsVcDecayRate1"]
        d2r, dl, rr = vc["smpsVcDecayRate2"], vc["smpsVcDecayLevel"], vc["smpsVcReleaseRate"]
        masks = [0x80, 0x80 if alg >= 5 else 0, 0x80 if alg >= 4 else 0, 0x80 if alg == 7 else 0]   # operators 1..4
        for i in (3, 2, 1, 0):                 # DT/CF: operator 4, 3, 2, 1
            self.db((dt[i] << 4) + cf[i])
        for i in (3, 2, 1, 0):
            self.db((rs[i] << 6) + ar[i])
        for i in (3, 2, 1, 0):
            self.db((am[i] << 5) + d1r[i])
        for i in (3, 2, 1, 0):
            self.db(d2r[i])
        for i in (3, 2, 1, 0):
            self.db((dl[i] << 4) + rr[i])
        for i in (3, 2, 1, 0):
            self.db(tl[i] | masks[i])

    # --- lines ---------------------------------------------------------------------------------------------------
    def line(self, text):
        self.line_no += 1
        text = text.split(";", 1)[0].rstrip()
        if not text.strip():
            return
        body = text
        if text[0] not in " \t":
            m = _LABEL_LINE.match(text)
            if not m:
                raise AsmError("%s:%d: cannot read %r" % (self.filename, self.line_no, text))
            self.labels[m.group(1)] = len(self.out)
            body = m.group(2)
        body = body.strip()
        if not body:
            return
        parts = body.split(None, 1)
        op = parts[0]
        rest = parts[1] if len(parts) > 1 else ""
        low = op.lower()
        if low == "dc.b":
            for arg in _split_args(rest):
                if arg:
                    self.db(self.value(arg))
        elif low == "dc.w":
            for arg in _split_args(rest):
                if arg:
                    self.dw(self.value(arg))
        elif low in ("even", "align"):
            if low == "even" and len(self.out) & 1:
                self.out.append(0)
        elif op.startswith("smps"):
            self.macro(op, _split_args(rest) if rest else [])
        else:
            raise AsmError("%s:%d: unknown statement %r" % (self.filename, self.line_no, body))


def assemble(text, filename="<song>"):
    """Assemble the text of one song or sound effect file.  Returns Assembled(data, labels, source_driver)."""
    lines = text.splitlines()
    first = _Pass({}, filename)
    for ln in lines:
        first.line(ln)
    second = _Pass(first.labels, filename, final=True)
    for ln in lines:
        second.line(ln)
    if second.labels != first.labels or len(second.out) != len(first.out):
        raise AsmError("%s: the two passes disagree (a macro whose size depends on a label?)" % filename)
    return Assembled(second.out, second.labels, second.source_driver)
