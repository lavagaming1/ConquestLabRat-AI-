"""Checks of the Objects.bin format (engine/level.py): the one your object editor (ObjEditorFinal.py) reads and writes - the only format there is.

    python tests/objformat_checks.py            (runs every check)
    python tests/objformat_checks.py flip       (only the checks whose name contains "flip")

`editor_load` and `editor_save` below are the loops of load_layout() and save_file() of your ObjEditorFinal.py, copied line for line.  And when that file is
there (next to the project, in tools/, or named by the environment variable OBJ_EDITOR), `check_your_real_editor_code_agrees` takes the two methods out of it
with `ast` and runs THEM (no window opens) on the shipped files: that is the check that would have caught the count word of stages 9 and 9b.
"""
import ast
import contextlib
import io
import json
import os
import shutil
import struct
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, ".."))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, "..", "tools"))

from engine import level as L  # noqa: E402
from engine.level import ObjectEntry, read_objects, why_objects_unusable, write_objects  # noqa: E402

DATA = os.path.join(HERE, "..", "data", "avz")
FILES = {"Objects.bin": 146, "Objects1.1.bin": 51, "Act 2 Objects.bin": 38}      # the three object files of Arid Valley and how many objects each holds
END_ENTRY = bytes.fromhex("FFFF" "0000" "0000" "00" "00")


def read(path):
    with open(path, "rb") as fh:
        return fh.read()


def key(e):
    return (e.x, e.y, e.id, e.subtype, e.subtype2, e.render_flags)


def rng(seed):
    state = seed & 0xFFFFFFFF
    while True:
        state = (state * 1664525 + 1013904223) & 0xFFFFFFFF
        yield state >> 8


def editor_load(raw):
    """load_layout() of your ObjEditorFinal.py: 8 bytes at a time from the first byte, struct format ">HHHBB", an x of $FFFF ends the list."""
    objects = []
    for offset in range(0, len(raw), 8):
        chunk = raw[offset:offset + 8]
        if len(chunk) < 8:
            break
        x, y_word, obj_id, sub1, sub2 = struct.unpack(">HHHBB", chunk)
        if x == 0xFFFF:
            break
        objects.append({"x": x, "y": y_word & 0x3FFF, "id": obj_id, "sub1": sub1, "sub2": sub2 & 0x7F,
                        "x_flip": bool(y_word & 0x8000), "y_flip": bool(sub2 & 0x80), "script": ""})     # "script": the editor's own note per object (the sidecar _scripts.json)
    return objects


def editor_save(objects):
    """save_file() of your ObjEditorFinal.py: sorted by x, 8 bytes each, then the entry with x $FFFF."""
    objects = sorted(objects, key=lambda o: o["x"])
    raw = bytearray()
    for obj in objects:
        yw = (obj["y"] & 0x3FFF) | (0x8000 if obj["x_flip"] else 0)
        sb = (obj["sub2"] & 0x7F) | (0x80 if obj["y_flip"] else 0)
        raw.extend(struct.pack(">HHHBB", obj["x"], yw, obj["id"], obj["sub1"], sb))
    raw.extend(struct.pack(">HHHBB", 0xFFFF, 0x0000, 0x0000, 0x00, 0x00))
    return bytes(raw)


def as_editor(e):
    """An ObjectEntry the way the editor lists it: the id is the word of the file (object number x 4), sub2 has 7 bits, the flips are two flags."""
    return {"x": e.x, "y": e.y, "id": e.id * 4, "sub1": e.subtype, "sub2": e.subtype2 & 0x7F, "x_flip": e.flip_x, "y_flip": bool(e.subtype2 & 0x80), "script": ""}


def entry(x, y, oid, sub=0, sub2=0, flags=None, index=0):
    e = ObjectEntry(x, y, oid, sub, sub2, flags)
    e.index = index
    return e


# ---------------------------------------------------------------------------------------------------------------------------------------
def check_the_bytes_of_one_entry():
    print("== the 8 bytes of an entry: x, y (+mirror), object*4, subtype, subtype 2 (+flip); no header; the end entry has x = $FFFF")
    raw = bytes.fromhex("1234" "05A0" "0044" "07" "00"      # x $1234, y $05A0, object $11, subtype 7
                        "1300" "8123" "0008" "FF" "80"      # x $1300, y $0123 + mirrored, object 2, subtype $FF, flipped
                        "FFFF" "0000" "0000" "00" "00")     # the end entry
    got = read_objects(raw)
    assert [key(e) for e in got] == [(0x1234, 0x05A0, 0x11, 7, 0x00, 0), (0x1300, 0x0123, 2, 0xFF, 0x80, 3)], [key(e) for e in got]
    assert write_objects(got) == raw, "writes the same bytes"
    assert [as_editor(e) for e in got] == editor_load(raw), "your editor lists the same two objects"
    assert editor_load(raw)[0] == {"x": 0x1234, "y": 0x05A0, "id": 0x0044, "sub1": 7, "sub2": 0, "x_flip": False, "y_flip": False, "script": ""}
    print("  2 entries read, written back, and equal to what your editor makes of the same bytes")


def check_flip_bits():
    print("== mirror = bit 15 of the y word (the editor's X Flip), flip = bit 7 of subtype 2 (its Y Flip)")
    mirrored = read_objects(bytes.fromhex("0100" "8000" "0004" "00" "00") + END_ENTRY)[0]
    flipped = read_objects(bytes.fromhex("0100" "0000" "0004" "00" "80") + END_ENTRY)[0]
    plain = read_objects(bytes.fromhex("0100" "0000" "0004" "00" "7F") + END_ENTRY)[0]
    assert (mirrored.render_flags, flipped.render_flags, plain.render_flags) == (1, 2, 0)
    assert flipped.subtype2 == 0x80 and plain.subtype2 == 0x7F, "the byte is kept as it is in the file (the object gets all of it)"
    assert mirrored.y == 0 and flipped.y == 0
    e = entry(0x100, 0x200, 5, 3, 0x85)
    assert e.render_flags == 2, "bit 7 of subtype 2 is the flip"
    e.render_flags = 1
    assert (e.flip_x, e.subtype2) == (True, 0x05), "setting the flags changes the two places the file keeps them in"
    e.render_flags = 3
    assert (e.flip_x, e.subtype2) == (True, 0x85)
    e.render_flags = 0
    assert (e.flip_x, e.subtype2) == (False, 0x05)
    assert entry(1, 2, 3, 0, 0, 2).subtype2 == 0x80 and entry(1, 2, 3, 0, 0, 1).flip_x
    assert entry(1, 2, 3, 0, 0x80, 0).render_flags == 0 and entry(1, 2, 3, 0, 0x80, 1).subtype2 == 0, "flags that are given decide both flips ..."
    assert entry(1, 2, 3, 0, 0x80).render_flags == 2, "... and left out, subtype 2 decides the second one"
    ed = editor_load(bytes.fromhex("0100" "8000" "0004" "00" "00" "0200" "0000" "0004" "00" "80") + END_ENTRY)
    assert (ed[0]["x_flip"], ed[0]["y_flip"], ed[1]["x_flip"], ed[1]["y_flip"]) == (True, False, False, True), "the editor reads the same two bits"
    print("  both bits, and the 7 low bits of subtype 2 stay out of the way; your editor reads the same bits")


def check_the_end_entry_and_empty_lists():
    print("== the list ends with an entry whose x is $FFFF (no header, no count); no objects = just that entry; a file that stops without it is read too")
    assert write_objects([]) == END_ENTRY and len(END_ENTRY) == 8
    assert read_objects(END_ENTRY) == [] and why_objects_unusable(END_ENTRY) is None
    assert editor_load(END_ENTRY) == []
    for n in (1, 2, 3, 146):
        raw = write_objects([entry(i, 0, 1, index=i) for i in range(n)])
        assert len(raw) == 8 * n + 8 and raw[-8:] == END_ENTRY and raw[:2] == b"\x00\x00", "no header: the first bytes are the first object's x"
    two = write_objects([entry(5, 6, 1), entry(7, 8, 2, index=1)])
    cut = two[:-8]
    assert len(read_objects(cut)) == 2 and len(editor_load(cut)) == 2, "no end entry: the editor and the game read both entries (the editor adds one when it saves)"
    after = two[:-8] + END_ENTRY + struct.pack(">HHHBB", 0x0900, 1, 4, 0, 0)
    assert len(read_objects(after)) == 2 and len(editor_load(after)) == 2, "what stands after the end entry is not read (by the editor neither)"
    big = write_objects([entry(i % 0xFFFE, 0, 1, index=i) for i in range(70000)])
    assert len(read_objects(big)) == 70000 and len(big) == 8 * 70001, "there is no limit of 65,536 any more (that came from the count word)"
    print("  empty list = 8 bytes; 70,000 objects fine; cut off at the last object or with something after the end entry: read like the editor does")


def check_object_numbers_are_times_4():
    print("== the id word is the object number * 4 (adda.w on Obj_Index, a table of longs); the biggest word is $7FFC (object $1FFF)")
    raw = write_objects([entry(0x10, 0x20, 0x1FFF), entry(0x10, 0x20, 0x22, index=1)])
    assert raw[4:6] == b"\x7f\xfc" and raw[8 + 4: 8 + 6] == b"\x00\x88"
    assert [e.id for e in read_objects(raw)] == [0x1FFF, 0x22]
    assert [o["id"] for o in editor_load(raw)] == [0x7FFC, 0x0088], "the number your editor shows as Object ID is that word"
    try:
        write_objects([entry(1, 1, 0x2000)])
        raise AssertionError("object $2000 would be the word $8000: adda.w sign-extends it")
    except ValueError as exc:
        assert "object number" in str(exc), exc
    for word, why in ((0x0002, "multiple"), (0x8000, "$7FFF"), (0xFFFC, "$7FFF"), (0x0001, "multiple")):
        bad = struct.pack(">HHHBB", 0x10, 0x20, word, 0, 0) + END_ENTRY
        reason = why_objects_unusable(bad)
        assert reason and "id word" in reason, (hex(word), reason)
        try:
            read_objects(bad)
            raise AssertionError("an id word of $%04X must be refused" % word)
        except ValueError:
            pass
    print("  $1FFF -> $7FFC; $2000, $0002, $8000 refused")


def check_y_has_14_bits_x_16():
    print("== y has 14 bits (bit 15 is the mirror flag, bit 14 is lost by your editor, so a file with it is refused); an x of $FFFF is the end entry")
    top = entry(0xFFFE, 0x3FFF, 1, flags=1)
    raw = write_objects([top])
    got = read_objects(raw)[0]
    assert (got.x, got.y, got.render_flags) == (0xFFFE, 0x3FFF, 1) and raw[2:4] == b"\xbf\xff"
    assert editor_load(raw)[0]["y"] == 0x3FFF and editor_load(raw)[0]["x_flip"]
    for bad, why in ((entry(0, 0x4000, 1), "y"), (entry(0xFFFF, 0, 1), "x"), (entry(-1, 0, 1), "x"), (entry(0, -1, 1), "y"), (entry(0, 0, -1), "object number"),
                     (entry(0, 0, 1, 0x100), "subtype"), (entry(0, 0, 1, 0, 0x100), "subtype")):
        try:
            write_objects([bad])
            raise AssertionError("%s should not fit" % bad)
        except ValueError as exc:
            assert why in str(exc), (bad, exc)
    bit14 = struct.pack(">HHHBB", 0x10, 0x4005, 4, 0, 0) + END_ENTRY
    reason = why_objects_unusable(bit14)
    assert reason and "bit 14" in reason and "editor" in reason, reason
    assert editor_load(bit14)[0]["y"] == 5, "your editor would silently turn that y into 5"
    print("  y $3FFF fine, $4000 refused; a file with bit 14 set is refused (the editor would lose it)")


def check_written_like_the_editors_save_button():
    print("== write_objects sorts by x like the editor's Save (a stable sort), the end entry last; reading keeps the order of the file")
    shuffled = [entry(0x300, 0x10, 1, index=0), entry(0x100, 0x10, 2, index=1), entry(0x200, 0x10, 3, index=2), entry(0x100, 0x20, 4, index=3)]
    raw = write_objects(shuffled)
    got = read_objects(raw)
    assert [e.id for e in got] == [2, 4, 3, 1], "x $100 (twice, in the order of the entries), $200, $300"
    assert [e.index for e in got] == [0, 1, 2, 3]
    assert raw == editor_save([as_editor(e) for e in sorted(shuffled, key=lambda e: e.index)]), "the same bytes as the editor's Save button writes"
    unsorted_file = struct.pack(">HHHBB", 0x300, 1, 4, 0, 0) + struct.pack(">HHHBB", 0x100, 1, 8, 0, 0) + END_ENTRY
    assert [e.id for e in read_objects(unsorted_file)] == [1, 2], "a file in another order is read in the order it has"
    late = entry(0x050, 0, 9, index=99)
    assert [e.id for e in read_objects(write_objects(shuffled + [late]))][0] == 9, "an object placed in the debug mode goes to its x"
    print("  ok")


def check_a_file_is_accepted_or_refused():
    print("== a file is an Objects.bin when it is a row of 8-byte entries (an entry with x $FFFF ends it); anything else is refused, with the reason")
    for name in FILES:
        assert why_objects_unusable(read(os.path.join(DATA, name))) is None, name
    new = read(os.path.join(DATA, "Objects.bin"))
    assert "empty" in why_objects_unusable(b"")
    for bad in (new[:-1], new[:-7], new + b"\0", new + b"\0\0\0", bytes(range(41)), b"\x00", b"\x00\x00" + bytes(7)):
        reason = why_objects_unusable(bad)
        assert reason and "not a multiple of 8" in reason, (len(bad), reason)
        try:
            read_objects(bad)
            raise AssertionError("a file of %d bytes must be refused" % len(bad))
        except ValueError as exc:
            assert "not a multiple of 8" in str(exc)
    # a file of stage 9 / 9b: a count word in front.  It is refused, and the message says what to do
    old = struct.pack(">H", 1) + struct.pack(">HHHBB", 0x100, 0x200, 4, 5, 0) + struct.pack(">HHHBB", 0x180, 0x210, 8, 0, 0)
    reason = why_objects_unusable(old)
    assert reason and "count word" in reason and "fix_objects.py" in reason, reason
    # a file in the 6-byte layout of the first stages (sorted by x, closed by $FFFF): refused, not misread
    former = struct.pack(">HHBB", 0x100, 0x200, 1, 5) + struct.pack(">HHBB", 0x180, 0x210, 2, 0) + b"\xff\xff\x00\x00\x00\x00"
    reason = why_objects_unusable(former)
    assert reason and "not a multiple of 8" in reason and "count word" not in reason, reason
    print("  3 shipped files fine; empty / cut off / padded / noise / the 6-byte layout / a file with a count word: refused (the last one says how to fix it)")


def check_there_is_no_other_format_left():
    print("== no other format: the 6-byte one of stages 1-8 and the count-word one of stages 9 / 9b are not read by the engine")
    for name in ("object_file_format", "old_format_extra_bits", "OLD_OBJECT_MAX_Y", "OLD_OBJECT_MAX_ID", "_old_format_fits", "_OLD_END", "_file_fits", "OBJECT_DUMMY_X", "OBJECT_MAX_COUNT"):
        assert not hasattr(L, name), name
    assert not hasattr(L.Level, "objects_format")
    try:
        write_objects([entry(1, 1, 1)], "old")
        raise AssertionError("write_objects takes the entries and nothing else")
    except TypeError:
        pass
    assert not os.path.exists(os.path.join(HERE, "..", "tools", "convert_objects.py"))
    assert not os.path.exists(os.path.join(HERE, "fixtures", "old_format_objects"))
    print("  ok (tools/fix_objects.py only rescues a file of stage 9 / 9b once; the engine does not read that shape)")


def check_the_shipped_files_read_and_write_back():
    print("== data/avz/Objects*.bin: no header, sorted by x, the end entry last; read, written back byte for byte, and listed by your editor's code the same way")
    for name, count in FILES.items():
        raw = read(os.path.join(DATA, name))
        entries = read_objects(raw)
        assert len(entries) == count and len(raw) == 8 * count + 8 and raw[-8:] == END_ENTRY, name
        assert write_objects(entries) == raw, name
        assert [as_editor(e) for e in entries] == editor_load(raw), name
        assert editor_save(editor_load(raw)) == raw, "your editor's Save writes the file back byte for byte: " + name
        assert [e.x for e in entries] == sorted(e.x for e in entries), "sorted by x"
        assert [e.index for e in entries] == list(range(count))
        print("  %-18s %3d objects  %4d bytes: identical after reading and writing; your editor lists the same %d objects" % (name, count, len(raw), count))
    first = read(os.path.join(DATA, "Objects.bin"))
    assert first[:8] == bytes.fromhex("0110" "0530" "0004" "05" "00"), "the very first bytes are the first object (x $110, y $530, object 1 -> word $0004, subtype 5): " + first[:10].hex()
    print("  the file starts with the first object, at byte 0")


def random_entries(r, count):
    out = []
    for i in range(count):
        e = entry(next(r) % 0xFFFF, next(r) % 0x4000, next(r) % 0x2000, next(r) % 256, next(r) % 256, None, i)
        e.flip_x = bool(next(r) & 1)
        out.append(e)
    return out


def check_random_lists_round_trip():
    print("== 300 random lists: write -> read -> write is byte-identical, and your editor's Save writes the same bytes")
    r = rng(2025)
    for n in range(300):
        entries = random_entries(r, next(r) % 40 + (1 if n % 7 else 0))
        raw = write_objects(entries)
        got = read_objects(raw)
        assert sorted(key(e) for e in got) == sorted(key(e) for e in entries), n
        assert [e.x for e in got] == sorted(e.x for e in got), n
        assert write_objects(got) == raw, n
        assert [as_editor(e) for e in got] == editor_load(raw), n
        assert editor_save(editor_load(raw)) == raw, n
    print("  300 lists")


def check_fix_objects_rescues_a_file_of_stage_9():
    print("== tools/fix_objects.py takes the count word off a file of stage 9 / 9b (and refuses everything else)")
    import fix_objects as F
    r = rng(77)
    entries = random_entries(r, 30)
    old = struct.pack(">H", len(entries) - 1) + b"".join(
        struct.pack(">HHHBB", e.x, (0x8000 if e.flip_x else 0) | e.y, e.id * 4, e.subtype, e.subtype2) for e in entries)
    assert why_objects_unusable(old) and "count word" in why_objects_unusable(old)
    fixed = F.convert(old)
    assert why_objects_unusable(fixed) is None and fixed == write_objects(entries)
    assert sorted(key(e) for e in read_objects(fixed)) == sorted(key(e) for e in entries) and [o["x"] for o in editor_load(fixed)] == sorted(e.x for e in entries)
    empty_old = struct.pack(">HHHHBB", 0, 0xFFFF, 0, 0, 0, 0)
    assert F.convert(empty_old) == END_ENTRY, "the dummy entry of an empty list becomes the end entry"
    for bad in (fixed, b"", old[:-1], old + bytes(8), struct.pack(">H", 5) + bytes(16)):
        try:
            F.convert(bad)
            raise AssertionError("not a file of stage 9 / 9b: " + bad[:12].hex())
        except ValueError as exc:
            assert "not a file of stage 9" in str(exc), exc
    deep = struct.pack(">H", 0) + struct.pack(">HHHBB", 0x10, 0x4100, 4, 0, 0)
    try:
        F.convert(deep)
        raise AssertionError("a y of $4100 does not fit 14 bits")
    except ValueError as exc:
        assert "14 bits" in str(exc), exc
    tmp = tempfile.mkdtemp()
    try:
        src = os.path.join(tmp, "Objects.edited.bin")
        with open(src, "wb") as fh:
            fh.write(old)

        def run(*args):
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf):
                code = F.main(list(args))
            return code, buf.getvalue()
        code, text = run(src)
        out = os.path.join(tmp, "Objects.edited.fixed.bin")
        assert code == 0 and os.path.exists(out) and read(out) == fixed and read(src) == old and "30 objects" in text, text
        code, text = run(src, src)
        assert code == 1 and "another file" in text and read(src) == old, text
        code, text = run(out)
        assert code == 1 and "not a file of stage 9" in text, text
        code, text = run(os.path.join(tmp, "nothing.bin"))
        assert code == 1 and "No such file" in text, text
    finally:
        shutil.rmtree(tmp)
    print("  30 random objects rescued; an empty list, a y over 14 bits and 5 other files handled; the input is never changed")


def check_show_objects_command_line():
    print("== tools/show_objects.py: lists a file, --lines, --raw, and says what is wrong with a file that is not an Objects.bin")
    import show_objects as S
    tmp = tempfile.mkdtemp()
    try:
        def run(*args):
            buf = io.StringIO()
            with contextlib.redirect_stdout(buf):
                code = S.main(list(args))
            return code, buf.getvalue()
        path = os.path.join(DATA, "Objects.bin")
        code, text = run(path, "--lines", "3")
        assert code == 0 and "1176 bytes, 146 objects" in text and "then the end entry" in text and "(143 more)" in text and "the 8 bytes" not in text, text
        assert len(text.strip().splitlines()) == 1 + 1 + 3 + 1, text
        code, text = run(path, "--lines", "2", "--raw")
        assert code == 0 and "the 8 bytes" in text and "01 10 05 30 00 04 05 00" in text and "01 2E 05 31 00 04 02 00" in text, text
        code, text = run(path, "--raw")
        assert text.strip().splitlines()[-1].startswith("end") and text.strip().splitlines()[-1].endswith("FF FF 00 00 00 00 00 00"), text
        code, text = run(path)
        assert code == 0 and len(text.strip().splitlines()) == 1 + 1 + 146, "every object has a line"
        cut = os.path.join(tmp, "cut.bin")
        with open(cut, "wb") as fh:
            fh.write(read(path)[:-8])
        code, text = run(cut)
        assert code == 0 and "there is no end entry" in text and "145 objects" not in text and "146 objects" in text, text
        junk = os.path.join(tmp, "junk.bin")
        with open(junk, "wb") as fh:
            fh.write(b"abc")
        code, text = run(junk)
        assert code == 1 and "not a multiple of 8" in text, text
        code, text = run(os.path.join(tmp, "nothing.bin"))
        assert code == 1 and "No such file" in text, text
        print("  fine")
    finally:
        shutil.rmtree(tmp)


def find_editor():
    for place in (os.environ.get("OBJ_EDITOR"), os.path.join(HERE, "..", "ObjEditorFinal.py"), os.path.join(HERE, "..", "tools", "ObjEditorFinal.py"),
                  os.path.join(HERE, "..", "..", "ObjEditorFinal.py"), os.path.join(os.getcwd(), "ObjEditorFinal.py")):
        if place and os.path.isfile(place):
            return place
    return None


def real_editor_code(path):
    """(load, save): the real load_layout / save_file of your ObjEditorFinal.py, taken out of the file with ast.  Nothing else of the file runs."""
    tree = ast.parse(open(path, encoding="utf-8").read())
    cls = next(n for n in tree.body if isinstance(n, ast.ClassDef) and n.name == "ObjEditorApp")
    funcs = [n for n in cls.body if isinstance(n, ast.FunctionDef) and n.name in ("load_layout", "save_file")]
    assert {f.name for f in funcs} == {"load_layout", "save_file"}, "load_layout / save_file not found in " + path

    class Box:
        def showinfo(self, *a, **k):
            pass
        showwarning = showerror = showinfo

    class Label:
        def config(self, **k):
            pass

    class Editor:
        def __init__(self):
            self.objects, self.virtual_sprites, self.selected_indices = [], [], set()
            self.current_file = None
            self.file_label = Label()

        def refresh_canvas(self, *a, **k):
            pass
    ns = {"os": os, "json": json, "struct": struct, "messagebox": Box()}
    exec(compile(ast.Module(body=funcs, type_ignores=[]), path, "exec"), ns)

    def load(file_path):
        ed = Editor()
        ns["load_layout"](ed, file_path)
        return ed.objects

    def save(objects, file_path):
        ed = Editor()
        ed.objects = [dict(o) for o in objects]
        ed.current_file = file_path
        ns["save_file"](ed)
        return read(file_path)
    return load, save


def check_your_real_editor_code_agrees():
    print("== your ObjEditorFinal.py itself (its load_layout and save_file, run as they are) reads and writes the shipped files and a random file like the engine")
    path = find_editor()
    if path is None:
        print("  SKIPPED: ObjEditorFinal.py is not here - put it next to the project (or set OBJ_EDITOR=path) to run your real editor code on the files")
        return
    load, save = real_editor_code(path)
    tmp = tempfile.mkdtemp()
    try:
        for name, count in FILES.items():
            src = os.path.join(DATA, name)
            raw = read(src)
            objs = load(src)
            assert len(objs) == count and objs == editor_load(raw) and objs == [as_editor(e) for e in read_objects(raw)], name
            out = os.path.join(tmp, name.replace(" ", "_"))
            assert save(objs, out) == raw, "your editor's Save writes %s back byte for byte" % name
            print("  %-18s your editor reads %3d objects the way the engine does, and Save writes the same %d bytes" % (name, len(objs), len(raw)))
        r = rng(4242)
        entries = random_entries(r, 60)
        mine = os.path.join(tmp, "random.bin")
        with open(mine, "wb") as fh:
            fh.write(write_objects(entries))
        objs = load(mine)
        assert objs == [as_editor(e) for e in read_objects(read(mine))]
        assert save(objs, os.path.join(tmp, "random2.bin")) == read(mine), "a file that write_objects made is a file the editor's Save would write too"
        print("  a random file of 60 objects made by write_objects: read and saved by your editor unchanged   (editor file: %s)" % os.path.basename(path))
    finally:
        shutil.rmtree(tmp)


def make_level(objects_path):
    import levels
    from engine.level import Level
    name = next(iter(levels.LEVELS))
    spec = dict(levels.LEVELS[name], objects=objects_path)
    return Level(os.path.join(HERE, "..", "data"), spec, None, name)


def check_the_level_reads_the_file_and_names_a_bad_one():
    print("== Level reads the file, and a bad file is named in the error")
    good = make_level(os.path.abspath(os.path.join(DATA, "Objects.bin")))
    assert len(good.objects) == 146 and [e.index for e in good.objects] == list(range(146))
    assert [key(e) for e in good.objects] == [key(e) for e in read_objects(read(os.path.join(DATA, "Objects.bin")))]
    tmp = tempfile.mkdtemp()
    try:
        bad = os.path.join(tmp, "Objects.bin")
        with open(bad, "wb") as fh:
            fh.write(read(os.path.join(DATA, "Objects.bin"))[:-1])
        try:
            make_level(bad)
            raise AssertionError("a cut-off file must not load")
        except ValueError as exc:
            assert bad in str(exc) and "not a multiple of 8" in str(exc), exc
    finally:
        shutil.rmtree(tmp)
    print("  146 objects; the error names the file")


def check_objects_load_at_110_pixels():
    print("== the manager creates an object when Sonic is less than $110 pixels away (the old manager: $128)")
    import object_checks as oc
    from game import objmanager
    assert objmanager.LOAD_DISTANCE == 0x110 and oc.LOAD_DISTANCE == 0x110
    w = oc.scene(0x200, 0x300)
    picks = [e for e in w.level.objects if e.id != 0x22 and e.y < 0x700][:60:6]
    assert len(picks) == 10
    for e in picks:
        for side in (-1, 1):
            for gap, loaded in ((0x10F, True), (0x110, False)):
                w = oc.scene(e.x + side * gap, e.y)
                mine = next(x for x in w.level.objects if x.index == e.index)
                assert mine.loaded == loaded, "object %d at %X,%X, Sonic %s of it, %X away: loaded=%s" % (e.index, e.x, e.y, "right" if side > 0 else "left", gap, mine.loaded)
    print("  10 objects, both sides: $10F away = created, $110 away = not")


def check_a_tall_level_keeps_its_rooms_apart():
    print("== a level taller than the asm's 16 rows of rooms: an object far below Sonic is not created, and one far above him neither")
    import object_checks as oc
    w = oc.scene(0x200, 0x300)
    level = w.level
    assert level.height == 3072 and w.objects.y_mask == 0x0F, (level.height, w.objects.y_mask)       # the shipped level keeps the asm's 16 rows
    saved_fg = level.fg                                                                                 # (the level is shared by the other checks)
    tall = level.fg + [list(level.fg[-1]) for _ in range(16)]                                           # 40 chunk rows = 5120 pixels = 20 rows of rooms

    def world(sonic_y, *placed):
        """A world whose level is 20 rows of rooms tall and holds only the objects of `placed` ((x, y) pairs, all monitors), Sonic at (0x200, sonic_y)."""
        w = oc.scene(0x200, 0x300)
        w.level.fg = tall
        assert w.level.height == 5120
        entries = [entry(x, y, 0x01, index=i) for i, (x, y) in enumerate(placed)]
        w.level.objects[:] = entries
        w.objects._build_rooms(w.level.objects)
        w.sonic.y, w.sonic.y_l = sonic_y, sonic_y << 16
        return w, entries

    try:
        # Sonic in row 3: the objects in his rooms (near, twin) are created, and so is the ONE that the asm's `dbf` looks at too many (tail1, the next in the table);
        # tail2 is the one after that and far (row 19) is 4096 pixels lower: neither
        w, (near, twin, tail1, tail2, far) = world(0x300, (0x200, 0x330), (0x210, 0x380), (0x220, 0x780), (0x230, 0x7C0), (0x200, 0x1330))
        assert w.objects.y_mask == 0x1F, w.objects.y_mask                                               # 20 rows need 5 bits
        w.objects.load_nearby()
        assert [e.loaded for e in (near, twin, tail1, tail2, far)] == [True, True, True, False, False], [e.loaded for e in (near, twin, tail1, tail2, far)]
        # Sonic in row 19: the object next to him is created, the ones in row 3 (4096 pixels higher) are not
        w, (near, twin, far) = world(0x1300, (0x200, 0x330), (0x210, 0x380), (0x200, 0x1330))
        w.objects.load_nearby()
        assert [e.loaded for e in (near, twin, far)] == [False, False, True], [e.loaded for e in (near, twin, far)]
        # ... also when no object is lower than row 3: it is the HEIGHT OF THE LEVEL that makes the table tall enough
        w, (near, twin) = world(0x1300, (0x200, 0x330), (0x210, 0x380))
        assert w.objects.y_mask == 0x1F, w.objects.y_mask
        w.objects.load_nearby()
        assert [e.loaded for e in (near, twin)] == [False, False]
    finally:
        level.fg = saved_fg
    # an object placed low in a level that is NOT tall (the debug mode can do it) grows the table the same way
    w = oc.scene(0x200, 0x300)
    assert w.objects.y_mask == 0x0F and w.level.height == 3072
    low = entry(0x200, 0x2B00, 0x01, index=900)                                                         # row 43
    w.objects.add_entry(low)
    assert w.objects.y_mask == 0x3F, w.objects.y_mask
    w.objects.load_nearby()
    assert not low.loaded
    w.objects.remove_entry(low)
    assert w.objects.y_mask == 0x0F, "the table goes back to 16 rows when the low object is gone"
    print("  40 chunk rows: 20 rows of rooms (mask $1F); no wrap round either way; the shipped level keeps 16 rows")


if __name__ == "__main__":
    import traceback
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
