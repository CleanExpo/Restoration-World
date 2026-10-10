#!/usr/bin/env python3
"""The only door for pushes. Usage: python docs/governance/enforcer/ship.py push --remote origin --branch main

Pushes exactly the commit named in the SIGNED receipt (full SHA) to the named branch, at the one verified push URL, and
nothing else: no refspecs, aliases, directories, remote-name groups, tags, submodules, hooks or replacement refs from the
caller or from local configuration. Exit 2 = refused, reason on stderr.
"""
import argparse
import os
import re
import shutil
import subprocess
import sys
import tempfile

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402
import receipt  # noqa: E402

NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._/-]*$")


def refuse(msg):
    sys.stderr.write(f"ship: REFUSED: {msg}\n")
    return 2


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument("action", choices=["push"])
    ap.add_argument("--remote", required=True)
    ap.add_argument("--branch", required=True)
    a = ap.parse_args(argv)
    if not NAME_RE.match(a.remote) or not NAME_RE.match(a.branch) or ".." in a.branch:
        return refuse("remote or branch name is not acceptable")
    root = g.repo_root(os.getcwd())
    if not root:
        return refuse("not inside a git repository")
    ok, why, head = receipt.verify(root)
    if not ok:
        return refuse(why)
    if not re.fullmatch(r"[0-9a-f]{40}", head or ""):
        return refuse("receipt does not carry a full commit SHA")
    targets = g.committed_push_targets(root)
    if not targets:
        return refuse(f"no push targets committed at HEAD ({g.PUSH_TARGET_REL})")
    p = g.git(["remote", "get-url", "--all", "--push", a.remote], root)
    urls = [u.strip() for u in p.stdout.splitlines() if u.strip()]
    if p.returncode != 0 or not urls:
        return refuse(f"remote '{a.remote}' not found")
    if len(urls) != 1:
        return refuse("the remote must have exactly one push URL")
    url = urls[0]
    if not any(re.fullmatch(t, url) for t in targets):
        return refuse(f"remote URL '{url}' is not an approved push target")
    empty_hooks = tempfile.mkdtemp(prefix="rw-nohooks-")
    try:
        cmd = ["git", "-c", f"core.hooksPath={empty_hooks}", "-c", "push.followTags=false", "-c", "push.default=nothing",
               "push", "--no-follow-tags", "--recurse-submodules=no", url, f"{head}:refs/heads/{a.branch}"]
        env = dict(os.environ, GIT_NO_REPLACE_OBJECTS="1")
        return subprocess.run(cmd, cwd=root, env=env).returncode
    finally:
        shutil.rmtree(empty_hooks, ignore_errors=True)


if __name__ == "__main__":
    sys.exit(main())
