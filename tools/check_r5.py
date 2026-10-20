"""R5 data check (done-gate C9): the van is registered where the checkers read it.

Exits 1 if equipment-manifest.json does not list van.glb, the file is not on disk, or real-dimensions.json does not
record the van's class size [1.950, 2.280, 5.915] m with a source. That the van and the apron are drawn, and where, is
checked on the built scene by the scene audit (harness/scene_audit.gd, _check_yard; done-gate C4), not here (review R5
round 1, finding 1). --control runs the check on altered copies and requires each to fail.
"""
import json
import os
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EQ = os.path.join(ROOT, "client", "assets", "equipment")


def problems(manifest, real, van_exists):
    out = []
    if not any(p.get("file") == "van.glb" for p in manifest.get("pieces", [])) or not van_exists:
        out.append("van.glb is not in equipment-manifest.json or not on disk")
    v = real.get("pieces", {}).get("van.glb", {})
    if v.get("size_m") != [1.950, 2.280, 5.915] or not v.get("source"):
        out.append("real-dimensions.json has no van class size [1.950, 2.280, 5.915] with a source")
    return out


def load():
    with open(os.path.join(EQ, "equipment-manifest.json"), encoding="utf-8") as f:
        manifest = json.load(f)
    with open(os.path.join(EQ, "real-dimensions.json"), encoding="utf-8") as f:
        real = json.load(f)
    return manifest, real, os.path.isfile(os.path.join(EQ, "van.glb"))


def main():
    manifest, real, exists = load()
    found = problems(manifest, real, exists)
    for p in found:
        print("FAIL", p)
    ok = not found
    if "--control" in sys.argv:
        cases = {
            "van missing from the manifest": (dict(manifest, pieces=[p for p in manifest["pieces"] if p.get("file") != "van.glb"]), real, exists),
            "van file missing": (manifest, real, False),
            "van at half size in real-dimensions": (manifest, {**real, "pieces": {**real["pieces"], "van.glb": {**real["pieces"].get("van.glb", {}), "size_m": [0.975, 1.14, 2.9575]}}}, exists),
            "van source missing": (manifest, {**real, "pieces": {**real["pieces"], "van.glb": {k: v for k, v in real["pieces"].get("van.glb", {}).items() if k != "source"}}}, exists),
        }
        for name, args in cases.items():
            caught = bool(problems(*args))
            print(("control %s: caught" if caught else "control %s: MISSED") % name)
            ok = ok and caught
    print("R5 CHECK:", "PASS" if ok else "FAIL")
    sys.exit(0 if ok else 1)


main()
