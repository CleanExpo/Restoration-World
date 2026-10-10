"""Shared helpers for the production gate (enforcer, Restoration World). Standard library only."""
import hashlib
import hmac
import json
import os
import re
import secrets
import subprocess

VERDICT_RE = re.compile(r"^\s*VERDICT:\s*(.*?)\s*$")
STAMP_RE = re.compile(r"^\s*REVIEWED-HEAD:\s*([0-9a-fA-F]{40})\s*$")
CHECKS_REL = "docs/governance/enforcer/checks.json"
PUSH_TARGET_REL = "docs/governance/enforcer/push-target.txt"
CLEARED_TEXT = "CLEARED FOR USE"


def git(args, cwd):
    # replacement refs let a commit "look like" other content locally while transfer sends the original; never honour them
    env = dict(os.environ, GIT_NO_REPLACE_OBJECTS="1")
    return subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True, env=env)


def repo_root(cwd):
    p = git(["rev-parse", "--show-toplevel"], cwd)
    return os.path.realpath(p.stdout.strip()) if p.returncode == 0 else None


def head_sha(root):
    p = git(["rev-parse", "HEAD"], root)
    return p.stdout.strip() if p.returncode == 0 else None


def tree_dirty(root):
    """True if tracked content differs from HEAD in any way git can be made to hide."""
    p = git(["status", "--porcelain", "--untracked-files=no", "--ignore-submodules=none"], root)
    if p.returncode != 0 or p.stdout.strip():
        return True
    lv = git(["ls-files", "-v"], root)
    if lv.returncode != 0:
        return True
    for line in lv.stdout.splitlines():
        # lowercase tag = assume-unchanged, S/s = skip-worktree: both hide edits from status
        if line and (line[0].islower() or line[0] == "S"):
            return True
    return False


def sha256_file(path):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest().upper()


def last_verdict(path):
    """Text of the LAST 'VERDICT:' line (may be empty), or None if there is none.
    Reviewers echo earlier files, so only the last line counts; an empty last line cancels earlier ones."""
    found = None
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            m = VERDICT_RE.match(line)
            if m:
                found = m.group(1)
    return found


def last_stamp(path):
    """The LAST 'REVIEWED-HEAD: <sha>' line, appended by run_review.py after the reviewer finishes."""
    found = None
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            m = STAMP_RE.match(line)
            if m:
                found = m.group(1).lower()
    return found


def verdict_is_cleared(text):
    """Exact match only. Any extra word (IF, EXCEPT, NOT, BLOCKING...) means not cleared."""
    return bool(text) and text.strip().upper() == CLEARED_TEXT


def inside(root, path):
    real = os.path.realpath(path)
    return real == root or real.startswith(root + os.sep)


def strict_json_load(path):
    def bad(c):
        raise ValueError("non-finite number " + c)
    with open(path, encoding="utf-8") as f:
        return json.load(f, parse_constant=bad)


def committed_text(root, rel):
    """File content as committed at HEAD (never the working tree)."""
    p = git(["show", "HEAD:" + rel], root)
    return p.stdout if p.returncode == 0 else None


def committed_checks(root):
    text = committed_text(root, CHECKS_REL)
    if text is None:
        return None
    try:
        cmds = json.loads(text)
    except ValueError:
        return None
    if not isinstance(cmds, list) or not cmds or not all(isinstance(c, str) and c.strip() for c in cmds):
        return None
    return cmds


def committed_push_targets(root):
    text = committed_text(root, PUSH_TARGET_REL)
    if text is None:
        return []
    return [ln.strip() for ln in text.splitlines() if ln.strip() and not ln.lstrip().startswith("#")]


def key_path():
    return os.environ.get("RW_GATE_KEY_FILE") or os.path.join(os.path.expanduser("~"), ".rw-gate", "key")


def load_key():
    try:
        with open(key_path(), "rb") as f:
            return f.read().strip() or None
    except OSError:
        return None


def ensure_key():
    k = load_key()
    if k:
        return k
    p = key_path()
    os.makedirs(os.path.dirname(p), exist_ok=True)
    k = secrets.token_hex(32).encode()
    with open(p, "wb") as f:
        f.write(k)
    return k


def sign(receipt, key):
    body = {k: v for k, v in receipt.items() if k != "sig"}
    data = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
    return hmac.new(key, data, hashlib.sha256).hexdigest()
