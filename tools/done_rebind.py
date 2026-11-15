"""Rebuild this worktree's Done binding: python tools/done_rebind.py

.claude/done/ACTIVE.json maps "<branch>@<this machine's git folder>" to a work id. It is local state and not in git
(UNI-3416). When git deletes it (merging the change that untracked it), the Done gate reads ABSENT for this branch.
This tool puts the one entry back for the CURRENT branch and worktree only, and only from a contract that names this
exact identity in its own identity_key:

- it uses donectl.py's own identity(), identity_key() and _bind_active(), so the key and the write (atomic, refusing a
  file that does not parse) are the harness's, not a copy;
- 0 matching contracts: exit 1, binds nothing (run donectl start);
- more than 1 matching contract that is not superseded by another match: exit 1, binds nothing, lists them;
- an existing entry for this identity that names a different work id: exit 1, never overwritten.

A contract locked on another machine or in another worktree names another identity, so it is never bound here; the
harness itself refuses such a lock (donectl status: "this lock was agreed for ..., not ...").
donectl.py is found at %USERPROFILE%/.claude/skills/done-harness/scripts/donectl.py, or at the path in DONECTL.
"""
import importlib.util
import json
import os
import sys


def load_donectl():
    path = os.environ.get("DONECTL") or os.path.join(os.path.expanduser("~"), ".claude", "skills", "done-harness",
                                                     "scripts", "donectl.py")
    if not os.path.isfile(path):
        sys.exit(f"done_rebind: donectl.py not found at {path}; set DONECTL")
    spec = importlib.util.spec_from_file_location("donectl", path)
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    for name in ("identity", "identity_key", "done_root", "_bind_active", "_read_json"):
        if not hasattr(mod, name):
            sys.exit(f"done_rebind: {path} has no {name}(); this tool needs updating for that harness version")
    return mod


def main():
    d = load_donectl()
    ident = d.identity()
    root = d.done_root(ident)
    if not root or not os.path.isdir(os.path.join(root, "work")):
        print("done_rebind: no .claude/done/work folder at the git root")
        return 1
    key = d.identity_key(ident)
    matches = {}
    for wid in sorted(os.listdir(os.path.join(root, "work"))):
        c = d._read_json(os.path.join(root, "work", wid, "contract.json"))
        if isinstance(c, dict) and c.get("identity_key") == key:
            matches[wid] = c
    superseded = {c.get("supersedes") for c in matches.values() if c.get("supersedes")}
    live = sorted(w for w in matches if w not in superseded)
    current = (d._read_json(os.path.join(root, "ACTIVE.json")) or {}).get("by_identity", {}).get(key)
    print(f"done_rebind: identity {key}")
    if not live:
        print("done_rebind: no contract names this identity; nothing bound (run donectl start)")
        return 1
    if len(live) > 1:
        print(f"done_rebind: {len(live)} contracts name this identity and none supersedes the others: {live}; "
              "nothing bound")
        return 1
    wid = live[0]
    if current == wid:
        print(f"done_rebind: already bound to {wid}")
        return 0
    if current:
        print(f"done_rebind: already bound to {current}, not {wid}; refusing to overwrite")
        return 1
    d._bind_active(root, ident, wid)
    print(f"done_rebind: bound to {wid}")
    print(json.dumps({"identity_key": key, "work_id": wid}))
    return 0


if __name__ == "__main__":
    sys.exit(main())
