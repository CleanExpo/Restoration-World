#!/usr/bin/env python3
"""Run the cross-vendor reviewer on the current commit and stamp the output as a review OF that commit.

Usage: run_review.py --out receipts/roundN-codex.md
Refuses to stamp if tracked files are dirty, HEAD moved while the reviewer ran, or the reviewer did not exit 0, so a
review of one commit cannot be reused for another. The reviewer's own words are never edited; only a trailing stamp
line is appended. The prompt is fixed and the reviewer runs without a shell, so no argument can inject a verdict
(gate review of 80ad87d, finding P1-REVIEW-SHELL-INJECTION).
"""
import argparse
import os
import shutil
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402

PROMPT = "docs/governance/enforcer/REVIEW-PROMPT.md"


def default_cmd():
    exe = shutil.which("codex")
    if not exe:
        raise SystemExit("run_review: codex is not on PATH")
    return [exe, "exec", "--skip-git-repo-check", "--sandbox", "read-only", f"Read {PROMPT} and follow it exactly."]


def run(root, out_rel, cmd=None):
    if g.tree_dirty(root):
        raise SystemExit("run_review: tracked files are dirty; commit first so the review is of a real commit")
    head = g.head_sha(root)
    out = os.path.join(root, out_rel)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, "wb") as f:
        r = subprocess.run(cmd or default_cmd(), shell=False, cwd=root, stdin=subprocess.DEVNULL, stdout=f,
                           stderr=subprocess.STDOUT)
    if r.returncode != 0:
        raise SystemExit(f"run_review: the reviewer exited {r.returncode}; not stamping")
    if g.head_sha(root) != head or g.tree_dirty(root):
        raise SystemExit("run_review: HEAD or tracked files changed while the reviewer ran; not stamping")
    with open(out, "a", encoding="utf-8") as f:
        f.write(f"\nREVIEWED-HEAD: {head}\n")
    return head


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    # No --cmd or --prompt on the command line: an agent must not be able to swap the cross-vendor reviewer for `echo`
    # or hand it a prompt that prints a verdict.
    a = ap.parse_args()
    if os.path.normpath(a.out).replace("\\", "/").split("/")[0] != "receipts":
        raise SystemExit("run_review: --out must be inside receipts/")
    root = g.repo_root(os.getcwd())
    if not root:
        raise SystemExit("run_review: run inside the repository")
    print("stamped", run(root, a.out))
    return 0


if __name__ == "__main__":
    sys.exit(main())
