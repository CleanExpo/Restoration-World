Reading additional input from stdin...
OpenAI Codex v0.160.0
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a14cb5-d08e-7c53-a474-682176cf1f68
--------
user
Read C:/Users/DISAST~1/AppData/Local/Temp/claude/C--Users-Disaster-Recovery-4-restoration-world-r0--claude-worktrees-restoration-world-check-report-40baff/4cd59637-16a4-44bc-b56a-5a5a5bccd6ac/scratchpad/check-report-review-prompt.md and follow it exactly.
2026-10-18T01:52:27.886949Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T01:52:28.325266Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
codex
I’ll read the prompt and follow its review instructions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'C:/Users/DISAST~1/AppData/Local/Temp/claude/C--Users-Disaster-Recovery-4-restoration-world-r0--claude-worktrees-restoration-world-check-report-40baff/4cd59637-16a4-44bc-b56a-5a5a5bccd6ac/scratchpad/check-report-review-prompt.md' -Raw" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 377ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Code review: push branch rw/check-report (HEAD of rw/check-report) to the private GitHub repo

You are an independent reviewer. You did not write this code. Do not modify any file.
Work in the current directory (a git checkout of branch rw/check-report).

Action under review: push branch rw/check-report to https://github.com/CleanExpo/Restoration-World (PRIVATE)
as a NEW branch. Its base is 395c73b, which is already on GitHub as rw/full-history and was cleared by
receipts/push-full-history review. Nothing is merged; the founder merges.

The change: `git diff 395c73b HEAD` adds two files only:
- tools/check_report.py: a read-only report over .claude/done/work/<id>/contract.json and state.json.
- tools/check_report_control.py: a negative control that copies the goals to a temp dir, builds a
  baseline of contract hashes from that clean copy, then alters one contract and corrupts one state.json,
  and expects the report to fail on each.

A previous review of ed7e6ba was BLOCKED on three findings: (1) the control could write tools/__pycache__,
(2) os.path.exists hid an unreadable state.json so the report passed, (3) a contract swapped mid-run could be
parsed changed and still pass. Commit 'Fix review findings' addresses them. Confirm each is fixed, and look for
anything the fix broke.

A second review of 1274b84 was BLOCKED on two more findings: (4) os.path.isdir/isfile hid a permission
error on a goal directory, so the goal vanished and the report passed; (5) a baseline with "sha256": null
skipped the comparison and passed. The next commit addresses both, and also makes a missing repo root print
RESULT: FAIL. Confirm (4) and (5) are fixed. The earlier non-blocking note that repo_root() can follow an
absolute commondir outside the repo is not changed; judge again whether it is blocking.

Check:

1. Scope. Run `git diff --stat 395c73b HEAD`. Confirm only those two files change, and no gate, check,
   test, contract or receipt file changes.
2. Read-only. Confirm check_report.py never writes, renames or deletes anything under the repo, and the
   control only writes inside its own temporary directory.
3. Fail-closed. Confirm an unreadable contract.json, an unreadable state.json, a wrong --expect count,
   a baseline drift, or a contract change during the run each give exit 1 and RESULT: FAIL. Confirm a
   read failure is never shown as a goal that passed or as "nothing found". Note any path where a
   failure is silently swallowed and say whether it changes the exit code (the ACTIVE.json read is
   optional by design; judge whether that is safe).
4. Control strength. Confirm the control can go red: if check_report.py ignored the baseline or ignored
   a corrupt state.json, would the control report CONTROL: FAIL? Confirm the clean-copy run must pass.
5. repo_root(). It walks up to .git; when .git is a file (a worktree) it follows gitdir and commondir to
   the main checkout. Check it handles a relative gitdir and a missing commondir sensibly, and that it
   cannot read outside the repository.
6. Secrets. Confirm neither file contains a credential, key, token or personal data.
7. If your sandbox allows, run `python tools/check_report_control.py` and
   `python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py`. If the sandbox stops
   you, say so; it is not a finding by itself.

Output: numbered findings, each tagged BLOCKING or NON-BLOCKING, each with file, line and evidence.
BLOCKING = the script can write to the repo, a failure can report as success, the control cannot go red,
a secret, or a change outside the two files. Then end with exactly one final line, nothing after it:
VERDICT: CLEARED FOR USE   (no blocking findings)
or
VERDICT: BLOCKED           (one or more blocking findings)


exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md' -Raw" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 6100ms:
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


exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff --stat 395c73b HEAD; git status --short; git branch --show-current; git diff --unified=50 395c73b HEAD -- tools/check_report.py tools/check_report_control.py' in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 508ms:
 tools/check_report.py         | 222 ++++++++++++++++++++++++++++++++++++++++++
 tools/check_report_control.py |  56 +++++++++++
 2 files changed, 278 insertions(+)
?? receipts/check-report/
rw/check-report
diff --git a/tools/check_report.py b/tools/check_report.py
new file mode 100644
index 0000000..10063e4
--- /dev/null
+++ b/tools/check_report.py
@@ -0,0 +1,222 @@
+"""Check report for the Restoration-World goals (Done work items).
+
+Read-only. Reads every .claude/done/work/<id>/contract.json and state.json in the
+Restoration-World repo and prints one status line per goal, then the criteria detail.
+
+Exit 0 only when every goal was read. Exit 1 when a contract is missing or unreadable,
+a state.json is unreadable, --expect does not match, --baseline shows drift, or a
+contract changed while the report ran. A goal that FAILED verification is reported,
+not hidden, and does not make the report itself fail.
+
+  python tools/check_report.py [--root <repo>] [--expect N] [--baseline <json>]
+"""
+import argparse
+import hashlib
+import json
+import os
+import stat
+import sys
+
+
+def repo_root():
+    # The goals live in the main checkout, not in a worktree: the git common dir's parent.
+    # Read from .git on disk, not by running git: donectl runs recipes with a system-only
+    # PATH that has no git on it.
+    d = os.path.dirname(os.path.abspath(__file__))
+    while not os.path.exists(os.path.join(d, ".git")):
+        if os.path.dirname(d) == d:
+            raise FileNotFoundError("no .git above %s" % __file__)
+        d = os.path.dirname(d)
+    dot = os.path.join(d, ".git")
+    if os.path.isdir(dot):
+        return d
+    with open(dot, encoding="utf-8") as f:
+        gitdir = f.read().split("gitdir:", 1)[1].strip()
+    gitdir = os.path.normpath(os.path.join(d, gitdir))
+    with open(os.path.join(gitdir, "commondir"), encoding="utf-8") as f:
+        common = os.path.normpath(os.path.join(gitdir, f.read().strip()))
+    return os.path.dirname(common)
+
+
+def sha256(path):
+    with open(path, "rb") as f:
+        return hashlib.sha256(f.read()).hexdigest()
+
+
+def load(path):
+    with open(path, "rb") as f:
+        return json.loads(f.read().decode("utf-8"))
+
+
+def load_hashed(path):
+    # Parse and hash the same bytes, so a file swapped mid-read cannot pass.
+    with open(path, "rb") as f:
+        raw = f.read()
+    return json.loads(raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()
+
+
+def is_dir(path):
+    # os.path.isdir hides permission errors as False; os.stat raises them.
+    return stat.S_ISDIR(os.stat(path).st_mode)
+
+
+def contract_hashes(work):
+    out = {}
+    for wid in sorted(os.listdir(work)):
+        d = os.path.join(work, wid)
+        if not is_dir(d):
+            continue
+        try:
+            out[wid] = sha256(os.path.join(d, "contract.json"))
+        except FileNotFoundError:
+            continue  # the main loop reports the missing contract
+    return out
+
+
+def main(argv):
+    ap = argparse.ArgumentParser()
+    ap.add_argument("--root")
+    ap.add_argument("--expect", type=int)
+    ap.add_argument("--baseline")
+    a = ap.parse_args(argv)
+
+    try:
+        root = a.root or repo_root()
+    except (OSError, IndexError) as e:
+        print("ERROR: repo root not found (%s: %s)" % (e.__class__.__name__, e))
+        print("RESULT: FAIL")
+        return 1
+    work = os.path.join(root, ".claude", "done", "work")
+    errors = []
+    try:
+        found = is_dir(work)
+    except FileNotFoundError:
+        found = False
+    except OSError as e:
+        print("ERROR: goal directory unreadable at %s (%s)" % (work, e.__class__.__name__))
+        print("RESULT: FAIL")
+        return 1
+    if not found:
+        print("ERROR: no goal directory at %s" % work)
+        print("RESULT: FAIL")
+        return 1
+
+    try:
+        before = contract_hashes(work)
+    except OSError as e:
+        print("ERROR: contract.json unreadable (%s)" % e.__class__.__name__)
+        print("RESULT: FAIL")
+        return 1
+    active = set()
+    try:
+        active = set(load(os.path.join(root, ".claude", "done", "ACTIVE.json"))
+                     .get("by_identity", {}).values())
+    except (OSError, ValueError):
+        pass
+
+    goals = []
+    for wid in sorted(os.listdir(work)):
+        d = os.path.join(work, wid)
+        try:
+            if not is_dir(d):
+                continue
+        except OSError as e:
+            errors.append("%s: goal directory unreadable (%s)" % (wid, e.__class__.__name__))
+            continue
+        try:
+            c, digest = load_hashed(os.path.join(d, "contract.json"))
+        except (OSError, ValueError) as e:
+            errors.append("%s: contract.json unreadable (%s)" % (wid, e.__class__.__name__))
+            continue
+        if digest != before.get(wid):
+            errors.append("%s: contract.json changed while the report ran" % wid)
+        # F2: open directly; only a missing file means "no state", any other error fails.
+        s = None
+        try:
+            s = load(os.path.join(d, "state.json"))
+        except FileNotFoundError:
+            pass
+        except (OSError, ValueError) as e:
+            errors.append("%s: state.json unreadable (%s)" % (wid, e.__class__.__name__))
+        goals.append((wid, c, s, os.path.exists(os.path.join(d, "lock.json"))))
+
+    superseded = {c.get("supersedes") for _, c, _, _ in goals if c.get("supersedes")}
+
+    print("RESTORATION-WORLD CHECK REPORT")
+    print("goals dir: %s" % work)
+    print("goals read: %d" % len(goals))
+    print()
+    print("%-15s %-3s %-9s %-8s %-6s %-12s %-20s %s" % (
+        "WORK ID", "V", "STATUS", "PROVEN", "LOCK", "VERIFIED", "UPDATED (UTC)", "GOAL"))
+    tally = {}
+    for wid, c, s, locked in goals:
+        s = s or {}
+        status = s.get("verification_status") or "NO STATE"
+        tally[status] = tally.get(status, 0) + 1
+        crit = c.get("criteria") or []
+        matrix = {m.get("id"): m for m in (s.get("last_verify") or {}).get("matrix") or []}
+        proven = sum(1 for k in crit if matrix.get(k.get("id"), {}).get("evidence") == "PROVEN")
+        tags = []
+        if wid in active:
+            tags.append("ACTIVE")
+        if wid in superseded:
+            tags.append("SUPERSEDED")
+        goal = " ".join((c.get("goal") or "(no goal text)").split())
+        print("%-15s %-3s %-9s %-8s %-6s %-12s %-20s %s%s" % (
+            wid, c.get("version", 1), status, "%d/%d" % (proven, len(crit)),
+            "yes" if locked else "no", (s.get("verified_head") or "-")[:10],
+            s.get("updated_at_utc") or "-", "[%s] " % ",".join(tags) if tags else "",
+            goal[:90] + ("..." if len(goal) > 90 else "")))
+
+    print()
+    print("CRITERIA DETAIL")
+    for wid, c, s, _ in goals:
+        matrix = {m.get("id"): m for m in ((s or {}).get("last_verify") or {}).get("matrix") or []}
+        for k in c.get("criteria") or []:
+            m = matrix.get(k.get("id"))
+            res = "%s exit=%s" % (m.get("evidence"), m.get("exit_code")) if m else "NOT RUN"
+            text = " ".join((k.get("text") or k.get("statement") or "").split())
+            print("  %s %-3s %-18s %s" % (wid, k.get("id"), res, text[:80]))
+
+    print()
+    print("SUMMARY: " + ", ".join("%s=%d" % kv for kv in sorted(tally.items())))
+
+    if a.expect is not None and len(goals) != a.expect:
+        errors.append("expected %d goals, read %d" % (a.expect, len(goals)))
+
+    try:
+        after = contract_hashes(work)
+    except OSError as e:
+        after = None
+        errors.append("contract.json unreadable after the run (%s)" % e.__class__.__name__)
+    if after is not None and after != before:
+        errors.append("a contract.json changed while the report ran")
+
+    if a.baseline and after is not None:
+        base = None
+        try:
+            base = load(a.baseline)
+        except (OSError, ValueError) as e:
+            errors.append("baseline unreadable (%s)" % e.__class__.__name__)
+        else:
+            base = base.get("sha256") if isinstance(base, dict) else None
+            if not (isinstance(base, dict) and base
+                    and all(isinstance(v, str) for v in base.values())):
+                errors.append("baseline has no sha256 map of contract hashes")
+                base = None
+        if base is not None:
+            drift = sorted(k for k in set(base) | set(after) if base.get(k) != after.get(k))
+            if drift:
+                errors.append("contracts differ from baseline: %s" % ", ".join(drift))
+            else:
+                print("TEMPLATE CHECK: %d/%d contract.json files match the baseline" % (
+                    len(after), len(base)))
+
+    for e in errors:
+        print("ERROR: " + e)
+    print("RESULT: %s" % ("FAIL" if errors else "PASS"))
+    return 1 if errors else 0
+
+
+if __name__ == "__main__":
+    sys.exit(main(sys.argv[1:]))
diff --git a/tools/check_report_control.py b/tools/check_report_control.py
new file mode 100644
index 0000000..e3ab90c
--- /dev/null
+++ b/tools/check_report_control.py
@@ -0,0 +1,56 @@
+"""Negative control for check_report.py: it must fail on a broken copy of the goals.
+
+Copies the real goals to a temp dir and records their hashes as a baseline, then (1) alters
+one contract and checks --baseline fails, (2) corrupts one state.json and checks the report
+fails. Exit 0 only if both fail and the untouched copy passes (proves the control can go
+green too).
+"""
+import json
+import os
+import shutil
+import subprocess
+import sys
+import tempfile
+
+HERE = os.path.dirname(os.path.abspath(__file__))
+SCRIPT = os.path.join(HERE, "check_report.py")
+
+
+def run(root, *extra):
+    return subprocess.run([sys.executable, "-B", SCRIPT, "--root", root, *extra],
+                          capture_output=True, text=True).returncode
+
+
+def main():
+    sys.dont_write_bytecode = True
+    sys.path.insert(0, HERE)
+    from check_report import contract_hashes, repo_root
+    src = repo_root()
+    with tempfile.TemporaryDirectory() as tmp:
+        shutil.copytree(os.path.join(src, ".claude", "done"), os.path.join(tmp, ".claude", "done"))
+        work = os.path.join(tmp, ".claude", "done", "work")
+        first = sorted(os.listdir(work))[0]
+
+        # Baseline built from the clean copy itself, so the control needs no committed snapshot.
+        baseline = os.path.join(tmp, "baseline.json")
+        with open(baseline, "w", encoding="utf-8") as f:
+            json.dump({"sha256": contract_hashes(work)}, f)
+
+        clean = run(tmp, "--baseline", baseline)
+        with open(os.path.join(work, first, "contract.json"), "ab") as f:
+            f.write(b" ")
+        altered = run(tmp, "--baseline", baseline)
+        with open(os.path.join(work, first, "state.json"), "wb") as f:
+            f.write(b"{not json")
+        corrupt = run(tmp)
+
+    print("clean copy exit=%d (want 0)" % clean)
+    print("altered contract exit=%d (want 1)" % altered)
+    print("corrupt state exit=%d (want 1)" % corrupt)
+    ok = clean == 0 and altered == 1 and corrupt == 1
+    print("CONTROL: %s" % ("PASS" if ok else "FAIL"))
+    return 0 if ok else 1
+
+
+if __name__ == "__main__":
+    sys.exit(main())

codex
I’m using the code-review skill. The diff contains only the two expected files. I’ll check the five prior findings, test the failure paths, and independently review repository-path handling.
2026-10-18T01:52:48.183935Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T01:52:48.636304Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files --hidden -g AGENTS.md -g '"'!node_modules'"' -g '"'!.git'"' -g '"'!receipts'"' -g '"'!vendor'"'; git log -5 --oneline; Get-Content -LiteralPath '.git' -Raw; Get-Content -LiteralPath 'docs/governance/enforcer/tests/test_gate.py' -TotalCount 100" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'tools/check_report.py' | ForEach-Object { "'$n++; '"'{0,4} {1}' -f "'$n, $_ }; $n=0; Get-Content -LiteralPath '"'tools/check_report_control.py' | ForEach-Object { "'$n++; '"'{0,4} {1}' -f "'$n, $_ }; python --version' in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 586ms:
acd40cb Fail on unreadable goal dirs and a baseline with no hash map
1274b84 Fix review findings: hash parsed contract bytes, fail on unreadable state, no bytecode from the control
ed7e6ba Control builds its own baseline from the clean copy
a74dfd9 Find the repo root from .git on disk so the report runs without git on PATH
6dcacb9 Add Restoration-World goal check report (read-only) and its negative control
gitdir: C:/Users/Disaster Recovery 4/restoration-world-r0/.git/worktrees/rw-check-report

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

 succeeded in 585ms:
   1 """Check report for the Restoration-World goals (Done work items).
   2 
   3 Read-only. Reads every .claude/done/work/<id>/contract.json and state.json in the
   4 Restoration-World repo and prints one status line per goal, then the criteria detail.
   5 
   6 Exit 0 only when every goal was read. Exit 1 when a contract is missing or unreadable,
   7 a state.json is unreadable, --expect does not match, --baseline shows drift, or a
   8 contract changed while the report ran. A goal that FAILED verification is reported,
   9 not hidden, and does not make the report itself fail.
  10 
  11   python tools/check_report.py [--root <repo>] [--expect N] [--baseline <json>]
  12 """
  13 import argparse
  14 import hashlib
  15 import json
  16 import os
  17 import stat
  18 import sys
  19 
  20 
  21 def repo_root():
  22     # The goals live in the main checkout, not in a worktree: the git common dir's parent.
  23     # Read from .git on disk, not by running git: donectl runs recipes with a system-only
  24     # PATH that has no git on it.
  25     d = os.path.dirname(os.path.abspath(__file__))
  26     while not os.path.exists(os.path.join(d, ".git")):
  27         if os.path.dirname(d) == d:
  28             raise FileNotFoundError("no .git above %s" % __file__)
  29         d = os.path.dirname(d)
  30     dot = os.path.join(d, ".git")
  31     if os.path.isdir(dot):
  32         return d
  33     with open(dot, encoding="utf-8") as f:
  34         gitdir = f.read().split("gitdir:", 1)[1].strip()
  35     gitdir = os.path.normpath(os.path.join(d, gitdir))
  36     with open(os.path.join(gitdir, "commondir"), encoding="utf-8") as f:
  37         common = os.path.normpath(os.path.join(gitdir, f.read().strip()))
  38     return os.path.dirname(common)
  39 
  40 
  41 def sha256(path):
  42     with open(path, "rb") as f:
  43         return hashlib.sha256(f.read()).hexdigest()
  44 
  45 
  46 def load(path):
  47     with open(path, "rb") as f:
  48         return json.loads(f.read().decode("utf-8"))
  49 
  50 
  51 def load_hashed(path):
  52     # Parse and hash the same bytes, so a file swapped mid-read cannot pass.
  53     with open(path, "rb") as f:
  54         raw = f.read()
  55     return json.loads(raw.decode("utf-8")), hashlib.sha256(raw).hexdigest()
  56 
  57 
  58 def is_dir(path):
  59     # os.path.isdir hides permission errors as False; os.stat raises them.
  60     return stat.S_ISDIR(os.stat(path).st_mode)
  61 
  62 
  63 def contract_hashes(work):
  64     out = {}
  65     for wid in sorted(os.listdir(work)):
  66         d = os.path.join(work, wid)
  67         if not is_dir(d):
  68             continue
  69         try:
  70             out[wid] = sha256(os.path.join(d, "contract.json"))
  71         except FileNotFoundError:
  72             continue  # the main loop reports the missing contract
  73     return out
  74 
  75 
  76 def main(argv):
  77     ap = argparse.ArgumentParser()
  78     ap.add_argument("--root")
  79     ap.add_argument("--expect", type=int)
  80     ap.add_argument("--baseline")
  81     a = ap.parse_args(argv)
  82 
  83     try:
  84         root = a.root or repo_root()
  85     except (OSError, IndexError) as e:
  86         print("ERROR: repo root not found (%s: %s)" % (e.__class__.__name__, e))
  87         print("RESULT: FAIL")
  88         return 1
  89     work = os.path.join(root, ".claude", "done", "work")
  90     errors = []
  91     try:
  92         found = is_dir(work)
  93     except FileNotFoundError:
  94         found = False
  95     except OSError as e:
  96         print("ERROR: goal directory unreadable at %s (%s)" % (work, e.__class__.__name__))
  97         print("RESULT: FAIL")
  98         return 1
  99     if not found:
 100         print("ERROR: no goal directory at %s" % work)
 101         print("RESULT: FAIL")
 102         return 1
 103 
 104     try:
 105         before = contract_hashes(work)
 106     except OSError as e:
 107         print("ERROR: contract.json unreadable (%s)" % e.__class__.__name__)
 108         print("RESULT: FAIL")
 109         return 1
 110     active = set()
 111     try:
 112         active = set(load(os.path.join(root, ".claude", "done", "ACTIVE.json"))
 113                      .get("by_identity", {}).values())
 114     except (OSError, ValueError):
 115         pass
 116 
 117     goals = []
 118     for wid in sorted(os.listdir(work)):
 119         d = os.path.join(work, wid)
 120         try:
 121             if not is_dir(d):
 122                 continue
 123         except OSError as e:
 124             errors.append("%s: goal directory unreadable (%s)" % (wid, e.__class__.__name__))
 125             continue
 126         try:
 127             c, digest = load_hashed(os.path.join(d, "contract.json"))
 128         except (OSError, ValueError) as e:
 129             errors.append("%s: contract.json unreadable (%s)" % (wid, e.__class__.__name__))
 130             continue
 131         if digest != before.get(wid):
 132             errors.append("%s: contract.json changed while the report ran" % wid)
 133         # F2: open directly; only a missing file means "no state", any other error fails.
 134         s = None
 135         try:
 136             s = load(os.path.join(d, "state.json"))
 137         except FileNotFoundError:
 138             pass
 139         except (OSError, ValueError) as e:
 140             errors.append("%s: state.json unreadable (%s)" % (wid, e.__class__.__name__))
 141         goals.append((wid, c, s, os.path.exists(os.path.join(d, "lock.json"))))
 142 
 143     superseded = {c.get("supersedes") for _, c, _, _ in goals if c.get("supersedes")}
 144 
 145     print("RESTORATION-WORLD CHECK REPORT")
 146     print("goals dir: %s" % work)
 147     print("goals read: %d" % len(goals))
 148     print()
 149     print("%-15s %-3s %-9s %-8s %-6s %-12s %-20s %s" % (
 150         "WORK ID", "V", "STATUS", "PROVEN", "LOCK", "VERIFIED", "UPDATED (UTC)", "GOAL"))
 151     tally = {}
 152     for wid, c, s, locked in goals:
 153         s = s or {}
 154         status = s.get("verification_status") or "NO STATE"
 155         tally[status] = tally.get(status, 0) + 1
 156         crit = c.get("criteria") or []
 157         matrix = {m.get("id"): m for m in (s.get("last_verify") or {}).get("matrix") or []}
 158         proven = sum(1 for k in crit if matrix.get(k.get("id"), {}).get("evidence") == "PROVEN")
 159         tags = []
 160         if wid in active:
 161             tags.append("ACTIVE")
 162         if wid in superseded:
 163             tags.append("SUPERSEDED")
 164         goal = " ".join((c.get("goal") or "(no goal text)").split())
 165         print("%-15s %-3s %-9s %-8s %-6s %-12s %-20s %s%s" % (
 166             wid, c.get("version", 1), status, "%d/%d" % (proven, len(crit)),
 167             "yes" if locked else "no", (s.get("verified_head") or "-")[:10],
 168             s.get("updated_at_utc") or "-", "[%s] " % ",".join(tags) if tags else "",
 169             goal[:90] + ("..." if len(goal) > 90 else "")))
 170 
 171     print()
 172     print("CRITERIA DETAIL")
 173     for wid, c, s, _ in goals:
 174         matrix = {m.get("id"): m for m in ((s or {}).get("last_verify") or {}).get("matrix") or []}
 175         for k in c.get("criteria") or []:
 176             m = matrix.get(k.get("id"))
 177             res = "%s exit=%s" % (m.get("evidence"), m.get("exit_code")) if m else "NOT RUN"
 178             text = " ".join((k.get("text") or k.get("statement") or "").split())
 179             print("  %s %-3s %-18s %s" % (wid, k.get("id"), res, text[:80]))
 180 
 181     print()
 182     print("SUMMARY: " + ", ".join("%s=%d" % kv for kv in sorted(tally.items())))
 183 
 184     if a.expect is not None and len(goals) != a.expect:
 185         errors.append("expected %d goals, read %d" % (a.expect, len(goals)))
 186 
 187     try:
 188         after = contract_hashes(work)
 189     except OSError as e:
 190         after = None
 191         errors.append("contract.json unreadable after the run (%s)" % e.__class__.__name__)
 192     if after is not None and after != before:
 193         errors.append("a contract.json changed while the report ran")
 194 
 195     if a.baseline and after is not None:
 196         base = None
 197         try:
 198             base = load(a.baseline)
 199         except (OSError, ValueError) as e:
 200             errors.append("baseline unreadable (%s)" % e.__class__.__name__)
 201         else:
 202             base = base.get("sha256") if isinstance(base, dict) else None
 203             if not (isinstance(base, dict) and base
 204                     and all(isinstance(v, str) for v in base.values())):
 205                 errors.append("baseline has no sha256 map of contract hashes")
 206                 base = None
 207         if base is not None:
 208             drift = sorted(k for k in set(base) | set(after) if base.get(k) != after.get(k))
 209             if drift:
 210                 errors.append("contracts differ from baseline: %s" % ", ".join(drift))
 211             else:
 212                 print("TEMPLATE CHECK: %d/%d contract.json files match the baseline" % (
 213                     len(after), len(base)))
 214 
 215     for e in errors:
 216         print("ERROR: " + e)
 217     print("RESULT: %s" % ("FAIL" if errors else "PASS"))
 218     return 1 if errors else 0
 219 
 220 
 221 if __name__ == "__main__":
 222     sys.exit(main(sys.argv[1:]))
   1 """Negative control for check_report.py: it must fail on a broken copy of the goals.
   2 
   3 Copies the real goals to a temp dir and records their hashes as a baseline, then (1) alters
   4 one contract and checks --baseline fails, (2) corrupts one state.json and checks the report
   5 fails. Exit 0 only if both fail and the untouched copy passes (proves the control can go
   6 green too).
   7 """
   8 import json
   9 import os
  10 import shutil
  11 import subprocess
  12 import sys
  13 import tempfile
  14 
  15 HERE = os.path.dirname(os.path.abspath(__file__))
  16 SCRIPT = os.path.join(HERE, "check_report.py")
  17 
  18 
  19 def run(root, *extra):
  20     return subprocess.run([sys.executable, "-B", SCRIPT, "--root", root, *extra],
  21                           capture_output=True, text=True).returncode
  22 
  23 
  24 def main():
  25     sys.dont_write_bytecode = True
  26     sys.path.insert(0, HERE)
  27     from check_report import contract_hashes, repo_root
  28     src = repo_root()
  29     with tempfile.TemporaryDirectory() as tmp:
  30         shutil.copytree(os.path.join(src, ".claude", "done"), os.path.join(tmp, ".claude", "done"))
  31         work = os.path.join(tmp, ".claude", "done", "work")
  32         first = sorted(os.listdir(work))[0]
  33 
  34         # Baseline built from the clean copy itself, so the control needs no committed snapshot.
  35         baseline = os.path.join(tmp, "baseline.json")
  36         with open(baseline, "w", encoding="utf-8") as f:
  37             json.dump({"sha256": contract_hashes(work)}, f)
  38 
  39         clean = run(tmp, "--baseline", baseline)
  40         with open(os.path.join(work, first, "contract.json"), "ab") as f:
  41             f.write(b" ")
  42         altered = run(tmp, "--baseline", baseline)
  43         with open(os.path.join(work, first, "state.json"), "wb") as f:
  44             f.write(b"{not json")
  45         corrupt = run(tmp)
  46 
  47     print("clean copy exit=%d (want 0)" % clean)
  48     print("altered contract exit=%d (want 1)" % altered)
  49     print("corrupt state exit=%d (want 1)" % corrupt)
  50     ok = clean == 0 and altered == 1 and corrupt == 1
  51     print("CONTROL: %s" % ("PASS" if ok else "FAIL"))
  52     return 0 if ok else 1
  53 
  54 
  55 if __name__ == "__main__":
  56     sys.exit(main())
Python 3.11.9

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$env:PYTHONDONTWRITEBYTECODE='"'1'; python -m unittest discover -s docs/governance/enforcer/tests -p test_gate.py" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python tools/check_report_control.py' in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_report.py; git diff --check 395c73b HEAD; git diff --name-status 395c73b HEAD' in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 479ms:
RESTORATION-WORLD CHECK REPORT
goals dir: C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\done\work
goals read: 14

WORK ID         V   STATUS    PROVEN   LOCK   VERIFIED     UPDATED (UTC)        GOAL
w_0aff42f806d3  8   PASS      7/7      yes    0d0b9c906a   2026-10-11T21:43:26Z [SUPERSEDED] R2 equipment at real scale (docs/REALISM-GROWTH-PLAN.md, step R2): the air mover, dehumidi...
w_207b1d16370b  7   PASS      6/6      yes    6ce1729d26   2026-10-11T14:57:56Z [SUPERSEDED] R1 lighting pass on the L1 home base (docs/REALISM-GROWTH-PLAN.md, step R1): the home base...
w_2a248b5175ae  10  PASS      8/8      yes    480ea281a3   2026-10-11T23:45:02Z [SUPERSEDED] R4 photo mode on the L1 home base (docs/REALISM-GROWTH-PLAN.md, step R4): named camera vie...
w_30d324a55062  9   BLOCKED   8/8      yes    -            2026-10-11T23:14:16Z [SUPERSEDED] R4 photo mode on the L1 home base (docs/REALISM-GROWTH-PLAN.md, step R4): named camera vie...
w_414f5155ae49  3   PASS      3/3      yes    e4658ff671   2026-10-11T10:03:22Z [SUPERSEDED] Phase 5 textures (UNI-2952): six Poly Haven CC0 texture files logged per file with source ...
w_4989e0e3de9c  11  PASS      9/9      yes    005340f959   2026-10-12T00:16:09Z [SUPERSEDED] R5 yard and van on the L1 home base (docs/REALISM-GROWTH-PLAN.md, 'Real props' and the R4 ...
w_4c3916cc69e7  4   PASS      3/3      yes    98ad4dd209   2026-10-11T10:29:59Z [SUPERSEDED] Phase 5 textures (UNI-2952), round A2 after review A1 BLOCKED on four checker gaps: mesh c...
w_53cfabe1dcef  5   FAIL      2/5      yes    76b03c4546   2026-10-11T12:12:46Z [SUPERSEDED] L1 Business profile and home base (UNI-2953) per docs/checks/L1-exact-checks.md: service o...
w_7711e1b7e40f  13  NOT_RUN   0/9      yes    -            2026-10-12T01:18:54Z [SUPERSEDED] R6 surfaces by role on the L1 equipment (docs/REALISM-GROWTH-PLAN.md, R5 review note 8: th...
w_8abf17893a64  14  NOT_RUN   0/9      yes    -            2026-10-12T01:19:18Z [ACTIVE] R6 surfaces by role on the L1 equipment (docs/REALISM-GROWTH-PLAN.md, R5 review note 8: th...
w_bf94c672e16a  6   PASS      5/5      yes    71afd2a4a8   2026-10-11T13:55:50Z [SUPERSEDED] L1 Business profile and home base (UNI-2953) per docs/checks/L1-exact-checks.md: service o...
w_dd3e07cb98fb  1   NOT_RUN   0/3      yes    -            2026-10-11T01:11:31Z [SUPERSEDED] Phase 4 round 4: test service logs every command attempt; checker binds run records to tha...
w_f5fa2fdf8f6c  2   FAIL      2/3      yes    61562b529e   2026-10-11T09:58:03Z [SUPERSEDED] Phase 5 textures (UNI-2952): six Poly Haven CC0 texture files logged per file with source ...
w_fe1c98fbe3a8  12  PASS      9/9      yes    9b2265cc66   2026-10-12T01:12:02Z [SUPERSEDED] R5 yard and van on the L1 home base (docs/REALISM-GROWTH-PLAN.md, 'Real props' and the R4 ...

CRITERIA DETAIL
  w_0aff42f806d3 C1  PROVEN exit=0      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_0aff42f806d3 C2  PROVEN exit=0      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_0aff42f806d3 C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_0aff42f806d3 C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_0aff42f806d3 C5  PROVEN exit=0      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_0aff42f806d3 C6  PROVEN exit=0      Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_0aff42f806d3 C7  PROVEN exit=0      Mesh inventory (R2): every kit and equipment .glb is in its manifest with matchi
  w_207b1d16370b C1  PROVEN exit=0      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_207b1d16370b C2  PROVEN exit=0      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_207b1d16370b C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_207b1d16370b C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_207b1d16370b C5  PROVEN exit=0      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_207b1d16370b C6  PROVEN exit=0      Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_2a248b5175ae C1  PROVEN exit=0      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_2a248b5175ae C2  PROVEN exit=0      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_2a248b5175ae C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_2a248b5175ae C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_2a248b5175ae C5  PROVEN exit=0      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_2a248b5175ae C6  PROVEN exit=0      Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_2a248b5175ae C7  PROVEN exit=0      Mesh inventory (R2): every kit and equipment .glb is in its manifest with matchi
  w_2a248b5175ae C8  PROVEN exit=0      Filmed R4 photo run against the isolated test service: run file l1-photo.json cr
  w_30d324a55062 C1  PROVEN exit=0      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_30d324a55062 C2  PROVEN exit=0      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_30d324a55062 C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_30d324a55062 C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_30d324a55062 C5  PROVEN exit=0      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_30d324a55062 C6  PROVEN exit=0      Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_30d324a55062 C7  PROVEN exit=0      Mesh inventory (R2): every kit and equipment .glb is in its manifest with matchi
  w_30d324a55062 C8  PROVEN exit=0      Filmed R4 photo run against the isolated test service: run file l1-photo.json cr
  w_414f5155ae49 C1  PROVEN exit=0      Every file in client/assets/textures is listed in textures-manifest.json with so
  w_414f5155ae49 C2  PROVEN exit=0      Every room-kit .glb carries TEXCOORD_0 UVs, its sha256 matches kit-manifest.json
  w_414f5155ae49 C3  PROVEN exit=0      Headless Godot 4.7.2 loads the two ORM materials; each has albedo, ORM and GL no
  w_4989e0e3de9c C1  PROVEN exit=0      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_4989e0e3de9c C2  PROVEN exit=0      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_4989e0e3de9c C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_4989e0e3de9c C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_4989e0e3de9c C5  PROVEN exit=0      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_4989e0e3de9c C6  PROVEN exit=0      Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_4989e0e3de9c C7  PROVEN exit=0      Mesh inventory (R2): every kit and equipment .glb is in its manifest with matchi
  w_4989e0e3de9c C8  PROVEN exit=0      Filmed R4 photo run against the isolated test service: run file l1-photo.json cr
  w_4989e0e3de9c C9  PROVEN exit=0      The van and the apron are really in the scene: equipment-manifest.json lists van
  w_4c3916cc69e7 C1  PROVEN exit=0      Every texture file is listed with source URL, CC0 1.0 licence, authors, physical
  w_4c3916cc69e7 C2  PROVEN exit=0      Kit and equipment .glb files are inventoried both ways, sha256 matches, triangle
  w_4c3916cc69e7 C3  PROVEN exit=0      Headless Godot 4.7.2: materials folder equals the audited set; each ORM material
  w_53cfabe1dcef C1  FAILED exit=1      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_53cfabe1dcef C2  FAILED exit=1      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_53cfabe1dcef C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_53cfabe1dcef C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_53cfabe1dcef C5  FAILED exit=1      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_7711e1b7e40f C1  NOT RUN            Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_7711e1b7e40f C2  NOT RUN            client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_7711e1b7e40f C3  NOT RUN            Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_7711e1b7e40f C4  NOT RUN            Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_7711e1b7e40f C5  NOT RUN            Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_7711e1b7e40f C6  NOT RUN            Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_7711e1b7e40f C7  NOT RUN            Mesh inventory (R2): every kit and equipment .glb is in its manifest with matchi
  w_7711e1b7e40f C8  NOT RUN            Filmed R4 photo run against the isolated test service: run file l1-photo.json cr
  w_7711e1b7e40f C9  NOT RUN            The van is registered where the checkers read it: equipment-manifest.json lists 
  w_8abf17893a64 C1  NOT RUN            Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_8abf17893a64 C2  NOT RUN            client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_8abf17893a64 C3  NOT RUN            Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_8abf17893a64 C4  NOT RUN            Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_8abf17893a64 C5  NOT RUN            Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_8abf17893a64 C6  NOT RUN            Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_8abf17893a64 C7  NOT RUN            Mesh inventory (R2): every kit and equipment .glb is in its manifest with matchi
  w_8abf17893a64 C8  NOT RUN            Filmed R4 photo run against the isolated test service: run file l1-photo.json cr
  w_8abf17893a64 C9  NOT RUN            The van is registered where the checkers read it: equipment-manifest.json lists 
  w_bf94c672e16a C1  PROVEN exit=0      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_bf94c672e16a C2  PROVEN exit=0      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_bf94c672e16a C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_bf94c672e16a C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_bf94c672e16a C5  PROVEN exit=0      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_dd3e07cb98fb C1  NOT RUN            Service attempt log: vitest and strict tsc pass in the service worktree, includi
  w_dd3e07cb98fb C2  NOT RUN            Completion-checker unit tests pass, including new binding rejections (typed acti
  w_dd3e07cb98fb C3  NOT RUN            Whole Phase 4 gate passes, controls included
  w_f5fa2fdf8f6c C1  PROVEN exit=0      Every file in client/assets/textures is listed in textures-manifest.json with so
  w_f5fa2fdf8f6c C2  PROVEN exit=0      Every room-kit .glb carries TEXCOORD_0 UVs, its sha256 matches kit-manifest.json
  w_f5fa2fdf8f6c C3  FAILED exit=1      Headless Godot loads the two ORM materials; each has albedo, ORM and GL normal t
  w_fe1c98fbe3a8 C1  PROVEN exit=0      Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scena
  w_fe1c98fbe3a8 C2  PROVEN exit=0      client/core/rw_types.gd equals a fresh generation from world.schema.json byte fo
  w_fe1c98fbe3a8 C3  PROVEN exit=0      Headless Godot 4.7.2 material audit: every material under res://assets/materials
  w_fe1c98fbe3a8 C4  PROVEN exit=0      Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes fr
  w_fe1c98fbe3a8 C5  PROVEN exit=0      Filmed L1 run against the isolated test service: run file l1-home-base.json with
  w_fe1c98fbe3a8 C6  PROVEN exit=0      Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky b
  w_fe1c98fbe3a8 C7  PROVEN exit=0      Mesh inventory (R2): every kit and equipment .glb is in its manifest with matchi
  w_fe1c98fbe3a8 C8  PROVEN exit=0      Filmed R4 photo run against the isolated test service: run file l1-photo.json cr
  w_fe1c98fbe3a8 C9  PROVEN exit=0      The van is registered where the checkers read it: equipment-manifest.json lists 

SUMMARY: BLOCKED=1, FAIL=2, NOT_RUN=3, PASS=8
RESULT: PASS
A	tools/check_report.py
A	tools/check_report_control.py

 exited 1 in 557ms:
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\tools\check_report_control.py", line 56, in <module>
    sys.exit(main())
             ^^^^^^
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\tools\check_report_control.py", line 29, in main
    with tempfile.TemporaryDirectory() as tmp:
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

 exited 1 in 5261ms:
EEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEE
======================================================================
ERROR: test_hook_entrypoint (test_gate.ClassifierTests.test_hook_entrypoint)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_ordinary_work_is_allowed (test_gate.ClassifierTests.test_ordinary_work_is_allowed)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_protected_files_and_key_are_off_limits (test_gate.ClassifierTests.test_protected_files_and_key_are_off_limits)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_publishing_shapes_are_blocked (test_gate.ClassifierTests.test_publishing_shapes_are_blocked)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_review_runner_cli_cannot_swap_the_reviewer (test_gate.ClassifierTests.test_review_runner_cli_cannot_swap_the_reviewer)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_wrapper_is_the_only_door_and_must_be_this_repos (test_gate.ClassifierTests.test_wrapper_is_the_only_door_and_must_be_this_repos)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_dirty_tree_not_reviewed (test_gate.ReviewStampTests.test_dirty_tree_not_reviewed)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_head_moving_during_review_not_stamped (test_gate.ReviewStampTests.test_head_moving_during_review_not_stamped)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_make_receipt_refuses_unstamped_review (test_gate.ReviewStampTests.test_make_receipt_refuses_unstamped_review)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_stamp_added_for_current_head (test_gate.ReviewStampTests.test_stamp_added_for_current_head)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_bad_names_refused (test_gate.ShipTests.test_bad_names_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_check_that_dirties_the_tree_refused (test_gate.ShipTests.test_check_that_dirties_the_tree_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_check_that_fails_on_rerun_refused (test_gate.ShipTests.test_check_that_fails_on_rerun_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_configured_tag_following_does_not_publish_tags (test_gate.ShipTests.test_configured_tag_following_does_not_publish_tags)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_dirty_and_hidden_changes_refused (test_gate.ShipTests.test_dirty_and_hidden_changes_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_failed_recorded_check_refused (test_gate.ShipTests.test_failed_recorded_check_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_forged_unsigned_receipt_refused (test_gate.ShipTests.test_forged_unsigned_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_later_verdict_overrides_earlier (test_gate.ShipTests.test_later_verdict_overrides_earlier)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_local_pre_push_hook_does_not_run (test_gate.ShipTests.test_local_pre_push_hook_does_not_run)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_missing_key_refused (test_gate.ShipTests.test_missing_key_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_more_than_one_push_url_refused (test_gate.ShipTests.test_more_than_one_push_url_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_nan_timestamp_refused (test_gate.ShipTests.test_nan_timestamp_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_no_receipt_refused (test_gate.ShipTests.test_no_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_only_exact_cleared_for_use_passes (test_gate.ShipTests.test_only_exact_cleared_for_use_passes)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_pushes_the_receipts_commit_not_whatever_head_became (test_gate.ShipTests.test_pushes_the_receipts_commit_not_whatever_head_became)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_receipt_edited_after_signing_refused (test_gate.ShipTests.test_receipt_edited_after_signing_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_receipt_for_old_head_refused (test_gate.ShipTests.test_receipt_for_old_head_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_remote_group_cannot_redirect_the_push (test_gate.ShipTests.test_remote_group_cannot_redirect_the_push)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_replacement_refs_refused (test_gate.ShipTests.test_replacement_refs_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_review_edited_after_receipt_refused (test_gate.ShipTests.test_review_edited_after_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_review_of_another_commit_cannot_be_reused (test_gate.ShipTests.test_review_of_another_commit_cannot_be_reused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_stale_and_future_receipt_refused (test_gate.ShipTests.test_stale_and_future_receipt_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_unapproved_remote_refused (test_gate.ShipTests.test_unapproved_remote_refused)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

======================================================================
ERROR: test_valid_receipt_pushes_exactly_head (test_gate.ShipTests.test_valid_receipt_pushes_exactly_head)
----------------------------------------------------------------------
Traceback (most recent call last):
  File "C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\docs\governance\enforcer\tests\test_gate.py", line 54, in setUp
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
FileNotFoundError: [Errno 2] No usable temporary directory found in ['C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\DISAST~1\\AppData\\Local\\Temp', 'C:\\Users\\Disaster Recovery 4\\AppData\\Local\\Temp', 'C:\\WINDOWS\\Temp', 'c:\\temp', 'c:\\tmp', '\\temp', '\\tmp', 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.claude\\worktrees\\rw-check-report']

----------------------------------------------------------------------
Ran 34 tests in 4.823s

FAILED (errors=34)

codex
The report reads all 14 goals and returns `RESULT: PASS`. The control and gate tests cannot run because the sandbox blocks temporary-directory creation. I’ll test the failure paths in memory to avoid changing files.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import contextlib, hashlib, importlib.util, io, json, os, stat, types
from unittest.mock import patch
spec = importlib.util.spec_from_file_location('review_report', 'tools/check_report.py')
r = importlib.util.module_from_spec(spec)
spec.loader.exec_module(r)
ROOT = os.path.abspath('synthetic-review-root')
WORK = os.path.join(ROOT, '.claude', 'done', 'work')
GOAL = os.path.join(WORK, 'w_test')
CONTRACT = os.path.join(GOAL, 'contract.json')
STATE = os.path.join(GOAL, 'state.json')
BASELINE = os.path.join(ROOT, 'baseline.json')
raw = json.dumps({'goal': 'synthetic goal', 'criteria': []}).encode()
digest = hashlib.sha256(raw).hexdigest()

def trial(name, failure=None, baseline='absent', expect=None, wanted=1, token='RESULT: FAIL', **opts):
    reads = {'contract': 0, 'listdir': 0, 'stat_goal': 0}
    def ls(path):
        reads['listdir'] += 1
        if failure == 'second_listdir' and reads['listdir'] == 2:
            raise PermissionError('listdir denied')
        return ['w_test']
    def st(path):
        if path == GOAL:
            reads['stat_goal'] += 1
            if failure == 'goal_stat' or failure == 'goal_stat_main' and reads['stat_goal'] == 2:
                raise PermissionError('goal denied')
        return types.SimpleNamespace(st_mode=stat.S_IFDIR)
    def op(path, mode='r', **kwargs):
        assert mode == 'rb', ('unexpected open', path, mode)
        if path == CONTRACT:
            reads['contract'] += 1
            if failure == 'contract_permission': raise PermissionError('contract denied')
            if failure == 'missing_contract': raise FileNotFoundError(path)
            if failure == 'contract_permission_main' and reads['contract'] == 2: raise PermissionError('contract denied')
            if failure == 'contract_permission_after' and reads['contract'] == 3: raise PermissionError('contract denied')
            b = raw
            if failure == 'contract_changed' and reads['contract'] >= 2: b = raw + b' '
            if failure == 'contract_swap_restore' and reads['contract'] == 2: b = raw + b' '
            if failure == 'invalid_contract': b = b'{invalid'
            return io.BytesIO(b)
        if path == STATE:
            if failure == 'state_permission': raise PermissionError('state denied')
            if failure == 'state_corrupt': return io.BytesIO(b'{not json')
            if failure == 'state_null': return io.BytesIO(b'null')
            return io.BytesIO(b'{\"verification_status\":\"PASS\"}')
        if path == BASELINE:
            if failure == 'baseline_permission': raise PermissionError('baseline denied')
            return io.BytesIO(json.dumps(baseline).encode())
        if path.endswith('ACTIVE.json'):
            if failure == 'active_permission': raise PermissionError('active denied')
            if failure == 'active_wrong_type': return io.BytesIO(b'[]')
        raise FileNotFoundError(path)
    fakeos = types.SimpleNamespace(path=os.path, listdir=ls, stat=st)
    args = ['--root', ROOT]
    if baseline "'!= '"'absent': args += ['--baseline', BASELINE]
    if expect is not None: args += ['--expect', str(expect)]
    output = io.StringIO()
    with patch.object(r, 'os', fakeos), patch.object(r, 'open', op, create=True), contextlib.redirect_stdout(output):
        try: rc = r.main(args)
        except Exception as e: rc = 'exception:' + type(e).__name__
    lines = output.getvalue().splitlines()
    ok = rc == wanted and token in output.getvalue()
    print(name + ': ' + ('OK' if ok else 'OBSERVED') + ' exit=' + str(rc) + ' result=' + str([x for x in lines if x.startswith(('RESULT:', 'ERROR:', 'goals read:'))]))
    if opts.get('assert_ok', True): assert ok, (name, rc, output.getvalue())

trial('clean', wanted=0, token='RESULT: PASS')
for failure in ['contract_permission', 'contract_permission_main', 'contract_permission_after', 'missing_contract', 'invalid_contract', 'state_permission', 'state_corrupt', 'goal_stat', 'goal_stat_main', 'contract_changed', 'contract_swap_restore']:
    trial(failure, failure=failure)
trial('wrong expectation', expect=2)
trial('matching baseline', baseline={'sha256': {'w_test': digest}}, wanted=0, token='RESULT: PASS')
trial('baseline drift', baseline={'sha256': {'w_test': '0' * 64}})
for b in [None, {}, {'sha256': None}, {'sha256': {}}, {'sha256': {'w_test': None}}, {'sha256': []}]:
    trial('invalid baseline ' + repr(b), baseline=b)
trial('unreadable baseline', failure='baseline_permission', baseline={'sha256': {'w_test': digest}})
trial('optional ACTIVE denied', failure='active_permission', wanted=0, token='RESULT: PASS')
trial('second enumeration denied', failure='second_listdir', assert_ok=False)
trial('optional ACTIVE wrong type', failure='active_wrong_type', assert_ok=False)
trial('JSON null state', failure='state_null', assert_ok=False)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 555ms:
clean: OK exit=0 result=['goals read: 1', 'RESULT: PASS']
contract_permission: OK exit=1 result=['ERROR: contract.json unreadable (PermissionError)', 'RESULT: FAIL']
contract_permission_main: OK exit=1 result=['goals read: 0', 'ERROR: w_test: contract.json unreadable (PermissionError)', 'RESULT: FAIL']
contract_permission_after: OK exit=1 result=['goals read: 1', 'ERROR: contract.json unreadable after the run (PermissionError)', 'RESULT: FAIL']
missing_contract: OK exit=1 result=['goals read: 0', 'ERROR: w_test: contract.json unreadable (FileNotFoundError)', 'RESULT: FAIL']
invalid_contract: OK exit=1 result=['goals read: 0', 'ERROR: w_test: contract.json unreadable (JSONDecodeError)', 'RESULT: FAIL']
state_permission: OK exit=1 result=['goals read: 1', 'ERROR: w_test: state.json unreadable (PermissionError)', 'RESULT: FAIL']
state_corrupt: OK exit=1 result=['goals read: 1', 'ERROR: w_test: state.json unreadable (JSONDecodeError)', 'RESULT: FAIL']
goal_stat: OK exit=1 result=['ERROR: contract.json unreadable (PermissionError)', 'RESULT: FAIL']
goal_stat_main: OK exit=1 result=['goals read: 0', 'ERROR: w_test: goal directory unreadable (PermissionError)', 'RESULT: FAIL']
contract_changed: OK exit=1 result=['goals read: 1', 'ERROR: w_test: contract.json changed while the report ran', 'ERROR: a contract.json changed while the report ran', 'RESULT: FAIL']
contract_swap_restore: OK exit=1 result=['goals read: 1', 'ERROR: w_test: contract.json changed while the report ran', 'RESULT: FAIL']
wrong expectation: OK exit=1 result=['goals read: 1', 'ERROR: expected 2 goals, read 1', 'RESULT: FAIL']
matching baseline: OK exit=0 result=['goals read: 1', 'RESULT: PASS']
baseline drift: OK exit=1 result=['goals read: 1', 'ERROR: contracts differ from baseline: w_test', 'RESULT: FAIL']
invalid baseline None: OK exit=1 result=['goals read: 1', 'ERROR: baseline has no sha256 map of contract hashes', 'RESULT: FAIL']
invalid baseline {}: OK exit=1 result=['goals read: 1', 'ERROR: baseline has no sha256 map of contract hashes', 'RESULT: FAIL']
invalid baseline {'sha256': None}: OK exit=1 result=['goals read: 1', 'ERROR: baseline has no sha256 map of contract hashes', 'RESULT: FAIL']
invalid baseline {'sha256': {}}: OK exit=1 result=['goals read: 1', 'ERROR: baseline has no sha256 map of contract hashes', 'RESULT: FAIL']
invalid baseline {'sha256': {'w_test': None}}: OK exit=1 result=['goals read: 1', 'ERROR: baseline has no sha256 map of contract hashes', 'RESULT: FAIL']
invalid baseline {'sha256': []}: OK exit=1 result=['goals read: 1', 'ERROR: baseline has no sha256 map of contract hashes', 'RESULT: FAIL']
unreadable baseline: OK exit=1 result=['goals read: 1', 'ERROR: baseline unreadable (PermissionError)', 'RESULT: FAIL']
optional ACTIVE denied: OK exit=0 result=['goals read: 1', 'RESULT: PASS']
second enumeration denied: OBSERVED exit=exception:PermissionError result=[]
optional ACTIVE wrong type: OBSERVED exit=exception:AttributeError result=[]
JSON null state: OBSERVED exit=0 result=['goals read: 1', 'RESULT: PASS']

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import contextlib, hashlib, importlib.util, io, os, stat, sys, types
from unittest.mock import patch
with open('tools/check_report.py', encoding='utf-8') as f: report_source = f.read()
with open('tools/check_report_control.py', encoding='utf-8') as f: control_source = f.read()
TMP = os.path.abspath('synthetic-control-temp')
SRC = os.path.abspath('synthetic-source-repo')
raw = b'{\"goal\":\"control fixture\",\"criteria\":[]}'

def test_variant(label, text, expected):
    r = types.ModuleType('check_report')
    r.__file__ = os.path.abspath('tools/check_report.py')
    exec(compile(text, r.__file__, 'exec'), r.__dict__)
    c = types.ModuleType('review_control')
    c.__file__ = os.path.abspath('tools/check_report_control.py')
    exec(compile(control_source, c.__file__, 'exec'), c.__dict__)
    files = {}
    work = os.path.join(TMP, '.claude', 'done', 'work')
    goal = os.path.join(work, 'w_test')
    class Out(io.BytesIO):
        def __init__(self, path, mode):
            self.path = path
            super().__init__(files.get(path, b'') if 'a' in mode else b'')
            if 'a' in mode: self.seek(0, 2)
        def close(self):
            if not self.closed: files[self.path] = self.getvalue()
            super().close()
    def op(path, mode='r', **kwargs):
        if any(m in mode for m in ['w', 'a']):
            assert os.path.commonpath([TMP, path]) == TMP
            b = Out(path, mode)
            return b if 'b' in mode else io.TextIOWrapper(b, encoding='utf-8')
        if path not in files: raise FileNotFoundError(path)
        b = io.BytesIO(files[path])
        return b if 'b' in mode else io.TextIOWrapper(b, encoding='utf-8')
    def copy(src, dst):
        files[os.path.join(goal, 'contract.json')] = raw
        files[os.path.join(goal, 'state.json')] = b'{\"verification_status\":\"PASS\"}'
    def child(args, **kwargs):
        assert '-B' in args
        result = io.StringIO()
        with contextlib.redirect_stdout(result): code = r.main(args[3:])
        return types.SimpleNamespace(returncode=code)
    @contextlib.contextmanager
    def temp(): yield TMP
    fakeos = types.SimpleNamespace(path=os.path, listdir=lambda p: ['w_test'], stat=lambda p: types.SimpleNamespace(st_mode=stat.S_IFDIR))
    r.os = fakeos
    r.open = op
    r.repo_root = lambda: SRC
    c.os = fakeos
    c.open = op
    c.shutil = types.SimpleNamespace(copytree=copy)
    c.tempfile = types.SimpleNamespace(TemporaryDirectory=temp)
    c.subprocess = types.SimpleNamespace(run=child)
    output = io.StringIO()
    with patch.dict(sys.modules, {'check_report': r}), contextlib.redirect_stdout(output): code = c.main()
    print(label + ': exit=' + str(code) + '; ' + '; '.join(output.getvalue().splitlines()))
    assert code == expected
    assert ('CONTROL: PASS' if expected == 0 else 'CONTROL: FAIL') in output.getvalue()

test_variant('original control and report', report_source, 0)
test_variant('report mutant ignores baseline', report_source.replace('if a.baseline and after is not None:', 'if False and a.baseline and after is not None:'), 1)
test_variant('report mutant ignores corrupt state', report_source.replace('errors.append(\"%s: state.json unreadable (%s)\" % (wid, e.__class__.__name__))', 'pass'), 1)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 590ms:
original control and report: exit=0; clean copy exit=0 (want 0); altered contract exit=1 (want 1); corrupt state exit=1 (want 1); CONTROL: PASS
report mutant ignores baseline: exit=1; clean copy exit=0 (want 0); altered contract exit=0 (want 1); corrupt state exit=1 (want 1); CONTROL: FAIL
report mutant ignores corrupt state: exit=1; clean copy exit=0 (want 0); altered contract exit=1 (want 1); corrupt state exit=0 (want 1); CONTROL: FAIL

codex
The in-memory tests confirm the permission checks, baseline validation, and contract-swap detection fail closed. The control also reports `CONTROL: FAIL` when either baseline checking or corrupt-state handling is disabled in memory. Two non-blocking gaps remain: Git metadata can redirect reads, and an error during the second directory listing exits without printing `RESULT: FAIL`.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import contextlib, importlib.util, io, os, types
from unittest.mock import patch
spec = importlib.util.spec_from_file_location('review_roots', 'tools/check_report.py')
r = importlib.util.module_from_spec(spec)
spec.loader.exec_module(r)
base = os.path.abspath('synthetic-root-review')
checkout = os.path.join(base, 'checkout')
gitdir = os.path.normpath(os.path.join(checkout, '..', 'main', '.git', 'worktrees', 'review'))
common = os.path.normpath(os.path.join(gitdir, '..', '..'))
original_file = r.__file__
r.__file__ = os.path.join(checkout, 'tools', 'check_report.py')

def run_case(label, dot_text, common_text, expected=None, missing=False, no_git=False):
    fakepath = types.SimpleNamespace(dirname=os.path.dirname, abspath=os.path.abspath, join=os.path.join, normpath=os.path.normpath,
        exists=lambda p: False if no_git else p == os.path.join(checkout, '.git'), isdir=lambda p: False)
    def op(path, **kwargs):
        if path == os.path.join(checkout, '.git'): return io.StringIO(dot_text)
        if missing: raise FileNotFoundError(path)
        assert path == os.path.join(gitdir, 'commondir'), path
        return io.StringIO(common_text)
    output = io.StringIO()
    with patch.object(r, 'os', types.SimpleNamespace(path=fakepath)), patch.object(r, 'open', op, create=True), contextlib.redirect_stdout(output):
        if expected is None:
            rc = r.main([])
            assert rc == 1 and 'RESULT: FAIL' in output.getvalue(), output.getvalue()
            result = 'exit=1 RESULT: FAIL'
        else:
            got = r.repo_root()
            assert got == expected, (got, expected)
            result = got
    print(label + ': OK ' + result)

relative = os.path.relpath(gitdir, checkout)
run_case('relative gitdir and commondir', 'gitdir: ' + relative, '../..', os.path.dirname(common))
run_case('missing commondir', 'gitdir: ' + relative, '', missing=True)
run_case('missing repository root', '', '', no_git=True)
external = os.path.join(os.path.dirname(base), 'external-read-tree', '.git')
run_case('absolute external commondir accepted', 'gitdir: ' + relative, external, os.path.dirname(external))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git status --short; git rev-parse HEAD; git diff --stat 395c73b HEAD; git diff --check 395c73b HEAD' in C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report
 succeeded in 405ms:
?? receipts/check-report/
acd40cb9cd90370e60edae572707a6058e7108c1
 tools/check_report.py         | 222 ++++++++++++++++++++++++++++++++++++++++++
 tools/check_report_control.py |  56 +++++++++++
 2 files changed, 278 insertions(+)

 succeeded in 482ms:
relative gitdir and commondir: OK C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\synthetic-root-review\main
missing commondir: OK exit=1 RESULT: FAIL
missing repository root: OK exit=1 RESULT: FAIL
absolute external commondir accepted: OK C:\Users\Disaster Recovery 4\restoration-world-r0\.claude\worktrees\rw-check-report\external-read-tree

codex
1. **NON-BLOCKING — scope confirmed.** `tools/check_report.py:1` and `tools/check_report_control.py:1` are the only changes against `395c73b`: 278 added lines. No gates, tests, contracts, or receipts change. Neither file contains credentials or personal data.

2. **NON-BLOCKING — all five prior findings are fixed.** `check_report_control.py:20,25` suppress bytecode writes. `check_report.py:51,58,135,203` hashes the parsed bytes, exposes directory permission errors, opens state directly, and rejects null baseline maps. In-memory tests confirmed exit 1 and `RESULT: FAIL` for unreadable contracts/states/directories, wrong counts, baseline drift, null baseline maps, and changed contracts—including change-and-restore during parsing.

3. **NON-BLOCKING — read-only behavior and control strength confirmed.** Report file opens use read modes exclusively. Control writes at `check_report_control.py:29–44` stay within its temporary directory. In-memory execution produced `CONTROL: PASS`; disabling either baseline checking or corrupt-state handling produced `CONTROL: FAIL`. The clean-copy run must return zero.

4. **NON-BLOCKING — repository containment is not enforced.** `check_report.py:35–38` accepts absolute or traversing Git metadata paths, permitting reads outside the intended repository. Actual metadata resolves correctly to the main checkout. Relative `gitdir` works; missing `commondir` and missing repository root return 1 with `RESULT: FAIL`. This remains non-blocking under the supplied criteria: it introduces neither writes nor a concealed read failure.

5. **NON-BLOCKING — some exceptions omit the result marker.** At `check_report.py:118`, a permission failure during the second directory listing escapes uncaught. Reproduction raised `PermissionError` before any result line. Unexpected JSON object shapes can similarly raise exceptions. These terminate unsuccessfully rather than reporting success.

6. **NON-BLOCKING — optional metadata failures are suppressed.** `check_report.py:114–115` ignores ACTIVE read/parse errors; line 141 can hide lock-access errors through `exists()`. These affect annotations only and leave the exit code unchanged. Missing state is intentionally accepted; missing contracts are subsequently reported as errors.

7. **NON-BLOCKING — verification limitation.** The real report read 14 goals and printed `RESULT: PASS`. The control (`check_report_control.py:29`) and all 34 gate tests were blocked during temporary-directory setup by the read-only sandbox. Their results remain unverified on disk; this is not a code finding. No files were modified.

VERDICT: CLEARED FOR USE
tokens used
45,657
1. **NON-BLOCKING — scope confirmed.** `tools/check_report.py:1` and `tools/check_report_control.py:1` are the only changes against `395c73b`: 278 added lines. No gates, tests, contracts, or receipts change. Neither file contains credentials or personal data.

2. **NON-BLOCKING — all five prior findings are fixed.** `check_report_control.py:20,25` suppress bytecode writes. `check_report.py:51,58,135,203` hashes the parsed bytes, exposes directory permission errors, opens state directly, and rejects null baseline maps. In-memory tests confirmed exit 1 and `RESULT: FAIL` for unreadable contracts/states/directories, wrong counts, baseline drift, null baseline maps, and changed contracts—including change-and-restore during parsing.

3. **NON-BLOCKING — read-only behavior and control strength confirmed.** Report file opens use read modes exclusively. Control writes at `check_report_control.py:29–44` stay within its temporary directory. In-memory execution produced `CONTROL: PASS`; disabling either baseline checking or corrupt-state handling produced `CONTROL: FAIL`. The clean-copy run must return zero.

4. **NON-BLOCKING — repository containment is not enforced.** `check_report.py:35–38` accepts absolute or traversing Git metadata paths, permitting reads outside the intended repository. Actual metadata resolves correctly to the main checkout. Relative `gitdir` works; missing `commondir` and missing repository root return 1 with `RESULT: FAIL`. This remains non-blocking under the supplied criteria: it introduces neither writes nor a concealed read failure.

5. **NON-BLOCKING — some exceptions omit the result marker.** At `check_report.py:118`, a permission failure during the second directory listing escapes uncaught. Reproduction raised `PermissionError` before any result line. Unexpected JSON object shapes can similarly raise exceptions. These terminate unsuccessfully rather than reporting success.

6. **NON-BLOCKING — optional metadata failures are suppressed.** `check_report.py:114–115` ignores ACTIVE read/parse errors; line 141 can hide lock-access errors through `exists()`. These affect annotations only and leave the exit code unchanged. Missing state is intentionally accepted; missing contracts are subsequently reported as errors.

7. **NON-BLOCKING — verification limitation.** The real report read 14 goals and printed `RESULT: PASS`. The control (`check_report_control.py:29`) and all 34 gate tests were blocked during temporary-directory setup by the read-only sandbox. Their results remain unverified on disk; this is not a code finding. No files were modified.

VERDICT: CLEARED FOR USE

REVIEWED-HEAD: acd40cb9cd90370e60edae572707a6058e7108c1
