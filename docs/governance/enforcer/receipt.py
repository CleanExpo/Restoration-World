"""Receipt verification. Used by ship.py (the only door) and make_receipt.py."""
import hmac
import math
import os
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402

MAX_AGE_SECONDS = 3600
CHECK_TIMEOUT_SECONDS = 300


def _state(root, r):
    """Receipt matches HEAD, tracked files are clean, and the review is intact, cleared, and OF this commit."""
    head = g.head_sha(root)
    if not head or r.get("head") != head:
        return False, "receipt is for a different commit than HEAD"
    rr = g.git(["for-each-ref", "--format=%(refname)", "refs/replace"], root)
    if rr.returncode != 0 or rr.stdout.strip():
        return False, "replacement refs exist (refs/replace); reviewed content could differ from shipped content"
    if g.tree_dirty(root):
        return False, "tracked files differ from HEAD (including hidden changes)"
    rv = r.get("review")
    if not isinstance(rv, dict) or not isinstance(rv.get("file"), str):
        return False, "receipt has no second-model review"
    rfile = os.path.join(root, rv["file"])
    if not g.inside(root, rfile) or not os.path.isfile(rfile):
        return False, "review file missing or outside the repository"
    if g.sha256_file(rfile) != str(rv.get("sha256", "")).upper():
        return False, "review file changed since the receipt was made"
    if not g.verdict_is_cleared(g.last_verdict(rfile)):
        return False, "last review verdict is not exactly CLEARED FOR USE"
    if g.last_stamp(rfile) != head:
        return False, "review was not stamped as a review of this commit (REVIEWED-HEAD)"
    return True, ""


def verify(root, now=None):
    """Return (ok, reason, head). head is the AUTHENTICATED commit from the signed receipt, not a fresh read of HEAD."""
    now = time.time() if now is None else now
    rp = os.path.join(root, ".claude", "gate-receipt.json")
    if not os.path.isfile(rp):
        return False, "no gate receipt (.claude/gate-receipt.json)", None
    try:
        r = g.strict_json_load(rp)
    except Exception as e:
        return False, f"receipt unreadable or malformed: {e}", None
    if not isinstance(r, dict):
        return False, "receipt is not an object", None
    key = g.load_key()
    if not key:
        return False, "no signing key; receipt cannot be authenticated", None
    sig = r.get("sig")
    if not isinstance(sig, str) or not hmac.compare_digest(sig, g.sign(r, key)):
        return False, "receipt signature does not verify", None
    created = r.get("created_at")
    if isinstance(created, bool) or not isinstance(created, (int, float)) or not math.isfinite(created):
        return False, "receipt has no valid timestamp", None
    age = now - created
    if age < 0 or age > MAX_AGE_SECONDS:
        return False, "receipt is stale or dated in the future", None
    ok, why = _state(root, r)
    if not ok:
        return False, why, None
    cmds = g.committed_checks(root)
    if not cmds:
        return False, f"no verification commands committed at HEAD ({g.CHECKS_REL})", None
    recorded = r.get("checks")
    if not isinstance(recorded, list) or [c.get("cmd") for c in recorded if isinstance(c, dict)] != cmds \
            or any(not isinstance(c, dict) or c.get("exit") != 0 for c in recorded):
        return False, "receipt's recorded checks do not match the committed checks or did not pass", None
    for cmd in cmds:
        try:
            p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True, timeout=CHECK_TIMEOUT_SECONDS)
        except subprocess.TimeoutExpired:
            return False, f"verification command timed out: {cmd}", None
        if p.returncode != 0:
            return False, f"verification command failed on re-run: {cmd}", None
    ok, why = _state(root, r)  # the checks themselves must not have changed what was approved
    if not ok:
        return False, "state changed while verification commands ran: " + why, None
    return True, "", r["head"]
