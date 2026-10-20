"""Fail if client/core/rw_types.gd differs in ANY byte (line endings aside) from what the generator produces
now from world.schema.json and the service constants. Comparing the whole file, not just the embedded
schema hash, catches a hand-edited value even when the hash line is untouched (review P1 finding 4).

Usage: python tools/check_types.py [--service-dir "D:\\Restoration World\\rw-service"]"""
import argparse
import os
import subprocess
import sys
import tempfile

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import run_harness  # noqa: E402  (tool_env: node on PATH under the done gate)


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\Restoration World\rw-service")
    ap.add_argument("--types", default=os.path.join(ROOT, "client", "core", "rw_types.gd"),
                    help="file to check (the control run points this at a edited copy)")
    a = ap.parse_args()
    web = os.path.join(a.service_dir, "apps", "web")
    fd, fresh = tempfile.mkstemp(suffix=".gd")
    os.close(fd)
    try:
        r = subprocess.run([os.path.join(web, "node_modules", ".bin", "tsx.cmd"), "src/lib/restoration-world/schema/gen-gdscript.ts", fresh],
                           cwd=web, capture_output=True, text=True, timeout=120, env=run_harness.tool_env())
        if r.returncode != 0:
            print("GENERATOR FAILED:", r.stderr[-1000:])
            return 1
        want = open(fresh, encoding="utf-8").read().replace("\r\n", "\n")
    finally:
        os.remove(fresh)
    have = open(a.types, encoding="utf-8").read().replace("\r\n", "\n")
    if have != want:
        for i, (x, y) in enumerate(zip(have.splitlines(), want.splitlines()), 1):
            if x != y:
                print(f"STALE TYPES at line {i}:\n  have: {x}\n  want: {y}")
                break
        else:
            print("STALE TYPES: line count differs")
        return 1
    print("TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte")
    return 0


if __name__ == "__main__":
    sys.exit(main())
