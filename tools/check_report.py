"""Check report for the Restoration-World goals (Done work items).

Read-only. Reads every .claude/done/work/<id>/contract.json and state.json in the
Restoration-World repo and prints one status line per goal, then the criteria detail.

Exit 0 only when every goal was read. Exit 1 when a contract is missing or unreadable,
a state.json is unreadable, --expect does not match, --baseline shows drift, or a
contract changed while the report ran. A goal that FAILED verification is reported,
not hidden, and does not make the report itself fail.

  python tools/check_report.py [--root <repo>] [--expect N] [--baseline <json>]
"""
import argparse
import hashlib
import json
import os
import stat
import sys


def repo_root():
    # The goals live in the main checkout, not in a worktree: the git common dir's parent.
    # Read from .git on disk, not by running git: donectl runs recipes with a system-only
    # PATH that has no git on it.
    d = os.path.dirname(os.path.abspath(__file__))
    while not os.path.exists(os.path.join(d, ".git")):
        if os.path.dirname(d) == d:
            raise FileNotFoundError("no .git above %s" % __file__)
        d = os.path.dirname(d)
    dot = os.path.join(d, ".git")
    if os.path.isdir(dot):
        return d
    with open(dot, encoding="utf-8") as f:
        gitdir = f.read().split("gitdir:", 1)[1].strip()
    gitdir = os.path.normpath(os.path.join(d, gitdir))
    with open(os.path.join(gitdir, "commondir"), encoding="utf-8") as f:
        common = os.path.normpath(os.path.join(gitdir, f.read().strip()))
    return os.path.dirname(common)


def sha256(path):
    with open(path, "rb") as f:
        return hashlib.sha256(f.read()).hexdigest()


def load(path):
    with open(path, "rb") as f:
        return json.loads(f.read().decode("utf-8"))


def load_hashed(path):
    # Parse and hash the same bytes, so a file swapped mid-read cannot pass.
    with open(path, "rb") as f:
        raw = f.read()
    return json.loads(raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()


def is_dir(path):
    # os.path.isdir hides permission errors as False; os.stat raises them.
    return stat.S_ISDIR(os.stat(path).st_mode)


def contract_hashes(work):
    out = {}
    for wid in sorted(os.listdir(work)):
        d = os.path.join(work, wid)
        if not is_dir(d):
            continue
        try:
            out[wid] = sha256(os.path.join(d, "contract.json"))
        except FileNotFoundError:
            continue  # the main loop reports the missing contract
    return out


def main(argv):
    ap = argparse.ArgumentParser()
    ap.add_argument("--root")
    ap.add_argument("--expect", type=int)
    ap.add_argument("--baseline")
    a = ap.parse_args(argv)

    try:
        root = a.root or repo_root()
    except (OSError, IndexError) as e:
        print("ERROR: repo root not found (%s: %s)" % (e.__class__.__name__, e))
        print("RESULT: FAIL")
        return 1
    work = os.path.join(root, ".claude", "done", "work")
    errors = []
    try:
        found = is_dir(work)
    except FileNotFoundError:
        found = False
    except OSError as e:
        print("ERROR: goal directory unreadable at %s (%s)" % (work, e.__class__.__name__))
        print("RESULT: FAIL")
        return 1
    if not found:
        print("ERROR: no goal directory at %s" % work)
        print("RESULT: FAIL")
        return 1

    try:
        before = contract_hashes(work)
    except OSError as e:
        print("ERROR: contract.json unreadable (%s)" % e.__class__.__name__)
        print("RESULT: FAIL")
        return 1
    active = set()
    try:
        active = set(load(os.path.join(root, ".claude", "done", "ACTIVE.json"))
                     .get("by_identity", {}).values())
    except (OSError, ValueError):
        pass

    goals = []
    for wid in sorted(os.listdir(work)):
        d = os.path.join(work, wid)
        try:
            if not is_dir(d):
                continue
        except OSError as e:
            errors.append("%s: goal directory unreadable (%s)" % (wid, e.__class__.__name__))
            continue
        try:
            c, digest = load_hashed(os.path.join(d, "contract.json"))
        except (OSError, ValueError) as e:
            errors.append("%s: contract.json unreadable (%s)" % (wid, e.__class__.__name__))
            continue
        if digest != before.get(wid):
            errors.append("%s: contract.json changed while the report ran" % wid)
        # F2: open directly; only a missing file means "no state", any other error fails.
        s = None
        try:
            s = load(os.path.join(d, "state.json"))
        except FileNotFoundError:
            pass
        except (OSError, ValueError) as e:
            errors.append("%s: state.json unreadable (%s)" % (wid, e.__class__.__name__))
        goals.append((wid, c, s, os.path.exists(os.path.join(d, "lock.json"))))

    superseded = {c.get("supersedes") for _, c, _, _ in goals if c.get("supersedes")}

    print("RESTORATION-WORLD CHECK REPORT")
    print("goals dir: %s" % work)
    print("goals read: %d" % len(goals))
    print()
    print("%-15s %-3s %-9s %-8s %-6s %-12s %-20s %s" % (
        "WORK ID", "V", "STATUS", "PROVEN", "LOCK", "VERIFIED", "UPDATED (UTC)", "GOAL"))
    tally = {}
    for wid, c, s, locked in goals:
        s = s or {}
        status = s.get("verification_status") or "NO STATE"
        tally[status] = tally.get(status, 0) + 1
        crit = c.get("criteria") or []
        matrix = {m.get("id"): m for m in (s.get("last_verify") or {}).get("matrix") or []}
        proven = sum(1 for k in crit if matrix.get(k.get("id"), {}).get("evidence") == "PROVEN")
        tags = []
        if wid in active:
            tags.append("ACTIVE")
        if wid in superseded:
            tags.append("SUPERSEDED")
        goal = " ".join((c.get("goal") or "(no goal text)").split())
        print("%-15s %-3s %-9s %-8s %-6s %-12s %-20s %s%s" % (
            wid, c.get("version", 1), status, "%d/%d" % (proven, len(crit)),
            "yes" if locked else "no", (s.get("verified_head") or "-")[:10],
            s.get("updated_at_utc") or "-", "[%s] " % ",".join(tags) if tags else "",
            goal[:90] + ("..." if len(goal) > 90 else "")))

    print()
    print("CRITERIA DETAIL")
    for wid, c, s, _ in goals:
        matrix = {m.get("id"): m for m in ((s or {}).get("last_verify") or {}).get("matrix") or []}
        for k in c.get("criteria") or []:
            m = matrix.get(k.get("id"))
            res = "%s exit=%s" % (m.get("evidence"), m.get("exit_code")) if m else "NOT RUN"
            text = " ".join((k.get("text") or k.get("statement") or "").split())
            print("  %s %-3s %-18s %s" % (wid, k.get("id"), res, text[:80]))

    print()
    print("SUMMARY: " + ", ".join("%s=%d" % kv for kv in sorted(tally.items())))

    if a.expect is not None and len(goals) != a.expect:
        errors.append("expected %d goals, read %d" % (a.expect, len(goals)))

    try:
        after = contract_hashes(work)
    except OSError as e:
        after = None
        errors.append("contract.json unreadable after the run (%s)" % e.__class__.__name__)
    if after is not None and after != before:
        errors.append("a contract.json changed while the report ran")

    if a.baseline and after is not None:
        base = None
        try:
            base = load(a.baseline)
        except (OSError, ValueError) as e:
            errors.append("baseline unreadable (%s)" % e.__class__.__name__)
        else:
            base = base.get("sha256") if isinstance(base, dict) else None
            if not (isinstance(base, dict) and base
                    and all(isinstance(v, str) for v in base.values())):
                errors.append("baseline has no sha256 map of contract hashes")
                base = None
        if base is not None:
            drift = sorted(k for k in set(base) | set(after) if base.get(k) != after.get(k))
            if drift:
                errors.append("contracts differ from baseline: %s" % ", ".join(drift))
            else:
                print("TEMPLATE CHECK: %d/%d contract.json files match the baseline" % (
                    len(after), len(base)))

    for e in errors:
        print("ERROR: " + e)
    print("RESULT: %s" % ("FAIL" if errors else "PASS"))
    return 1 if errors else 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
