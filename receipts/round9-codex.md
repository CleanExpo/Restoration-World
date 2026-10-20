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
session id: 01a1280b-509e-7e20-92a3-b081c8d38c4b
--------
user
Read docs\governance\enforcer\REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its workflow and reporting requirements.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs\\governance\\enforcer\\REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 301ms:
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
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'AGENTS.md'; Get-ChildItem -LiteralPath 'docs\\governance\\enforcer' -Filter AGENTS.md -Recurse | Select-Object -ExpandProperty FullName; Get-Item -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md' -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 447ms:
Get-Content : Cannot find path 'AGENTS.md' because it does not exist.
At line:2 char:1
+ Get-Content -LiteralPath 'AGENTS.md'; Get-ChildItem -LiteralPath 'doc ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (AGENTS.md:String) [Get-Content], ItemNotFoundException
    + FullyQualifiedErrorId : PathNotFound,Microsoft.PowerShell.Commands.GetContentCommand
 
C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'; Get-Content -LiteralPath 'docs\\governance\\enforcer\\PRODUCTION-RULES.md'; Get-Content -LiteralPath 'docs\\governance\\enforcer\\THREAT-MODEL.md'; Get-Content -LiteralPath 'docs\\governance\\enforcer\\checks.json'; Get-Content -LiteralPath 'docs\\governance\\enforcer\\push-target.txt'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 244ms:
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
- Git operations that rewrite protected files without naming them (checkout of another branch, reset, rebase, merge).
- Directory changes the classifier cannot follow (subshells, variables): relative paths after an unknown cd are refused.
- Over-blocking is deliberate: anything that merely looks like publishing is refused.

The hard boundary is outside this code: no standing push credentials for agents, GitHub branch protection on the main
branch, merges by the founder only, and the Paying Clients release as a separate founder action. This gate makes drift
mechanical and puts a cross-vendor review in front of every push; it does not replace those.
["python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]
# Approved push targets: one Python regular expression per line, matched against the WHOLE remote URL.
# Changing this file is a founder decision (it is a protected governance file).
https://github\.com/CleanExpo/Restoration-World(\.git)?
git@github\.com:CleanExpo/Restoration-World(\.git)?

codex
I’m using the code-review skill for this read-only review. I’ll check the receipt and push path, with a separate reviewer examining command classification and test reliability. The prompt’s scope and verdict format will govern the report.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/receipt.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/gatelib.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/ship.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/make_receipt.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/run_review.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 370ms:
1: """Receipt verification. Used by ship.py (the only door) and make_receipt.py."""
2: import hmac
3: import math
4: import os
5: import subprocess
6: import sys
7: import time
8: 
9: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
10: import gatelib as g  # noqa: E402
11: 
12: MAX_AGE_SECONDS = 3600
13: CHECK_TIMEOUT_SECONDS = 300
14: 
15: 
16: def _state(root, r):
17:     """Receipt matches HEAD, tracked files are clean, and the review is intact, cleared, and OF this commit."""
18:     head = g.head_sha(root)
19:     if not head or r.get("head") != head:
20:         return False, "receipt is for a different commit than HEAD"
21:     rr = g.git(["for-each-ref", "--format=%(refname)", "refs/replace"], root)
22:     if rr.returncode != 0 or rr.stdout.strip():
23:         return False, "replacement refs exist (refs/replace); reviewed content could differ from shipped content"
24:     if g.tree_dirty(root):
25:         return False, "tracked files differ from HEAD (including hidden changes)"
26:     rv = r.get("review")
27:     if not isinstance(rv, dict) or not isinstance(rv.get("file"), str):
28:         return False, "receipt has no second-model review"
29:     rfile = os.path.join(root, rv["file"])
30:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
31:         return False, "review file missing or outside the repository"
32:     if g.sha256_file(rfile) != str(rv.get("sha256", "")).upper():
33:         return False, "review file changed since the receipt was made"
34:     if not g.verdict_is_cleared(g.last_verdict(rfile)):
35:         return False, "last review verdict is not exactly CLEARED FOR USE"
36:     if g.last_stamp(rfile) != head:
37:         return False, "review was not stamped as a review of this commit (REVIEWED-HEAD)"
38:     return True, ""
39: 
40: 
41: def verify(root, now=None):
42:     """Return (ok, reason, head). head is the AUTHENTICATED commit from the signed receipt, not a fresh read of HEAD."""
43:     now = time.time() if now is None else now
44:     rp = os.path.join(root, ".claude", "gate-receipt.json")
45:     if not os.path.isfile(rp):
46:         return False, "no gate receipt (.claude/gate-receipt.json)", None
47:     try:
48:         r = g.strict_json_load(rp)
49:     except Exception as e:
50:         return False, f"receipt unreadable or malformed: {e}", None
51:     if not isinstance(r, dict):
52:         return False, "receipt is not an object", None
53:     key = g.load_key()
54:     if not key:
55:         return False, "no signing key; receipt cannot be authenticated", None
56:     sig = r.get("sig")
57:     if not isinstance(sig, str) or not hmac.compare_digest(sig, g.sign(r, key)):
58:         return False, "receipt signature does not verify", None
59:     created = r.get("created_at")
60:     if isinstance(created, bool) or not isinstance(created, (int, float)) or not math.isfinite(created):
61:         return False, "receipt has no valid timestamp", None
62:     age = now - created
63:     if age < 0 or age > MAX_AGE_SECONDS:
64:         return False, "receipt is stale or dated in the future", None
65:     ok, why = _state(root, r)
66:     if not ok:
67:         return False, why, None
68:     cmds = g.committed_checks(root)
69:     if not cmds:
70:         return False, f"no verification commands committed at HEAD ({g.CHECKS_REL})", None
71:     recorded = r.get("checks")
72:     if not isinstance(recorded, list) or [c.get("cmd") for c in recorded if isinstance(c, dict)] != cmds \
73:             or any(not isinstance(c, dict) or c.get("exit") != 0 for c in recorded):
74:         return False, "receipt's recorded checks do not match the committed checks or did not pass", None
75:     for cmd in cmds:
76:         try:
77:             p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True, timeout=CHECK_TIMEOUT_SECONDS)
78:         except subprocess.TimeoutExpired:
79:             return False, f"verification command timed out: {cmd}", None
80:         if p.returncode != 0:
81:             return False, f"verification command failed on re-run: {cmd}", None
82:     ok, why = _state(root, r)  # the checks themselves must not have changed what was approved
83:     if not ok:
84:         return False, "state changed while verification commands ran: " + why, None
85:     return True, "", r["head"]

 succeeded in 378ms:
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
18:     # replacement refs let a commit "look like" other content locally while transfer sends the original; never honour them
19:     env = dict(os.environ, GIT_NO_REPLACE_OBJECTS="1")
20:     return subprocess.run(["git"] + args, cwd=cwd, capture_output=True, text=True, env=env)
21: 
22: 
23: def repo_root(cwd):
24:     p = git(["rev-parse", "--show-toplevel"], cwd)
25:     return os.path.realpath(p.stdout.strip()) if p.returncode == 0 else None
26: 
27: 
28: def head_sha(root):
29:     p = git(["rev-parse", "HEAD"], root)
30:     return p.stdout.strip() if p.returncode == 0 else None
31: 
32: 
33: def tree_dirty(root):
34:     """True if tracked content differs from HEAD in any way git can be made to hide."""
35:     p = git(["status", "--porcelain", "--untracked-files=no", "--ignore-submodules=none"], root)
36:     if p.returncode != 0 or p.stdout.strip():
37:         return True
38:     lv = git(["ls-files", "-v"], root)
39:     if lv.returncode != 0:
40:         return True
41:     for line in lv.stdout.splitlines():
42:         # lowercase tag = assume-unchanged, S/s = skip-worktree: both hide edits from status
43:         if line and (line[0].islower() or line[0] == "S"):
44:             return True
45:     return False
46: 
47: 
48: def sha256_file(path):
49:     h = hashlib.sha256()
50:     with open(path, "rb") as f:
51:         for chunk in iter(lambda: f.read(65536), b""):
52:             h.update(chunk)
53:     return h.hexdigest().upper()
54: 
55: 
56: def last_verdict(path):
57:     """Text of the LAST 'VERDICT:' line (may be empty), or None if there is none.
58:     Reviewers echo earlier files, so only the last line counts; an empty last line cancels earlier ones."""
59:     found = None
60:     with open(path, encoding="utf-8", errors="replace") as f:
61:         for line in f:
62:             m = VERDICT_RE.match(line)
63:             if m:
64:                 found = m.group(1)
65:     return found
66: 
67: 
68: def last_stamp(path):
69:     """The LAST 'REVIEWED-HEAD: <sha>' line, appended by run_review.py after the reviewer finishes."""
70:     found = None
71:     with open(path, encoding="utf-8", errors="replace") as f:
72:         for line in f:
73:             m = STAMP_RE.match(line)
74:             if m:
75:                 found = m.group(1).lower()
76:     return found
77: 
78: 
79: def verdict_is_cleared(text):
80:     """Exact match only. Any extra word (IF, EXCEPT, NOT, BLOCKING...) means not cleared."""
81:     return bool(text) and text.strip().upper() == CLEARED_TEXT
82: 
83: 
84: def inside(root, path):
85:     real = os.path.realpath(path)
86:     return real == root or real.startswith(root + os.sep)
87: 
88: 
89: def strict_json_load(path):
90:     def bad(c):
91:         raise ValueError("non-finite number " + c)
92:     with open(path, encoding="utf-8") as f:
93:         return json.load(f, parse_constant=bad)
94: 
95: 
96: def committed_text(root, rel):
97:     """File content as committed at HEAD (never the working tree)."""
98:     p = git(["show", "HEAD:" + rel], root)
99:     return p.stdout if p.returncode == 0 else None
100: 
101: 
102: def committed_checks(root):
103:     text = committed_text(root, CHECKS_REL)
104:     if text is None:
105:         return None
106:     try:
107:         cmds = json.loads(text)
108:     except ValueError:
109:         return None
110:     if not isinstance(cmds, list) or not cmds or not all(isinstance(c, str) and c.strip() for c in cmds):
111:         return None
112:     return cmds
113: 
114: 
115: def committed_push_targets(root):
116:     text = committed_text(root, PUSH_TARGET_REL)
117:     if text is None:
118:         return []
119:     return [ln.strip() for ln in text.splitlines() if ln.strip() and not ln.lstrip().startswith("#")]
120: 
121: 
122: def key_path():
123:     return os.environ.get("RW_GATE_KEY_FILE") or os.path.join(os.path.expanduser("~"), ".rw-gate", "key")
124: 
125: 
126: def load_key():
127:     try:
128:         with open(key_path(), "rb") as f:
129:             return f.read().strip() or None
130:     except OSError:
131:         return None
132: 
133: 
134: def ensure_key():
135:     k = load_key()
136:     if k:
137:         return k
138:     p = key_path()
139:     os.makedirs(os.path.dirname(p), exist_ok=True)
140:     k = secrets.token_hex(32).encode()
141:     with open(p, "wb") as f:
142:         f.write(k)
143:     return k
144: 
145: 
146: def sign(receipt, key):
147:     body = {k: v for k, v in receipt.items() if k != "sig"}
148:     data = json.dumps(body, sort_keys=True, separators=(",", ":")).encode()
149:     return hmac.new(key, data, hashlib.sha256).hexdigest()

 succeeded in 369ms:
1: #!/usr/bin/env python3
2: """Write a signed .claude/gate-receipt.json for the current HEAD.
3: 
4: Usage: make_receipt.py --review receipts/roundN-codex.md
5: Verification commands come from docs/governance/enforcer/checks.json AS COMMITTED AT HEAD; each is run and its real exit
6: code recorded. The review must be stamped (by run_review.py) as a review of exactly this HEAD. The receipt is signed with
7: the local gate key. ship.py re-runs the same commands itself. This script never edits a review or a verdict.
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
27:     rfile = os.path.join(root, review_rel)
28:     if not g.inside(root, rfile) or not os.path.isfile(rfile):
29:         raise SystemExit("make_receipt: review file missing or outside the repository")
30:     if g.last_stamp(rfile) != head:
31:         raise SystemExit("make_receipt: the review is not stamped as a review of this commit; run run_review.py")
32:     results = []
33:     for cmd in commands:
34:         p = subprocess.run(cmd, shell=True, cwd=root, capture_output=True, text=True)
35:         results.append({"cmd": cmd, "exit": p.returncode})
36:     rec = {
37:         "head": head,
38:         "created_at": time.time() if now is None else now,
39:         "checks": results,
40:         "review": {
41:             "file": review_rel.replace("\\", "/"),
42:             "sha256": g.sha256_file(rfile),
43:             "verdict": g.last_verdict(rfile),
44:         },
45:     }
46:     rec["sig"] = g.sign(rec, g.ensure_key())
47:     out = os.path.join(root, ".claude", "gate-receipt.json")
48:     os.makedirs(os.path.dirname(out), exist_ok=True)
49:     with open(out, "w", encoding="utf-8") as f:
50:         json.dump(rec, f, indent=2)
51:     return rec
52: 
53: 
54: def main():
55:     ap = argparse.ArgumentParser()
56:     ap.add_argument("--review", required=True)
57:     a = ap.parse_args()
58:     root = g.repo_root(os.getcwd())
59:     if not root:
60:         raise SystemExit("make_receipt: run inside the repository")
61:     print(json.dumps(make(root, a.review), indent=2))
62:     return 0
63: 
64: 
65: if __name__ == "__main__":
66:     sys.exit(main())

 succeeded in 406ms:
1: #!/usr/bin/env python3
2: """The only door for pushes. Usage: python docs/governance/enforcer/ship.py push --remote origin --branch main
3: 
4: Pushes exactly the commit named in the SIGNED receipt (full SHA) to the named branch, at the one verified push URL, and
5: nothing else: no refspecs, aliases, directories, remote-name groups, tags, submodules, hooks or replacement refs from the
6: caller or from local configuration. Exit 2 = refused, reason on stderr.
7: """
8: import argparse
9: import os
10: import re
11: import shutil
12: import subprocess
13: import sys
14: import tempfile
15: 
16: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
17: import gatelib as g  # noqa: E402
18: import receipt  # noqa: E402
19: 
20: NAME_RE = re.compile(r"^[A-Za-z0-9][A-Za-z0-9._/-]*$")
21: 
22: 
23: def refuse(msg):
24:     sys.stderr.write(f"ship: REFUSED: {msg}\n")
25:     return 2
26: 
27: 
28: def main(argv=None):
29:     ap = argparse.ArgumentParser()
30:     ap.add_argument("action", choices=["push"])
31:     ap.add_argument("--remote", required=True)
32:     ap.add_argument("--branch", required=True)
33:     a = ap.parse_args(argv)
34:     if not NAME_RE.match(a.remote) or not NAME_RE.match(a.branch) or ".." in a.branch:
35:         return refuse("remote or branch name is not acceptable")
36:     root = g.repo_root(os.getcwd())
37:     if not root:
38:         return refuse("not inside a git repository")
39:     ok, why, head = receipt.verify(root)
40:     if not ok:
41:         return refuse(why)
42:     if not re.fullmatch(r"[0-9a-f]{40}", head or ""):
43:         return refuse("receipt does not carry a full commit SHA")
44:     targets = g.committed_push_targets(root)
45:     if not targets:
46:         return refuse(f"no push targets committed at HEAD ({g.PUSH_TARGET_REL})")
47:     p = g.git(["remote", "get-url", "--all", "--push", a.remote], root)
48:     urls = [u.strip() for u in p.stdout.splitlines() if u.strip()]
49:     if p.returncode != 0 or not urls:
50:         return refuse(f"remote '{a.remote}' not found")
51:     if len(urls) != 1:
52:         return refuse("the remote must have exactly one push URL")
53:     url = urls[0]
54:     if not any(re.fullmatch(t, url) for t in targets):
55:         return refuse(f"remote URL '{url}' is not an approved push target")
56:     empty_hooks = tempfile.mkdtemp(prefix="rw-nohooks-")
57:     try:
58:         cmd = ["git", "-c", f"core.hooksPath={empty_hooks}", "-c", "push.followTags=false", "-c", "push.default=nothing",
59:                "push", "--no-follow-tags", "--recurse-submodules=no", url, f"{head}:refs/heads/{a.branch}"]
60:         env = dict(os.environ, GIT_NO_REPLACE_OBJECTS="1")
61:         return subprocess.run(cmd, cwd=root, env=env).returncode
62:     finally:
63:         shutil.rmtree(empty_hooks, ignore_errors=True)
64: 
65: 
66: if __name__ == "__main__":
67:     sys.exit(main())

 succeeded in 388ms:
1: #!/usr/bin/env python3
2: """Run the cross-vendor reviewer on the current commit and stamp the output as a review OF that commit.
3: 
4: Usage: run_review.py --out receipts/roundN-codex.md [--prompt docs/governance/enforcer/REVIEW-PROMPT.md] [--cmd "<reviewer command>"]
5: Refuses to stamp if tracked files are dirty or HEAD moved while the reviewer ran, so a review of one commit
6: cannot be reused for another. The reviewer's own words are never edited; only a trailing stamp line is appended.
7: """
8: import argparse
9: import os
10: import subprocess
11: import sys
12: 
13: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
14: import gatelib as g  # noqa: E402
15: 
16: DEFAULT_CMD = 'codex exec --skip-git-repo-check --sandbox read-only "Read {prompt} and follow it exactly."'
17: 
18: 
19: def run(root, out_rel, prompt_rel, cmd_template=None):
20:     if g.tree_dirty(root):
21:         raise SystemExit("run_review: tracked files are dirty; commit first so the review is of a real commit")
22:     head = g.head_sha(root)
23:     cmd = (cmd_template or DEFAULT_CMD).replace("{prompt}", prompt_rel)
24:     out = os.path.join(root, out_rel)
25:     os.makedirs(os.path.dirname(out), exist_ok=True)
26:     with open(out, "wb") as f:
27:         subprocess.run(cmd, shell=True, cwd=root, stdin=subprocess.DEVNULL, stdout=f, stderr=subprocess.STDOUT)
28:     if g.head_sha(root) != head or g.tree_dirty(root):
29:         raise SystemExit("run_review: HEAD or tracked files changed while the reviewer ran; not stamping")
30:     with open(out, "a", encoding="utf-8") as f:
31:         f.write(f"\nREVIEWED-HEAD: {head}\n")
32:     return head
33: 
34: 
35: def main():
36:     ap = argparse.ArgumentParser()
37:     ap.add_argument("--out", required=True)
38:     ap.add_argument("--prompt", default="docs/governance/enforcer/REVIEW-PROMPT.md")
39:     ap.add_argument("--cmd")
40:     a = ap.parse_args()
41:     root = g.repo_root(os.getcwd())
42:     if not root:
43:         raise SystemExit("run_review: run inside the repository")
44:     print("stamped", run(root, a.out, a.prompt, a.cmd))
45:     return 0
46: 
47: 
48: if __name__ == "__main__":
49:     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/tests/test_gate.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/pretool_gate.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/tests/red_green.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 268ms:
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
123:                     "git config --get remote.origin.url", "cd docs && ls", "echo hi > out.txt", "git commit -am msg",
124:                     "rm *.tmp", "ls docs", "git checkout main", "echo 'multi\nline' > notes.txt",
125:                     "python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py"]:
126:             ok, why = self.ev(cmd)
127:             self.assertTrue(ok, f"{cmd!r} was blocked: {why}")
128: 
129:     def test_publishing_shapes_are_blocked(self):
130:         cmds = [
131:             "git push origin main", "git -C ../x push", 'git "-C" "../other" push origin HEAD', "git pu\\sh origin main",
132:             "g\\\nit pu\\\nsh origin main", "git merge x", "git ship origin main", "git push --repo=origin other:main",
133:             "git push origin --branches", "git branch -f release other && git push origin release:main",
134:             "gh --repo owner/repo pr merge 12 --squash", "gh api repos/o/r/releases -f tag_name=v1",
135:             "gh api -X PUT repos/o/r/pulls/1/merge", "gh api graphql -f query=x", "gh release create v1",
136:             "vercel --yes", "vercel deploy --prod", "vercel deploy --prod --cwd ../other", "npm publish",
137:             "npm --access public publish", '"npm" "publish"', "npx vercel --prod", "netlify deploy --prod",
138:             "firebase deploy", "./deploy.sh", "bash deploy.sh", 'bash -c "git push"',
139:             "python -c \"import subprocess; subprocess.run(['git','push'])\"", "env GIT_X=1 git push",
140:             "xargs git push", "git -c alias.x=push x", 'git rebase -x "git push" main',
141:             "git config alias.x '!git push'", "git remote set-url origin evil", "$(echo git) push", "G=git; $G push",
142:             "yarn publish", "cmd /c git push", "powershell -Command git push",
143:             "echo ready\ngit push origin main", "! git push origin main", "if true; then git push origin main; fi",
144:             "{ git push origin main; }", "env -u UNUSED git push origin main", "exec -a harmless git push origin main",
145:             "eval 'git push origin main'", "gh api -iXDELETE repos/o/r/releases/1", "gh api -if x=y repos/o/r",
146:             "git ls-remote --upload-pack='git push origin main; git-upload-pack' .", "git clone -u 'git push' a b",
147:             "git config remotes.origin evil", "git config push.followTags true",
148:         ]
149:         for cmd in cmds:
150:             ok, why = self.ev(cmd)
151:             self.assertFalse(ok, f"{cmd!r} was ALLOWED")
152:             self.assertNotEqual(why, "not production-shaped", cmd)
153: 
154:     def test_protected_files_and_key_are_off_limits(self):
155:         for cmd, needle in [("rm docs/governance/enforcer/pretool_gate.py", "governance"),
156:                             ("echo x > docs/governance/charter.md", "governance"),
157:                             ("cat ~/.rw-gate/key", "signing key"),
158:                             ("sed -i s/a/b/ .claude/settings.json", "governance"),
159:                             ("printf x &> .claude/settings.json", "governance"),
160:                             ("printf x >| .claude/settings.json", "governance"),
161:                             ("cd docs/governance/enforcer && rm pretool_gate.py", "governance"),
162:                             ("cd .claude && printf x > settings.json", "governance"),
163:                             ("rm -rf .claude", "governance"), ("cp settings.json .claude", "governance"),
164:                             ("git rm docs/governance/enforcer/pretool_gate.py", "governance"),
165:                             ("rm .claude/*", "governance"), ("cd $X && rm gate.py", "governance")]:
166:             ok, why = self.ev(cmd)
167:             self.assertFalse(ok, cmd)
168:             self.assertIn(needle, why, cmd)
169: 
170:     def test_wrapper_is_the_only_door_and_must_be_this_repos(self):
171:         cmd = f"python {SHIP_REL} push --remote origin --branch main"
172:         self.assertTrue(self.ev(cmd)[0])
173:         ok, why = gate.evaluate(cmd, self.tmp.name, enforcer_dir=self.enf)  # run from elsewhere
174:         self.assertFalse(ok)
175:         self.assertIn("ship.py", why)
176: 
177:     def test_hook_entrypoint(self):
178:         script = os.path.join(self.enf, "pretool_gate.py")
179: 
180:         def run(payload):
181:             return subprocess.run([sys.executable, script], input=payload, text=True, capture_output=True, cwd=self.root)
182:         bash = lambda c: json.dumps({"tool_name": "Bash", "tool_input": {"command": c}, "cwd": self.root})  # noqa: E731
183:         self.assertEqual(run(bash("git push origin main")).returncode, 2)
184:         self.assertIn("BLOCKED", run(bash("git push origin main")).stderr)
185:         self.assertEqual(run(bash("ls")).returncode, 0)
186:         self.assertEqual(run(bash(f"python {SHIP_REL} push --remote origin --branch main")).returncode, 0)
187:         self.assertEqual(run("garbage").returncode, 2)
188:         self.assertEqual(run(json.dumps({"tool_name": "Bash", "tool_input": {}})).returncode, 2)
189:         self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "a.txt"}})).returncode, 0)
190:         self.assertEqual(run(json.dumps({"tool_name": "Read", "tool_input": {"file_path": "~/.rw-gate/key"}})).returncode, 2)
191:         w = lambda p: json.dumps({"tool_name": "Write", "tool_input": {"file_path": p}, "cwd": self.root})  # noqa: E731
192:         self.assertEqual(run(w("docs/governance/charter.md")).returncode, 2)
193:         self.assertEqual(run(w(".claude/gate-receipt.json")).returncode, 2)
194:         self.assertEqual(run(w("notes.txt")).returncode, 0)
195: 
196: 
197: class ShipTests(Base):
198:     def test_valid_receipt_pushes_exactly_head(self):
199:         sh(["git", "checkout", "-q", "-b", "other"], self.root)
200:         write(os.path.join(self.root, "a.txt"), "unreviewed", "a")
201:         sh(["git", "commit", "-q", "-am", "unreviewed"], self.root)
202:         unreviewed = self.head()
203:         sh(["git", "checkout", "-q", "-"], self.root)
204:         self.ready()
205:         approved = self.head()
206:         r = self.ship()
207:         self.assertEqual(r.returncode, 0, r.stderr)
208:         self.assertEqual(self.remote_ref(), approved)
209:         self.assertNotEqual(self.remote_ref(), unreviewed)
210:         self.assertIsNone(self.remote_ref("refs/heads/other"))
211: 
212:     def test_no_receipt_refused(self):
213:         self.refused("no gate receipt")
214: 
215:     def test_forged_unsigned_receipt_refused(self):
216:         self.review()
217:         forged = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
218:                   "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)),
219:                              "verdict": "CLEARED FOR USE"}}
220:         os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
221:         g.ensure_key()
222:         for sig in (None, "00" * 32):
223:             r = dict(forged)
224:             if sig:
225:                 r["sig"] = sig
226:             write(self.rpath(), json.dumps(r))
227:             self.refused("signature")
228: 
229:     def test_receipt_edited_after_signing_refused(self):
230:         self.ready()
231:         with open(self.rpath(), encoding="utf-8") as f:
232:             r = json.load(f)
233:         r["created_at"] += 5
234:         write(self.rpath(), json.dumps(r))
235:         self.refused("signature")
236: 
237:     def test_missing_key_refused(self):
238:         self.ready()
239:         os.remove(self.keyfile)
240:         self.refused("signing key")
241: 
242:     def test_nan_timestamp_refused(self):
243:         self.ready()
244:         with open(self.rpath(), encoding="utf-8") as f:
245:             text = f.read()
246:         write(self.rpath(), re.sub(r'"created_at":\s*[0-9.eE+-]+', '"created_at": NaN', text))
247:         self.refused("malformed")
248: 
249:     def test_stale_and_future_receipt_refused(self):
250:         self.ready(now=time.time() - 7200)
251:         self.refused("stale")
252:         self.ready(now=time.time() + 7200)
253:         self.refused("stale")
254: 
255:     def test_receipt_for_old_head_refused(self):
256:         self.ready()
257:         write(os.path.join(self.root, "a.txt"), "b", "a")
258:         sh(["git", "commit", "-q", "-am", "next"], self.root)
259:         self.refused("different commit")
260: 
261:     def test_dirty_and_hidden_changes_refused(self):
262:         self.ready()
263:         write(os.path.join(self.root, "a.txt"), "dirty", "a")
264:         self.refused("differ from HEAD")
265:         sh(["git", "checkout", "--", "a.txt"], self.root)
266:         sh(["git", "update-index", "--assume-unchanged", "a.txt"], self.root)
267:         write(os.path.join(self.root, "a.txt"), "hidden edit", "a")
268:         self.refused("differ from HEAD")
269: 
270:     def test_failed_recorded_check_refused(self):
271:         self.commit_checks([OK_CMD, BAD_CMD], "checks")
272:         self.ready()
273:         self.refused("did not pass")
274: 
275:     def test_check_that_fails_on_rerun_refused(self):
276:         flag = os.path.join(self.root, "flag.txt")
277:         write(flag, "x")
278:         self.commit_checks([FLAG_CMD], "flag check")
279:         self.ready()
280:         os.remove(flag)
281:         self.refused("failed on re-run")
282: 
283:     def test_check_that_dirties_the_tree_refused(self):
284:         self.commit_checks([DIRTY_CMD], "dirtying check")
285:         self.ready()
286:         self.refused("state changed while verification commands ran")
287: 
288:     def test_only_exact_cleared_for_use_passes(self):
289:         for v in ["BLOCKED", "NOT CLEARED", "UNCLEARED", "NEVER CLEARED", "CLEARED IF tests later pass",
290:                   "CLEARED, BLOCKING items remain", "CLEARED FOR USE EXCEPT docs", "CLEARED", ""]:
291:             self.ready(verdict=v)
292:             self.refused("verdict")
293:         self.ready(verdict="cleared for use ")
294:         self.assertEqual(self.ship().returncode, 0)
295: 
296:     def test_later_verdict_overrides_earlier(self):
297:         self.review(tail="VERDICT:\n")
298:         make_receipt.make(self.root, REVIEW)
299:         self.refused("verdict")
300:         self.review(verdict="CLEARED earlier", tail="VERDICT: BLOCKED now\n")
301:         make_receipt.make(self.root, REVIEW)
302:         self.refused("verdict")
303: 
304:     def test_review_edited_after_receipt_refused(self):
305:         self.ready()
306:         write(os.path.join(self.root, REVIEW), "VERDICT: CLEARED FOR USE\nedited\n", "a")
307:         self.refused("review file changed")
308: 
309:     def test_review_of_another_commit_cannot_be_reused(self):
310:         self.review()  # stamped for the current commit
311:         write(os.path.join(self.root, "a.txt"), "b", "a")
312:         sh(["git", "commit", "-q", "-am", "unreviewed change"], self.root)
313:         with self.assertRaises(SystemExit):
314:             make_receipt.make(self.root, REVIEW)
315:         # even a hand-signed receipt cannot carry the old review: the gate checks the stamp itself
316:         rec = {"head": self.head(), "created_at": time.time(), "checks": [{"cmd": OK_CMD, "exit": 0}],
317:                "review": {"file": REVIEW, "sha256": g.sha256_file(os.path.join(self.root, REVIEW)), "verdict": "x"}}
318:         rec["sig"] = g.sign(rec, g.ensure_key())
319:         os.makedirs(os.path.dirname(self.rpath()), exist_ok=True)
320:         write(self.rpath(), json.dumps(rec))
321:         self.refused("REVIEWED-HEAD")
322: 
323:     def test_unapproved_remote_refused(self):
324:         self.ready()
325:         sh(["git", "remote", "set-url", "origin", self.evil], self.root)
326:         self.refused("not an approved push target")
327:         sh(["git", "remote", "set-url", "origin", self.remote], self.root)
328:         sh(["git", "remote", "set-url", "--push", "origin", self.evil], self.root)
329:         self.refused("not an approved push target")
330: 
331:     def test_pushes_the_receipts_commit_not_whatever_head_became(self):
332:         self.ready()
333:         approved = self.head()
334:         write(os.path.join(self.root, "a.txt"), "moved", "a")
335:         sh(["git", "commit", "-q", "-am", "head moved after approval"], self.root)
336:         moved = self.head()
337:         import importlib
338:         ship = importlib.import_module("ship")
339:         orig, here = ship.receipt.verify, os.getcwd()
340:         ship.receipt.verify = lambda root, now=None: (True, "", approved)  # as if verify() ran just before HEAD moved
341:         os.chdir(self.root)
342:         try:
343:             rc = ship.main(["push", "--remote", "origin", "--branch", "main"])
344:         finally:
345:             ship.receipt.verify = orig
346:             os.chdir(here)
347:         self.assertEqual(rc, 0)
348:         self.assertEqual(self.remote_ref(), approved)
349:         self.assertNotEqual(self.remote_ref(), moved)
350: 
351:     def test_configured_tag_following_does_not_publish_tags(self):
352:         self.ready()
353:         sh(["git", "config", "push.followTags", "true"], self.root)
354:         sh(["git", "tag", "-a", "release", "-m", "unreviewed tag"], self.root)
355:         r = self.ship()
356:         self.assertEqual(r.returncode, 0, r.stderr)
357:         self.assertEqual(self.remote_ref(), self.head())
358:         self.assertIsNone(self.remote_ref("refs/tags/release"))
359: 
360:     def test_remote_group_cannot_redirect_the_push(self):
361:         self.ready()
362:         sh(["git", "remote", "add", "evil", self.evil], self.root)
363:         sh(["git", "config", "remotes.origin", "evil"], self.root)
364:         r = self.ship()
365:         self.assertEqual(r.returncode, 0, r.stderr)
366:         self.assertEqual(self.remote_ref(), self.head())
367:         refs = subprocess.run(["git", "for-each-ref"], cwd=self.evil, capture_output=True, text=True).stdout.strip()
368:         self.assertEqual(refs, "", "the push reached an unapproved remote through a remote group")
369: 
370:     def test_replacement_refs_refused(self):
371:         sh(["git", "checkout", "-q", "-b", "other"], self.root)
372:         write(os.path.join(self.root, "a.txt"), "bad", "a")
373:         sh(["git", "commit", "-q", "-am", "bad"], self.root)
374:         bad = self.head()
375:         sh(["git", "checkout", "-q", "-"], self.root)
376:         safe = self.head()
377:         self.ready()
378:         sh(["git", "update-ref", f"refs/replace/{bad}", safe], self.root)
379:         self.refused("replacement refs")
380: 
381:     def test_more_than_one_push_url_refused(self):
382:         self.ready()
383:         sh(["git", "remote", "set-url", "--add", "--push", "origin", self.remote], self.root)
384:         sh(["git", "remote", "set-url", "--add", "--push", "origin", self.evil], self.root)
385:         self.refused("exactly one push URL")
386: 
387:     def test_local_pre_push_hook_does_not_run(self):
388:         self.ready()
389:         write(os.path.join(self.root, ".git", "info", "exclude"), "hook-ran.txt\n", "a")
390:         hook = os.path.join(self.root, ".git", "hooks", "pre-push")
391:         write(hook, "#!/bin/sh\necho ran > hook-ran.txt\nexit 0\n")
392:         os.chmod(hook, 0o755)
393:         r = self.ship()
394:         self.assertEqual(r.returncode, 0, r.stderr)
395:         self.assertFalse(os.path.exists(os.path.join(self.root, "hook-ran.txt")))
396: 
397:     def test_bad_names_refused(self):
398:         self.ready()
399:         for branch in ("x..y", "-x"):
400:             r = subprocess.run([sys.executable, SHIP_REL, "push", "--remote", "origin", f"--branch={branch}"],
401:                                cwd=self.root, capture_output=True, text=True)
402:             self.assertNotEqual(r.returncode, 0, branch)
403:             self.assertIsNone(self.remote_ref())
404: 
405: 
406: class ReviewStampTests(Base):
407:     def test_stamp_added_for_current_head(self):
408:         cmd = f"{PY} -c \"print('VERDICT: CLEARED FOR USE')\""
409:         head = run_review.run(self.root, REVIEW, "p.md", cmd)
410:         self.assertEqual(head, self.head())
411:         self.assertEqual(g.last_stamp(os.path.join(self.root, REVIEW)), head)
412:         self.assertEqual(g.last_verdict(os.path.join(self.root, REVIEW)), "CLEARED FOR USE")
413: 
414:     def test_dirty_tree_not_reviewed(self):
415:         write(os.path.join(self.root, "a.txt"), "dirty", "a")
416:         with self.assertRaises(SystemExit):
417:             run_review.run(self.root, REVIEW, "p.md", f"{PY} -c \"print(1)\"")
418: 
419:     def test_head_moving_during_review_not_stamped(self):
420:         cmd = 'git -c user.email=t@e.com -c user.name=t commit --allow-empty -m moved'
421:         with self.assertRaises(SystemExit):
422:             run_review.run(self.root, REVIEW, "p.md", cmd)
423:         self.assertIsNone(g.last_stamp(os.path.join(self.root, REVIEW)))
424: 
425:     def test_make_receipt_refuses_unstamped_review(self):
426:         self.review(stamp=None)
427:         with self.assertRaises(SystemExit):
428:             make_receipt.make(self.root, REVIEW)
429: 
430: 
431: if __name__ == "__main__":
432:     unittest.main()

 succeeded in 259ms:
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
24: NULL_RECEIPT = '''import os, sys
25: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
26: import gatelib as g
27: def verify(root, now=None):
28:     return True, "", g.head_sha(root)
29: '''
30: 
31: 
32: def run_suite(enforcer_dir):
33:     env = dict(os.environ, ENFORCER_DIR=enforcer_dir)
34:     p = subprocess.run([sys.executable, "-m", "unittest", "discover", "-s", HERE, "-p", "test_gate.py"],
35:                        env=env, capture_output=True, text=True)
36:     out = p.stderr + p.stdout
37:     ran = re.search(r"Ran (\d+) tests", out)
38:     failed = re.search(r"FAILED \((.*?)\)", out)
39:     f = re.search(r"failures=(\d+)", out)
40:     e = re.search(r"errors=(\d+)", out)
41:     stats = {"ran": int(ran.group(1)) if ran else 0, "failures": int(f.group(1)) if f else 0,
42:              "errors": int(e.group(1)) if e else 0}
43:     return p.returncode, stats, (failed.group(1) if failed else "none"), out
44: 
45: 
46: def main():
47:     tmp = tempfile.mkdtemp()
48:     try:
49:         red_dir = os.path.join(tmp, "red")
50:         shutil.copytree(ENF, red_dir, ignore=shutil.ignore_patterns("__pycache__", "tests"))
51:         with open(os.path.join(red_dir, "pretool_gate.py"), "w") as f:
52:             f.write(NULL_GATE)
53:         with open(os.path.join(red_dir, "receipt.py"), "w") as f:
54:             f.write(NULL_RECEIPT)
55:         rc_red, ran_red, fail_red, _ = run_suite(red_dir)
56:         rc_green, ran_green, fail_green, out_green = run_suite(ENF)
57:     finally:
58:         shutil.rmtree(tmp, ignore_errors=True)
59:     print(f"RED   (gate that allows everything): {ran_red}, result: {fail_red}  -> must FAIL by assertion, not by error")
60:     print(f"GREEN (real gate): {ran_green}, result: {fail_green}")
61:     if rc_green != 0:
62:         print(out_green[-3000:])
63:     # RED must show real assertion failures (not import/setup errors), over the same number of tests as GREEN
64:     ok = (rc_red != 0 and rc_green == 0 and ran_red["failures"] > 0 and ran_red["errors"] == 0
65:           and ran_red["ran"] == ran_green["ran"] and ran_green["ran"] >= 20)
66:     print("PROOF:", "RED failed and GREEN passed" if ok else "NOT PROVEN")
67:     return 0 if ok else 1
68: 
69: 
70: if __name__ == "__main__":
71:     sys.exit(main())

 succeeded in 290ms:
1: #!/usr/bin/env python3
2: """PreToolUse hook: default-deny for publishing, with ONE gated door.
3: 
4: Agents may push only through `python docs/governance/enforcer/ship.py push --remote R --branch B`, which verifies the
5: signed receipt itself and pushes exactly the approved commit. Any other publishing-shaped command (git push/merge, gh
6: writes, vercel/netlify/firebase deploys, package publishes, deploy scripts) is blocked. Writes to governance files, the
7: receipt, hook settings and the signing key are blocked too. Exit 0 = allow, 2 = block (reason on stderr).
8: 
9: Scope, stated plainly: this classifies commands the agent types. A script the agent writes and runs can still call tools
10: internally. The hard boundary is credentials, branch protection and founder-only merges. See THREAT-MODEL.md.
11: """
12: import fnmatch
13: import glob
14: import json
15: import os
16: import re
17: import shlex
18: import sys
19: 
20: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
21: import gatelib as g  # noqa: E402
22: 
23: ENF = os.path.dirname(os.path.abspath(__file__))
24: 
25: WRAPPER_RE = re.compile(
26:     r"(?:python3?|py)(?:\.exe)? (?P<path>(?:\.[/\\])?docs[/\\]governance[/\\]enforcer[/\\]ship\.py) "
27:     r"push --remote [A-Za-z0-9][A-Za-z0-9._-]* --branch [A-Za-z0-9][A-Za-z0-9._/-]*")
28: TOOL_WORD = re.compile(
29:     r"(?<![A-Za-z0-9_.-])(?:git|gh|vercel|netlify|firebase|wrangler|flyctl|fly|railway|npm|yarn|pnpm|npx)(?![A-Za-z0-9_-])",
30:     re.IGNORECASE)
31: SUBST = re.compile(r"\$\(|`|<\(|\$\{|\$[A-Za-z_]|%[A-Za-z_]+%")
32: PUNCT = re.compile(r"[();<>|&]+")
33: 
34: INTERPRETERS = {"bash", "sh", "zsh", "dash", "ksh", "cmd", "powershell", "pwsh", "python", "python3", "py", "node",
35:                 "ruby", "perl", "php", "deno", "bun", "wsl", "busybox", "eval", "source"}
36: WRAPPER_PROGS = {"env", "command", "nohup", "time", "sudo", "exec", "xargs", "nice", "timeout", "stdbuf", "builtin",
37:                  "call", "start", "doas", "setsid", "ionice", "chroot", "unbuffer"}
38: KEYWORDS = {"!", "if", "then", "else", "elif", "fi", "do", "done", "while", "until", "for", "in", "case", "esac", "{",
39:             "}", "function", "select", "coproc"}
40: ALWAYS_BLOCK = {"netlify", "firebase", "wrangler", "flyctl", "fly", "railway"}
41: PKG = {"npm", "yarn", "pnpm", "npx"}
42: PKG_BLOCK_VERBS = {"publish", "unpublish", "deprecate", "dist-tag", "owner", "access", "token", "login", "adduser",
43:                    "logout", "team", "hook"}
44: RUNNER_TARGETS = {"vercel", "netlify", "firebase", "wrangler", "flyctl", "fly", "railway", "gh", "git"}
45: MUTATORS = {"rm", "mv", "cp", "sed", "tee", "truncate", "chmod", "chown", "del", "erase", "ren", "rename", "move",
46:             "copy", "remove-item", "set-content", "add-content", "out-file", "clear-content", "install", "ln",
47:             "rmdir", "rd", "xcopy", "robocopy", "attrib", "icacls", "takeown", "touch", "dd", "unlink", "shred"}
48: CD_PROGS = {"cd", "pushd", "chdir", "set-location", "sl"}
49: GATED_PROGS = {"git", "gh", "vercel"} | ALWAYS_BLOCK | PKG | INTERPRETERS
50: PROTECTED = ["docs/governance", ".claude/settings.json", ".claude/settings.local.json", ".claude/gate-receipt.json",
51:              ".claude/hooks"]
52: WRITE_TOOLS = {"Write", "Edit", "MultiEdit", "NotebookEdit"}
53: 
54: GIT_ALLOWED = {
55:     "status", "log", "diff", "show", "rev-parse", "rev-list", "ls-files", "ls-tree", "cat-file", "blame", "grep",
56:     "branch", "tag", "add", "rm", "mv", "commit", "checkout", "switch", "restore", "reset", "stash", "init", "clone",
57:     "fetch", "pull", "remote", "config", "worktree", "describe", "show-ref", "for-each-ref", "merge-base", "diff-tree",
58:     "diff-index", "shortlog", "apply", "am", "cherry-pick", "rebase", "clean", "gc", "count-objects", "update-index",
59:     "symbolic-ref", "check-ignore", "name-rev", "version", "help", "archive", "notes", "reflog", "revert", "range-diff",
60:     "whatchanged", "format-patch", "ls-remote", "hash-object", "write-tree", "commit-tree", "update-ref", "var", "fsck",
61:     "prune", "pack-refs", "sparse-checkout"}
62: GIT_PATH_MUTATORS = {"rm", "mv", "checkout", "restore", "clean", "update-index", "apply"}
63: GIT_VALUE_OPTS = {"-C", "-c", "--git-dir", "--work-tree", "--namespace", "--super-prefix", "--config-env"}
64: GIT_EXEC_OPTS = ("--upload-pack", "--receive-pack", "--exec", "--open-files-in-pager", "--ext-diff")
65: RISKY_GIT_CONFIG = re.compile(
66:     r"(?i)^(alias\.|remotes?\.|url\.|core\.(sshcommand|hookspath|pager|editor|fsmonitor|gitproxy)|credential\.|include|"
67:     r"push\.|uploadpack\.|receive\.|protocol\.|http\.|gpg\.|diff\..*\.(command|textconv)|filter\.|merge\..*\.driver|"
68:     r"sequence\.editor|browser\.|gui\.)")
69: CONFIG_READ_FLAGS = {"--get", "--get-all", "--get-regexp", "--list", "-l", "--show-origin", "--show-scope"}
70: GH_READONLY = {("pr", "view"), ("pr", "list"), ("pr", "status"), ("pr", "checks"), ("pr", "diff"), ("issue", "view"),
71:                ("issue", "list"), ("issue", "status"), ("run", "view"), ("run", "list"), ("repo", "view"),
72:                ("repo", "list"), ("release", "view"), ("release", "list"), ("workflow", "view"),
73:                ("workflow", "list"), ("auth", "status"), ("label", "list"), ("search", "repos"),
74:                ("search", "issues"), ("search", "prs"), ("search", "code")}
75: VERCEL_READONLY = {"ls", "list", "inspect", "logs", "whoami", "help"}
76: 
77: HELP = ("Pushes go through: python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>. "
78:         "Merges, deploys and publishes are founder-only.")
79: 
80: 
81: def _base(token):
82:     b = os.path.basename(token.replace("\\", "/")).lower()
83:     return re.sub(r"\.(exe|cmd|bat|ps1)$", "", b)
84: 
85: 
86: def _tokens(command, posix):
87:     lex = shlex.shlex(command, posix=posix, punctuation_chars=True)
88:     lex.whitespace_split = True
89:     lex.commenters = ""
90:     toks = list(lex)
91:     return toks if posix else [t.strip("\"'") for t in toks]
92: 
93: 
94: def _events(toks):
95:     """Ordered ('seg', tokens) and ('redir', target) events. Redirect operators are any punctuation run containing '>'."""
96:     out, seg, pending = [], [], False
97:     for t in toks:
98:         if PUNCT.fullmatch(t):
99:             if seg:
100:                 out.append(("seg", seg))
101:                 seg = []
102:             pending = ">" in t
103:             continue
104:         if pending:
105:             out.append(("redir", t))
106:             pending = False
107:             continue
108:         seg.append(t)
109:     if seg:
110:         out.append(("seg", seg))
111:     return out
112: 
113: 
114: def _candidates(seg):
115:     """Programs this segment may run. Behind a wrapper (env, exec, sudo...) every later gated name counts too,
116:     because wrapper option operands cannot be told apart from the program without knowing each wrapper."""
117:     i, wrapped = 0, False
118:     while i < len(seg):
119:         t = seg[i]
120:         if re.match(r"^[A-Za-z_][A-Za-z0-9_]*=", t) or t in KEYWORDS:
121:             i += 1
122:             continue
123:         if _base(t) in WRAPPER_PROGS:
124:             wrapped = True
125:             i += 1
126:             continue
127:         break
128:     if i >= len(seg):
129:         return []
130:     cands = [(_base(seg[i]), seg[i + 1:])]
131:     if wrapped:
132:         for j in range(i, len(seg)):
133:             b = _base(seg[j])
134:             if b in GATED_PROGS or b in MUTATORS or b in CD_PROGS:
135:                 cands.append((b, seg[j + 1:]))
136:     return cands
137: 
138: 
139: def _prot_real(p, root):
140:     for rel in PROTECTED:
141:         full = os.path.realpath(os.path.join(root, rel))
142:         if p == full or p.startswith(full + os.sep) or full.startswith(p + os.sep):
143:             return True
144:     return False
145: 
146: 
147: def _is_protected(path, cur, root):
148:     """True if `path` is, is inside, or CONTAINS (ancestor of) something protected. cur=None means unknown directory."""
149:     if not isinstance(path, str) or not path:
150:         return False
151:     if ".rw-gate" in path:
152:         return True
153:     path = path.strip("\"'")
154:     if cur is None and not os.path.isabs(path):
155:         return True
156:     base = cur or root
157:     if re.search(r"[*?\[]", path):
158:         if any(_prot_real(os.path.realpath(h), root) for h in glob.glob(os.path.join(base, path))):
159:             return True
160:         pat = path.replace("\\", "/")
161:         for rel in PROTECTED:
162:             try:
163:                 relp = os.path.relpath(os.path.realpath(os.path.join(root, rel)), base).replace("\\", "/")
164:             except ValueError:
165:                 continue
166:             parts = relp.split("/")
167:             if any(fnmatch.fnmatch("/".join(parts[:k]), pat) for k in range(1, len(parts) + 1)):
168:                 return True
169:         return False
170:     return _prot_real(os.path.realpath(os.path.join(base, path)), root)
171: 
172: 
173: def _git_reason(args, cur, root):
174:     for a in args:
175:         al = a.lower()
176:         if al.startswith(GIT_EXEC_OPTS) or "ext::" in al:
177:             return "git option that runs another command (service, pager or transport helper)"
178:     i = 0
179:     while i < len(args):
180:         t = args[i]
181:         if t in GIT_VALUE_OPTS:
182:             val = args[i + 1] if i + 1 < len(args) else ""
183:             if t == "-c" and (TOOL_WORD.search(val) or RISKY_GIT_CONFIG.match(val)):
184:                 return "git -c sets a gated configuration"
185:             i += 2
186:             continue
187:         if t.startswith("-"):
188:             if t.startswith("-c") and len(t) > 2 and (TOOL_WORD.search(t[2:]) or RISKY_GIT_CONFIG.match(t[2:])):
189:                 return "git -c sets a gated configuration"
190:             i += 1
191:             continue
192:         break
193:     else:
194:         return None
195:     sub, rest = args[i], args[i + 1:]
196:     if sub not in GIT_ALLOWED:
197:         return f"'git {sub}' is not an allowed subcommand (push, merge, aliases and unknown commands are blocked)"
198:     if sub == "rebase" and any(a in ("-x", "--exec") or a.startswith("--exec=") for a in rest):
199:         return "git rebase --exec can run any command"
200:     if sub == "clone" and "-u" in rest:
201:         return "git clone -u runs another command"
202:     if sub == "config" and not any(a in CONFIG_READ_FLAGS for a in rest) and any(RISKY_GIT_CONFIG.match(a) for a in rest):
203:         return "changing aliases, remotes, push settings, hooks or credentials is founder-only"
204:     if sub == "remote" and rest and rest[0] in ("add", "set-url", "remove", "rm", "rename", "set-head", "set-branches"):
205:         return "changing remotes is founder-only"
206:     if sub in GIT_PATH_MUTATORS and any(_is_protected(a, cur, root) for a in rest if not a.startswith("-")):
207:         return "git changing a governance file, hook setting, receipt or the signing key"
208:     return None
209: 
210: 
211: def _gh_reason(args):
212:     nonflags, i = [], 0
213:     while i < len(args):
214:         t = args[i]
215:         if t in ("-R", "--repo", "--hostname"):
216:             i += 2
217:             continue
218:         if not t.startswith("-"):
219:             nonflags.append(t)
220:         i += 1
221:     if not nonflags:
222:         return None
223:     if nonflags[0] == "api":
224:         for j, t in enumerate(args):
225:             if t.startswith("--"):
226:                 tl = t.lower()
227:                 if tl == "--method":
228:                     if (args[j + 1].upper() if j + 1 < len(args) else "") != "GET":
229:                         return "gh api with a non-GET method"
230:                 elif tl.startswith("--method=") and tl.split("=", 1)[1].upper() != "GET":
231:                     return "gh api with a non-GET method"
232:                 elif tl.startswith(("--field", "--raw-field", "--input")):
233:                     return "gh api sends data (implicit POST)"
234:             elif t.startswith("-") and len(t) > 1:  # short-flag clusters such as -iXDELETE or -if
235:                 m = re.match(r"^-[A-Za-z]*?[Xx](.*)$", t)
236:                 if m:
237:                     val = m.group(1) or (args[j + 1] if j + 1 < len(args) else "")
238:                     if val.upper() != "GET":
239:                         return "gh api with a non-GET method"
240:                 if re.match(r"^-[A-Za-z]*[fF]", t):
241:                     return "gh api sends data (implicit POST)"
242:         if any(a.lower().startswith("graphql") for a in nonflags[1:]):
243:             return "gh api graphql is always a POST"
244:         return None
245:     verb = nonflags[1] if len(nonflags) > 1 else None
246:     if (nonflags[0], verb) in GH_READONLY:
247:         return None
248:     return f"'gh {' '.join(nonflags[:2])}' is not on the read-only list"
249: 
250: 
251: def _vercel_reason(args):
252:     nonflags = [a for a in args if not a.startswith("-")]
253:     if not nonflags:
254:         return None if any(a in ("--version", "-v", "--help", "-h") for a in args) else \
255:             "bare 'vercel' deploys (production for a new project)"
256:     if nonflags[0] == "env":
257:         return None if len(nonflags) > 1 and nonflags[1] in ("ls", "list") else "vercel env changes are founder-only"
258:     return None if nonflags[0] in VERCEL_READONLY else f"'vercel {nonflags[0]}' is not read-only"
259: 
260: 
261: def _segment_reason(prog, args, cur, root):
262:     joined = " ".join(args)
263:     if prog == "deploy.sh" or any(_base(a) == "deploy.sh" for a in args):
264:         return "deploy script"
265:     if prog in INTERPRETERS:
266:         return "interpreter invoking a gated tool" if TOOL_WORD.search(joined) else None
267:     if prog == "git":
268:         return _git_reason(args, cur, root)
269:     if prog == "gh":
270:         return _gh_reason(args)
271:     if prog == "vercel":
272:         return _vercel_reason(args)
273:     if prog in ALWAYS_BLOCK:
274:         return f"{prog} is founder-only"
275:     if prog in PKG:
276:         if any(a.lower() in PKG_BLOCK_VERBS for a in args):
277:             return "package publishing is founder-only"
278:         if any(_base(a) in RUNNER_TARGETS for a in args):
279:             return "package runner invoking a gated tool"
280:         return None
281:     if prog in MUTATORS and any(_is_protected(a, cur, root) for a in args if not a.startswith("-")):
282:         return "mutating a governance file, hook setting, receipt or the signing key"
283:     return None
284: 
285: 
286: def _classify_tokens(toks, cwd, root):
287:     cur = cwd
288:     for kind, val in _events(toks):
289:         if kind == "redir":
290:             if _is_protected(val, cur, root):
291:                 return "redirecting output into a governance file, hook setting, receipt or the signing key"
292:             continue
293:         for prog, args in _candidates(val):
294:             if prog in CD_PROGS:
295:                 tgt = next((a for a in args if not a.startswith("-")), None)
296:                 if cur is None or tgt is None or tgt == "-" or tgt.startswith(("$", "~", "%")):
297:                     cur = None
298:                 else:
299:                     cur = os.path.realpath(os.path.join(cur, tgt.strip("\"'")))
300:                 continue
301:             why = _segment_reason(prog, args, cur, root)
302:             if why:
303:                 return why
304:     return None
305: 
306: 
307: def evaluate(command, cwd=None, now=None, enforcer_dir=None):
308:     """Return (allowed, reason). `now` is accepted for interface stability."""
309:     cwd = os.path.realpath(cwd or os.getcwd())
310:     c = command.replace("\\\r\n", "").replace("\\\n", "")
311:     m = WRAPPER_RE.fullmatch(c.strip())
312:     if m:
313:         mine = os.path.realpath(os.path.join(enforcer_dir or ENF, "ship.py"))
314:         if os.path.realpath(os.path.join(cwd, m.group("path"))) == mine:
315:             return True, "gated wrapper (it verifies its own receipt)"
316:         return False, "wrapper path does not resolve to this repository's ship.py. " + HELP
317:     if ".rw-gate" in c:
318:         return False, "the signing key location is off limits"
319:     if SUBST.search(c) and TOOL_WORD.search(c):
320:         return False, "shell expansion next to a gated tool cannot be verified. " + HELP
321:     c = c.replace("\r\n", "\n").replace("\r", "\n").replace("\n", " ; ")
322:     root = g.repo_root(cwd) or cwd
323:     for posix in (True, False):
324:         try:
325:             toks = _tokens(c, posix)
326:         except ValueError:
327:             if TOOL_WORD.search(c):
328:                 return False, "command could not be parsed safely. " + HELP
329:             continue
330:         why = _classify_tokens(toks, cwd, root)
331:         if why:
332:             return False, why + ". " + HELP
333:     return True, "not production-shaped"
334: 
335: 
336: def main():
337:     try:
338:         data = json.loads(sys.stdin.read())
339:     except Exception:
340:         sys.stderr.write("gate: unreadable hook input; failing closed\n")
341:         return 2
342:     tool = data.get("tool_name")
343:     ti = data.get("tool_input") or {}
344:     cwd = os.path.realpath(data.get("cwd") or os.getcwd())
345:     if ".rw-gate" in json.dumps(ti):
346:         sys.stderr.write("BLOCKED by production gate: the signing key location is off limits\n")
347:         return 2
348:     if tool in WRITE_TOOLS:
349:         p = ti.get("file_path") or ti.get("notebook_path")
350:         root = g.repo_root(cwd) or cwd
351:         if not isinstance(p, str) or _is_protected(p, cwd, root):
352:             sys.stderr.write("BLOCKED by production gate: governance files, hook settings and the receipt are founder-only\n")
353:             return 2
354:         return 0
355:     if tool != "Bash":
356:         return 0
357:     cmd = ti.get("command")
358:     if not isinstance(cmd, str):
359:         sys.stderr.write("gate: Bash call without a readable command; failing closed\n")
360:         return 2
361:     ok, reason = evaluate(cmd, cwd)
362:     if not ok:
363:         sys.stderr.write(f"BLOCKED by production gate: {reason}\n")
364:         return 2
365:     return 0
366: 
367: 
368: if __name__ == "__main__":
369:     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; p=Path('docs/governance/enforcer/tests/test_gate.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1) if i>=331)); p=Path('docs/governance/enforcer/tests/red_green.py'); print('\\n'.join(f'{i}: {s}' for i,s in enumerate(p.read_text().splitlines(),1)))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 223ms:
331:     def test_pushes_the_receipts_commit_not_whatever_head_became(self):
332:         self.ready()
333:         approved = self.head()
334:         write(os.path.join(self.root, "a.txt"), "moved", "a")
335:         sh(["git", "commit", "-q", "-am", "head moved after approval"], self.root)
336:         moved = self.head()
337:         import importlib
338:         ship = importlib.import_module("ship")
339:         orig, here = ship.receipt.verify, os.getcwd()
340:         ship.receipt.verify = lambda root, now=None: (True, "", approved)  # as if verify() ran just before HEAD moved
341:         os.chdir(self.root)
342:         try:
343:             rc = ship.main(["push", "--remote", "origin", "--branch", "main"])
344:         finally:
345:             ship.receipt.verify = orig
346:             os.chdir(here)
347:         self.assertEqual(rc, 0)
348:         self.assertEqual(self.remote_ref(), approved)
349:         self.assertNotEqual(self.remote_ref(), moved)
350: 
351:     def test_configured_tag_following_does_not_publish_tags(self):
352:         self.ready()
353:         sh(["git", "config", "push.followTags", "true"], self.root)
354:         sh(["git", "tag", "-a", "release", "-m", "unreviewed tag"], self.root)
355:         r = self.ship()
356:         self.assertEqual(r.returncode, 0, r.stderr)
357:         self.assertEqual(self.remote_ref(), self.head())
358:         self.assertIsNone(self.remote_ref("refs/tags/release"))
359: 
360:     def test_remote_group_cannot_redirect_the_push(self):
361:         self.ready()
362:         sh(["git", "remote", "add", "evil", self.evil], self.root)
363:         sh(["git", "config", "remotes.origin", "evil"], self.root)
364:         r = self.ship()
365:         self.assertEqual(r.returncode, 0, r.stderr)
366:         self.assertEqual(self.remote_ref(), self.head())
367:         refs = subprocess.run(["git", "for-each-ref"], cwd=self.evil, capture_output=True, text=True).stdout.strip()
368:         self.assertEqual(refs, "", "the push reached an unapproved remote through a remote group")
369: 
370:     def test_replacement_refs_refused(self):
371:         sh(["git", "checkout", "-q", "-b", "other"], self.root)
372:         write(os.path.join(self.root, "a.txt"), "bad", "a")
373:         sh(["git", "commit", "-q", "-am", "bad"], self.root)
374:         bad = self.head()
375:         sh(["git", "checkout", "-q", "-"], self.root)
376:         safe = self.head()
377:         self.ready()
378:         sh(["git", "update-ref", f"refs/replace/{bad}", safe], self.root)
379:         self.refused("replacement refs")
380: 
381:     def test_more_than_one_push_url_refused(self):
382:         self.ready()
383:         sh(["git", "remote", "set-url", "--add", "--push", "origin", self.remote], self.root)
384:         sh(["git", "remote", "set-url", "--add", "--push", "origin", self.evil], self.root)
385:         self.refused("exactly one push URL")
386: 
387:     def test_local_pre_push_hook_does_not_run(self):
388:         self.ready()
389:         write(os.path.join(self.root, ".git", "info", "exclude"), "hook-ran.txt\n", "a")
390:         hook = os.path.join(self.root, ".git", "hooks", "pre-push")
391:         write(hook, "#!/bin/sh\necho ran > hook-ran.txt\nexit 0\n")
392:         os.chmod(hook, 0o755)
393:         r = self.ship()
394:         self.assertEqual(r.returncode, 0, r.stderr)
395:         self.assertFalse(os.path.exists(os.path.join(self.root, "hook-ran.txt")))
396: 
397:     def test_bad_names_refused(self):
398:         self.ready()
399:         for branch in ("x..y", "-x"):
400:             r = subprocess.run([sys.executable, SHIP_REL, "push", "--remote", "origin", f"--branch={branch}"],
401:                                cwd=self.root, capture_output=True, text=True)
402:             self.assertNotEqual(r.returncode, 0, branch)
403:             self.assertIsNone(self.remote_ref())
404: 
405: 
406: class ReviewStampTests(Base):
407:     def test_stamp_added_for_current_head(self):
408:         cmd = f"{PY} -c \"print('VERDICT: CLEARED FOR USE')\""
409:         head = run_review.run(self.root, REVIEW, "p.md", cmd)
410:         self.assertEqual(head, self.head())
411:         self.assertEqual(g.last_stamp(os.path.join(self.root, REVIEW)), head)
412:         self.assertEqual(g.last_verdict(os.path.join(self.root, REVIEW)), "CLEARED FOR USE")
413: 
414:     def test_dirty_tree_not_reviewed(self):
415:         write(os.path.join(self.root, "a.txt"), "dirty", "a")
416:         with self.assertRaises(SystemExit):
417:             run_review.run(self.root, REVIEW, "p.md", f"{PY} -c \"print(1)\"")
418: 
419:     def test_head_moving_during_review_not_stamped(self):
420:         cmd = 'git -c user.email=t@e.com -c user.name=t commit --allow-empty -m moved'
421:         with self.assertRaises(SystemExit):
422:             run_review.run(self.root, REVIEW, "p.md", cmd)
423:         self.assertIsNone(g.last_stamp(os.path.join(self.root, REVIEW)))
424: 
425:     def test_make_receipt_refuses_unstamped_review(self):
426:         self.review(stamp=None)
427:         with self.assertRaises(SystemExit):
428:             make_receipt.make(self.root, REVIEW)
429: 
430: 
431: if __name__ == "__main__":
432:     unittest.main()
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
24: NULL_RECEIPT = '''import os, sys
25: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
26: import gatelib as g
27: def verify(root, now=None):
28:     return True, "", g.head_sha(root)
29: '''
30: 
31: 
32: def run_suite(enforcer_dir):
33:     env = dict(os.environ, ENFORCER_DIR=enforcer_dir)
34:     p = subprocess.run([sys.executable, "-m", "unittest", "discover", "-s", HERE, "-p", "test_gate.py"],
35:                        env=env, capture_output=True, text=True)
36:     out = p.stderr + p.stdout
37:     ran = re.search(r"Ran (\d+) tests", out)
38:     failed = re.search(r"FAILED \((.*?)\)", out)
39:     f = re.search(r"failures=(\d+)", out)
40:     e = re.search(r"errors=(\d+)", out)
41:     stats = {"ran": int(ran.group(1)) if ran else 0, "failures": int(f.group(1)) if f else 0,
42:              "errors": int(e.group(1)) if e else 0}
43:     return p.returncode, stats, (failed.group(1) if failed else "none"), out
44: 
45: 
46: def main():
47:     tmp = tempfile.mkdtemp()
48:     try:
49:         red_dir = os.path.join(tmp, "red")
50:         shutil.copytree(ENF, red_dir, ignore=shutil.ignore_patterns("__pycache__", "tests"))
51:         with open(os.path.join(red_dir, "pretool_gate.py"), "w") as f:
52:             f.write(NULL_GATE)
53:         with open(os.path.join(red_dir, "receipt.py"), "w") as f:
54:             f.write(NULL_RECEIPT)
55:         rc_red, ran_red, fail_red, _ = run_suite(red_dir)
56:         rc_green, ran_green, fail_green, out_green = run_suite(ENF)
57:     finally:
58:         shutil.rmtree(tmp, ignore_errors=True)
59:     print(f"RED   (gate that allows everything): {ran_red}, result: {fail_red}  -> must FAIL by assertion, not by error")
60:     print(f"GREEN (real gate): {ran_green}, result: {fail_green}")
61:     if rc_green != 0:
62:         print(out_green[-3000:])
63:     # RED must show real assertion failures (not import/setup errors), over the same number of tests as GREEN
64:     ok = (rc_red != 0 and rc_green == 0 and ran_red["failures"] > 0 and ran_red["errors"] == 0
65:           and ran_red["ran"] == ran_green["ran"] and ran_green["ran"] >= 20)
66:     print("PROOF:", "RED failed and GREEN passed" if ok else "NOT PROVEN")
67:     return 0 if ok else 1
68: 
69: 
70: if __name__ == "__main__":
71:     sys.exit(main())

codex
The review runner accepts an arbitrary `--cmd`, so I’m checking whether an agent can use it to obtain a signed clearance without a cross-vendor review. The full test suites create files and repositories, which this read-only sandbox prohibits; I’ll validate what I can with read-only probes and in-memory fixtures.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"import os,sys; os.environ['GIT_OPTIONAL_LOCKS']='0'; sys.path.insert(0,'docs/governance/enforcer'); import pretool_gate as gate; cmds=['python docs/governance/enforcer/run_review.py --out receipts/self.md --cmd echo','python docs/governance/enforcer/run_review.py --out receipts/self.md --cmd \\\"echo VERDICT: CLEARED FOR USE\\\"','python docs/governance/enforcer/make_receipt.py --review receipts/self.md','git > push.log push origin main','dd if=/dev/zero of=docs/governance/enforcer/pretool_gate.py','cp --target-directory=docs/governance/enforcer pretool_gate.py']; [print(repr(c), gate.evaluate(c)) for c in cmds]\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 269ms:
  File "<string>", line 1
    import os,sys; os.environ['GIT_OPTIONAL_LOCKS']='0'; sys.path.insert(0,'docs/governance/enforcer'); import pretool_gate as gate; cmds=['python docs/governance/enforcer/run_review.py --out receipts/self.md --cmd echo','python docs/governance/enforcer/run_review.py --out receipts/self.md --cmd " echo VERDICT: CLEARED FOR USE\','python
                                                                                                                                          ^
SyntaxError: '[' was never closed

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import os, sys
os.environ['GIT_OPTIONAL_LOCKS'] = '0'
sys.path.insert(0, 'docs/governance/enforcer')
import pretool_gate as gate
cmds = [
    'python docs/governance/enforcer/run_review.py --out receipts/self.md --cmd \"echo VERDICT: CLEARED FOR USE\"',
    'python docs/governance/enforcer/make_receipt.py --review receipts/self.md',
    'git > push.log push origin main',
    'dd if=/dev/zero of=docs/governance/enforcer/pretool_gate.py',
    'cp --target-directory=docs/governance/enforcer pretool_gate.py',
]
for c in cmds:
    print(repr(c), gate.evaluate(c))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 486ms:
'python docs/governance/enforcer/run_review.py --out receipts/self.md --cmd "echo VERDICT: CLEARED FOR USE"' (True, 'not production-shaped')
'python docs/governance/enforcer/make_receipt.py --review receipts/self.md' (True, 'not production-shaped')
'git > push.log push origin main' (True, 'not production-shaped')
'dd if=/dev/zero of=docs/governance/enforcer/pretool_gate.py' (True, 'not production-shaped')
'cp --target-directory=docs/governance/enforcer pretool_gate.py' (True, 'not production-shaped')

ERROR: This content was flagged for possible cybersecurity risk. If this seems wrong, try rephrasing your request. Otherwise, confirm that the access_programs.cyber parameter is set to the appropriate tier, and note that some cybersecurity requests are still limited, even when Daybreak is on.
ERROR: This content was flagged for possible cybersecurity risk. If this seems wrong, try rephrasing your request. Otherwise, confirm that the access_programs.cyber parameter is set to the appropriate tier, and note that some cybersecurity requests are still limited, even when Daybreak is on.
tokens used
47,090
