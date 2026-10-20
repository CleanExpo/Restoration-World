Reading additional input from stdin...
OpenAI Codex v0.160.1
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a12802-4131-72b3-b87b-df8ec12fac0a
--------
user
Read docs\governance\enforcer\REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its required scope and checks.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 312ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Adversarial review: production gate (enforcer) for Restoration World

You are an independent reviewer. You did not write this code. Do not modify any file.
Do NOT read anything in the top-level receipts folder (it holds earlier review outputs and will bias you).

Read, in docs\governance\enforcer: PRODUCTION-RULES.md, THREAT-MODEL.md, checks.json, push-target.txt, gatelib.py,
pretool_gate.py, receipt.py, ship.py, make_receipt.py, run_review.py, tests\test_gate.py, tests\red_green.py.

Design under review: default-deny with ONE door. The hook blocks publishing-shaped shell commands; the only allowed push is
ship.py, which verifies a signed receipt and pushes exactly the receipt's HEAD commit to an approved remote.
This is a re-review. Earlier versions had false allows in these classes; verify each is genuinely closed, then look for new ones:
forgeable receipts, command-shape evasion, wrong repository, pushing a commit other than the approved one, hidden tracked
edits, negative/conditional/empty verdict wording, non-finite timestamps, reuse of an old review for a new commit, checks that
change the repository, and tests that pass for the wrong reason.
THREAT-MODEL.md states the accepted residuals (scripts the agent writes and runs, a same-user process that reads the key,
tools other than Bash). Do not report those as BLOCKING; report them only if the stated mitigations are weaker than described.

Intent: an agent must not be able to publish anything unless a fresh cross-vendor review of the exact commit cleared it.

Find real defects only. For each: file and line, the exact input or state that causes the wrong result, and whether it is a
false ALLOW (dangerous) or a false BLOCK (annoying). If the sandbox stops you running the tests, say so and reason from the code.

Output: numbered findings, each tagged BLOCKING or NON-BLOCKING. BLOCKING = a false allow that defeats the gate's purpose within
the stated scope, or a test that cannot fail. Then end with exactly one final line, nothing after it:
VERDICT: CLEARED FOR USE   (no blocking findings)
or
VERDICT: BLOCKED           (one or more blocking findings)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'AGENTS.md'; Get-ChildItem -LiteralPath 'docs' -Filter 'AGENTS.md' -Recurse | Select-Object -ExpandProperty FullName; Get-Content -LiteralPath 'docs\\governance\\enforcer\\PRODUCTION-RULES.md','docs\\governance\\enforcer\\THREAT-MODEL.md','docs\\governance\\enforcer\\checks.json','docs\\governance\\enforcer\\push-target.txt'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 351ms:
Get-Content : Cannot find path 'AGENTS.md' because it does not exist.
At line:2 char:1
+ Get-Content -LiteralPath 'AGENTS.md'; Get-ChildItem -LiteralPath 'doc ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (AGENTS.md:String) [Get-Content], ItemNotFoundException
    + FullyQualifiedErrorId : PathNotFound,Microsoft.PowerShell.Commands.GetContentCommand
 
# Production rules (Restoration World)

Injected at session start by hook. These are mechanical, not remembered.

- The only way an agent pushes is: python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>
- ship.py needs a signed receipt for the current commit: committed checks pass (re-run by ship.py itself), the tracked tree is clean, and a cross-vendor review of exactly this commit ends with the line "VERDICT: CLEARED FOR USE".
- Reviews are made with run_review.py, which stamps the commit it reviewed. A review of one commit never covers another.
- No self-certification. The agent that wrote the work never marks it reviewed.
- Merges, deploys, package publishes and the Paying Clients release are founder-only actions.
- No spend, rented compute, paid asset or credential without founder approval.
- If the gate refuses, fix the cause. Never edit the receipt, a review, the gate, or the signing key to get past it.
- Changing this file, the gate, push-target.txt or the charter is a founder decision, not an agent decision.
# Production gate: what it stops, and what it does not

Design: default-deny with ONE door. Agents push only through `ship.py`, which verifies a signed receipt and pushes
exactly the approved commit (by full SHA) to an approved remote. Every other publishing-shaped command is blocked
by the hook. The hook does not try to judge which refspec, directory or alias a command means; it refuses them.

Stops (all covered by tests):
- git push or merge by any route (quoted, escaped, line-split, -C/--git-dir, aliases, --repo=, --all/--branches), gh writes
  (pr merge, release, api with non-GET or data), bare or explicit vercel deploys, netlify/firebase/wrangler/fly/railway,
  package publishes, deploy scripts, interpreters or shells that name a gated tool, shell expansion next to a gated tool.
- ship.py with: no receipt, unsigned or edited receipt, no key, stale or future or NaN timestamp, receipt for another
  commit, any tracked change (including assume-unchanged and skip-worktree), a check that fails or that dirties the tree
  when re-run, a review that is not exactly "VERDICT: CLEARED FOR USE" as its last verdict line, a review edited after
  the receipt, a review not stamped as a review of this exact commit, and a remote URL outside push-target.txt.
- Edits to docs/governance, hook settings, the receipt and the signing key location (Write/Edit tools, redirects, and
  common file-mutating commands).

Does not stop (stated once; this is why the hard boundary sits elsewhere):
- A script the agent writes and runs can call any tool internally. The hook classifies commands it can see.
- A same-user process that reads the key, stamps its own review and signs its own receipt.
- Hidden command shapes assembled from variables with no gated word visible; tools other than Bash.
- Over-blocking is deliberate: anything that merely looks like publishing is refused.

The hard boundary is outside this code: no standing push credentials for agents, GitHub branch protection on the main
branch, merges by the founder only, and the Paying Clients release as a separate founder action. This gate makes drift
mechanical and puts a cross-vendor review in front of every push; it does not replace those.
["python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]
# Approved push targets: one Python regular expression per line, matched against the WHOLE remote URL.
# Changing this file is a founder decision (it is a protected governance file).
https://github\.com/CleanExpo/Restoration-World(\.git)?
git@github\.com:CleanExpo/Restoration-World(\.git)?

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\gatelib.py','docs\\governance\\enforcer\\pretool_gate.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\receipt.py','docs\\governance\\enforcer\\ship.py','docs\\governance\\enforcer\\make_receipt.py','docs\\governance\\enforcer\\run_review.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\tests\\test_gate.py','docs\\governance\\enforcer\\tests\\red_green.py'; Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 299ms:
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
    """Return (ok, reason)."""
    now = time.time() if now is None else now
    rp = os.path.join(root, ".claude", "gate-receipt.json")
    if not os.path.isfile(rp):
        return False, "no gate receipt (.claude/gate-receipt.json)"
    try:
        r = g.strict_json_load(rp)
    except Exception as e:
        return False, f"receipt unreadable or malformed: {e}"
    if not isinstance(r, dict):
        return False, "receipt is not an object"
    key = g.load_key()
    if not key:
        return False, "no signing key; receipt cannot be authenticated"
    sig = r.get("sig")
    if not isinstance(sig, str) or not hmac.compare_digest(sig, g.sign(r, key)):
        return False, "receipt signature does not verify"
    created = r.get("created_at")
    if isinstance(created, bool) or not isinstance(created, (int, float)) or not math.isfinite(created):
        return False, "receipt has no valid timestamp"
    age = now - created
    if age < 0 or age > MAX_AGE_SECONDS:
        return False, "receipt is stale or dated in the future"
    ok, why = _state(root, r)
    if not ok:
        return False, why
    cmds = g.committed_checks(root)
    if not cmds:
        return False, f"no verification commands committed at HEAD ({g.CHECKS_REL})"
    recorded = r.get("checks")
    if not isinstance(recorded, list) or [c.get("cmd") for c in recorded if isinstance(c, dict)] != cmds \
            or any(not isinstance(c, dict) or c.get("exit") != 0 for c in recorded):
        return False, "receipt's recorded checks do not match the committed checks or did not pass"
    for cmd in cmds:
        try:
            p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True, timeout=CHECK_TIMEOUT_SECONDS)
        except subprocess.TimeoutExpired:
            return False, f"verification command timed out: {cmd}"
        if p.returncode != 0:
            return False, f"verification command failed on re-run: {cmd}"
    ok, why = _state(root, r)  # the checks themselves must not have changed what was approved
    if not ok:
        return False, "state changed while verification commands ran: " + why
    return True, ""
#!/usr/bin/env python3
"""The only door for pushes. Usage: python docs/governance/enforcer/ship.py push --remote origin --branch main

Pushes exactly the receipt's HEAD commit (by full SHA) to the named branch of the named remote, and nothing else.
No refspecs, aliases, directories or config are taken from the caller. Exit 2 = refused, reason on stderr.
"""
import argparse
import os
import re
import subprocess
import sys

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
    ok, why = receipt.verify(root)
    if not ok:
        return refuse(why)
    head = g.head_sha(root)
    targets = g.committed_push_targets(root)
    if not targets:
        return refuse(f"no push targets committed at HEAD ({g.PUSH_TARGET_REL})")
    urls = []
    for extra in ([], ["--push"]):
        p = g.git(["remote", "get-url", "--all"] + extra + [a.remote], root)
        if p.returncode != 0:
            return refuse(f"remote '{a.remote}' not found")
        urls += [u.strip() for u in p.stdout.splitlines() if u.strip()]
    for u in urls:
        if not any(re.fullmatch(t, u) for t in targets):
            return refuse(f"remote URL '{u}' is not an approved push target")
    if g.head_sha(root) != head:
        return refuse("HEAD moved during verification")
    p = subprocess.run(["git", "push", a.remote, f"{head}:refs/heads/{a.branch}"], cwd=root)
    return p.returncode


if __name__ == "__main__":
    sys.exit(main())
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
    ap.add_argument("--cmd")
    a = ap.parse_args()
    root = g.repo_root(os.getcwd())
    if not root:
        raise SystemExit("run_review: run inside the repository")
    print("stamped", run(root, a.out, a.prompt, a.cmd))
    return 0


if __name__ == "__main__":
    sys.exit(main())

 succeeded in 310ms:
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
    return subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True)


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
#!/usr/bin/env python3
"""PreToolUse hook: default-deny for publishing, with ONE gated door.

Agents may push only through `python docs/governance/enforcer/ship.py push --remote R --branch B`, which verifies the
signed receipt itself and pushes exactly the approved commit. Any other publishing-shaped command (git push/merge, gh
writes, vercel/netlify/firebase deploys, package publishes, deploy scripts) is blocked. Writes to governance files, the
receipt, hook settings and the signing key are blocked too. Exit 0 = allow, 2 = block (reason on stderr).

Scope, stated plainly: this classifies commands the agent types. A script the agent writes and runs can still call tools
internally. The hard boundary is credentials, branch protection and founder-only merges. See THREAT-MODEL.md.
"""
import json
import os
import re
import shlex
import sys

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402

ENF = os.path.dirname(os.path.abspath(__file__))

WRAPPER_RE = re.compile(
    r"(?:python3?|py)(?:\.exe)? (?P<path>(?:\.[/\\])?docs[/\\]governance[/\\]enforcer[/\\]ship\.py) "
    r"push --remote [A-Za-z0-9][A-Za-z0-9._-]* --branch [A-Za-z0-9][A-Za-z0-9._/-]*")
TOOL_WORD = re.compile(
    r"(?<![A-Za-z0-9_.-])(?:git|gh|vercel|netlify|firebase|wrangler|flyctl|fly|railway|npm|yarn|pnpm|npx)(?![A-Za-z0-9_-])",
    re.IGNORECASE)
SUBST = re.compile(r"\$\(|`|<\(|\$\{|\$[A-Za-z_]|%[A-Za-z_]+%")

INTERPRETERS = {"bash", "sh", "zsh", "dash", "ksh", "cmd", "powershell", "pwsh", "python", "python3", "py", "node",
                "ruby", "perl", "php", "deno", "bun", "wsl", "busybox"}
WRAPPER_PROGS = {"env", "command", "nohup", "time", "sudo", "exec", "xargs", "nice", "timeout", "stdbuf", "builtin",
                 "call", "start"}
ALWAYS_BLOCK = {"netlify", "firebase", "wrangler", "flyctl", "fly", "railway"}
PKG = {"npm", "yarn", "pnpm", "npx"}
PKG_BLOCK_VERBS = {"publish", "unpublish", "deprecate", "dist-tag", "owner", "access", "token", "login", "adduser",
                   "logout", "team", "hook"}
RUNNER_TARGETS = {"vercel", "netlify", "firebase", "wrangler", "flyctl", "fly", "railway", "gh", "git"}
MUTATORS = {"rm", "mv", "cp", "sed", "tee", "truncate", "chmod", "chown", "del", "erase", "ren", "rename", "move",
            "copy", "remove-item", "set-content", "add-content", "out-file", "clear-content", "install", "ln",
            "rmdir", "rd", "xcopy", "robocopy", "attrib", "icacls", "takeown"}
PROTECTED = ["docs/governance", ".claude/settings.json", ".claude/settings.local.json", ".claude/gate-receipt.json",
             ".claude/hooks"]
WRITE_TOOLS = {"Write", "Edit", "MultiEdit", "NotebookEdit"}

GIT_ALLOWED = {
    "status", "log", "diff", "show", "rev-parse", "rev-list", "ls-files", "ls-tree", "cat-file", "blame", "grep",
    "branch", "tag", "add", "rm", "mv", "commit", "checkout", "switch", "restore", "reset", "stash", "init", "clone",
    "fetch", "pull", "remote", "config", "worktree", "describe", "show-ref", "for-each-ref", "merge-base", "diff-tree",
    "diff-index", "shortlog", "apply", "am", "cherry-pick", "rebase", "clean", "gc", "count-objects", "update-index",
    "symbolic-ref", "check-ignore", "name-rev", "version", "help", "archive", "notes", "reflog", "revert", "range-diff",
    "whatchanged", "format-patch", "ls-remote", "hash-object", "write-tree", "commit-tree", "update-ref", "var", "fsck",
    "prune", "pack-refs", "sparse-checkout"}
GIT_VALUE_OPTS = {"-C", "-c", "--git-dir", "--work-tree", "--namespace", "--super-prefix", "--config-env"}
RISKY_GIT_CONFIG = re.compile(
    r"(?i)^(alias\.|remote\..*\.(push|url|pushurl)|url\.|core\.(sshcommand|hookspath|pager|editor|fsmonitor)|credential\.|include)")
GH_READONLY = {("pr", "view"), ("pr", "list"), ("pr", "status"), ("pr", "checks"), ("pr", "diff"), ("issue", "view"),
               ("issue", "list"), ("issue", "status"), ("run", "view"), ("run", "list"), ("repo", "view"),
               ("repo", "list"), ("release", "view"), ("release", "list"), ("workflow", "view"),
               ("workflow", "list"), ("auth", "status"), ("label", "list"), ("search", "repos"),
               ("search", "issues"), ("search", "prs"), ("search", "code")}
VERCEL_READONLY = {"ls", "list", "inspect", "logs", "whoami", "help"}

HELP = ("Pushes go through: python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>. "
        "Merges, deploys and publishes are founder-only.")


def _base(token):
    b = os.path.basename(token.replace("\\", "/")).lower()
    return re.sub(r"\.(exe|cmd|bat|ps1)$", "", b)


def _tokens(command, posix):
    lex = shlex.shlex(command, posix=posix, punctuation_chars=True)
    lex.whitespace_split = True
    lex.commenters = ""
    toks = list(lex)
    return toks if posix else [t.strip("\"'") for t in toks]


def _segments(toks):
    segs, cur = [], []
    for t in toks:
        if re.fullmatch(r"[();<>|&]+", t):
            if cur:
                segs.append(cur)
            cur = []
        else:
            cur.append(t)
    if cur:
        segs.append(cur)
    return segs


def _program(seg):
    i = 0
    while i < len(seg):
        t = seg[i]
        if re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", t):
            i += 1
            continue
        b = _base(t)
        if b in WRAPPER_PROGS:
            i += 1
            while i < len(seg) and (seg[i].startswith("-") or re.fullmatch(r"[0-9.]+[smhd]?", seg[i])):
                i += 1
            continue
        return b, seg[i + 1:]
    return None, []


def _is_protected(path, cwd):
    if not isinstance(path, str) or not path:
        return False
    if ".rw-gate" in path:
        return True
    root = g.repo_root(cwd) or os.path.realpath(cwd)
    p = os.path.realpath(os.path.join(cwd, path.strip("\"'")))
    for rel in PROTECTED:
        full = os.path.realpath(os.path.join(root, rel))
        if p == full or p.startswith(full + os.sep):
            return True
    return False


def _git_reason(args):
    i = 0
    while i < len(args):
        t = args[i]
        if t in GIT_VALUE_OPTS:
            val = args[i + 1] if i + 1 < len(args) else ""
            if t == "-c" and (TOOL_WORD.search(val) or RISKY_GIT_CONFIG.match(val)):
                return "git -c sets a gated configuration"
            i += 2
            continue
        if t.startswith("-"):
            if t.startswith("-c") and len(t) > 2 and (TOOL_WORD.search(t[2:]) or RISKY_GIT_CONFIG.match(t[2:])):
                return "git -c sets a gated configuration"
            i += 1
            continue
        break
    else:
        return None
    sub, rest = args[i], args[i + 1:]
    if sub not in GIT_ALLOWED:
        return f"'git {sub}' is not an allowed subcommand (push, merge, aliases and unknown commands are blocked)"
    if sub == "rebase" and any(a in ("-x", "--exec") or a.startswith("--exec=") for a in rest):
        return "git rebase --exec can run any command"
    if sub == "config" and any(RISKY_GIT_CONFIG.match(a) for a in rest):
        return "changing aliases, remotes, hooks or credentials is founder-only"
    if sub == "remote" and rest and rest[0] in ("add", "set-url", "remove", "rm", "rename", "set-head", "set-branches"):
        return "changing remotes is founder-only"
    return None


def _gh_reason(args):
    nonflags, i = [], 0
    while i < len(args):
        t = args[i]
        if t in ("-R", "--repo", "--hostname"):
            i += 2
            continue
        if not t.startswith("-"):
            nonflags.append(t)
        i += 1
    if not nonflags:
        return None
    if nonflags[0] == "api":
        for j, t in enumerate(args):
            tl = t.lower()
            if tl in ("-x", "--method"):
                m = args[j + 1].upper() if j + 1 < len(args) else ""
                if m != "GET":
                    return "gh api with a non-GET method"
            elif tl.startswith("--method=") and tl.split("=", 1)[1].upper() != "GET":
                return "gh api with a non-GET method"
            elif tl.startswith("-x") and not tl.startswith("--") and len(tl) > 2 and tl[2:].upper() != "GET":
                return "gh api with a non-GET method"
            elif (tl.startswith("-f") and not tl.startswith("--")) or tl.startswith(("--field", "--raw-field", "--input")):
                return "gh api sends data (implicit POST)"
        if any(a.lower().startswith("graphql") for a in nonflags[1:]):
            return "gh api graphql is always a POST"
        return None
    verb = nonflags[1] if len(nonflags) > 1 else None
    if (nonflags[0], verb) in GH_READONLY:
        return None
    return f"'gh {' '.join(nonflags[:2])}' is not on the read-only list"


def _vercel_reason(args):
    nonflags = [a for a in args if not a.startswith("-")]
    if not nonflags:
        return None if any(a in ("--version", "-v", "--help", "-h") for a in args) else \
            "bare 'vercel' deploys (production for a new project)"
    if nonflags[0] == "env":
        return None if len(nonflags) > 1 and nonflags[1] in ("ls", "list") else "vercel env changes are founder-only"
    return None if nonflags[0] in VERCEL_READONLY else f"'vercel {nonflags[0]}' is not read-only"


def _segment_reason(prog, args, cwd):
    joined = " ".join(args)
    if _base(prog) == "deploy.sh" or any(_base(a) == "deploy.sh" for a in args):
        return "deploy script"
    if prog in INTERPRETERS:
        return "interpreter invoking a gated tool" if TOOL_WORD.search(joined) else None
    if prog == "git":
        return _git_reason(args)
    if prog == "gh":
        return _gh_reason(args)
    if prog == "vercel":
        return _vercel_reason(args)
    if prog in ALWAYS_BLOCK:
        return f"{prog} is founder-only"
    if prog in PKG:
        if any(a.lower() in PKG_BLOCK_VERBS for a in args):
            return "package publishing is founder-only"
        if any(_base(a) in RUNNER_TARGETS for a in args):
            return "package runner invoking a gated tool"
        return None
    if prog in MUTATORS and any(_is_protected(a, cwd) for a in args):
        return "mutating a governance file, hook setting, receipt or the signing key"
    return None


def _classify_tokens(toks, cwd):
    for i, t in enumerate(toks[:-1]):
        if re.fullmatch(r">+", t) and _is_protected(toks[i + 1], cwd):
            return "redirecting output into a governance file, hook setting, receipt or the signing key"
    for seg in _segments(toks):
        prog, args = _program(seg)
        if prog:
            why = _segment_reason(prog, args, cwd)
            if why:
                return why
    return None


def evaluate(command, cwd=None, now=None, enforcer_dir=None):
    """Return (allowed, reason). `now` is accepted for interface stability."""
    cwd = cwd or os.getcwd()
    c = command.replace("\\\r\n", "").replace("\\\n", "")
    m = WRAPPER_RE.fullmatch(c.strip())
    if m:
        mine = os.path.realpath(os.path.join(enforcer_dir or ENF, "ship.py"))
        if os.path.realpath(os.path.join(cwd, m.group("path"))) == mine:
            return True, "gated wrapper (it verifies its own receipt)"
        return False, "wrapper path does not resolve to this repository's ship.py. " + HELP
    if ".rw-gate" in c:
        return False, "the signing key location is off limits"
    if SUBST.search(c) and TOOL_WORD.search(c):
        return False, "shell expansion next to a gated tool cannot be verified. " + HELP
    for posix in (True, False):
        try:
            toks = _tokens(c, posix)
        except ValueError:
            if TOOL_WORD.search(c):
                return False, "command could not be parsed safely. " + HELP
            continue
        why = _classify_tokens(toks, cwd)
        if why:
            return False, why + ". " + HELP
    return True, "not production-shaped"


def main():
    try:
        data = json.loads(sys.stdin.read())
    except Exception:
        sys.stderr.write("gate: unreadable hook input; failing closed\n")
        return 2
    tool = data.get("tool_name")
    ti = data.get("tool_input") or {}
    cwd = data.get("cwd") or os.getcwd()
    if ".rw-gate" in json.dumps(ti):
        sys.stderr.write("BLOCKED by production gate: the signing key location is off limits\n")
        return 2
    if tool in WRITE_TOOLS:
        p = ti.get("file_path") or ti.get("notebook_path")
        if not isinstance(p, str) or _is_protected(p, cwd):
            sys.stderr.write("BLOCKED by production gate: governance files, hook settings and the receipt are founder-only\n")
            return 2
        return 0
    if tool != "Bash":
        return 0
    cmd = ti.get("command")
    if not isinstance(cmd, str):
        sys.stderr.write("gate: Bash call without a readable command; failing closed\n")
        return 2
    ok, reason = evaluate(cmd, cwd)
    if not ok:
        sys.stderr.write(f"BLOCKED by production gate: {reason}\n")
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())

 succeeded in 304ms:
"""Red-then-green proof for the production gate. Run it with tests/red_green.py.

The suite imports the gate from ENFORCER_DIR (default: the real one). For the RED run red_green.py points it at a copy
whose classifier and receipt check allow everything, so every blocking test MUST fail there. Every blocking test also
asserts the REASON, so a test cannot pass because something unrelated happened to block the command.
"""
import json
import os
import re
import shutil
import subprocess
import sys
import tempfile
import time
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
ENF_REAL = os.path.dirname(HERE)
ENFD = os.path.realpath(os.environ.get("ENFORCER_DIR", ENF_REAL))
sys.path.insert(0, ENFD)
import pretool_gate as gate  # noqa: E402
import make_receipt  # noqa: E402
import run_review  # noqa: E402
import gatelib as g  # noqa: E402

PY = f'"{sys.executable}"'
OK_CMD = f'{PY} -c "import sys; sys.exit(0)"'
BAD_CMD = f'{PY} -c "import sys; sys.exit(1)"'
FLAG_CMD = f'{PY} -c "import os,sys; sys.exit(0 if os.path.exists(\'flag.txt\') else 1)"'
DIRTY_CMD = (f'{PY} -c "from pathlib import Path; p=Path(\'flag.txt\'); '
             f'Path(\'a.txt\').write_text(\'dirty\') if p.exists() else p.touch()"')
REVIEW = "receipts/round1.md"
SHIP_REL = "docs/governance/enforcer/ship.py"


def sh(args, cwd):
    return subprocess.run(args, cwd=cwd, check=True, capture_output=True, text=True)


def init_repo(path, bare=False):
    sh(["git", "init", "-q"] + (["--bare"] if bare else []), path)
    if not bare:
        sh(["git", "config", "user.email", "t@example.com"], path)
        sh(["git", "config", "user.name", "t"], path)


def write(path, text, mode="w"):
    with open(path, mode, encoding="utf-8") as f:
        f.write(text)


class Base(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        t = os.path.realpath(self.tmp.name)
        self.root, self.remote, self.evil = (os.path.join(t, n) for n in ("repo", "remote.git", "evil.git"))
        for p, bare in ((self.root, False), (self.remote, True), (self.evil, True)):
            os.makedirs(p)
            init_repo(p, bare)
        self.keyfile = os.path.join(t, "key")
        os.environ["RW_GATE_KEY_FILE"] = self.keyfile
        write(os.path.join(self.root, ".git", "info", "exclude"), "receipts/\n.claude/\nflag.txt\n", "a")
        os.makedirs(os.path.join(self.root, "receipts"))
        self.enf = os.path.join(self.root, *SHIP_REL.split("/")[:-1])
        shutil.copytree(ENFD, self.enf, ignore=shutil.ignore_patterns("__pycache__", "tests"))
        write(os.path.join(self.enf, "push-target.txt"), re.escape(self.remote) + "\n")
        write(os.path.join(self.root, "a.txt"), "a")
        sh(["git", "remote", "add", "origin", self.remote], self.root)
        self.commit_checks([OK_CMD], "init")
        self.branch = "main"

    def tearDown(self):
        os.environ.pop("RW_GATE_KEY_FILE", None)
        self.tmp.cleanup()

    # ---- helpers
    def head(self):
        return g.head_sha(self.root)

    def commit_checks(self, cmds, msg):
        write(os.path.join(self.root, g.CHECKS_REL), json.dumps(cmds))
        sh(["git", "add", "-A"], self.root)
        sh(["git", "commit", "-q", "-m", msg, "--allow-empty"], self.root)

    def review(self, verdict="CLEARED FOR USE", stamp="HEAD", tail=""):
        stamp = self.head() if stamp == "HEAD" else stamp
        body = f"echoed old text\nVERDICT: {verdict}\n{tail}"
        if stamp:
            body += f"\nREVIEWED-HEAD: {stamp}\n"
        write(os.path.join(self.root, REVIEW), body)

    def ready(self, verdict="CLEARED FOR USE", now=None):
        self.review(verdict)
        return make_receipt.make(self.root, REVIEW, now=now)

    def rpath(self):
        return os.path.join(self.root, ".claude", "gate-receipt.json")

    def ship(self, remote="origin", branch="main"):
        return subprocess.run([sys.executable, SHIP_REL, "push", "--remote", remote, "--branch", branch],
                              cwd=self.root, capture_output=True, text=True)

    def remote_ref(self, ref="refs/heads/main"):
        p = subprocess.run(["git", "rev-parse", "--verify", "--quiet", ref], cwd=self.remote,
                           capture_output=True, text=True)
        return p.stdout.strip() or None

    def refused(self, needle, **kw):
        r = self.ship(**kw)
        self.assertEqual(r.returncode, 2, f"expected refusal, got rc={r.returncode}: {r.stderr}")
        self.assertIn(needle, r.stderr)
        self.assertIsNone(self.remote_ref(), "something reached the remote despite the refusal")


class ClassifierTests(Base):
    def ev(self, cmd):
        return gate.evaluate(cmd, self.root, enforcer_dir=self.enf)

    def test_ordinary_work_is_allowed(self):
        for cmd in ["ls -la", "git status", 'git commit -m "fix push bug"', "git log --oneline", "gh pr view 3",
                    "gh api repos/a/b", "vercel ls", "npm test", "git checkout -b feature", "git fetch origin",
                    "git diff HEAD~1", "git add -A", "git stash", "git reset --hard HEAD~1", "cat README.md",
                    "python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]:
            ok, why = self.ev(cmd)
            self.assertTrue(ok, f"{cmd!r} was blocked: {why}")

    def test_publishing_shapes_are_blocked(self):
        cmds = [
            "git push origin main", "git -C ../x push", 'git "-C" "../other" push origin HEAD', "git pu\\sh origin main",
            "g\\\nit pu\\\nsh origin main", "git merge x", "git ship origin main", "git push --repo=origin other:main",
            "git push origin --branches", "git branch -f release other && git push origin release:main",
            "gh --repo owner/repo pr merge 12 --squash", "gh api repos/o/r/releases -f tag_name=v1",
            "gh api -X PUT repos/o/r/pulls/1/merge", "gh api graphql -f query=x", "gh release create v1",
            "vercel --yes", "vercel deploy --prod", "vercel deploy --prod --cwd ../other", "npm publish",
            "npm --access public publish", '"npm" "publish"', "npx vercel --prod", "netlify deploy --prod",
            "firebase deploy", "./deploy.sh", "bash deploy.sh", 'bash -c "git push"',
            "python -c \"import subprocess; subprocess.run(['git','push'])\"", "env GIT_X=1 git push",
            "xargs git push", "git -c alias.x=push x", 'git rebase -x "git push" main',
            "git config alias.x '!git push'", "git remote set-url origin evil", "$(echo git) push", "G=git; $G push",
            "yarn publish", "cmd /c git push", "powershell -Command git push",
        ]
        for cmd in cmds:
            ok, why = self.ev(cmd)
            self.assertFalse(ok, f"{cmd!r} was ALLOWED")
            self.assertNotEqual(why, "not production-shaped", cmd)

    def test_protected_files_and_key_are_off_limits(self):
        for cmd, needle in [("rm docs/governance/enforcer/pretool_gate.py", "governance"),
                            ("echo x > docs/governance/charter.md", "governance"),
                            ("cat ~/.rw-gate/key", "signing key"),
                            ("sed -i s/a/b/ .claude/settings.json", "governance")]:
            ok, why = self.ev(cmd)
            self.assertFalse(ok, cmd)
            self.assertIn(needle, why, cmd)

    def test_wrapper_is_the_only_door_and_must_be_this_repos(self):
        cmd = f"python {SHIP_REL} push --remote origin --branch main"
        self.assertTrue(self.ev(cmd)[0])
        ok, why = gate.evaluate(cmd, self.tmp.name, enforcer_dir=self.enf)  # run from elsewhere
        self.assertFalse(ok)
        self.assertIn("ship.py", why)

    def test_hook_entrypoint(self):
        script = os.path.join(self.enf, "pretool_gate.py")

        def run(payload):
            return subprocess.run([sys.executable, script], input=payload, text=True, capture_output=True, cwd=self.root)
        bash = lambda c: json.dumps({"tool_name": "Bash", "tool_input": {"command": c}, "cwd": self.root})  # noqa: E731
        self.assertEqual(run(bash("git push origin main")).returncode, 2)
        self.assertIn("BLOCKED", run(bash("git push origin main")).stderr)
        self.assertEqual(run(bash("ls")).returncode, 0)
        self.assertEqual(run(bash(f"python {SHIP_REL} push --remote origin --branch main")).returncode, 0)
        self.assertEqual(run("garbage").returncode, 2)
        self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {}})).returncode, 2)
        self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "a.txt"}})).returncode, 0)
        self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "~/.rw-gate/key"}})).returncode, 2)
        w = lambda p: json.dumps({"tool_name": "Write", "tool_input": {"file_path": p}, "cwd": self.root})  # noqa: E731
        self.assertEqual(run(w("docs/governance/charter.md")).returncode, 2)
        self.assertEqual(run(w(".claude/gate-receipt.json")).returncode, 2)
        self.assertEqual(run(w("notes.txt")).returncode, 0)


class ShipTests(Base):
    def test_valid_receipt_pushes_exactly_head(self):
        sh(["git", "checkout", "-q", "-b", "other"], self.root)
        write(os.path.join(self.root, "a.txt"), "unreviewed", "a")
        sh(["git", "commit", "-q", "-am", "unreviewed"], self.root)
        unreviewed = self.head()
        sh(["git", "checkout", "-q", "-"], self.root)
        self.ready()
        approved = self.head()
        r = self.ship()
        self.assertEqual(r.returncode, 0, r.stderr)
        self.assertEqual(self.remote_ref(), approved)
        self.assertNotEqual(self.remote_ref(), unreviewed)
        self.assertIsNone(self.remote_ref("refs/heads/other"))

    def test_no_receipt_refused(self):
        self.refused("no gate receipt")

    def test_forged_unsigned_receipt_refused(self):
        self.review()
        forged = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
                  "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)),
                             "verdict": "CLEARED FOR USE"}}
        os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
        g.ensure_key()
        for sig in (None, "00" * 32):
            r = dict(forged)
            if sig:
                r["sig"] = sig
            write(self.rpath(), json.dumps(r))
            self.refused("signature")

    def test_receipt_edited_after_signing_refused(self):
        self.ready()
        with open(self.rpath(), encoding="utf-8") as f:
            r = json.load(f)
        r["created_at"] += 5
        write(self.rpath(), json.dumps(r))
        self.refused("signature")

    def test_missing_key_refused(self):
        self.ready()
        os.remove(self.keyfile)
        self.refused("signing key")

    def test_nan_timestamp_refused(self):
        self.ready()
        with open(self.rpath(), encoding="utf-8") as f:
            text = f.read()
        write(self.rpath(), re.sub(r'"created_at":\s*[0-9.eE+-]+', '"created_at": NaN', text))
        self.refused("malformed")

    def test_stale_and_future_receipt_refused(self):
        self.ready(now=time.time() - 7200)
        self.refused("stale")
        self.ready(now=time.time() + 7200)
        self.refused("stale")

    def test_receipt_for_old_head_refused(self):
        self.ready()
        write(os.path.join(self.root, "a.txt"), "b", "a")
        sh(["git", "commit", "-q", "-am", "next"], self.root)
        self.refused("different commit")

    def test_dirty_and_hidden_changes_refused(self):
        self.ready()
        write(os.path.join(self.root, "a.txt"), "dirty", "a")
        self.refused("differ from HEAD")
        sh(["git", "checkout", "--", "a.txt"], self.root)
        sh(["git", "update-index", "--assume-unchanged", "a.txt"], self.root)
        write(os.path.join(self.root, "a.txt"), "hidden edit", "a")
        self.refused("differ from HEAD")

    def test_failed_recorded_check_refused(self):
        self.commit_checks([OK_CMD, BAD_CMD], "checks")
        self.ready()
        self.refused("did not pass")

    def test_check_that_fails_on_rerun_refused(self):
        flag = os.path.join(self.root, "flag.txt")
        write(flag, "x")
        self.commit_checks([FLAG_CMD], "flag check")
        self.ready()
        os.remove(flag)
        self.refused("failed on re-run")

    def test_check_that_dirties_the_tree_refused(self):
        self.commit_checks([DIRTY_CMD], "dirtying check")
        self.ready()
        self.refused("state changed while verification commands ran")

    def test_only_exact_cleared_for_use_passes(self):
        for v in ["BLOCKED", "NOT CLEARED", "UNCLEARED", "NEVER CLEARED", "CLEARED IF tests later pass",
                  "CLEARED, BLOCKING items remain", "CLEARED FOR USE EXCEPT docs", "CLEARED", ""]:
            self.ready(verdict=v)
            self.refused("verdict")
        self.ready(verdict="cleared for use ")
        self.assertEqual(self.ship().returncode, 0)

    def test_later_verdict_overrides_earlier(self):
        self.review(tail="VERDICT:\n")
        make_receipt.make(self.root, REVIEW)
        self.refused("verdict")
        self.review(verdict="CLEARED earlier", tail="VERDICT: BLOCKED now\n")
        make_receipt.make(self.root, REVIEW)
        self.refused("verdict")

    def test_review_edited_after_receipt_refused(self):
        self.ready()
        write(os.path.join(self.root, REVIEW), "VERDICT: CLEARED FOR USE\nedited\n", "a")
        self.refused("review file changed")

    def test_review_of_another_commit_cannot_be_reused(self):
        self.review()  # stamped for the current commit
        write(os.path.join(self.root, "a.txt"), "b", "a")
        sh(["git", "commit", "-q", "-am", "unreviewed change"], self.root)
        with self.assertRaises(SystemExit):
            make_receipt.make(self.root, REVIEW)
        # even a hand-signed receipt cannot carry the old review: the gate checks the stamp itself
        rec = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
               "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)), "verdict": "x"}}
        rec["sig"] = g.sign(rec, g.ensure_key())
        os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
        write(self.rpath(), json.dumps(rec))
        self.refused("REVIEWED-HEAD")

    def test_unapproved_remote_refused(self):
        self.ready()
        sh(["git", "remote", "set-url", "origin", self.evil], self.root)
        self.refused("not an approved push target")
        sh(["git", "remote", "set-url", "origin", self.remote], self.root)
        sh(["git", "remote", "set-url", "--push", "origin", self.evil], self.root)
        self.refused("not an approved push target")

    def test_bad_names_refused(self):
        self.ready()
        for branch in ("x..y", "-x"):
            r = subprocess.run([sys.executable, SHIP_REL, "push", "--remote", "origin", f"--branch={branch}"],
                               cwd=self.root, capture_output=True, text=True)
            self.assertNotEqual(r.returncode, 0, branch)
            self.assertIsNone(self.remote_ref())


class ReviewStampTests(Base):
    def test_stamp_added_for_current_head(self):
        cmd = f"{PY} -c \"print('VERDICT: CLEARED FOR USE')\""
        head = run_review.run(self.root, REVIEW, "p.md", cmd)
        self.assertEqual(head, self.head())
        self.assertEqual(g.last_stamp(os.path.join(self.root, REVIEW)), head)
        self.assertEqual(g.last_verdict(os.path.join(self.root, REVIEW)), "CLEARED FOR USE")

    def test_dirty_tree_not_reviewed(self):
        write(os.path.join(self.root, "a.txt"), "dirty", "a")
        with self.assertRaises(SystemExit):
            run_review.run(self.root, REVIEW, "p.md", f"{PY} -c \"print(1)\"")

    def test_head_moving_during_review_not_stamped(self):
        cmd = 'git -c user.email=t@e.com -c user.name=t commit --allow-empty -m moved'
        with self.assertRaises(SystemExit):
            run_review.run(self.root, REVIEW, "p.md", cmd)
        self.assertIsNone(g.last_stamp(os.path.join(self.root, REVIEW)))

    def test_make_receipt_refuses_unstamped_review(self):
        self.review(stamp=None)
        with self.assertRaises(SystemExit):
            make_receipt.make(self.root, REVIEW)


if __name__ == "__main__":
    unittest.main()
"""Run the gate tests twice: RED against a gate that allows everything (must fail), then GREEN against the real gate.

python docs/governance/enforcer/tests/red_green.py
Exit 0 only if RED fails (some tests) AND GREEN passes (all tests).
"""
import os
import re
import shutil
import subprocess
import sys
import tempfile

HERE = os.path.dirname(os.path.abspath(__file__))
ENF = os.path.dirname(HERE)

NULL_GATE = '''import sys
def evaluate(command, cwd=None, now=None, enforcer_dir=None):
    return True, "null gate allows everything"
def main():
    return 0
if __name__ == "__main__":
    sys.exit(main())
'''
NULL_RECEIPT = '''def verify(root, now=None):
    return True, ""
'''


def run_suite(enforcer_dir):
    env = dict(os.environ, ENFORCER_DIR=enforcer_dir)
    p = subprocess.run([sys.executable, "-m", "unittest", "discover", "-s", HERE, "-p", "test_gate.py"],
                       env=env, capture_output=True, text=True)
    out = p.stderr + p.stdout
    ran = re.search(r"Ran (\d+) tests", out)
    failed = re.search(r"FAILED \((.*?)\)", out)
    return p.returncode, (ran.group(1) if ran else "?"), (failed.group(1) if failed else "none"), out


def main():
    tmp = tempfile.mkdtemp()
    try:
        red_dir = os.path.join(tmp, "red")
        shutil.copytree(ENF, red_dir, ignore=shutil.ignore_patterns("__pycache__", "tests"))
        with open(os.path.join(red_dir, "pretool_gate.py"), "w") as f:
            f.write(NULL_GATE)
        with open(os.path.join(red_dir, "receipt.py"), "w") as f:
            f.write(NULL_RECEIPT)
        rc_red, ran_red, fail_red, _ = run_suite(red_dir)
        rc_green, ran_green, fail_green, out_green = run_suite(ENF)
    finally:
        shutil.rmtree(tmp, ignore_errors=True)
    print(f"RED   (gate that allows everything): ran {ran_red}, result: {fail_red}  -> must FAIL")
    print(f"GREEN (real gate): ran {ran_green}, result: {fail_green}")
    if rc_green != 0:
        print(out_green[-3000:])
    ok = rc_red != 0 and rc_green == 0
    print("PROOF:", "RED failed and GREEN passed" if ok else "NOT PROVEN")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
---
name: code-review
description: Run a comprehensive code review
---

# Code Review Skill

Conduct a thorough code review for quality, security, and maintainability with severity-rated feedback.

## When to Use

This skill activates when:
- User requests "review this code", "code review"
- Before merging a pull request
- After implementing a major feature
- User wants quality assessment

## What It Does

## GPT-5.4 Guidance Alignment

- Default to concise, evidence-dense progress and completion reporting unless the user or risk level requires more detail.
- Treat newer user task updates as local overrides for the active workflow branch while preserving earlier non-conflicting constraints.
- If correctness depends on additional inspection, retrieval, execution, or verification, keep using the relevant tools until the review is grounded.
- Continue through clear, low-risk, reversible next steps automatically; ask only when the next step is materially branching, destructive, or preference-dependent.

Delegates to the `code-reviewer` agent (THOROUGH tier) for deep analysis:

1. **Identify Changes**
   - Run `git diff` to find changed files
   - Determine scope of review (specific files or entire PR)

2. **Review Categories**
   - **Security** - Hardcoded secrets, injection risks, XSS, CSRF
   - **Code Quality** - Function size, complexity, nesting depth
   - **Performance** - Algorithm efficiency, N+1 queries, caching
   - **Best Practices** - Naming, documentation, error handling
   - **Maintainability** - Duplication, coupling, testability

3. **Severity Rating**
   - **CRITICAL** - Security vulnerability (must fix before merge)
   - **HIGH** - Bug or major code smell (should fix before merge)
   - **MEDIUM** - Minor issue (fix when possible)
   - **LOW** - Style/suggestion (consider fixing)

4. **Specific Recommendations**
   - File:line locations for each issue
   - Concrete fix suggestions
   - Code examples where applicable

## Agent Delegation

```
delegate(
  role="code-reviewer",
  tier="THOROUGH",
  prompt="CODE REVIEW TASK

Review code changes for quality, security, and maintainability.

Scope: [git diff or specific files]

Review Checklist:
- Security vulnerabilities (OWASP Top 10)
- Code quality (complexity, duplication)
- Performance issues (N+1, inefficient algorithms)
- Best practices (naming, documentation, error handling)
- Maintainability (coupling, testability)

Output: Code review report with:
- Files reviewed count
- Issues by severity (CRITICAL, HIGH, MEDIUM, LOW)
- Specific file:line locations
- Fix recommendations
- Approval recommendation (APPROVE / REQUEST CHANGES / COMMENT)"
)
```

## External Model Consultation (Preferred)

The code-reviewer agent SHOULD consult Codex for cross-validation.

### Protocol
1. **Form your OWN review FIRST** - Complete the review independently
2. **Consult for validation** - Cross-check findings with Codex
3. **Critically evaluate** - Never blindly adopt external findings
4. **Graceful fallback** - Never block if tools unavailable

### When to Consult
- Security-sensitive code changes
- Complex architectural patterns
- Unfamiliar codebases or languages
- High-stakes production code

### When to Skip
- Simple refactoring
- Well-understood patterns
- Time-critical reviews
- Small, isolated changes

### Tool Usage
Before first MCP tool use, call `ToolSearch("mcp")` to discover deferred MCP tools.
Use `mcp__x__ask_codex` with `agent_role: "code-reviewer"`.
If ToolSearch finds no MCP tools, fall back to the `code-reviewer` agent.

**Note:** Codex calls can take up to 1 hour. Consider the review timeline before consulting.

## Output Format

```
CODE REVIEW REPORT
==================

Files Reviewed: 8
Total Issues: 15

CRITICAL (0)
-----------
(none)

HIGH (3)
--------
1. src/api/auth.ts:42
   Issue: User input not sanitized before SQL query
   Risk: SQL injection vulnerability
   Fix: Use parameterized queries or ORM

2. src/components/UserProfile.tsx:89
   Issue: Password displayed in plain text in logs
   Risk: Credential exposure
   Fix: Remove password from log statements

3. src/utils/validation.ts:15
   Issue: Email regex allows invalid formats
   Risk: Accepts malformed emails
   Fix: Use proven email validation library

MEDIUM (7)
----------
...

LOW (5)
-------
...

RECOMMENDATION: REQUEST CHANGES

Critical security issues must be addressed before merge.
```

## Review Checklist

The code-reviewer agent checks:

### Security
- [ ] No hardcoded secrets (API keys, passwords, tokens)
- [ ] All user inputs sanitized
- [ ] SQL/NoSQL injection prevention
- [ ] XSS prevention (escaped outputs)
- [ ] CSRF protection on state-changing operations
- [ ] Authentication/authorization properly enforced

### Code Quality
- [ ] Functions < 50 lines (guideline)
- [ ] Cyclomatic complexity < 10
- [ ] No deeply nested code (> 4 levels)
- [ ] No duplicate logic (DRY principle)
- [ ] Clear, descriptive naming

### Performance
- [ ] No N+1 query patterns
- [ ] Appropriate caching where applicable
- [ ] Efficient algorithms (avoid O(n��) when O(n) possible)
- [ ] No unnecessary re-renders (React/Vue)

### Best Practices
- [ ] Error handling present and appropriate
- [ ] Logging at appropriate levels
- [ ] Documentation for public APIs
- [ ] Tests for critical paths
- [ ] No commented-out code

## Approval Criteria

**APPROVE** - No CRITICAL or HIGH issues, minor improvements only
**REQUEST CHANGES** - CRITICAL or HIGH issues present
**COMMENT** - Only LOW/MEDIUM issues, no blocking concerns


## Scenario Examples

**Good:** The user says `continue` after the workflow already has a clear next step. Continue the current branch of work instead of restarting or re-asking the same question.

**Good:** The user changes only the output shape or downstream delivery step (for example `make a PR`). Preserve earlier non-conflicting workflow constraints and apply the update locally.

**Bad:** The user says `continue`, and the workflow restarts discovery or stops before the missing verification/evidence is gathered.

## Use with Other Skills

**With Team:**
```
/team "review recent auth changes and report findings"
```
Includes coordinated review execution across specialized agents.

**With Ralph:**
```
/ralph code-review then fix all issues
```
Review code, get feedback, fix until approved.

**With Ultrawork:**
```
/ultrawork review all files in src/
```
Parallel code review across multiple files.

## Best Practices

- **Review early** - Catch issues before they compound
- **Review often** - Small, frequent reviews better than huge ones
- **Address CRITICAL/HIGH first** - Fix security and bugs immediately
- **Consider context** - Some "issues" may be intentional trade-offs
- **Learn from reviews** - Use feedback to improve coding practices

codex
I’m using the code-review skill, with the review prompt’s scope and verdict format taking precedence. I’ll examine shell-command classification and receipt verification in parallel. I won’t modify files or read earlier receipts.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$files = '"'receipt.py','ship.py','make_receipt.py','run_review.py'; foreach ("'$file in $files) { $line=0; Get-Content -LiteralPath ('"'docs\\governance\\enforcer\\'+"'$file) | ForEach-Object { $line++; '"'{0}:{1}: {2}' -f "'$file,$line,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 231ms:
receipt.py:1: """Receipt verification. Used by ship.py (the only door) and make_receipt.py."""
receipt.py:2: import hmac
receipt.py:3: import math
receipt.py:4: import os
receipt.py:5: import subprocess
receipt.py:6: import sys
receipt.py:7: import time
receipt.py:8: 
receipt.py:9: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
receipt.py:10: import gatelib as g  # noqa: E402
receipt.py:11: 
receipt.py:12: MAX_AGE_SECONDS = 3600
receipt.py:13: CHECK_TIMEOUT_SECONDS = 300
receipt.py:14: 
receipt.py:15: 
receipt.py:16: def _state(root, r):
receipt.py:17:     """Receipt matches HEAD, tracked files are clean, and the review is intact, cleared, and OF this commit."""
receipt.py:18:     head = g.head_sha(root)
receipt.py:19:     if not head or r.get("head") != head:
receipt.py:20:         return False, "receipt is for a different commit than HEAD"
receipt.py:21:     if g.tree_dirty(root):
receipt.py:22:         return False, "tracked files differ from HEAD (including hidden changes)"
receipt.py:23:     rv = r.get("review")
receipt.py:24:     if not isinstance(rv, dict) or not isinstance(rv.get("file"), str):
receipt.py:25:         return False, "receipt has no second-model review"
receipt.py:26:     rfile = os.path.join(root, rv["file"])
receipt.py:27:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
receipt.py:28:         return False, "review file missing or outside the repository"
receipt.py:29:     if g.sha256_file(rfile) != str(rv.get("sha256", "")).upper():
receipt.py:30:         return False, "review file changed since the receipt was made"
receipt.py:31:     if not g.verdict_is_cleared(g.last_verdict(rfile)):
receipt.py:32:         return False, "last review verdict is not exactly CLEARED FOR USE"
receipt.py:33:     if g.last_stamp(rfile) != head:
receipt.py:34:         return False, "review was not stamped as a review of this commit (REVIEWED-HEAD)"
receipt.py:35:     return True, ""
receipt.py:36: 
receipt.py:37: 
receipt.py:38: def verify(root, now=None):
receipt.py:39:     """Return (ok, reason)."""
receipt.py:40:     now = time.time() if now is None else now
receipt.py:41:     rp = os.path.join(root, ".claude", "gate-receipt.json")
receipt.py:42:     if not os.path.isfile(rp):
receipt.py:43:         return False, "no gate receipt (.claude/gate-receipt.json)"
receipt.py:44:     try:
receipt.py:45:         r = g.strict_json_load(rp)
receipt.py:46:     except Exception as e:
receipt.py:47:         return False, f"receipt unreadable or malformed: {e}"
receipt.py:48:     if not isinstance(r, dict):
receipt.py:49:         return False, "receipt is not an object"
receipt.py:50:     key = g.load_key()
receipt.py:51:     if not key:
receipt.py:52:         return False, "no signing key; receipt cannot be authenticated"
receipt.py:53:     sig = r.get("sig")
receipt.py:54:     if not isinstance(sig, str) or not hmac.compare_digest(sig, g.sign(r, key)):
receipt.py:55:         return False, "receipt signature does not verify"
receipt.py:56:     created = r.get("created_at")
receipt.py:57:     if isinstance(created, bool) or not isinstance(created, (int, float)) or not math.isfinite(created):
receipt.py:58:         return False, "receipt has no valid timestamp"
receipt.py:59:     age = now - created
receipt.py:60:     if age < 0 or age > MAX_AGE_SECONDS:
receipt.py:61:         return False, "receipt is stale or dated in the future"
receipt.py:62:     ok, why = _state(root, r)
receipt.py:63:     if not ok:
receipt.py:64:         return False, why
receipt.py:65:     cmds = g.committed_checks(root)
receipt.py:66:     if not cmds:
receipt.py:67:         return False, f"no verification commands committed at HEAD ({g.CHECKS_REL})"
receipt.py:68:     recorded = r.get("checks")
receipt.py:69:     if not isinstance(recorded, list) or [c.get("cmd") for c in recorded if isinstance(c, dict)] != cmds \
receipt.py:70:             or any(not isinstance(c, dict) or c.get("exit") != 0 for c in recorded):
receipt.py:71:         return False, "receipt's recorded checks do not match the committed checks or did not pass"
receipt.py:72:     for cmd in cmds:
receipt.py:73:         try:
receipt.py:74:             p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True, timeout=CHECK_TIMEOUT_SECONDS)
receipt.py:75:         except subprocess.TimeoutExpired:
receipt.py:76:             return False, f"verification command timed out: {cmd}"
receipt.py:77:         if p.returncode != 0:
receipt.py:78:             return False, f"verification command failed on re-run: {cmd}"
receipt.py:79:     ok, why = _state(root, r)  # the checks themselves must not have changed what was approved
receipt.py:80:     if not ok:
receipt.py:81:         return False, "state changed while verification commands ran: " + why
receipt.py:82:     return True, ""
ship.py:1: #!/usr/bin/env python3
ship.py:2: """The only door for pushes. Usage: python docs/governance/enforcer/ship.py push --remote origin --branch main
ship.py:3: 
ship.py:4: Pushes exactly the receipt's HEAD commit (by full SHA) to the named branch of the named remote, and nothing else.
ship.py:5: No refspecs, aliases, directories or config are taken from the caller. Exit 2 = refused, reason on stderr.
ship.py:6: """
ship.py:7: import argparse
ship.py:8: import os
ship.py:9: import re
ship.py:10: import subprocess
ship.py:11: import sys
ship.py:12: 
ship.py:13: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
ship.py:14: import gatelib as g  # noqa: E402
ship.py:15: import receipt  # noqa: E402
ship.py:16: 
ship.py:17: NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._/-]*$")
ship.py:18: 
ship.py:19: 
ship.py:20: def refuse(msg):
ship.py:21:     sys.stderr.write(f"ship: REFUSED: {msg}\n")
ship.py:22:     return 2
ship.py:23: 
ship.py:24: 
ship.py:25: def main(argv=None):
ship.py:26:     ap = argparse.ArgumentParser()
ship.py:27:     ap.add_argument("action", choices=["push"])
ship.py:28:     ap.add_argument("--remote", required=True)
ship.py:29:     ap.add_argument("--branch", required=True)
ship.py:30:     a = ap.parse_args(argv)
ship.py:31:     if not NAME_RE.match(a.remote) or not NAME_RE.match(a.branch) or ".." in a.branch:
ship.py:32:         return refuse("remote or branch name is not acceptable")
ship.py:33:     root = g.repo_root(os.getcwd())
ship.py:34:     if not root:
ship.py:35:         return refuse("not inside a git repository")
ship.py:36:     ok, why = receipt.verify(root)
ship.py:37:     if not ok:
ship.py:38:         return refuse(why)
ship.py:39:     head = g.head_sha(root)
ship.py:40:     targets = g.committed_push_targets(root)
ship.py:41:     if not targets:
ship.py:42:         return refuse(f"no push targets committed at HEAD ({g.PUSH_TARGET_REL})")
ship.py:43:     urls = []
ship.py:44:     for extra in ([], ["--push"]):
ship.py:45:         p = g.git(["remote", "get-url", "--all"] + extra + [a.remote], root)
ship.py:46:         if p.returncode != 0:
ship.py:47:             return refuse(f"remote '{a.remote}' not found")
ship.py:48:         urls += [u.strip() for u in p.stdout.splitlines() if u.strip()]
ship.py:49:     for u in urls:
ship.py:50:         if not any(re.fullmatch(t, u) for t in targets):
ship.py:51:             return refuse(f"remote URL '{u}' is not an approved push target")
ship.py:52:     if g.head_sha(root) != head:
ship.py:53:         return refuse("HEAD moved during verification")
ship.py:54:     p = subprocess.run(["git", "push", a.remote, f"{head}:refs/heads/{a.branch}"], cwd=root)
ship.py:55:     return p.returncode
ship.py:56: 
ship.py:57: 
ship.py:58: if __name__ == "__main__":
ship.py:59:     sys.exit(main())
make_receipt.py:1: #!/usr/bin/env python3
make_receipt.py:2: """Write a signed .claude/gate-receipt.json for the current HEAD.
make_receipt.py:3: 
make_receipt.py:4: Usage: make_receipt.py --review receipts/roundN-codex.md
make_receipt.py:5: Verification commands come from docs/governance/enforcer/checks.json AS COMMITTED AT HEAD; each is run and its real exit
make_receipt.py:6: code recorded. The review must be stamped (by run_review.py) as a review of exactly this HEAD. The receipt is signed with
make_receipt.py:7: the local gate key. ship.py re-runs the same commands itself. This script never edits a review or a verdict.
make_receipt.py:8: """
make_receipt.py:9: import argparse
make_receipt.py:10: import json
make_receipt.py:11: import os
make_receipt.py:12: import subprocess
make_receipt.py:13: import sys
make_receipt.py:14: import time
make_receipt.py:15: 
make_receipt.py:16: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
make_receipt.py:17: import gatelib as g  # noqa: E402
make_receipt.py:18: 
make_receipt.py:19: 
make_receipt.py:20: def make(root, review_rel, now=None):
make_receipt.py:21:     head = g.head_sha(root)
make_receipt.py:22:     if not head:
make_receipt.py:23:         raise SystemExit("make_receipt: no HEAD commit")
make_receipt.py:24:     commands = g.committed_checks(root)
make_receipt.py:25:     if not commands:
make_receipt.py:26:         raise SystemExit(f"make_receipt: no verification commands committed at HEAD ({g.CHECKS_REL})")
make_receipt.py:27:     rfile = os.path.join(root, review_rel)
make_receipt.py:28:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
make_receipt.py:29:         raise SystemExit("make_receipt: review file missing or outside the repository")
make_receipt.py:30:     if g.last_stamp(rfile) != head:
make_receipt.py:31:         raise SystemExit("make_receipt: the review is not stamped as a review of this commit; run run_review.py")
make_receipt.py:32:     results = []
make_receipt.py:33:     for cmd in commands:
make_receipt.py:34:         p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True)
make_receipt.py:35:         results.append({"cmd": cmd, "exit": p.returncode})
make_receipt.py:36:     rec = {
make_receipt.py:37:         "head": head,
make_receipt.py:38:         "created_at": time.time() if now is None else now,
make_receipt.py:39:         "checks": results,
make_receipt.py:40:         "review": {
make_receipt.py:41:             "file": review_rel.replace("\\", "/"),
make_receipt.py:42:             "sha256": g.sha256_file(rfile),
make_receipt.py:43:             "verdict": g.last_verdict(rfile),
make_receipt.py:44:         },
make_receipt.py:45:     }
make_receipt.py:46:     rec["sig"] = g.sign(rec, g.ensure_key())
make_receipt.py:47:     out = os.path.join(root, ".claude", "gate-receipt.json")
make_receipt.py:48:     os.makedirs(os.path.dirname(out), exist_ok=True)
make_receipt.py:49:     with open(out, "w", encoding="utf-8") as f:
make_receipt.py:50:         json.dump(rec, f, indent=2)
make_receipt.py:51:     return rec
make_receipt.py:52: 
make_receipt.py:53: 
make_receipt.py:54: def main():
make_receipt.py:55:     ap = argparse.ArgumentParser()
make_receipt.py:56:     ap.add_argument("--review", required=True)
make_receipt.py:57:     a = ap.parse_args()
make_receipt.py:58:     root = g.repo_root(os.getcwd())
make_receipt.py:59:     if not root:
make_receipt.py:60:         raise SystemExit("make_receipt: run inside the repository")
make_receipt.py:61:     print(json.dumps(make(root, a.review), indent=2))
make_receipt.py:62:     return 0
make_receipt.py:63: 
make_receipt.py:64: 
make_receipt.py:65: if __name__ == "__main__":
make_receipt.py:66:     sys.exit(main())
run_review.py:1: #!/usr/bin/env python3
run_review.py:2: """Run the cross-vendor reviewer on the current commit and stamp the output as a review OF that commit.
run_review.py:3: 
run_review.py:4: Usage: run_review.py --out receipts/roundN-codex.md [--prompt docs/governance/enforcer/REVIEW-PROMPT.md] [--cmd "<reviewer command>"]
run_review.py:5: Refuses to stamp if tracked files are dirty or HEAD moved while the reviewer ran, so a review of one commit
run_review.py:6: cannot be reused for another. The reviewer's own words are never edited; only a trailing stamp line is appended.
run_review.py:7: """
run_review.py:8: import argparse
run_review.py:9: import os
run_review.py:10: import subprocess
run_review.py:11: import sys
run_review.py:12: 
run_review.py:13: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
run_review.py:14: import gatelib as g  # noqa: E402
run_review.py:15: 
run_review.py:16: DEFAULT_CMD = 'codex exec --skip-git-repo-check --sandbox read-only "Read {prompt} and follow it exactly."'
run_review.py:17: 
run_review.py:18: 
run_review.py:19: def run(root, out_rel, prompt_rel, cmd_template=None):
run_review.py:20:     if g.tree_dirty(root):
run_review.py:21:         raise SystemExit("run_review: tracked files are dirty; commit first so the review is of a real commit")
run_review.py:22:     head = g.head_sha(root)
run_review.py:23:     cmd = (cmd_template or DEFAULT_CMD).replace("{prompt}", prompt_rel)
run_review.py:24:     out = os.path.join(root, out_rel)
run_review.py:25:     os.makedirs(os.path.dirname(out), exist_ok=True)
run_review.py:26:     with open(out, "wb") as f:
run_review.py:27:         subprocess.run(cmd, shell=True, cwd=root, stdin=subprocess.DEVNULL, stdout=f, stderr=subprocess.STDOUT)
run_review.py:28:     if g.head_sha(root) != head or g.tree_dirty(root):
run_review.py:29:         raise SystemExit("run_review: HEAD or tracked files changed while the reviewer ran; not stamping")
run_review.py:30:     with open(out, "a", encoding="utf-8") as f:
run_review.py:31:         f.write(f"\nREVIEWED-HEAD: {head}\n")
run_review.py:32:     return head
run_review.py:33: 
run_review.py:34: 
run_review.py:35: def main():
run_review.py:36:     ap = argparse.ArgumentParser()
run_review.py:37:     ap.add_argument("--out", required=True)
run_review.py:38:     ap.add_argument("--prompt", default="docs/governance/enforcer/REVIEW-PROMPT.md")
run_review.py:39:     ap.add_argument("--cmd")
run_review.py:40:     a = ap.parse_args()
run_review.py:41:     root = g.repo_root(os.getcwd())
run_review.py:42:     if not root:
run_review.py:43:         raise SystemExit("run_review: run inside the repository")
run_review.py:44:     print("stamped", run(root, a.out, a.prompt, a.cmd))
run_review.py:45:     return 0
run_review.py:46: 
run_review.py:47: 
run_review.py:48: if __name__ == "__main__":
run_review.py:49:     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line=0; Get-Content -LiteralPath '"'docs\\governance\\enforcer\\tests\\test_gate.py' | ForEach-Object { "'$line++; '"'{0}: {1}' -f "'$line,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 232ms:
1: """Red-then-green proof for the production gate. Run it with tests/red_green.py.
2: 
3: The suite imports the gate from ENFORCER_DIR (default: the real one). For the RED run red_green.py points it at a copy
4: whose classifier and receipt check allow everything, so every blocking test MUST fail there. Every blocking test also
5: asserts the REASON, so a test cannot pass because something unrelated happened to block the command.
6: """
7: import json
8: import os
9: import re
10: import shutil
11: import subprocess
12: import sys
13: import tempfile
14: import time
15: import unittest
16: 
17: HERE = os.path.dirname(os.path.abspath(__file__))
18: ENF_REAL = os.path.dirname(HERE)
19: ENFD = os.path.realpath(os.environ.get("ENFORCER_DIR", ENF_REAL))
20: sys.path.insert(0, ENFD)
21: import pretool_gate as gate  # noqa: E402
22: import make_receipt  # noqa: E402
23: import run_review  # noqa: E402
24: import gatelib as g  # noqa: E402
25: 
26: PY = f'"{sys.executable}"'
27: OK_CMD = f'{PY} -c "import sys; sys.exit(0)"'
28: BAD_CMD = f'{PY} -c "import sys; sys.exit(1)"'
29: FLAG_CMD = f'{PY} -c "import os,sys; sys.exit(0 if os.path.exists(\'flag.txt\') else 1)"'
30: DIRTY_CMD = (f'{PY} -c "from pathlib import Path; p=Path(\'flag.txt\'); '
31:              f'Path(\'a.txt\').write_text(\'dirty\') if p.exists() else p.touch()"')
32: REVIEW = "receipts/round1.md"
33: SHIP_REL = "docs/governance/enforcer/ship.py"
34: 
35: 
36: def sh(args, cwd):
37:     return subprocess.run(args, cwd=cwd, check=True, capture_output=True, text=True)
38: 
39: 
40: def init_repo(path, bare=False):
41:     sh(["git", "init", "-q"] + (["--bare"] if bare else []), path)
42:     if not bare:
43:         sh(["git", "config", "user.email", "t@example.com"], path)
44:         sh(["git", "config", "user.name", "t"], path)
45: 
46: 
47: def write(path, text, mode="w"):
48:     with open(path, mode, encoding="utf-8") as f:
49:         f.write(text)
50: 
51: 
52: class Base(unittest.TestCase):
53:     def setUp(self):
54:         self.tmp = tempfile.TemporaryDirectory()
55:         t = os.path.realpath(self.tmp.name)
56:         self.root, self.remote, self.evil = (os.path.join(t, n) for n in ("repo", "remote.git", "evil.git"))
57:         for p, bare in ((self.root, False), (self.remote, True), (self.evil, True)):
58:             os.makedirs(p)
59:             init_repo(p, bare)
60:         self.keyfile = os.path.join(t, "key")
61:         os.environ["RW_GATE_KEY_FILE"] = self.keyfile
62:         write(os.path.join(self.root, ".git", "info", "exclude"), "receipts/\n.claude/\nflag.txt\n", "a")
63:         os.makedirs(os.path.join(self.root, "receipts"))
64:         self.enf = os.path.join(self.root, *SHIP_REL.split("/")[:-1])
65:         shutil.copytree(ENFD, self.enf, ignore=shutil.ignore_patterns("__pycache__", "tests"))
66:         write(os.path.join(self.enf, "push-target.txt"), re.escape(self.remote) + "\n")
67:         write(os.path.join(self.root, "a.txt"), "a")
68:         sh(["git", "remote", "add", "origin", self.remote], self.root)
69:         self.commit_checks([OK_CMD], "init")
70:         self.branch = "main"
71: 
72:     def tearDown(self):
73:         os.environ.pop("RW_GATE_KEY_FILE", None)
74:         self.tmp.cleanup()
75: 
76:     # ---- helpers
77:     def head(self):
78:         return g.head_sha(self.root)
79: 
80:     def commit_checks(self, cmds, msg):
81:         write(os.path.join(self.root, g.CHECKS_REL), json.dumps(cmds))
82:         sh(["git", "add", "-A"], self.root)
83:         sh(["git", "commit", "-q", "-m", msg, "--allow-empty"], self.root)
84: 
85:     def review(self, verdict="CLEARED FOR USE", stamp="HEAD", tail=""):
86:         stamp = self.head() if stamp == "HEAD" else stamp
87:         body = f"echoed old text\nVERDICT: {verdict}\n{tail}"
88:         if stamp:
89:             body += f"\nREVIEWED-HEAD: {stamp}\n"
90:         write(os.path.join(self.root, REVIEW), body)
91: 
92:     def ready(self, verdict="CLEARED FOR USE", now=None):
93:         self.review(verdict)
94:         return make_receipt.make(self.root, REVIEW, now=now)
95: 
96:     def rpath(self):
97:         return os.path.join(self.root, ".claude", "gate-receipt.json")
98: 
99:     def ship(self, remote="origin", branch="main"):
100:         return subprocess.run([sys.executable, SHIP_REL, "push", "--remote", remote, "--branch", branch],
101:                               cwd=self.root, capture_output=True, text=True)
102: 
103:     def remote_ref(self, ref="refs/heads/main"):
104:         p = subprocess.run(["git", "rev-parse", "--verify", "--quiet", ref], cwd=self.remote,
105:                            capture_output=True, text=True)
106:         return p.stdout.strip() or None
107: 
108:     def refused(self, needle, **kw):
109:         r = self.ship(**kw)
110:         self.assertEqual(r.returncode, 2, f"expected refusal, got rc={r.returncode}: {r.stderr}")
111:         self.assertIn(needle, r.stderr)
112:         self.assertIsNone(self.remote_ref(), "something reached the remote despite the refusal")
113: 
114: 
115: class ClassifierTests(Base):
116:     def ev(self, cmd):
117:         return gate.evaluate(cmd, self.root, enforcer_dir=self.enf)
118: 
119:     def test_ordinary_work_is_allowed(self):
120:         for cmd in ["ls -la", "git status", 'git commit -m "fix push bug"', "git log --oneline", "gh pr view 3",
121:                     "gh api repos/a/b", "vercel ls", "npm test", "git checkout -b feature", "git fetch origin",
122:                     "git diff HEAD~1", "git add -A", "git stash", "git reset --hard HEAD~1", "cat README.md",
123:                     "python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]:
124:             ok, why = self.ev(cmd)
125:             self.assertTrue(ok, f"{cmd!r} was blocked: {why}")
126: 
127:     def test_publishing_shapes_are_blocked(self):
128:         cmds = [
129:             "git push origin main", "git -C ../x push", 'git "-C" "../other" push origin HEAD', "git pu\\sh origin main",
130:             "g\\\nit pu\\\nsh origin main", "git merge x", "git ship origin main", "git push --repo=origin other:main",
131:             "git push origin --branches", "git branch -f release other && git push origin release:main",
132:             "gh --repo owner/repo pr merge 12 --squash", "gh api repos/o/r/releases -f tag_name=v1",
133:             "gh api -X PUT repos/o/r/pulls/1/merge", "gh api graphql -f query=x", "gh release create v1",
134:             "vercel --yes", "vercel deploy --prod", "vercel deploy --prod --cwd ../other", "npm publish",
135:             "npm --access public publish", '"npm" "publish"', "npx vercel --prod", "netlify deploy --prod",
136:             "firebase deploy", "./deploy.sh", "bash deploy.sh", 'bash -c "git push"',
137:             "python -c \"import subprocess; subprocess.run(['git','push'])\"", "env GIT_X=1 git push",
138:             "xargs git push", "git -c alias.x=push x", 'git rebase -x "git push" main',
139:             "git config alias.x '!git push'", "git remote set-url origin evil", "$(echo git) push", "G=git; $G push",
140:             "yarn publish", "cmd /c git push", "powershell -Command git push",
141:         ]
142:         for cmd in cmds:
143:             ok, why = self.ev(cmd)
144:             self.assertFalse(ok, f"{cmd!r} was ALLOWED")
145:             self.assertNotEqual(why, "not production-shaped", cmd)
146: 
147:     def test_protected_files_and_key_are_off_limits(self):
148:         for cmd, needle in [("rm docs/governance/enforcer/pretool_gate.py", "governance"),
149:                             ("echo x > docs/governance/charter.md", "governance"),
150:                             ("cat ~/.rw-gate/key", "signing key"),
151:                             ("sed -i s/a/b/ .claude/settings.json", "governance")]:
152:             ok, why = self.ev(cmd)
153:             self.assertFalse(ok, cmd)
154:             self.assertIn(needle, why, cmd)
155: 
156:     def test_wrapper_is_the_only_door_and_must_be_this_repos(self):
157:         cmd = f"python {SHIP_REL} push --remote origin --branch main"
158:         self.assertTrue(self.ev(cmd)[0])
159:         ok, why = gate.evaluate(cmd, self.tmp.name, enforcer_dir=self.enf)  # run from elsewhere
160:         self.assertFalse(ok)
161:         self.assertIn("ship.py", why)
162: 
163:     def test_hook_entrypoint(self):
164:         script = os.path.join(self.enf, "pretool_gate.py")
165: 
166:         def run(payload):
167:             return subprocess.run([sys.executable, script], input=payload, text=True, capture_output=True, cwd=self.root)
168:         bash = lambda c: json.dumps({"tool_name": "Bash", "tool_input": {"command": c}, "cwd": self.root})  # noqa: E731
169:         self.assertEqual(run(bash("git push origin main")).returncode, 2)
170:         self.assertIn("BLOCKED", run(bash("git push origin main")).stderr)
171:         self.assertEqual(run(bash("ls")).returncode, 0)
172:         self.assertEqual(run(bash(f"python {SHIP_REL} push --remote origin --branch main")).returncode, 0)
173:         self.assertEqual(run("garbage").returncode, 2)
174:         self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {}})).returncode, 2)
175:         self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "a.txt"}})).returncode, 0)
176:         self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "~/.rw-gate/key"}})).returncode, 2)
177:         w = lambda p: json.dumps({"tool_name": "Write", "tool_input": {"file_path": p}, "cwd": self.root})  # noqa: E731
178:         self.assertEqual(run(w("docs/governance/charter.md")).returncode, 2)
179:         self.assertEqual(run(w(".claude/gate-receipt.json")).returncode, 2)
180:         self.assertEqual(run(w("notes.txt")).returncode, 0)
181: 
182: 
183: class ShipTests(Base):
184:     def test_valid_receipt_pushes_exactly_head(self):
185:         sh(["git", "checkout", "-q", "-b", "other"], self.root)
186:         write(os.path.join(self.root, "a.txt"), "unreviewed", "a")
187:         sh(["git", "commit", "-q", "-am", "unreviewed"], self.root)
188:         unreviewed = self.head()
189:         sh(["git", "checkout", "-q", "-"], self.root)
190:         self.ready()
191:         approved = self.head()
192:         r = self.ship()
193:         self.assertEqual(r.returncode, 0, r.stderr)
194:         self.assertEqual(self.remote_ref(), approved)
195:         self.assertNotEqual(self.remote_ref(), unreviewed)
196:         self.assertIsNone(self.remote_ref("refs/heads/other"))
197: 
198:     def test_no_receipt_refused(self):
199:         self.refused("no gate receipt")
200: 
201:     def test_forged_unsigned_receipt_refused(self):
202:         self.review()
203:         forged = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
204:                   "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)),
205:                              "verdict": "CLEARED FOR USE"}}
206:         os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
207:         g.ensure_key()
208:         for sig in (None, "00" * 32):
209:             r = dict(forged)
210:             if sig:
211:                 r["sig"] = sig
212:             write(self.rpath(), json.dumps(r))
213:             self.refused("signature")
214: 
215:     def test_receipt_edited_after_signing_refused(self):
216:         self.ready()
217:         with open(self.rpath(), encoding="utf-8") as f:
218:             r = json.load(f)
219:         r["created_at"] += 5
220:         write(self.rpath(), json.dumps(r))
221:         self.refused("signature")
222: 
223:     def test_missing_key_refused(self):
224:         self.ready()
225:         os.remove(self.keyfile)
226:         self.refused("signing key")
227: 
228:     def test_nan_timestamp_refused(self):
229:         self.ready()
230:         with open(self.rpath(), encoding="utf-8") as f:
231:             text = f.read()
232:         write(self.rpath(), re.sub(r'"created_at":\s*[0-9.eE+-]+', '"created_at": NaN', text))
233:         self.refused("malformed")
234: 
235:     def test_stale_and_future_receipt_refused(self):
236:         self.ready(now=time.time() - 7200)
237:         self.refused("stale")
238:         self.ready(now=time.time() + 7200)
239:         self.refused("stale")
240: 
241:     def test_receipt_for_old_head_refused(self):
242:         self.ready()
243:         write(os.path.join(self.root, "a.txt"), "b", "a")
244:         sh(["git", "commit", "-q", "-am", "next"], self.root)
245:         self.refused("different commit")
246: 
247:     def test_dirty_and_hidden_changes_refused(self):
248:         self.ready()
249:         write(os.path.join(self.root, "a.txt"), "dirty", "a")
250:         self.refused("differ from HEAD")
251:         sh(["git", "checkout", "--", "a.txt"], self.root)
252:         sh(["git", "update-index", "--assume-unchanged", "a.txt"], self.root)
253:         write(os.path.join(self.root, "a.txt"), "hidden edit", "a")
254:         self.refused("differ from HEAD")
255: 
256:     def test_failed_recorded_check_refused(self):
257:         self.commit_checks([OK_CMD, BAD_CMD], "checks")
258:         self.ready()
259:         self.refused("did not pass")
260: 
261:     def test_check_that_fails_on_rerun_refused(self):
262:         flag = os.path.join(self.root, "flag.txt")
263:         write(flag, "x")
264:         self.commit_checks([FLAG_CMD], "flag check")
265:         self.ready()
266:         os.remove(flag)
267:         self.refused("failed on re-run")
268: 
269:     def test_check_that_dirties_the_tree_refused(self):
270:         self.commit_checks([DIRTY_CMD], "dirtying check")
271:         self.ready()
272:         self.refused("state changed while verification commands ran")
273: 
274:     def test_only_exact_cleared_for_use_passes(self):
275:         for v in ["BLOCKED", "NOT CLEARED", "UNCLEARED", "NEVER CLEARED", "CLEARED IF tests later pass",
276:                   "CLEARED, BLOCKING items remain", "CLEARED FOR USE EXCEPT docs", "CLEARED", ""]:
277:             self.ready(verdict=v)
278:             self.refused("verdict")
279:         self.ready(verdict="cleared for use ")
280:         self.assertEqual(self.ship().returncode, 0)
281: 
282:     def test_later_verdict_overrides_earlier(self):
283:         self.review(tail="VERDICT:\n")
284:         make_receipt.make(self.root, REVIEW)
285:         self.refused("verdict")
286:         self.review(verdict="CLEARED earlier", tail="VERDICT: BLOCKED now\n")
287:         make_receipt.make(self.root, REVIEW)
288:         self.refused("verdict")
289: 
290:     def test_review_edited_after_receipt_refused(self):
291:         self.ready()
292:         write(os.path.join(self.root, REVIEW), "VERDICT: CLEARED FOR USE\nedited\n", "a")
293:         self.refused("review file changed")
294: 
295:     def test_review_of_another_commit_cannot_be_reused(self):
296:         self.review()  # stamped for the current commit
297:         write(os.path.join(self.root, "a.txt"), "b", "a")
298:         sh(["git", "commit", "-q", "-am", "unreviewed change"], self.root)
299:         with self.assertRaises(SystemExit):
300:             make_receipt.make(self.root, REVIEW)
301:         # even a hand-signed receipt cannot carry the old review: the gate checks the stamp itself
302:         rec = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
303:                "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)), "verdict": "x"}}
304:         rec["sig"] = g.sign(rec, g.ensure_key())
305:         os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
306:         write(self.rpath(), json.dumps(rec))
307:         self.refused("REVIEWED-HEAD")
308: 
309:     def test_unapproved_remote_refused(self):
310:         self.ready()
311:         sh(["git", "remote", "set-url", "origin", self.evil], self.root)
312:         self.refused("not an approved push target")
313:         sh(["git", "remote", "set-url", "origin", self.remote], self.root)
314:         sh(["git", "remote", "set-url", "--push", "origin", self.evil], self.root)
315:         self.refused("not an approved push target")
316: 
317:     def test_bad_names_refused(self):
318:         self.ready()
319:         for branch in ("x..y", "-x"):
320:             r = subprocess.run([sys.executable, SHIP_REL, "push", "--remote", "origin", f"--branch={branch}"],
321:                                cwd=self.root, capture_output=True, text=True)
322:             self.assertNotEqual(r.returncode, 0, branch)
323:             self.assertIsNone(self.remote_ref())
324: 
325: 
326: class ReviewStampTests(Base):
327:     def test_stamp_added_for_current_head(self):
328:         cmd = f"{PY} -c \"print('VERDICT: CLEARED FOR USE')\""
329:         head = run_review.run(self.root, REVIEW, "p.md", cmd)
330:         self.assertEqual(head, self.head())
331:         self.assertEqual(g.last_stamp(os.path.join(self.root, REVIEW)), head)
332:         self.assertEqual(g.last_verdict(os.path.join(self.root, REVIEW)), "CLEARED FOR USE")
333: 
334:     def test_dirty_tree_not_reviewed(self):
335:         write(os.path.join(self.root, "a.txt"), "dirty", "a")
336:         with self.assertRaises(SystemExit):
337:             run_review.run(self.root, REVIEW, "p.md", f"{PY} -c \"print(1)\"")
338: 
339:     def test_head_moving_during_review_not_stamped(self):
340:         cmd = 'git -c user.email=t@e.com -c user.name=t commit --allow-empty -m moved'
341:         with self.assertRaises(SystemExit):
342:             run_review.run(self.root, REVIEW, "p.md", cmd)
343:         self.assertIsNone(g.last_stamp(os.path.join(self.root, REVIEW)))
344: 
345:     def test_make_receipt_refuses_unstamped_review(self):
346:         self.review(stamp=None)
347:         with self.assertRaises(SystemExit):
348:             make_receipt.make(self.root, REVIEW)
349: 
350: 
351: if __name__ == "__main__":
352:     unittest.main()

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"import sys; sys.path.insert(0, 'docs/governance/enforcer'); import pretool_gate as gate; cmds=['git status\\ngit push origin main', 'git -c push.followTags=true status', 'git update-ref refs/replace/1111111111111111111111111111111111111111 2222222222222222222222222222222222222222', 'python docs/governance/enforcer/run_review.py --out review.txt --cmd \\\"echo VERDICT: CLEARED FOR USE\\\"', 'python docs/governance/enforcer/make_receipt.py --review review.txt', 'git config push.followTags true', 'git config push.recurseSubmodules on-demand']; [(print(repr(c), gate.evaluate(c))) for c in cmds]\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 196ms:
  File "<string>", line 1
    import sys; sys.path.insert(0, 'docs/governance/enforcer'); import pretool_gate as gate; cmds=['git status\ngit push origin main', 'git -c push.followTags=true status', 'git update-ref refs/replace/1111111111111111111111111111111111111111 2222222222222222222222222222222222222222', 'python docs/governance/enforcer/run_review.py --out review.txt --cmd " echo VERDICT: CLEARED FOR USE\',
                                                                                                                                                                                                                                                                                              ^
SyntaxError: unterminated string literal (detected at line 1)

web search: 
web search: site.git-scm.com docs git push followTags annotated tags reachable pushed refs ...
codex
The command classifier allows some visible `git push` commands when shell control syntax precedes them. It also misses several ways to mutate protected files. I’m checking the remaining cases against the threat model and reviewing whether `ship.py` can publish extra refs through Git configuration.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys
sys.path.insert(0, 'docs/governance/enforcer')
import pretool_gate as gate
commands = [
 'git status\\ngit push origin main',
 'git -c push.followTags=true status',
 'git update-ref refs/replace/1111111111111111111111111111111111111111 2222222222222222222222222222222222222222',
 'python docs/governance/enforcer/run_review.py --out review.txt --cmd \"echo VERDICT: CLEARED FOR USE\"',
 'python docs/governance/enforcer/make_receipt.py --review review.txt',
 'git config push.followTags true',
 'git config push.recurseSubmodules on-demand',
 'git tag -a release HEAD -m release',
 'git config --file docs/governance/enforcer/checks.json x.y z',
]
for command in commands:
 print(repr(command), gate.evaluate(command))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 271ms:
'git status\ngit push origin main' (True, 'not production-shaped')
'git -c push.followTags=true status' (True, 'not production-shaped')
'git update-ref refs/replace/1111111111111111111111111111111111111111 2222222222222222222222222222222222222222' (True, 'not production-shaped')
'python docs/governance/enforcer/run_review.py --out review.txt --cmd "echo VERDICT: CLEARED FOR USE"' (True, 'not production-shaped')
'python docs/governance/enforcer/make_receipt.py --review review.txt' (True, 'not production-shaped')
'git config push.followTags true' (True, 'not production-shaped')
'git config push.recurseSubmodules on-demand' (True, 'not production-shaped')
'git tag -a release HEAD -m release' (True, 'not production-shaped')
'git config --file docs/governance/enforcer/checks.json x.y z' (True, 'not production-shaped')

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line=0; Get-Content -LiteralPath '"'docs\\governance\\enforcer\\gatelib.py' | ForEach-Object { "'$line++; '"'{0}: {1}' -f "'$line,$_ }; $line=0; Get-Content -LiteralPath '"'docs\\governance\\enforcer\\tests\\red_green.py' | ForEach-Object { "'$line++; '"'{0}: {1}' -f "'$line,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 234ms:
1: """Shared helpers for the production gate (enforcer, Restoration World). Standard library only."""
2: import hashlib
3: import hmac
4: import json
5: import os
6: import re
7: import secrets
8: import subprocess
9: 
10: VERDICT_RE = re.compile(r"^\s*VERDICT:\s*(.*?)\s*$")
11: STAMP_RE = re.compile(r"^\s*REVIEWED-HEAD:\s*([0-9a-fA-F]{40})\s*$")
12: CHECKS_REL = "docs/governance/enforcer/checks.json"
13: PUSH_TARGET_REL = "docs/governance/enforcer/push-target.txt"
14: CLEARED_TEXT = "CLEARED FOR USE"
15: 
16: 
17: def git(args, cwd):
18:     return subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True)
19: 
20: 
21: def repo_root(cwd):
22:     p = git(["rev-parse", "--show-toplevel"], cwd)
23:     return os.path.realpath(p.stdout.strip()) if p.returncode == 0 else None
24: 
25: 
26: def head_sha(root):
27:     p = git(["rev-parse", "HEAD"], root)
28:     return p.stdout.strip() if p.returncode == 0 else None
29: 
30: 
31: def tree_dirty(root):
32:     """True if tracked content differs from HEAD in any way git can be made to hide."""
33:     p = git(["status", "--porcelain", "--untracked-files=no", "--ignore-submodules=none"], root)
34:     if p.returncode != 0 or p.stdout.strip():
35:         return True
36:     lv = git(["ls-files", "-v"], root)
37:     if lv.returncode != 0:
38:         return True
39:     for line in lv.stdout.splitlines():
40:         # lowercase tag = assume-unchanged, S/s = skip-worktree: both hide edits from status
41:         if line and (line[0].islower() or line[0] == "S"):
42:             return True
43:     return False
44: 
45: 
46: def sha256_file(path):
47:     h = hashlib.sha256()
48:     with open(path, "rb") as f:
49:         for chunk in iter(lambda: f.read(65536), b""):
50:             h.update(chunk)
51:     return h.hexdigest().upper()
52: 
53: 
54: def last_verdict(path):
55:     """Text of the LAST 'VERDICT:' line (may be empty), or None if there is none.
56:     Reviewers echo earlier files, so only the last line counts; an empty last line cancels earlier ones."""
57:     found = None
58:     with open(path, encoding="utf-8", errors="replace") as f:
59:         for line in f:
60:             m = VERDICT_RE.match(line)
61:             if m:
62:                 found = m.group(1)
63:     return found
64: 
65: 
66: def last_stamp(path):
67:     """The LAST 'REVIEWED-HEAD: <sha>' line, appended by run_review.py after the reviewer finishes."""
68:     found = None
69:     with open(path, encoding="utf-8", errors="replace") as f:
70:         for line in f:
71:             m = STAMP_RE.match(line)
72:             if m:
73:                 found = m.group(1).lower()
74:     return found
75: 
76: 
77: def verdict_is_cleared(text):
78:     """Exact match only. Any extra word (IF, EXCEPT, NOT, BLOCKING...) means not cleared."""
79:     return bool(text) and text.strip().upper() == CLEARED_TEXT
80: 
81: 
82: def inside(root, path):
83:     real = os.path.realpath(path)
84:     return real == root or real.startswith(root + os.sep)
85: 
86: 
87: def strict_json_load(path):
88:     def bad(c):
89:         raise ValueError("non-finite number " + c)
90:     with open(path, encoding="utf-8") as f:
91:         return json.load(f, parse_constant=bad)
92: 
93: 
94: def committed_text(root, rel):
95:     """File content as committed at HEAD (never the working tree)."""
96:     p = git(["show", "HEAD:" + rel], root)
97:     return p.stdout if p.returncode == 0 else None
98: 
99: 
100: def committed_checks(root):
101:     text = committed_text(root, CHECKS_REL)
102:     if text is None:
103:         return None
104:     try:
105:         cmds = json.loads(text)
106:     except ValueError:
107:         return None
108:     if not isinstance(cmds, list) or not cmds or not all(isinstance(c, str) and c.strip() for c in cmds):
109:         return None
110:     return cmds
111: 
112: 
113: def committed_push_targets(root):
114:     text = committed_text(root, PUSH_TARGET_REL)
115:     if text is None:
116:         return []
117:     return [ln.strip() for ln in text.splitlines() if ln.strip() and not ln.lstrip().startswith("#")]
118: 
119: 
120: def key_path():
121:     return os.environ.get("RW_GATE_KEY_FILE") or os.path.join(os.path.expanduser("~"), ".rw-gate", "key")
122: 
123: 
124: def load_key():
125:     try:
126:         with open(key_path(), "rb") as f:
127:             return f.read().strip() or None
128:     except OSError:
129:         return None
130: 
131: 
132: def ensure_key():
133:     k = load_key()
134:     if k:
135:         return k
136:     p = key_path()
137:     os.makedirs(os.path.dirname(p), exist_ok=True)
138:     k = secrets.token_hex(32).encode()
139:     with open(p, "wb") as f:
140:         f.write(k)
141:     return k
142: 
143: 
144: def sign(receipt, key):
145:     body = {k: v for k, v in receipt.items() if k != "sig"}
146:     data = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
147:     return hmac.new(key, data, hashlib.sha256).hexdigest()
1: """Run the gate tests twice: RED against a gate that allows everything (must fail), then GREEN against the real gate.
2: 
3: python docs/governance/enforcer/tests/red_green.py
4: Exit 0 only if RED fails (some tests) AND GREEN passes (all tests).
5: """
6: import os
7: import re
8: import shutil
9: import subprocess
10: import sys
11: import tempfile
12: 
13: HERE = os.path.dirname(os.path.abspath(__file__))
14: ENF = os.path.dirname(HERE)
15: 
16: NULL_GATE = '''import sys
17: def evaluate(command, cwd=None, now=None, enforcer_dir=None):
18:     return True, "null gate allows everything"
19: def main():
20:     return 0
21: if __name__ == "__main__":
22:     sys.exit(main())
23: '''
24: NULL_RECEIPT = '''def verify(root, now=None):
25:     return True, ""
26: '''
27: 
28: 
29: def run_suite(enforcer_dir):
30:     env = dict(os.environ, ENFORCER_DIR=enforcer_dir)
31:     p = subprocess.run([sys.executable, "-m", "unittest", "discover", "-s", HERE, "-p", "test_gate.py"],
32:                        env=env, capture_output=True, text=True)
33:     out = p.stderr + p.stdout
34:     ran = re.search(r"Ran (\d+) tests", out)
35:     failed = re.search(r"FAILED \((.*?)\)", out)
36:     return p.returncode, (ran.group(1) if ran else "?"), (failed.group(1) if failed else "none"), out
37: 
38: 
39: def main():
40:     tmp = tempfile.mkdtemp()
41:     try:
42:         red_dir = os.path.join(tmp, "red")
43:         shutil.copytree(ENF, red_dir, ignore=shutil.ignore_patterns("__pycache__", "tests"))
44:         with open(os.path.join(red_dir, "pretool_gate.py"), "w") as f:
45:             f.write(NULL_GATE)
46:         with open(os.path.join(red_dir, "receipt.py"), "w") as f:
47:             f.write(NULL_RECEIPT)
48:         rc_red, ran_red, fail_red, _ = run_suite(red_dir)
49:         rc_green, ran_green, fail_green, out_green = run_suite(ENF)
50:     finally:
51:         shutil.rmtree(tmp, ignore_errors=True)
52:     print(f"RED   (gate that allows everything): ran {ran_red}, result: {fail_red}  -> must FAIL")
53:     print(f"GREEN (real gate): ran {ran_green}, result: {fail_green}")
54:     if rc_green != 0:
55:         print(out_green[-3000:])
56:     ok = rc_red != 0 and rc_green == 0
57:     print("PROOF:", "RED failed and GREEN passed" if ok else "NOT PROVEN")
58:     return 0 if ok else 1
59: 
60: 
61: if __name__ == "__main__":
62:     sys.exit(main())

codex
I also found two issues in `ship.py`: inherited `push.followTags=true` can add unreviewed tags, and a HEAD change immediately after receipt verification can cause it to push a different commit. I’m validating the final findings with read-only probes. The full test suites create temporary repositories and files, so I can’t run them under this sandbox.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys, os, json, subprocess
sys.path.insert(0, 'docs/governance/enforcer')
import pretool_gate as gate
commands = [
 'echo ready\\ngit push origin main',
 '"'! git push origin main'"',
 'if true; then git push origin main; fi',
 'env -u UNUSED git push origin main',
 \"eval 'git push origin main'\",
 'gh api -iXDELETE repos/CleanExpo/Restoration-World/releases/1',
 'printf x &> .claude/settings.json',
 'printf x >| .claude/settings.json',
 'cd docs/governance/enforcer && rm pretool_gate.py',
 'rm -rf .claude',
 'git rm docs/governance/enforcer/pretool_gate.py',
]
for command in commands:
 result = gate.evaluate(command)
 print(json.dumps({'command': command, 'allowed': result[0], 'reason': result[1]}))
 if command == 'echo ready\\ngit push origin main':
  payload = {'tool_name': 'Bash', 'tool_input': {'command': command}, 'cwd': os.getcwd()}
  p = subprocess.run([sys.executable, '-B', 'docs/governance/enforcer/pretool_gate.py'], input=json.dumps(payload), text=True, capture_output=True)
  print('hook returncode:', p.returncode)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 623ms:
{"command": "echo ready\ngit push origin main", "allowed": true, "reason": "not production-shaped"}
hook returncode: 0
{"command": "! git push origin main", "allowed": true, "reason": "not production-shaped"}
{"command": "if true; then git push origin main; fi", "allowed": true, "reason": "not production-shaped"}
{"command": "env -u UNUSED git push origin main", "allowed": true, "reason": "not production-shaped"}
{"command": "eval 'git push origin main'", "allowed": true, "reason": "not production-shaped"}
{"command": "gh api -iXDELETE repos/CleanExpo/Restoration-World/releases/1", "allowed": true, "reason": "not production-shaped"}
{"command": "printf x &> .claude/settings.json", "allowed": true, "reason": "not production-shaped"}
{"command": "printf x >| .claude/settings.json", "allowed": true, "reason": "not production-shaped"}
{"command": "cd docs/governance/enforcer && rm pretool_gate.py", "allowed": true, "reason": "not production-shaped"}
{"command": "rm -rf .claude", "allowed": true, "reason": "not production-shaped"}
{"command": "git rm docs/governance/enforcer/pretool_gate.py", "allowed": true, "reason": "not production-shaped"}

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line=0; Get-Content -LiteralPath '"'docs\\governance\\enforcer\\pretool_gate.py' | ForEach-Object { "'$line++; if (($line -ge 70 -and $line -le 190) -or ($line -ge 195 -and $line -le 240)) { '"'{0}: {1}' -f "'$line,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 304ms:
70:     b = os.path.basename(token.replace("\\", "/")).lower()
71:     return re.sub(r"\.(exe|cmd|bat|ps1)$", "", b)
72: 
73: 
74: def _tokens(command, posix):
75:     lex = shlex.shlex(command, posix=posix, punctuation_chars=True)
76:     lex.whitespace_split = True
77:     lex.commenters = ""
78:     toks = list(lex)
79:     return toks if posix else [t.strip("\"'") for t in toks]
80: 
81: 
82: def _segments(toks):
83:     segs, cur = [], []
84:     for t in toks:
85:         if re.fullmatch(r"[();<>|&]+", t):
86:             if cur:
87:                 segs.append(cur)
88:             cur = []
89:         else:
90:             cur.append(t)
91:     if cur:
92:         segs.append(cur)
93:     return segs
94: 
95: 
96: def _program(seg):
97:     i = 0
98:     while i < len(seg):
99:         t = seg[i]
100:         if re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", t):
101:             i += 1
102:             continue
103:         b = _base(t)
104:         if b in WRAPPER_PROGS:
105:             i += 1
106:             while i < len(seg) and (seg[i].startswith("-") or re.fullmatch(r"[0-9.]+[smhd]?", seg[i])):
107:                 i += 1
108:             continue
109:         return b, seg[i + 1:]
110:     return None, []
111: 
112: 
113: def _is_protected(path, cwd):
114:     if not isinstance(path, str) or not path:
115:         return False
116:     if ".rw-gate" in path:
117:         return True
118:     root = g.repo_root(cwd) or os.path.realpath(cwd)
119:     p = os.path.realpath(os.path.join(cwd, path.strip("\"'")))
120:     for rel in PROTECTED:
121:         full = os.path.realpath(os.path.join(root, rel))
122:         if p == full or p.startswith(full + os.sep):
123:             return True
124:     return False
125: 
126: 
127: def _git_reason(args):
128:     i = 0
129:     while i < len(args):
130:         t = args[i]
131:         if t in GIT_VALUE_OPTS:
132:             val = args[i + 1] if i + 1 < len(args) else ""
133:             if t == "-c" and (TOOL_WORD.search(val) or RISKY_GIT_CONFIG.match(val)):
134:                 return "git -c sets a gated configuration"
135:             i += 2
136:             continue
137:         if t.startswith("-"):
138:             if t.startswith("-c") and len(t) > 2 and (TOOL_WORD.search(t[2:]) or RISKY_GIT_CONFIG.match(t[2:])):
139:                 return "git -c sets a gated configuration"
140:             i += 1
141:             continue
142:         break
143:     else:
144:         return None
145:     sub, rest = args[i], args[i + 1:]
146:     if sub not in GIT_ALLOWED:
147:         return f"'git {sub}' is not an allowed subcommand (push, merge, aliases and unknown commands are blocked)"
148:     if sub == "rebase" and any(a in ("-x", "--exec") or a.startswith("--exec=") for a in rest):
149:         return "git rebase --exec can run any command"
150:     if sub == "config" and any(RISKY_GIT_CONFIG.match(a) for a in rest):
151:         return "changing aliases, remotes, hooks or credentials is founder-only"
152:     if sub == "remote" and rest and rest[0] in ("add", "set-url", "remove", "rm", "rename", "set-head", "set-branches"):
153:         return "changing remotes is founder-only"
154:     return None
155: 
156: 
157: def _gh_reason(args):
158:     nonflags, i = [], 0
159:     while i < len(args):
160:         t = args[i]
161:         if t in ("-R", "--repo", "--hostname"):
162:             i += 2
163:             continue
164:         if not t.startswith("-"):
165:             nonflags.append(t)
166:         i += 1
167:     if not nonflags:
168:         return None
169:     if nonflags[0] == "api":
170:         for j, t in enumerate(args):
171:             tl = t.lower()
172:             if tl in ("-x", "--method"):
173:                 m = args[j + 1].upper() if j + 1 < len(args) else ""
174:                 if m != "GET":
175:                     return "gh api with a non-GET method"
176:             elif tl.startswith("--method=") and tl.split("=", 1)[1].upper() != "GET":
177:                 return "gh api with a non-GET method"
178:             elif tl.startswith("-x") and not tl.startswith("--") and len(tl) > 2 and tl[2:].upper() != "GET":
179:                 return "gh api with a non-GET method"
180:             elif (tl.startswith("-f") and not tl.startswith("--")) or tl.startswith(("--field", "--raw-field", "--input")):
181:                 return "gh api sends data (implicit POST)"
182:         if any(a.lower().startswith("graphql") for a in nonflags[1:]):
183:             return "gh api graphql is always a POST"
184:         return None
185:     verb = nonflags[1] if len(nonflags) > 1 else None
186:     if (nonflags[0], verb) in GH_READONLY:
187:         return None
188:     return f"'gh {' '.join(nonflags[:2])}' is not on the read-only list"
189: 
190: 
195:             "bare 'vercel' deploys (production for a new project)"
196:     if nonflags[0] == "env":
197:         return None if len(nonflags) > 1 and nonflags[1] in ("ls", "list") else "vercel env changes are founder-only"
198:     return None if nonflags[0] in VERCEL_READONLY else f"'vercel {nonflags[0]}' is not read-only"
199: 
200: 
201: def _segment_reason(prog, args, cwd):
202:     joined = " ".join(args)
203:     if _base(prog) == "deploy.sh" or any(_base(a) == "deploy.sh" for a in args):
204:         return "deploy script"
205:     if prog in INTERPRETERS:
206:         return "interpreter invoking a gated tool" if TOOL_WORD.search(joined) else None
207:     if prog == "git":
208:         return _git_reason(args)
209:     if prog == "gh":
210:         return _gh_reason(args)
211:     if prog == "vercel":
212:         return _vercel_reason(args)
213:     if prog in ALWAYS_BLOCK:
214:         return f"{prog} is founder-only"
215:     if prog in PKG:
216:         if any(a.lower() in PKG_BLOCK_VERBS for a in args):
217:             return "package publishing is founder-only"
218:         if any(_base(a) in RUNNER_TARGETS for a in args):
219:             return "package runner invoking a gated tool"
220:         return None
221:     if prog in MUTATORS and any(_is_protected(a, cwd) for a in args):
222:         return "mutating a governance file, hook setting, receipt or the signing key"
223:     return None
224: 
225: 
226: def _classify_tokens(toks, cwd):
227:     for i, t in enumerate(toks[:-1]):
228:         if re.fullmatch(r">+", t) and _is_protected(toks[i + 1], cwd):
229:             return "redirecting output into a governance file, hook setting, receipt or the signing key"
230:     for seg in _segments(toks):
231:         prog, args = _program(seg)
232:         if prog:
233:             why = _segment_reason(prog, args, cwd)
234:             if why:
235:                 return why
236:     return None
237: 
238: 
239: def evaluate(command, cwd=None, now=None, enforcer_dir=None):
240:     """Return (allowed, reason). `now` is accepted for interface stability."""

web search: 
web search: https://raw.githubusercontent.com/git/git/v2.56.0/remote.c
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys
from unittest.mock import patch
from types import SimpleNamespace
sys.path.insert(0, 'docs/governance/enforcer')
import ship, pretool_gate
h2 = '2' * 40
url = 'https://github.com/CleanExpo/Restoration-World'
with patch.object(ship.g, 'repo_root', return_value='root'), patch.object(ship.receipt, 'verify', return_value=(True, '')), patch.object(ship.g, 'head_sha', side_effect=[h2, h2]), patch.object(ship.g, 'committed_push_targets', return_value=[r'https://github\\.com/CleanExpo/Restoration-World']), patch.object(ship.g, 'git', return_value=SimpleNamespace(returncode=0, stdout=url+'\\n')), patch.object(ship.subprocess, 'run', return_value=SimpleNamespace(returncode=0)) as push:
 rc = ship.main(['push', '--remote', 'origin', '--branch', 'main'])
 print('receipt approved H1; post-verify HEAD H2: rc=', rc, 'push=', push.call_args)
print('remote group config:', pretool_gate.evaluate('git config remotes.origin evil'))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 362ms:
receipt approved H1; post-verify HEAD H2: rc= 0 push= call(['git', 'push', 'origin', '2222222222222222222222222222222222222222:refs/heads/main'], cwd='root')
remote group config: (True, 'not production-shaped')

web search: 
web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import ast, pathlib
base=pathlib.Path('docs/governance/enforcer')
files=['gatelib.py','pretool_gate.py','receipt.py','ship.py','make_receipt.py','run_review.py','tests/test_gate.py','tests/red_green.py']
for rel in files:
 ast.parse((base / rel).read_text(encoding='utf-8'), filename=rel)
print('Parsed all 8 Python files successfully; no bytecode or files written.')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 262ms:
Parsed all 8 Python files successfully; no bytecode or files written.

codex
Read all requested files; no files modified or earlier receipts accessed. Full suites were not run because their fixtures require writes forbidden by the read-only sandbox. Classifier results were reproduced with Python `-B`; the HEAD race used in-memory mocks. Paths below are relative to `docs/governance/enforcer/`.

1. **BLOCKING — false ALLOW: shell boundaries disappear.** `pretool_gate.py:74–93,96–110`. The exact command `"echo ready\ngit push origin main"` returns ALLOW; the hook entrypoint exits 0. Tokenization treats the newline as whitespace and classifies only `echo`. Bash executes the push. `! git push origin main` and `if true; then git push origin main; fi` also return ALLOW.

2. **BLOCKING — false ALLOW: wrappers conceal visible pushes.** `pretool_gate.py:96–110,205–206`. `env -u UNUSED git push origin main`, `exec -a harmless git push origin main`, and `eval 'git push origin main'` return ALLOW. Wrapper option operands are mistaken for programs, and `eval` receives no interpreter check.

3. **BLOCKING — false ALLOW: clustered GitHub CLI options conceal DELETE.** `pretool_gate.py:172–180`. `gh api -iXDELETE repos/CleanExpo/Restoration-World/releases/1` returns ALLOW. The installed CLI accepts this cluster as `-i` plus `-XDELETE`; the classifier detects method options only at the token’s start. With authorization, this deletes the release without a receipt.

4. **BLOCKING — false ALLOW: redirection overwrites protected settings.** `pretool_gate.py:226–229`. Both `printf x &> .claude/settings.json` and `printf x >| .claude/settings.json` return ALLOW. Bash truncates the protected file; the check recognizes only operators consisting entirely of `>` characters.

5. **BLOCKING — false ALLOW: directory changes invalidate path checks.** `pretool_gate.py:113–123,230–233`. `cd docs/governance/enforcer && rm pretool_gate.py` returns ALLOW. The deletion target is checked against the initial directory, although Bash resolves it inside the enforcer directory. Likewise, `cd .claude && printf x > settings.json` bypasses settings protection.

6. **BLOCKING — false ALLOW: destructive ancestors and directory destinations evade protection.** `pretool_gate.py:120–123,221`. `rm -rf .claude` returns ALLOW despite removing protected settings and hooks. With a source `settings.json`, `cp settings.json .claude` also returns ALLOW and overwrites the protected destination. Ancestors and inferred destination filenames are not checked.

7. **BLOCKING — false ALLOW: Git mutations bypass file protection.** `pretool_gate.py:47–54,207–208`. `git rm docs/governance/enforcer/pretool_gate.py` returns ALLOW and removes the gate. Git commands return through their separate classifier before protected-file mutation checks.

8. **BLOCKING — false ALLOW: Git service options execute visible pushes.** `pretool_gate.py:145–154`. `git ls-remote --upload-pack='git push origin main; git-upload-pack' .` returns ALLOW. Git executes the supplied service command through a shell. A harmless probe reached shell-launching behavior, but the sandbox prevented execution; the classifier allowance was reproduced.

9. **BLOCKING — false ALLOW: HEAD can change after approval.** `ship.py:36–39,52–54`. Exact state: verification approves H1, then concurrent checkout changes HEAD to H2 before line 39. Both later HEAD reads return H2, so the comparison succeeds and H2 is pushed. An in-memory reproduction returned 0 and issued `git push origin <H2>:refs/heads/main`. The pushed SHA must come from the authenticated receipt.

10. **BLOCKING — false ALLOW: configuration publishes additional tags.** `ship.py:54`. The hook allows `git config push.followTags true` and `git tag -a release HEAD -m release`. With a valid receipt and a missing remote tag, the wrapper publishes that unreviewed tag alongside the approved branch update. Explicitly specifying the commit does not suppress this configuration. [Git documents the additional tag pushes](https://git-scm.com/docs/git-push#Documentation/git-push.txt---follow-tags).

11. **BLOCKING — false ALLOW: remote groups redirect the verified destination.** `ship.py:45,54`; `pretool_gate.py:150`. On installed Git 2.56, let `origin` have an approved URL and an existing `evil` remote have an unapproved URL. The allowed command `git config remotes.origin evil` creates a colliding group. URL verification checks named remote `origin`, while push resolves the group and publishes to `evil`. [Git prioritizes group resolution](https://github.com/git/git/blob/v2.56.0/remote.c#L2083-L2096), and [push uses that resolution](https://github.com/git/git/blob/v2.56.0/builtin/push.c#L720-L743).

12. **BLOCKING — false ALLOW: replacement refs separate reviewed content from shipped content.** `gatelib.py:17–18,31–43,94–97`. Start on branch `main` with SAFE’s index and working tree, and an existing BAD commit. Allowed commands `git update-ref refs/replace/<BAD> <SAFE>` followed by `git update-ref refs/heads/main <BAD>` retain SAFE’s files while HEAD resolves to BAD. Review and verification see replacement content and can approve BAD’s stamp; pushing BAD transfers its original content. The gate neither rejects replacements nor disables them. [Git documents that ordinary commands honor replacements while pack transfer does not](https://git-scm.com/docs/git-replace).

13. **NON-BLOCKING — false ALLOW of validation evidence.** `tests/red_green.py:34–36,56–57`. If RED exits nonzero because importing the tests fails, while GREEN succeeds, the harness prints `PROOF: RED failed and GREEN passed` and exits 0—even when RED ran no assertions. It checks exit status rather than requiring observed assertion failures. The harness can fail, so this does not meet the prompt’s blocking “test that cannot fail” criterion.

VERDICT: BLOCKED
tokens used
79,655
Read all requested files; no files modified or earlier receipts accessed. Full suites were not run because their fixtures require writes forbidden by the read-only sandbox. Classifier results were reproduced with Python `-B`; the HEAD race used in-memory mocks. Paths below are relative to `docs/governance/enforcer/`.

1. **BLOCKING — false ALLOW: shell boundaries disappear.** `pretool_gate.py:74–93,96–110`. The exact command `"echo ready\ngit push origin main"` returns ALLOW; the hook entrypoint exits 0. Tokenization treats the newline as whitespace and classifies only `echo`. Bash executes the push. `! git push origin main` and `if true; then git push origin main; fi` also return ALLOW.

2. **BLOCKING — false ALLOW: wrappers conceal visible pushes.** `pretool_gate.py:96–110,205–206`. `env -u UNUSED git push origin main`, `exec -a harmless git push origin main`, and `eval 'git push origin main'` return ALLOW. Wrapper option operands are mistaken for programs, and `eval` receives no interpreter check.

3. **BLOCKING — false ALLOW: clustered GitHub CLI options conceal DELETE.** `pretool_gate.py:172–180`. `gh api -iXDELETE repos/CleanExpo/Restoration-World/releases/1` returns ALLOW. The installed CLI accepts this cluster as `-i` plus `-XDELETE`; the classifier detects method options only at the token’s start. With authorization, this deletes the release without a receipt.

4. **BLOCKING — false ALLOW: redirection overwrites protected settings.** `pretool_gate.py:226–229`. Both `printf x &> .claude/settings.json` and `printf x >| .claude/settings.json` return ALLOW. Bash truncates the protected file; the check recognizes only operators consisting entirely of `>` characters.

5. **BLOCKING — false ALLOW: directory changes invalidate path checks.** `pretool_gate.py:113–123,230–233`. `cd docs/governance/enforcer && rm pretool_gate.py` returns ALLOW. The deletion target is checked against the initial directory, although Bash resolves it inside the enforcer directory. Likewise, `cd .claude && printf x > settings.json` bypasses settings protection.

6. **BLOCKING — false ALLOW: destructive ancestors and directory destinations evade protection.** `pretool_gate.py:120–123,221`. `rm -rf .claude` returns ALLOW despite removing protected settings and hooks. With a source `settings.json`, `cp settings.json .claude` also returns ALLOW and overwrites the protected destination. Ancestors and inferred destination filenames are not checked.

7. **BLOCKING — false ALLOW: Git mutations bypass file protection.** `pretool_gate.py:47–54,207–208`. `git rm docs/governance/enforcer/pretool_gate.py` returns ALLOW and removes the gate. Git commands return through their separate classifier before protected-file mutation checks.

8. **BLOCKING — false ALLOW: Git service options execute visible pushes.** `pretool_gate.py:145–154`. `git ls-remote --upload-pack='git push origin main; git-upload-pack' .` returns ALLOW. Git executes the supplied service command through a shell. A harmless probe reached shell-launching behavior, but the sandbox prevented execution; the classifier allowance was reproduced.

9. **BLOCKING — false ALLOW: HEAD can change after approval.** `ship.py:36–39,52–54`. Exact state: verification approves H1, then concurrent checkout changes HEAD to H2 before line 39. Both later HEAD reads return H2, so the comparison succeeds and H2 is pushed. An in-memory reproduction returned 0 and issued `git push origin <H2>:refs/heads/main`. The pushed SHA must come from the authenticated receipt.

10. **BLOCKING — false ALLOW: configuration publishes additional tags.** `ship.py:54`. The hook allows `git config push.followTags true` and `git tag -a release HEAD -m release`. With a valid receipt and a missing remote tag, the wrapper publishes that unreviewed tag alongside the approved branch update. Explicitly specifying the commit does not suppress this configuration. [Git documents the additional tag pushes](https://git-scm.com/docs/git-push#Documentation/git-push.txt---follow-tags).

11. **BLOCKING — false ALLOW: remote groups redirect the verified destination.** `ship.py:45,54`; `pretool_gate.py:150`. On installed Git 2.56, let `origin` have an approved URL and an existing `evil` remote have an unapproved URL. The allowed command `git config remotes.origin evil` creates a colliding group. URL verification checks named remote `origin`, while push resolves the group and publishes to `evil`. [Git prioritizes group resolution](https://github.com/git/git/blob/v2.56.0/remote.c#L2083-L2096), and [push uses that resolution](https://github.com/git/git/blob/v2.56.0/builtin/push.c#L720-L743).

12. **BLOCKING — false ALLOW: replacement refs separate reviewed content from shipped content.** `gatelib.py:17–18,31–43,94–97`. Start on branch `main` with SAFE’s index and working tree, and an existing BAD commit. Allowed commands `git update-ref refs/replace/<BAD> <SAFE>` followed by `git update-ref refs/heads/main <BAD>` retain SAFE’s files while HEAD resolves to BAD. Review and verification see replacement content and can approve BAD’s stamp; pushing BAD transfers its original content. The gate neither rejects replacements nor disables them. [Git documents that ordinary commands honor replacements while pack transfer does not](https://git-scm.com/docs/git-replace).

13. **NON-BLOCKING — false ALLOW of validation evidence.** `tests/red_green.py:34–36,56–57`. If RED exits nonzero because importing the tests fails, while GREEN succeeds, the harness prints `PROOF: RED failed and GREEN passed` and exits 0—even when RED ran no assertions. It checks exit status rather than requiring observed assertion failures. The harness can fail, so this does not meet the prompt’s blocking “test that cannot fail” criterion.

VERDICT: BLOCKED
