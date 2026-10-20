#!/usr/bin/env python3
"""Write a signed .claude/gate-receipt.json for the current HEAD.

Usage: make_receipt.py --review receipts/roundN-codex.md
Verification commands come from docs/governance/enforcer/checks.json AS COMMITTED AT HEAD; each is run and its real exit
code recorded. The review must be stamped (by run_review.py) as a review of exactly this HEAD. The receipt is signed with
the local gate key. ship.py re-runs the same commands itself. This script never edits a review or a verdict.
"""
import argparse
import json
import os
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402


def make(root, review_rel, now=None):
    head = g.head_sha(root)
    if not head:
        raise SystemExit("make_receipt: no HEAD commit")
    commands = g.committed_checks(root)
    if not commands:
        raise SystemExit(f"make_receipt: no verification commands committed at HEAD ({g.CHECKS_REL})")
    rfile = os.path.join(root, review_rel)
    if not g.inside(root, rfile) or not os.path.isfile(rfile):
        raise SystemExit("make_receipt: review file missing or outside the repository")
    if g.last_stamp(rfile) != head:
        raise SystemExit("make_receipt: the review is not stamped as a review of this commit; run run_review.py")
    results = []
    for cmd in commands:
        p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True)
        results.append({"cmd": cmd, "exit": p.returncode})
    rec = {
        "head": head,
        "created_at": time.time() if now is None else now,
        "checks": results,
        "review": {
            "file": review_rel.replace("\\", "/"),
            "sha256": g.sha256_file(rfile),
            "verdict": g.last_verdict(rfile),
        },
    }
    rec["sig"] = g.sign(rec, g.ensure_key())
    out = os.path.join(root, ".claude", "gate-receipt.json")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, "w", encoding="utf-8") as f:
        json.dump(rec, f, indent=2)
    return rec


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--review", required=True)
    a = ap.parse_args()
    root = g.repo_root(os.getcwd())
    if not root:
        raise SystemExit("make_receipt: run inside the repository")
    print(json.dumps(make(root, a.review), indent=2))
    return 0


if __name__ == "__main__":
    sys.exit(main())
