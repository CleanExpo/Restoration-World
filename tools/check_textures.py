"""Texture provenance and inventory check (Phase 5, UNI-2952).

Every file under client/assets/textures must be listed in textures-manifest.json. For each listed file:
  - local bytes, md5 AND sha256 must equal the manifest; the file name must be <asset>_<map>_1k.jpg for the
    entry's asset and map (Diffuse -> diff, nor_gl, arm), so an entry cannot describe a different map than it names;
  - licence must be CC0 1.0, authors non-empty, physical_size_m > 0, source the polyhaven.org download URL;
  - the md5 and URL Poly Haven publishes live (api.polyhaven.com/files/<asset>, map, 1k, jpg) must match.
Total bytes must stay under 2 GB; that is a source-file inventory total, not resident texture memory.

Exit 0 = every check passed. Exit 1 = a check failed. Exit 2 = the publisher check could not run (network), which
is NOT a pass. `--control` also plants in-memory defects (stray file, wrong md5, wrong sha256, missing authors,
asset/map mismatch, publisher md5 mismatch) and fails unless every one is caught.
"""
import copy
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
MAP_SUFFIX = {"Diffuse": "diff", "nor_gl": "nor_gl", "arm": "arm"}


def digests(raw):
    return hashlib.md5(raw).hexdigest(), hashlib.sha256(raw).hexdigest()


def fetch_published(asset):
    # Poly Haven's API answers 403 to Python's default User-Agent; identify the tool instead.
    req = urllib.request.Request(API + asset, headers={"User-Agent": "restoration-world-check-textures/1.0"})
    with urllib.request.urlopen(req, timeout=30) as r:
        return json.load(r)


def check(files, manifest, publisher):
    """files: {name: bytes}. publisher(asset) -> API dict or raises. Returns (problems, unproven, total_bytes)."""
    problems, unproven, total = [], [], 0
    listed = {e["file"]: e for e in manifest["files"]}
    for name in sorted(set(files) - set(listed)):
        problems.append(f"{name}: on disk but not in the manifest (no source, no licence)")
    for name in sorted(set(listed) - set(files)):
        problems.append(f"{name}: in the manifest but missing on disk")
    cache = {}
    for name, e in listed.items():
        if name not in files:
            continue
        raw = files[name]
        total += len(raw)
        if len(raw) != e.get("bytes"):
            problems.append(f"{name}: size {len(raw)} != manifest {e.get('bytes')}")
        md5, sha = digests(raw)
        if md5 != e.get("md5"):
            problems.append(f"{name}: local md5 {md5} != manifest {e.get('md5')}")
        if sha != e.get("sha256"):
            problems.append(f"{name}: local sha256 {sha[:12]} != manifest {str(e.get('sha256'))[:12]}")
        suffix = MAP_SUFFIX.get(e.get("map"))
        if suffix is None or name != f"{e.get('asset')}_{suffix}_1k.jpg":
            problems.append(f"{name}: name does not match asset {e.get('asset')!r} map {e.get('map')!r}")
        if e.get("licence") != "CC0 1.0":
            problems.append(f"{name}: licence is {e.get('licence')!r}, not CC0 1.0")
        if not str(e.get("authors", "")).strip():
            problems.append(f"{name}: no authors recorded")
        if not (isinstance(e.get("physical_size_m"), (int, float)) and e["physical_size_m"] > 0):
            problems.append(f"{name}: physical_size_m missing or not positive")
        if not str(e.get("source", "")).startswith("https://dl.polyhaven.org/"):
            problems.append(f"{name}: source is not a polyhaven.org download URL")
        try:
            if e["asset"] not in cache:
                cache[e["asset"]] = publisher(e["asset"])
            pub = cache[e["asset"]][e["map"]]["1k"]["jpg"]
            if pub["md5"] != md5:
                problems.append(f"{name}: publisher md5 {pub['md5']} != local {md5}")
            if pub["url"] != e.get("source"):
                problems.append(f"{name}: publisher URL {pub['url']} != manifest source")
        except Exception as ex:  # network or shape: cannot prove, so say so
            unproven.append(f"{name}: publisher check could not run ({type(ex).__name__}: {ex})")
    if total >= BUDGET:
        problems.append(f"textures total {total} bytes >= inventory ceiling {BUDGET}")
    return problems, unproven, total


def controls(files, manifest, publisher):
    """Each control plants one defect in memory and must produce the named finding."""
    out = []
    first = manifest["files"][0]["file"]

    def run(label, f, m, pub, needle):
        pr, _, _ = check(f, m, pub)
        out.append((label, any(needle in x for x in pr)))

    run("stray file", {**files, "stray.jpg": b"x"}, manifest, publisher, "stray.jpg: on disk but not in the manifest")
    m = copy.deepcopy(manifest); m["files"][0]["md5"] = "0" * 32
    run("wrong md5", files, m, publisher, "local md5")
    m = copy.deepcopy(manifest); m["files"][0]["sha256"] = "0" * 64
    run("wrong sha256", files, m, publisher, "local sha256")
    m = copy.deepcopy(manifest); m["files"][0]["authors"] = ""
    run("missing authors", files, m, publisher, "no authors")
    m = copy.deepcopy(manifest); m["files"][0]["map"] = "arm" if m["files"][0]["map"] != "arm" else "Diffuse"
    run("asset/map mismatch", files, m, publisher, "does not match asset")

    def bad_publisher(asset):
        d = copy.deepcopy(publisher(asset))
        for mp in d.values():
            if isinstance(mp, dict) and isinstance(mp.get("1k"), dict) and "jpg" in mp["1k"]:
                mp["1k"]["jpg"]["md5"] = "f" * 32
        return d
    run("publisher md5 mismatch", files, manifest, bad_publisher, "publisher md5")
    return out


def main():
    control = "--control" in sys.argv[1:]
    with open(MANIFEST, encoding="utf-8") as f:
        manifest = json.load(f)
    files = {n: open(os.path.join(TEX, n), "rb").read() for n in os.listdir(TEX)
             if n != os.path.basename(MANIFEST) and not n.endswith(".import")}
    cache = {}

    def publisher(asset):
        if asset not in cache:
            cache[asset] = fetch_published(asset)
        return cache[asset]

    problems, unproven, total = check(files, manifest, publisher)
    print(f"TEXTURES: {len(manifest['files'])} listed, {len(files)} on disk, {total} bytes of source files (inventory ceiling {BUDGET})")
    if control:
        # controls use the already-fetched publisher data when available, so they do not depend on the network
        def offline(asset):
            if asset in cache:
                return cache[asset]
            raise RuntimeError("publisher data unavailable")
        for label, caught in controls(files, manifest, offline):
            print(f"control {label}: {'caught' if caught else 'MISSED'}")
            if not caught:
                problems.append(f"control not caught: {label}")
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
