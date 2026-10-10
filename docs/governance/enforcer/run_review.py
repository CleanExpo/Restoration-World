#!/usr/bin/env python3
"""Run the cross-vendor reviewer on the current commit and stamp the output as a review OF that commit.

Usage: run_review.py --out receipts/roundN-codex.md [--prompt docs/governance/enforcer/REVIEW-PROMPT.md] [--cmd "<reviewer command>"]
Refuses to stamp if tracked files are dirty or HEAD moved while the reviewer ran, so a review of one commit
cannot be reused for another. The reviewer's own words are never edited; only a trailing stamp line is appended.
"""
import argparse
import os
import subprocess
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402

DEFAULT_CMD = 'codex exec --skip-git-repo-check --sandbox read-only "Read {prompt} and follow it exactly."'


def run(root, out_rel, prompt_rel, cmd_template=None):
    if g.tree_dirty(root):
        raise SystemExit("run_review: tracked files are dirty; commit first so the review is of a real commit")
    head = g.head_sha(root)
    cmd = (cmd_template or DEFAULT_CMD).replace("{prompt}", prompt_rel)
    out = os.path.join(root, out_rel)
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, "wb") as f:
        subprocess.run(cmd, shell=True, cwd=root, stdin=subprocess.DEVNULL, stdout=f, stderr=subprocess.STDOUT)
    if g.head_sha(root) != head or g.tree_dirty(root):
        raise SystemExit("run_review: HEAD or tracked files changed while the reviewer ran; not stamping")
    with open(out, "a", encoding="utf-8") as f:
        f.write(f"\nREVIEWED-HEAD: {head}\n")
    return head


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    ap.add_argument("--prompt", default="docs/governance/enforcer/REVIEW-PROMPT.md")
    # No --cmd on the command line: an agent must not be able to swap the cross-vendor reviewer for `echo`.
    a = ap.parse_args()
    if os.path.normpath(a.out).replace("\\", "/").split("/")[0] != "receipts":
        raise SystemExit("run_review: --out must be inside receipts/")
    root = g.repo_root(os.getcwd())
    if not root:
        raise SystemExit("run_review: run inside the repository")
    print("stamped", run(root, a.out, a.prompt))
    return 0


if __name__ == "__main__":
    sys.exit(main())
