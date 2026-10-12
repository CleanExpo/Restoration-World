"""R5 presence check (done-gate C9): the van and the yard apron are really in the L1 home base.

Reads the files the game loads and exits 1 if any of these is missing:
  - equipment-manifest.json lists van.glb, and the file exists;
  - real-dimensions.json records the van's class size [1.950, 2.280, 5.915] m with a source;
  - home_base.gd places van.glb in EQUIPMENT_PLACES at a point inside the vehicle area (x 8..14, z 0..4);
  - apron_cells() gives at least 40 floor cells outside the five areas (recomputed here from AREAS and the same range).
The scene audit (harness/scene_audit.gd) checks real size, metre UVs, material and budget of what is placed; this check
only proves the R5 pieces are placed at all. --control runs it on altered copies and requires each to fail.
"""
import json
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
EQ = os.path.join(ROOT, "client", "assets", "equipment")
LEVEL = os.path.join(ROOT, "client", "levels", "l1_home_base", "home_base.gd")


def problems(manifest, real, level, van_exists):
    out = []
    if not any(p.get("file") == "van.glb" for p in manifest.get("pieces", [])) or not van_exists:
        out.append("van.glb is not in equipment-manifest.json or not on disk")
    v = real.get("pieces", {}).get("van.glb", {})
    if v.get("size_m") != [1.950, 2.280, 5.915] or not v.get("source"):
        out.append("real-dimensions.json has no van class size [1.950, 2.280, 5.915] with a source")
    m = re.search(r"const EQUIPMENT_PLACES := \[(.*?)\n\]", level, re.S)
    places = re.findall(r'\["van\.glb", ([-\d.]+), ([-\d.]+), ', m.group(1)) if m else []
    if not any(8 <= float(x) <= 14 and 0 <= float(z) <= 4 for x, z in places):
        out.append("home_base.gd places no van.glb inside the vehicle area (x 8..14, z 0..4)")
    areas = re.search(r"const AREAS := \{(.*?)\n\}", level, re.S)
    taken = {(int(a), int(b)) for a, b in re.findall(r"\[(-?\d+), (-?\d+)\]", re.sub(r'"anchor": \[[^\]]*\]', "", areas.group(1)))} if areas else set()
    rng = re.search(r"for x in range\((-?\d+), (-?\d+), 2\):\s*\n\s*for z in range\((-?\d+), (-?\d+), 2\):", level)
    called = "for cell in apron_cells():" in level and 'world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))' in level
    cells = [(x, z) for x in range(int(rng.group(1)), int(rng.group(2)), 2) for z in range(int(rng.group(3)), int(rng.group(4)), 2)
             if (x, z) not in taken] if rng else []
    if not called or len(cells) < 40:
        out.append(f"apron: {len(cells)} floor cells outside the areas (need 40), placed by build_world: {called}")
    return out


def load():
    with open(os.path.join(EQ, "equipment-manifest.json"), encoding="utf-8") as f:
        manifest = json.load(f)
    with open(os.path.join(EQ, "real-dimensions.json"), encoding="utf-8") as f:
        real = json.load(f)
    with open(LEVEL, encoding="utf-8") as f:
        level = f.read()
    return manifest, real, level, os.path.isfile(os.path.join(EQ, "van.glb"))


def main():
    manifest, real, level, exists = load()
    found = problems(manifest, real, level, exists)
    for p in found:
        print("FAIL", p)
    ok = not found
    if "--control" in sys.argv:
        cases = {
            "van missing from the manifest": (dict(manifest, pieces=[p for p in manifest["pieces"] if p.get("file") != "van.glb"]), real, level, exists),
            "van file missing": (manifest, real, level, False),
            "van at half size in real-dimensions": (manifest, {**real, "pieces": {**real["pieces"], "van.glb": {**real["pieces"].get("van.glb", {}), "size_m": [0.975, 1.14, 2.9575]}}}, level, exists),
            "van placed outside the vehicle area": (manifest, real, re.sub(r'\["van\.glb", [-\d.]+, [-\d.]+, ', '["van.glb", 2.0, 2.0, ', level), exists),
            "apron never placed": (manifest, real, level.replace("for cell in apron_cells():", "for cell in []:"), exists),
            "apron too small": (manifest, real, re.sub(r"for x in range\(-?\d+, -?\d+, 2\):", "for x in range(9, 15, 2):", level), exists),
        }
        for name, args in cases.items():
            caught = bool(problems(*args))
            print(("control %s: caught" if caught else "control %s: MISSED") % name)
            ok = ok and caught
    print("R5 CHECK:", "PASS" if ok else "FAIL")
    sys.exit(0 if ok else 1)


main()
