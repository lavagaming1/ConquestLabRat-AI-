"""Runs tests/importer_js_checks.mjs (the page's picture / slicing / packing / animation code) and compares the page's animation
preview with the game's own animation code.            python tests/importer_js_checks.py

The page's preview is a copy of engine/sprites.py's ObjAnimator written in JavaScript.  Here random animations (plus every
*_anims.json of the game) are played by BOTH, tick by tick, and the frame shown, `advanced` and `finished` must be identical on
every single tick.  Needs Node.js (only for this test - the importer itself needs nothing but Python and a web browser).
"""
import json
import os
import random
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ROOT = os.path.abspath(os.path.join(HERE, ".."))
sys.path.insert(0, ROOT)
sys.path.insert(0, HERE)

import fake_pygame as fp  # noqa: E402
sys.modules["pygame"] = fp

from engine.sprites import Animation, ObjAnimator  # noqa: E402


def random_doc(rng):
    """A random *_anims.json: 1-4 animations using every feature the format has."""
    names = ["a%d" % i for i in range(rng.randint(1, 4))]
    doc = {"_comment": "ignored"}
    for name in names:
        steps = []
        for _ in range(rng.randint(1, 5)):
            frame = "f%d" % rng.randint(0, 5)
            kind = rng.random()
            if kind < 0.25:
                steps.append("%s*%d" % (frame, rng.randint(1, 4)))
            elif kind < 0.45:
                steps.append({"frame": frame, "ticks": rng.randint(1, 7)})
            else:
                steps.append(frame)
        spec = {"frames": steps}
        if rng.random() < 0.8:
            spec["ticks"] = rng.randint(1, 6)
        count = sum(int(s.split("*")[1]) if isinstance(s, str) and "*" in s else 1 for s in steps)
        roll = rng.random()
        if roll < 0.25:
            spec["loop"] = "hold"
        elif roll < 0.45 and count > 1:
            spec["loop_from"] = rng.randint(0, count - 1)
        others = [n for n in names if n != name]
        if others and rng.random() < 0.35:
            spec["then"] = rng.choice(others)
        doc[name] = spec
    return doc


def make_cases():
    rng = random.Random(2025)
    cases = []
    docs = [random_doc(rng) for _ in range(150)]
    objects = os.path.join(ROOT, "assets", "objects")
    for file_name in sorted(os.listdir(objects)):                          # the game's own animation files, as they are
        if file_name.endswith("_anims.json"):
            with open(os.path.join(objects, file_name), encoding="utf-8") as fh:
                docs.append(json.load(fh))
    for doc in docs:
        names = [k for k in doc if not k.startswith("_")]
        ticks = 400
        plays = []
        for _ in range(rng.randint(0, 6)):
            plays.append([rng.randint(0, ticks - 1), rng.choice(names), rng.random() < 0.3])
        cases.append({"doc": doc, "start": names[0], "ticks": ticks, "plays": plays})
    return cases


def python_side(case):
    anims = {k: Animation(k, v) for k, v in case["doc"].items() if not k.startswith("_")}
    player = ObjAnimator(anims, case["start"])
    out = []
    for tick in range(case["ticks"]):
        for at, name, restart in case["plays"]:
            if at == tick:
                player.play(name, restart)
        player.step()
        out.append([player.frame, bool(player.advanced), bool(player.finished)])
    return out


def main():
    node = shutil.which("node")
    if node is None:
        print("SKIPPED  Node.js is not installed, so the page's JavaScript was not checked (the importer itself does not need Node).")
        return 0
    cases = make_cases()
    with tempfile.TemporaryDirectory() as tmp:
        cases_file = os.path.join(tmp, "cases.json")
        with open(cases_file, "w") as fh:
            json.dump(cases, fh)
        done = subprocess.run([node, os.path.join(HERE, "importer_js_checks.mjs"), cases_file], capture_output=True, text=True)
        sys.stdout.write(done.stdout)
        sys.stderr.write(done.stderr)
        if done.returncode != 0:
            print("FAIL the JavaScript checks")
            return 1
        with open(cases_file + ".out") as fh:
            js = json.load(fh)
    bad = 0
    for i, (case, got) in enumerate(zip(cases, js)):
        want = python_side(case)
        if want != got:
            bad += 1
            at = next(t for t in range(len(want)) if want[t] != got[t])
            print("FAIL case %d differs at tick %d: game %r, preview %r\n     %s" % (i, at, want[at], got[at], json.dumps(case)))
    if bad:
        print("FAIL %d of %d animation cases differ" % (bad, len(cases)))
        return 1
    print("OK  the page's animation preview shows exactly what the game's ObjAnimator shows, tick by tick "
          "(%d animation files x %d ticks, with animation switches and restarts)" % (len(cases), cases[0]["ticks"]))
    return 0


if __name__ == "__main__":
    sys.exit(main())
