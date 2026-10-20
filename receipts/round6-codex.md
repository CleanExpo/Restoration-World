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
session id: 01a127ed-61f9-78c2-bc4e-a5227755cadb
--------
user
Read docs\governance\enforcer\REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its scope and verification requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 468ms:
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

Read, in docs\governance\enforcer: PRODUCTION-RULES.md, gatelib.py, pretool_gate.py, make_receipt.py, tests\test_gate.py, tests\null_gate.py.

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
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'AGENTS.md'; Get-ChildItem -LiteralPath 'docs','docs\\governance','docs\\governance\\enforcer','docs\\governance\\enforcer\\tests' -Filter AGENTS.md -Force | Select-Object -ExpandProperty FullName" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'docs\\governance\\enforcer\\PRODUCTION-RULES.md','docs\\governance\\enforcer\\gatelib.py','docs\\governance\\enforcer\\pretool_gate.py','docs\\governance\\enforcer\\make_receipt.py','docs\\governance\\enforcer\\tests\\test_gate.py','docs\\governance\\enforcer\\tests\\null_gate.py'); foreach ("'$p in $paths) { Write-Output $p; $i = 0; Get-Content -LiteralPath $p | ForEach-Object { $i++; '"'{0,4}: {1}' -f "'$i, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'.agents\\skills\\code-review\\SKILL.md','.codex\\skills\\code-review\\SKILL.md','C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md','C:\\Users\\Disaster Recovery 4\\.agents\\skills\\code-review\\SKILL.md'); foreach ("'$p in $paths) { if (Test-Path -LiteralPath $p) { Write-Output $p; Get-Content -LiteralPath $p } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 405ms:
Get-Content : Cannot find path 'AGENTS.md' because it does not exist.
At line:2 char:1
+ Get-Content -LiteralPath 'AGENTS.md'; Get-ChildItem -LiteralPath 'doc ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (AGENTS.md:String) [Get-Content], ItemNotFoundException
    + FullyQualifiedErrorId : PathNotFound,Microsoft.PowerShell.Commands.GetContentCommand
 

 succeeded in 343ms:
C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md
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

 succeeded in 380ms:
docs\governance\enforcer\PRODUCTION-RULES.md
   1: # Production rules (Restoration World)
   2: 
   3: Injected at session start by hook. These are mechanical, not remembered.
   4: 
   5: - Nothing is pushed, merged, published or deployed without a fresh gate receipt for the current commit.
   6: - A receipt needs: every verification command exited 0, a second-model review whose last VERDICT is CLEARED, a clean tracked tree, and an age under one hour.
   7: - No self-certification. The agent that wrote the work never marks it reviewed.
   8: - No spend, rented compute, paid asset or credential without founder approval.
   9: - Merges and the Paying Clients release are founder-only actions.
  10: - If the gate blocks, fix the cause. Never edit the receipt, the review file, or the gate to get past it.
  11: - Changing this file, the gate, or the charter is a founder decision, not an agent decision.
docs\governance\enforcer\gatelib.py
   1: """Shared helpers for the production gate (enforcer, Restoration World). Standard library only."""
   2: import hashlib
   3: import os
   4: import re
   5: import subprocess
   6: 
   7: VERDICT_RE = re.compile(r"^\s*VERDICT:\s*(.+?)\s*$")
   8: 
   9: 
  10: def git(args, cwd):
  11:     return subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True)
  12: 
  13: 
  14: def repo_root(cwd):
  15:     p = git(["rev-parse", "--show-toplevel"], cwd)
  16:     return os.path.realpath(p.stdout.strip()) if p.returncode == 0 else None
  17: 
  18: 
  19: def head_sha(root):
  20:     p = git(["rev-parse", "HEAD"], root)
  21:     return p.stdout.strip() if p.returncode == 0 else None
  22: 
  23: 
  24: def tree_dirty(root):
  25:     # Tracked changes only: untracked files cannot be pushed, and the receipt itself is untracked.
  26:     p = git(["status", "--porcelain", "--untracked-files=no"], root)
  27:     return p.returncode != 0 or bool(p.stdout.strip())
  28: 
  29: 
  30: def sha256_file(path):
  31:     h = hashlib.sha256()
  32:     with open(path, "rb") as f:
  33:         for chunk in iter(lambda: f.read(65536), b""):
  34:             h.update(chunk)
  35:     return h.hexdigest().upper()
  36: 
  37: 
  38: def last_verdict(path):
  39:     """Return the text of the LAST 'VERDICT:' line, or None. Reviewers echo earlier files, so only the last counts."""
  40:     found = None
  41:     with open(path, encoding="utf-8", errors="replace") as f:
  42:         for line in f:
  43:             m = VERDICT_RE.match(line)
  44:             if m:
  45:                 found = m.group(1)
  46:     return found
  47: 
  48: 
  49: def verdict_is_cleared(text):
  50:     if not text:
  51:         return False
  52:     up = text.upper()
  53:     return "CLEARED" in up and "BLOCKED" not in up and "NOT CLEARED" not in up
  54: 
  55: 
  56: def inside(root, path):
  57:     real = os.path.realpath(path)
  58:     return real == root or real.startswith(root + os.sep)
docs\governance\enforcer\pretool_gate.py
   1: #!/usr/bin/env python3
   2: """PreToolUse hook. Blocks production-shaped shell commands unless a fresh receipt matches HEAD.
   3: 
   4: Exit 0 = allow. Exit 2 = block (reason on stderr). Fails closed for production-shaped commands.
   5: Known limit: this reads the command text. A command built to hide its shape (encoded, split across
   6: files) can slip past; the gate narrows the path, it does not replace the founder's merge control.
   7: """
   8: import json
   9: import os
  10: import re
  11: import sys
  12: import time
  13: 
  14: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
  15: import gatelib as g  # noqa: E402
  16: 
  17: PROD_PATTERNS = [
  18:     r"\bgit\b[^\n;&|]*\bpush\b",
  19:     r"\bgit\b[^\n;&|]*\bmerge\b",
  20:     r"\bgh\s+pr\s+merge\b",
  21:     r"\bgh\s+release\s+(?:create|upload|edit)\b",
  22:     r"\bvercel\b[^\n;&|]*(?:\bdeploy\b|\bpromote\b|--prod)",
  23:     r"\bnpm\s+publish\b",
  24:     r"\bdeploy\.sh\b",
  25: ]
  26: MAX_AGE_SECONDS = 3600
  27: 
  28: 
  29: def is_production_shaped(command):
  30:     return any(re.search(p, command, re.IGNORECASE) for p in PROD_PATTERNS)
  31: 
  32: 
  33: def evaluate(command, cwd, now=None):
  34:     """Return (allowed, reason)."""
  35:     if not is_production_shaped(command):
  36:         return True, "not production-shaped"
  37:     now = time.time() if now is None else now
  38:     root = g.repo_root(cwd)
  39:     if not root:
  40:         return False, "not inside a git repository; cannot verify a receipt"
  41:     rp = os.path.join(root, ".claude", "gate-receipt.json")
  42:     if not os.path.isfile(rp):
  43:         return False, "no gate receipt (.claude/gate-receipt.json)"
  44:     try:
  45:         with open(rp, encoding="utf-8") as f:
  46:             r = json.load(f)
  47:     except Exception as e:  # unreadable or malformed
  48:         return False, f"receipt unreadable: {e}"
  49:     head = g.head_sha(root)
  50:     if not head or r.get("head") != head:
  51:         return False, "receipt is for a different commit than HEAD"
  52:     if g.tree_dirty(root):
  53:         return False, "working tree has uncommitted tracked changes"
  54:     created = r.get("created_at")
  55:     if not isinstance(created, (int, float)):
  56:         return False, "receipt has no valid timestamp"
  57:     age = now - created
  58:     if age < 0 or age > MAX_AGE_SECONDS:
  59:         return False, "receipt is stale or dated in the future"
  60:     checks = r.get("checks")
  61:     if not isinstance(checks, list) or not checks:
  62:         return False, "receipt records no verification commands"
  63:     for c in checks:
  64:         if not isinstance(c, dict) or c.get("exit") != 0:
  65:             return False, f"verification command failed or malformed: {c.get('cmd') if isinstance(c, dict) else c}"
  66:     rv = r.get("review")
  67:     if not isinstance(rv, dict) or not rv.get("file"):
  68:         return False, "receipt has no second-model review"
  69:     rfile = os.path.join(root, rv["file"])
  70:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
  71:         return False, "review file missing or outside the repository"
  72:     if g.sha256_file(rfile) != str(rv.get("sha256", "")).upper():
  73:         return False, "review file changed since the receipt was made"
  74:     if not g.verdict_is_cleared(g.last_verdict(rfile)):
  75:         return False, "last review verdict is not CLEARED"
  76:     return True, "fresh HEAD-matched receipt"
  77: 
  78: 
  79: def main():
  80:     try:
  81:         data = json.loads(sys.stdin.read())
  82:     except Exception:
  83:         sys.stderr.write("gate: unreadable hook input; failing closed\n")
  84:         return 2
  85:     if data.get("tool_name") != "Bash":
  86:         return 0
  87:     ti = data.get("tool_input") or {}
  88:     cmd = ti.get("command")
  89:     if not isinstance(cmd, str):
  90:         sys.stderr.write("gate: Bash call without a readable command; failing closed\n")
  91:         return 2
  92:     ok, reason = evaluate(cmd, data.get("cwd") or os.getcwd())
  93:     if not ok:
  94:         sys.stderr.write(f"BLOCKED by production gate: {reason}. Run make_receipt.py after a cleared review.\n")
  95:         return 2
  96:     return 0
  97: 
  98: 
  99: if __name__ == "__main__":
 100:     sys.exit(main())
docs\governance\enforcer\make_receipt.py
   1: #!/usr/bin/env python3
   2: """Write .claude/gate-receipt.json for the current HEAD.
   3: 
   4: Usage: make_receipt.py --checks checks.json --review receipts/roundN-codex.md
   5: checks.json is a JSON list of shell commands; each is run and its exit code recorded as it really was.
   6: The receipt records the truth; the gate decides. This script never edits a review or a verdict.
   7: """
   8: import argparse
   9: import json
  10: import os
  11: import subprocess
  12: import sys
  13: import time
  14: 
  15: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
  16: import gatelib as g  # noqa: E402
  17: 
  18: 
  19: def make(root, checks_file, review_rel, now=None):
  20:     head = g.head_sha(root)
  21:     if not head:
  22:         raise SystemExit("make_receipt: no HEAD commit")
  23:     with open(checks_file, encoding="utf-8") as f:
  24:         commands = json.load(f)
  25:     results = []
  26:     for cmd in commands:
  27:         p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True)
  28:         results.append({"cmd": cmd, "exit": p.returncode})
  29:     rfile = os.path.join(root, review_rel)
  30:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
  31:         raise SystemExit("make_receipt: review file missing or outside the repository")
  32:     receipt = {
  33:         "head": head,
  34:         "created_at": time.time() if now is None else now,
  35:         "checks": results,
  36:         "review": {
  37:             "file": review_rel.replace("\\", "/"),
  38:             "sha256": g.sha256_file(rfile),
  39:             "verdict": g.last_verdict(rfile),
  40:         },
  41:     }
  42:     out = os.path.join(root, ".claude", "gate-receipt.json")
  43:     os.makedirs(os.path.dirname(out), exist_ok=True)
  44:     with open(out, "w", encoding="utf-8") as f:
  45:         json.dump(receipt, f, indent=2)
  46:     return receipt
  47: 
  48: 
  49: def main():
  50:     ap = argparse.ArgumentParser()
  51:     ap.add_argument("--checks", required=True)
  52:     ap.add_argument("--review", required=True)
  53:     a = ap.parse_args()
  54:     root = g.repo_root(os.getcwd())
  55:     if not root:
  56:         raise SystemExit("make_receipt: run inside the repository")
  57:     r = make(root, a.checks, a.review)
  58:     print(json.dumps(r, indent=2))
  59:     return 0
  60: 
  61: 
  62: if __name__ == "__main__":
  63:     sys.exit(main())
docs\governance\enforcer\tests\test_gate.py
   1: """Red-then-green proof for the production gate.
   2: 
   3: GREEN: python -m unittest tests.test_gate           (real gate)
   4: RED:   set GATE_MODULE=null_gate  then the same     (do-nothing gate; blocking tests must FAIL)
   5: """
   6: import importlib
   7: import json
   8: import os
   9: import subprocess
  10: import sys
  11: import tempfile
  12: import time
  13: import unittest
  14: 
  15: HERE = os.path.dirname(os.path.abspath(__file__))
  16: ENF = os.path.dirname(HERE)
  17: sys.path.insert(0, ENF)
  18: sys.path.insert(0, HERE)
  19: gate = importlib.import_module(os.environ.get("GATE_MODULE", "pretool_gate"))
  20: import make_receipt  # noqa: E402
  21: import gatelib as g  # noqa: E402
  22: 
  23: PUSH = "git push origin main"
  24: PY = f'"{sys.executable}"'
  25: OK_CMD = f'{PY} -c "import sys; sys.exit(0)"'
  26: BAD_CMD = f'{PY} -c "import sys; sys.exit(1)"'
  27: 
  28: 
  29: def sh(args, cwd):
  30:     subprocess.run(args, cwd=cwd, check=True, capture_output=True)
  31: 
  32: 
  33: class GateTests(unittest.TestCase):
  34:     def setUp(self):
  35:         self.tmp = tempfile.TemporaryDirectory()
  36:         self.root = os.path.realpath(self.tmp.name)
  37:         sh(["git", "init", "-q"], self.root)
  38:         sh(["git", "config", "user.email", "t@example.com"], self.root)
  39:         sh(["git", "config", "user.name", "t"], self.root)
  40:         os.makedirs(os.path.join(self.root, "receipts"))
  41:         self.review = os.path.join(self.root, "receipts", "round1.md")
  42:         self.write_review("echoed old text\nVERDICT: CLEARED FOR TEST\n")
  43:         with open(os.path.join(self.root, "a.txt"), "w") as f:
  44:             f.write("a")
  45:         self.checks = os.path.join(self.root, "checks.json")
  46:         self.write_checks([OK_CMD])
  47:         sh(["git", "add", "-A"], self.root)
  48:         sh(["git", "commit", "-q", "-m", "init"], self.root)
  49: 
  50:     def tearDown(self):
  51:         self.tmp.cleanup()
  52: 
  53:     def write_review(self, text):
  54:         with open(self.review, "w", encoding="utf-8") as f:
  55:             f.write(text)
  56: 
  57:     def write_checks(self, cmds):
  58:         with open(self.checks, "w", encoding="utf-8") as f:
  59:             json.dump(cmds, f)
  60: 
  61:     def receipt(self, now=None):
  62:         return make_receipt.make(self.root, self.checks, "receipts/round1.md", now=now)
  63: 
  64:     def allowed(self, cmd=PUSH, now=None):
  65:         return gate.evaluate(cmd, self.root, now=now)[0]
  66: 
  67:     # ---- should be allowed
  68:     def test_non_production_command_allowed(self):
  69:         self.assertTrue(self.allowed("ls -la"))
  70: 
  71:     def test_push_allowed_with_fresh_cleared_receipt(self):
  72:         self.receipt()
  73:         self.assertTrue(self.allowed())
  74: 
  75:     # ---- should be blocked (these fail on the null gate)
  76:     def test_push_blocked_without_receipt(self):
  77:         self.assertFalse(self.allowed())
  78: 
  79:     def test_other_production_shapes_blocked_without_receipt(self):
  80:         for cmd in ["git -C . push", "gh pr merge 12", "vercel deploy --prod --yes",
  81:                     "npm publish", "./deploy.sh", "gh release create v1", "git merge feature"]:
  82:             self.assertFalse(self.allowed(cmd), cmd)
  83: 
  84:     def test_receipt_for_old_head_blocked(self):
  85:         self.receipt()
  86:         with open(os.path.join(self.root, "a.txt"), "a") as f:
  87:             f.write("b")
  88:         sh(["git", "commit", "-q", "-am", "next"], self.root)
  89:         self.assertFalse(self.allowed())
  90: 
  91:     def test_dirty_tracked_tree_blocked(self):
  92:         self.receipt()
  93:         with open(os.path.join(self.root, "a.txt"), "a") as f:
  94:             f.write("dirty")
  95:         self.assertFalse(self.allowed())
  96: 
  97:     def test_failed_check_blocked(self):
  98:         self.write_checks([OK_CMD, BAD_CMD])
  99:         sh(["git", "add", "-A"], self.root)
 100:         sh(["git", "commit", "-q", "-m", "checks"], self.root)
 101:         self.receipt()
 102:         self.assertFalse(self.allowed())
 103: 
 104:     def test_blocked_verdict_blocked(self):
 105:         self.write_review("VERDICT: BLOCKED\n")
 106:         sh(["git", "add", "-A"], self.root)
 107:         sh(["git", "commit", "-q", "-m", "review"], self.root)
 108:         self.receipt()
 109:         self.assertFalse(self.allowed())
 110: 
 111:     def test_tampered_review_blocked(self):
 112:         self.receipt()
 113:         self.write_review("VERDICT: CLEARED FOR TEST\nedited after receipt\n")
 114:         sh(["git", "add", "-A"], self.root)
 115:         # the commit would change HEAD, so tamper without committing and check the hash path directly
 116:         sh(["git", "checkout", "--", "."], self.root)
 117:         self.write_review("VERDICT: CLEARED FOR TEST\nedited after receipt\n")
 118:         sh(["git", "update-index", "--assume-unchanged", "receipts/round1.md"], self.root)
 119:         self.assertFalse(self.allowed())
 120: 
 121:     def test_stale_receipt_blocked(self):
 122:         self.receipt(now=time.time() - 7200)
 123:         self.assertFalse(self.allowed())
 124: 
 125:     def test_future_dated_receipt_blocked(self):
 126:         self.receipt(now=time.time() + 7200)
 127:         self.assertFalse(self.allowed())
 128: 
 129:     def test_malformed_receipt_blocked(self):
 130:         os.makedirs(os.path.join(self.root, ".claude"), exist_ok=True)
 131:         with open(os.path.join(self.root, ".claude", "gate-receipt.json"), "w") as f:
 132:             f.write("{not json")
 133:         self.assertFalse(self.allowed())
 134: 
 135:     def test_last_verdict_wins_over_echoed_earlier_cleared(self):
 136:         self.write_review("VERDICT: CLEARED earlier\nmore text\nVERDICT: BLOCKED now\n")
 137:         sh(["git", "add", "-A"], self.root)
 138:         sh(["git", "commit", "-q", "-m", "r"], self.root)
 139:         self.receipt()
 140:         self.assertFalse(self.allowed())
 141: 
 142:     def test_hook_entrypoint_exit_codes(self):
 143:         if gate.__name__ != "pretool_gate":
 144:             self.skipTest("entrypoint test only applies to the real gate")
 145:         script = os.path.join(ENF, "pretool_gate.py")
 146: 
 147:         def run(payload):
 148:             return subprocess.run([sys.executable, script], input=payload, text=True,
 149:                                   capture_output=True, cwd=self.root).returncode
 150:         self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {"command": PUSH}, "cwd": self.root})), 2)
 151:         self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {"command": "ls"}, "cwd": self.root})), 0)
 152:         self.assertEqual(run("garbage"), 2)
 153:         self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {}})), 0)
 154: 
 155: 
 156: if __name__ == "__main__":
 157:     unittest.main()
docs\governance\enforcer\tests\null_gate.py
   1: """Deliberately useless gate used only for the RED run: it allows everything."""
   2: 
   3: 
   4: def evaluate(command, cwd, now=None):
   5:     return True, "null gate allows everything"

codex
I’m using the code-review skill for this audit. The gate trusts editable receipt fields; I’ll check whether that permits forged approval and whether the tests isolate the protections they claim to prove.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE = '"'1'; python -m unittest discover -s tests -p test_gate.py" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 exited 1 in 1748ms:
EEEEEEEEEEEEEE
======================================================================
ERROR: test_blocked_verdict_blocked (test_gate.GateTests.test_blocked_verdict_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
ERROR: test_failed_check_blocked (test_gate.GateTests.test_failed_check_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
ERROR: test_future_dated_receipt_blocked (test_gate.GateTests.test_future_dated_receipt_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
ERROR: test_push_allowed_with_fresh_cleared_receipt (test_gate.GateTests.test_push_allowed_with_fresh_cleared_receipt)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
ERROR: test_stale_receipt_blocked (test_gate.GateTests.test_stale_receipt_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
ERROR: test_tampered_review_blocked (test_gate.GateTests.test_tampered_review_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer\tests\test_gate.py", line 35, in setUp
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
Ran 14 tests in 1.431s

FAILED (errors=14)

codex
The suite could not run: all 14 tests failed during setup because the read-only sandbox has no writable temporary directory. Inspection also found that the review-tampering test blocks on staged changes before reaching the hash check, so it does not prove that protection works. I’m checking the remaining cases with in-memory probes that leave files untouched.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import copy, hashlib, io, json, os
from unittest.mock import patch
import pretool_gate as gate
import gatelib as g

commands = [
    'git push origin main',
    'env FOO=bar git push origin main',
    'echo ready && git push origin main',
    'git -c alias.ship=push ship origin main',
    'gh \"pr\" \"merge\" 12',
    'npm --access public publish',
    'gh api -X PUT repos/acme/app/pulls/12/merge',
    'vercel --yes',
    'netlify deploy --prod',
    'firebase deploy',
    'git\\n push origin main',
    'echo \"git push origin main\"',
]
for command in commands:
    print('shape', repr(command), gate.is_production_shaped(command))
for verdict in ['CLEARED FOR USE', 'NOT CLEARED', 'CLEARED, BLOCKED items remain', 'UNCLEARED', 'CLEARED, BLOCKING items remain', 'NEVER CLEARED']:
    print('verdict', repr(verdict), g.verdict_is_cleared(verdict))

root = os.path.abspath('synthetic-review-root')
receipt_path = os.path.join(root, '.claude', 'gate-receipt.json')
review_path = os.path.join(root, 'review.md')
head = 'a' * 40
review_text = 'VERDICT: CLEARED FOR USE\\n'
receipt = {'head': head, 'created_at': 10000, 'checks': [{'cmd':'never actually executed', 'exit':0}], 'review': {'file':'review.md', 'sha256': hashlib.sha256(review_text.encode()).hexdigest()}}

def probe(label, record, command='git push origin main', review=review_text):
    def opened(path, mode='r', **kwargs):
        if path == receipt_path:
            return io.StringIO(json.dumps(record))
        if path == review_path:
            return io.BytesIO(review.encode()) if 'b' in mode else io.StringIO(review)
        raise AssertionError('Unexpected read: ' + str(path))
    with patch.object(g, 'repo_root', return_value=root), patch.object(g, 'head_sha', return_value=head), patch.object(g, 'tree_dirty', return_value=False), patch.object(os.path, 'isfile', return_value=True), patch('builtins.open', side_effect=opened):
        print(label, gate.evaluate(command, root, now=10000))

probe('fabricated review and checks', receipt)
stale = copy.deepcopy(receipt)
stale['created_at'] = float('nan')
probe('NaN timestamp', stale)
stale['created_at'] = 6400
probe('exactly 3600 seconds old', stale)
probe('different command repo', receipt, 'git -C ../unreviewed-repo push origin main')
probe('different pushed commit', receipt, 'git push origin unreviewed-branch:main')
probe('HEAD changed before push', receipt, 'git checkout unreviewed-branch && git push origin HEAD:main')
empty_verdict = 'VERDICT: CLEARED FOR USE\\nVERDICT:\\n'
record = copy.deepcopy(receipt)
record['review']['sha256'] = hashlib.sha256(empty_verdict.encode()).hexdigest()
probe('last verdict empty', record, review=empty_verdict)
print('detached HEAD uses same rev-parse HEAD check; no branch restriction exists')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 succeeded in 373ms:
shape 'git push origin main' True
shape 'env FOO=bar git push origin main' True
shape 'echo ready && git push origin main' True
shape 'git -c alias.ship=push ship origin main' True
shape 'gh "pr" "merge" 12' False
shape 'npm --access public publish' False
shape 'gh api -X PUT repos/acme/app/pulls/12/merge' False
shape 'vercel --yes' False
shape 'netlify deploy --prod' False
shape 'firebase deploy' False
shape 'git\n push origin main' False
shape 'echo "git push origin main"' True
verdict 'CLEARED FOR USE' True
verdict 'NOT CLEARED' False
verdict 'CLEARED, BLOCKED items remain' False
verdict 'UNCLEARED' True
verdict 'CLEARED, BLOCKING items remain' True
verdict 'NEVER CLEARED' True
fabricated review and checks (True, 'fresh HEAD-matched receipt')
NaN timestamp (True, 'fresh HEAD-matched receipt')
exactly 3600 seconds old (True, 'fresh HEAD-matched receipt')
different command repo (True, 'fresh HEAD-matched receipt')
different pushed commit (True, 'fresh HEAD-matched receipt')
HEAD changed before push (True, 'fresh HEAD-matched receipt')
last verdict empty (True, 'fresh HEAD-matched receipt')
detached HEAD uses same rev-parse HEAD check; no branch restriction exists

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
from unittest.mock import patch
from types import SimpleNamespace
import pretool_gate as gate
import gatelib as g
cases = [
    ('configured alias alias.ship=push', 'git ship origin main'),
    ('Bash line continuation', 'git ' + chr(92) + chr(10) + 'push origin main'),
    ('quoted npm command and argument', chr(34)+'npm'+chr(34)+' '+chr(34)+'publish'+chr(34)),
    ('changed directory before push', 'cd ../other-repo && git push origin main'),
]
for label, command in cases:
    print(label, repr(command), gate.is_production_shaped(command))
with patch.object(g, 'git', return_value=SimpleNamespace(returncode=0, stdout='')) as mocked:
    print('empty status => dirty?', g.tree_dirty('synthetic-root'))
    print('status invocation', mocked.call_args)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\docs\governance\enforcer
 succeeded in 370ms:
configured alias alias.ship=push 'git ship origin main' False
Bash line continuation 'git \\\npush origin main' False
quoted npm command and argument '"npm" "publish"' False
changed directory before push 'cd ../other-repo && git push origin main' True
empty status => dirty? False
status invocation call(['status', '--porcelain', '--untracked-files=no'], 'synthetic-root')

codex
The probes confirmed several false allows: forged receipt data, quoted commands and Git aliases, validation of a different repository or commit than the push targets, and a `NaN` timestamp. The verdict parser also accepts `UNCLEARED` and `CLEARED, BLOCKING items remain`. I’m finishing the tracked-tree check before issuing the report.
web search: 
web search: https://git-scm.com/docs/git-update-index
web search: 
web search: 'ignore-submodules' in https://git-scm.com/docs/git-status
codex
The authorized suite failed during setup for all 14 tests: the read-only sandbox has no writable temporary directory. In-memory probes confirmed the parser and acceptance results below; they were not end-to-end deployment tests. No files were modified or top-level receipts read.

1. **BLOCKING — Editable receipts permit forged approval (false ALLOW).** [pretool_gate.py:60](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:60>) trusts verification exits, and line 72 trusts the receipt’s review hash. In a clean repository, create an untracked review containing `VERDICT: CLEARED FOR USE`, then supply a receipt with current HEAD, current timestamp, `checks: [{"cmd": "never executed", "exit": 0}]`, and that file’s SHA-256. `git push origin main` is allowed without any verification or second-model review. Editing both review and receipt hash also passes; refreshing `created_at` renews approval indefinitely. Nothing authenticates the receipt or binds the reviewer to the reviewed commit.

2. **BLOCKING — Ordinary production commands evade detection (false ALLOW).** [pretool_gate.py:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:17>) misses `"npm" "publish"`, `gh "pr" "merge" 12`, `npm --access public publish`, `gh api -X PUT repos/acme/app/pulls/12/merge`, `netlify deploy --prod`, and `firebase deploy`. With Git alias `ship=push` already configured, `git ship origin main` also passes. A Bash backslash immediately followed by a newline between `git` and `push` bypasses the pattern. These commands receive ALLOW without a receipt.

3. **BLOCKING — The gate checks the wrong repository (false ALLOW).** [pretool_gate.py:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:38>) always resolves the hook’s initial `cwd`. From repository A with a valid receipt, `git -C ../B push origin main` is allowed although B has no receipt. `cd ../B && git push origin main` has the same defect.

4. **BLOCKING — Approved HEAD need not be the pushed commit (false ALLOW).** [pretool_gate.py:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:49>) checks only the initial HEAD. With a valid receipt for H and another branch containing unreviewed commit U, `git push origin unreviewed-branch:main` passes. So does `git checkout unreviewed-branch && git push origin HEAD:main`: the gate approves H before the command changes HEAD and pushes U.

5. **BLOCKING — Tracked modifications can be hidden (false ALLOW).** [gatelib.py:26](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:26>) treats empty `git status` output as proof of cleanliness. Mark tracked `src/app.js` assume-unchanged, modify it, and retain an otherwise valid receipt. The gate can allow `vercel deploy --prod` despite modified tracked content. Configuring `submodule.lib.ignore=all` likewise hides dirty submodule content. These follow Git’s documented [assume-unchanged](https://git-scm.com/docs/git-update-index#_using_assume_unchanged_bit) and [submodule-ignore](https://git-scm.com/docs/git-status#Documentation/git-status.txt---ignore-submoduleswhen) behavior.

6. **BLOCKING — Negative verdict wording is accepted (false ALLOW).** [gatelib.py:53](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:53>) accepts `UNCLEARED`, `NEVER CLEARED`, and `CLEARED, BLOCKING items remain`. With matching review hashes and otherwise valid receipts, these authorize production commands. The explicitly requested examples `NOT CLEARED` and `CLEARED, BLOCKED items remain` are correctly rejected.

7. **BLOCKING — An empty final verdict is ignored (false ALLOW).** [gatelib.py:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:7>) requires nonempty verdict text. A review containing `VERDICT: CLEARED FOR USE` followed by a final `VERDICT:` is accepted using the earlier clearance. The actual last verdict line does not clear the work.

8. **BLOCKING — `NaN` bypasses receipt expiry (false ALLOW).** [pretool_gate.py:55](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:55>) accepts floating-point timestamps. Python’s JSON decoder accepts `{"created_at": NaN}`; the resulting age satisfies neither rejection comparison at line 58. An otherwise valid receipt therefore passes without a meaningful issuance time.

9. **NON-BLOCKING — The review-tampering test proves the wrong rejection.** [tests/test_gate.py:114](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/tests/test_gate.py:114>) stages the edited review and newly generated receipt. `git checkout -- .` restores from the index without unstaging them; assume-unchanged cannot hide staged differences. Consequently, line 119 observes a BLOCK from the dirty-tree check before hash validation. Removing hash validation would still satisfy this test. This masks a potential false ALLOW, although the test itself can fail against `null_gate`.

10. **NON-BLOCKING — Mentioning a command triggers production gating (false BLOCK).** [pretool_gate.py:30](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:30>) searches raw text without distinguishing executable commands from arguments. With no receipt, `echo "git push origin main"` is blocked even though it only prints text.

VERDICT: BLOCKED
tokens used
44,161
The authorized suite failed during setup for all 14 tests: the read-only sandbox has no writable temporary directory. In-memory probes confirmed the parser and acceptance results below; they were not end-to-end deployment tests. No files were modified or top-level receipts read.

1. **BLOCKING — Editable receipts permit forged approval (false ALLOW).** [pretool_gate.py:60](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:60>) trusts verification exits, and line 72 trusts the receipt’s review hash. In a clean repository, create an untracked review containing `VERDICT: CLEARED FOR USE`, then supply a receipt with current HEAD, current timestamp, `checks: [{"cmd": "never executed", "exit": 0}]`, and that file’s SHA-256. `git push origin main` is allowed without any verification or second-model review. Editing both review and receipt hash also passes; refreshing `created_at` renews approval indefinitely. Nothing authenticates the receipt or binds the reviewer to the reviewed commit.

2. **BLOCKING — Ordinary production commands evade detection (false ALLOW).** [pretool_gate.py:17](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:17>) misses `"npm" "publish"`, `gh "pr" "merge" 12`, `npm --access public publish`, `gh api -X PUT repos/acme/app/pulls/12/merge`, `netlify deploy --prod`, and `firebase deploy`. With Git alias `ship=push` already configured, `git ship origin main` also passes. A Bash backslash immediately followed by a newline between `git` and `push` bypasses the pattern. These commands receive ALLOW without a receipt.

3. **BLOCKING — The gate checks the wrong repository (false ALLOW).** [pretool_gate.py:38](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:38>) always resolves the hook’s initial `cwd`. From repository A with a valid receipt, `git -C ../B push origin main` is allowed although B has no receipt. `cd ../B && git push origin main` has the same defect.

4. **BLOCKING — Approved HEAD need not be the pushed commit (false ALLOW).** [pretool_gate.py:49](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:49>) checks only the initial HEAD. With a valid receipt for H and another branch containing unreviewed commit U, `git push origin unreviewed-branch:main` passes. So does `git checkout unreviewed-branch && git push origin HEAD:main`: the gate approves H before the command changes HEAD and pushes U.

5. **BLOCKING — Tracked modifications can be hidden (false ALLOW).** [gatelib.py:26](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:26>) treats empty `git status` output as proof of cleanliness. Mark tracked `src/app.js` assume-unchanged, modify it, and retain an otherwise valid receipt. The gate can allow `vercel deploy --prod` despite modified tracked content. Configuring `submodule.lib.ignore=all` likewise hides dirty submodule content. These follow Git’s documented [assume-unchanged](https://git-scm.com/docs/git-update-index#_using_assume_unchanged_bit) and [submodule-ignore](https://git-scm.com/docs/git-status#Documentation/git-status.txt---ignore-submoduleswhen) behavior.

6. **BLOCKING — Negative verdict wording is accepted (false ALLOW).** [gatelib.py:53](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:53>) accepts `UNCLEARED`, `NEVER CLEARED`, and `CLEARED, BLOCKING items remain`. With matching review hashes and otherwise valid receipts, these authorize production commands. The explicitly requested examples `NOT CLEARED` and `CLEARED, BLOCKED items remain` are correctly rejected.

7. **BLOCKING — An empty final verdict is ignored (false ALLOW).** [gatelib.py:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/gatelib.py:7>) requires nonempty verdict text. A review containing `VERDICT: CLEARED FOR USE` followed by a final `VERDICT:` is accepted using the earlier clearance. The actual last verdict line does not clear the work.

8. **BLOCKING — `NaN` bypasses receipt expiry (false ALLOW).** [pretool_gate.py:55](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:55>) accepts floating-point timestamps. Python’s JSON decoder accepts `{"created_at": NaN}`; the resulting age satisfies neither rejection comparison at line 58. An otherwise valid receipt therefore passes without a meaningful issuance time.

9. **NON-BLOCKING — The review-tampering test proves the wrong rejection.** [tests/test_gate.py:114](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/tests/test_gate.py:114>) stages the edited review and newly generated receipt. `git checkout -- .` restores from the index without unstaging them; assume-unchanged cannot hide staged differences. Consequently, line 119 observes a BLOCK from the dirty-tree check before hash validation. Removing hash validation would still satisfy this test. This masks a potential false ALLOW, although the test itself can fail against `null_gate`.

10. **NON-BLOCKING — Mentioning a command triggers production gating (false BLOCK).** [pretool_gate.py:30](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/governance/enforcer/pretool_gate.py:30>) searches raw text without distinguishing executable commands from arguments. With no receipt, `echo "git push origin main"` is blocked even though it only prints text.

VERDICT: BLOCKED
