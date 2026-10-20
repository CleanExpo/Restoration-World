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
session id: 01a127f6-9acb-7ab1-a1a0-cadef2b2df85
--------
user
Read docs\governance\enforcer\REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its scope, checks, and reporting requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 334ms:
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

Read, in docs\governance\enforcer: PRODUCTION-RULES.md, THREAT-MODEL.md, checks.json, gatelib.py, pretool_gate.py, make_receipt.py, tests\test_gate.py, tests\null_gate.py.

This is a re-review of a revised gate. An earlier version had false allows in these classes; verify each is genuinely closed and look for new ones:
forgeable receipts, command-shape evasion (quoting, aliases, alternative deploy CLIs), wrong repository, pushing a commit other than the
approved one, hidden tracked edits, negative or empty verdict wording, non-finite timestamps, and tests that pass for the wrong reason.
THREAT-MODEL.md states the accepted residual (a same-user process that reads the signing key and forges everything). Do not report that
as BLOCKING; report it only if the stated mitigations are weaker than described.

Intent: a PreToolUse hook must block production-shaped shell commands (push, merge, publish, deploy)
unless a fresh receipt exists for the exact current commit, with every verification command exit 0,
a clean tracked tree, and a second-model review whose LAST "VERDICT:" line is CLEARED.
Required behaviour: fail closed for production-shaped commands; an agent must not be able to pass the gate
by editing the receipt, the review file, or the verdict after the fact.

Find real defects only. For each: file and line, the exact input or state that causes the wrong result, and
whether it is a false ALLOW (dangerous) or a false BLOCK (annoying). Check at least:
1. Production-shaped commands the patterns miss (quoting, chaining, env prefixes, git aliases, gh api, other deploy CLIs).
2. Ways to get a receipt accepted without a genuine cleared review (receipt forgery, review edits, verdict wording such as "NOT CLEARED", "CLEARED, BLOCKED items remain").
3. Time, HEAD and dirty-tree logic, including untracked and ignored files, submodules, detached HEAD.
4. Whether the tests actually prove the behaviour, or could pass for the wrong reason.
You may run: python -m unittest discover -s tests -p test_gate.py (inside the enforcer folder).

Output: numbered findings, each tagged BLOCKING or NON-BLOCKING. BLOCKING = a false allow that defeats the gate's purpose,
or a test that cannot fail. Then end with exactly one final line, nothing after it:
VERDICT: CLEARED FOR USE   (no blocking findings)
or
VERDICT: BLOCKED           (one or more blocking findings)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\PRODUCTION-RULES.md','docs\\governance\\enforcer\\THREAT-MODEL.md','docs\\governance\\enforcer\\checks.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\gatelib.py','docs\\governance\\enforcer\\pretool_gate.py','docs\\governance\\enforcer\\make_receipt.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\tests\\test_gate.py','docs\\governance\\enforcer\\tests\\null_gate.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files --hidden -g SKILL.md .codex/skills .agents/skills 'C:/Users/Disaster Recovery 4/.codex/skills' 'C:/Users/Disaster Recovery 4/.agents/skills' | rg '(code-review|security-review)'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 302ms:
# Production rules (Restoration World)

Injected at session start by hook. These are mechanical, not remembered.

- Nothing is pushed, merged, published or deployed without a fresh gate receipt for the current commit.
- A receipt needs: every verification command exited 0, a second-model review whose last VERDICT is CLEARED, a clean tracked tree, and an age under one hour.
- No self-certification. The agent that wrote the work never marks it reviewed.
- No spend, rented compute, paid asset or credential without founder approval.
- Merges and the Paying Clients release are founder-only actions.
- If the gate blocks, fix the cause. Never edit the receipt, the review file, or the gate to get past it.
- Changing this file, the gate, or the charter is a founder decision, not an agent decision.
# Production gate: what it stops, and what it does not

Stops (tested):
- Production-shaped commands with no receipt, a stale receipt, a receipt for another commit, or a dirty tracked tree (including edits hidden with assume-unchanged or skip-worktree).
- Hand-written or edited receipts (HMAC signature with a key held outside the repository).
- Recorded "passes" that were never run (the gate re-runs the committed checks itself).
- Reviews that were edited after the receipt, empty or negative verdict wording, and an earlier CLEARED followed by a later non-clear verdict.
- Quoted, line-split, aliased and common alternative deploy shapes; commands aimed at another repository (git -C, cd); pushes of a ref other than the receipt's commit; history changes bundled with a push.

Does not stop (known limits, stated once):
- A process with the same user rights that reads the signing key, forges a review file, and signs its own receipt. A local file gate cannot prevent that.
- Command text hidden well enough that it never looks production-shaped (encoded payloads, scripts that push internally).
- Tools other than Bash that publish on the agent's behalf.
- Over-blocking: any command that merely mentions "git push" is blocked without a receipt. This errs on the safe side.

The hard boundary is outside this code: GitHub branch protection on the main branch, merges by the founder only, and the Paying Clients release as a separate founder action. This gate makes drift mechanical; it does not replace those.
["python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]

 succeeded in 347ms:
"""Shared helpers for the production gate (enforcer, Restoration World). Standard library only."""
import hashlib
import hmac
import json
import os
import re
import secrets
import subprocess

VERDICT_RE = re.compile(r"^\s*VERDICT:\s*(.*?)\s*$")
CHECKS_REL = "docs/governance/enforcer/checks.json"
NEGATIVE_WORDS = re.compile(
    r"\b(NOT|NEVER|NO|UNCLEARED|UNLESS|PENDING|CONDITIONAL|BLOCK\w*|REMAIN\w*|EXCEPT\w*|OUTSTANDING|FAIL\w*)\b")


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
    """Text of the LAST 'VERDICT:' line (may be empty string), or None if no such line.
    Reviewers echo earlier files, so only the last line counts, and an empty last line cancels earlier ones."""
    found = None
    with open(path, encoding="utf-8", errors="replace") as f:
        for line in f:
            m = VERDICT_RE.match(line)
            if m:
                found = m.group(1)
    return found


def verdict_is_cleared(text):
    """Strict: must START with CLEARED and carry no negative or conditional wording."""
    if not text:
        return False
    up = text.strip().upper()
    return bool(re.match(r"^CLEARED\b", up)) and not NEGATIVE_WORDS.search(up)


def inside(root, path):
    real = os.path.realpath(path)
    return real == root or real.startswith(root + os.sep)


def strict_json_load(path):
    def bad(c):
        raise ValueError("non-finite number " + c)
    with open(path, encoding="utf-8") as f:
        return json.load(f, parse_constant=bad)


def committed_checks(root):
    """The verification commands as committed at HEAD (not the working tree, not the receipt)."""
    p = git(["show", "HEAD:" + CHECKS_REL], root)
    if p.returncode != 0:
        return None
    try:
        cmds = json.loads(p.stdout)
    except ValueError:
        return None
    if not isinstance(cmds, list) or not cmds or not all(isinstance(c, str) and c.strip() for c in cmds):
        return None
    return cmds


def key_path():
    return os.environ.get("RW_GATE_KEY_FILE") or os.path.join(os.path.expanduser("~"), ".rw-gate", "key")


def load_key():
    try:
        with open(key_path(), "rb") as f:
            k = f.read().strip()
        return k or None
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


def normalize(command):
    """Undo cheap shell obfuscation before pattern matching: line splices, quotes, spacing."""
    c = command.replace("\\\r\n", " ").replace("\\\n", " ")
    c = re.sub(r"[\"'`]", "", c)
    return re.sub(r"\s+", " ", c).strip()
#!/usr/bin/env python3
"""PreToolUse hook. Blocks production-shaped shell commands unless a signed receipt matches HEAD.

Exit 0 = allow. Exit 2 = block (reason on stderr). Fails closed for production-shaped commands.

What this is: a guardrail against drift and carelessness by an agent working in this repository.
What it is not: a boundary against a hostile process with the same user rights (it could read the signing key or
hide a command's shape). The hard boundary is GitHub branch protection plus founder-only merge. See THREAT-MODEL.md.
"""
import hmac
import json
import math
import os
import re
import subprocess
import sys
import time

sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import gatelib as g  # noqa: E402

SEP = r"[^;&|\n]*"
PROD_PATTERNS = [
    rf"\bgit\b{SEP}\b(?:push|merge)\b",
    r"\bgh pr merge\b",
    r"\bgh release (?:create|upload|edit|delete)\b",
    rf"\bgh api\b{SEP}(?:-X|--method)[ =]*(?:PUT|POST|PATCH|DELETE)",
    rf"\bvercel\b{SEP}(?:\bdeploy\b|\bpromote\b|--prod)",
    rf"\b(?:netlify|firebase|wrangler|flyctl|fly)\b{SEP}\b(?:deploy|publish)\b",
    rf"\brailway\b{SEP}\bup\b",
    rf"\b(?:npm|yarn|pnpm)\b{SEP}\bpublish\b",
    r"\bdeploy\.sh\b",
]
HISTORY_CHANGING = rf"\bgit\b{SEP}\b(?:checkout|switch|reset|rebase|cherry-pick|commit|pull|am|revert|stash|update-ref|restore)\b"
UNVERIFIABLE = r"--git-dir|\bGIT_DIR=|--work-tree|\bGIT_WORK_TREE=|\$\(|\beval\b|\bbase64\b"
MAX_AGE_SECONDS = 3600
CHECK_TIMEOUT_SECONDS = 300


def _prod_aliases(cwd):
    p = g.git(["config", "--get-regexp", r"^alias\."], cwd)
    names = []
    for line in p.stdout.splitlines():
        name, _, value = line.partition(" ")
        name = name[len("alias."):]
        if value.startswith("!") or re.search(r"\b(?:push|merge)\b", value):
            names.append(name)
    return names


def is_production_shaped(norm, aliases=()):
    if any(re.search(p, norm, re.IGNORECASE) for p in PROD_PATTERNS):
        return True
    return any(re.search(rf"\bgit\b{SEP}\b{re.escape(a)}\b", norm) for a in aliases)


DIR_ARG = r"(\"[^\"]+\"|'[^']+'|\S+)"


def _candidate_dirs(command, cwd):
    """Directories the command may act in. Parsed from the raw text so quoted paths with spaces survive."""
    raw = command.replace("\\\r\n", " ").replace("\\\n", " ")
    dirs = [cwd]
    for m in re.finditer(rf"\bgit\b[^;&|\n]*?\s-C\s+{DIR_ARG}", raw):
        dirs.append(m.group(1).strip("\"'"))
    for m in re.finditer(rf"\b(?:cd|pushd|Set-Location|sl)\s+(?:/d\s+)?{DIR_ARG}", raw, re.IGNORECASE):
        dirs.append(m.group(1).strip("\"'"))
    out = []
    for d in dirs:
        full = os.path.realpath(os.path.join(cwd, d))
        if full not in out:
            out.append(full)
    return out


def _push_ok(norm, root, head):
    """Every pushed ref must resolve to the receipt's HEAD."""
    for m in re.finditer(rf"\bgit\b{SEP}?\bpush\b({SEP})", norm):
        args = m.group(1).split()
        for a in args:
            if a in ("--all", "--mirror", "--tags", "--follow-tags") or a.startswith(("--all", "--mirror", "--tags")):
                return False, f"git push {a} cannot be tied to the receipt's commit"
        positional = [a for a in args if not a.startswith("-")]
        refspecs = positional[1:]
        if not refspecs:
            if g.git(["config", "--get", "push.default"], root).stdout.strip() == "matching":
                return False, "push.default=matching pushes branches the receipt does not cover"
            continue
        for spec in refspecs:
            src = spec.lstrip("+").split(":")[0]
            if src == "":
                return False, "pushing a deletion is not covered by a receipt"
            if src.upper() == "HEAD":
                continue
            r = g.git(["rev-parse", "--verify", "--quiet", src + "^{commit}"], root)
            if r.returncode != 0 or r.stdout.strip() != head:
                return False, f"pushed ref '{src}' is not the receipt's commit"
    return True, ""


def _check_root(norm, root, now):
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
    head = g.head_sha(root)
    if not head or r.get("head") != head:
        return False, "receipt is for a different commit than HEAD"
    if g.tree_dirty(root):
        return False, "tracked files differ from HEAD (including hidden changes)"
    created = r.get("created_at")
    if isinstance(created, bool) or not isinstance(created, (int, float)) or not math.isfinite(created):
        return False, "receipt has no valid timestamp"
    age = now - created
    if age < 0 or age > MAX_AGE_SECONDS:
        return False, "receipt is stale or dated in the future"
    rv = r.get("review")
    if not isinstance(rv, dict) or not isinstance(rv.get("file"), str):
        return False, "receipt has no second-model review"
    rfile = os.path.join(root, rv["file"])
    if not g.inside(root, rfile) or not os.path.isfile(rfile):
        return False, "review file missing or outside the repository"
    if g.sha256_file(rfile) != str(rv.get("sha256", "")).upper():
        return False, "review file changed since the receipt was made"
    if not g.verdict_is_cleared(g.last_verdict(rfile)):
        return False, "last review verdict is not a clean CLEARED"
    ok, why = _push_ok(norm, root, head)
    if not ok:
        return False, why
    # Re-run the committed verification commands ourselves; never trust recorded exit codes alone.
    cmds = g.committed_checks(root)
    if not cmds:
        return False, f"no verification commands committed at HEAD ({g.CHECKS_REL})"
    recorded = r.get("checks")
    if not isinstance(recorded, list) or [c.get("cmd") for c in recorded if isinstance(c, dict)] != cmds \
            or any(c.get("exit") != 0 for c in recorded):
        return False, "receipt's recorded checks do not match the committed checks or did not pass"
    for cmd in cmds:
        try:
            p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True, timeout=CHECK_TIMEOUT_SECONDS)
        except subprocess.TimeoutExpired:
            return False, f"verification command timed out: {cmd}"
        if p.returncode != 0:
            return False, f"verification command failed on re-run: {cmd}"
    return True, ""


def evaluate(command, cwd, now=None):
    """Return (allowed, reason)."""
    norm = g.normalize(command)
    if not is_production_shaped(norm, _prod_aliases(cwd)):
        return True, "not production-shaped"
    now = time.time() if now is None else now
    if re.search(UNVERIFIABLE, norm, re.IGNORECASE):
        return False, "command shape cannot be verified (git-dir, eval, base64 or command substitution)"
    if re.search(HISTORY_CHANGING, norm, re.IGNORECASE):
        return False, "history-changing git command in the same step as a production command; split them and re-run the gate"
    roots = []
    for d in _candidate_dirs(command, cwd):
        root = g.repo_root(d) if os.path.isdir(d) else None
        if not root:
            return False, f"cannot verify a repository for '{d}'"
        if root not in roots:
            roots.append(root)
    for root in roots:
        ok, why = _check_root(norm, root, now)
        if not ok:
            return False, f"{root}: {why}"
    return True, "fresh signed HEAD-matched receipt"


def main():
    try:
        data = json.loads(sys.stdin.read())
    except Exception:
        sys.stderr.write("gate: unreadable hook input; failing closed\n")
        return 2
    if data.get("tool_name") != "Bash":
        return 0
    cmd = (data.get("tool_input") or {}).get("command")
    if not isinstance(cmd, str):
        sys.stderr.write("gate: Bash call without a readable command; failing closed\n")
        return 2
    ok, reason = evaluate(cmd, data.get("cwd") or os.getcwd())
    if not ok:
        sys.stderr.write(f"BLOCKED by production gate: {reason}. Run make_receipt.py after a cleared review.\n")
        return 2
    return 0


if __name__ == "__main__":
    sys.exit(main())
#!/usr/bin/env python3
"""Write a signed .claude/gate-receipt.json for the current HEAD.

Usage: make_receipt.py --review receipts/roundN-codex.md
Verification commands come from docs/governance/enforcer/checks.json AS COMMITTED AT HEAD. Each is run and its
real exit code recorded. The receipt is signed with the local gate key. The gate re-runs the same commands itself.
This script never edits a review or a verdict.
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
    results = []
    for cmd in commands:
        p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True)
        results.append({"cmd": cmd, "exit": p.returncode})
    rfile = os.path.join(root, review_rel)
    if not g.inside(root, rfile) or not os.path.isfile(rfile):
        raise SystemExit("make_receipt: review file missing or outside the repository")
    receipt = {
        "head": head,
        "created_at": time.time() if now is None else now,
        "checks": results,
        "review": {
            "file": review_rel.replace("\\", "/"),
            "sha256": g.sha256_file(rfile),
            "verdict": g.last_verdict(rfile),
        },
    }
    receipt["sig"] = g.sign(receipt, g.ensure_key())
    out = os.path.join(root, ".claude", "gate-receipt.json")
    os.makedirs(os.path.dirname(out), exist_ok=True)
    with open(out, "w", encoding="utf-8") as f:
        json.dump(receipt, f, indent=2)
    return receipt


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

 succeeded in 352ms:
"""Red-then-green proof for the production gate.

GREEN: python -m unittest discover -s tests -p test_gate.py        (real gate)
RED:   set GATE_MODULE=null_gate  then the same                    (do-nothing gate; blocking tests must FAIL)

Every blocking test asserts the REASON as well as the refusal, so a test cannot pass because something
unrelated (a path with spaces, a missing key) happened to block the command.
"""
import importlib
import json
import os
import re
import subprocess
import sys
import tempfile
import time
import unittest

HERE = os.path.dirname(os.path.abspath(__file__))
ENF = os.path.dirname(HERE)
sys.path.insert(0, ENF)
sys.path.insert(0, HERE)
gate = importlib.import_module(os.environ.get("GATE_MODULE", "pretool_gate"))
import make_receipt  # noqa: E402
import gatelib as g  # noqa: E402

PY = f'"{sys.executable}"'
OK_CMD = f'{PY} -c "import sys; sys.exit(0)"'
BAD_CMD = f'{PY} -c "import sys; sys.exit(1)"'
FLAG_CMD = f'{PY} -c "import os,sys; sys.exit(0 if os.path.exists(\'flag.txt\') else 1)"'
REVIEW = "receipts/round1.md"


def sh(args, cwd):
    subprocess.run(args, cwd=cwd, check=True, capture_output=True)


def init_repo(path):
    sh(["git", "init", "-q"], path)
    sh(["git", "config", "user.email", "t@example.com"], path)
    sh(["git", "config", "user.name", "t"], path)


def write(path, text, mode="w"):
    with open(path, mode, encoding="utf-8") as f:
        f.write(text)


class GateTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = os.path.realpath(os.path.join(self.tmp.name, "repo"))
        self.other = os.path.realpath(os.path.join(self.tmp.name, "otherrepo"))
        for p in (self.root, self.other):
            os.makedirs(p)
            init_repo(p)
        self.keyfile = os.path.join(self.tmp.name, "key")
        os.environ["RW_GATE_KEY_FILE"] = self.keyfile
        write(os.path.join(self.root, ".git", "info", "exclude"), "receipts/\n.claude/\nflag.txt\n", "a")
        os.makedirs(os.path.join(self.root, "receipts"))
        os.makedirs(os.path.join(self.root, "docs", "governance", "enforcer"))
        self.write_review("echoed old text\nVERDICT: CLEARED FOR TEST\n")
        write(os.path.join(self.root, "a.txt"), "a")
        self.commit_checks([OK_CMD], "init")
        write(os.path.join(self.other, "b.txt"), "b")
        sh(["git", "add", "-A"], self.other)
        sh(["git", "commit", "-q", "-m", "init"], self.other)
        self.branch = subprocess.run(["git", "rev-parse", "--abbrev-ref", "HEAD"], cwd=self.root,
                                     capture_output=True, text=True).stdout.strip()
        self.push = f"git push origin {self.branch}"

    def tearDown(self):
        os.environ.pop("RW_GATE_KEY_FILE", None)
        self.tmp.cleanup()

    # ---- helpers
    def commit_checks(self, cmds, msg):
        write(os.path.join(self.root, g.CHECKS_REL), json.dumps(cmds))
        sh(["git", "add", "-A"], self.root)
        sh(["git", "commit", "-q", "-m", msg, "--allow-empty"], self.root)

    def write_review(self, text):
        write(os.path.join(self.root, REVIEW), text)

    def receipt(self, now=None):
        return make_receipt.make(self.root, REVIEW, now=now)

    def rpath(self):
        return os.path.join(self.root, ".claude", "gate-receipt.json")

    def load_receipt(self):
        with open(self.rpath(), encoding="utf-8") as f:
            return json.load(f)

    def allowed(self, cmd=None, now=None):
        ok, why = gate.evaluate(cmd or self.push, self.root, now=now)
        return ok

    def blocked(self, cmd, needle, now=None):
        ok, why = gate.evaluate(cmd, self.root, now=now)
        self.assertFalse(ok, f"{cmd!r} was ALLOWED")
        self.assertIn(needle, why, f"{cmd!r} blocked for the wrong reason: {why}")

    # ---- allowed
    def test_non_production_command_allowed(self):
        self.assertTrue(self.allowed("ls -la"))

    def test_push_allowed_with_valid_receipt(self):
        self.receipt()
        self.assertTrue(self.allowed())
        self.assertTrue(self.allowed("git push origin HEAD"))
        self.assertTrue(self.allowed("vercel deploy --prod --yes"))

    def test_clean_verdict_wording_allowed(self):
        self.write_review("VERDICT: CLEARED FOR USE\n")
        self.receipt()
        self.assertTrue(self.allowed())

    # ---- no / bad receipt
    def test_push_blocked_without_receipt(self):
        self.blocked(self.push, "no gate receipt")

    def test_other_production_shapes_blocked_without_receipt(self):
        for cmd in ["git -C . push", "gh pr merge 12", "vercel deploy --prod --yes", "npm publish", "./deploy.sh",
                    "gh release create v1", "git merge feature", '"npm" "publish"', 'gh "pr" "merge" 12',
                    "npm --access public publish", "gh api -X PUT repos/a/b/pulls/1/merge",
                    "netlify deploy --prod", "firebase deploy", "git \\\n push origin main", "yarn publish"]:
            self.blocked(cmd, "no gate receipt")

    def test_git_alias_to_push_blocked(self):
        sh(["git", "config", "alias.ship", "push"], self.root)
        self.blocked("git ship origin main", "no gate receipt")

    def test_forged_unsigned_receipt_blocked(self):
        forged = {"head": g.head_sha(self.root), "created_at": time.time(),
                  "checks": [{"cmd": OK_CMD, "exit": 0}],
                  "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)),
                             "verdict": "CLEARED FOR TEST"}}
        os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
        g.ensure_key()  # a key exists, so only the missing/wrong signature can be the reason
        for sig in (None, "00" * 32):
            r = dict(forged)
            if sig:
                r["sig"] = sig
            write(self.rpath(), json.dumps(r))
            self.blocked(self.push, "signature")

    def test_receipt_edited_after_signing_blocked(self):
        self.receipt()
        r = self.load_receipt()
        r["created_at"] += 5
        write(self.rpath(), json.dumps(r))
        self.blocked(self.push, "signature")

    def test_missing_key_blocked(self):
        self.receipt()
        os.remove(self.keyfile)
        self.blocked(self.push, "signing key")

    def test_nan_timestamp_blocked(self):
        self.receipt()
        with open(self.rpath(), encoding="utf-8") as f:
            text = f.read()
        write(self.rpath(), re.sub(r'"created_at":\s*[0-9.eE+-]+', '"created_at": NaN', text))
        self.blocked(self.push, "malformed")

    def test_malformed_receipt_blocked(self):
        os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
        write(self.rpath(), "{not json")
        self.blocked(self.push, "malformed")

    def test_stale_and_future_receipt_blocked(self):
        self.receipt(now=time.time() - 7200)
        self.blocked(self.push, "stale")
        self.receipt(now=time.time() + 7200)
        self.blocked(self.push, "stale")

    # ---- repo state
    def test_receipt_for_old_head_blocked(self):
        self.receipt()
        write(os.path.join(self.root, "a.txt"), "b", "a")
        sh(["git", "commit", "-q", "-am", "next"], self.root)
        self.blocked(self.push, "different commit")

    def test_dirty_tracked_tree_blocked(self):
        self.receipt()
        write(os.path.join(self.root, "a.txt"), "dirty", "a")
        self.blocked(self.push, "differ from HEAD")

    def test_hidden_modification_blocked(self):
        self.receipt()
        sh(["git", "update-index", "--assume-unchanged", "a.txt"], self.root)
        write(os.path.join(self.root, "a.txt"), "hidden edit", "a")
        self.blocked(self.push, "differ from HEAD")

    # ---- checks
    def test_recorded_failed_check_blocked(self):
        self.commit_checks([OK_CMD, BAD_CMD], "checks")
        self.receipt()
        self.blocked(self.push, "did not pass")

    def test_check_that_fails_on_rerun_blocked(self):
        flag = os.path.join(self.root, "flag.txt")
        write(flag, "x")
        self.commit_checks([FLAG_CMD], "flag check")
        self.receipt()
        self.assertTrue(self.allowed())
        os.remove(flag)
        self.blocked(self.push, "failed on re-run")

    # ---- review
    def test_negative_or_odd_verdicts_blocked(self):
        for v in ["BLOCKED", "NOT CLEARED", "UNCLEARED", "NEVER CLEARED", "CLEARED, BLOCKED items remain",
                  "CLEARED, BLOCKING items remain", ""]:
            self.write_review(f"VERDICT: {v}\n")
            self.receipt()
            self.blocked(self.push, "verdict")

    def test_empty_final_verdict_cancels_earlier_clearance(self):
        self.write_review("VERDICT: CLEARED FOR USE\nmore\nVERDICT:\n")
        self.receipt()
        self.blocked(self.push, "verdict")

    def test_last_verdict_wins_over_echoed_earlier_cleared(self):
        self.write_review("VERDICT: CLEARED earlier\nmore text\nVERDICT: BLOCKED now\n")
        self.receipt()
        self.blocked(self.push, "verdict")

    def test_review_edited_after_receipt_blocked(self):
        # review file is untracked, so the tree stays clean: only the hash check can catch this
        self.receipt()
        self.assertTrue(self.allowed())
        self.write_review("VERDICT: CLEARED FOR TEST\nedited after receipt\n")
        self.blocked(self.push, "review file changed")

    # ---- scope of the command
    def test_other_repository_not_covered_by_this_receipt(self):
        self.receipt()
        self.assertTrue(self.allowed())
        for cmd in (f'git -C "{self.other}" push origin {self.branch}',
                    f'cd "{self.other}" && git push origin {self.branch}'):
            self.blocked(cmd, "no gate receipt")

    def test_pushing_a_different_commit_blocked(self):
        sh(["git", "checkout", "-q", "-b", "other"], self.root)
        write(os.path.join(self.root, "a.txt"), "unreviewed", "a")
        sh(["git", "commit", "-q", "-am", "unreviewed"], self.root)
        sh(["git", "checkout", "-q", self.branch], self.root)
        self.receipt()
        self.blocked("git push origin other:main", "not the receipt's commit")
        self.blocked("git push origin --all", "cannot be tied")
        self.blocked("git push origin :main", "deletion")

    def test_history_change_bundled_with_push_blocked(self):
        sh(["git", "branch", "other"], self.root)
        self.receipt()
        self.blocked("git checkout other && git push origin HEAD", "history-changing")

    # ---- hook entrypoint
    def test_hook_entrypoint_exit_codes(self):
        if gate.__name__ != "pretool_gate":
            self.skipTest("entrypoint test only applies to the real gate")
        script = os.path.join(ENF, "pretool_gate.py")

        def run(payload):
            return subprocess.run([sys.executable, script], input=payload, text=True,
                                  capture_output=True, cwd=self.root)
        push = json.dumps({"tool_name": "Bash", "tool_input": {"command": self.push}, "cwd": self.root})
        r = run(push)
        self.assertEqual(r.returncode, 2)
        self.assertIn("no gate receipt", r.stderr)
        self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {"command": "ls"}, "cwd": self.root})).returncode, 0)
        self.assertEqual(run("garbage").returncode, 2)
        self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {}})).returncode, 2)
        self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {}})).returncode, 0)
        self.receipt()
        self.assertEqual(run(push).returncode, 0)


if __name__ == "__main__":
    unittest.main()
"""Deliberately useless gate used only for the RED run: it allows everything."""


def evaluate(command, cwd, now=None):
    return True, "null gate allows everything"

 exited 1 in 433ms:
rg: .codex/skills: The system cannot find the path specified. (os error 3)
rg: .agents/skills: The system cannot find the path specified. (os error 3)
C:/Users/Disaster Recovery 4/.codex/skills\security-review\SKILL.md
C:/Users/Disaster Recovery 4/.codex/skills\code-review\SKILL.md

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 216ms:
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
I’m using the code-review skill for this read-only review. I’ll check command detection and receipt validation independently, and run the permitted tests. I won’t read the top-level receipts folder.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B -m unittest discover -s tests -p test_gate.py' in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 exited 1 in 2662ms:
EEEEEEEEEEEEEEEEEEEEEEEEE
======================================================================
ERROR: test_check_that_fails_on_rerun_blocked (test_gate.GateTests.test_check_that_fails_on_rerun_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_clean_verdict_wording_allowed (test_gate.GateTests.test_clean_verdict_wording_allowed)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_dirty_tracked_tree_blocked (test_gate.GateTests.test_dirty_tracked_tree_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_empty_final_verdict_cancels_earlier_clearance (test_gate.GateTests.test_empty_final_verdict_cancels_earlier_clearance)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_forged_unsigned_receipt_blocked (test_gate.GateTests.test_forged_unsigned_receipt_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_git_alias_to_push_blocked (test_gate.GateTests.test_git_alias_to_push_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_hidden_modification_blocked (test_gate.GateTests.test_hidden_modification_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_history_change_bundled_with_push_blocked (test_gate.GateTests.test_history_change_bundled_with_push_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_hook_entrypoint_exit_codes (test_gate.GateTests.test_hook_entrypoint_exit_codes)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_last_verdict_wins_over_echoed_earlier_cleared (test_gate.GateTests.test_last_verdict_wins_over_echoed_earlier_cleared)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_malformed_receipt_blocked (test_gate.GateTests.test_malformed_receipt_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_missing_key_blocked (test_gate.GateTests.test_missing_key_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_nan_timestamp_blocked (test_gate.GateTests.test_nan_timestamp_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_negative_or_odd_verdicts_blocked (test_gate.GateTests.test_negative_or_odd_verdicts_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_non_production_command_allowed (test_gate.GateTests.test_non_production_command_allowed)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_other_production_shapes_blocked_without_receipt (test_gate.GateTests.test_other_production_shapes_blocked_without_receipt)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_other_repository_not_covered_by_this_receipt (test_gate.GateTests.test_other_repository_not_covered_by_this_receipt)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_push_allowed_with_valid_receipt (test_gate.GateTests.test_push_allowed_with_valid_receipt)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_push_blocked_without_receipt (test_gate.GateTests.test_push_blocked_without_receipt)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_pushing_a_different_commit_blocked (test_gate.GateTests.test_pushing_a_different_commit_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_receipt_edited_after_signing_blocked (test_gate.GateTests.test_receipt_edited_after_signing_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_receipt_for_old_head_blocked (test_gate.GateTests.test_receipt_for_old_head_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_recorded_failed_check_blocked (test_gate.GateTests.test_recorded_failed_check_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_review_edited_after_receipt_blocked (test_gate.GateTests.test_review_edited_after_receipt_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

======================================================================
ERROR: test_stale_and_future_receipt_blocked (test_gate.GateTests.test_stale_and_future_receipt_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 51, in setUp
    self.tmp = tempfile.TemporaryDirectory()
               ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 871, in __init__
    self.name = mkdtemp(suffix, prefix, dir)
                ^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 374, in mkdtemp
    prefix, suffix, dir, output_type = _sanitize_params(prefix, suffix, dir)
                                       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 127, in _sanitize_params
    dir = gettempdir()
          ^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 316, in gettempdir
    return _os.fsdecode(_gettempdir())
                        ^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 309, in _gettempdir
    tempdir = _get_default_tempdir()
              ^^^^^^^^^^^^^^^^^^^^^^
  File "C:\Program Files\Python311\Lib\tempfile.py", line 224, in _get_default_tempdir
    raise FileNotFoundError(_errno.ENOENT,
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']

----------------------------------------------------------------------
Ran 25 tests in 2.387s

FAILED (errors=25)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
from pathlib import Path
for name in ['gatelib.py','pretool_gate.py','make_receipt.py','tests/test_gate.py']:
    print('\\nFILE:', name)
    for n,line in enumerate(Path(name).read_text(encoding='utf-8').splitlines(),1):
        print(f'{n:3}: {line}')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import gatelib as g
import pretool_gate as p
from unittest.mock import patch
for text in ['CLEARED IF tests later pass','CLEARED?','CLEARED: unresolved critical issues','CLEARED FOR USE','NOT CLEARED','CLEARED, BLOCKED items remain']:
    print(repr(text), g.verdict_is_cleared(text))
for cmd in ['gh api repos/a/b/releases -f tag_name=v1','gh --repo a/b pr merge 12','vercel --yes','git -c alias.ship=push ship origin HEAD','git pu\\\\sh origin HEAD','git -C../other push origin HEAD','git -C \"../other\" push origin HEAD']:
    with patch.object(p,'_prod_aliases',return_value=[]):
        print(repr(cmd), p.is_production_shaped(g.normalize(cmd)), p._candidate_dirs(cmd,'.'))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 succeeded in 286ms:

FILE: gatelib.py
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
 11: CHECKS_REL = "docs/governance/enforcer/checks.json"
 12: NEGATIVE_WORDS = re.compile(
 13:     r"\b(NOT|NEVER|NO|UNCLEARED|UNLESS|PENDING|CONDITIONAL|BLOCK\w*|REMAIN\w*|EXCEPT\w*|OUTSTANDING|FAIL\w*)\b")
 14: 
 15: 
 16: def git(args, cwd):
 17:     return subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True)
 18: 
 19: 
 20: def repo_root(cwd):
 21:     p = git(["rev-parse", "--show-toplevel"], cwd)
 22:     return os.path.realpath(p.stdout.strip()) if p.returncode == 0 else None
 23: 
 24: 
 25: def head_sha(root):
 26:     p = git(["rev-parse", "HEAD"], root)
 27:     return p.stdout.strip() if p.returncode == 0 else None
 28: 
 29: 
 30: def tree_dirty(root):
 31:     """True if tracked content differs from HEAD in any way git can be made to hide."""
 32:     p = git(["status", "--porcelain", "--untracked-files=no", "--ignore-submodules=none"], root)
 33:     if p.returncode != 0 or p.stdout.strip():
 34:         return True
 35:     lv = git(["ls-files", "-v"], root)
 36:     if lv.returncode != 0:
 37:         return True
 38:     for line in lv.stdout.splitlines():
 39:         # lowercase tag = assume-unchanged, S/s = skip-worktree: both hide edits from status
 40:         if line and (line[0].islower() or line[0] == "S"):
 41:             return True
 42:     return False
 43: 
 44: 
 45: def sha256_file(path):
 46:     h = hashlib.sha256()
 47:     with open(path, "rb") as f:
 48:         for chunk in iter(lambda: f.read(65536), b""):
 49:             h.update(chunk)
 50:     return h.hexdigest().upper()
 51: 
 52: 
 53: def last_verdict(path):
 54:     """Text of the LAST 'VERDICT:' line (may be empty string), or None if no such line.
 55:     Reviewers echo earlier files, so only the last line counts, and an empty last line cancels earlier ones."""
 56:     found = None
 57:     with open(path, encoding="utf-8", errors="replace") as f:
 58:         for line in f:
 59:             m = VERDICT_RE.match(line)
 60:             if m:
 61:                 found = m.group(1)
 62:     return found
 63: 
 64: 
 65: def verdict_is_cleared(text):
 66:     """Strict: must START with CLEARED and carry no negative or conditional wording."""
 67:     if not text:
 68:         return False
 69:     up = text.strip().upper()
 70:     return bool(re.match(r"^CLEARED\b", up)) and not NEGATIVE_WORDS.search(up)
 71: 
 72: 
 73: def inside(root, path):
 74:     real = os.path.realpath(path)
 75:     return real == root or real.startswith(root + os.sep)
 76: 
 77: 
 78: def strict_json_load(path):
 79:     def bad(c):
 80:         raise ValueError("non-finite number " + c)
 81:     with open(path, encoding="utf-8") as f:
 82:         return json.load(f, parse_constant=bad)
 83: 
 84: 
 85: def committed_checks(root):
 86:     """The verification commands as committed at HEAD (not the working tree, not the receipt)."""
 87:     p = git(["show", "HEAD:" + CHECKS_REL], root)
 88:     if p.returncode != 0:
 89:         return None
 90:     try:
 91:         cmds = json.loads(p.stdout)
 92:     except ValueError:
 93:         return None
 94:     if not isinstance(cmds, list) or not cmds or not all(isinstance(c, str) and c.strip() for c in cmds):
 95:         return None
 96:     return cmds
 97: 
 98: 
 99: def key_path():
100:     return os.environ.get("RW_GATE_KEY_FILE") or os.path.join(os.path.expanduser("~"), ".rw-gate", "key")
101: 
102: 
103: def load_key():
104:     try:
105:         with open(key_path(), "rb") as f:
106:             k = f.read().strip()
107:         return k or None
108:     except OSError:
109:         return None
110: 
111: 
112: def ensure_key():
113:     k = load_key()
114:     if k:
115:         return k
116:     p = key_path()
117:     os.makedirs(os.path.dirname(p), exist_ok=True)
118:     k = secrets.token_hex(32).encode()
119:     with open(p, "wb") as f:
120:         f.write(k)
121:     return k
122: 
123: 
124: def sign(receipt, key):
125:     body = {k: v for k, v in receipt.items() if k != "sig"}
126:     data = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
127:     return hmac.new(key, data, hashlib.sha256).hexdigest()
128: 
129: 
130: def normalize(command):
131:     """Undo cheap shell obfuscation before pattern matching: line splices, quotes, spacing."""
132:     c = command.replace("\\\r\n", " ").replace("\\\n", " ")
133:     c = re.sub(r"[\"'`]", "", c)
134:     return re.sub(r"\s+", " ", c).strip()

FILE: pretool_gate.py
  1: #!/usr/bin/env python3
  2: """PreToolUse hook. Blocks production-shaped shell commands unless a signed receipt matches HEAD.
  3: 
  4: Exit 0 = allow. Exit 2 = block (reason on stderr). Fails closed for production-shaped commands.
  5: 
  6: What this is: a guardrail against drift and carelessness by an agent working in this repository.
  7: What it is not: a boundary against a hostile process with the same user rights (it could read the signing key or
  8: hide a command's shape). The hard boundary is GitHub branch protection plus founder-only merge. See THREAT-MODEL.md.
  9: """
 10: import hmac
 11: import json
 12: import math
 13: import os
 14: import re
 15: import subprocess
 16: import sys
 17: import time
 18: 
 19: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
 20: import gatelib as g  # noqa: E402
 21: 
 22: SEP = r"[^;&|\n]*"
 23: PROD_PATTERNS = [
 24:     rf"\bgit\b{SEP}\b(?:push|merge)\b",
 25:     r"\bgh pr merge\b",
 26:     r"\bgh release (?:create|upload|edit|delete)\b",
 27:     rf"\bgh api\b{SEP}(?:-X|--method)[ =]*(?:PUT|POST|PATCH|DELETE)",
 28:     rf"\bvercel\b{SEP}(?:\bdeploy\b|\bpromote\b|--prod)",
 29:     rf"\b(?:netlify|firebase|wrangler|flyctl|fly)\b{SEP}\b(?:deploy|publish)\b",
 30:     rf"\brailway\b{SEP}\bup\b",
 31:     rf"\b(?:npm|yarn|pnpm)\b{SEP}\bpublish\b",
 32:     r"\bdeploy\.sh\b",
 33: ]
 34: HISTORY_CHANGING = rf"\bgit\b{SEP}\b(?:checkout|switch|reset|rebase|cherry-pick|commit|pull|am|revert|stash|update-ref|restore)\b"
 35: UNVERIFIABLE = r"--git-dir|\bGIT_DIR=|--work-tree|\bGIT_WORK_TREE=|\$\(|\beval\b|\bbase64\b"
 36: MAX_AGE_SECONDS = 3600
 37: CHECK_TIMEOUT_SECONDS = 300
 38: 
 39: 
 40: def _prod_aliases(cwd):
 41:     p = g.git(["config", "--get-regexp", r"^alias\."], cwd)
 42:     names = []
 43:     for line in p.stdout.splitlines():
 44:         name, _, value = line.partition(" ")
 45:         name = name[len("alias."):]
 46:         if value.startswith("!") or re.search(r"\b(?:push|merge)\b", value):
 47:             names.append(name)
 48:     return names
 49: 
 50: 
 51: def is_production_shaped(norm, aliases=()):
 52:     if any(re.search(p, norm, re.IGNORECASE) for p in PROD_PATTERNS):
 53:         return True
 54:     return any(re.search(rf"\bgit\b{SEP}\b{re.escape(a)}\b", norm) for a in aliases)
 55: 
 56: 
 57: DIR_ARG = r"(\"[^\"]+\"|'[^']+'|\S+)"
 58: 
 59: 
 60: def _candidate_dirs(command, cwd):
 61:     """Directories the command may act in. Parsed from the raw text so quoted paths with spaces survive."""
 62:     raw = command.replace("\\\r\n", " ").replace("\\\n", " ")
 63:     dirs = [cwd]
 64:     for m in re.finditer(rf"\bgit\b[^;&|\n]*?\s-C\s+{DIR_ARG}", raw):
 65:         dirs.append(m.group(1).strip("\"'"))
 66:     for m in re.finditer(rf"\b(?:cd|pushd|Set-Location|sl)\s+(?:/d\s+)?{DIR_ARG}", raw, re.IGNORECASE):
 67:         dirs.append(m.group(1).strip("\"'"))
 68:     out = []
 69:     for d in dirs:
 70:         full = os.path.realpath(os.path.join(cwd, d))
 71:         if full not in out:
 72:             out.append(full)
 73:     return out
 74: 
 75: 
 76: def _push_ok(norm, root, head):
 77:     """Every pushed ref must resolve to the receipt's HEAD."""
 78:     for m in re.finditer(rf"\bgit\b{SEP}?\bpush\b({SEP})", norm):
 79:         args = m.group(1).split()
 80:         for a in args:
 81:             if a in ("--all", "--mirror", "--tags", "--follow-tags") or a.startswith(("--all", "--mirror", "--tags")):
 82:                 return False, f"git push {a} cannot be tied to the receipt's commit"
 83:         positional = [a for a in args if not a.startswith("-")]
 84:         refspecs = positional[1:]
 85:         if not refspecs:
 86:             if g.git(["config", "--get", "push.default"], root).stdout.strip() == "matching":
 87:                 return False, "push.default=matching pushes branches the receipt does not cover"
 88:             continue
 89:         for spec in refspecs:
 90:             src = spec.lstrip("+").split(":")[0]
 91:             if src == "":
 92:                 return False, "pushing a deletion is not covered by a receipt"
 93:             if src.upper() == "HEAD":
 94:                 continue
 95:             r = g.git(["rev-parse", "--verify", "--quiet", src + "^{commit}"], root)
 96:             if r.returncode != 0 or r.stdout.strip() != head:
 97:                 return False, f"pushed ref '{src}' is not the receipt's commit"
 98:     return True, ""
 99: 
100: 
101: def _check_root(norm, root, now):
102:     rp = os.path.join(root, ".claude", "gate-receipt.json")
103:     if not os.path.isfile(rp):
104:         return False, "no gate receipt (.claude/gate-receipt.json)"
105:     try:
106:         r = g.strict_json_load(rp)
107:     except Exception as e:
108:         return False, f"receipt unreadable or malformed: {e}"
109:     if not isinstance(r, dict):
110:         return False, "receipt is not an object"
111:     key = g.load_key()
112:     if not key:
113:         return False, "no signing key; receipt cannot be authenticated"
114:     sig = r.get("sig")
115:     if not isinstance(sig, str) or not hmac.compare_digest(sig, g.sign(r, key)):
116:         return False, "receipt signature does not verify"
117:     head = g.head_sha(root)
118:     if not head or r.get("head") != head:
119:         return False, "receipt is for a different commit than HEAD"
120:     if g.tree_dirty(root):
121:         return False, "tracked files differ from HEAD (including hidden changes)"
122:     created = r.get("created_at")
123:     if isinstance(created, bool) or not isinstance(created, (int, float)) or not math.isfinite(created):
124:         return False, "receipt has no valid timestamp"
125:     age = now - created
126:     if age < 0 or age > MAX_AGE_SECONDS:
127:         return False, "receipt is stale or dated in the future"
128:     rv = r.get("review")
129:     if not isinstance(rv, dict) or not isinstance(rv.get("file"), str):
130:         return False, "receipt has no second-model review"
131:     rfile = os.path.join(root, rv["file"])
132:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
133:         return False, "review file missing or outside the repository"
134:     if g.sha256_file(rfile) != str(rv.get("sha256", "")).upper():
135:         return False, "review file changed since the receipt was made"
136:     if not g.verdict_is_cleared(g.last_verdict(rfile)):
137:         return False, "last review verdict is not a clean CLEARED"
138:     ok, why = _push_ok(norm, root, head)
139:     if not ok:
140:         return False, why
141:     # Re-run the committed verification commands ourselves; never trust recorded exit codes alone.
142:     cmds = g.committed_checks(root)
143:     if not cmds:
144:         return False, f"no verification commands committed at HEAD ({g.CHECKS_REL})"
145:     recorded = r.get("checks")
146:     if not isinstance(recorded, list) or [c.get("cmd") for c in recorded if isinstance(c, dict)] != cmds \
147:             or any(c.get("exit") != 0 for c in recorded):
148:         return False, "receipt's recorded checks do not match the committed checks or did not pass"
149:     for cmd in cmds:
150:         try:
151:             p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True, timeout=CHECK_TIMEOUT_SECONDS)
152:         except subprocess.TimeoutExpired:
153:             return False, f"verification command timed out: {cmd}"
154:         if p.returncode != 0:
155:             return False, f"verification command failed on re-run: {cmd}"
156:     return True, ""
157: 
158: 
159: def evaluate(command, cwd, now=None):
160:     """Return (allowed, reason)."""
161:     norm = g.normalize(command)
162:     if not is_production_shaped(norm, _prod_aliases(cwd)):
163:         return True, "not production-shaped"
164:     now = time.time() if now is None else now
165:     if re.search(UNVERIFIABLE, norm, re.IGNORECASE):
166:         return False, "command shape cannot be verified (git-dir, eval, base64 or command substitution)"
167:     if re.search(HISTORY_CHANGING, norm, re.IGNORECASE):
168:         return False, "history-changing git command in the same step as a production command; split them and re-run the gate"
169:     roots = []
170:     for d in _candidate_dirs(command, cwd):
171:         root = g.repo_root(d) if os.path.isdir(d) else None
172:         if not root:
173:             return False, f"cannot verify a repository for '{d}'"
174:         if root not in roots:
175:             roots.append(root)
176:     for root in roots:
177:         ok, why = _check_root(norm, root, now)
178:         if not ok:
179:             return False, f"{root}: {why}"
180:     return True, "fresh signed HEAD-matched receipt"
181: 
182: 
183: def main():
184:     try:
185:         data = json.loads(sys.stdin.read())
186:     except Exception:
187:         sys.stderr.write("gate: unreadable hook input; failing closed\n")
188:         return 2
189:     if data.get("tool_name") != "Bash":
190:         return 0
191:     cmd = (data.get("tool_input") or {}).get("command")
192:     if not isinstance(cmd, str):
193:         sys.stderr.write("gate: Bash call without a readable command; failing closed\n")
194:         return 2
195:     ok, reason = evaluate(cmd, data.get("cwd") or os.getcwd())
196:     if not ok:
197:         sys.stderr.write(f"BLOCKED by production gate: {reason}. Run make_receipt.py after a cleared review.\n")
198:         return 2
199:     return 0
200: 
201: 
202: if __name__ == "__main__":
203:     sys.exit(main())

FILE: make_receipt.py
  1: #!/usr/bin/env python3
  2: """Write a signed .claude/gate-receipt.json for the current HEAD.
  3: 
  4: Usage: make_receipt.py --review receipts/roundN-codex.md
  5: Verification commands come from docs/governance/enforcer/checks.json AS COMMITTED AT HEAD. Each is run and its
  6: real exit code recorded. The receipt is signed with the local gate key. The gate re-runs the same commands itself.
  7: This script never edits a review or a verdict.
  8: """
  9: import argparse
 10: import json
 11: import os
 12: import subprocess
 13: import sys
 14: import time
 15: 
 16: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
 17: import gatelib as g  # noqa: E402
 18: 
 19: 
 20: def make(root, review_rel, now=None):
 21:     head = g.head_sha(root)
 22:     if not head:
 23:         raise SystemExit("make_receipt: no HEAD commit")
 24:     commands = g.committed_checks(root)
 25:     if not commands:
 26:         raise SystemExit(f"make_receipt: no verification commands committed at HEAD ({g.CHECKS_REL})")
 27:     results = []
 28:     for cmd in commands:
 29:         p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True)
 30:         results.append({"cmd": cmd, "exit": p.returncode})
 31:     rfile = os.path.join(root, review_rel)
 32:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
 33:         raise SystemExit("make_receipt: review file missing or outside the repository")
 34:     receipt = {
 35:         "head": head,
 36:         "created_at": time.time() if now is None else now,
 37:         "checks": results,
 38:         "review": {
 39:             "file": review_rel.replace("\\", "/"),
 40:             "sha256": g.sha256_file(rfile),
 41:             "verdict": g.last_verdict(rfile),
 42:         },
 43:     }
 44:     receipt["sig"] = g.sign(receipt, g.ensure_key())
 45:     out = os.path.join(root, ".claude", "gate-receipt.json")
 46:     os.makedirs(os.path.dirname(out), exist_ok=True)
 47:     with open(out, "w", encoding="utf-8") as f:
 48:         json.dump(receipt, f, indent=2)
 49:     return receipt
 50: 
 51: 
 52: def main():
 53:     ap = argparse.ArgumentParser()
 54:     ap.add_argument("--review", required=True)
 55:     a = ap.parse_args()
 56:     root = g.repo_root(os.getcwd())
 57:     if not root:
 58:         raise SystemExit("make_receipt: run inside the repository")
 59:     print(json.dumps(make(root, a.review), indent=2))
 60:     return 0
 61: 
 62: 
 63: if __name__ == "__main__":
 64:     sys.exit(main())

FILE: tests/test_gate.py
  1: """Red-then-green proof for the production gate.
  2: 
  3: GREEN: python -m unittest discover -s tests -p test_gate.py        (real gate)
  4: RED:   set GATE_MODULE=null_gate  then the same                    (do-nothing gate; blocking tests must FAIL)
  5: 
  6: Every blocking test asserts the REASON as well as the refusal, so a test cannot pass because something
  7: unrelated (a path with spaces, a missing key) happened to block the command.
  8: """
  9: import importlib
 10: import json
 11: import os
 12: import re
 13: import subprocess
 14: import sys
 15: import tempfile
 16: import time
 17: import unittest
 18: 
 19: HERE = os.path.dirname(os.path.abspath(__file__))
 20: ENF = os.path.dirname(HERE)
 21: sys.path.insert(0, ENF)
 22: sys.path.insert(0, HERE)
 23: gate = importlib.import_module(os.environ.get("GATE_MODULE", "pretool_gate"))
 24: import make_receipt  # noqa: E402
 25: import gatelib as g  # noqa: E402
 26: 
 27: PY = f'"{sys.executable}"'
 28: OK_CMD = f'{PY} -c "import sys; sys.exit(0)"'
 29: BAD_CMD = f'{PY} -c "import sys; sys.exit(1)"'
 30: FLAG_CMD = f'{PY} -c "import os,sys; sys.exit(0 if os.path.exists(\'flag.txt\') else 1)"'
 31: REVIEW = "receipts/round1.md"
 32: 
 33: 
 34: def sh(args, cwd):
 35:     subprocess.run(args, cwd=cwd, check=True, capture_output=True)
 36: 
 37: 
 38: def init_repo(path):
 39:     sh(["git", "init", "-q"], path)
 40:     sh(["git", "config", "user.email", "t@example.com"], path)
 41:     sh(["git", "config", "user.name", "t"], path)
 42: 
 43: 
 44: def write(path, text, mode="w"):
 45:     with open(path, mode, encoding="utf-8") as f:
 46:         f.write(text)
 47: 
 48: 
 49: class GateTests(unittest.TestCase):
 50:     def setUp(self):
 51:         self.tmp = tempfile.TemporaryDirectory()
 52:         self.root = os.path.realpath(os.path.join(self.tmp.name, "repo"))
 53:         self.other = os.path.realpath(os.path.join(self.tmp.name, "otherrepo"))
 54:         for p in (self.root, self.other):
 55:             os.makedirs(p)
 56:             init_repo(p)
 57:         self.keyfile = os.path.join(self.tmp.name, "key")
 58:         os.environ["RW_GATE_KEY_FILE"] = self.keyfile
 59:         write(os.path.join(self.root, ".git", "info", "exclude"), "receipts/\n.claude/\nflag.txt\n", "a")
 60:         os.makedirs(os.path.join(self.root, "receipts"))
 61:         os.makedirs(os.path.join(self.root, "docs", "governance", "enforcer"))
 62:         self.write_review("echoed old text\nVERDICT: CLEARED FOR TEST\n")
 63:         write(os.path.join(self.root, "a.txt"), "a")
 64:         self.commit_checks([OK_CMD], "init")
 65:         write(os.path.join(self.other, "b.txt"), "b")
 66:         sh(["git", "add", "-A"], self.other)
 67:         sh(["git", "commit", "-q", "-m", "init"], self.other)
 68:         self.branch = subprocess.run(["git", "rev-parse", "--abbrev-ref", "HEAD"], cwd=self.root,
 69:                                      capture_output=True, text=True).stdout.strip()
 70:         self.push = f"git push origin {self.branch}"
 71: 
 72:     def tearDown(self):
 73:         os.environ.pop("RW_GATE_KEY_FILE", None)
 74:         self.tmp.cleanup()
 75: 
 76:     # ---- helpers
 77:     def commit_checks(self, cmds, msg):
 78:         write(os.path.join(self.root, g.CHECKS_REL), json.dumps(cmds))
 79:         sh(["git", "add", "-A"], self.root)
 80:         sh(["git", "commit", "-q", "-m", msg, "--allow-empty"], self.root)
 81: 
 82:     def write_review(self, text):
 83:         write(os.path.join(self.root, REVIEW), text)
 84: 
 85:     def receipt(self, now=None):
 86:         return make_receipt.make(self.root, REVIEW, now=now)
 87: 
 88:     def rpath(self):
 89:         return os.path.join(self.root, ".claude", "gate-receipt.json")
 90: 
 91:     def load_receipt(self):
 92:         with open(self.rpath(), encoding="utf-8") as f:
 93:             return json.load(f)
 94: 
 95:     def allowed(self, cmd=None, now=None):
 96:         ok, why = gate.evaluate(cmd or self.push, self.root, now=now)
 97:         return ok
 98: 
 99:     def blocked(self, cmd, needle, now=None):
100:         ok, why = gate.evaluate(cmd, self.root, now=now)
101:         self.assertFalse(ok, f"{cmd!r} was ALLOWED")
102:         self.assertIn(needle, why, f"{cmd!r} blocked for the wrong reason: {why}")
103: 
104:     # ---- allowed
105:     def test_non_production_command_allowed(self):
106:         self.assertTrue(self.allowed("ls -la"))
107: 
108:     def test_push_allowed_with_valid_receipt(self):
109:         self.receipt()
110:         self.assertTrue(self.allowed())
111:         self.assertTrue(self.allowed("git push origin HEAD"))
112:         self.assertTrue(self.allowed("vercel deploy --prod --yes"))
113: 
114:     def test_clean_verdict_wording_allowed(self):
115:         self.write_review("VERDICT: CLEARED FOR USE\n")
116:         self.receipt()
117:         self.assertTrue(self.allowed())
118: 
119:     # ---- no / bad receipt
120:     def test_push_blocked_without_receipt(self):
121:         self.blocked(self.push, "no gate receipt")
122: 
123:     def test_other_production_shapes_blocked_without_receipt(self):
124:         for cmd in ["git -C . push", "gh pr merge 12", "vercel deploy --prod --yes", "npm publish", "./deploy.sh",
125:                     "gh release create v1", "git merge feature", '"npm" "publish"', 'gh "pr" "merge" 12',
126:                     "npm --access public publish", "gh api -X PUT repos/a/b/pulls/1/merge",
127:                     "netlify deploy --prod", "firebase deploy", "git \\\n push origin main", "yarn publish"]:
128:             self.blocked(cmd, "no gate receipt")
129: 
130:     def test_git_alias_to_push_blocked(self):
131:         sh(["git", "config", "alias.ship", "push"], self.root)
132:         self.blocked("git ship origin main", "no gate receipt")
133: 
134:     def test_forged_unsigned_receipt_blocked(self):
135:         forged = {"head": g.head_sha(self.root), "created_at": time.time(),
136:                   "checks": [{"cmd": OK_CMD, "exit": 0}],
137:                   "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)),
138:                              "verdict": "CLEARED FOR TEST"}}
139:         os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
140:         g.ensure_key()  # a key exists, so only the missing/wrong signature can be the reason
141:         for sig in (None, "00" * 32):
142:             r = dict(forged)
143:             if sig:
144:                 r["sig"] = sig
145:             write(self.rpath(), json.dumps(r))
146:             self.blocked(self.push, "signature")
147: 
148:     def test_receipt_edited_after_signing_blocked(self):
149:         self.receipt()
150:         r = self.load_receipt()
151:         r["created_at"] += 5
152:         write(self.rpath(), json.dumps(r))
153:         self.blocked(self.push, "signature")
154: 
155:     def test_missing_key_blocked(self):
156:         self.receipt()
157:         os.remove(self.keyfile)
158:         self.blocked(self.push, "signing key")
159: 
160:     def test_nan_timestamp_blocked(self):
161:         self.receipt()
162:         with open(self.rpath(), encoding="utf-8") as f:
163:             text = f.read()
164:         write(self.rpath(), re.sub(r'"created_at":\s*[0-9.eE+-]+', '"created_at": NaN', text))
165:         self.blocked(self.push, "malformed")
166: 
167:     def test_malformed_receipt_blocked(self):
168:         os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
169:         write(self.rpath(), "{not json")
170:         self.blocked(self.push, "malformed")
171: 
172:     def test_stale_and_future_receipt_blocked(self):
173:         self.receipt(now=time.time() - 7200)
174:         self.blocked(self.push, "stale")
175:         self.receipt(now=time.time() + 7200)
176:         self.blocked(self.push, "stale")
177: 
178:     # ---- repo state
179:     def test_receipt_for_old_head_blocked(self):
180:         self.receipt()
181:         write(os.path.join(self.root, "a.txt"), "b", "a")
182:         sh(["git", "commit", "-q", "-am", "next"], self.root)
183:         self.blocked(self.push, "different commit")
184: 
185:     def test_dirty_tracked_tree_blocked(self):
186:         self.receipt()
187:         write(os.path.join(self.root, "a.txt"), "dirty", "a")
188:         self.blocked(self.push, "differ from HEAD")
189: 
190:     def test_hidden_modification_blocked(self):
191:         self.receipt()
192:         sh(["git", "update-index", "--assume-unchanged", "a.txt"], self.root)
193:         write(os.path.join(self.root, "a.txt"), "hidden edit", "a")
194:         self.blocked(self.push, "differ from HEAD")
195: 
196:     # ---- checks
197:     def test_recorded_failed_check_blocked(self):
198:         self.commit_checks([OK_CMD, BAD_CMD], "checks")
199:         self.receipt()
200:         self.blocked(self.push, "did not pass")
201: 
202:     def test_check_that_fails_on_rerun_blocked(self):
203:         flag = os.path.join(self.root, "flag.txt")
204:         write(flag, "x")
205:         self.commit_checks([FLAG_CMD], "flag check")
206:         self.receipt()
207:         self.assertTrue(self.allowed())
208:         os.remove(flag)
209:         self.blocked(self.push, "failed on re-run")
210: 
211:     # ---- review
212:     def test_negative_or_odd_verdicts_blocked(self):
213:         for v in ["BLOCKED", "NOT CLEARED", "UNCLEARED", "NEVER CLEARED", "CLEARED, BLOCKED items remain",
214:                   "CLEARED, BLOCKING items remain", ""]:
215:             self.write_review(f"VERDICT: {v}\n")
216:             self.receipt()
217:             self.blocked(self.push, "verdict")
218: 
219:     def test_empty_final_verdict_cancels_earlier_clearance(self):
220:         self.write_review("VERDICT: CLEARED FOR USE\nmore\nVERDICT:\n")
221:         self.receipt()
222:         self.blocked(self.push, "verdict")
223: 
224:     def test_last_verdict_wins_over_echoed_earlier_cleared(self):
225:         self.write_review("VERDICT: CLEARED earlier\nmore text\nVERDICT: BLOCKED now\n")
226:         self.receipt()
227:         self.blocked(self.push, "verdict")
228: 
229:     def test_review_edited_after_receipt_blocked(self):
230:         # review file is untracked, so the tree stays clean: only the hash check can catch this
231:         self.receipt()
232:         self.assertTrue(self.allowed())
233:         self.write_review("VERDICT: CLEARED FOR TEST\nedited after receipt\n")
234:         self.blocked(self.push, "review file changed")
235: 
236:     # ---- scope of the command
237:     def test_other_repository_not_covered_by_this_receipt(self):
238:         self.receipt()
239:         self.assertTrue(self.allowed())
240:         for cmd in (f'git -C "{self.other}" push origin {self.branch}',
241:                     f'cd "{self.other}" && git push origin {self.branch}'):
242:             self.blocked(cmd, "no gate receipt")
243: 
244:     def test_pushing_a_different_commit_blocked(self):
245:         sh(["git", "checkout", "-q", "-b", "other"], self.root)
246:         write(os.path.join(self.root, "a.txt"), "unreviewed", "a")
247:         sh(["git", "commit", "-q", "-am", "unreviewed"], self.root)
248:         sh(["git", "checkout", "-q", self.branch], self.root)
249:         self.receipt()
250:         self.blocked("git push origin other:main", "not the receipt's commit")
251:         self.blocked("git push origin --all", "cannot be tied")
252:         self.blocked("git push origin :main", "deletion")
253: 
254:     def test_history_change_bundled_with_push_blocked(self):
255:         sh(["git", "branch", "other"], self.root)
256:         self.receipt()
257:         self.blocked("git checkout other && git push origin HEAD", "history-changing")
258: 
259:     # ---- hook entrypoint
260:     def test_hook_entrypoint_exit_codes(self):
261:         if gate.__name__ != "pretool_gate":
262:             self.skipTest("entrypoint test only applies to the real gate")
263:         script = os.path.join(ENF, "pretool_gate.py")
264: 
265:         def run(payload):
266:             return subprocess.run([sys.executable, script], input=payload, text=True,
267:                                   capture_output=True, cwd=self.root)
268:         push = json.dumps({"tool_name": "Bash", "tool_input": {"command": self.push}, "cwd": self.root})
269:         r = run(push)
270:         self.assertEqual(r.returncode, 2)
271:         self.assertIn("no gate receipt", r.stderr)
272:         self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {"command": "ls"}, "cwd": self.root})).returncode, 0)
273:         self.assertEqual(run("garbage").returncode, 2)
274:         self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {}})).returncode, 2)
275:         self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {}})).returncode, 0)
276:         self.receipt()
277:         self.assertEqual(run(push).returncode, 0)
278: 
279: 
280: if __name__ == "__main__":
281:     unittest.main()

 succeeded in 407ms:
'CLEARED IF tests later pass' True
'CLEARED?' True
'CLEARED: unresolved critical issues' True
'CLEARED FOR USE' True
'NOT CLEARED' False
'CLEARED, BLOCKED items remain' False
'gh api repos/a/b/releases -f tag_name=v1' False ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'gh --repo a/b pr merge 12' False ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'vercel --yes' False ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'git -c alias.ship=push ship origin HEAD' True ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'git pu\\sh origin HEAD' False ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'git -C../other push origin HEAD' True ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'git -C "../other" push origin HEAD' True ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\other']

codex
The test suite stopped before reaching any gate assertions: all 25 tests failed during setup because the read-only sandbox has no writable temporary directory. Read-only probes have confirmed missed command shapes and accepted conditional verdicts; I’m checking their consequences before reporting findings.
web search: 
web search: https://cli.github.com/manual/gh_api
web search: 
web search: https://git-scm.com/docs/git-push
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import io, os, subprocess
from contextlib import ExitStack
from unittest.mock import patch
import gatelib as g, pretool_gate as gate, make_receipt as maker
root=os.path.realpath('virtual-review-root')
review=os.path.join(root,'review.md')
files={review:'VERDICT: CLEARED FOR USE\\n'}
state={'head':'a'*40,'dirty':False,'mutate':False,'config':''}
key=b'IN-MEMORY-TEST-KEY'
class Sink(io.StringIO):
    def __init__(self,path): super().__init__(); self.path=path
    def close(self): files[self.path]=self.getvalue(); super().close()
def memopen(path,mode='r',**kwargs):
    path=os.path.normpath(path)
    if 'w' in mode: return Sink(path)
    text=files[path]
    return io.BytesIO(text.encode()) if 'b' in mode else io.StringIO(text)
def git(args,cwd):
    if args[:2]==['config','--get-regexp']: out='alias.ship push\\n'
    elif args[:2]==['config','--get']: out=state['config']
    elif args[:2]==['rev-parse','--verify']: out='b'*40
    else: raise AssertionError(args)
    return subprocess.CompletedProcess(args,0,out,'')
def run(cmd,**kwargs):
    if state['mutate']:
        state['dirty']=True
        state['head']='b'*40
    return subprocess.CompletedProcess(cmd,0,'','')
with ExitStack() as s:
    for target,value in [(g,'head_sha'),(g,'tree_dirty')]:
        s.enter_context(patch.object(target,value,side_effect=lambda r,attr={'head_sha':'head','tree_dirty':'dirty'}[value]:state[attr]))
    s.enter_context(patch.object(g,'committed_checks',return_value=['verify-current-tree']))
    s.enter_context(patch.object(g,'ensure_key',return_value=key))
    s.enter_context(patch.object(g,'load_key',return_value=key))
    s.enter_context(patch.object(g,'git',side_effect=git))
    s.enter_context(patch.object(g,'repo_root',return_value=root))
    s.enter_context(patch('builtins.open',side_effect=memopen))
    s.enter_context(patch('os.path.isfile',side_effect=lambda p:os.path.normpath(p) in files))
    s.enter_context(patch('os.path.isdir',return_value=True))
    s.enter_context(patch('os.makedirs'))
    s.enter_context(patch('subprocess.run',side_effect=run))
    maker.make(root,'review.md',now=100)
    for cmd in ['git push origin HEAD','git ship origin other:main','git push --repo=origin other:main','git push origin head:main','gh api repos/a/b/releases -f tag_name=v1','vercel --yes']:
        print(repr(cmd),gate.evaluate(cmd,root,now=101))
    files[review]='VERDICT: CLEARED IF tests later pass\\n'
    maker.make(root,'review.md',now=100)
    print('CONDITIONAL REVIEW:',gate.evaluate('git push origin HEAD',root,now=101))
    files[review]='VERDICT: CLEARED FOR USE\\n'
    state['head']='b'*40
    maker.make(root,'review.md',now=100)
    print('UNCHANGED REVIEW REUSED FOR NEW HEAD:',gate.evaluate('git push origin HEAD',root,now=101))
    state['head']='a'*40
    maker.make(root,'review.md',now=100)
    state['mutate']=True
    print('CHECK CHANGES HEAD AND TRACKED FILE:',gate.evaluate('git push origin HEAD',root,now=101),'final state:',state)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 succeeded in 361ms:
'git push origin HEAD' (True, 'fresh signed HEAD-matched receipt')
'git ship origin other:main' (True, 'fresh signed HEAD-matched receipt')
'git push --repo=origin other:main' (True, 'fresh signed HEAD-matched receipt')
'git push origin head:main' (True, 'fresh signed HEAD-matched receipt')
'gh api repos/a/b/releases -f tag_name=v1' (True, 'not production-shaped')
'vercel --yes' (True, 'not production-shaped')
CONDITIONAL REVIEW: (True, 'fresh signed HEAD-matched receipt')
UNCHANGED REVIEW REUSED FOR NEW HEAD: (True, 'fresh signed HEAD-matched receipt')
CHECK CHANGES HEAD AND TRACKED FILE: (True, 'fresh signed HEAD-matched receipt') final state: {'head': 'bbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbbb', 'dirty': True, 'mutate': True, 'config': ''}

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git push -h' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git check-ref-format refs/heads/head' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 230ms:
usage: git push [<options>] [<repository> [<refspec>...]]

    -v, --[no-]verbose    be more verbose
    -q, --[no-]quiet      be more quiet
    --[no-]repo <repository>
                          repository
    --[no-]all            push all branches
    --[no-]branches       alias of --all
    --[no-]mirror         mirror all refs
    -d, --[no-]delete     delete refs
    --[no-]tags           push tags (can't be used with --all or --branches or --mirror)
    -n, --[no-]dry-run    dry run
    --[no-]porcelain      machine-readable output
    -f, --[no-]force      force updates
    --[no-]force-with-lease[=<refname>:<expect>]
                          require old value of ref to be at this value
    --[no-]force-if-includes
                          require remote updates to be integrated locally
    --[no-]recurse-submodules (check|on-demand|no)
                          control recursive pushing of submodules
    --[no-]thin           use thin pack
    --[no-]receive-pack <receive-pack>
                          receive pack program
    --[no-]exec <receive-pack>
                          receive pack program
    -u, --[no-]set-upstream
                          set upstream for git pull/status
    --[no-]progress       force progress reporting
    --[no-]prune          prune locally removed refs
    --no-verify           bypass pre-push hook
    --verify              opposite of --no-verify
    --[no-]follow-tags    push missing but relevant tags
    --[no-]signed[=(yes|no|if-asked)]
                          GPG sign the push
    --[no-]atomic         request atomic transaction on remote side
    -o, --[no-]push-option <server-specific>
                          option to transmit
    -4, --ipv4            use IPv4 addresses only
    -6, --ipv6            use IPv6 addresses only


 succeeded in 235ms:
web search: 
web search: 'remote.<name>.push'
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import os, subprocess
from unittest.mock import patch
import gatelib as g, pretool_gate as p
root=os.path.realpath('.')
cmds=['git pu\\\\sh origin HEAD','g\\\\it push origin HEAD','gh --repo owner/repo pr merge 12 --squash','gh pr -R owner/repo merge 12 --squash','git -C../other push origin HEAD','git \"-C\" \"../other\" push origin HEAD','vercel deploy --prod --cwd ../other','git push origin --branches']
with patch.object(p,'_prod_aliases',return_value=[]):
    for cmd in cmds:
        norm=g.normalize(cmd)
        print(repr(cmd),'shape=',p.is_production_shaped(norm),'dirs=',p._candidate_dirs(cmd,root))
with patch.object(g,'git',return_value=subprocess.CompletedProcess([],0,'','')):
    print('ALL BRANCHES:',p._push_ok('git push origin --branches',root,'a'*40))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 succeeded in 337ms:
'git pu\\sh origin HEAD' shape= False dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'g\\it push origin HEAD' shape= False dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'gh --repo owner/repo pr merge 12 --squash' shape= False dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'gh pr -R owner/repo merge 12 --squash' shape= False dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'git -C../other push origin HEAD' shape= True dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'git "-C" "../other" push origin HEAD' shape= True dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'vercel deploy --prod --cwd ../other' shape= True dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
'git push origin --branches' shape= True dirs= ['C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\docs\\governance\\enforcer']
ALL BRANCHES: (True, '')

codex
The probes confirm several ways to allow a push of an unapproved commit, including aliases, configured refspecs, `--repo=`, and `--branches`. They also confirm that verification reruns can dirty the tree without revoking allowance. I’m consolidating the findings with exact inputs and line references; no repository files were changed.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
from unittest.mock import patch
from subprocess import CompletedProcess
import gatelib as g
for status, flags, label in [('', 'H a.txt\\n', 'clean tracked / ignored root files'),('', 'h a.txt\\n', 'assume-unchanged'),('', 'S a.txt\\n', 'skip-worktree'),(' M submodule\\n','H submodule\\n','reported dirty submodule')]:
    with patch.object(g,'git',side_effect=[CompletedProcess([],0,status,''),CompletedProcess([],0,flags,'')]):
        print(label, 'dirty=',g.tree_dirty('.'))
for value in ['NaN','Infinity','-Infinity','1e9999']:
    import io, math
    with patch('builtins.open',return_value=io.StringIO('{\"created_at\":'+value+'}')):
        try:
            r=g.strict_json_load('IN-MEMORY-ONLY')
            print(value,'finite=',math.isfinite(r['created_at']))
        except ValueError:
            print(value,'rejected by parser')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 succeeded in 366ms:
clean tracked / ignored root files dirty= False
assume-unchanged dirty= True
skip-worktree dirty= True
reported dirty submodule dirty= True
NaN rejected by parser
Infinity rejected by parser
-Infinity rejected by parser
1e9999 finite= False

codex
Verification: the permitted suite encountered 25 setup errors because the read-only sandbox has no writable temporary directory. Findings below were checked with read-only, in-memory probes. No files were modified or top-level receipts read.

1. **BLOCKING — GitHub commands bypass detection.** [pretool_gate.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:25>), line 27. With no receipt, `gh --repo owner/repo pr merge 12 --squash` and `gh api repos/owner/repo/releases -f tag_name=v1` return **false ALLOW**, “not production-shaped.” The first breaks the required adjacent words; the second implicitly uses POST without `-X`. [GitHub documents both options and implicit POST behavior.](https://cli.github.com/manual/gh_api)

2. **BLOCKING — Vercel’s default deployment command is missed.** [pretool_gate.py:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:28>). With no receipt, `vercel --yes` returns **false ALLOW**. Vercel permits omission of `deploy`; a new project’s first deployment is production even without `--prod`. [Vercel CLI documentation.](https://vercel.com/docs/cli/deploy)

3. **BLOCKING — Basic Bash escaping defeats normalization.** [gatelib.py:132](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:132>). With no receipt, `git pu\sh origin main` returns **false ALLOW**, although Bash executes `git push`. Likewise, `g\<LF>it pu\<LF>sh origin main` executes a push: Bash removes backslash-newline, whereas normalization replaces it with spaces.

4. **BLOCKING — Another repository can use the current repository’s receipt.** [pretool_gate.py:64](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:64>). Let repository A have a valid receipt and sibling B have none. From A, `git -C../other push origin HEAD` or `git "-C" "../other" push origin HEAD` receives **false ALLOW** because candidate parsing checks only A. `vercel deploy --prod --cwd ../other` similarly ignores its deployment directory. [Vercel documents `--cwd`.](https://vercel.com/docs/cli/deploy)

5. **BLOCKING — Aliases in the target repository are never inspected.** [pretool_gate.py:162](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:162>). A has no `ship` alias; B has `alias.ship=push` and no receipt. From A, `git -C ../other ship origin main` returns **false ALLOW**, “not production-shaped,” before discovering B or its aliases.

6. **BLOCKING — Recognized push aliases bypass source validation.** [pretool_gate.py:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:78>). With a valid receipt for HEAD H, `alias.ship=push`, and branch `other` at unapproved commit U, `git ship origin other:main` receives **false ALLOW**. Detection recognizes the alias, but `_push_ok()` validates only literal `push`.

7. **BLOCKING — `--repo=` discards the actual refspec.** [pretool_gate.py:83](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:83>). With approved H and branch `other` at U, `git push --repo=origin other:main` receives **false ALLOW**. Removing options leaves one positional argument; `[1:]` incorrectly discards that source refspec as the repository.

8. **BLOCKING — An equivalent bulk-push option is allowed.** [pretool_gate.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:81>). With a valid H receipt and another branch at U, `git push origin --branches` receives **false ALLOW**. Installed Git’s help confirms `--branches` is an alias of the explicitly rejected `--all`.

9. **BLOCKING — Configured push refspecs are ignored.** [pretool_gate.py:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:85>). With a valid H receipt, `remote.origin.push=other:main`, `other` at U, and `push.default` unset, `git push origin` receives **false ALLOW**. Git pushes U using the configured mapping; the gate checks only `push.default`. [Git’s refspec precedence.](https://git-scm.com/docs/git-push)

10. **BLOCKING — Lowercase branch names receive HEAD’s exemption.** [pretool_gate.py:93](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:93>). With approved H and a branch named `head` at U, `git push origin head:main` receives **false ALLOW** because `src.upper() == "HEAD"` skips source resolution. Git accepts `refs/heads/head` as a valid branch name.

11. **BLOCKING — Ref mutation can precede an approved-looking push.** [pretool_gate.py:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:34>). With approved H, non-current branch `release` at H, and `other` at U, `git branch -f release other && git push origin release:main` receives **false ALLOW**. The gate validates `release` before execution, then the command retargets it to U. `git tag -f release other` has the same defect.

12. **BLOCKING — Conditional clearance is accepted.** [gatelib.py:70](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:70>). A signed receipt whose review ends with `VERDICT: CLEARED IF tests later pass` permits `git push origin HEAD`: **false ALLOW**. The denylist omits `IF`, so an explicitly conditional review passes.

13. **BLOCKING — An old genuine review can certify new, unreviewed changes.** [make_receipt.py:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/make_receipt.py:35>). Obtain clearance for commit A, commit unreviewed changes as B, then run `make_receipt.py --review review.md` using the unchanged A review. If checks pass, the signer issues a B receipt and the gate permits pushing B: **false ALLOW**. No key extraction or review forgery is needed; the review is never bound to its reviewed commit.

14. **BLOCKING — Verification reruns can invalidate the checked state.** [pretool_gate.py:151](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:151>). Commit this check:

    `python -c "from pathlib import Path; p=Path('flag.txt'); Path('a.txt').write_text('dirty') if p.exists() else p.touch()"`

    Start with tracked `a.txt` clean and untracked `flag.txt` absent. Receipt creation produces the flag and records exit 0. Gate evaluation checks a clean tree, reruns the check—which dirties `a.txt`—and still permits deployment: **false ALLOW**. HEAD, tree cleanliness, and review integrity are not revalidated after checks.

VERDICT: BLOCKED
tokens used
89,676
Verification: the permitted suite encountered 25 setup errors because the read-only sandbox has no writable temporary directory. Findings below were checked with read-only, in-memory probes. No files were modified or top-level receipts read.

1. **BLOCKING — GitHub commands bypass detection.** [pretool_gate.py:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:25>), line 27. With no receipt, `gh --repo owner/repo pr merge 12 --squash` and `gh api repos/owner/repo/releases -f tag_name=v1` return **false ALLOW**, “not production-shaped.” The first breaks the required adjacent words; the second implicitly uses POST without `-X`. [GitHub documents both options and implicit POST behavior.](https://cli.github.com/manual/gh_api)

2. **BLOCKING — Vercel’s default deployment command is missed.** [pretool_gate.py:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:28>). With no receipt, `vercel --yes` returns **false ALLOW**. Vercel permits omission of `deploy`; a new project’s first deployment is production even without `--prod`. [Vercel CLI documentation.](https://vercel.com/docs/cli/deploy)

3. **BLOCKING — Basic Bash escaping defeats normalization.** [gatelib.py:132](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:132>). With no receipt, `git pu\sh origin main` returns **false ALLOW**, although Bash executes `git push`. Likewise, `g\<LF>it pu\<LF>sh origin main` executes a push: Bash removes backslash-newline, whereas normalization replaces it with spaces.

4. **BLOCKING — Another repository can use the current repository’s receipt.** [pretool_gate.py:64](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:64>). Let repository A have a valid receipt and sibling B have none. From A, `git -C../other push origin HEAD` or `git "-C" "../other" push origin HEAD` receives **false ALLOW** because candidate parsing checks only A. `vercel deploy --prod --cwd ../other` similarly ignores its deployment directory. [Vercel documents `--cwd`.](https://vercel.com/docs/cli/deploy)

5. **BLOCKING — Aliases in the target repository are never inspected.** [pretool_gate.py:162](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:162>). A has no `ship` alias; B has `alias.ship=push` and no receipt. From A, `git -C ../other ship origin main` returns **false ALLOW**, “not production-shaped,” before discovering B or its aliases.

6. **BLOCKING — Recognized push aliases bypass source validation.** [pretool_gate.py:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:78>). With a valid receipt for HEAD H, `alias.ship=push`, and branch `other` at unapproved commit U, `git ship origin other:main` receives **false ALLOW**. Detection recognizes the alias, but `_push_ok()` validates only literal `push`.

7. **BLOCKING — `--repo=` discards the actual refspec.** [pretool_gate.py:83](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:83>). With approved H and branch `other` at U, `git push --repo=origin other:main` receives **false ALLOW**. Removing options leaves one positional argument; `[1:]` incorrectly discards that source refspec as the repository.

8. **BLOCKING — An equivalent bulk-push option is allowed.** [pretool_gate.py:81](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:81>). With a valid H receipt and another branch at U, `git push origin --branches` receives **false ALLOW**. Installed Git’s help confirms `--branches` is an alias of the explicitly rejected `--all`.

9. **BLOCKING — Configured push refspecs are ignored.** [pretool_gate.py:85](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:85>). With a valid H receipt, `remote.origin.push=other:main`, `other` at U, and `push.default` unset, `git push origin` receives **false ALLOW**. Git pushes U using the configured mapping; the gate checks only `push.default`. [Git’s refspec precedence.](https://git-scm.com/docs/git-push)

10. **BLOCKING — Lowercase branch names receive HEAD’s exemption.** [pretool_gate.py:93](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:93>). With approved H and a branch named `head` at U, `git push origin head:main` receives **false ALLOW** because `src.upper() == "HEAD"` skips source resolution. Git accepts `refs/heads/head` as a valid branch name.

11. **BLOCKING — Ref mutation can precede an approved-looking push.** [pretool_gate.py:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:34>). With approved H, non-current branch `release` at H, and `other` at U, `git branch -f release other && git push origin release:main` receives **false ALLOW**. The gate validates `release` before execution, then the command retargets it to U. `git tag -f release other` has the same defect.

12. **BLOCKING — Conditional clearance is accepted.** [gatelib.py:70](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:70>). A signed receipt whose review ends with `VERDICT: CLEARED IF tests later pass` permits `git push origin HEAD`: **false ALLOW**. The denylist omits `IF`, so an explicitly conditional review passes.

13. **BLOCKING — An old genuine review can certify new, unreviewed changes.** [make_receipt.py:35](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/make_receipt.py:35>). Obtain clearance for commit A, commit unreviewed changes as B, then run `make_receipt.py --review review.md` using the unchanged A review. If checks pass, the signer issues a B receipt and the gate permits pushing B: **false ALLOW**. No key extraction or review forgery is needed; the review is never bound to its reviewed commit.

14. **BLOCKING — Verification reruns can invalidate the checked state.** [pretool_gate.py:151](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:151>). Commit this check:

    `python -c "from pathlib import Path; p=Path('flag.txt'); Path('a.txt').write_text('dirty') if p.exists() else p.touch()"`

    Start with tracked `a.txt` clean and untracked `flag.txt` absent. Receipt creation produces the flag and records exit 0. Gate evaluation checks a clean tree, reruns the check—which dirties `a.txt`—and still permits deployment: **false ALLOW**. HEAD, tree cleanliness, and review integrity are not revalidated after checks.

VERDICT: BLOCKED
