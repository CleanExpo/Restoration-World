"""Room-kit check (Phase 5, UNI-2952): every kit .glb has TEXCOORD_0 UVs on every primitive, its sha256 matches
kit-manifest.json, and kit + equipment triangles stay under the 150,000 on-screen budget. Exit 0 pass, 1 fail."""
import hashlib
import json
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
KIT = os.path.join(ROOT, "client", "assets", "kit")
EQUIP = os.path.join(ROOT, "client", "assets", "equipment")
BUDGET = 150_000


def glb_json(path):
    with open(path, "rb") as f:
        data = f.read()
    magic, _version, _length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError("not a GLB")
    chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
    if chunk_type != b"JSON":
        raise ValueError("first chunk is not JSON")
    return json.loads(data[20:20 + chunk_len]), data


def main():
    problems = []
    with open(os.path.join(KIT, "kit-manifest.json"), encoding="utf-8") as f:
        kit = json.load(f)
    with open(os.path.join(EQUIP, "equipment-manifest.json"), encoding="utf-8") as f:
        equip = json.load(f)
    for p in kit["pieces"]:
        path = os.path.join(KIT, p["file"])
        if not os.path.exists(path):
            problems.append(f"{p['file']}: missing")
            continue
        doc, raw = glb_json(path)
        digest = hashlib.sha256(raw).hexdigest()
        if digest != p["sha256"]:
            problems.append(f"{p['file']}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
        prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
        if not prims:
            problems.append(f"{p['file']}: no mesh primitives")
        for i, pr in enumerate(prims):
            if "TEXCOORD_0" not in pr.get("attributes", {}):
                problems.append(f"{p['file']}: primitive {i} has no TEXCOORD_0 (no UVs)")
    on_disk = sorted(n for n in os.listdir(KIT) if n.endswith(".glb"))
    listed = sorted(p["file"] for p in kit["pieces"])
    if on_disk != listed:
        problems.append(f"kit files on disk {on_disk} != manifest {listed}")
    tris = sum(p["triangles"] for p in kit["pieces"]) + sum(p["triangles"] for p in equip["pieces"])
    if tris >= BUDGET:
        problems.append(f"triangles {tris} >= budget {BUDGET}")
    print(f"KIT: {len(kit['pieces'])} pieces, {tris} triangles with equipment (budget {BUDGET})")
    for pr in problems:
        print("FAIL:", pr)
    print("KIT CHECK:", "FAIL" if problems else "PASS")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
