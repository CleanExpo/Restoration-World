"""Texture provenance and budget check (Phase 5, UNI-2952).

Every file under client/assets/textures must be listed in textures-manifest.json. For each listed file:
the local md5 must equal the manifest md5 AND the md5 Poly Haven publishes live for that asset/map/1k/jpg;
the licence must be CC0 1.0; the source URL must be the polyhaven.org download URL. Total bytes must stay
under 2 GB (BRIEF: under 2 GB textures resident).

Exit 0 = every check passed. Exit 1 = a check failed. Exit 2 = a check could not run (network), which is
NOT a pass. Nothing here is a judgement about the images; it is a provenance ledger with teeth.
"""
import hashlib
import json
import os
import sys
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
TEX = os.path.join(ROOT, "client", "assets", "textures")
MANIFEST = os.path.join(TEX, "textures-manifest.json")
BUDGET = 2 * 1024 ** 3
API = "https://api.polyhaven.com/files/"


def md5(path):
    h = hashlib.md5()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()


def published(asset, cache):
    if asset not in cache:
        # Poly Haven's API answers 403 to Python's default User-Agent; identify the tool instead.
        req = urllib.request.Request(API + asset, headers={"User-Agent": "restoration-world-check-textures/1.0"})
        with urllib.request.urlopen(req, timeout=30) as r:
            cache[asset] = json.load(r)
    return cache[asset]


def main():
    problems, unproven = [], []
    with open(MANIFEST, encoding="utf-8") as f:
        manifest = json.load(f)
    listed = {e["file"]: e for e in manifest["files"]}
    on_disk = sorted(n for n in os.listdir(TEX) if n != os.path.basename(MANIFEST) and not n.endswith(".import"))
    for name in on_disk:
        if name not in listed:
            problems.append(f"{name}: on disk but not in the manifest (no source, no licence)")
    for name in listed:
        if name not in on_disk:
            problems.append(f"{name}: in the manifest but missing on disk")
    total = 0
    cache = {}
    for name, e in listed.items():
        path = os.path.join(TEX, name)
        if not os.path.exists(path):
            continue
        size = os.path.getsize(path)
        total += size
        if size != e["bytes"]:
            problems.append(f"{name}: size {size} != manifest {e['bytes']}")
        local = md5(path)
        if local != e["md5"]:
            problems.append(f"{name}: local md5 {local} != manifest {e['md5']}")
        if e.get("licence") != "CC0 1.0":
            problems.append(f"{name}: licence is {e.get('licence')!r}, not CC0 1.0")
        if not str(e.get("source", "")).startswith("https://dl.polyhaven.org/"):
            problems.append(f"{name}: source is not a polyhaven.org download URL")
        try:
            info = published(e["asset"], cache)
            pub = info[e["map"]]["1k"]["jpg"]
            if pub["md5"] != local:
                problems.append(f"{name}: publisher md5 {pub['md5']} != local {local}")
            if pub["url"] != e["source"]:
                problems.append(f"{name}: publisher URL {pub['url']} != manifest source")
        except Exception as ex:  # network or shape: cannot prove, so say so
            unproven.append(f"{name}: publisher check could not run ({type(ex).__name__}: {ex})")
    if total >= BUDGET:
        problems.append(f"textures total {total} bytes, budget {BUDGET}")
    print(f"TEXTURES: {len(listed)} listed, {len(on_disk)} on disk, {total} bytes (budget {BUDGET})")
    for p in problems:
        print("FAIL:", p)
    for u in unproven:
        print("UNPROVEN:", u)
    if problems:
        print("TEXTURE CHECK: FAIL")
        return 1
    if unproven:
        print("TEXTURE CHECK: UNPROVEN")
        return 2
    print("TEXTURE CHECK: PASS")
    return 0


if __name__ == "__main__":
    sys.exit(main())
