"""Fail if client/core/rw_types.gd was not generated from the current world.schema.json (stale types).
Usage: python tools/check_types.py [--schema <path to world.schema.json>]"""
import argparse
import hashlib
import os
import re
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DEFAULT_SCHEMA = r"D:\ug-wt-rw-service\apps\web\src\lib\restoration-world\schema\world.schema.json"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--schema", default=DEFAULT_SCHEMA)
    a = ap.parse_args()
    text = open(a.schema, encoding="utf-8").read().replace("\r\n", "\n")
    want = hashlib.sha256(text.encode("utf-8")).hexdigest()
    gd = open(os.path.join(ROOT, "client", "core", "rw_types.gd"), encoding="utf-8").read()
    m = re.search(r'const SCHEMA_SHA256 := "([0-9a-f]{64})"', gd)
    have = m.group(1) if m else None
    if have != want:
        print(f"STALE TYPES: rw_types.gd has {have}, schema is {want}. Regenerate with gen-gdscript.ts.")
        return 1
    print(f"TYPES CURRENT: {want}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
