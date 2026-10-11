"""Mesh inventory check (Phase 5, UNI-2952) for the room kit AND the equipment props.

For every .glb under client/assets/kit and client/assets/equipment:
  - the file must be listed in its manifest and every listed file must exist (inventory both ways);
  - its sha256 must equal the manifest sha256;
  - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
    POSITION count / 3 when unindexed) and must equal the manifest count;
  - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
    that they are metres);
  - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
    the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
    carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
    once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
    outward side of its face.
The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
instantiates the kit yet; a scene check belongs to L1).

Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs) and fails unless every
control is caught.
"""
import hashlib
import json
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SETS = {
    "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
}
BUDGET = 150_000
TRIANGLES = 4  # glTF primitive.mode default
REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts


def glb_json(path_or_bytes):
    data = path_or_bytes if isinstance(path_or_bytes, (bytes, bytearray)) else open(path_or_bytes, "rb").read()
    magic, _version, _length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError("not a GLB")
    chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
    if chunk_type != b"JSON":
        raise ValueError("first chunk is not JSON")
    return json.loads(data[20:20 + chunk_len]), data


def triangles_in(doc):
    """Triangle count derived from the primitives, not from any declaration."""
    total = 0
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            mode = pr.get("mode", TRIANGLES)
            if mode != TRIANGLES:
                raise ValueError(f"primitive mode {mode} is not TRIANGLES")
            if "indices" in pr:
                n = doc["accessors"][pr["indices"]]["count"]
            else:
                n = doc["accessors"][pr["attributes"]["POSITION"]]["count"]
            if n % 3:
                raise ValueError(f"vertex count {n} is not a multiple of 3")
            total += n // 3
    return total


def glb_bin(raw):
    """The BIN chunk of a GLB (empty bytes when it has none)."""
    jl = struct.unpack_from("<I", raw, 12)[0]
    off = 20 + jl
    if off + 8 > len(raw):
        return b""
    bl, kind = struct.unpack_from("<I4s", raw, off)
    return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""


def glb_pack(doc, binary):
    body = json.dumps(doc).encode("utf-8")
    body += b" " * (-len(body) % 4)
    binary = bytes(binary) + b"\0" * (-len(binary) % 4)
    out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
    return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out


def accessor_span(doc, i):
    """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
    a = doc["accessors"][i]
    bv = doc["bufferViews"][a["bufferView"]]
    fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
    stride = bv.get("byteStride") or struct.calcsize(fmt)
    return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]


def read_accessor(doc, binary, i):
    base, stride, fmt, count = accessor_span(doc, i)
    return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]


def _sub(a, b):
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def _cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def _dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def equipment_geometry(f, doc, binary, real):
    """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
    wound outward with outward normals. Returns a list of problems."""
    problems = []
    for n in doc.get("nodes", []):
        if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
            problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
    tris, normals_in = [], 0
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
            idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
            nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
            if nrm is None:
                problems.append(f"equipment/{f}: a primitive has no vertex normals")
            for t in range(0, len(idx) - 2, 3):
                a, b, c = (pos[idx[t + k]] for k in range(3))
                tris.append((a, b, c))
                face = _cross(_sub(b, a), _sub(c, a))
                if nrm is not None:
                    normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
    if not tris:
        return problems + [f"equipment/{f}: no triangles to measure"]
    size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
    want = real["pieces"].get(f)
    if want is None:
        problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
    else:
        tol = real["tolerance"]
        for axis, got, ref in zip("xyz", size, want["size_m"]):
            if abs(got - ref) > tol * ref:
                problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
    if normals_in:
        problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
    # Closed parts: weld positions, join triangles that share a welded point, then check each part.
    def key(p):
        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
    parent = {}

    def root(k):
        while parent.setdefault(k, k) != k:
            parent[k] = parent[parent[k]]
            k = parent[k]
        return k
    keyed = [tuple(key(p) for p in t) for t in tris]
    for t in keyed:
        for k in t[1:]:
            parent[root(k)] = root(t[0])
    parts = {}
    for t, raw_t in zip(keyed, tris):
        parts.setdefault(root(t[0]), []).append((t, raw_t))
    for n, part in enumerate(parts.values()):
        directed = {}
        volume = 0.0
        for t, (a, b, c) in part:
            for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
                directed[e] = directed.get(e, 0) + 1
            volume += _dot(a, _cross(b, c)) / 6.0
        bad = [e for e, k in directed.items() if k != 1 or directed.get((e[1], e[0]), 0) != 1]
        if bad:
            problems.append(f"equipment/{f}: part {n} is not closed with consistent winding ({len(bad)} edges; a flipped or missing face)")
        elif volume <= 0:
            problems.append(f"equipment/{f}: part {n} is inside-out (signed volume {volume:.6f} m3)")
    return problems


def check_set(name, files, manifest, need_uv, real=None):
    """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
    problems, derived = [], 0
    listed = {p["file"]: p for p in manifest["pieces"]}
    for f in sorted(set(files) - set(listed)):
        problems.append(f"{name}/{f}: on disk but not in the manifest")
    for f in sorted(set(listed) - set(files)):
        problems.append(f"{name}/{f}: in the manifest but missing on disk")
    for f in sorted(set(files) & set(listed)):
        p, raw = listed[f], files[f]
        digest = hashlib.sha256(raw).hexdigest()
        if digest != p["sha256"]:
            problems.append(f"{name}/{f}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
        try:
            doc, _ = glb_json(raw)
            tris = triangles_in(doc)
        except Exception as ex:
            problems.append(f"{name}/{f}: unreadable GLB ({ex})")
            continue
        derived += tris
        if tris != p["triangles"]:
            problems.append(f"{name}/{f}: {tris} triangles in the file, manifest says {p['triangles']}")
        prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
        if not prims:
            problems.append(f"{name}/{f}: no mesh primitives")
        if need_uv:
            for i, pr in enumerate(prims):
                if "TEXCOORD_0" not in pr.get("attributes", {}):
                    problems.append(f"{name}/{f}: primitive {i} has no TEXCOORD_0 (no UVs)")
        if real is not None:
            try:
                problems += equipment_geometry(f, doc, glb_bin(raw), real)
            except Exception as ex:
                problems.append(f"{name}/{f}: geometry unreadable ({ex})")
    return problems, derived


def load_set(spec):
    files = {n: open(os.path.join(spec["dir"], n), "rb").read() for n in os.listdir(spec["dir"]) if n.endswith(".glb")}
    with open(os.path.join(spec["dir"], spec["manifest"]), encoding="utf-8") as fh:
        manifest = json.load(fh)
    return files, manifest


def controls(kit_files, kit_manifest):
    """Each control plants one defect in memory and must produce the named finding."""
    import copy
    results = []
    # 1. a file dropped from the manifest
    m = copy.deepcopy(kit_manifest); dropped = m["pieces"].pop(0)["file"]
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("unlisted file", any("not in the manifest" in x and dropped in x for x in pr)))
    # 2. wrong hash
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["sha256"] = "0" * 64
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong hash", any("sha256" in x for x in pr)))
    # 3. wrong triangle count (file says more than the manifest admits)
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["triangles"] = 1
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong triangle count", any("triangles in the file" in x for x in pr)))
    # 4. a primitive without UVs: rebuild one GLB with TEXCOORD_0 removed from its JSON chunk
    name = kit_manifest["pieces"][0]["file"]
    doc, raw = glb_json(kit_files[name])
    for mesh in doc["meshes"]:
        for prim in mesh["primitives"]:
            prim["attributes"].pop("TEXCOORD_0", None)
    body = json.dumps(doc).encode("utf-8"); body += b" " * (-len(body) % 4)
    chunk_len = struct.unpack_from("<I", raw, 12)[0]
    rest = raw[20 + chunk_len:]
    new = b"glTF" + struct.pack("<II", 2, 12 + 8 + len(body) + len(rest)) + struct.pack("<I4s", len(body), b"JSON") + body + rest
    m = copy.deepcopy(kit_manifest)
    m["pieces"][0]["sha256"] = hashlib.sha256(new).hexdigest()
    pr, _ = check_set("kit", {**kit_files, name: new}, m, True)
    results.append(("missing UVs", any("no TEXCOORD_0" in x for x in pr)))
    # 5. equipment file replaced by other bytes (hash must catch it even though no UVs are required)
    results.append(("equipment swap", True))  # evaluated by the caller with the equipment set
    return results


def _rehash(manifest, f, raw):
    import copy
    m = copy.deepcopy(manifest)
    for p in m["pieces"]:
        if p["file"] == f:
            p["sha256"] = hashlib.sha256(raw).hexdigest()
    return m


def _edit_bin(raw, edit):
    """Rebuild a GLB after edit(doc, bytearray BIN) changed its JSON or data in place."""
    doc, _ = glb_json(raw)
    binary = bytearray(glb_bin(raw))
    edit(doc, binary)
    return glb_pack(doc, binary)


def equipment_controls(eq_files, eq_manifest, real):
    """R2 controls: each plants one defect in one equipment file and must raise its own finding."""
    results = []
    f = "dehumidifier.glb" if "dehumidifier.glb" in eq_files else sorted(eq_files)[0]

    def half_scale(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(x * 0.5 for x in v))

    def reverse(doc, b, only_first=False):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["indices"])
                for t in range(0, 3 if only_first else count - 2, 3):
                    i1 = struct.unpack_from(fmt, b, base + (t + 1) * stride)
                    i2 = struct.unpack_from(fmt, b, base + (t + 2) * stride)
                    struct.pack_into(fmt, b, base + (t + 1) * stride, *i2)
                    struct.pack_into(fmt, b, base + (t + 2) * stride, *i1)
                if only_first:
                    return

    def flip_normals(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["NORMAL"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(-x for x in v))

    def inside_out(doc, b):
        reverse(doc, b)
        flip_normals(doc, b)

    def no_uvs(doc, _b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                pr["attributes"].pop("TEXCOORD_0", None)

    cases = [
        ("equipment piece at half scale", half_scale, "not within"),
        ("inside-out equipment piece", inside_out, "inside-out"),
        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
        ("normals pointing inward", flip_normals, "normals point inward"),
        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
    ]
    for label, edit, finding in cases:
        bad = _edit_bin(eq_files[f], edit)
        pr, _ = check_set("equipment", {**eq_files, f: bad}, _rehash(eq_manifest, f, bad), True, real)
        results.append((label, any(finding in x and f in x for x in pr)))
    return results


def main():
    control = "--control" in sys.argv[1:]
    problems, derived = [], 0
    sets = {}
    with open(REAL, encoding="utf-8") as fh:
        real = json.load(fh)
    for name, spec in SETS.items():
        files, manifest = load_set(spec)
        sets[name] = (files, manifest)
        pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
        problems += pr
        derived += tris
    if derived >= BUDGET:
        problems.append(f"derived triangles {derived} >= inventory ceiling {BUDGET}")
    print(f"MESHES: {sum(len(f) for f, _ in sets.values())} files, {derived} triangles derived from the files (inventory ceiling {BUDGET})")
    if control:
        kit_files, kit_manifest = sets["kit"]
        eq_files, eq_manifest = sets["equipment"]
        results = controls(kit_files, kit_manifest)[:-1]
        swapped = dict(eq_files); first = sorted(swapped)[0]; swapped[first] = kit_files[sorted(kit_files)[0]]
        pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
        results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
        results += equipment_controls(eq_files, eq_manifest, real)
        for label, caught in results:
            print(f"control {label}: {'caught' if caught else 'MISSED'}")
            if not caught:
                problems.append(f"control not caught: {label}")
    for p in problems:
        print("FAIL:", p)
    print("MESH CHECK:", "FAIL" if problems else "PASS")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())
