"""Download Poly Haven CC0 models (1k glTF with its .bin and textures) into client/assets/props/<asset>/ and list them
in client/assets/props/props-manifest.json: per file the publisher URL, bytes, md5 (checked against the publisher) and
sha256; per model the authors, licence and the publisher's polycount and dimensions. Demo slice item 2b (founder
approved CC0 libraries for the demo, 19/10/2026).

Usage: python tools/fetch_props.py <asset> [<asset> ...]
"""
import hashlib
import json
import sys
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PROPS = ROOT / "client/assets/props"
MANIFEST = PROPS / "props-manifest.json"
UA = {"User-Agent": "restoration-world-check-textures/1.0"}
FOUNDER_OK = "yes (CC0 libraries for the demo slice, founder, 19/10/2026)"


def get(url):
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=60) as r:
        return r.read()


def fetch(url, md5, dest):
    raw = get(url)
    got = hashlib.md5(raw).hexdigest()
    if got != md5:
        sys.exit(f"md5 mismatch for {url}: got {got}, publisher {md5}")
    dest.parent.mkdir(parents=True, exist_ok=True)
    dest.write_bytes(raw)
    return {"file": dest.relative_to(PROPS).as_posix(), "source": url, "bytes": len(raw), "md5": md5,
            "sha256": hashlib.sha256(raw).hexdigest()}


def main(assets):
    manifest = json.loads(MANIFEST.read_text(encoding="utf-8")) if MANIFEST.exists() else {"models": []}
    for asset in assets:
        info = json.loads(get(f"https://api.polyhaven.com/info/{asset}"))
        gltf = json.loads(get(f"https://api.polyhaven.com/files/{asset}"))["gltf"]["1k"]["gltf"]
        files = [fetch(gltf["url"], gltf["md5"], PROPS / asset / gltf["url"].rsplit("/", 1)[1])]
        for rel, f in sorted(gltf.get("include", {}).items()):
            files.append(fetch(f["url"], f["md5"], PROPS / asset / rel))
        entry = {"asset": asset, "gltf": files[0]["file"], "page": f"https://polyhaven.com/a/{asset}",
                 "authors": ", ".join(f"{k} ({v})" for k, v in info["authors"].items()), "licence": "CC0 1.0",
                 "polycount": info.get("polycount"), "dimensions_mm": info.get("dimensions"),
                 "founder_ok": FOUNDER_OK, "files": files}
        manifest["models"] = [m for m in manifest["models"] if m["asset"] != asset] + [entry]
        print(asset, len(files), "files", sum(f["bytes"] for f in files), "bytes")
    manifest["models"].sort(key=lambda m: m["asset"])
    MANIFEST.write_text(json.dumps(manifest, indent=2, ensure_ascii=False) + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    if len(sys.argv) < 2:
        sys.exit(__doc__)
    main(sys.argv[1:])
