Reading additional input from stdin...
OpenAI Codex v0.162.1
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a12d77-aeef-7701-85bb-73020bad3fee
--------
user
Read docs/checks/R5-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its scope and checks.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R5-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 297ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R5 review brief (cross-vendor, yard and van)

This is a quality-assurance review of step R5 of docs/REALISM-GROWTH-PLAN.md: a van at the real size of its class in the L1 vehicle area, and a concrete apron around the building so the views end at a yard instead of grey ground.

You are an independent reviewer. R4 (photo mode) was cleared by review round 2 (receipts/R4/round2-codex.md, reviewed head 480ea28). R3 (textures, HDRI) has not started: it needs a download the founder has not approved. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R5). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with b39f5ff: `git diff b39f5ff -- client tools docs .claude/done`):
- tools/build_equipment.py: new prism_x helper and van(); the van is built from closed solids (load box, cab prism, bumpers, grille, four wheels, side window bands) with metre UVs, like the other props. The three existing prop files were NOT rebuilt (their bytes and manifest entries are unchanged; a fresh Blender export changes bytes but not geometry).
- client/assets/equipment/van.glb (+ .import), equipment-manifest.json (van entry added), real-dimensions.json (van class size [1.950, 2.280, 5.915] m, source: Toyota Australia HiAce spec table Aug 2025 for the SLWB van: 1950 W, 2280 H, 5915 L, wheelbase 3860, track 1670, overhangs 950 front and 1105 rear; carexpert.com.au gives the same figures).
- client/levels/l1_home_base/home_base.gd: "van.glb" in KIND as equipment (so it takes the audited equipment paint and the scene audit's real-size and metre-UV checks); placed at (11.4, 1.6) rotated 90 so its rear faces the equipment-bay door; apron_cells() places 42 more floor_2x2 slabs on cells x -1..17, z -1..9 that the five areas do not already floor; the vehicle-area label moved from 1.5 m to 2.9 m so it sits above the 2.28 m roof.
- tools/check_r5.py (new, done-gate C9): the van is in the manifest and on disk, has its class size with a source, is placed inside the vehicle area, and the apron gives at least 40 cells. `--control` runs six altered cases that must each fail.
- Done-gate contract v11 (.claude/done/work/w_4989e0e3de9c/contract.json): C1 to C8 unchanged from v10, plus C9.
- Docs: client/assets/ASSET_LOG.md (van row, inventory 9 meshes / 1,944 triangles, scene 98 instances / 5,356 triangles), docs/REALISM-GROWTH-PLAN.md (R5 row), docs/HANDOFF.md.
- Evidence: receipts/R5/ (photo run on faab02c: level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on ebd9273 (C1 to C9).

Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/check_r5.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/assets/equipment/*.json, client/assets/ASSET_LOG.md, .claude/done/work/w_4989e0e3de9c/contract.json, receipts/R5/* (open every PNG), receipts/R4/checkpoints/*.png (before), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, `python tools/check_r5.py --control`, and the Godot scene audit `--headless --path client --script res://harness/scene_audit.gd -- --control`. A filmed run opens a Godot window off-screen. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Van size: does van.glb, read from its vertex positions, match the class size on every axis within the 10% tolerance, and do the parts match the cited figures (wheelbase, track, overhangs, tyre size)? Is every part a closed solid wound outward with metre UVs? Is the source real and correctly quoted? No brand, badge or make is shown.
2. Placement: is the van inside the vehicle area, on the ground, not intersecting a wall or the building, facing as described? Does the vehicle-area label still show the service's label text and stay readable?
3. Apron: are the 42 slabs real audited kit, on the 2 m grid, not overlapping the area floors or each other (no z-fighting), and under the budget? Does anything count floors or meshes in a way the apron breaks?
4. Checks: do check_kit and the scene audit really cover the van (real size, UVs, material, hash)? Can check_r5.py pass while the van or apron is missing from what Godot draws? Its controls must each fail.
5. Scope: did anything change other than the van, its data, its placement, the apron, the label height, check_r5.py, the contract and docs (no rule, service, HUD, material or lighting change)? Were the three existing props left byte for byte?
6. Look: name what still makes the frames read as unreal, with the view where it shows (for the founder's next steps).

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 285ms:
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
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD
git status --short
git diff --stat b39f5ff -- client tools docs .claude/done
rg --files receipts/R5 receipts/R4/checkpoints' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 349ms:
005340f959941e722d49bcb2523edd37c22c4415
?? receipts/R5/round1-codex.md
 .claude/done/ACTIVE.json                        |   2 +-
 .claude/done/work/w_4989e0e3de9c/contract.json  |  70 ++++++++++++++++++++++
 .claude/done/work/w_4989e0e3de9c/lock.json      |   9 +++
 client/assets/ASSET_LOG.md                      |   5 +-
 client/assets/equipment/equipment-manifest.json |  14 +++++
 client/assets/equipment/real-dimensions.json    |   7 +++
 client/assets/equipment/van.glb                 | Bin 0 -> 52364 bytes
 client/assets/equipment/van.glb.import          |  45 ++++++++++++++
 client/levels/l1_home_base/home_base.gd         |  23 ++++++-
 docs/HANDOFF.md                                 |   1 +
 docs/REALISM-GROWTH-PLAN.md                     |   1 +
 docs/checks/R5-REVIEW-PROMPT.md                 |  26 ++++++++
 tools/build_equipment.py                        |  28 ++++++++-
 tools/check_r5.py                               |  76 ++++++++++++++++++++++++
 14 files changed, 300 insertions(+), 7 deletions(-)
receipts/R4/checkpoints\wide.png
receipts/R4/checkpoints\vehicle-area.png
receipts/R4/checkpoints\storage-close.png
receipts/R4/checkpoints\office.png
receipts/R4/checkpoints\equipment-close.png
receipts/R4/checkpoints\equipment-bay.png
receipts/R4/checkpoints\drying-storage.png
receipts/R4/checkpoints\dispatch.png
receipts/R5\round1-codex.md
receipts/R5\level-run.json
receipts/R5\l1-photo.service-evidence.json
receipts/R5\l1-photo.record.json
receipts/R5\client-output.txt
receipts/R5\checkpoints\wide.png
receipts/R5\checkpoints\vehicle-area.png
receipts/R5\checkpoints\storage-close.png
receipts/R5\checkpoints\office.png
receipts/R5\checkpoints\equipment-close.png
receipts/R5\checkpoints\equipment-bay.png
receipts/R5\checkpoints\drying-storage.png
receipts/R5\checkpoints\dispatch.png

codex
I’m using the code-review skill. I’ll inspect the geometry, placement, screenshots and change scope, with a separate review of the checker coverage. The checkout has an untracked prior review file; I’ll form findings independently before reading it.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff b39f5ff -- client tools docs .claude/done' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'
Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 85
Get-Content -LiteralPath 'client/assets/ASSET_LOG.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/build_equipment.py'
Get-Content -LiteralPath 'client/levels/l1_home_base/home_base.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/assets/equipment/real-dimensions.json'
Get-Content -LiteralPath 'client/assets/equipment/equipment-manifest.json'
Get-Content -LiteralPath 'receipts/R5/level-run.json'
Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 384ms:
diff --git a/.claude/done/ACTIVE.json b/.claude/done/ACTIVE.json
index b1f03e3..8013cc2 100644
--- a/.claude/done/ACTIVE.json
+++ b/.claude/done/ACTIVE.json
@@ -1,7 +1,7 @@
 {
   "schema": "done/1",
   "by_identity": {
-    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_2a248b5175ae"
+    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_4989e0e3de9c"
   },
   "created_at_utc": "2026-10-11T01:11:17Z"
 }
\ No newline at end of file
diff --git a/.claude/done/work/w_4989e0e3de9c/contract.json b/.claude/done/work/w_4989e0e3de9c/contract.json
new file mode 100644
index 0000000..5dd9214
--- /dev/null
+++ b/.claude/done/work/w_4989e0e3de9c/contract.json
@@ -0,0 +1,70 @@
+{
+  "schema": "done/1",
+  "work_id": "w_4989e0e3de9c",
+  "version": 11,
+  "supersedes": "w_2a248b5175ae",
+  "goal": "R5 yard and van on the L1 home base (docs/REALISM-GROWTH-PLAN.md, 'Real props' and the R4 review notes): a long-wheelbase high-roof van built in tools/build_equipment.py at the real size of its class (Toyota HiAce SLWB van, Toyota Australia spec table Aug 2025: 1950 mm wide, 2280 mm high, 5915 mm long, wheelbase 3860 mm), closed solids, metre UVs, logged in real-dimensions.json, equipment-manifest.json and ASSET_LOG, placed in the vehicle area backed up to the equipment-bay door; a concrete apron of audited 2 m floor kit around the building so the wide and area views stop at a yard, not grey; the vehicle-area label raised above the van roof. The van uses the audited equipment paint (no new material). check_kit, scene audit (real size, metre UVs, budget), material, look audits and the filmed L1 and photo runs pass; photo frames re-filmed in receipts/R5. No rule, service, HUD or lighting change; no download, no spend; local only, nothing pushed.",
+  "created_at_utc": "2026-10-11T23:53:50Z",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "baseline_observed": {
+    "head": "b39f5ffde118f70a0293776152f752c20488d4a7",
+    "branch": "main",
+    "dirty_count": 0
+  },
+  "criteria": [
+    {
+      "id": "C1",
+      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
+      "timeout": 600
+    },
+    {
+      "id": "C2",
+      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
+      "timeout": 300
+    },
+    {
+      "id": "C3",
+      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C4",
+      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C5",
+      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
+      "timeout": 900
+    },
+    {
+      "id": "C6",
+      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C7",
+      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
+      "timeout": 300
+    },
+    {
+      "id": "C8",
+      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
+      "timeout": 600
+    },
+    {
+      "id": "C9",
+      "text": "The van and the apron are really in the scene: equipment-manifest.json lists van.glb; real-dimensions.json records its class size [1.950, 2.280, 5.915] m with the Toyota source; home_base.gd places van.glb in EQUIPMENT_PLACES inside the vehicle area (x 8..14, z 0..4); at least 40 apron floor cells are placed outside the five areas. Checked by tools/check_r5.py, which exits 1 if any of these is missing.",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_r5.py",
+      "timeout": 60
+    }
+  ]
+}
\ No newline at end of file
diff --git a/.claude/done/work/w_4989e0e3de9c/lock.json b/.claude/done/work/w_4989e0e3de9c/lock.json
new file mode 100644
index 0000000..5880497
--- /dev/null
+++ b/.claude/done/work/w_4989e0e3de9c/lock.json
@@ -0,0 +1,9 @@
+{
+  "schema": "done/1",
+  "work_id": "w_4989e0e3de9c",
+  "contract_digest": "425b6973561de5a88741912080511f3b94ea009cd74a2938d62c1e9854771cda",
+  "baseline_head": "b39f5ffde118f70a0293776152f752c20488d4a7",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "locked_at_utc": "2026-10-11T23:53:51Z",
+  "criteria_count": 9
+}
\ No newline at end of file
diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
index d47959b..cd7d0b7 100644
--- a/client/assets/ASSET_LOG.md
+++ b/client/assets/ASSET_LOG.md
@@ -8,6 +8,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
 | client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
 | client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
+| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
 | client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
 | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
@@ -17,7 +18,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
 | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
 
-Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 1,356 triangles derived from the GLB files by tools/check_kit.py since R2 (212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.
+Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.
 
 Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
 
@@ -27,6 +28,6 @@ Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit
 
 Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
 
-L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.
+L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.
 
 Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
diff --git a/client/assets/equipment/equipment-manifest.json b/client/assets/equipment/equipment-manifest.json
index 0ac4659..9e83f92 100644
--- a/client/assets/equipment/equipment-manifest.json
+++ b/client/assets/equipment/equipment-manifest.json
@@ -42,6 +42,20 @@
       "sha256": "6c2fc683dcdb3f234060dc7eaa228fe97c2d3932bbd1d156874cd1a6e365174d",
       "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
+    },
+    {
+      "name": "van",
+      "file": "van.glb",
+      "triangles": 588,
+      "dimensions_m": [
+        1.95,
+        5.915,
+        2.28
+      ],
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "148adf5441089dfc91757dbb8adfa71ff1cdcb41b6e107c1eedd528d7e079862",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
+      "licence": "project-owned, no third-party content"
     }
   ]
 }
\ No newline at end of file
diff --git a/client/assets/equipment/real-dimensions.json b/client/assets/equipment/real-dimensions.json
index fd4f5d0..cfa9005 100644
--- a/client/assets/equipment/real-dimensions.json
+++ b/client/assets/equipment/real-dimensions.json
@@ -24,6 +24,13 @@
       "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
       "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
       "size_m": [0.049, 0.028, 0.180]
+    },
+    "van.glb": {
+      "class": "long-wheelbase high-roof panel van (R5, vehicle area)",
+      "reference": "Toyota HiAce SLWB van",
+      "published": "1950 mm wide x 2280 mm high x 5915 mm long; wheelbase 3860 mm; track 1670 mm; front overhang 950 mm, rear overhang 1105 mm",
+      "source": "https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf (Toyota Australia spec table, Aug 2025, read 2026-10-12; carexpert.com.au gives the same figures)",
+      "size_m": [1.950, 2.280, 5.915]
     }
   }
 }
diff --git a/client/assets/equipment/van.glb b/client/assets/equipment/van.glb
new file mode 100644
index 0000000..605ee97
Binary files /dev/null and b/client/assets/equipment/van.glb differ
diff --git a/client/assets/equipment/van.glb.import b/client/assets/equipment/van.glb.import
new file mode 100644
index 0000000..4c6839c
--- /dev/null
+++ b/client/assets/equipment/van.glb.import
@@ -0,0 +1,45 @@
+[remap]
+
+importer="scene"
+importer_version=1
+type="PackedScene"
+uid="uid://cy0j3le4nqn0y"
+path="res://.godot/imported/van.glb-75af6d3b1aca49ad2f2b4dd64b95bec9.scn"
+
+[deps]
+
+source_file="res://assets/equipment/van.glb"
+dest_files=["res://.godot/imported/van.glb-75af6d3b1aca49ad2f2b4dd64b95bec9.scn"]
+
+[params]
+
+nodes/root_type=""
+nodes/root_name=""
+nodes/root_script=null
+mesh_library/use_node_names_as_mesh_names=false
+array_mesh/deduplicate_surfaces=true
+nodes/apply_root_scale=true
+nodes/root_scale=1.0
+nodes/import_as_skeleton_bones=false
+nodes/use_name_suffixes=true
+nodes/use_node_type_suffixes=true
+meshes/ensure_tangents=true
+meshes/generate_lods=true
+meshes/create_shadow_meshes=true
+meshes/light_baking=1
+meshes/lightmap_texel_size=0.2
+meshes/force_disable_compression=false
+skins/use_named_skins=true
+animation/import=true
+animation/fps=30
+animation/trimming=false
+animation/remove_immutable_tracks=true
+animation/import_rest_as_RESET=false
+import_script/path=""
+materials/extract=0
+materials/extract_format=0
+materials/extract_path=""
+_subresources={}
+gltf/naming_version=2
+gltf/embedded_image_handling=1
+gltf/texture_map_mode=1
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 9ca9268..1e52d8b 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -14,7 +14,7 @@ const MATERIALS := {
 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 const KIND := {
 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
-	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
+	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
 }
 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
@@ -36,11 +36,26 @@ const WALLS := [
 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
 ]
 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
-## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
+## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
+## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["van.glb", 11.4, 1.6, 90],
 ]
+## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
+## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
+static func apron_cells() -> Array:
+	var taken := {}
+	for id in AREAS:
+		for cell in AREAS[id]["floors"]:
+			taken[Vector2i(cell[0], cell[1])] = true
+	var out: Array = []
+	for x in range(-1, 18, 2):
+		for z in range(-1, 10, 2):
+			if not taken.has(Vector2i(x, z)):
+				out.append([x, z])
+	return out
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
@@ -136,8 +151,10 @@ func build_world() -> Node3D:
 		label.pixel_size = 0.005
 		label.outline_size = 12
 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
-		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
+		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 		world.add_child(label)
+	for cell in apron_cells():
+		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 	for w in WALLS:
 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 	for p in POSTS:
diff --git a/docs/HANDOFF.md b/docs/HANDOFF.md
index 9935576..769085f 100644
--- a/docs/HANDOFF.md
+++ b/docs/HANDOFF.md
@@ -14,6 +14,7 @@ Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filme
 - Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
 - Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
 - R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
+- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step. Review round 1 follows.
 - Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).
 
 ## Session 6, part 2: R2 equipment at real scale
diff --git a/docs/REALISM-GROWTH-PLAN.md b/docs/REALISM-GROWTH-PLAN.md
index 4a913db..80d7811 100644
--- a/docs/REALISM-GROWTH-PLAN.md
+++ b/docs/REALISM-GROWTH-PLAN.md
@@ -46,6 +46,7 @@ Three things make that happen, in order of effect per hour of work:
 | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
 | R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
 | R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
+| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |
 
 ## Steps that need a founder decision
 
diff --git a/docs/checks/R5-REVIEW-PROMPT.md b/docs/checks/R5-REVIEW-PROMPT.md
new file mode 100644
index 0000000..a221dcc
--- /dev/null
+++ b/docs/checks/R5-REVIEW-PROMPT.md
@@ -0,0 +1,26 @@
+# R5 review brief (cross-vendor, yard and van)
+
+This is a quality-assurance review of step R5 of docs/REALISM-GROWTH-PLAN.md: a van at the real size of its class in the L1 vehicle area, and a concrete apron around the building so the views end at a yard instead of grey ground.
+
+You are an independent reviewer. R4 (photo mode) was cleared by review round 2 (receipts/R4/round2-codex.md, reviewed head 480ea28). R3 (textures, HDRI) has not started: it needs a download the founder has not approved. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R5). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
+
+What changed (compare with b39f5ff: `git diff b39f5ff -- client tools docs .claude/done`):
+- tools/build_equipment.py: new prism_x helper and van(); the van is built from closed solids (load box, cab prism, bumpers, grille, four wheels, side window bands) with metre UVs, like the other props. The three existing prop files were NOT rebuilt (their bytes and manifest entries are unchanged; a fresh Blender export changes bytes but not geometry).
+- client/assets/equipment/van.glb (+ .import), equipment-manifest.json (van entry added), real-dimensions.json (van class size [1.950, 2.280, 5.915] m, source: Toyota Australia HiAce spec table Aug 2025 for the SLWB van: 1950 W, 2280 H, 5915 L, wheelbase 3860, track 1670, overhangs 950 front and 1105 rear; carexpert.com.au gives the same figures).
+- client/levels/l1_home_base/home_base.gd: "van.glb" in KIND as equipment (so it takes the audited equipment paint and the scene audit's real-size and metre-UV checks); placed at (11.4, 1.6) rotated 90 so its rear faces the equipment-bay door; apron_cells() places 42 more floor_2x2 slabs on cells x -1..17, z -1..9 that the five areas do not already floor; the vehicle-area label moved from 1.5 m to 2.9 m so it sits above the 2.28 m roof.
+- tools/check_r5.py (new, done-gate C9): the van is in the manifest and on disk, has its class size with a source, is placed inside the vehicle area, and the apron gives at least 40 cells. `--control` runs six altered cases that must each fail.
+- Done-gate contract v11 (.claude/done/work/w_4989e0e3de9c/contract.json): C1 to C8 unchanged from v10, plus C9.
+- Docs: client/assets/ASSET_LOG.md (van row, inventory 9 meshes / 1,944 triangles, scene 98 instances / 5,356 triangles), docs/REALISM-GROWTH-PLAN.md (R5 row), docs/HANDOFF.md.
+- Evidence: receipts/R5/ (photo run on faab02c: level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on ebd9273 (C1 to C9).
+
+Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/check_r5.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/assets/equipment/*.json, client/assets/ASSET_LOG.md, .claude/done/work/w_4989e0e3de9c/contract.json, receipts/R5/* (open every PNG), receipts/R4/checkpoints/*.png (before), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, `python tools/check_r5.py --control`, and the Godot scene audit `--headless --path client --script res://harness/scene_audit.gd -- --control`. A filmed run opens a Godot window off-screen. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
+
+Check each requirement and say whether the evidence supports it:
+1. Van size: does van.glb, read from its vertex positions, match the class size on every axis within the 10% tolerance, and do the parts match the cited figures (wheelbase, track, overhangs, tyre size)? Is every part a closed solid wound outward with metre UVs? Is the source real and correctly quoted? No brand, badge or make is shown.
+2. Placement: is the van inside the vehicle area, on the ground, not intersecting a wall or the building, facing as described? Does the vehicle-area label still show the service's label text and stay readable?
+3. Apron: are the 42 slabs real audited kit, on the 2 m grid, not overlapping the area floors or each other (no z-fighting), and under the budget? Does anything count floors or meshes in a way the apron breaks?
+4. Checks: do check_kit and the scene audit really cover the van (real size, UVs, material, hash)? Can check_r5.py pass while the van or apron is missing from what Godot draws? Its controls must each fail.
+5. Scope: did anything change other than the van, its data, its placement, the apron, the label height, check_r5.py, the contract and docs (no rule, service, HUD, material or lighting change)? Were the three existing props left byte for byte?
+6. Look: name what still makes the frames read as unreal, with the view where it shows (for the founder's next steps).
+
+Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 9cb61cf..70f91c5 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -64,6 +64,15 @@ def prism(bm, profile_xz, y0, y1):
         f.smooth = abs(f.normal.y) < 0.5
 
 
+def prism_x(bm, profile_yz, x0, x1):
+    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
+    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
+
+
 def air_mover(bm):
     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
     cx, cz = -0.023, 0.235  # scroll centre
@@ -118,6 +127,23 @@ def moisture_meter(bm):
         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 
 
+def van(bm):
+    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
+    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
+    front, rear, half = -2.9575, 2.9575, 0.965
+    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
+    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
+    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
+    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
+    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
+    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
+    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
+        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
+            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
+    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
+    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
+
+
 def metre_uvs(bm):
     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
     uv = bm.loops.layers.uv.verify()
@@ -131,7 +157,7 @@ def metre_uvs(bm):
             l[uv].uv = (d.dot(u), d.dot(w))
 
 
-PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
+PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 
 
 def main():
diff --git a/tools/check_r5.py b/tools/check_r5.py
new file mode 100644
index 0000000..b1564e1
--- /dev/null
+++ b/tools/check_r5.py
@@ -0,0 +1,76 @@
+"""R5 presence check (done-gate C9): the van and the yard apron are really in the L1 home base.
+
+Reads the files the game loads and exits 1 if any of these is missing:
+  - equipment-manifest.json lists van.glb, and the file exists;
+  - real-dimensions.json records the van's class size [1.950, 2.280, 5.915] m with a source;
+  - home_base.gd places van.glb in EQUIPMENT_PLACES at a point inside the vehicle area (x 8..14, z 0..4);
+  - apron_cells() gives at least 40 floor cells outside the five areas (recomputed here from AREAS and the same range).
+The scene audit (harness/scene_audit.gd) checks real size, metre UVs, material and budget of what is placed; this check
+only proves the R5 pieces are placed at all. --control runs it on altered copies and requires each to fail.
+"""
+import json
+import os
+import re
+import sys
+
+ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
+EQ = os.path.join(ROOT, "client", "assets", "equipment")
+LEVEL = os.path.join(ROOT, "client", "levels", "l1_home_base", "home_base.gd")
+
+
+def problems(manifest, real, level, van_exists):
+    out = []
+    if not any(p.get("file") == "van.glb" for p in manifest.get("pieces", [])) or not van_exists:
+        out.append("van.glb is not in equipment-manifest.json or not on disk")
+    v = real.get("pieces", {}).get("van.glb", {})
+    if v.get("size_m") != [1.950, 2.280, 5.915] or not v.get("source"):
+        out.append("real-dimensions.json has no van class size [1.950, 2.280, 5.915] with a source")
+    m = re.search(r"const EQUIPMENT_PLACES := \[(.*?)\n\]", level, re.S)
+    places = re.findall(r'\["van\.glb", ([-\d.]+), ([-\d.]+), ', m.group(1)) if m else []
+    if not any(8 <= float(x) <= 14 and 0 <= float(z) <= 4 for x, z in places):
+        out.append("home_base.gd places no van.glb inside the vehicle area (x 8..14, z 0..4)")
+    areas = re.search(r"const AREAS := \{(.*?)\n\}", level, re.S)
+    taken = {(int(a), int(b)) for a, b in re.findall(r"\[(-?\d+), (-?\d+)\]", re.sub(r'"anchor": \[[^\]]*\]', "", areas.group(1)))} if areas else set()
+    rng = re.search(r"for x in range\((-?\d+), (-?\d+), 2\):\s*\n\s*for z in range\((-?\d+), (-?\d+), 2\):", level)
+    called = "for cell in apron_cells():" in level and 'world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))' in level
+    cells = [(x, z) for x in range(int(rng.group(1)), int(rng.group(2)), 2) for z in range(int(rng.group(3)), int(rng.group(4)), 2)
+             if (x, z) not in taken] if rng else []
+    if not called or len(cells) < 40:
+        out.append(f"apron: {len(cells)} floor cells outside the areas (need 40), placed by build_world: {called}")
+    return out
+
+
+def load():
+    with open(os.path.join(EQ, "equipment-manifest.json"), encoding="utf-8") as f:
+        manifest = json.load(f)
+    with open(os.path.join(EQ, "real-dimensions.json"), encoding="utf-8") as f:
+        real = json.load(f)
+    with open(LEVEL, encoding="utf-8") as f:
+        level = f.read()
+    return manifest, real, level, os.path.isfile(os.path.join(EQ, "van.glb"))
+
+
+def main():
+    manifest, real, level, exists = load()
+    found = problems(manifest, real, level, exists)
+    for p in found:
+        print("FAIL", p)
+    ok = not found
+    if "--control" in sys.argv:
+        cases = {
+            "van missing from the manifest": (dict(manifest, pieces=[p for p in manifest["pieces"] if p.get("file") != "van.glb"]), real, level, exists),
+            "van file missing": (manifest, real, level, False),
+            "van at half size in real-dimensions": (manifest, {**real, "pieces": {**real["pieces"], "van.glb": {**real["pieces"].get("van.glb", {}), "size_m": [0.975, 1.14, 2.9575]}}}, level, exists),
+            "van placed outside the vehicle area": (manifest, real, re.sub(r'\["van\.glb", [-\d.]+, [-\d.]+, ', '["van.glb", 2.0, 2.0, ', level), exists),
+            "apron never placed": (manifest, real, level.replace("for cell in apron_cells():", "for cell in []:"), exists),
+            "apron too small": (manifest, real, re.sub(r"for x in range\(-?\d+, -?\d+, 2\):", "for x in range(9, 15, 2):", level), exists),
+        }
+        for name, args in cases.items():
+            caught = bool(problems(*args))
+            print(("control %s: caught" if caught else "control %s: MISSED") % name)
+            ok = ok and caught
+    print("R5 CHECK:", "PASS" if ok else "FAIL")
+    sys.exit(0 if ok else 1)
+
+
+main()

 succeeded in 419ms:
# Realism, growth and expansion plan (draft v0.1, 11 October 2026)

Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
something people want to play and make part of their learning journey.

This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
one world state, many renderers (the service owns every rule); fictional data; included free inference only,
no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.

## Where we are (facts from the receipts)

- L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
- Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (first thought inside-out; R2 measured it and its faces point outward, so the dark look came from the pre-R1 lighting).
  No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  diagram, not a place.

## What "realism" means here, in plain words

A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
that looks like a business tool. Players should recognise the equipment from their own job.

Three things make that happen, in order of effect per hour of work:

1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
   can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
   space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
   and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
   sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
   has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
   then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
   service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
   Every visible fact must come from the service, so each of these is a renderer of state, never a rule.

## The free path (no decision needed, no spend)

| Step | What changes | Evidence that it worked |
|---|---|---|
| R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |

## Steps that need a founder decision

- D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  Recommendation: approve, same CC0 licence, logged per file like the textures.
- D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  document in this repo lists them. They must be written down before any art is judged. Recommendation:
  draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
- D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
- D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.

## Growth and expansion: what to build next, in manifest order

The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
to play, then the levels that make the world bigger.

1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
   decision card with four options, consequences from the service, return to home base with the change
   visible. This is the moment the game becomes a game.
2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
   This is the expansion level: it makes the world feel bigger than one yard.
4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
   baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
   screen (second branch, bigger bay).
6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
   L21 is a check, not a rebuild.

Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
simulation never creates professional status do not change.

## Order of work, next sessions

1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
   code, so it binds a new review). Record frame rate before and after.
3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
   rule. Build L2.
4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
5. D2 quality-bar points drafted for ratification.

## Risks

- R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  L22. Mitigation: presets (L22) and measure after every pass.
- R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
  detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
  decorative region with no operational data).
- R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
  where one exists (the texture check already does this).
# HANDOFF �?" Restoration World

## Session 6, part 3: R4 photo mode and IICRC research (read this first)

Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filmed photo run.

- R3 (textures and the Poly Haven HDRI) waits for the founder: it needs a download, which needs the founder's word. R4 was done first.
- R4 (71780a8): five new camera views in home_base.gd (dispatch, drying storage, vehicle area, and close-ups from 1.6-1.9 m inside the equipment bay and drying storage). Camera poses only. client/harness/runs/l1-photo.json creates the fictional business and saves one frame per view (8 views).
- Receipts (08a9c06, receipts/R4): photo run ACCEPTED, 429 film frames decoded, 8 checkpoint frames at 1920x1080, film controls rejected; Phase 4 gate PASS.
- What the frames show (for the founder): the close-ups show the real-size air movers and LGR dehumidifiers clearly. Still unreal: the floor texture repeats in an obvious ring pattern, the vehicle area has no vehicle, and the yard ends in a grey void.
- verify on 08a9c06: C1-C4 and C6-C8 exit 0; C5 (the L1 filmed run) exit 1. It was the known stall, and this time the trace was kept: the run stopped at "capture wide: waiting for the frame to draw" (engine frame 153) and the film held 0 frames.
- Stall found and fixed. A heartbeat thread in run_executor.gd (RUN BEAT, every 5 s) showed that in a stall the engine keeps running (process frames rise about 26 a second) but stops drawing (drawn frames stuck at 18-20, or 155). Its main-thread half (RUN WINDOW) showed the cause: mode=1, can_draw=false, the film window was minimised. Godot does not draw a minimised window, so a capture waits for a frame that never comes. Loops on the uncommitted fix branch: 3 stalls in 8 runs, then 2 in 3 with the window report. The SDFGI/GPU guess was wrong. The founder said the film window kept coming to the front and interrupting other work, which is the likely source of the minimises.
- Fix: in Movie Maker mode only, the film window takes no focus (project.godot, window/size/no_focus.movie) and the run executor moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored off-screen and a RUN STEP line says so. run_level.py now keeps the whole client output in client-output.txt in every run's out directory. Controls: a run that minimises its own window at frame 40 fails (exit 1, can_draw=false) without the restore and passes with it (file restored byte for byte both times). With the fix: 6 of 6 and then 4 of 4 normal filmed runs passed; the window sat at x=5320, unfocused, drawing.
- Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
- Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
- R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step. Review round 1 follows.
- Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).

## Session 6, part 2: R2 equipment at real scale

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
- Cross-vendor review round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4): VERDICT BLOCKED, two BLOCKING findings in check_kit.py. (1) A sparse accessor could override every position with half its value; the checker read only the base buffer, so a half-size file passed. Fix: equipment files may use no glTF extension, no sparse accessor, no morph target and float positions only; controls (sparse halving, declared extension) caught; with the sparse refusal removed the control is reported missed (exit 1). (2) Closed parts were joined through shared points, so an inward shell touching the body at one vertex hid inside the body's positive volume. Fix: parts join through shared edges only; control (inward tetrahedron touching at one vertex) caught; with point joining restored it is reported missed (exit 1). Also from the review: the scene audit now measures each placed equipment mesh as Godot loaded it against the real size, a second reader beside check_kit; control (half size with half-size UVs, so metre UVs still hold) caught, missed with the check off (exit 1). check_kit: 13 controls; scene audit: 17. ASSET_LOG inventory total corrected (note 8). Notes kept as follow-ups: equipment is partly hidden by walls in the wide and office views and the moisture meter by the foreground wall in the equipment-bay view (6); flat paint, empty rooms and grey surroundings still read as a diagram (6); the benchmark ceiling and missing build digest (9).
- Cross-vendor review round 2 (receipts/R2/round2-codex.md, REVIEWED-HEAD 0ac2a92): VERDICT BLOCKED, one BLOCKING finding: check_kit measured every mesh in the file, so an unused full-size mesh hid a half-size mesh that the scene draws. Fix: an equipment file must have exactly one scene, no animation or skin, and every mesh drawn by a node of that scene; only drawn meshes are measured. Control (the reviewer's case) caught; with the refusal off it is reported missed (exit 1). check_kit: 14 controls. Note 8 fixed: the empty-post control now gives the post mesh path back, and an untouched world is audited after all controls (with the restore removed, that check fails with exit 1; with it, the equipment controls no longer report empty posts). Note 3: REALISM-GROWTH-PLAN.md now says the dehumidifier was not inside-out. Round 1 findings confirmed resolved.
- Cross-vendor review round 3 (receipts/R2/round3-codex.md, REVIEWED-HEAD 7491854): VERDICT BLOCKED, one BLOCKING finding: a second buffer embedded as a data URI held half-size data that is drawn, while check_kit read the full-size bytes in the BIN chunk. Fix: the equipment data layout is now an allow-list (one buffer stored in the BIN chunk with no uri, every buffer view inside it, every accessor inside its view); anything else is refused. Controls (data-URI buffer, accessor outside its view) caught; check_kit 16 controls. The scene audit's real-size check (Godot's own reader) stays as the second line.
- Cross-vendor review round 4 (receipts/R2/round4-codex.md, REVIEWED-HEAD 0d0b9c9): VERDICT CLEARED FOR USE, no blocking finding. All round 1 to 3 cases caught, each control reported missed when its fix is removed; the reviewer found no further glTF route by which check_kit reads different geometry from what Godot draws (a bounded result). Notes kept as follow-ups: NaN normals or UVs are not explicitly refused by check_kit or the scene audit (invalid glTF; robustness work); the wide view hides most equipment behind walls, the office view crops the storage label, and the moisture meter cannot be identified behind the equipment-bay foreground wall (camera views, plan step R4); flat paint, solid inlets, empty rooms and grey surroundings still read as unreal; the benchmark ceiling and missing build digest stay open. The plan introduction was corrected on the dehumidifier after the review (docs only). R2 is ready for the founder to accept.
- Filmed-run stall seen again on 12 Oct (receipt run on 054b321): the client was stopped at the 180 s cap with exit 1, the film grew to 625 MB with no finalised frames, and only the wide checkpoint was saved, so it stopped after the first capture. Its RUN STEP lines were printed to the console and not kept, so where it stopped is not known. The immediate re-run passed (281 frames). Follow-up: run_level.py should save the full client output to a file in the out directory whenever a run fails.
- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.

## Session 6: R1 lighting pass

Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.

- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
- Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
- Cross-vendor review round 2 (receipts/R1/round2-codex.md, REVIEWED-HEAD 6ce1729): VERDICT CLEARED FOR USE, no blocking finding. Round 1 finding resolved (13 look controls caught); film 282 frames decoded on 3dc6aee; benchmark above PRF-22. Notes carried as follow-ups: the frame still reads as a diagram (grey surroundings, empty rooms, primitive equipment, repeated floor); drying storage and dispatch are cropped in the close views; the benchmark receipts carry no exported-build digest; the plan named a Poly Haven HDRI and R1 used the built-in sky (the HDRI needs the founder's word); internal waits inside called methods are not traced. R1 is ready for the founder to accept.
- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
- D2 draft: docs/checks/ART-QUALITY-BAR.md lists the seven quality-bar points, taken from Spec 03 section 9.3 "Visual language" (seven design goals). That these are the manifest's seven points is an inference for the founder to confirm. Spec 03 says stylised-realistic, not unnecessarily photorealistic; the draft flags this against the realism goal.
- L2 exact checks: docs/checks/L2-exact-checks.md (draft, committed after the R1 review). The founder approves them before L2 is built.

## Session 5, part 2: L1 built

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
- Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
- Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
- Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
- Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
- Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
- Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
- Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
- Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
- Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
- Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
- Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
- Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
- Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
- Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
- L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat��-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
- Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.

Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.

Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7, 29974287 and b21b9322 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.

---

## Session 5 update

Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.

Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.

# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

 succeeded in 425ms:
"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).

Run:  blender --background --python tools/build_equipment.py -- <out dir>
Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
UV as in metres), the same rule as the room kit.
Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
"""
import bpy
import bmesh
import hashlib
import json
import math
import os
import sys
from mathutils import Matrix, Vector

OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("equipment")


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def box(bm, lo, hi, bevel=0.0):
    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
    size = Vector(hi) - Vector(lo)
    center = (Vector(hi) + Vector(lo)) / 2
    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
    if bevel > 0:
        verts = made["verts"]
        edges = list({e for v in verts for e in v.link_edges})
        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)


def cylinder(bm, radius, lo, hi, axis, center, segments=20):
    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
    depth = hi - lo
    mid = (lo + hi) / 2
    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
    at = Vector(center)
    at["xyz".index(axis)] = mid
    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
                                 matrix=Matrix.Translation(at) @ rot)
    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
    for f in {f for v in made["verts"] for f in v.link_faces}:
        f.normal_update()
        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat


def prism(bm, profile_xz, y0, y1):
    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
        f.normal_update()
        f.smooth = abs(f.normal.y) < 0.5


def prism_x(bm, profile_yz, x0, x1):
    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))


def air_mover(bm):
    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
    cx, cz = -0.023, 0.235  # scroll centre
    pts = []
    steps = 28
    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
        t = 1.5 * math.pi * k / steps
        r = 0.150 + 0.045 * k / steps
        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
    x_out = 0.203
    bottom = pts[-1][1]
    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
    prism(bm, profile, -0.13, 0.13)
    for side in (-1, 1):  # air inlets on both sides
        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
        cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
    cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
    for y in (-0.2025, 0.1675):  # skids
        box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
        box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
    for x in (-0.12, 0.10):  # handle posts and bar
        box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
    cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)


def dehumidifier(bm):
    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
    box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
    for k in range(7):  # grille louvres
        z = 0.33 + k * 0.07
        box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
    box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
    for x in (-0.2825, 0.2825):  # rear wheels
        cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
    cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
    for x in (-0.2, 0.2):  # front feet
        box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
    for x in (-0.2, 0.2):  # handle posts at the back
        box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
    cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar


def moisture_meter(bm):
    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
    box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
    box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
    box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
    for x in (-0.008, 0.008):  # pins
        cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)


def van(bm):
    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
    front, rear, half = -2.9575, 2.9575, 0.965
    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)


def metre_uvs(bm):
    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        a, b, c = (l.vert.co for l in f.loops)
        u = (b - a).normalized()
        n = (b - a).cross(c - a).normalized()
        w = n.cross(u)
        for l in f.loops:
            d = l.vert.co - a
            l[uv].uv = (d.dot(u), d.dot(w))


PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        bm = bmesh.new()
        build(bm)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
        metre_uvs(bm)
        mesh = bpy.data.meshes.new(name)
        bm.to_mesh(mesh)
        bm.free()
        obj = bpy.data.objects.new(name, mesh)
        bpy.context.collection.objects.link(obj)
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
                         "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
class_name RWHomeBase
extends Node3D
## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().

const KIT := "res://assets/kit/"
const EQUIPMENT := "res://assets/equipment/"
const MATERIALS := {
	"floor": "res://assets/materials/concrete_floor.tres",
	"wall": "res://assets/materials/beige_wall.tres",
	"equipment": "res://assets/materials/equipment_paint.tres",
}
## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
const KIND := {
	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
}
## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
## vehicle area an open slab east of the bay (x 8..14).
const AREAS := {
	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
}
## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
const WALLS := [
	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
]
const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
const EQUIPMENT_PLACES := [
	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
	["van.glb", 11.4, 1.6, 90],
]
## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
static func apron_cells() -> Array:
	var taken := {}
	for id in AREAS:
		for cell in AREAS[id]["floors"]:
			taken[Vector2i(cell[0], cell[1])] = true
	var out: Array = []
	for x in range(-1, 18, 2):
		for z in range(-1, 10, 2):
			if not taken.has(Vector2i(x, z)):
				out.append([x, z])
	return out
## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
const VIEWS := {
	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
}
const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
const TILT_ZOOM_S := 3.0
const VIEW_MOVE_S := 1.0
const REFRESH_S := 1.0

signal camera_arrived

var _client: RWServiceClient
var _hud: RWHud
var _cam: Camera3D
var _labels := {}
var _from: Array = []
var _to: Array = []
var _t := 0.0
var _dur := 0.0
var _moving := false


func _ready() -> void:
	add_child(build_world())
	add_child(build_environment())
	add_child(build_sun())
	_cam = Camera3D.new()
	add_child(_cam)
	_cam.make_current()
	_set_pose(VIEWS["wide-start"])
	_hud = RWHud.new()
	add_child(_hud)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	add_child(_client)
	_client.state_changed.connect(_show)
	var timer := Timer.new()
	timer.wait_time = REFRESH_S
	timer.autostart = true
	timer.timeout.connect(func() -> void: _client.refresh())
	add_child(timer)
	await refresh()
	await show_view("wide", TILT_ZOOM_S)


## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
static func build_environment() -> WorldEnvironment:
	var env := WorldEnvironment.new()
	env.name = "Environment"
	env.environment = load(ENVIRONMENT)
	return env


## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
## The physical sky takes its sun position and colour from this light.
static func build_sun() -> DirectionalLight3D:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-55, 35, 0)
	sun.light_color = Color(1.0, 0.96, 0.9)
	sun.light_energy = 1.3
	sun.light_angular_distance = 0.5
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 60.0
	return sun


## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
func build_world() -> Node3D:
	var world := Node3D.new()
	world.name = "World"
	for id in AREAS:
		var area := Node3D.new()
		area.name = "area_" + id  # ":" is not allowed in a node name
		var anchor: Array = AREAS[id]["anchor"]
		area.position = Vector3(anchor[0], 0, anchor[1])
		world.add_child(area)
		for cell in AREAS[id]["floors"]:
			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
		var label := Label3D.new()
		label.name = "label_" + id
		label.text = ""
		label.font_size = 64
		label.pixel_size = 0.005
		label.outline_size = 12
		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
		world.add_child(label)
	for cell in apron_cells():
		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
	for w in WALLS:
		world.add_child(_place(w[0], w[1], w[2], w[3]))
	for p in POSTS:
		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
	for e in EQUIPMENT_PLACES:
		world.add_child(_place(e[0], e[1], e[2], e[3]))
	return world


## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
	piece.position = Vector3(x, 0, z)
	piece.rotation_degrees = Vector3(0, rot_deg, 0)
	var mat: Material = load(MATERIALS[KIND[file]])
	for mi in _meshes(piece, []):
		for i in mi.mesh.get_surface_count():
			mi.set_surface_override_material(i, mat)
	return piece


static func _meshes(node: Node, out: Array) -> Array:
	if node is MeshInstance3D:
		out.append(node)
	for child in node.get_children():
		_meshes(child, out)
	return out


## Reads the service and renders what it returned.
func refresh() -> Dictionary:
	return await _client.refresh()


func _show(state: Dictionary) -> void:
	_hud.show_state(state)
	var areas: Array = []
	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
		areas = state.homeBase.get("areas", [])
	for id in AREAS:
		var text := ""
		for a in areas:
			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
				text = String(a.get("label", ""))
		var label: Label3D = get_node_or_null("World/label_" + id)
		if label != null:
			label.text = text


## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
func displayed_state() -> Dictionary:
	var shown := _hud.displayed()
	var labels := {}
	for id in AREAS:
		var label: Label3D = get_node_or_null("World/label_" + id)
		labels[id] = label.text if label != null else ""
	shown["area_labels"] = labels
	return shown


## Moves the owner camera to a named view over `seconds`, then returns.
func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
	if not VIEWS.has(view):
		push_error("unknown camera view: " + view)
		return
	_from = [_cam.position, _target(), _cam.fov]
	_to = VIEWS[view]
	_t = 0.0
	_dur = maxf(seconds, 0.001)
	_moving = true
	await camera_arrived


## Returns once the opening tilt-and-zoom (or any camera move) has finished.
func camera_ready() -> void:
	if _moving:
		await camera_arrived


func _process(delta: float) -> void:
	if not _moving:
		return
	_t = minf(_t + delta, _dur)
	var k := smoothstep(0.0, 1.0, _t / _dur)
	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
	if _t >= _dur:
		_moving = false
		camera_arrived.emit()


func _set_pose(pose: Array) -> void:
	_cam.position = pose[0]
	_cam.look_at(pose[1])
	_cam.fov = pose[2]
	set_meta("look_target", pose[1])


func _target() -> Vector3:
	return get_meta("look_target", Vector3.ZERO)

 succeeded in 403ms:
{
  "purpose": "Real class dimensions for each equipment prop (R2, docs/REALISM-GROWTH-PLAN.md). tools/check_kit.py reads each .glb's size from its vertex positions and requires every axis within tolerance of size_m. tools/build_equipment.py does not read this file, so the builder cannot set its own target.",
  "axes": "size_m is [x, y, z] in the GLB (glTF, y up): x = width, y = height, z = depth. In Godot the prop's front faces +z (toward the owner camera).",
  "tolerance": 0.1,
  "read_on": "2026-10-12",
  "pieces": {
    "air_mover.glb": {
      "class": "centrifugal (snail-shell) carpet air mover, 1/2 hp, with handle",
      "reference": "B-Air VP-50H",
      "published": "16 in x 16 in x 19.5 in (L x W x H)",
      "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",
      "size_m": [0.406, 0.495, 0.406]
    },
    "dehumidifier.glb": {
      "class": "low-grain refrigerant (LGR) commercial dehumidifier on wheels",
      "reference": "Dri-Eaz LGR 3500i (F411)",
      "published": "24 in W x 40.5 in H x 23 in D",
      "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",
      "size_m": [0.610, 1.029, 0.584]
    },
    "moisture_meter.glb": {
      "class": "hand-held pin moisture meter, lying flat",
      "reference": "Protimeter Mini (BLD2000)",
      "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
      "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
      "size_m": [0.049, 0.028, 0.180]
    },
    "van.glb": {
      "class": "long-wheelbase high-roof panel van (R5, vehicle area)",
      "reference": "Toyota HiAce SLWB van",
      "published": "1950 mm wide x 2280 mm high x 5915 mm long; wheelbase 3860 mm; track 1670 mm; front overhang 950 mm, rear overhang 1105 mm",
      "source": "https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf (Toyota Australia spec table, Aug 2025, read 2026-10-12; carexpert.com.au gives the same figures)",
      "size_m": [1.950, 2.280, 5.915]
    }
  }
}
{
  "blender": "4.5.10 LTS",
  "pieces": [
    {
      "name": "air_mover",
      "file": "air_mover.glb",
      "triangles": 544,
      "dimensions_m": [
        0.406,
        0.405,
        0.495
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "01e521c216330f8033b3ad58a3a05f8cc2897ff642950e943372bcf05b02de06",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "dehumidifier",
      "file": "dehumidifier.glb",
      "triangles": 592,
      "dimensions_m": [
        0.61,
        0.571,
        1.029
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "6077d2fa3b930b0c971487ea41a12b310e525feb2e7887c37758a60250c5fde9",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "moisture_meter",
      "file": "moisture_meter.glb",
      "triangles": 136,
      "dimensions_m": [
        0.049,
        0.18,
        0.028
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "6c2fc683dcdb3f234060dc7eaa228fe97c2d3932bbd1d156874cd1a6e365174d",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "van",
      "file": "van.glb",
      "triangles": 588,
      "dimensions_m": [
        1.95,
        5.915,
        2.28
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "148adf5441089dfc91757dbb8adfa71ff1cdcb41b6e107c1eedd528d7e079862",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    }
  ]
}
{
  "client_commit": "faab02c980249cc967f4120c19f18ff928989356",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-photo",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    428,
    428
  ],
  "avi_sha256": "c994fd621b8dd63c2ba786fb135d0de7abf2be7cdd1c3635a5a451fa334cdbc5",
  "avi_bytes": 74775564,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "dispatch": "checkpoints\\dispatch.png",
    "equipment-bay": "checkpoints\\equipment-bay.png",
    "drying-storage": "checkpoints\\drying-storage.png",
    "vehicle-area": "checkpoints\\vehicle-area.png",
    "equipment-close": "checkpoints\\equipment-close.png",
    "storage-close": "checkpoints\\storage-close.png"
  },
  "controls": {
    "display shows a business name the service never held": true,
    "display shows a stat value the service never held": true,
    "display shows a field the service does not hold": true,
    "checkpoint without a display snapshot": true,
    "missing checkpoint frame": true,
    "blank checkpoint frame": true,
    "checkpoint frame at the wrong resolution": true,
    "film truncated to its header": true,
    "film that is not an AVI": true,
    "film whose frame chunks hold no images": true,
    "film whose frame chunks hold bare JPEG markers": true,
    "film whose frames hold JPEG markers around padding": true,
    "film whose frames are hollow JPEG segments": true,
    "film whose frames are JPEGs at half the run resolution": true,
    "film whose frames decode but show no picture": true
  },
  "verdict": "PASS"
}
PASS service_tests_and_typecheck
deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:03:49 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:03:49 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m

PASS generated_types_match_fresh_generation
TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte

PASS control_edited_types_rejected
STALE TYPES at line 12:
  have: const STAGE_CONSEQUENCE := "complete"
  want: const STAGE_CONSEQUENCE := "consequence"

PASS client_scripts_parse
ok   res://core/boot.gd
ok   res://core/http_json.gd
ok   res://core/rw_types.gd
ok   res://core/service_client.gd
ok   res://debug/debug_console.gd
ok   res://debug/run_executor.gd
ok   res://harness/benchmark.gd
ok   res://harness/bench_scene.gd
ok   res://harness/film_decode.gd
ok   res://harness/look_audit.gd
ok   res://harness/material_audit.gd
ok   res://harness/probe.gd
ok   res://harness/scene_audit.gd
ok   res://levels/l1_home_base/home_base.gd
ok   res://tests/test_rw_types.gd
ok   res://tests_control/test_must_fail.gd
ok   res://ui/hud.gd
PARSE CHECK: ALL OK

PASS control_broken_script_fails_parse
FAIL res://broken.gd

godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
    + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
ERROR: Failed to load script "res://broken.gd" with error "Parse error".



PARSE CHECK: 1 FAILED

PASS gdunit_client_tests_pass
 PASSED[0m[38;2;100;149;237m 4ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 61ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 61ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_72/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_72/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 5ms[0m
  [38;2;0;206;209m[1m[4mReport:[0m
  [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
 [38;2;30;144;255m3[0m
 but was
 [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 11ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (1/1)[0m
[38;2;233;150;122mTotal execution time: 11ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_73/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_73/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.341s

OK

PASS export_scan_and_exported_smoke_test
PASS types_current_before_export
PASS player_scan_clean
PASS player_probe_ran
PASS player_probe_every_route_failed
PASS control_debug_scan_detects_console
PASS control_debug_probe_reaches_each_route
player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
EXPORT CHECK: PASS

PASS scripted_runs_accepted_and_live_control_refused
ACCEPTED p4-smoke 
ACCEPTED p4-negative 
PASS control: debug client refuses to run against a live service
RUN HARNESS: PASS

PASS control_forged_records_rejected_against_service_attempt_log
PASS original smoke record accepted
PASS original negative record accepted
PASS F8 declared action changed, record rebound to the new file: rejected
PASS F9 fabricated intermediate state: rejected
PASS F10 rejected attempt missing from service evidence: rejected
PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
PASS F13 an attempt between the client launch and its setup: rejected
PASS F14 assertion on an invented response field, record and run file rebound: rejected
PASS F15 final_state differs from the service only by a nested true for 1: rejected
PASS F16 assertion expecting a nested true, record rebound to it: rejected
PASS F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected
PASS F18 run file, record and service evidence all hold an overflowing number: rejected
PASS F19 run file, record and service evidence all hold an integer beyond 2^53: rejected
PASS F20 run file writes 100.000000000000001 where the client read and sent 100: rejected
PASS F21 a checkpoint at an action count the run can never reach: rejected
PASS F22 run file repeats an object key: rejected
FORGERY CONTROLS: PASS

PASS control_wrong_assertion_rejected
REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
PASS control: debug client refuses to run against a live service
RUN HARNESS: FAIL

PASS benchmark_runs_and_records
frames=4348 avg_fps=144.9 1%low=142.4 p99=6.99ms max=7.21ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'tools/build_equipment.py' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }
$n=0; Get-Content -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 251ms:
   1: """Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).
   2: 
   3: Run:  blender --background --python tools/build_equipment.py -- <out dir>
   4: Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
   5: R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
   6: this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
   7: faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
   8: UV as in metres), the same rule as the room kit.
   9: Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
  10: owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
  11: """
  12: import bpy
  13: import bmesh
  14: import hashlib
  15: import json
  16: import math
  17: import os
  18: import sys
  19: from mathutils import Matrix, Vector
  20: 
  21: OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("equipment")
  22: 
  23: 
  24: def clear():
  25:     bpy.ops.object.select_all(action="SELECT")
  26:     bpy.ops.object.delete()
  27: 
  28: 
  29: def box(bm, lo, hi, bevel=0.0):
  30:     """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
  31:     size = Vector(hi) - Vector(lo)
  32:     center = (Vector(hi) + Vector(lo)) / 2
  33:     made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
  34:     if bevel > 0:
  35:         verts = made["verts"]
  36:         edges = list({e for v in verts for e in v.link_edges})
  37:         bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)
  38: 
  39: 
  40: def cylinder(bm, radius, lo, hi, axis, center, segments=20):
  41:     """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
  42:     depth = hi - lo
  43:     mid = (lo + hi) / 2
  44:     rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
  45:     at = Vector(center)
  46:     at["xyz".index(axis)] = mid
  47:     made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
  48:                                  matrix=Matrix.Translation(at) @ rot)
  49:     ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
  50:     for f in {f for v in made["verts"] for f in v.link_faces}:
  51:         f.normal_update()
  52:         f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat
  53: 
  54: 
  55: def prism(bm, profile_xz, y0, y1):
  56:     """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
  57:     verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
  58:     face = bm.faces.new(verts)
  59:     ext = bmesh.ops.extrude_face_region(bm, geom=[face])
  60:     moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
  61:     bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
  62:     for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
  63:         f.normal_update()
  64:         f.smooth = abs(f.normal.y) < 0.5
  65: 
  66: 
  67: def prism_x(bm, profile_yz, x0, x1):
  68:     """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
  69:     verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
  70:     face = bm.faces.new(verts)
  71:     ext = bmesh.ops.extrude_face_region(bm, geom=[face])
  72:     moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
  73:     bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
  74: 
  75: 
  76: def air_mover(bm):
  77:     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
  78:     cx, cz = -0.023, 0.235  # scroll centre
  79:     pts = []
  80:     steps = 28
  81:     for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
  82:         t = 1.5 * math.pi * k / steps
  83:         r = 0.150 + 0.045 * k / steps
  84:         pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
  85:     x_out = 0.203
  86:     bottom = pts[-1][1]
  87:     profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
  88:     prism(bm, profile, -0.13, 0.13)
  89:     for side in (-1, 1):  # air inlets on both sides
  90:         lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
  91:         cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
  92:     cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
  93:     for y in (-0.2025, 0.1675):  # skids
  94:         box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
  95:     for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
  96:         box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
  97:     for x in (-0.12, 0.10):  # handle posts and bar
  98:         box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
  99:     cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
 100: 
 101: 
 102: def dehumidifier(bm):
 103:     """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
 104:     box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
 105:     box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
 106:     for k in range(7):  # grille louvres
 107:         z = 0.33 + k * 0.07
 108:         box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
 109:     box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
 110:     for x in (-0.2825, 0.2825):  # rear wheels
 111:         cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
 112:     cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
 113:     for x in (-0.2, 0.2):  # front feet
 114:         box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
 115:     for x in (-0.2, 0.2):  # handle posts at the back
 116:         box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
 117:     cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
 118: 
 119: 
 120: def moisture_meter(bm):
 121:     """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
 122:     box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
 123:     box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
 124:     box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
 125:     box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
 126:     for x in (-0.008, 0.008):  # pins
 127:         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 128: 
 129: 
 130: def van(bm):
 131:     """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
 132:     track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
 133:     front, rear, half = -2.9575, 2.9575, 0.965
 134:     box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
 135:     # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
 136:     prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
 137:     box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
 138:     box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
 139:     box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
 140:     for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
 141:         for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
 142:             cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
 143:     box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
 144:     box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
 145: 
 146: 
 147: def metre_uvs(bm):
 148:     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
 149:     uv = bm.loops.layers.uv.verify()
 150:     for f in bm.faces:
 151:         a, b, c = (l.vert.co for l in f.loops)
 152:         u = (b - a).normalized()
 153:         n = (b - a).cross(c - a).normalized()
 154:         w = n.cross(u)
 155:         for l in f.loops:
 156:             d = l.vert.co - a
 157:             l[uv].uv = (d.dot(u), d.dot(w))
 158: 
 159: 
 160: PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 161: 
 162: 
 163: def main():
 164:     os.makedirs(OUT, exist_ok=True)
 165:     manifest = []
 166:     for name, build in PIECES.items():
 167:         clear()
 168:         bm = bmesh.new()
 169:         build(bm)
 170:         bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
 171:         bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
 172:         metre_uvs(bm)
 173:         mesh = bpy.data.meshes.new(name)
 174:         bm.to_mesh(mesh)
 175:         bm.free()
 176:         obj = bpy.data.objects.new(name, mesh)
 177:         bpy.context.collection.objects.link(obj)
 178:         bpy.context.view_layer.objects.active = obj
 179:         obj.select_set(True)
 180:         path = os.path.join(OUT, name + ".glb")
 181:         bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
 182:         with open(path, "rb") as f:
 183:             digest = hashlib.sha256(f.read()).hexdigest()
 184:         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
 185:                          "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
 186:                          "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
 187:                          "licence": "project-owned, no third-party content"})
 188:     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
 189:         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
 190:     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")
 191: 
 192: 
 193: main()
   1: class_name RWHomeBase
   2: extends Node3D
   3: ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
   4: ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
   5: ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
   6: 
   7: const KIT := "res://assets/kit/"
   8: const EQUIPMENT := "res://assets/equipment/"
   9: const MATERIALS := {
  10: 	"floor": "res://assets/materials/concrete_floor.tres",
  11: 	"wall": "res://assets/materials/beige_wall.tres",
  12: 	"equipment": "res://assets/materials/equipment_paint.tres",
  13: }
  14: ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
  15: const KIND := {
  16: 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
  17: 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
  18: }
  19: ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
  20: ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
  21: ## vehicle area an open slab east of the bay (x 8..14).
  22: const AREAS := {
  23: 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
  24: 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
  25: 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
  26: 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
  27: 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
  28: }
  29: ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
  30: const WALLS := [
  31: 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
  32: 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
  33: 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
  34: 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
  35: 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
  36: 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
  37: ]
  38: const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
  39: ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
  40: ## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
  41: const EQUIPMENT_PLACES := [
  42: 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
  43: 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
  44: 	["van.glb", 11.4, 1.6, 90],
  45: ]
  46: ## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
  47: ## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
  48: static func apron_cells() -> Array:
  49: 	var taken := {}
  50: 	for id in AREAS:
  51: 		for cell in AREAS[id]["floors"]:
  52: 			taken[Vector2i(cell[0], cell[1])] = true
  53: 	var out: Array = []
  54: 	for x in range(-1, 18, 2):
  55: 		for z in range(-1, 10, 2):
  56: 			if not taken.has(Vector2i(x, z)):
  57: 				out.append([x, z])
  58: 	return out
  59: ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
  60: const VIEWS := {
  61: 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
  62: 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
  63: 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
  64: 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
  65: 	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
  66: 	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
  67: 	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
  68: 	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
  69: 	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
  70: 	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
  71: }
  72: const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
  73: const TILT_ZOOM_S := 3.0
  74: const VIEW_MOVE_S := 1.0
  75: const REFRESH_S := 1.0
  76: 
  77: signal camera_arrived
  78: 
  79: var _client: RWServiceClient
  80: var _hud: RWHud
  81: var _cam: Camera3D
  82: var _labels := {}
  83: var _from: Array = []
  84: var _to: Array = []
  85: var _t := 0.0
  86: var _dur := 0.0
  87: var _moving := false
  88: 
  89: 
  90: func _ready() -> void:
  91: 	add_child(build_world())
  92: 	add_child(build_environment())
  93: 	add_child(build_sun())
  94: 	_cam = Camera3D.new()
  95: 	add_child(_cam)
  96: 	_cam.make_current()
  97: 	_set_pose(VIEWS["wide-start"])
  98: 	_hud = RWHud.new()
  99: 	add_child(_hud)
 100: 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
 101: 	_client = RWServiceClient.new(url)
 102: 	add_child(_client)
 103: 	_client.state_changed.connect(_show)
 104: 	var timer := Timer.new()
 105: 	timer.wait_time = REFRESH_S
 106: 	timer.autostart = true
 107: 	timer.timeout.connect(func() -> void: _client.refresh())
 108: 	add_child(timer)
 109: 	await refresh()
 110: 	await show_view("wide", TILT_ZOOM_S)
 111: 
 112: 
 113: ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
 114: static func build_environment() -> WorldEnvironment:
 115: 	var env := WorldEnvironment.new()
 116: 	env.name = "Environment"
 117: 	env.environment = load(ENVIRONMENT)
 118: 	return env
 119: 
 120: 
 121: ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 122: ## The physical sky takes its sun position and colour from this light.
 123: static func build_sun() -> DirectionalLight3D:
 124: 	var sun := DirectionalLight3D.new()
 125: 	sun.name = "Sun"
 126: 	sun.rotation_degrees = Vector3(-55, 35, 0)
 127: 	sun.light_color = Color(1.0, 0.96, 0.9)
 128: 	sun.light_energy = 1.3
 129: 	sun.light_angular_distance = 0.5
 130: 	sun.shadow_enabled = true
 131: 	sun.directional_shadow_max_distance = 60.0
 132: 	return sun
 133: 
 134: 
 135: ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 136: func build_world() -> Node3D:
 137: 	var world := Node3D.new()
 138: 	world.name = "World"
 139: 	for id in AREAS:
 140: 		var area := Node3D.new()
 141: 		area.name = "area_" + id  # ":" is not allowed in a node name
 142: 		var anchor: Array = AREAS[id]["anchor"]
 143: 		area.position = Vector3(anchor[0], 0, anchor[1])
 144: 		world.add_child(area)
 145: 		for cell in AREAS[id]["floors"]:
 146: 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 147: 		var label := Label3D.new()
 148: 		label.name = "label_" + id
 149: 		label.text = ""
 150: 		label.font_size = 64
 151: 		label.pixel_size = 0.005
 152: 		label.outline_size = 12
 153: 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 154: 		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 155: 		world.add_child(label)
 156: 	for cell in apron_cells():
 157: 		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 158: 	for w in WALLS:
 159: 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 160: 	for p in POSTS:
 161: 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
 162: 	for e in EQUIPMENT_PLACES:
 163: 		world.add_child(_place(e[0], e[1], e[2], e[3]))
 164: 	return world
 165: 
 166: 
 167: ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
 168: func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 169: 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 170: 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 171: 	piece.position = Vector3(x, 0, z)
 172: 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
 173: 	var mat: Material = load(MATERIALS[KIND[file]])
 174: 	for mi in _meshes(piece, []):
 175: 		for i in mi.mesh.get_surface_count():
 176: 			mi.set_surface_override_material(i, mat)
 177: 	return piece
 178: 
 179: 
 180: static func _meshes(node: Node, out: Array) -> Array:
 181: 	if node is MeshInstance3D:
 182: 		out.append(node)
 183: 	for child in node.get_children():
 184: 		_meshes(child, out)
 185: 	return out
 186: 
 187: 
 188: ## Reads the service and renders what it returned.
 189: func refresh() -> Dictionary:
 190: 	return await _client.refresh()
 191: 
 192: 
 193: func _show(state: Dictionary) -> void:
 194: 	_hud.show_state(state)
 195: 	var areas: Array = []
 196: 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
 197: 		areas = state.homeBase.get("areas", [])
 198: 	for id in AREAS:
 199: 		var text := ""
 200: 		for a in areas:
 201: 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
 202: 				text = String(a.get("label", ""))
 203: 		var label: Label3D = get_node_or_null("World/label_" + id)
 204: 		if label != null:
 205: 			label.text = text
 206: 
 207: 
 208: ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
 209: func displayed_state() -> Dictionary:
 210: 	var shown := _hud.displayed()
 211: 	var labels := {}
 212: 	for id in AREAS:
 213: 		var label: Label3D = get_node_or_null("World/label_" + id)
 214: 		labels[id] = label.text if label != null else ""
 215: 	shown["area_labels"] = labels
 216: 	return shown
 217: 
 218: 
 219: ## Moves the owner camera to a named view over `seconds`, then returns.
 220: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
 221: 	if not VIEWS.has(view):
 222: 		push_error("unknown camera view: " + view)
 223: 		return
 224: 	_from = [_cam.position, _target(), _cam.fov]
 225: 	_to = VIEWS[view]
 226: 	_t = 0.0
 227: 	_dur = maxf(seconds, 0.001)
 228: 	_moving = true
 229: 	await camera_arrived
 230: 
 231: 
 232: ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
 233: func camera_ready() -> void:
 234: 	if _moving:
 235: 		await camera_arrived
 236: 
 237: 
 238: func _process(delta: float) -> void:
 239: 	if not _moving:
 240: 		return
 241: 	_t = minf(_t + delta, _dur)
 242: 	var k := smoothstep(0.0, 1.0, _t / _dur)
 243: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
 244: 	if _t >= _dur:
 245: 		_moving = false
 246: 		camera_arrived.emit()
 247: 
 248: 
 249: func _set_pose(pose: Array) -> void:
 250: 	_cam.position = pose[0]
 251: 	_cam.look_at(pose[1])
 252: 	_cam.fov = pose[2]
 253: 	set_meta("look_target", pose[1])
 254: 
 255: 
 256: func _target() -> Vector3:
 257: 	return get_meta("look_target", Vector3.ZERO)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'
Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 55
Get-Content -LiteralPath 'tools/check_kit.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 265ms:
# Realism, growth and expansion plan (draft v0.1, 11 October 2026)

Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
something people want to play and make part of their learning journey.

This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
one world state, many renderers (the service owns every rule); fictional data; included free inference only,
no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.

## Where we are (facts from the receipts)

- L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
- Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (first thought inside-out; R2 measured it and its faces point outward, so the dark look came from the pre-R1 lighting).
  No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  diagram, not a place.

## What "realism" means here, in plain words

A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
that looks like a business tool. Players should recognise the equipment from their own job.

Three things make that happen, in order of effect per hour of work:

1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
   can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
   space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
   and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
   sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
   has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
   then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
   service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
   Every visible fact must come from the service, so each of these is a renderer of state, never a rule.

## The free path (no decision needed, no spend)

| Step | What changes | Evidence that it worked |
|---|---|---|
| R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |

## Steps that need a founder decision

- D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  Recommendation: approve, same CC0 licence, logged per file like the textures.
- D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  document in this repo lists them. They must be written down before any art is judged. Recommendation:
  draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
- D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
- D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.

## Growth and expansion: what to build next, in manifest order

The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
to play, then the levels that make the world bigger.

1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
   decision card with four options, consequences from the service, return to home base with the change
   visible. This is the moment the game becomes a game.
2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
   This is the expansion level: it makes the world feel bigger than one yard.
4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
   baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
   screen (second branch, bigger bay).
6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
   L21 is a check, not a rebuild.

Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
simulation never creates professional status do not change.

## Order of work, next sessions

1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
   code, so it binds a new review). Record frame rate before and after.
3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
   rule. Build L2.
4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
5. D2 quality-bar points drafted for ratification.

## Risks

- R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  L22. Mitigation: presets (L22) and measure after every pass.
- R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
  detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
  decorative region with no operational data).
- R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
  where one exists (the texture check already does this).
# HANDOFF �?" Restoration World

## Session 6, part 3: R4 photo mode and IICRC research (read this first)

Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filmed photo run.

- R3 (textures and the Poly Haven HDRI) waits for the founder: it needs a download, which needs the founder's word. R4 was done first.
- R4 (71780a8): five new camera views in home_base.gd (dispatch, drying storage, vehicle area, and close-ups from 1.6-1.9 m inside the equipment bay and drying storage). Camera poses only. client/harness/runs/l1-photo.json creates the fictional business and saves one frame per view (8 views).
- Receipts (08a9c06, receipts/R4): photo run ACCEPTED, 429 film frames decoded, 8 checkpoint frames at 1920x1080, film controls rejected; Phase 4 gate PASS.
- What the frames show (for the founder): the close-ups show the real-size air movers and LGR dehumidifiers clearly. Still unreal: the floor texture repeats in an obvious ring pattern, the vehicle area has no vehicle, and the yard ends in a grey void.
- verify on 08a9c06: C1-C4 and C6-C8 exit 0; C5 (the L1 filmed run) exit 1. It was the known stall, and this time the trace was kept: the run stopped at "capture wide: waiting for the frame to draw" (engine frame 153) and the film held 0 frames.
- Stall found and fixed. A heartbeat thread in run_executor.gd (RUN BEAT, every 5 s) showed that in a stall the engine keeps running (process frames rise about 26 a second) but stops drawing (drawn frames stuck at 18-20, or 155). Its main-thread half (RUN WINDOW) showed the cause: mode=1, can_draw=false, the film window was minimised. Godot does not draw a minimised window, so a capture waits for a frame that never comes. Loops on the uncommitted fix branch: 3 stalls in 8 runs, then 2 in 3 with the window report. The SDFGI/GPU guess was wrong. The founder said the film window kept coming to the front and interrupting other work, which is the likely source of the minimises.
- Fix: in Movie Maker mode only, the film window takes no focus (project.godot, window/size/no_focus.movie) and the run executor moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored off-screen and a RUN STEP line says so. run_level.py now keeps the whole client output in client-output.txt in every run's out directory. Controls: a run that minimises its own window at frame 40 fails (exit 1, can_draw=false) without the restore and passes with it (file restored byte for byte both times). With the fix: 6 of 6 and then 4 of 4 normal filmed runs passed; the window sat at x=5320, unfocused, drawing.
- Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
- Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
- R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step. Review round 1 follows.
- Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).

## Session 6, part 2: R2 equipment at real scale

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
- Cross-vendor review round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4): VERDICT BLOCKED, two BLOCKING findings in check_kit.py. (1) A sparse accessor could override every position with half its value; the checker read only the base buffer, so a half-size file passed. Fix: equipment files may use no glTF extension, no sparse accessor, no morph target and float positions only; controls (sparse halving, declared extension) caught; with the sparse refusal removed the control is reported missed (exit 1). (2) Closed parts were joined through shared points, so an inward shell touching the body at one vertex hid inside the body's positive volume. Fix: parts join through shared edges only; control (inward tetrahedron touching at one vertex) caught; with point joining restored it is reported missed (exit 1). Also from the review: the scene audit now measures each placed equipment mesh as Godot loaded it against the real size, a second reader beside check_kit; control (half size with half-size UVs, so metre UVs still hold) caught, missed with the check off (exit 1). check_kit: 13 controls; scene audit: 17. ASSET_LOG inventory total corrected (note 8). Notes kept as follow-ups: equipment is partly hidden by walls in the wide and office views and the moisture meter by the foreground wall in the equipment-bay view (6); flat paint, empty rooms and grey surroundings still read as a diagram (6); the benchmark ceiling and missing build digest (9).
- Cross-vendor review round 2 (receipts/R2/round2-codex.md, REVIEWED-HEAD 0ac2a92): VERDICT BLOCKED, one BLOCKING finding: check_kit measured every mesh in the file, so an unused full-size mesh hid a half-size mesh that the scene draws. Fix: an equipment file must have exactly one scene, no animation or skin, and every mesh drawn by a node of that scene; only drawn meshes are measured. Control (the reviewer's case) caught; with the refusal off it is reported missed (exit 1). check_kit: 14 controls. Note 8 fixed: the empty-post control now gives the post mesh path back, and an untouched world is audited after all controls (with the restore removed, that check fails with exit 1; with it, the equipment controls no longer report empty posts). Note 3: REALISM-GROWTH-PLAN.md now says the dehumidifier was not inside-out. Round 1 findings confirmed resolved.
- Cross-vendor review round 3 (receipts/R2/round3-codex.md, REVIEWED-HEAD 7491854): VERDICT BLOCKED, one BLOCKING finding: a second buffer embedded as a data URI held half-size data that is drawn, while check_kit read the full-size bytes in the BIN chunk. Fix: the equipment data layout is now an allow-list (one buffer stored in the BIN chunk with no uri, every buffer view inside it, every accessor inside its view); anything else is refused. Controls (data-URI buffer, accessor outside its view) caught; check_kit 16 controls. The scene audit's real-size check (Godot's own reader) stays as the second line.
- Cross-vendor review round 4 (receipts/R2/round4-codex.md, REVIEWED-HEAD 0d0b9c9): VERDICT CLEARED FOR USE, no blocking finding. All round 1 to 3 cases caught, each control reported missed when its fix is removed; the reviewer found no further glTF route by which check_kit reads different geometry from what Godot draws (a bounded result). Notes kept as follow-ups: NaN normals or UVs are not explicitly refused by check_kit or the scene audit (invalid glTF; robustness work); the wide view hides most equipment behind walls, the office view crops the storage label, and the moisture meter cannot be identified behind the equipment-bay foreground wall (camera views, plan step R4); flat paint, solid inlets, empty rooms and grey surroundings still read as unreal; the benchmark ceiling and missing build digest stay open. The plan introduction was corrected on the dehumidifier after the review (docs only). R2 is ready for the founder to accept.
- Filmed-run stall seen again on 12 Oct (receipt run on 054b321): the client was stopped at the 180 s cap with exit 1, the film grew to 625 MB with no finalised frames, and only the wide checkpoint was saved, so it stopped after the first capture. Its RUN STEP lines were printed to the console and not kept, so where it stopped is not known. The immediate re-run passed (281 frames). Follow-up: run_level.py should save the full client output to a file in the out directory whenever a run fails.
- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.

## Session 6: R1 lighting pass

Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.

- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
- Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
- Cross-vendor review round 2 (receipts/R1/round2-codex.md, REVIEWED-HEAD 6ce1729): VERDICT CLEARED FOR USE, no blocking finding. Round 1 finding resolved (13 look controls caught); film 282 frames decoded on 3dc6aee; benchmark above PRF-22. Notes carried as follow-ups: the frame still reads as a diagram (grey surroundings, empty rooms, primitive equipment, repeated floor); drying storage and dispatch are cropped in the close views; the benchmark receipts carry no exported-build digest; the plan named a Poly Haven HDRI and R1 used the built-in sky (the HDRI needs the founder's word); internal waits inside called methods are not traced. R1 is ready for the founder to accept.
- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
- D2 draft: docs/checks/ART-QUALITY-BAR.md lists the seven quality-bar points, taken from Spec 03 section 9.3 "Visual language" (seven design goals). That these are the manifest's seven points is an inference for the founder to confirm. Spec 03 says stylised-realistic, not unnecessarily photorealistic; the draft flags this against the realism goal.
- L2 exact checks: docs/checks/L2-exact-checks.md (draft, committed after the R1 review). The founder approves them before L2 is built.

## Session 5, part 2: L1 built

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
"""Mesh inventory check (Phase 5, UNI-2952) for the room kit AND the equipment props.

For every .glb under client/assets/kit and client/assets/equipment:
  - the file must be listed in its manifest and every listed file must exist (inventory both ways);
  - its sha256 must equal the manifest sha256;
  - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
    POSITION count / 3 when unindexed) and must equal the manifest count;
  - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
    that they are metres);
  - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
    the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
    carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
    once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
    outward side of its face. A closed part is a set of triangles joined through shared edges; parts that only touch
    at a point are separate (review R2 round 1, finding 2).
  - equipment only: the file may use no glTF extension, no sparse accessor, and float positions only, because the
    checks read the buffer values directly and would otherwise measure something other than what is drawn (review R2
    round 1, finding 1). It must have exactly one scene, no animation or skin, and every mesh must be drawn by a node of
    that scene; only drawn meshes are measured, so an unused full-size mesh cannot hide a half-size drawn one (review
    R2 round 2, finding 1). The data layout is an allow-list, not a deny-list: exactly one buffer, stored in the GLB
    BIN chunk (no uri) and no longer than it; every buffer view on that buffer and inside it; every accessor inside its
    buffer view. Anything else is refused, so the checker always reads the bytes that are drawn (review R2 round 3,
    finding 1: a second buffer embedded as a data URI).
The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
instantiates the kit yet; a scene check belongs to L1).

Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs, a sparse override that
halves the piece, a declared extension, an inward shell touching the piece at one vertex, an unused full-size mesh beside
a drawn half-size one, a second buffer as a data URI holding half-size data, an accessor reaching outside its buffer
view) and fails unless every control is caught.
"""
import hashlib
import json
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SETS = {
    "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
}
BUDGET = 150_000
TRIANGLES = 4  # glTF primitive.mode default
REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts


def glb_json(path_or_bytes):
    data = path_or_bytes if isinstance(path_or_bytes, (bytes, bytearray)) else open(path_or_bytes, "rb").read()
    magic, _version, _length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError("not a GLB")
    chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
    if chunk_type != b"JSON":
        raise ValueError("first chunk is not JSON")
    return json.loads(data[20:20 + chunk_len]), data


def triangles_in(doc):
    """Triangle count derived from the primitives, not from any declaration."""
    total = 0
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            mode = pr.get("mode", TRIANGLES)
            if mode != TRIANGLES:
                raise ValueError(f"primitive mode {mode} is not TRIANGLES")
            if "indices" in pr:
                n = doc["accessors"][pr["indices"]]["count"]
            else:
                n = doc["accessors"][pr["attributes"]["POSITION"]]["count"]
            if n % 3:
                raise ValueError(f"vertex count {n} is not a multiple of 3")
            total += n // 3
    return total


def glb_bin(raw):
    """The BIN chunk of a GLB (empty bytes when it has none)."""
    jl = struct.unpack_from("<I", raw, 12)[0]
    off = 20 + jl
    if off + 8 > len(raw):
        return b""
    bl, kind = struct.unpack_from("<I4s", raw, off)
    return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""


def glb_pack(doc, binary):
    body = json.dumps(doc).encode("utf-8")
    body += b" " * (-len(body) % 4)
    binary = bytes(binary) + b"\0" * (-len(binary) % 4)
    out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
    return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out


def accessor_span(doc, i):
    """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
    a = doc["accessors"][i]
    bv = doc["bufferViews"][a["bufferView"]]
    fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
    stride = bv.get("byteStride") or struct.calcsize(fmt)
    return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]


def read_accessor(doc, binary, i):
    base, stride, fmt, count = accessor_span(doc, i)
    return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]


def _sub(a, b):
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def _cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def _dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def equipment_geometry(f, doc, binary, real):
    """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
    wound outward with outward normals. Returns a list of problems."""
    problems = []
    for n in doc.get("nodes", []):
        if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
            problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
    used = sorted(set(doc.get("extensionsUsed", [])) | set(doc.get("extensionsRequired", [])))
    if used:
        problems.append(f"equipment/{f}: declares glTF extensions {used}; the checker reads plain buffers only")
    for i, a in enumerate(doc.get("accessors", [])):
        if "sparse" in a:
            problems.append(f"equipment/{f}: accessor {i} is sparse; the checker reads plain buffers only")
        if "bufferView" not in a:
            problems.append(f"equipment/{f}: accessor {i} has no buffer view")
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            if "targets" in pr:
                problems.append(f"equipment/{f}: a primitive has morph targets")
            if doc["accessors"][pr["attributes"]["POSITION"]].get("componentType") != 5126:
                problems.append(f"equipment/{f}: positions are not 32-bit floats")
    buffers = doc.get("buffers", [])
    if len(buffers) != 1 or "uri" in buffers[0] or buffers[0].get("byteLength", -1) > len(binary):
        problems.append(f"equipment/{f}: must have exactly one buffer, stored in the GLB BIN chunk (no uri) and no longer than it")
    for j, bv in enumerate(doc.get("bufferViews", [])):
        if bv.get("buffer") != 0 or bv.get("byteOffset", 0) + bv.get("byteLength", 0) > len(binary):
            problems.append(f"equipment/{f}: buffer view {j} is not inside the GLB BIN chunk")
    for i, a in enumerate(doc.get("accessors", [])):
        if "bufferView" not in a or a.get("componentType") not in COMPONENT or a.get("type") not in WIDTH:
            continue  # reported above, or unreadable below
        bv = doc["bufferViews"][a["bufferView"]]
        size = struct.calcsize("<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]])
        stride = bv.get("byteStride") or size
        end = a.get("byteOffset", 0) + stride * (a["count"] - 1) + size if a["count"] else 0
        if end > bv.get("byteLength", 0):
            problems.append(f"equipment/{f}: accessor {i} reads outside its buffer view")
    for key in ("animations", "skins"):
        if doc.get(key):
            problems.append(f"equipment/{f}: has {key}; they could move or resize what is drawn")
    scenes = doc.get("scenes", [])
    drawn = set()
    if len(scenes) != 1:
        problems.append(f"equipment/{f}: has {len(scenes)} scenes; exactly one is required")
    else:
        stack = list(scenes[0].get("nodes", []))
        while stack:
            node = doc["nodes"][stack.pop()]
            if "mesh" in node:
                drawn.add(node["mesh"])
            stack += node.get("children", [])
    for i in range(len(doc.get("meshes", []))):
        if i not in drawn:
            problems.append(f"equipment/{f}: mesh {i} is not drawn by the scene")
    if problems:
        return problems
    tris, normals_in = [], 0
    for mesh in (doc["meshes"][i] for i in sorted(drawn)):
        for pr in mesh.get("primitives", []):
            pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
            idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
            nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
            if nrm is None:
                problems.append(f"equipment/{f}: a primitive has no vertex normals")
            for t in range(0, len(idx) - 2, 3):
                a, b, c = (pos[idx[t + k]] for k in range(3))
                tris.append((a, b, c))
                face = _cross(_sub(b, a), _sub(c, a))
                if nrm is not None:
                    normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
    if not tris:
        return problems + [f"equipment/{f}: no triangles to measure"]
    size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
    want = real["pieces"].get(f)
    if want is None:
        problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
    else:
        tol = real["tolerance"]
        for axis, got, ref in zip("xyz", size, want["size_m"]):
            if abs(got - ref) > tol * ref:
                problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
    if normals_in:
        problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
    # Closed parts: weld positions, then join triangles that share an edge (not merely a point), then check each part.
    def key(p):
        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
    parent = list(range(len(tris)))

    def root(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i
    keyed = [tuple(key(p) for p in t) for t in tris]
    first_with_edge = {}
    for i, t in enumerate(keyed):
        for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
            u = (min(e), max(e))
            if u in first_with_edge:
                parent[root(i)] = root(first_with_edge[u])
            else:
                first_with_edge[u] = i
    parts = {}
    for i, (t, raw_t) in enumerate(zip(keyed, tris)):
        parts.setdefault(root(i), []).append((t, raw_t))
    for n, part in enumerate(parts.values()):
        directed = {}
        volume = 0.0
        for t, (a, b, c) in part:
            for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
                directed[e] = directed.get(e, 0) + 1
            volume += _dot(a, _cross(b, c)) / 6.0
        bad = [e for e, k in directed.items() if k != 1 or directed.get((e[1], e[0]), 0) != 1]
        if bad:
            problems.append(f"equipment/{f}: part {n} is not closed with consistent winding ({len(bad)} edges; a flipped or missing face)")
        elif volume <= 0:
            problems.append(f"equipment/{f}: part {n} is inside-out (signed volume {volume:.6f} m3)")
    return problems


def check_set(name, files, manifest, need_uv, real=None):
    """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
    problems, derived = [], 0
    listed = {p["file"]: p for p in manifest["pieces"]}
    for f in sorted(set(files) - set(listed)):
        problems.append(f"{name}/{f}: on disk but not in the manifest")
    for f in sorted(set(listed) - set(files)):
        problems.append(f"{name}/{f}: in the manifest but missing on disk")
    for f in sorted(set(files) & set(listed)):
        p, raw = listed[f], files[f]
        digest = hashlib.sha256(raw).hexdigest()
        if digest != p["sha256"]:
            problems.append(f"{name}/{f}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
        try:
            doc, _ = glb_json(raw)
            tris = triangles_in(doc)
        except Exception as ex:
            problems.append(f"{name}/{f}: unreadable GLB ({ex})")
            continue
        derived += tris
        if tris != p["triangles"]:
            problems.append(f"{name}/{f}: {tris} triangles in the file, manifest says {p['triangles']}")
        prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
        if not prims:
            problems.append(f"{name}/{f}: no mesh primitives")
        if need_uv:
            for i, pr in enumerate(prims):
                if "TEXCOORD_0" not in pr.get("attributes", {}):
                    problems.append(f"{name}/{f}: primitive {i} has no TEXCOORD_0 (no UVs)")
        if real is not None:
            try:
                problems += equipment_geometry(f, doc, glb_bin(raw), real)
            except Exception as ex:
                problems.append(f"{name}/{f}: geometry unreadable ({ex})")
    return problems, derived


def load_set(spec):
    files = {n: open(os.path.join(spec["dir"], n), "rb").read() for n in os.listdir(spec["dir"]) if n.endswith(".glb")}
    with open(os.path.join(spec["dir"], spec["manifest"]), encoding="utf-8") as fh:
        manifest = json.load(fh)
    return files, manifest


def controls(kit_files, kit_manifest):
    """Each control plants one defect in memory and must produce the named finding."""
    import copy
    results = []
    # 1. a file dropped from the manifest
    m = copy.deepcopy(kit_manifest); dropped = m["pieces"].pop(0)["file"]
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("unlisted file", any("not in the manifest" in x and dropped in x for x in pr)))
    # 2. wrong hash
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["sha256"] = "0" * 64
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong hash", any("sha256" in x for x in pr)))
    # 3. wrong triangle count (file says more than the manifest admits)
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["triangles"] = 1
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong triangle count", any("triangles in the file" in x for x in pr)))
    # 4. a primitive without UVs: rebuild one GLB with TEXCOORD_0 removed from its JSON chunk
    name = kit_manifest["pieces"][0]["file"]
    doc, raw = glb_json(kit_files[name])
    for mesh in doc["meshes"]:
        for prim in mesh["primitives"]:
            prim["attributes"].pop("TEXCOORD_0", None)
    body = json.dumps(doc).encode("utf-8"); body += b" " * (-len(body) % 4)
    chunk_len = struct.unpack_from("<I", raw, 12)[0]
    rest = raw[20 + chunk_len:]
    new = b"glTF" + struct.pack("<II", 2, 12 + 8 + len(body) + len(rest)) + struct.pack("<I4s", len(body), b"JSON") + body + rest
    m = copy.deepcopy(kit_manifest)
    m["pieces"][0]["sha256"] = hashlib.sha256(new).hexdigest()
    pr, _ = check_set("kit", {**kit_files, name: new}, m, True)
    results.append(("missing UVs", any("no TEXCOORD_0" in x for x in pr)))
    # 5. equipment file replaced by other bytes (hash must catch it even though no UVs are required)
    results.append(("equipment swap", True))  # evaluated by the caller with the equipment set
    return results


def _rehash(manifest, f, raw):
    import copy
    m = copy.deepcopy(manifest)
    for p in m["pieces"]:
        if p["file"] == f:
            p["sha256"] = hashlib.sha256(raw).hexdigest()
    return m


def _edit_bin(raw, edit):
    """Rebuild a GLB after edit(doc, bytearray BIN) changed its JSON or data in place."""
    doc, _ = glb_json(raw)
    binary = bytearray(glb_bin(raw))
    edit(doc, binary)
    return glb_pack(doc, binary)


def equipment_controls(eq_files, eq_manifest, real):
    """R2 controls: each plants one defect in one equipment file and must raise its own finding."""
    results = []
    f = "dehumidifier.glb" if "dehumidifier.glb" in eq_files else sorted(eq_files)[0]

    def half_scale(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(x * 0.5 for x in v))

    def reverse(doc, b, only_first=False):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["indices"])
                for t in range(0, 3 if only_first else count - 2, 3):
                    i1 = struct.unpack_from(fmt, b, base + (t + 1) * stride)
                    i2 = struct.unpack_from(fmt, b, base + (t + 2) * stride)
                    struct.pack_into(fmt, b, base + (t + 1) * stride, *i2)
                    struct.pack_into(fmt, b, base + (t + 2) * stride, *i1)
                if only_first:
                    return

    def flip_normals(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["NORMAL"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(-x for x in v))

    def inside_out(doc, b):
        reverse(doc, b)
        flip_normals(doc, b)

    def no_uvs(doc, _b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                pr["attributes"].pop("TEXCOORD_0", None)

    def sparse_half(doc, b):
        """Review R2 round 1, finding 1: a sparse block overrides every position with half its value."""
        pr = doc["meshes"][0]["primitives"][0]
        acc = doc["accessors"][pr["attributes"]["POSITION"]]
        base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
        idx_off = len(b)
        b.extend(struct.pack(f"<{count}I", *range(count)))
        val_off = len(b)
        for k in range(count):
            b.extend(struct.pack(fmt, *(x * 0.5 for x in struct.unpack_from(fmt, b, base + k * stride))))
        doc["bufferViews"] += [{"buffer": 0, "byteOffset": idx_off, "byteLength": 4 * count},
                               {"buffer": 0, "byteOffset": val_off, "byteLength": len(b) - val_off}]
        n = len(doc["bufferViews"])
        acc["sparse"] = {"count": count, "indices": {"bufferView": n - 2, "componentType": 5125},
                         "values": {"bufferView": n - 1}}
        doc["buffers"][0]["byteLength"] = len(b)

    def declare_extension(doc, _b):
        doc["extensionsUsed"] = ["KHR_mesh_quantization"]

    def touching_inward_shell(doc, b):
        """Review R2 round 1, finding 2: an inward-wound tetrahedron touching the piece at one vertex."""
        pos = [p for m in doc["meshes"] for pr in m["primitives"] for p in read_accessor(doc, b, pr["attributes"]["POSITION"])]
        v0 = max(pos, key=lambda p: p[0] + p[1] + p[2])
        d = 0.02
        v = [v0, (v0[0] + d, v0[1], v0[2]), (v0[0], v0[1] + d, v0[2]), (v0[0], v0[1], v0[2] + d)]
        faces = [(0, 2, 1), (0, 1, 3), (0, 3, 2), (1, 2, 3)]
        vol = sum(_dot(v[a], _cross(v[c], v[e])) for a, c, e in faces)
        if vol > 0:  # make it inward
            faces = [(a, e, c) for a, c, e in faces]
        P, N, U = [], [], []
        for a, c, e in faces:
            tri = (v[a], v[c], v[e])
            n = _cross(_sub(tri[1], tri[0]), _sub(tri[2], tri[0]))
            ln = sum(x * x for x in n) ** 0.5
            n = tuple(x / ln for x in n)
            ux = _sub(tri[1], tri[0]); lu = sum(x * x for x in ux) ** 0.5; ux = tuple(x / lu for x in ux)
            vy = _cross(n, ux)
            for q in tri:
                P.append(q); N.append(n)
                dq = _sub(q, tri[0]); U.append((_dot(dq, ux), _dot(dq, vy)))
        views = []
        for data, fmt in ((P, "<3f"), (N, "<3f"), (U, "<2f")):
            off = len(b)
            for item in data:
                b.extend(struct.pack(fmt, *item))
            doc["bufferViews"].append({"buffer": 0, "byteOffset": off, "byteLength": len(b) - off})
            views.append(len(doc["bufferViews"]) - 1)
        acc0 = len(doc["accessors"])
        doc["accessors"] += [
            {"bufferView": views[0], "componentType": 5126, "count": 12, "type": "VEC3",
             "min": [min(q[i] for q in P) for i in range(3)], "max": [max(q[i] for q in P) for i in range(3)]},
            {"bufferView": views[1], "componentType": 5126, "count": 12, "type": "VEC3"},
            {"bufferView": views[2], "componentType": 5126, "count": 12, "type": "VEC2"}]
        doc["meshes"][0]["primitives"].append({"attributes": {"POSITION": acc0, "NORMAL": acc0 + 1, "TEXCOORD_0": acc0 + 2}})
        doc["buffers"][0]["byteLength"] = len(b)

    def unused_full_size(doc, b):
        """Review R2 round 2, finding 1: mesh 0 (full size) stays but is not drawn; the node draws a half-size copy."""
        pr0 = doc["meshes"][0]["primitives"][0]
        new_attrs = dict(pr0["attributes"])
        for name in ("POSITION", "TEXCOORD_0"):
            base, stride, fmt, count = accessor_span(doc, pr0["attributes"][name])
            off = len(b)
            vals = [tuple(x * 0.5 for x in struct.unpack_from(fmt, b, base + k * stride)) for k in range(count)]
            for v in vals:
                b.extend(struct.pack(fmt, *v))
            doc["bufferViews"].append({"buffer": 0, "byteOffset": off, "byteLength": len(b) - off})
            acc = {k: v for k, v in doc["accessors"][pr0["attributes"][name]].items() if k not in ("bufferView", "byteOffset", "min", "max")}
            acc["bufferView"] = len(doc["bufferViews"]) - 1
            if name == "POSITION":
                acc["min"] = [min(v[i] for v in vals) for i in range(3)]
                acc["max"] = [max(v[i] for v in vals) for i in range(3)]
            doc["accessors"].append(acc)
            new_attrs[name] = len(doc["accessors"]) - 1
        doc["meshes"].append({"name": "half", "primitives": [dict(pr0, attributes=new_attrs)]})
        for node in doc["nodes"]:
            if node.get("mesh") == 0:
                node["mesh"] = len(doc["meshes"]) - 1
        doc["buffers"][0]["byteLength"] = len(b)

    def data_uri_half(doc, b):
        """Review R2 round 3, finding 1: a second buffer, embedded as a data URI, holds a half-size copy; every view
        points at it, while the BIN chunk keeps the full-size bytes."""
        import base64
        copy = bytearray(b)
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                for name in ("POSITION", "TEXCOORD_0"):
                    base, stride, fmt, count = accessor_span(doc, pr["attributes"][name])
                    for k in range(count):
                        v = struct.unpack_from(fmt, copy, base + k * stride)
                        struct.pack_into(fmt, copy, base + k * stride, *(x * 0.5 for x in v))
        doc["buffers"].append({"uri": "data:application/octet-stream;base64," + base64.b64encode(bytes(copy)).decode("ascii"),
                               "byteLength": len(copy)})
        for bv in doc["bufferViews"]:
            bv["buffer"] = 1

    def accessor_outside_view(doc, _b):
        pr = doc["meshes"][0]["primitives"][0]
        a = doc["accessors"][pr["attributes"]["POSITION"]]
        a["byteOffset"] = a.get("byteOffset", 0) + doc["bufferViews"][a["bufferView"]]["byteLength"]

    cases = [
        ("second buffer as a data URI with half-size data", data_uri_half, "exactly one buffer"),
        ("accessor reaching outside its buffer view", accessor_outside_view, "outside its buffer view"),
        ("unused full-size mesh beside a drawn half-size one", unused_full_size, "is not drawn by the scene"),
        ("sparse override halving the piece", sparse_half, "is sparse"),
        ("declared glTF extension", declare_extension, "declares glTF extensions"),
        ("inward shell touching the piece at one vertex", touching_inward_shell, "inside-out"),
        ("equipment piece at half scale", half_scale, "not within"),
        ("inside-out equipment piece", inside_out, "inside-out"),
        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
        ("normals pointing inward", flip_normals, "normals point inward"),
        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
    ]
    for label, edit, finding in cases:
        bad = _edit_bin(eq_files[f], edit)
        m = _rehash(eq_manifest, f, bad)
        for piece in m["pieces"]:  # keep the triangle count honest so only the planted defect differs
            if piece["file"] == f:
                piece["triangles"] = triangles_in(glb_json(bad)[0])
        pr, _ = check_set("equipment", {**eq_files, f: bad}, m, True, real)
        results.append((label, any(finding in x and f in x for x in pr)))
    return results


def main():
    control = "--control" in sys.argv[1:]
    problems, derived = [], 0
    sets = {}
    with open(REAL, encoding="utf-8") as fh:
        real = json.load(fh)
    for name, spec in SETS.items():
        files, manifest = load_set(spec)
        sets[name] = (files, manifest)
        pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
        problems += pr
        derived += tris
    if derived >= BUDGET:
        problems.append(f"derived triangles {derived} >= inventory ceiling {BUDGET}")
    print(f"MESHES: {sum(len(f) for f, _ in sets.values())} files, {derived} triangles derived from the files (inventory ceiling {BUDGET})")
    if control:
        kit_files, kit_manifest = sets["kit"]
        eq_files, eq_manifest = sets["equipment"]
        results = controls(kit_files, kit_manifest)[:-1]
        swapped = dict(eq_files); first = sorted(swapped)[0]; swapped[first] = kit_files[sorted(kit_files)[0]]
        pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
        results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
        results += equipment_controls(eq_files, eq_manifest, real)
        for label, caught in results:
            print(f"control {label}: {'caught' if caught else 'MISSED'}")
            if not caught:
                problems.append(f"control not caught: {label}")
    for p in problems:
        print("FAIL:", p)
    print("MESH CHECK:", "FAIL" if problems else "PASS")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())

web search: 
web search: https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf
codex
The van’s overall dimensions match the cited Toyota specification. Its rotated footprint appears to extend 0.358 m beyond the vehicle area’s eastern boundary, although its centre is inside. I’m checking the GLB bounds and scene placement to confirm that.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content '"'tools/check_kit.py' | ForEach-Object { "'$n++; if($n -le 220) { '"'{0,4}: {1}' -f "'$n, $_ }}
$n=0; Get-Content '"'client/harness/scene_audit.gd' | ForEach-Object { "'$n++; if($n -le 260) { '"'{0,4}: {1}' -f "'$n, $_ }}
$n=0; Get-Content '"'tools/check_r5.py' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 350ms:
   1: """Mesh inventory check (Phase 5, UNI-2952) for the room kit AND the equipment props.
   2: 
   3: For every .glb under client/assets/kit and client/assets/equipment:
   4:   - the file must be listed in its manifest and every listed file must exist (inventory both ways);
   5:   - its sha256 must equal the manifest sha256;
   6:   - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
   7:     POSITION count / 3 when unindexed) and must equal the manifest count;
   8:   - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
   9:     that they are metres);
  10:   - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
  11:     the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
  12:     carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
  13:     once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
  14:     outward side of its face. A closed part is a set of triangles joined through shared edges; parts that only touch
  15:     at a point are separate (review R2 round 1, finding 2).
  16:   - equipment only: the file may use no glTF extension, no sparse accessor, and float positions only, because the
  17:     checks read the buffer values directly and would otherwise measure something other than what is drawn (review R2
  18:     round 1, finding 1). It must have exactly one scene, no animation or skin, and every mesh must be drawn by a node of
  19:     that scene; only drawn meshes are measured, so an unused full-size mesh cannot hide a half-size drawn one (review
  20:     R2 round 2, finding 1). The data layout is an allow-list, not a deny-list: exactly one buffer, stored in the GLB
  21:     BIN chunk (no uri) and no longer than it; every buffer view on that buffer and inside it; every accessor inside its
  22:     buffer view. Anything else is refused, so the checker always reads the bytes that are drawn (review R2 round 3,
  23:     finding 1: a second buffer embedded as a data URI).
  24: The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
  25: instantiates the kit yet; a scene check belongs to L1).
  26: 
  27: Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
  28: a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
  29: an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs, a sparse override that
  30: halves the piece, a declared extension, an inward shell touching the piece at one vertex, an unused full-size mesh beside
  31: a drawn half-size one, a second buffer as a data URI holding half-size data, an accessor reaching outside its buffer
  32: view) and fails unless every control is caught.
  33: """
  34: import hashlib
  35: import json
  36: import os
  37: import struct
  38: import sys
  39: 
  40: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  41: SETS = {
  42:     "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
  43:     "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
  44: }
  45: BUDGET = 150_000
  46: TRIANGLES = 4  # glTF primitive.mode default
  47: REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
  48: COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
  49: WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
  50: WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
  51: 
  52: 
  53: def glb_json(path_or_bytes):
  54:     data = path_or_bytes if isinstance(path_or_bytes, (bytes, bytearray)) else open(path_or_bytes, "rb").read()
  55:     magic, _version, _length = struct.unpack_from("<4sII", data, 0)
  56:     if magic != b"glTF":
  57:         raise ValueError("not a GLB")
  58:     chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
  59:     if chunk_type != b"JSON":
  60:         raise ValueError("first chunk is not JSON")
  61:     return json.loads(data[20:20 + chunk_len]), data
  62: 
  63: 
  64: def triangles_in(doc):
  65:     """Triangle count derived from the primitives, not from any declaration."""
  66:     total = 0
  67:     for mesh in doc.get("meshes", []):
  68:         for pr in mesh.get("primitives", []):
  69:             mode = pr.get("mode", TRIANGLES)
  70:             if mode != TRIANGLES:
  71:                 raise ValueError(f"primitive mode {mode} is not TRIANGLES")
  72:             if "indices" in pr:
  73:                 n = doc["accessors"][pr["indices"]]["count"]
  74:             else:
  75:                 n = doc["accessors"][pr["attributes"]["POSITION"]]["count"]
  76:             if n % 3:
  77:                 raise ValueError(f"vertex count {n} is not a multiple of 3")
  78:             total += n // 3
  79:     return total
  80: 
  81: 
  82: def glb_bin(raw):
  83:     """The BIN chunk of a GLB (empty bytes when it has none)."""
  84:     jl = struct.unpack_from("<I", raw, 12)[0]
  85:     off = 20 + jl
  86:     if off + 8 > len(raw):
  87:         return b""
  88:     bl, kind = struct.unpack_from("<I4s", raw, off)
  89:     return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""
  90: 
  91: 
  92: def glb_pack(doc, binary):
  93:     body = json.dumps(doc).encode("utf-8")
  94:     body += b" " * (-len(body) % 4)
  95:     binary = bytes(binary) + b"\0" * (-len(binary) % 4)
  96:     out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
  97:     return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out
  98: 
  99: 
 100: def accessor_span(doc, i):
 101:     """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
 102:     a = doc["accessors"][i]
 103:     bv = doc["bufferViews"][a["bufferView"]]
 104:     fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
 105:     stride = bv.get("byteStride") or struct.calcsize(fmt)
 106:     return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]
 107: 
 108: 
 109: def read_accessor(doc, binary, i):
 110:     base, stride, fmt, count = accessor_span(doc, i)
 111:     return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]
 112: 
 113: 
 114: def _sub(a, b):
 115:     return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
 116: 
 117: 
 118: def _cross(a, b):
 119:     return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
 120: 
 121: 
 122: def _dot(a, b):
 123:     return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
 124: 
 125: 
 126: def equipment_geometry(f, doc, binary, real):
 127:     """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
 128:     wound outward with outward normals. Returns a list of problems."""
 129:     problems = []
 130:     for n in doc.get("nodes", []):
 131:         if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
 132:             problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
 133:     used = sorted(set(doc.get("extensionsUsed", [])) | set(doc.get("extensionsRequired", [])))
 134:     if used:
 135:         problems.append(f"equipment/{f}: declares glTF extensions {used}; the checker reads plain buffers only")
 136:     for i, a in enumerate(doc.get("accessors", [])):
 137:         if "sparse" in a:
 138:             problems.append(f"equipment/{f}: accessor {i} is sparse; the checker reads plain buffers only")
 139:         if "bufferView" not in a:
 140:             problems.append(f"equipment/{f}: accessor {i} has no buffer view")
 141:     for mesh in doc.get("meshes", []):
 142:         for pr in mesh.get("primitives", []):
 143:             if "targets" in pr:
 144:                 problems.append(f"equipment/{f}: a primitive has morph targets")
 145:             if doc["accessors"][pr["attributes"]["POSITION"]].get("componentType") != 5126:
 146:                 problems.append(f"equipment/{f}: positions are not 32-bit floats")
 147:     buffers = doc.get("buffers", [])
 148:     if len(buffers) != 1 or "uri" in buffers[0] or buffers[0].get("byteLength", -1) > len(binary):
 149:         problems.append(f"equipment/{f}: must have exactly one buffer, stored in the GLB BIN chunk (no uri) and no longer than it")
 150:     for j, bv in enumerate(doc.get("bufferViews", [])):
 151:         if bv.get("buffer") != 0 or bv.get("byteOffset", 0) + bv.get("byteLength", 0) > len(binary):
 152:             problems.append(f"equipment/{f}: buffer view {j} is not inside the GLB BIN chunk")
 153:     for i, a in enumerate(doc.get("accessors", [])):
 154:         if "bufferView" not in a or a.get("componentType") not in COMPONENT or a.get("type") not in WIDTH:
 155:             continue  # reported above, or unreadable below
 156:         bv = doc["bufferViews"][a["bufferView"]]
 157:         size = struct.calcsize("<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]])
 158:         stride = bv.get("byteStride") or size
 159:         end = a.get("byteOffset", 0) + stride * (a["count"] - 1) + size if a["count"] else 0
 160:         if end > bv.get("byteLength", 0):
 161:             problems.append(f"equipment/{f}: accessor {i} reads outside its buffer view")
 162:     for key in ("animations", "skins"):
 163:         if doc.get(key):
 164:             problems.append(f"equipment/{f}: has {key}; they could move or resize what is drawn")
 165:     scenes = doc.get("scenes", [])
 166:     drawn = set()
 167:     if len(scenes) != 1:
 168:         problems.append(f"equipment/{f}: has {len(scenes)} scenes; exactly one is required")
 169:     else:
 170:         stack = list(scenes[0].get("nodes", []))
 171:         while stack:
 172:             node = doc["nodes"][stack.pop()]
 173:             if "mesh" in node:
 174:                 drawn.add(node["mesh"])
 175:             stack += node.get("children", [])
 176:     for i in range(len(doc.get("meshes", []))):
 177:         if i not in drawn:
 178:             problems.append(f"equipment/{f}: mesh {i} is not drawn by the scene")
 179:     if problems:
 180:         return problems
 181:     tris, normals_in = [], 0
 182:     for mesh in (doc["meshes"][i] for i in sorted(drawn)):
 183:         for pr in mesh.get("primitives", []):
 184:             pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
 185:             idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
 186:             nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
 187:             if nrm is None:
 188:                 problems.append(f"equipment/{f}: a primitive has no vertex normals")
 189:             for t in range(0, len(idx) - 2, 3):
 190:                 a, b, c = (pos[idx[t + k]] for k in range(3))
 191:                 tris.append((a, b, c))
 192:                 face = _cross(_sub(b, a), _sub(c, a))
 193:                 if nrm is not None:
 194:                     normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
 195:     if not tris:
 196:         return problems + [f"equipment/{f}: no triangles to measure"]
 197:     size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
 198:     want = real["pieces"].get(f)
 199:     if want is None:
 200:         problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
 201:     else:
 202:         tol = real["tolerance"]
 203:         for axis, got, ref in zip("xyz", size, want["size_m"]):
 204:             if abs(got - ref) > tol * ref:
 205:                 problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
 206:     if normals_in:
 207:         problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
 208:     # Closed parts: weld positions, then join triangles that share an edge (not merely a point), then check each part.
 209:     def key(p):
 210:         return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
 211:     parent = list(range(len(tris)))
 212: 
 213:     def root(i):
 214:         while parent[i] != i:
 215:             parent[i] = parent[parent[i]]
 216:             i = parent[i]
 217:         return i
 218:     keyed = [tuple(key(p) for p in t) for t in tris]
 219:     first_with_edge = {}
 220:     for i, t in enumerate(keyed):
   1: extends SceneTree
   2: ## Scene audit for the L1 home base (UNI-2953). Run:
   3: ##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
   4: ## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
   5: ##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
   6: ##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
   7: ##     path is still a placeholder (review L1 round 1, finding 3);
   8: ##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
   9: ##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
  10: ##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
  11: ##     the triangle count would miss it (review L1 round 3, finding 1);
  12: ##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
  13: ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
  14: ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
  15: ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
  16: ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
  17: ##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
  18: ##     note 3; equipment since R2);
  19: ##   - equipment is at real size: each placed equipment mesh, as Godot loaded it, is within the tolerance of the real
  20: ##     class size in assets/equipment/real-dimensions.json on every axis (R2; a second reader beside check_kit.py);
  21: ##   - the five area anchors and their labels exist;
  22: ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
  23: ##     Phase 5 inventory totals deferred to L1.
  24: ## `--control` plants single defects and fails unless each raises its own named finding.
  25: ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
  26: 
  27: const SCENE := "res://levels/l1_home_base/home_base.tscn"
  28: const BUDGET := 150000
  29: const UV_TOL := 0.002
  30: const REAL := "res://assets/equipment/real-dimensions.json"
  31: 
  32: var fails: Array[String] = []
  33: ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
  34: var _reference := {}
  35: ## Real class sizes of the equipment (R2), read once from REAL.
  36: var _real := {}
  37: ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
  38: var _disk := {}
  39: 
  40: 
  41: func _fail(msg: String) -> void:
  42: 	fails.append(msg)
  43: 	printerr("FAIL: ", msg)
  44: 
  45: 
  46: func _init() -> void:
  47: 	if not ResourceLoader.exists(SCENE):
  48: 		printerr("scene missing: ", SCENE)
  49: 		quit(2)
  50: 		return
  51: 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
  52: 	_load_reference()
  53: 	var world := scene.build_world()
  54: 	var triangles := audit(world, "home base")
  55: 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
  56: 	world.free()
  57: 	if "--control" in OS.get_cmdline_user_args():
  58: 		_controls(scene)
  59: 	scene.free()
  60: 	if fails.is_empty():
  61: 		print("SCENE AUDIT: PASS")
  62: 		quit(0)
  63: 	else:
  64: 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
  65: 		quit(1)
  66: 
  67: 
  68: ## Audits one built world. Returns the on-screen triangle total.
  69: func audit(world: Node, label: String) -> int:
  70: 	var total := 0
  71: 	var meshes: Array = RWHomeBase._meshes(world, [])
  72: 	if meshes.is_empty():
  73: 		_fail("%s: no meshes" % label)
  74: 	for node: Node in _visuals(world, []):
  75: 		if not (node is MeshInstance3D or node is Label3D):
  76: 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
  77: 	for mi: MeshInstance3D in meshes:
  78: 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
  79: 		if mi.mesh == null:
  80: 			_fail("%s: no mesh" % where)
  81: 			continue
  82: 		if mi.material_override != null or mi.material_overlay != null:
  83: 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
  84: 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
  85: 		var scale := _world_basis(mi, world).get_scale()
  86: 		if not scale.is_equal_approx(Vector3.ONE):
  87: 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
  88: 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
  89: 		var file := src.get_file()
  90: 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
  91: 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
  92: 			continue
  93: 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
  94: 		if RWHomeBase.KIND[file] == "equipment":
  95: 			_check_size(mi.mesh, file, where)
  96: 		if mi.mesh.get_surface_count() == 0:
  97: 			_fail("%s: %s has no geometry" % [where, file])
  98: 			continue
  99: 		for s in mi.mesh.get_surface_count():
 100: 			var mat := mi.get_surface_override_material(s)
 101: 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
 102: 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
 103: 			elif mat.resource_path != want:
 104: 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
 105: 			elif not _same_material(mat, _from_disk(want)):
 106: 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
 107: 			var arrays := mi.mesh.surface_get_arrays(s)
 108: 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
 109: 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
 110: 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 111: 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
 112: 			if verts.is_empty():
 113: 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 114: 				continue
 115: 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
 116: 			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 117: 	for id in RWTypes.AREAID_ALL:
 118: 		if world.find_child("area_" + id, true, false) == null:
 119: 			_fail("%s: area %s missing" % [label, id])
 120: 		if world.find_child("label_" + id, true, false) == null:
 121: 			_fail("%s: label for area %s missing" % [label, id])
 122: 	if total >= BUDGET:
 123: 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
 124: 	return total
 125: 
 126: 
 127: ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
 128: func _check_uv(arrays: Array, where: String) -> void:
 129: 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 130: 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
 131: 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
 132: 	if uvs.size() != verts.size():
 133: 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
 134: 		return
 135: 	var n := idx.size() if not idx.is_empty() else verts.size()
 136: 	for t in range(0, n - 2, 3):
 137: 		for e in 3:
 138: 			var a := idx[t + e] if not idx.is_empty() else t + e
 139: 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
 140: 			var metres := verts[a].distance_to(verts[b])
 141: 			var uv := uvs[a].distance_to(uvs[b])
 142: 			if absf(metres - uv) > UV_TOL:
 143: 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
 144: 				return
 145: 
 146: 
 147: ## Real size: the mesh's bounding box, as Godot loaded it, against the recorded real class size on every axis.
 148: func _check_size(mesh: Mesh, file: String, where: String) -> void:
 149: 	if _real.is_empty():
 150: 		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(REAL))
 151: 		if typeof(parsed) != TYPE_DICTIONARY:
 152: 			_fail("%s: cannot read %s" % [where, REAL])
 153: 			return
 154: 		_real = parsed
 155: 	var want: Variant = (_real.get("pieces", {}) as Dictionary).get(file)
 156: 	if typeof(want) != TYPE_DICTIONARY:
 157: 		_fail("%s: no real size recorded for %s" % [where, file])
 158: 		return
 159: 	var size := mesh.get_aabb().size
 160: 	var tol: float = _real.get("tolerance", 0.1)
 161: 	for i in 3:
 162: 		var ref: float = want["size_m"][i]
 163: 		if absf(size[i] - ref) > tol * ref:
 164: 			_fail("%s: %s %s size %.3f m is not within %d%% of the real %.3f m" % [where, file, "xyz"[i], size[i], int(tol * 100), ref])
 165: 
 166: 
 167: ## Loads every audited .glb from disk and records the hash of each surface's arrays.
 168: func _load_reference() -> void:
 169: 	for file in RWHomeBase.KIND:
 170: 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
 171: 		var hashes: Array = []
 172: 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
 173: 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
 174: 			for s in mi.mesh.get_surface_count():
 175: 				hashes.append(_arrays_hash(mi.mesh, s))
 176: 		piece.free()
 177: 		_reference[file] = hashes
 178: 
 179: 
 180: ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
 181: ## (review L1 round 3, note 6).
 182: static func _arrays_hash(mesh: Mesh, s: int) -> String:
 183: 	var ctx := HashingContext.new()
 184: 	ctx.start(HashingContext.HASH_SHA256)
 185: 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
 186: 	return ctx.finish().hex_encode()
 187: 
 188: 
 189: ## Every node that draws, whatever its class.
 190: static func _visuals(node: Node, out: Array) -> Array:
 191: 	if node is VisualInstance3D:
 192: 		out.append(node)
 193: 	for child in node.get_children():
 194: 		_visuals(child, out)
 195: 	return out
 196: 
 197: 
 198: ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
 199: func _from_disk(path: String) -> Material:
 200: 	if not _disk.has(path):
 201: 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
 202: 	return _disk[path]
 203: 
 204: 
 205: ## Same class and every stored property equal (resources compared by their path).
 206: static func _same_material(a: Material, b: Material) -> bool:
 207: 	if a == null or b == null or a.get_class() != b.get_class():
 208: 		return false
 209: 	for prop in b.get_property_list():
 210: 		var name: String = prop.name
 211: 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
 212: 			continue
 213: 		if _comparable(a.get(name)) != _comparable(b.get(name)):
 214: 			return false
 215: 	return true
 216: 
 217: 
 218: static func _comparable(v: Variant) -> Variant:
 219: 	if v is Resource:
 220: 		return (v as Resource).resource_path
 221: 	return v
 222: 
 223: 
 224: ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
 225: ## scene tree, so this walks the parents by hand.
 226: static func _world_basis(node: Node3D, _world: Node) -> Basis:
 227: 	var basis := node.transform.basis
 228: 	var p := node.get_parent()
 229: 	while p != null:
 230: 		if p is Node3D:
 231: 			basis = (p as Node3D).transform.basis * basis
 232: 		p = p.get_parent()
 233: 	return basis
 234: 
 235: 
 236: func _control(label: String, world: Node, needle: String) -> void:
 237: 	var before := fails.size()
 238: 	audit(world, "<control: %s>" % label)
 239: 	var found := false
 240: 	for i in range(before, fails.size()):
 241: 		if fails[i].contains(needle):
 242: 			found = true
 243: 	fails.resize(before)
 244: 	world.free()
 245: 	if found:
 246: 		print("control %s: caught" % label)
 247: 	else:
 248: 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 249: 
 250: 
 251: func _first(world: Node, file: String) -> MeshInstance3D:
 252: 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
 253: 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
 254: 			return mi
 255: 	return null
 256: 
 257: 
 258: func _controls(scene: RWHomeBase) -> void:
 259: 	var w := scene.build_world()
 260: 	var before := fails.size()
   1: """R5 presence check (done-gate C9): the van and the yard apron are really in the L1 home base.
   2: 
   3: Reads the files the game loads and exits 1 if any of these is missing:
   4:   - equipment-manifest.json lists van.glb, and the file exists;
   5:   - real-dimensions.json records the van's class size [1.950, 2.280, 5.915] m with a source;
   6:   - home_base.gd places van.glb in EQUIPMENT_PLACES at a point inside the vehicle area (x 8..14, z 0..4);
   7:   - apron_cells() gives at least 40 floor cells outside the five areas (recomputed here from AREAS and the same range).
   8: The scene audit (harness/scene_audit.gd) checks real size, metre UVs, material and budget of what is placed; this check
   9: only proves the R5 pieces are placed at all. --control runs it on altered copies and requires each to fail.
  10: """
  11: import json
  12: import os
  13: import re
  14: import sys
  15: 
  16: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  17: EQ = os.path.join(ROOT, "client", "assets", "equipment")
  18: LEVEL = os.path.join(ROOT, "client", "levels", "l1_home_base", "home_base.gd")
  19: 
  20: 
  21: def problems(manifest, real, level, van_exists):
  22:     out = []
  23:     if not any(p.get("file") == "van.glb" for p in manifest.get("pieces", [])) or not van_exists:
  24:         out.append("van.glb is not in equipment-manifest.json or not on disk")
  25:     v = real.get("pieces", {}).get("van.glb", {})
  26:     if v.get("size_m") != [1.950, 2.280, 5.915] or not v.get("source"):
  27:         out.append("real-dimensions.json has no van class size [1.950, 2.280, 5.915] with a source")
  28:     m = re.search(r"const EQUIPMENT_PLACES := \[(.*?)\n\]", level, re.S)
  29:     places = re.findall(r'\["van\.glb", ([-\d.]+), ([-\d.]+), ', m.group(1)) if m else []
  30:     if not any(8 <= float(x) <= 14 and 0 <= float(z) <= 4 for x, z in places):
  31:         out.append("home_base.gd places no van.glb inside the vehicle area (x 8..14, z 0..4)")
  32:     areas = re.search(r"const AREAS := \{(.*?)\n\}", level, re.S)
  33:     taken = {(int(a), int(b)) for a, b in re.findall(r"\[(-?\d+), (-?\d+)\]", re.sub(r'"anchor": \[[^\]]*\]', "", areas.group(1)))} if areas else set()
  34:     rng = re.search(r"for x in range\((-?\d+), (-?\d+), 2\):\s*\n\s*for z in range\((-?\d+), (-?\d+), 2\):", level)
  35:     called = "for cell in apron_cells():" in level and 'world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))' in level
  36:     cells = [(x, z) for x in range(int(rng.group(1)), int(rng.group(2)), 2) for z in range(int(rng.group(3)), int(rng.group(4)), 2)
  37:              if (x, z) not in taken] if rng else []
  38:     if not called or len(cells) < 40:
  39:         out.append(f"apron: {len(cells)} floor cells outside the areas (need 40), placed by build_world: {called}")
  40:     return out
  41: 
  42: 
  43: def load():
  44:     with open(os.path.join(EQ, "equipment-manifest.json"), encoding="utf-8") as f:
  45:         manifest = json.load(f)
  46:     with open(os.path.join(EQ, "real-dimensions.json"), encoding="utf-8") as f:
  47:         real = json.load(f)
  48:     with open(LEVEL, encoding="utf-8") as f:
  49:         level = f.read()
  50:     return manifest, real, level, os.path.isfile(os.path.join(EQ, "van.glb"))
  51: 
  52: 
  53: def main():
  54:     manifest, real, level, exists = load()
  55:     found = problems(manifest, real, level, exists)
  56:     for p in found:
  57:         print("FAIL", p)
  58:     ok = not found
  59:     if "--control" in sys.argv:
  60:         cases = {
  61:             "van missing from the manifest": (dict(manifest, pieces=[p for p in manifest["pieces"] if p.get("file") != "van.glb"]), real, level, exists),
  62:             "van file missing": (manifest, real, level, False),
  63:             "van at half size in real-dimensions": (manifest, {**real, "pieces": {**real["pieces"], "van.glb": {**real["pieces"].get("van.glb", {}), "size_m": [0.975, 1.14, 2.9575]}}}, level, exists),
  64:             "van placed outside the vehicle area": (manifest, real, re.sub(r'\["van\.glb", [-\d.]+, [-\d.]+, ', '["van.glb", 2.0, 2.0, ', level), exists),
  65:             "apron never placed": (manifest, real, level.replace("for cell in apron_cells():", "for cell in []:"), exists),
  66:             "apron too small": (manifest, real, re.sub(r"for x in range\(-?\d+, -?\d+, 2\):", "for x in range(9, 15, 2):", level), exists),
  67:         }
  68:         for name, args in cases.items():
  69:             caught = bool(problems(*args))
  70:             print(("control %s: caught" if caught else "control %s: MISSED") % name)
  71:             ok = ok and caught
  72:     print("R5 CHECK:", "PASS" if ok else "FAIL")
  73:     sys.exit(0 if ok else 1)
  74: 
  75: 
  76: main()

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys, math, json, hashlib, subprocess
from collections import defaultdict
from pathlib import Path
sys.path.insert(0, 'tools')
import check_kit as k
raw=Path('client/assets/equipment/van.glb').read_bytes(); doc,_=k.glb_json(raw); b=k.glb_bin(raw)
tris=[]; max_uv=0
for mesh in doc['meshes']:
 for pr in mesh['primitives']:
  pos=k.read_accessor(doc,b,pr['attributes']['POSITION']); uv=k.read_accessor(doc,b,pr['attributes']['TEXCOORD_0']); idx=[a[0] for a in k.read_accessor(doc,b,pr['indices'])]
  for t in range(0,len(idx),3):
   q=idx[t:t+3]; tris.append(tuple(pos[i] for i in q))
   for e in range(3):
    a,c=q[e],q[(e+1)%3]; max_uv=max(max_uv,abs(math.dist(pos[a],pos[c])-math.dist(uv[a],uv[c])))
parent=list(range(len(tris))); edges={}
def root(i):
 while parent[i]"'!=i:
  parent[i]=parent[parent[i]];i=parent[i]
 return i
for i,t in enumerate(tris):
 keys=[tuple(round(x/k.WELD) for x in p) for p in t]
 for a,c in zip(keys,keys[1:]+keys[:1]):
  e=tuple(sorted((a,c)))
  if e in edges:parent[root(i)]=root(edges[e])
  else:edges[e]=i
parts=defaultdict(list)
for i,t in enumerate(tris):parts[root(i)].append(t)
def bounds(ts):
 return [[min(p[j] for t in ts for p in t), max(p[j] for t in ts for p in t)] for j in range(3)]
print('"'Van vertex bounds xyz:',bounds(tris)); print('Triangles',len(tris),'closed parts',len(parts),'max UV edge error metres',max_uv)
for n,ts in enumerate(parts.values()):
 bb=bounds(ts); volume=sum(k._dot(a,k._cross(c,e))/6 for a,c,e in ts)
 print('Part',n,'triangles',len(ts),'bounds',bb,'volume',round(volume,8))
world=[(11.4+p[2],p[1],1.6-p[0]) for t in tris for p in t]
print('Rotated world bounds xyz',[[min(p[j] for p in world),max(p[j] for p in world)] for j in range(3)])
for f in ['floor_2x2.glb','wall_2.glb','wall_door_2.glb']:
 rr=Path('client/assets/kit',f).read_bytes();dd,_=k.glb_json(rr);bb=k.glb_bin(rr)
 pp=[p for m in dd['meshes'] for pr in m['primitives'] for p in k.read_accessor(dd,bb,pr['attributes']['POSITION'])]
 print(f,[[min(p[j] for p in pp),max(p[j] for p in pp)] for j in range(3)])
manifest=json.loads(Path('client/assets/equipment/equipment-manifest.json').read_text())
old=json.loads(subprocess.check_output(['git','show','b39f5ff:client/assets/equipment/equipment-manifest.json']))
for f in ['air_mover.glb','dehumidifier.glb','moisture_meter.glb']:
 p='client/assets/equipment/'+f
 prev=subprocess.check_output(['git','show','b39f5ff:'+p]);current=Path(p).read_bytes()
 print('Preserved',f,'bytes',prev==current,'manifest',next(x for x in old['pieces'] if x['file']==f)==next(x for x in manifest['pieces'] if x['file']==f))
'@ | & 'C:/Program Files/Python311/python.exe' -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 551ms:
Van vertex bounds xyz: [[-0.9750000238418579, 0.9750000238418579], [0.0, 2.2799999713897705], [-2.9574999809265137, 2.9574999809265137]]
Triangles 588 closed parts 11 max UV edge error metres 7.154952541554849e-07
Part 0 triangles 20 bounds [[-0.9449999928474426, 0.9449999928474426], [0.41999998688697815, 2.2200000286102295], [1.5499999523162842, 2.9574999809265137]] volume 3.48879838
Part 1 triangles 44 bounds [[-0.9649999737739563, 0.9649999737739563], [0.42000001668930054, 2.2799999713897705], [-2.9574999809265137, 1.5999999046325684]] volume 16.30156229
Part 2 triangles 92 bounds [[-0.9424999952316284, -0.7274999618530273], [0.0, 0.7080000042915344], [1.653499960899353, 2.3615000247955322]] volume 0.08368016
Part 3 triangles 92 bounds [[0.7274999618530273, 0.9424999952316284], [0.0, 0.7080000042915344], [-2.2065000534057617, -1.4984999895095825]] volume 0.08368015
Part 4 triangles 92 bounds [[-0.9424999952316284, -0.7274999618530273], [0.0, 0.7080000042915344], [-2.2065000534057617, -1.4984999895095825]] volume 0.08368015
Part 5 triangles 44 bounds [[-0.949999988079071, 0.949999988079071], [0.30000001192092896, 0.5799999833106995], [2.8375000953674316, 2.9574999809265137]] volume 0.0620426
Part 6 triangles 44 bounds [[-0.949999988079071, 0.949999988079071], [0.30000001192092896, 0.550000011920929], [-2.9574999809265137, -2.8375000953674316]] volume 0.05522661
Part 7 triangles 44 bounds [[-0.699999988079071, 0.699999988079071], [0.7000000476837158, 1.0199999809265137], [2.8975000381469727, 2.9574999809265137]] volume 0.0265293
Part 8 triangles 92 bounds [[0.7274999618530273, 0.9424999952316284], [0.0, 0.7080000042915344], [1.653499960899353, 2.3615000247955322]] volume 0.08368016
Part 9 triangles 12 bounds [[0.9650000333786011, 0.9750000238418579], [1.25, 1.75], [-1.5, 1.2999999523162842]] volume 0.01399999
Part 10 triangles 12 bounds [[-0.9750000238418579, -0.9650000333786011], [1.25, 1.75], [-1.5, 1.2999999523162842]] volume 0.01399999
Rotated world bounds xyz [[8.442500019073487, 14.357499980926514], [0.0, 2.2799999713897705], [0.6249999761581422, 2.575000023841858]]
floor_2x2.glb [[-1.0, 1.0], [-0.15000000596046448, 0.0], [-1.0, 1.0]]
wall_2.glb [[-1.0, 1.0], [0.0, 3.0], [-0.07500000298023224, 0.07500000298023224]]
wall_door_2.glb [[-1.0, 1.0], [0.0, 3.0], [-0.07500000298023224, 0.07500000298023224]]
Preserved air_mover.glb bytes True manifest True
Preserved dehumidifier.glb bytes True manifest True
Preserved moisture_meter.glb bytes True manifest True

web search: 
web search: Toyota HiAce SLWB 2025 215/70 R16 tyre size 1670 3860 carexpert
ERROR: Reconnecting... 2/5
ERROR: Reconnecting... 3/5
ERROR: Reconnecting... 4/5
ERROR: Reconnecting... 5/5
warning: Falling back from WebSockets to HTTPS transport. stream disconnected before completion: websocket closed by server before response.completed
codex
All supplied checker controls pass, but additional in-memory cases expose a C9 gap: it still passes when the equipment loop renders no van, or when the apron returns no cells or is never instantiated. The current apron has 42 distinct slabs with no floor overlap. I’ve also opened all eight R5 screenshots and all eight R4 comparison screenshots.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import json
from pathlib import Path
for f in ['receipts/R5/l1-photo.record.json','receipts/R5/l1-photo.service-evidence.json']:
 d=json.loads(Path(f).read_text())
 print(f)
 for k,v in d.items():
  print(k, repr(v) if k not in ['steps','checkpoints','attempts'] else str(type(v))+' '+str(len(v)))
'@ | & 'C:/Program Files/Python311/python.exe' -B -
Get-Content 'client/assets/ASSET_LOG.md'
git diff b39f5ff -- client/levels/l1_home_base/home_base.gd tools/build_equipment.py
rg -n 'ERROR|PASS|RUN STEP|window' receipts/R5/client-output.txt" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 502ms:
receipts/R5/l1-photo.record.json
actions_run 1
assertions_passed 6
assertions_run 6
checkpoints_hit ['wide', 'office', 'dispatch', 'equipment-bay', 'drying-storage', 'vehicle-area', 'equipment-close', 'storage-close']
commands_sent [{'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0.0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}]
debug_build True
display {'dispatch': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'drying-storage': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'equipment-bay': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'equipment-close': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'office': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'storage-close': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'vehicle-area': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'wide': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}}
final_state {'business': {'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'currency': 'AUD', 'name': 'Fictional Restorers Pty Ltd', 'stats': {'businessCredits': 0.0, 'capability': 0.0, 'industryContribution': 0.0, 'reputation': 0.0}, 'timeZone': 'Australia/Brisbane'}, 'consequence': None, 'history': [{'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0.0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}], 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'professionalEvidence': 'not-assessed', 'progression': {'completedScenarios': 0.0, 'reflections': 0.0}, 'revision': 1.0, 'role': 'technician', 'scenarioVersion': 'capacity-pressure-v1', 'schemaVersion': 1.0, 'source': 'simulation', 'stage': 'briefing', 'warehouse': {'availableCapacity': 100.0, 'name': 'Fictional training warehouse'}}
godot_version '4.7.2-stable (official)'
responses [{'code': '', 'reason': '', 'replayed': False, 'status': 200}]
results [{'actual': None, 'assertion': {'after_action': 0.0, 'equals': None, 'path': 'business'}, 'passed': True}, {'actual': 200, 'assertion': {'after_action': 1.0, 'equals': 200.0, 'response': 'status'}, 'passed': True}, {'actual': 'Fictional Restorers Pty Ltd', 'assertion': {'after_action': 1.0, 'equals': 'Fictional Restorers Pty Ltd', 'path': 'business.name'}, 'passed': True}, {'actual': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}], 'assertion': {'after_action': 1.0, 'equals': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}], 'path': 'homeBase.areas'}, 'passed': True}, {'actual': 1.0, 'assertion': {'after_action': 1.0, 'equals': 1.0, 'path': 'revision'}, 'passed': True}, {'actual': 'simulation', 'assertion': {'after_action': 1.0, 'equals': 'simulation', 'path': 'source'}, 'passed': True}]
run_file_sha256 '773ba2c13e9ac48f290c40527d2039b289917813d99b1ddf26dfa50d79ff4b39'
run_id 'l1-photo'
states [{'business': None, 'consequence': None, 'history': [], 'homeBase': None, 'professionalEvidence': 'not-assessed', 'progression': {'completedScenarios': 0.0, 'reflections': 0.0}, 'revision': 0.0, 'role': 'technician', 'scenarioVersion': 'capacity-pressure-v1', 'schemaVersion': 1.0, 'source': 'simulation', 'stage': 'briefing', 'warehouse': {'availableCapacity': 100.0, 'name': 'Fictional training warehouse'}}, {'business': {'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'currency': 'AUD', 'name': 'Fictional Restorers Pty Ltd', 'stats': {'businessCredits': 0.0, 'capability': 0.0, 'industryContribution': 0.0, 'reputation': 0.0}, 'timeZone': 'Australia/Brisbane'}, 'consequence': None, 'history': [{'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0.0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}], 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'professionalEvidence': 'not-assessed', 'progression': {'completedScenarios': 0.0, 'reflections': 0.0}, 'revision': 1.0, 'role': 'technician', 'scenarioVersion': 'capacity-pressure-v1', 'schemaVersion': 1.0, 'source': 'simulation', 'stage': 'briefing', 'warehouse': {'availableCapacity': 100.0, 'name': 'Fictional training warehouse'}}]
receipts/R5/l1-photo.service-evidence.json
ok True
events [{'id': 'photo-create', 'expectedRevision': 0, 'type': 'create-business', 'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}}]
audit []
attempts <class 'list'> 2
state {'schemaVersion': 1, 'scenarioVersion': 'capacity-pressure-v1', 'source': 'simulation', 'role': 'technician', 'stage': 'briefing', 'revision': 1, 'warehouse': {'name': 'Fictional training warehouse', 'availableCapacity': 100}, 'consequence': None, 'progression': {'reflections': 0, 'completedScenarios': 0}, 'professionalEvidence': 'not-assessed', 'business': {'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}, 'currency': 'AUD', 'timeZone': 'Australia/Brisbane', 'stats': {'reputation': 0, 'businessCredits': 0, 'capability': 0, 'industryContribution': 0}}, 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'history': [{'id': 'photo-create', 'expectedRevision': 0, 'type': 'create-business', 'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}}]}
# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 9ca9268..1e52d8b 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -14,7 +14,7 @@ const MATERIALS := {
 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 const KIND := {
 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
-	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
+	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
 }
 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
@@ -36,11 +36,26 @@ const WALLS := [
 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
 ]
 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
-## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
+## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
+## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["van.glb", 11.4, 1.6, 90],
 ]
+## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
+## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
+static func apron_cells() -> Array:
+	var taken := {}
+	for id in AREAS:
+		for cell in AREAS[id]["floors"]:
+			taken[Vector2i(cell[0], cell[1])] = true
+	var out: Array = []
+	for x in range(-1, 18, 2):
+		for z in range(-1, 10, 2):
+			if not taken.has(Vector2i(x, z)):
+				out.append([x, z])
+	return out
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
@@ -136,8 +151,10 @@ func build_world() -> Node3D:
 		label.pixel_size = 0.005
 		label.outline_size = 12
 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
-		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
+		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 		world.add_child(label)
+	for cell in apron_cells():
+		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 	for w in WALLS:
 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 	for p in POSTS:
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 9cb61cf..70f91c5 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -64,6 +64,15 @@ def prism(bm, profile_xz, y0, y1):
         f.smooth = abs(f.normal.y) < 0.5
 
 
+def prism_x(bm, profile_yz, x0, x1):
+    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
+    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
+
+
 def air_mover(bm):
     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
     cx, cz = -0.023, 0.235  # scroll centre
@@ -118,6 +127,23 @@ def moisture_meter(bm):
         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 
 
+def van(bm):
+    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
+    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
+    front, rear, half = -2.9575, 2.9575, 0.965
+    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
+    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
+    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
+    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
+    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
+    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
+    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
+        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
+            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
+    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
+    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
+
+
 def metre_uvs(bm):
     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
     uv = bm.loops.layers.uv.verify()
@@ -131,7 +157,7 @@ def metre_uvs(bm):
             l[uv].uv = (d.dot(u), d.dot(w))
 
 
-PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
+PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 
 
 def main():
5:RUN STEP f=0 film window moved off-screen to x=5320
6:RUN STEP f=0 test service check start
7:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
9:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
11:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
13:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
15:RUN STEP f=7 test service check done
16:RUN STEP f=7 setup start
17:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
19:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
21:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
23:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
25:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
27:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
29:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
31:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
33:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
35:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
37:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
39:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
41:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
43:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
45:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
47:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
49:RUN STEP f=23 setup done
50:RUN STEP f=23 first refresh start
51:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
53:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
55:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
57:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
59:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
61:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
63:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
65:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
67:RUN STEP f=31 first refresh done
68:RUN STEP f=31 camera_ready start
69:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
71:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
73:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
75:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
77:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
79:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
81:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
83:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
85:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
87:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
89:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
91:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
93:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
95:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
97:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
99:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
101:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
103:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
105:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
107:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
109:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
111:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
113:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
115:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
117:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
119:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
121:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
123:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
125:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
127:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
129:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
131:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
133:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
135:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
137:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
139:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
141:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
145:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
147:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
149:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
151:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
153:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
155:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
157:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
159:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
161:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
163:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
165:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
167:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
169:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
171:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
173:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
175:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
177:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
179:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
181:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
183:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
185:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
187:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
189:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
191:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
193:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
195:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
197:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
199:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
201:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
203:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
205:RUN STEP f=98 camera_ready done
206:RUN STEP f=98 action 1: send start
207:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
209:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
211:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
213:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
215:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
217:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
219:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
221:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
223:RUN STEP f=106 action 1: send done
224:RUN STEP f=106 action 1: refresh start
225:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
227:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
229:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
231:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
233:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
235:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
237:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
239:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
241:RUN STEP f=114 action 1: refresh done
242:RUN STEP f=114 capture wide: camera to wide
243:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
245:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
247:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
249:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
251:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
253:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
255:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
257:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
259:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
261:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
263:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
265:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
267:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
269:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
271:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
273:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
275:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
277:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
279:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
281:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
283:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
285:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
287:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
289:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
291:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
293:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
295:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
297:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
299:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
301:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
303:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
305:RUN STEP f=145 capture wide: refresh
306:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
308:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
310:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
312:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
316:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
318:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
320:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
322:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
324:RUN STEP f=153 capture wide: waiting for the frame to draw
325:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
327:RUN STEP f=153 capture wide: frame drawn
328:RUN STEP f=153 capture office: camera to office
329:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
331:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
333:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
335:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
337:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
339:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
341:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
343:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
345:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
347:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
349:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
351:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
353:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
355:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
357:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
359:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
361:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
363:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
365:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
367:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
369:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
371:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
373:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
375:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
377:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
379:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
381:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
383:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
385:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
387:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
389:RUN STEP f=184 capture office: refresh
390:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
392:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
394:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
396:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
398:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
400:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
402:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
404:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
406:RUN STEP f=192 capture office: waiting for the frame to draw
407:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
409:RUN STEP f=192 capture office: frame drawn
410:RUN STEP f=192 capture dispatch: camera to dispatch
411:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
413:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
415:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
417:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
419:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
421:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
423:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
425:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
427:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
429:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
431:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
433:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
435:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
437:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
439:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
441:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
443:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
447:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
449:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
451:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
453:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
455:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
457:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
459:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
461:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
463:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
465:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
467:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
469:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
471:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
473:RUN STEP f=223 capture dispatch: refresh
474:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
476:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
478:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
480:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
482:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
484:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
486:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
488:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
490:RUN STEP f=231 capture dispatch: waiting for the frame to draw
491:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
493:RUN STEP f=231 capture dispatch: frame drawn
494:RUN STEP f=231 capture equipment-bay: camera to equipment-bay
495:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
497:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
499:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
501:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
503:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
505:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
507:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
509:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
511:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
513:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
515:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
517:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
519:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
521:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
523:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
525:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
527:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
529:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
531:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
533:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
535:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
537:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
539:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
541:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
543:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
545:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
547:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
549:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
551:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
553:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
555:RUN STEP f=262 capture equipment-bay: refresh
556:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
558:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
560:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
562:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
564:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
566:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
568:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
570:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
572:RUN STEP f=270 capture equipment-bay: waiting for the frame to draw
573:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
575:RUN STEP f=270 capture equipment-bay: frame drawn
577:RUN STEP f=270 capture drying-storage: camera to drying-storage
579:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
581:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
583:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
585:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
587:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
589:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
591:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
593:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
595:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
597:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
599:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
601:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
603:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
605:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
607:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
609:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
611:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
613:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
615:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
617:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
619:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
621:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
623:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
625:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
627:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
629:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
631:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
633:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
635:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
637:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
639:RUN STEP f=301 capture drying-storage: refresh
640:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
642:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
644:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
646:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
648:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
650:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
652:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
654:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
656:RUN STEP f=309 capture drying-storage: waiting for the frame to draw
657:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
659:RUN STEP f=309 capture drying-storage: frame drawn
660:RUN STEP f=309 capture vehicle-area: camera to vehicle-area
661:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
663:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
665:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
667:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
669:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
671:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
673:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
675:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
677:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
679:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
681:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
685:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
687:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
689:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
691:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
693:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
695:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
697:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
699:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
701:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
703:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
705:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
707:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
709:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
711:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
713:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
715:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
717:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
719:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
721:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
723:RUN STEP f=340 capture vehicle-area: refresh
724:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
726:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
728:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
730:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
732:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
734:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
736:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
738:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
740:RUN STEP f=348 capture vehicle-area: waiting for the frame to draw
741:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
743:RUN STEP f=348 capture vehicle-area: frame drawn
744:RUN STEP f=348 capture equipment-close: camera to equipment-close
745:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
747:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
749:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
751:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
753:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
755:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
757:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
759:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
761:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
763:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
765:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
767:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
769:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
771:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
773:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
775:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
777:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
779:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
781:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
783:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
785:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
787:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
789:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
791:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
795:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
797:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
799:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
801:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
803:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
805:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
807:RUN STEP f=379 capture equipment-close: refresh
808:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
810:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
812:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
814:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
816:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
818:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
820:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
822:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
824:RUN STEP f=387 capture equipment-close: waiting for the frame to draw
825:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
827:RUN STEP f=387 capture equipment-close: frame drawn
828:RUN STEP f=387 capture storage-close: camera to storage-close
829:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
831:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
833:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
835:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
837:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
839:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
841:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
843:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
845:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
847:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
849:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
851:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
853:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
855:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
857:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
859:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
861:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
863:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
865:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
867:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
869:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
871:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
873:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
875:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
877:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
879:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
881:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
883:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
885:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
887:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
889:RUN STEP f=418 capture storage-close: refresh
890:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
892:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
894:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
896:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
898:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
900:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
902:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
904:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
906:RUN STEP f=426 capture storage-close: waiting for the frame to draw
907:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
909:RUN STEP f=426 capture storage-close: frame drawn
912:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff b39f5ff -- client/levels/l1_home_base/home_base.gd tools/build_equipment.py
Get-Content 'client/assets/ASSET_LOG.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import json, subprocess
from pathlib import Path
r=json.loads(Path('receipts/R5/l1-photo.record.json').read_text());s=json.loads(Path('receipts/R5/l1-photo.service-evidence.json').read_text())
print('Full recorded state equals service state:',r['final_state']==s['state'])
labels={a['id']:a['label'] for a in s['state']['homeBase']['areas']}
print('Every checkpoint labels equal service labels:',all(v['area_labels']==labels for v in r['display'].values()))
print('Service attempt entries:',s['attempts'])
p=Path('receipts/R5/client-output.txt');lines=p.read_text(errors='replace').splitlines();errs=[(i+1,t) for i,t in enumerate(lines) if 'ERROR:' in t]
print('Client error count',len(errs));print('Distinct errors',sorted(set(t for _,t in errs)));print('First error',errs[:1]);print('Client tail',lines[-10:])
active=json.loads(subprocess.check_output(['git','show','b39f5ff:.claude/done/ACTIVE.json']))
old_id=next(iter(active['by_identity'].values()));old=json.loads(subprocess.check_output(['git','show','b39f5ff:.claude/done/work/'+old_id+'/contract.json']))
now=json.loads(Path('.claude/done/work/w_4989e0e3de9c/contract.json').read_text())
print('C1-C8 exact preserved:',old['criteria']==now['criteria'][:8])
print('Diff receipt head to reviewed head:')
print(subprocess.check_output(['git','diff','--stat','faab02c','HEAD','--','client','tools']).decode())
'@ | & 'C:/Program Files/Python311/python.exe' -B -
git -C 'D:/ug-wt-rw-service' rev-parse HEAD
git -C 'D:/ug-wt-rw-service' status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 429ms:
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 9ca9268..1e52d8b 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -14,7 +14,7 @@ const MATERIALS := {
 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 const KIND := {
 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
-	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
+	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
 }
 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
@@ -36,11 +36,26 @@ const WALLS := [
 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
 ]
 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
-## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
+## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
+## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["van.glb", 11.4, 1.6, 90],
 ]
+## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
+## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
+static func apron_cells() -> Array:
+	var taken := {}
+	for id in AREAS:
+		for cell in AREAS[id]["floors"]:
+			taken[Vector2i(cell[0], cell[1])] = true
+	var out: Array = []
+	for x in range(-1, 18, 2):
+		for z in range(-1, 10, 2):
+			if not taken.has(Vector2i(x, z)):
+				out.append([x, z])
+	return out
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
@@ -136,8 +151,10 @@ func build_world() -> Node3D:
 		label.pixel_size = 0.005
 		label.outline_size = 12
 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
-		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
+		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 		world.add_child(label)
+	for cell in apron_cells():
+		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 	for w in WALLS:
 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 	for p in POSTS:
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 9cb61cf..70f91c5 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -64,6 +64,15 @@ def prism(bm, profile_xz, y0, y1):
         f.smooth = abs(f.normal.y) < 0.5
 
 
+def prism_x(bm, profile_yz, x0, x1):
+    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
+    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
+
+
 def air_mover(bm):
     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
     cx, cz = -0.023, 0.235  # scroll centre
@@ -118,6 +127,23 @@ def moisture_meter(bm):
         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 
 
+def van(bm):
+    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
+    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
+    front, rear, half = -2.9575, 2.9575, 0.965
+    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
+    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
+    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
+    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
+    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
+    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
+    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
+        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
+            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
+    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
+    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
+
+
 def metre_uvs(bm):
     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
     uv = bm.loops.layers.uv.verify()
@@ -131,7 +157,7 @@ def metre_uvs(bm):
             l[uv].uv = (d.dot(u), d.dot(w))
 
 
-PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
+PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 
 
 def main():
# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

 succeeded in 779ms:
Full recorded state equals service state: True
Every checkpoint labels equal service labels: True
Service attempt entries: [{'seq': 1, 'kind': 'control', 'actor': None, 'input': 'briefing', 'control': 'goto', 'outcome': 'accepted', 'code': None, 'reason': None, 'status': 200, 'state': {'schemaVersion': 1, 'scenarioVersion': 'capacity-pressure-v1', 'source': 'simulation', 'role': 'technician', 'stage': 'briefing', 'revision': 0, 'warehouse': {'name': 'Fictional training warehouse', 'availableCapacity': 100}, 'consequence': None, 'progression': {'reflections': 0, 'completedScenarios': 0}, 'professionalEvidence': 'not-assessed', 'business': None, 'homeBase': None, 'history': []}}, {'seq': 2, 'kind': 'command', 'actor': 'local-test-identity', 'input': {'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}, 'control': None, 'outcome': 'accepted', 'code': None, 'reason': None, 'status': 200, 'state': {'schemaVersion': 1, 'scenarioVersion': 'capacity-pressure-v1', 'source': 'simulation', 'role': 'technician', 'stage': 'briefing', 'revision': 1, 'warehouse': {'name': 'Fictional training warehouse', 'availableCapacity': 100}, 'consequence': None, 'progression': {'reflections': 0, 'completedScenarios': 0}, 'professionalEvidence': 'not-assessed', 'business': {'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}, 'currency': 'AUD', 'timeZone': 'Australia/Brisbane', 'stats': {'reputation': 0, 'businessCredits': 0, 'capability': 0, 'industryContribution': 0}}, 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'history': [{'id': 'photo-create', 'expectedRevision': 0, 'type': 'create-business', 'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}}]}}]
Client error count 425
Distinct errors ["ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."]
First error [(7, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).")]
Client tail ['RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true', "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).", '   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)', '--------------------------------------------------------------------------------', 'Done recording movie at path: C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\receipts\\R5\\run.avi', '428 frames at 30 FPS (movie length: 00:00:14:08), recorded in 00:00:37 (37% of real-time speed).', 'CPU render time: 0.22 seconds (average: 0.51 ms/frame)', 'GPU render time: 13.39 seconds (average: 31.29 ms/frame)', 'Encoding time: 10.80 seconds (average: 25.24 ms/frame)', '--------------------------------------------------------------------------------']
C1-C8 exact preserved: True
Diff receipt head to reviewed head:

b21b932255ce41049cf503cf0b06f58804323dae

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content 'receipts/R5/round1-codex.md'
rg --files client/assets/equipment -g '*.json'
git rev-parse HEAD
git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 783ms:
Reading additional input from stdin...
OpenAI Codex v0.162.1
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a12d77-aeef-7701-85bb-73020bad3fee
--------
user
Read docs/checks/R5-REVIEW-PROMPT.md and follow it exactly.
codex
I�?Tll read the review prompt and follow its scope and checks.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R5-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 297ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R5 review brief (cross-vendor, yard and van)

This is a quality-assurance review of step R5 of docs/REALISM-GROWTH-PLAN.md: a van at the real size of its class in the L1 vehicle area, and a concrete apron around the building so the views end at a yard instead of grey ground.

You are an independent reviewer. R4 (photo mode) was cleared by review round 2 (receipts/R4/round2-codex.md, reviewed head 480ea28). R3 (textures, HDRI) has not started: it needs a download the founder has not approved. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R5). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with b39f5ff: `git diff b39f5ff -- client tools docs .claude/done`):
- tools/build_equipment.py: new prism_x helper and van(); the van is built from closed solids (load box, cab prism, bumpers, grille, four wheels, side window bands) with metre UVs, like the other props. The three existing prop files were NOT rebuilt (their bytes and manifest entries are unchanged; a fresh Blender export changes bytes but not geometry).
- client/assets/equipment/van.glb (+ .import), equipment-manifest.json (van entry added), real-dimensions.json (van class size [1.950, 2.280, 5.915] m, source: Toyota Australia HiAce spec table Aug 2025 for the SLWB van: 1950 W, 2280 H, 5915 L, wheelbase 3860, track 1670, overhangs 950 front and 1105 rear; carexpert.com.au gives the same figures).
- client/levels/l1_home_base/home_base.gd: "van.glb" in KIND as equipment (so it takes the audited equipment paint and the scene audit's real-size and metre-UV checks); placed at (11.4, 1.6) rotated 90 so its rear faces the equipment-bay door; apron_cells() places 42 more floor_2x2 slabs on cells x -1..17, z -1..9 that the five areas do not already floor; the vehicle-area label moved from 1.5 m to 2.9 m so it sits above the 2.28 m roof.
- tools/check_r5.py (new, done-gate C9): the van is in the manifest and on disk, has its class size with a source, is placed inside the vehicle area, and the apron gives at least 40 cells. `--control` runs six altered cases that must each fail.
- Done-gate contract v11 (.claude/done/work/w_4989e0e3de9c/contract.json): C1 to C8 unchanged from v10, plus C9.
- Docs: client/assets/ASSET_LOG.md (van row, inventory 9 meshes / 1,944 triangles, scene 98 instances / 5,356 triangles), docs/REALISM-GROWTH-PLAN.md (R5 row), docs/HANDOFF.md.
- Evidence: receipts/R5/ (photo run on faab02c: level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on ebd9273 (C1 to C9).

Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/check_r5.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/assets/equipment/*.json, client/assets/ASSET_LOG.md, .claude/done/work/w_4989e0e3de9c/contract.json, receipts/R5/* (open every PNG), receipts/R4/checkpoints/*.png (before), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, `python tools/check_r5.py --control`, and the Godot scene audit `--headless --path client --script res://harness/scene_audit.gd -- --control`. A filmed run opens a Godot window off-screen. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Van size: does van.glb, read from its vertex positions, match the class size on every axis within the 10% tolerance, and do the parts match the cited figures (wheelbase, track, overhangs, tyre size)? Is every part a closed solid wound outward with metre UVs? Is the source real and correctly quoted? No brand, badge or make is shown.
2. Placement: is the van inside the vehicle area, on the ground, not intersecting a wall or the building, facing as described? Does the vehicle-area label still show the service's label text and stay readable?
3. Apron: are the 42 slabs real audited kit, on the 2 m grid, not overlapping the area floors or each other (no z-fighting), and under the budget? Does anything count floors or meshes in a way the apron breaks?
4. Checks: do check_kit and the scene audit really cover the van (real size, UVs, material, hash)? Can check_r5.py pass while the van or apron is missing from what Godot draws? Its controls must each fail.
5. Scope: did anything change other than the van, its data, its placement, the apron, the label height, check_r5.py, the contract and docs (no rule, service, HUD, material or lighting change)? Were the three existing props left byte for byte?
6. Look: name what still makes the frames read as unreal, with the view where it shows (for the founder's next steps).

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 285ms:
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
- [ ] Efficient algorithms (avoid O(n������) when O(n) possible)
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
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD
git status --short
git diff --stat b39f5ff -- client tools docs .claude/done
rg --files receipts/R5 receipts/R4/checkpoints' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 349ms:
005340f959941e722d49bcb2523edd37c22c4415
?? receipts/R5/round1-codex.md
 .claude/done/ACTIVE.json                        |   2 +-
 .claude/done/work/w_4989e0e3de9c/contract.json  |  70 ++++++++++++++++++++++
 .claude/done/work/w_4989e0e3de9c/lock.json      |   9 +++
 client/assets/ASSET_LOG.md                      |   5 +-
 client/assets/equipment/equipment-manifest.json |  14 +++++
 client/assets/equipment/real-dimensions.json    |   7 +++
 client/assets/equipment/van.glb                 | Bin 0 -> 52364 bytes
 client/assets/equipment/van.glb.import          |  45 ++++++++++++++
 client/levels/l1_home_base/home_base.gd         |  23 ++++++-
 docs/HANDOFF.md                                 |   1 +
 docs/REALISM-GROWTH-PLAN.md                     |   1 +
 docs/checks/R5-REVIEW-PROMPT.md                 |  26 ++++++++
 tools/build_equipment.py                        |  28 ++++++++-
 tools/check_r5.py                               |  76 ++++++++++++++++++++++++
 14 files changed, 300 insertions(+), 7 deletions(-)
receipts/R4/checkpoints\wide.png
receipts/R4/checkpoints\vehicle-area.png
receipts/R4/checkpoints\storage-close.png
receipts/R4/checkpoints\office.png
receipts/R4/checkpoints\equipment-close.png
receipts/R4/checkpoints\equipment-bay.png
receipts/R4/checkpoints\drying-storage.png
receipts/R4/checkpoints\dispatch.png
receipts/R5\round1-codex.md
receipts/R5\level-run.json
receipts/R5\l1-photo.service-evidence.json
receipts/R5\l1-photo.record.json
receipts/R5\client-output.txt
receipts/R5\checkpoints\wide.png
receipts/R5\checkpoints\vehicle-area.png
receipts/R5\checkpoints\storage-close.png
receipts/R5\checkpoints\office.png
receipts/R5\checkpoints\equipment-close.png
receipts/R5\checkpoints\equipment-bay.png
receipts/R5\checkpoints\drying-storage.png
receipts/R5\checkpoints\dispatch.png

codex
I�?Tm using the code-review skill. I�?Tll inspect the geometry, placement, screenshots and change scope, with a separate review of the checker coverage. The checkout has an untracked prior review file; I�?Tll form findings independently before reading it.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff b39f5ff -- client tools docs .claude/done' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'
Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 85
Get-Content -LiteralPath 'client/assets/ASSET_LOG.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/build_equipment.py'
Get-Content -LiteralPath 'client/levels/l1_home_base/home_base.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/assets/equipment/real-dimensions.json'
Get-Content -LiteralPath 'client/assets/equipment/equipment-manifest.json'
Get-Content -LiteralPath 'receipts/R5/level-run.json'
Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 384ms:
diff --git a/.claude/done/ACTIVE.json b/.claude/done/ACTIVE.json
index b1f03e3..8013cc2 100644
--- a/.claude/done/ACTIVE.json
+++ b/.claude/done/ACTIVE.json
@@ -1,7 +1,7 @@
 {
   "schema": "done/1",
   "by_identity": {
-    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_2a248b5175ae"
+    "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git": "w_4989e0e3de9c"
   },
   "created_at_utc": "2026-10-11T01:11:17Z"
 }
\ No newline at end of file
diff --git a/.claude/done/work/w_4989e0e3de9c/contract.json b/.claude/done/work/w_4989e0e3de9c/contract.json
new file mode 100644
index 0000000..5dd9214
--- /dev/null
+++ b/.claude/done/work/w_4989e0e3de9c/contract.json
@@ -0,0 +1,70 @@
+{
+  "schema": "done/1",
+  "work_id": "w_4989e0e3de9c",
+  "version": 11,
+  "supersedes": "w_2a248b5175ae",
+  "goal": "R5 yard and van on the L1 home base (docs/REALISM-GROWTH-PLAN.md, 'Real props' and the R4 review notes): a long-wheelbase high-roof van built in tools/build_equipment.py at the real size of its class (Toyota HiAce SLWB van, Toyota Australia spec table Aug 2025: 1950 mm wide, 2280 mm high, 5915 mm long, wheelbase 3860 mm), closed solids, metre UVs, logged in real-dimensions.json, equipment-manifest.json and ASSET_LOG, placed in the vehicle area backed up to the equipment-bay door; a concrete apron of audited 2 m floor kit around the building so the wide and area views stop at a yard, not grey; the vehicle-area label raised above the van roof. The van uses the audited equipment paint (no new material). check_kit, scene audit (real size, metre UVs, budget), material, look audits and the filmed L1 and photo runs pass; photo frames re-filmed in receipts/R5. No rule, service, HUD or lighting change; no download, no spend; local only, nothing pushed.",
+  "created_at_utc": "2026-10-11T23:53:50Z",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "baseline_observed": {
+    "head": "b39f5ffde118f70a0293776152f752c20488d4a7",
+    "branch": "main",
+    "dirty_count": 0
+  },
+  "criteria": [
+    {
+      "id": "C1",
+      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
+      "timeout": 600
+    },
+    {
+      "id": "C2",
+      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
+      "timeout": 300
+    },
+    {
+      "id": "C3",
+      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C4",
+      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C5",
+      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
+      "timeout": 900
+    },
+    {
+      "id": "C6",
+      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
+      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
+      "timeout": 600
+    },
+    {
+      "id": "C7",
+      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
+      "timeout": 300
+    },
+    {
+      "id": "C8",
+      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
+      "timeout": 600
+    },
+    {
+      "id": "C9",
+      "text": "The van and the apron are really in the scene: equipment-manifest.json lists van.glb; real-dimensions.json records its class size [1.950, 2.280, 5.915] m with the Toyota source; home_base.gd places van.glb in EQUIPMENT_PLACES inside the vehicle area (x 8..14, z 0..4); at least 40 apron floor cells are placed outside the five areas. Checked by tools/check_r5.py, which exits 1 if any of these is missing.",
+      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_r5.py",
+      "timeout": 60
+    }
+  ]
+}
\ No newline at end of file
diff --git a/.claude/done/work/w_4989e0e3de9c/lock.json b/.claude/done/work/w_4989e0e3de9c/lock.json
new file mode 100644
index 0000000..5880497
--- /dev/null
+++ b/.claude/done/work/w_4989e0e3de9c/lock.json
@@ -0,0 +1,9 @@
+{
+  "schema": "done/1",
+  "work_id": "w_4989e0e3de9c",
+  "contract_digest": "425b6973561de5a88741912080511f3b94ea009cd74a2938d62c1e9854771cda",
+  "baseline_head": "b39f5ffde118f70a0293776152f752c20488d4a7",
+  "identity_key": "main@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
+  "locked_at_utc": "2026-10-11T23:53:51Z",
+  "criteria_count": 9
+}
\ No newline at end of file
diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
index d47959b..cd7d0b7 100644
--- a/client/assets/ASSET_LOG.md
+++ b/client/assets/ASSET_LOG.md
@@ -8,6 +8,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
 | client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
 | client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
+| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
 | client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
 | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
@@ -17,7 +18,7 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
 | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
 
-Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 1,356 triangles derived from the GLB files by tools/check_kit.py since R2 (212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.
+Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.
 
 Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
 
@@ -27,6 +28,6 @@ Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit
 
 Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
 
-L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.
+L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.
 
 Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
diff --git a/client/assets/equipment/equipment-manifest.json b/client/assets/equipment/equipment-manifest.json
index 0ac4659..9e83f92 100644
--- a/client/assets/equipment/equipment-manifest.json
+++ b/client/assets/equipment/equipment-manifest.json
@@ -42,6 +42,20 @@
       "sha256": "6c2fc683dcdb3f234060dc7eaa228fe97c2d3932bbd1d156874cd1a6e365174d",
       "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
+    },
+    {
+      "name": "van",
+      "file": "van.glb",
+      "triangles": 588,
+      "dimensions_m": [
+        1.95,
+        5.915,
+        2.28
+      ],
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "148adf5441089dfc91757dbb8adfa71ff1cdcb41b6e107c1eedd528d7e079862",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
+      "licence": "project-owned, no third-party content"
     }
   ]
 }
\ No newline at end of file
diff --git a/client/assets/equipment/real-dimensions.json b/client/assets/equipment/real-dimensions.json
index fd4f5d0..cfa9005 100644
--- a/client/assets/equipment/real-dimensions.json
+++ b/client/assets/equipment/real-dimensions.json
@@ -24,6 +24,13 @@
       "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
       "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
       "size_m": [0.049, 0.028, 0.180]
+    },
+    "van.glb": {
+      "class": "long-wheelbase high-roof panel van (R5, vehicle area)",
+      "reference": "Toyota HiAce SLWB van",
+      "published": "1950 mm wide x 2280 mm high x 5915 mm long; wheelbase 3860 mm; track 1670 mm; front overhang 950 mm, rear overhang 1105 mm",
+      "source": "https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf (Toyota Australia spec table, Aug 2025, read 2026-10-12; carexpert.com.au gives the same figures)",
+      "size_m": [1.950, 2.280, 5.915]
     }
   }
 }
diff --git a/client/assets/equipment/van.glb b/client/assets/equipment/van.glb
new file mode 100644
index 0000000..605ee97
Binary files /dev/null and b/client/assets/equipment/van.glb differ
diff --git a/client/assets/equipment/van.glb.import b/client/assets/equipment/van.glb.import
new file mode 100644
index 0000000..4c6839c
--- /dev/null
+++ b/client/assets/equipment/van.glb.import
@@ -0,0 +1,45 @@
+[remap]
+
+importer="scene"
+importer_version=1
+type="PackedScene"
+uid="uid://cy0j3le4nqn0y"
+path="res://.godot/imported/van.glb-75af6d3b1aca49ad2f2b4dd64b95bec9.scn"
+
+[deps]
+
+source_file="res://assets/equipment/van.glb"
+dest_files=["res://.godot/imported/van.glb-75af6d3b1aca49ad2f2b4dd64b95bec9.scn"]
+
+[params]
+
+nodes/root_type=""
+nodes/root_name=""
+nodes/root_script=null
+mesh_library/use_node_names_as_mesh_names=false
+array_mesh/deduplicate_surfaces=true
+nodes/apply_root_scale=true
+nodes/root_scale=1.0
+nodes/import_as_skeleton_bones=false
+nodes/use_name_suffixes=true
+nodes/use_node_type_suffixes=true
+meshes/ensure_tangents=true
+meshes/generate_lods=true
+meshes/create_shadow_meshes=true
+meshes/light_baking=1
+meshes/lightmap_texel_size=0.2
+meshes/force_disable_compression=false
+skins/use_named_skins=true
+animation/import=true
+animation/fps=30
+animation/trimming=false
+animation/remove_immutable_tracks=true
+animation/import_rest_as_RESET=false
+import_script/path=""
+materials/extract=0
+materials/extract_format=0
+materials/extract_path=""
+_subresources={}
+gltf/naming_version=2
+gltf/embedded_image_handling=1
+gltf/texture_map_mode=1
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 9ca9268..1e52d8b 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -14,7 +14,7 @@ const MATERIALS := {
 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 const KIND := {
 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
-	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
+	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
 }
 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
@@ -36,11 +36,26 @@ const WALLS := [
 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
 ]
 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
-## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
+## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
+## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["van.glb", 11.4, 1.6, 90],
 ]
+## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
+## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
+static func apron_cells() -> Array:
+	var taken := {}
+	for id in AREAS:
+		for cell in AREAS[id]["floors"]:
+			taken[Vector2i(cell[0], cell[1])] = true
+	var out: Array = []
+	for x in range(-1, 18, 2):
+		for z in range(-1, 10, 2):
+			if not taken.has(Vector2i(x, z)):
+				out.append([x, z])
+	return out
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
@@ -136,8 +151,10 @@ func build_world() -> Node3D:
 		label.pixel_size = 0.005
 		label.outline_size = 12
 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
-		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
+		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 		world.add_child(label)
+	for cell in apron_cells():
+		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 	for w in WALLS:
 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 	for p in POSTS:
diff --git a/docs/HANDOFF.md b/docs/HANDOFF.md
index 9935576..769085f 100644
--- a/docs/HANDOFF.md
+++ b/docs/HANDOFF.md
@@ -14,6 +14,7 @@ Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filme
 - Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
 - Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
 - R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
+- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step. Review round 1 follows.
 - Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).
 
 ## Session 6, part 2: R2 equipment at real scale
diff --git a/docs/REALISM-GROWTH-PLAN.md b/docs/REALISM-GROWTH-PLAN.md
index 4a913db..80d7811 100644
--- a/docs/REALISM-GROWTH-PLAN.md
+++ b/docs/REALISM-GROWTH-PLAN.md
@@ -46,6 +46,7 @@ Three things make that happen, in order of effect per hour of work:
 | R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
 | R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
 | R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
+| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |
 
 ## Steps that need a founder decision
 
diff --git a/docs/checks/R5-REVIEW-PROMPT.md b/docs/checks/R5-REVIEW-PROMPT.md
new file mode 100644
index 0000000..a221dcc
--- /dev/null
+++ b/docs/checks/R5-REVIEW-PROMPT.md
@@ -0,0 +1,26 @@
+# R5 review brief (cross-vendor, yard and van)
+
+This is a quality-assurance review of step R5 of docs/REALISM-GROWTH-PLAN.md: a van at the real size of its class in the L1 vehicle area, and a concrete apron around the building so the views end at a yard instead of grey ground.
+
+You are an independent reviewer. R4 (photo mode) was cleared by review round 2 (receipts/R4/round2-codex.md, reviewed head 480ea28). R3 (textures, HDRI) has not started: it needs a download the founder has not approved. Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R5). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
+
+What changed (compare with b39f5ff: `git diff b39f5ff -- client tools docs .claude/done`):
+- tools/build_equipment.py: new prism_x helper and van(); the van is built from closed solids (load box, cab prism, bumpers, grille, four wheels, side window bands) with metre UVs, like the other props. The three existing prop files were NOT rebuilt (their bytes and manifest entries are unchanged; a fresh Blender export changes bytes but not geometry).
+- client/assets/equipment/van.glb (+ .import), equipment-manifest.json (van entry added), real-dimensions.json (van class size [1.950, 2.280, 5.915] m, source: Toyota Australia HiAce spec table Aug 2025 for the SLWB van: 1950 W, 2280 H, 5915 L, wheelbase 3860, track 1670, overhangs 950 front and 1105 rear; carexpert.com.au gives the same figures).
+- client/levels/l1_home_base/home_base.gd: "van.glb" in KIND as equipment (so it takes the audited equipment paint and the scene audit's real-size and metre-UV checks); placed at (11.4, 1.6) rotated 90 so its rear faces the equipment-bay door; apron_cells() places 42 more floor_2x2 slabs on cells x -1..17, z -1..9 that the five areas do not already floor; the vehicle-area label moved from 1.5 m to 2.9 m so it sits above the 2.28 m roof.
+- tools/check_r5.py (new, done-gate C9): the van is in the manifest and on disk, has its class size with a source, is placed inside the vehicle area, and the apron gives at least 40 cells. `--control` runs six altered cases that must each fail.
+- Done-gate contract v11 (.claude/done/work/w_4989e0e3de9c/contract.json): C1 to C8 unchanged from v10, plus C9.
+- Docs: client/assets/ASSET_LOG.md (van row, inventory 9 meshes / 1,944 triangles, scene 98 instances / 5,356 triangles), docs/REALISM-GROWTH-PLAN.md (R5 row), docs/HANDOFF.md.
+- Evidence: receipts/R5/ (photo run on faab02c: level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on ebd9273 (C1 to C9).
+
+Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/check_r5.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/assets/equipment/*.json, client/assets/ASSET_LOG.md, .claude/done/work/w_4989e0e3de9c/contract.json, receipts/R5/* (open every PNG), receipts/R4/checkpoints/*.png (before), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, `python tools/check_r5.py --control`, and the Godot scene audit `--headless --path client --script res://harness/scene_audit.gd -- --control`. A filmed run opens a Godot window off-screen. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.
+
+Check each requirement and say whether the evidence supports it:
+1. Van size: does van.glb, read from its vertex positions, match the class size on every axis within the 10% tolerance, and do the parts match the cited figures (wheelbase, track, overhangs, tyre size)? Is every part a closed solid wound outward with metre UVs? Is the source real and correctly quoted? No brand, badge or make is shown.
+2. Placement: is the van inside the vehicle area, on the ground, not intersecting a wall or the building, facing as described? Does the vehicle-area label still show the service's label text and stay readable?
+3. Apron: are the 42 slabs real audited kit, on the 2 m grid, not overlapping the area floors or each other (no z-fighting), and under the budget? Does anything count floors or meshes in a way the apron breaks?
+4. Checks: do check_kit and the scene audit really cover the van (real size, UVs, material, hash)? Can check_r5.py pass while the van or apron is missing from what Godot draws? Its controls must each fail.
+5. Scope: did anything change other than the van, its data, its placement, the apron, the label height, check_r5.py, the contract and docs (no rule, service, HUD, material or lighting change)? Were the three existing props left byte for byte?
+6. Look: name what still makes the frames read as unreal, with the view where it shows (for the founder's next steps).
+
+Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 9cb61cf..70f91c5 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -64,6 +64,15 @@ def prism(bm, profile_xz, y0, y1):
         f.smooth = abs(f.normal.y) < 0.5
 
 
+def prism_x(bm, profile_yz, x0, x1):
+    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
+    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
+
+
 def air_mover(bm):
     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
     cx, cz = -0.023, 0.235  # scroll centre
@@ -118,6 +127,23 @@ def moisture_meter(bm):
         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 
 
+def van(bm):
+    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
+    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
+    front, rear, half = -2.9575, 2.9575, 0.965
+    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
+    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
+    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
+    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
+    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
+    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
+    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
+        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
+            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
+    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
+    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
+
+
 def metre_uvs(bm):
     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
     uv = bm.loops.layers.uv.verify()
@@ -131,7 +157,7 @@ def metre_uvs(bm):
             l[uv].uv = (d.dot(u), d.dot(w))
 
 
-PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
+PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 
 
 def main():
diff --git a/tools/check_r5.py b/tools/check_r5.py
new file mode 100644
index 0000000..b1564e1
--- /dev/null
+++ b/tools/check_r5.py
@@ -0,0 +1,76 @@
+"""R5 presence check (done-gate C9): the van and the yard apron are really in the L1 home base.
+
+Reads the files the game loads and exits 1 if any of these is missing:
+  - equipment-manifest.json lists van.glb, and the file exists;
+  - real-dimensions.json records the van's class size [1.950, 2.280, 5.915] m with a source;
+  - home_base.gd places van.glb in EQUIPMENT_PLACES at a point inside the vehicle area (x 8..14, z 0..4);
+  - apron_cells() gives at least 40 floor cells outside the five areas (recomputed here from AREAS and the same range).
+The scene audit (harness/scene_audit.gd) checks real size, metre UVs, material and budget of what is placed; this check
+only proves the R5 pieces are placed at all. --control runs it on altered copies and requires each to fail.
+"""
+import json
+import os
+import re
+import sys
+
+ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
+EQ = os.path.join(ROOT, "client", "assets", "equipment")
+LEVEL = os.path.join(ROOT, "client", "levels", "l1_home_base", "home_base.gd")
+
+
+def problems(manifest, real, level, van_exists):
+    out = []
+    if not any(p.get("file") == "van.glb" for p in manifest.get("pieces", [])) or not van_exists:
+        out.append("van.glb is not in equipment-manifest.json or not on disk")
+    v = real.get("pieces", {}).get("van.glb", {})
+    if v.get("size_m") != [1.950, 2.280, 5.915] or not v.get("source"):
+        out.append("real-dimensions.json has no van class size [1.950, 2.280, 5.915] with a source")
+    m = re.search(r"const EQUIPMENT_PLACES := \[(.*?)\n\]", level, re.S)
+    places = re.findall(r'\["van\.glb", ([-\d.]+), ([-\d.]+), ', m.group(1)) if m else []
+    if not any(8 <= float(x) <= 14 and 0 <= float(z) <= 4 for x, z in places):
+        out.append("home_base.gd places no van.glb inside the vehicle area (x 8..14, z 0..4)")
+    areas = re.search(r"const AREAS := \{(.*?)\n\}", level, re.S)
+    taken = {(int(a), int(b)) for a, b in re.findall(r"\[(-?\d+), (-?\d+)\]", re.sub(r'"anchor": \[[^\]]*\]', "", areas.group(1)))} if areas else set()
+    rng = re.search(r"for x in range\((-?\d+), (-?\d+), 2\):\s*\n\s*for z in range\((-?\d+), (-?\d+), 2\):", level)
+    called = "for cell in apron_cells():" in level and 'world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))' in level
+    cells = [(x, z) for x in range(int(rng.group(1)), int(rng.group(2)), 2) for z in range(int(rng.group(3)), int(rng.group(4)), 2)
+             if (x, z) not in taken] if rng else []
+    if not called or len(cells) < 40:
+        out.append(f"apron: {len(cells)} floor cells outside the areas (need 40), placed by build_world: {called}")
+    return out
+
+
+def load():
+    with open(os.path.join(EQ, "equipment-manifest.json"), encoding="utf-8") as f:
+        manifest = json.load(f)
+    with open(os.path.join(EQ, "real-dimensions.json"), encoding="utf-8") as f:
+        real = json.load(f)
+    with open(LEVEL, encoding="utf-8") as f:
+        level = f.read()
+    return manifest, real, level, os.path.isfile(os.path.join(EQ, "van.glb"))
+
+
+def main():
+    manifest, real, level, exists = load()
+    found = problems(manifest, real, level, exists)
+    for p in found:
+        print("FAIL", p)
+    ok = not found
+    if "--control" in sys.argv:
+        cases = {
+            "van missing from the manifest": (dict(manifest, pieces=[p for p in manifest["pieces"] if p.get("file") != "van.glb"]), real, level, exists),
+            "van file missing": (manifest, real, level, False),
+            "van at half size in real-dimensions": (manifest, {**real, "pieces": {**real["pieces"], "van.glb": {**real["pieces"].get("van.glb", {}), "size_m": [0.975, 1.14, 2.9575]}}}, level, exists),
+            "van placed outside the vehicle area": (manifest, real, re.sub(r'\["van\.glb", [-\d.]+, [-\d.]+, ', '["van.glb", 2.0, 2.0, ', level), exists),
+            "apron never placed": (manifest, real, level.replace("for cell in apron_cells():", "for cell in []:"), exists),
+            "apron too small": (manifest, real, re.sub(r"for x in range\(-?\d+, -?\d+, 2\):", "for x in range(9, 15, 2):", level), exists),
+        }
+        for name, args in cases.items():
+            caught = bool(problems(*args))
+            print(("control %s: caught" if caught else "control %s: MISSED") % name)
+            ok = ok and caught
+    print("R5 CHECK:", "PASS" if ok else "FAIL")
+    sys.exit(0 if ok else 1)
+
+
+main()

 succeeded in 419ms:
# Realism, growth and expansion plan (draft v0.1, 11 October 2026)

Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
something people want to play and make part of their learning journey.

This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
one world state, many renderers (the service owns every rule); fictional data; included free inference only,
no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.

## Where we are (facts from the receipts)

- L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
- Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (first thought inside-out; R2 measured it and its faces point outward, so the dark look came from the pre-R1 lighting).
  No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  diagram, not a place.

## What "realism" means here, in plain words

A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
that looks like a business tool. Players should recognise the equipment from their own job.

Three things make that happen, in order of effect per hour of work:

1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
   can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
   space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
   and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
   sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
   has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
   then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
   service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
   Every visible fact must come from the service, so each of these is a renderer of state, never a rule.

## The free path (no decision needed, no spend)

| Step | What changes | Evidence that it worked |
|---|---|---|
| R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |

## Steps that need a founder decision

- D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  Recommendation: approve, same CC0 licence, logged per file like the textures.
- D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  document in this repo lists them. They must be written down before any art is judged. Recommendation:
  draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
- D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
- D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.

## Growth and expansion: what to build next, in manifest order

The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
to play, then the levels that make the world bigger.

1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
   decision card with four options, consequences from the service, return to home base with the change
   visible. This is the moment the game becomes a game.
2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
   This is the expansion level: it makes the world feel bigger than one yard.
4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
   baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
   screen (second branch, bigger bay).
6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
   L21 is a check, not a rebuild.

Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
simulation never creates professional status do not change.

## Order of work, next sessions

1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
   code, so it binds a new review). Record frame rate before and after.
3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
   rule. Build L2.
4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
5. D2 quality-bar points drafted for ratification.

## Risks

- R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  L22. Mitigation: presets (L22) and measure after every pass.
- R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
  detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
  decorative region with no operational data).
- R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
  where one exists (the texture check already does this).
# HANDOFF ���?" Restoration World

## Session 6, part 3: R4 photo mode and IICRC research (read this first)

Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filmed photo run.

- R3 (textures and the Poly Haven HDRI) waits for the founder: it needs a download, which needs the founder's word. R4 was done first.
- R4 (71780a8): five new camera views in home_base.gd (dispatch, drying storage, vehicle area, and close-ups from 1.6-1.9 m inside the equipment bay and drying storage). Camera poses only. client/harness/runs/l1-photo.json creates the fictional business and saves one frame per view (8 views).
- Receipts (08a9c06, receipts/R4): photo run ACCEPTED, 429 film frames decoded, 8 checkpoint frames at 1920x1080, film controls rejected; Phase 4 gate PASS.
- What the frames show (for the founder): the close-ups show the real-size air movers and LGR dehumidifiers clearly. Still unreal: the floor texture repeats in an obvious ring pattern, the vehicle area has no vehicle, and the yard ends in a grey void.
- verify on 08a9c06: C1-C4 and C6-C8 exit 0; C5 (the L1 filmed run) exit 1. It was the known stall, and this time the trace was kept: the run stopped at "capture wide: waiting for the frame to draw" (engine frame 153) and the film held 0 frames.
- Stall found and fixed. A heartbeat thread in run_executor.gd (RUN BEAT, every 5 s) showed that in a stall the engine keeps running (process frames rise about 26 a second) but stops drawing (drawn frames stuck at 18-20, or 155). Its main-thread half (RUN WINDOW) showed the cause: mode=1, can_draw=false, the film window was minimised. Godot does not draw a minimised window, so a capture waits for a frame that never comes. Loops on the uncommitted fix branch: 3 stalls in 8 runs, then 2 in 3 with the window report. The SDFGI/GPU guess was wrong. The founder said the film window kept coming to the front and interrupting other work, which is the likely source of the minimises.
- Fix: in Movie Maker mode only, the film window takes no focus (project.godot, window/size/no_focus.movie) and the run executor moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored off-screen and a RUN STEP line says so. run_level.py now keeps the whole client output in client-output.txt in every run's out directory. Controls: a run that minimises its own window at frame 40 fails (exit 1, can_draw=false) without the restore and passes with it (file restored byte for byte both times). With the fix: 6 of 6 and then 4 of 4 normal filmed runs passed; the window sat at x=5320, unfocused, drawing.
- Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
- Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
- R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step. Review round 1 follows.
- Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).

## Session 6, part 2: R2 equipment at real scale

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
- Cross-vendor review round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4): VERDICT BLOCKED, two BLOCKING findings in check_kit.py. (1) A sparse accessor could override every position with half its value; the checker read only the base buffer, so a half-size file passed. Fix: equipment files may use no glTF extension, no sparse accessor, no morph target and float positions only; controls (sparse halving, declared extension) caught; with the sparse refusal removed the control is reported missed (exit 1). (2) Closed parts were joined through shared points, so an inward shell touching the body at one vertex hid inside the body's positive volume. Fix: parts join through shared edges only; control (inward tetrahedron touching at one vertex) caught; with point joining restored it is reported missed (exit 1). Also from the review: the scene audit now measures each placed equipment mesh as Godot loaded it against the real size, a second reader beside check_kit; control (half size with half-size UVs, so metre UVs still hold) caught, missed with the check off (exit 1). check_kit: 13 controls; scene audit: 17. ASSET_LOG inventory total corrected (note 8). Notes kept as follow-ups: equipment is partly hidden by walls in the wide and office views and the moisture meter by the foreground wall in the equipment-bay view (6); flat paint, empty rooms and grey surroundings still read as a diagram (6); the benchmark ceiling and missing build digest (9).
- Cross-vendor review round 2 (receipts/R2/round2-codex.md, REVIEWED-HEAD 0ac2a92): VERDICT BLOCKED, one BLOCKING finding: check_kit measured every mesh in the file, so an unused full-size mesh hid a half-size mesh that the scene draws. Fix: an equipment file must have exactly one scene, no animation or skin, and every mesh drawn by a node of that scene; only drawn meshes are measured. Control (the reviewer's case) caught; with the refusal off it is reported missed (exit 1). check_kit: 14 controls. Note 8 fixed: the empty-post control now gives the post mesh path back, and an untouched world is audited after all controls (with the restore removed, that check fails with exit 1; with it, the equipment controls no longer report empty posts). Note 3: REALISM-GROWTH-PLAN.md now says the dehumidifier was not inside-out. Round 1 findings confirmed resolved.
- Cross-vendor review round 3 (receipts/R2/round3-codex.md, REVIEWED-HEAD 7491854): VERDICT BLOCKED, one BLOCKING finding: a second buffer embedded as a data URI held half-size data that is drawn, while check_kit read the full-size bytes in the BIN chunk. Fix: the equipment data layout is now an allow-list (one buffer stored in the BIN chunk with no uri, every buffer view inside it, every accessor inside its view); anything else is refused. Controls (data-URI buffer, accessor outside its view) caught; check_kit 16 controls. The scene audit's real-size check (Godot's own reader) stays as the second line.
- Cross-vendor review round 4 (receipts/R2/round4-codex.md, REVIEWED-HEAD 0d0b9c9): VERDICT CLEARED FOR USE, no blocking finding. All round 1 to 3 cases caught, each control reported missed when its fix is removed; the reviewer found no further glTF route by which check_kit reads different geometry from what Godot draws (a bounded result). Notes kept as follow-ups: NaN normals or UVs are not explicitly refused by check_kit or the scene audit (invalid glTF; robustness work); the wide view hides most equipment behind walls, the office view crops the storage label, and the moisture meter cannot be identified behind the equipment-bay foreground wall (camera views, plan step R4); flat paint, solid inlets, empty rooms and grey surroundings still read as unreal; the benchmark ceiling and missing build digest stay open. The plan introduction was corrected on the dehumidifier after the review (docs only). R2 is ready for the founder to accept.
- Filmed-run stall seen again on 12 Oct (receipt run on 054b321): the client was stopped at the 180 s cap with exit 1, the film grew to 625 MB with no finalised frames, and only the wide checkpoint was saved, so it stopped after the first capture. Its RUN STEP lines were printed to the console and not kept, so where it stopped is not known. The immediate re-run passed (281 frames). Follow-up: run_level.py should save the full client output to a file in the out directory whenever a run fails.
- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.

## Session 6: R1 lighting pass

Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.

- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
- Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
- Cross-vendor review round 2 (receipts/R1/round2-codex.md, REVIEWED-HEAD 6ce1729): VERDICT CLEARED FOR USE, no blocking finding. Round 1 finding resolved (13 look controls caught); film 282 frames decoded on 3dc6aee; benchmark above PRF-22. Notes carried as follow-ups: the frame still reads as a diagram (grey surroundings, empty rooms, primitive equipment, repeated floor); drying storage and dispatch are cropped in the close views; the benchmark receipts carry no exported-build digest; the plan named a Poly Haven HDRI and R1 used the built-in sky (the HDRI needs the founder's word); internal waits inside called methods are not traced. R1 is ready for the founder to accept.
- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
- D2 draft: docs/checks/ART-QUALITY-BAR.md lists the seven quality-bar points, taken from Spec 03 section 9.3 "Visual language" (seven design goals). That these are the manifest's seven points is an inference for the founder to confirm. Spec 03 says stylised-realistic, not unnecessarily photorealistic; the draft flags this against the realism goal.
- L2 exact checks: docs/checks/L2-exact-checks.md (draft, committed after the R1 review). The founder approves them before L2 is built.

## Session 5, part 2: L1 built

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
- Service (worktree D:/ug-wt-rw-service, branch rw/uni-2951-service, commit b21b9322 on top of 29974287, 36e1e6d7, 1d982737 and 8deff5f5): `create-business` command (exact key set; address line1/suburb/region/postcode/country). The service owns the address rule: country AU or NZ, region an AU state/territory code or an NZ region name, postcode four digits; a refused address returns `invalid-address` with a reason (`country-outside-au-nz`, `region-unknown`, `postcode-invalid`), HTTP 400, and the attempt log now carries that reason. Currency (AUD/NZD), time zone (per AU state; Pacific/Auckland), four separate zero stats (Reputation, Business Credits, Capability, Industry Contribution) and the five home-base areas are set by the service; a client-supplied currency, stat or area is an invalid command; one business only; the address check runs before the "already exists" check. The command needs the `owner` role; the single local test identity holds `technician` and `owner`. Schema v1 extended (business, homeBase, Country, Currency, AreaId, AddressReason); rw_types.gd regenerated (gains `create_business`). check.cmd: 118 vitest tests and strict tsc pass, exit 0 (106 at 1d982737; rounds 1 to 3 added the region regression, enum reachability, frozen-event and frozen-attempt cases).
- Client: client/levels/l1_home_base/home_base.gd (main scene; the Phase 4 placeholder client/main was removed) builds the home base from the kit: 18 floor slabs, 21 walls (6 with doors), 9 posts, 7 equipment props with a new untextured material client/assets/materials/equipment_paint.tres; five areas (office, dispatch, equipment bay, drying storage; vehicle area is an open slab) labelled from the service's homeBase.areas; owner camera tilts and zooms from a wide start to the wide shot over 3 s; client/ui/hud.gd shows the six-item nav, the four-stat header and a service panel, every value from the service state ("-" when the service holds none); `displayed_state()` returns what is on screen. 8 gdUnit tests pass (three new: create_business wire shape; HUD shows only service values; HUD snapshot reads the labels, not a cache).
- Filmed run: client/harness/runs/l1-home-base.json, four raw commands (valid AU profile accepted; US address refused `invalid-address`/`country-outside-au-nz`; profile missing its postcode refused `invalid-command`; second NZ profile refused `invalid-stage`), 30 assertions, checkpoints wide (after action 1), office (after 3), equipment-bay (after 4). tools/run_level.py (new) films with Movie Maker at 30 fps 1920x1080, saves a frame per checkpoint after moving the camera to that view, accepts the record with check_completion against the service attempt log, compares the display snapshot at each checkpoint with the recorded service state (RUL-1), checks the film (declared frames must equal frame chunks present) and the frames (resolution, not blank), and runs fifteen controls. Result: ACCEPTED, 30/30, 281 frames, LEVEL RUN: PASS (receipts/L1/level-run.json, record, service evidence, checkpoints/*.png). run.avi (size and sha256 recorded in level-run.json for the current film) stays on disk and is gitignored.
- Audits: client/harness/scene_audit.gd (new): nothing draws except MeshInstance3D and Label3D nodes (a CSG shape, MultiMesh, particles, sprite or decal fails); every mesh is from an audited kit/equipment .glb (a primitive is a placeholder), has geometry, carries the audited material for its kind, metre UVs (every triangle edge as long in UV as in metres), five area anchors and labels, on-screen triangles under 150,000. Result: 55 meshes, 1,032 triangles, PASS, 15 controls caught. material_audit.gd now also checks normal_scale = 1 and the untextured material: PASS, 3 materials, 12 controls caught. These close review A2 notes 3, 4, 5 and 6.
- Phase 4 gate: 14/14 PASS including 6 controls (receipts/phase4/, re-run after the round 1 fixes; the receipts name the client commit they were run on).
- Performance: tools/bench.py on the exported player with the home base scene, record-only (receipts/L1/l1-bench.json; numbers vary with desktop load). A defect found on the way: with a relative `--out` (as `--out receipts/L1`) the release player ran the whole measurement and then crashed with exit 3221225477 (0xC0000005) writing its report, 5 runs of 5; with an absolute path it passed 5 of 5. Cause: FileAccess.open fails on a relative OS path in the exported player and the report was written through the null handle. Fix: bench.py makes the path absolute, benchmark.gd refuses a relative path and checks the file handle (exit 4 with an error on stderr instead of a crash); the player was re-exported and the gate re-run; control: the new player given a relative path exits 4 with no file and no crash. Official run with the live service: 43,479 frames, 144.9 avg fps, 141.5 one-percent-low fps, 0 stalls (receipts/L1/l1-bench.json). An earlier guess (an HTTP read in flight during the scene swap, in client/core/http_json.gd) was reverted: it did not change the outcome.
- Done-gate contract w_bf94c672e16a (v6, supersedes v5 w_53cfabe1dcef; 5 criteria: service checks via tools/service_check.py, types current, material audit, scene audit, filmed run). v5 could never pass: donectl runs recipes with a System32-only PATH and no APPDATA, so node, godot_console, the version-control binary and the per-user Pillow were all invisible (C1, C2, C5 failed at 35d62ef and 76b03c4). Fixed in 76b03c4 (frame check reads PNGs with the standard library) and a523837 (tools fall back to the WinGet link under USERPROFILE and the standard Node and Git install directories). verify at a523837: C1..C5 all exit 0 (logs under ~/.cache/donectl/w_bf94c672e16a/). The gate state file .claude/done/work/*/state.json is now untracked (verify rewrites it, which dirtied the tree); the result for the final commit is re-run there.
- Cross-vendor review round 1 (receipts/L1/round1-codex.md, REVIEWED-HEAD 7814ce6): `VERDICT: BLOCKED`, six BLOCKING findings: (1) AU region membership used `in` on a plain object, so `toString`/`constructor`/`__proto__` pass as regions, the service commits revision 1 and then throws with no attempt logged (scenario.ts:142, world-service.ts:171); (2) scene audit ignores `material_override` (scene_audit.gd:69); (3) a procedural ArrayMesh given an audited resource path passes as kit (scene_audit.gd:59); (4) HUD `displayed()` returns the cached `_shown`, not the label text (hud.gd:73/89); (5) schema parity tests check AU/AUD membership, not the complete reachable sets (schema.test.ts:66); (6) level-run.json names client 98ad4dd (dirty tree at filming), not the reviewed code (BRIEF.md:59). Notes (not blocking): address check is format only; film checker does not decode frame payloads; instance scale escapes the UV check; world-service.test.ts:339 compares two JSON copies; material audit checks three texture slots while ASSET_LOG says every slot; ASSET_LOG still said texture approval pending. Round 2 follows the fixes.
- Round 1 fixes (client commit after dfafee6; service 36e1e6d7): (1) addressReason uses Object.hasOwn; regression cases for toString/constructor/__proto__/hasOwnProperty/valueOf in scenario.test.ts and world-service.test.ts (refused region-unknown, logged 400, nothing committed; they fail with the old check). (2) scene_audit.gd fails any instance with material_override or material_overlay; control: material_override on a floor. (3) scene_audit.gd loads every audited .glb from disk, hashes each surface's arrays and requires every placed surface to match one of its file's hashes; control: a BoxMesh ArrayMesh given the path floor_2x2.glb::forged and the floor material. (4) hud.gd displayed() reads the nav buttons, stat labels and the service-panel value labels back from the controls (the service panel is now a two-column grid of labels); gdUnit test test_hud_displayed_reads_the_labels_not_a_cache edits a label behind the HUD's back and expects the snapshot to follow it; 8/8 tests pass. (5) schema.test.ts compares the complete Country and Currency sets produced by the AU and NZ paths with the enums. (6) run_level.py records client_tree_clean and service_tree_clean (porcelain status, receipts and .claude/done excluded) beside the commit hashes, and receipts/L1 is re-filmed on committed code so level-run.json names the reviewed client commit with a clean tree. Notes fixed too: film frame chunks must carry JPEG images (control: sixty empty chunks); instance scale is a scene-audit finding (control: floor scaled by two); the untextured material check covers every texture slot; world-service.test.ts:339 compares with the original attempts; ASSET_LOG records the founder's texture OK. Scene audit: 55 meshes, 1,032 triangles, 10 controls caught; material audit 12 controls caught. Not re-done: receipts/L1/l1-bench.json (record-only) was recorded on the pre-round-1 player build; the Phase 4 gate re-exports the player and records its own benchmark.
- Cross-vendor review round 2 (receipts/L1/round2-codex.md, REVIEWED-HEAD eb1b569): `VERDICT: BLOCKED`, two BLOCKING findings: (1) the scene audit accepts a material by its resource path, so a ShaderMaterial that takes over the canonical floor path passes (scene_audit.gd:82); it must compare the attached material with the one on disk. (2) schema parity has no whole-set reachability test for CommandType, Choice and ServiceMode (schema.test.ts:21). Notes: film check accepts JPEG markers with no image between them; accepted events are mutable in process through service.events (scenario.ts:103); the scale check skips the World root (scene_audit.gd:149); HANDOFF counts in the first bullets were stale (now corrected). All six round 1 findings were confirmed resolved: 55 meshes, 1,032 triangles, 10 scene controls and 12 material controls caught; 4 actions, 30 assertions, 10 run controls; 281 frames decode; the film hash matches. Round 3 follows the fixes.
- Round 2 fixes (client commit after e54b929; service 29974287): (1) scene_audit.gd loads each audited material from disk past the resource cache (CACHE_MODE_IGNORE) and requires the attached material to equal it property by property, resources compared by path; control: a ShaderMaterial that takes over the floor path, caught. (2) schema.test.ts proves CommandType, Choice and ServiceMode are exactly the accepted sets (an extra enum value fails). Notes: frame chunks must hold a JPEG with a frame header and a scan, at least 1 KiB (control: bare markers, caught); the scale check includes the World root (control: root scaled by two, caught); accepted events are frozen through their address (tests assert the TypeError). Scene audit: 12 controls caught; filmed run: 11 controls.
- Cross-vendor review round 3 (receipts/L1/round3-codex.md, REVIEWED-HEAD 95fbc62): `VERDICT: BLOCKED`, one BLOCKING finding: a CSGBox3D or a MultiMeshInstance3D added to the world is never collected (home_base.gd _meshes gathers MeshInstance3D only), so it escapes every check and the triangle count. Notes: the film checker accepted JPEG markers with padding between them (12); attempt entries were frozen one level deep (13); HANDOFF first bullets still said ten run controls and seven scene controls, and "every mesh" was too broad (14); the geometry hash ignored the primitive type and nested resources compare by path (6); the address and time-zone rules cover AU states and NZ regions, not Broken Hill or the Chatham Islands (3, 4; the L1 fixture is Brisbane, no change). All round 2 findings confirmed resolved; 117/117 service tests; all 281 frames decoded independently.
- Round 3 fixes (client commit after 2b12e91; service b21b9322): (1) scene_audit.gd fails any VisualInstance3D in the world that is not a MeshInstance3D or a Label3D; controls: a CSGBox3D, a MultiMesh of boxes. Notes fixed too: the geometry hash covers the primitive type (control: the floor arrays drawn as lines); run_level.py walks every frame's JPEG marker segments (lengths must chain; quantisation and Huffman tables; frame header at 1920x1080; a scan with at least 1 KiB of data; end marker; controls: markers around padding, a well-formed JPEG at half resolution; the real film still passes); world-service.ts deep-freezes every attempt entry (test writes to input and state, both throw; shown to fail without the fix); counts and the "every mesh" wording corrected here, in L1-exact-checks and ASSET_LOG. Not changed: address and time-zone coverage (notes 3, 4) stays as the manifest words it, AU or NZ only, per-state zones. Scene audit: 15 controls caught; filmed run: 13 controls; 118 service tests. Round 4 follows.
- Cross-vendor review round 4 (receipts/L1/round4-codex.md, REVIEWED-HEAD 7b4843f; started by the Phase 4 harness session at the founder's request, committed here): `VERDICT: BLOCKED`, one BLOCKING finding: the film check walked JPEG segments without decoding, so 60 hollow payloads (empty tables, size-only frame header, padding for a scan) passed while a decoder rejects them. Notes: the scene controls after the path-takeover control also reported a floor-material mismatch (6); address validation is format only (3); material equality compares texture paths, not pixels (5); RUL-1 is checked at checkpoints (8). Round 3 finding confirmed resolved; 15 scene controls and 13 run controls pass.
- Round 4 fixes: (1) client/harness/film_decode.gd decodes every frame chunk with Godot's JPEG decoder and requires 1920x1080 and at least 50 colours on a 64 x 36 sample grid (the L1 film's poorest frame shows 106; a decodable JPEG whose scan is padding shows 5); run_level.py uses it in place of the Python structure walk, failing closed if Godot cannot run; controls: the reviewer's hollow payloads, a decodable JPEG at half resolution, a decodable JPEG with no picture (fifteen run controls in all). (2) scene_audit.gd gives the floor path back to the original material after the takeover control and audits an untouched world to prove nothing leaked. (3) run_level.py stops the whole Godot process tree if the filmed client times out (the WinGet shim had left the engine running after a timeout; two verifies hung at 23:20 and 23:32 on 11 Oct, cause not found, a direct run of the same recipe in the gate environment passed in 43.5 s). Round 5 follows.
- L1 CLEARED. Cross-vendor review round 5 (receipts/L1/round5-codex.md, REVIEWED-HEAD 71afd2a): `VERDICT: CLEARED FOR USE`, no blocking finding. Evidence bound to that head: filmed run on bfc5bc2 (ACCEPTED, 281 frames all decoded, 15 run controls; only receipt files changed after filming), Phase 4 gate 14/14, donectl verify PASS with C1 to C5 PROVEN, service b21b9322 (118 tests). Notes carried as follow-ups, none blocking: address validation is format only (postcode 0000 accepted; the accented NZ region Manawat������-Whanganui is refused); display snapshots are checked at checkpoints, not every frame; the scene audit hash ignores blend shapes (no bypass shown); png_check does not verify PNG checksums (the receipt PNGs decode); one service test title names time-zone, stat and area tampering but exercises currency and homeBase only. Under the manifest DONE rule L1 now has every item; the founder accepting this receipt closes it. Pushing needs ship.py with a review of the exact commit pushed; HEAD carries receipt and HANDOFF commits after 71afd2a, so pushing HEAD needs a fresh review, or 71afd2a is pushed itself.
- Founder goal set this part: growth, expansion and realism. Plan written at docs/REALISM-GROWTH-PLAN.md (draft v0.1; free lighting pass first, then L2; decisions D1 to D4 listed there). The `/spm` skill is user-invoked only, so the plan was written as ordinary work.

Open from L1: the dehumidifier prop renders dark from every side (faces likely inside-out in tools/build_equipment.py); left as a follow-up because the equipment files are reviewed Phase 5 artefacts. No vehicle mesh exists; the vehicle area is a labelled slab. Equipment props still have no UVs or textures.

Founder decisions open: sending commits to the remote (unchanged from Session 4; a review binds to the exact commit, and the service branch now carries 1d982737, 36e1e6d7, 29974287 and b21b9322 unpushed). Next: L2 (technician claim) and L3 (workforce) both list L1 as their only prerequisite; write their exact checks and show them before building.

---

## Session 5 update

Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.

Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.

# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

 succeeded in 425ms:
"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).

Run:  blender --background --python tools/build_equipment.py -- <out dir>
Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
UV as in metres), the same rule as the room kit.
Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
"""
import bpy
import bmesh
import hashlib
import json
import math
import os
import sys
from mathutils import Matrix, Vector

OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("equipment")


def clear():
    bpy.ops.object.select_all(action="SELECT")
    bpy.ops.object.delete()


def box(bm, lo, hi, bevel=0.0):
    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
    size = Vector(hi) - Vector(lo)
    center = (Vector(hi) + Vector(lo)) / 2
    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
    if bevel > 0:
        verts = made["verts"]
        edges = list({e for v in verts for e in v.link_edges})
        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)


def cylinder(bm, radius, lo, hi, axis, center, segments=20):
    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
    depth = hi - lo
    mid = (lo + hi) / 2
    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
    at = Vector(center)
    at["xyz".index(axis)] = mid
    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
                                 matrix=Matrix.Translation(at) @ rot)
    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
    for f in {f for v in made["verts"] for f in v.link_faces}:
        f.normal_update()
        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat


def prism(bm, profile_xz, y0, y1):
    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
        f.normal_update()
        f.smooth = abs(f.normal.y) < 0.5


def prism_x(bm, profile_yz, x0, x1):
    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
    face = bm.faces.new(verts)
    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))


def air_mover(bm):
    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
    cx, cz = -0.023, 0.235  # scroll centre
    pts = []
    steps = 28
    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
        t = 1.5 * math.pi * k / steps
        r = 0.150 + 0.045 * k / steps
        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
    x_out = 0.203
    bottom = pts[-1][1]
    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
    prism(bm, profile, -0.13, 0.13)
    for side in (-1, 1):  # air inlets on both sides
        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
        cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
    cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
    for y in (-0.2025, 0.1675):  # skids
        box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
        box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
    for x in (-0.12, 0.10):  # handle posts and bar
        box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
    cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)


def dehumidifier(bm):
    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
    box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
    for k in range(7):  # grille louvres
        z = 0.33 + k * 0.07
        box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
    box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
    for x in (-0.2825, 0.2825):  # rear wheels
        cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
    cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
    for x in (-0.2, 0.2):  # front feet
        box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
    for x in (-0.2, 0.2):  # handle posts at the back
        box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
    cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar


def moisture_meter(bm):
    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
    box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
    box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
    box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
    for x in (-0.008, 0.008):  # pins
        cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)


def van(bm):
    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
    front, rear, half = -2.9575, 2.9575, 0.965
    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)


def metre_uvs(bm):
    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
    uv = bm.loops.layers.uv.verify()
    for f in bm.faces:
        a, b, c = (l.vert.co for l in f.loops)
        u = (b - a).normalized()
        n = (b - a).cross(c - a).normalized()
        w = n.cross(u)
        for l in f.loops:
            d = l.vert.co - a
            l[uv].uv = (d.dot(u), d.dot(w))


PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}


def main():
    os.makedirs(OUT, exist_ok=True)
    manifest = []
    for name, build in PIECES.items():
        clear()
        bm = bmesh.new()
        build(bm)
        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
        metre_uvs(bm)
        mesh = bpy.data.meshes.new(name)
        bm.to_mesh(mesh)
        bm.free()
        obj = bpy.data.objects.new(name, mesh)
        bpy.context.collection.objects.link(obj)
        bpy.context.view_layer.objects.active = obj
        obj.select_set(True)
        path = os.path.join(OUT, name + ".glb")
        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
        with open(path, "rb") as f:
            digest = hashlib.sha256(f.read()).hexdigest()
        manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
                         "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
class_name RWHomeBase
extends Node3D
## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().

const KIT := "res://assets/kit/"
const EQUIPMENT := "res://assets/equipment/"
const MATERIALS := {
	"floor": "res://assets/materials/concrete_floor.tres",
	"wall": "res://assets/materials/beige_wall.tres",
	"equipment": "res://assets/materials/equipment_paint.tres",
}
## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
const KIND := {
	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
}
## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
## vehicle area an open slab east of the bay (x 8..14).
const AREAS := {
	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
}
## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
const WALLS := [
	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
]
const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
const EQUIPMENT_PLACES := [
	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
	["van.glb", 11.4, 1.6, 90],
]
## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
static func apron_cells() -> Array:
	var taken := {}
	for id in AREAS:
		for cell in AREAS[id]["floors"]:
			taken[Vector2i(cell[0], cell[1])] = true
	var out: Array = []
	for x in range(-1, 18, 2):
		for z in range(-1, 10, 2):
			if not taken.has(Vector2i(x, z)):
				out.append([x, z])
	return out
## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
const VIEWS := {
	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
}
const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
const TILT_ZOOM_S := 3.0
const VIEW_MOVE_S := 1.0
const REFRESH_S := 1.0

signal camera_arrived

var _client: RWServiceClient
var _hud: RWHud
var _cam: Camera3D
var _labels := {}
var _from: Array = []
var _to: Array = []
var _t := 0.0
var _dur := 0.0
var _moving := false


func _ready() -> void:
	add_child(build_world())
	add_child(build_environment())
	add_child(build_sun())
	_cam = Camera3D.new()
	add_child(_cam)
	_cam.make_current()
	_set_pose(VIEWS["wide-start"])
	_hud = RWHud.new()
	add_child(_hud)
	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
	_client = RWServiceClient.new(url)
	add_child(_client)
	_client.state_changed.connect(_show)
	var timer := Timer.new()
	timer.wait_time = REFRESH_S
	timer.autostart = true
	timer.timeout.connect(func() -> void: _client.refresh())
	add_child(timer)
	await refresh()
	await show_view("wide", TILT_ZOOM_S)


## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
static func build_environment() -> WorldEnvironment:
	var env := WorldEnvironment.new()
	env.name = "Environment"
	env.environment = load(ENVIRONMENT)
	return env


## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
## The physical sky takes its sun position and colour from this light.
static func build_sun() -> DirectionalLight3D:
	var sun := DirectionalLight3D.new()
	sun.name = "Sun"
	sun.rotation_degrees = Vector3(-55, 35, 0)
	sun.light_color = Color(1.0, 0.96, 0.9)
	sun.light_energy = 1.3
	sun.light_angular_distance = 0.5
	sun.shadow_enabled = true
	sun.directional_shadow_max_distance = 60.0
	return sun


## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
func build_world() -> Node3D:
	var world := Node3D.new()
	world.name = "World"
	for id in AREAS:
		var area := Node3D.new()
		area.name = "area_" + id  # ":" is not allowed in a node name
		var anchor: Array = AREAS[id]["anchor"]
		area.position = Vector3(anchor[0], 0, anchor[1])
		world.add_child(area)
		for cell in AREAS[id]["floors"]:
			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
		var label := Label3D.new()
		label.name = "label_" + id
		label.text = ""
		label.font_size = 64
		label.pixel_size = 0.005
		label.outline_size = 12
		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
		world.add_child(label)
	for cell in apron_cells():
		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
	for w in WALLS:
		world.add_child(_place(w[0], w[1], w[2], w[3]))
	for p in POSTS:
		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
	for e in EQUIPMENT_PLACES:
		world.add_child(_place(e[0], e[1], e[2], e[3]))
	return world


## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
	piece.position = Vector3(x, 0, z)
	piece.rotation_degrees = Vector3(0, rot_deg, 0)
	var mat: Material = load(MATERIALS[KIND[file]])
	for mi in _meshes(piece, []):
		for i in mi.mesh.get_surface_count():
			mi.set_surface_override_material(i, mat)
	return piece


static func _meshes(node: Node, out: Array) -> Array:
	if node is MeshInstance3D:
		out.append(node)
	for child in node.get_children():
		_meshes(child, out)
	return out


## Reads the service and renders what it returned.
func refresh() -> Dictionary:
	return await _client.refresh()


func _show(state: Dictionary) -> void:
	_hud.show_state(state)
	var areas: Array = []
	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
		areas = state.homeBase.get("areas", [])
	for id in AREAS:
		var text := ""
		for a in areas:
			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
				text = String(a.get("label", ""))
		var label: Label3D = get_node_or_null("World/label_" + id)
		if label != null:
			label.text = text


## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
func displayed_state() -> Dictionary:
	var shown := _hud.displayed()
	var labels := {}
	for id in AREAS:
		var label: Label3D = get_node_or_null("World/label_" + id)
		labels[id] = label.text if label != null else ""
	shown["area_labels"] = labels
	return shown


## Moves the owner camera to a named view over `seconds`, then returns.
func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
	if not VIEWS.has(view):
		push_error("unknown camera view: " + view)
		return
	_from = [_cam.position, _target(), _cam.fov]
	_to = VIEWS[view]
	_t = 0.0
	_dur = maxf(seconds, 0.001)
	_moving = true
	await camera_arrived


## Returns once the opening tilt-and-zoom (or any camera move) has finished.
func camera_ready() -> void:
	if _moving:
		await camera_arrived


func _process(delta: float) -> void:
	if not _moving:
		return
	_t = minf(_t + delta, _dur)
	var k := smoothstep(0.0, 1.0, _t / _dur)
	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
	if _t >= _dur:
		_moving = false
		camera_arrived.emit()


func _set_pose(pose: Array) -> void:
	_cam.position = pose[0]
	_cam.look_at(pose[1])
	_cam.fov = pose[2]
	set_meta("look_target", pose[1])


func _target() -> Vector3:
	return get_meta("look_target", Vector3.ZERO)

 succeeded in 403ms:
{
  "purpose": "Real class dimensions for each equipment prop (R2, docs/REALISM-GROWTH-PLAN.md). tools/check_kit.py reads each .glb's size from its vertex positions and requires every axis within tolerance of size_m. tools/build_equipment.py does not read this file, so the builder cannot set its own target.",
  "axes": "size_m is [x, y, z] in the GLB (glTF, y up): x = width, y = height, z = depth. In Godot the prop's front faces +z (toward the owner camera).",
  "tolerance": 0.1,
  "read_on": "2026-10-12",
  "pieces": {
    "air_mover.glb": {
      "class": "centrifugal (snail-shell) carpet air mover, 1/2 hp, with handle",
      "reference": "B-Air VP-50H",
      "published": "16 in x 16 in x 19.5 in (L x W x H)",
      "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",
      "size_m": [0.406, 0.495, 0.406]
    },
    "dehumidifier.glb": {
      "class": "low-grain refrigerant (LGR) commercial dehumidifier on wheels",
      "reference": "Dri-Eaz LGR 3500i (F411)",
      "published": "24 in W x 40.5 in H x 23 in D",
      "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",
      "size_m": [0.610, 1.029, 0.584]
    },
    "moisture_meter.glb": {
      "class": "hand-held pin moisture meter, lying flat",
      "reference": "Protimeter Mini (BLD2000)",
      "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
      "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
      "size_m": [0.049, 0.028, 0.180]
    },
    "van.glb": {
      "class": "long-wheelbase high-roof panel van (R5, vehicle area)",
      "reference": "Toyota HiAce SLWB van",
      "published": "1950 mm wide x 2280 mm high x 5915 mm long; wheelbase 3860 mm; track 1670 mm; front overhang 950 mm, rear overhang 1105 mm",
      "source": "https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf (Toyota Australia spec table, Aug 2025, read 2026-10-12; carexpert.com.au gives the same figures)",
      "size_m": [1.950, 2.280, 5.915]
    }
  }
}
{
  "blender": "4.5.10 LTS",
  "pieces": [
    {
      "name": "air_mover",
      "file": "air_mover.glb",
      "triangles": 544,
      "dimensions_m": [
        0.406,
        0.405,
        0.495
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "01e521c216330f8033b3ad58a3a05f8cc2897ff642950e943372bcf05b02de06",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "dehumidifier",
      "file": "dehumidifier.glb",
      "triangles": 592,
      "dimensions_m": [
        0.61,
        0.571,
        1.029
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "6077d2fa3b930b0c971487ea41a12b310e525feb2e7887c37758a60250c5fde9",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "moisture_meter",
      "file": "moisture_meter.glb",
      "triangles": 136,
      "dimensions_m": [
        0.049,
        0.18,
        0.028
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "6c2fc683dcdb3f234060dc7eaa228fe97c2d3932bbd1d156874cd1a6e365174d",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    },
    {
      "name": "van",
      "file": "van.glb",
      "triangles": 588,
      "dimensions_m": [
        1.95,
        5.915,
        2.28
      ],
      "dimensions_axes": "Blender x, y, z (z up)",
      "sha256": "148adf5441089dfc91757dbb8adfa71ff1cdcb41b6e107c1eedd528d7e079862",
      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
      "licence": "project-owned, no third-party content"
    }
  ]
}
{
  "client_commit": "faab02c980249cc967f4120c19f18ff928989356",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-photo",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    428,
    428
  ],
  "avi_sha256": "c994fd621b8dd63c2ba786fb135d0de7abf2be7cdd1c3635a5a451fa334cdbc5",
  "avi_bytes": 74775564,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "dispatch": "checkpoints\\dispatch.png",
    "equipment-bay": "checkpoints\\equipment-bay.png",
    "drying-storage": "checkpoints\\drying-storage.png",
    "vehicle-area": "checkpoints\\vehicle-area.png",
    "equipment-close": "checkpoints\\equipment-close.png",
    "storage-close": "checkpoints\\storage-close.png"
  },
  "controls": {
    "display shows a business name the service never held": true,
    "display shows a stat value the service never held": true,
    "display shows a field the service does not hold": true,
    "checkpoint without a display snapshot": true,
    "missing checkpoint frame": true,
    "blank checkpoint frame": true,
    "checkpoint frame at the wrong resolution": true,
    "film truncated to its header": true,
    "film that is not an AVI": true,
    "film whose frame chunks hold no images": true,
    "film whose frame chunks hold bare JPEG markers": true,
    "film whose frames hold JPEG markers around padding": true,
    "film whose frames are hollow JPEG segments": true,
    "film whose frames are JPEGs at half the run resolution": true,
    "film whose frames decode but show no picture": true
  },
  "verdict": "PASS"
}
PASS service_tests_and_typecheck
deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:03:49 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m10:03:49 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m

PASS generated_types_match_fresh_generation
TYPES CURRENT: rw_types.gd matches a fresh generation byte for byte

PASS control_edited_types_rejected
STALE TYPES at line 12:
  have: const STAGE_CONSEQUENCE := "complete"
  want: const STAGE_CONSEQUENCE := "consequence"

PASS client_scripts_parse
ok   res://core/boot.gd
ok   res://core/http_json.gd
ok   res://core/rw_types.gd
ok   res://core/service_client.gd
ok   res://debug/debug_console.gd
ok   res://debug/run_executor.gd
ok   res://harness/benchmark.gd
ok   res://harness/bench_scene.gd
ok   res://harness/film_decode.gd
ok   res://harness/look_audit.gd
ok   res://harness/material_audit.gd
ok   res://harness/probe.gd
ok   res://harness/scene_audit.gd
ok   res://levels/l1_home_base/home_base.gd
ok   res://tests/test_rw_types.gd
ok   res://tests_control/test_must_fail.gd
ok   res://ui/hud.gd
PARSE CHECK: ALL OK

PASS control_broken_script_fails_parse
FAIL res://broken.gd

godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
    + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
ERROR: Failed to load script "res://broken.gd" with error "Parse error".



PARSE CHECK: 1 FAILED

PASS gdunit_client_tests_pass
 PASSED[0m[38;2;100;149;237m 4ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 5ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 61ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 61ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_72/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_72/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 5ms[0m
  [38;2;0;206;209m[1m[4mReport:[0m
  [38;2;128;128;128m[38;2;255;69;0mExpecting:[0m
 [38;2;30;144;255m3[0m
 but was
 [38;2;30;144;255m2[0m[0m[38;2;173;216;230m	at 'test_control_deliberately_fails' in res://tests_control/test_must_fail.gd:7[0m[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 11ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (1/1)[0m
[38;2;233;150;122mTotal execution time: 11ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_73/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_73/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.341s

OK

PASS export_scan_and_exported_smoke_test
PASS types_current_before_export
PASS player_scan_clean
PASS player_probe_ran
PASS player_probe_every_route_failed
PASS control_debug_scan_detects_console
PASS control_debug_probe_reaches_each_route
player probe attempts: {"boot_holds_console": false, "console_node_present": false, "console_script_exists": false, "console_script_loads": false, "debug_build_flag": false, "debug_dir_exists": false, "run_executor_script_exists": false, "toggle_key_opened_console": false}
debug  probe attempts: {"boot_holds_console": true, "console_node_present": true, "console_script_exists": true, "console_script_loads": true, "debug_build_flag": true, "debug_dir_exists": true, "run_executor_script_exists": true, "toggle_key_opened_console": true}
debug scan hits: ['res://debug/debug_console.gd.remap', 'res://debug/debug_console.gdc', 'res://debug/run_executor.gd.remap', 'res://debug/run_executor.gdc'] []
EXPORT CHECK: PASS

PASS scripted_runs_accepted_and_live_control_refused
ACCEPTED p4-smoke 
ACCEPTED p4-negative 
PASS control: debug client refuses to run against a live service
RUN HARNESS: PASS

PASS control_forged_records_rejected_against_service_attempt_log
PASS original smoke record accepted
PASS original negative record accepted
PASS F8 declared action changed, record rebound to the new file: rejected
PASS F9 fabricated intermediate state: rejected
PASS F10 rejected attempt missing from service evidence: rejected
PASS F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected
PASS F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected
PASS F13 an attempt between the client launch and its setup: rejected
PASS F14 assertion on an invented response field, record and run file rebound: rejected
PASS F15 final_state differs from the service only by a nested true for 1: rejected
PASS F16 assertion expecting a nested true, record rebound to it: rejected
PASS F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected
PASS F18 run file, record and service evidence all hold an overflowing number: rejected
PASS F19 run file, record and service evidence all hold an integer beyond 2^53: rejected
PASS F20 run file writes 100.000000000000001 where the client read and sent 100: rejected
PASS F21 a checkpoint at an action count the run can never reach: rejected
PASS F22 run file repeats an object key: rejected
FORGERY CONTROLS: PASS

PASS control_wrong_assertion_rejected
REJECTED control-wrong-assertion ['client exited 1', 'assertion 1 fails on recomputation: {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60} actual=20.0']
PASS control: debug client refuses to run against a live service
RUN HARNESS: FAIL

PASS benchmark_runs_and_records
frames=4348 avg_fps=144.9 1%low=142.4 p99=6.99ms max=7.21ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'tools/build_equipment.py' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }
$n=0; Get-Content -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 251ms:
   1: """Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).
   2: 
   3: Run:  blender --background --python tools/build_equipment.py -- <out dir>
   4: Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
   5: R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
   6: this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
   7: faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
   8: UV as in metres), the same rule as the room kit.
   9: Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
  10: owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
  11: """
  12: import bpy
  13: import bmesh
  14: import hashlib
  15: import json
  16: import math
  17: import os
  18: import sys
  19: from mathutils import Matrix, Vector
  20: 
  21: OUT = os.path.abspath(sys.argv[sys.argv.index("--") + 1]) if "--" in sys.argv else os.path.abspath("equipment")
  22: 
  23: 
  24: def clear():
  25:     bpy.ops.object.select_all(action="SELECT")
  26:     bpy.ops.object.delete()
  27: 
  28: 
  29: def box(bm, lo, hi, bevel=0.0):
  30:     """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
  31:     size = Vector(hi) - Vector(lo)
  32:     center = (Vector(hi) + Vector(lo)) / 2
  33:     made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
  34:     if bevel > 0:
  35:         verts = made["verts"]
  36:         edges = list({e for v in verts for e in v.link_edges})
  37:         bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)
  38: 
  39: 
  40: def cylinder(bm, radius, lo, hi, axis, center, segments=20):
  41:     """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
  42:     depth = hi - lo
  43:     mid = (lo + hi) / 2
  44:     rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
  45:     at = Vector(center)
  46:     at["xyz".index(axis)] = mid
  47:     made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
  48:                                  matrix=Matrix.Translation(at) @ rot)
  49:     ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
  50:     for f in {f for v in made["verts"] for f in v.link_faces}:
  51:         f.normal_update()
  52:         f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat
  53: 
  54: 
  55: def prism(bm, profile_xz, y0, y1):
  56:     """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
  57:     verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
  58:     face = bm.faces.new(verts)
  59:     ext = bmesh.ops.extrude_face_region(bm, geom=[face])
  60:     moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
  61:     bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
  62:     for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
  63:         f.normal_update()
  64:         f.smooth = abs(f.normal.y) < 0.5
  65: 
  66: 
  67: def prism_x(bm, profile_yz, x0, x1):
  68:     """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
  69:     verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
  70:     face = bm.faces.new(verts)
  71:     ext = bmesh.ops.extrude_face_region(bm, geom=[face])
  72:     moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
  73:     bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
  74: 
  75: 
  76: def air_mover(bm):
  77:     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
  78:     cx, cz = -0.023, 0.235  # scroll centre
  79:     pts = []
  80:     steps = 28
  81:     for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
  82:         t = 1.5 * math.pi * k / steps
  83:         r = 0.150 + 0.045 * k / steps
  84:         pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
  85:     x_out = 0.203
  86:     bottom = pts[-1][1]
  87:     profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
  88:     prism(bm, profile, -0.13, 0.13)
  89:     for side in (-1, 1):  # air inlets on both sides
  90:         lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
  91:         cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
  92:     cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
  93:     for y in (-0.2025, 0.1675):  # skids
  94:         box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
  95:     for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
  96:         box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
  97:     for x in (-0.12, 0.10):  # handle posts and bar
  98:         box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
  99:     cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
 100: 
 101: 
 102: def dehumidifier(bm):
 103:     """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
 104:     box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
 105:     box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
 106:     for k in range(7):  # grille louvres
 107:         z = 0.33 + k * 0.07
 108:         box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
 109:     box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
 110:     for x in (-0.2825, 0.2825):  # rear wheels
 111:         cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
 112:     cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
 113:     for x in (-0.2, 0.2):  # front feet
 114:         box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
 115:     for x in (-0.2, 0.2):  # handle posts at the back
 116:         box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
 117:     cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
 118: 
 119: 
 120: def moisture_meter(bm):
 121:     """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
 122:     box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
 123:     box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
 124:     box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
 125:     box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
 126:     for x in (-0.008, 0.008):  # pins
 127:         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 128: 
 129: 
 130: def van(bm):
 131:     """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
 132:     track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
 133:     front, rear, half = -2.9575, 2.9575, 0.965
 134:     box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
 135:     # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
 136:     prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
 137:     box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
 138:     box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
 139:     box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
 140:     for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
 141:         for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
 142:             cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
 143:     box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
 144:     box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
 145: 
 146: 
 147: def metre_uvs(bm):
 148:     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
 149:     uv = bm.loops.layers.uv.verify()
 150:     for f in bm.faces:
 151:         a, b, c = (l.vert.co for l in f.loops)
 152:         u = (b - a).normalized()
 153:         n = (b - a).cross(c - a).normalized()
 154:         w = n.cross(u)
 155:         for l in f.loops:
 156:             d = l.vert.co - a
 157:             l[uv].uv = (d.dot(u), d.dot(w))
 158: 
 159: 
 160: PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 161: 
 162: 
 163: def main():
 164:     os.makedirs(OUT, exist_ok=True)
 165:     manifest = []
 166:     for name, build in PIECES.items():
 167:         clear()
 168:         bm = bmesh.new()
 169:         build(bm)
 170:         bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
 171:         bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
 172:         metre_uvs(bm)
 173:         mesh = bpy.data.meshes.new(name)
 174:         bm.to_mesh(mesh)
 175:         bm.free()
 176:         obj = bpy.data.objects.new(name, mesh)
 177:         bpy.context.collection.objects.link(obj)
 178:         bpy.context.view_layer.objects.active = obj
 179:         obj.select_set(True)
 180:         path = os.path.join(OUT, name + ".glb")
 181:         bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
 182:         with open(path, "rb") as f:
 183:             digest = hashlib.sha256(f.read()).hexdigest()
 184:         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
 185:                          "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
 186:                          "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
 187:                          "licence": "project-owned, no third-party content"})
 188:     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
 189:         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
 190:     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")
 191: 
 192: 
 193: main()
   1: class_name RWHomeBase
   2: extends Node3D
   3: ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
   4: ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
   5: ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
   6: 
   7: const KIT := "res://assets/kit/"
   8: const EQUIPMENT := "res://assets/equipment/"
   9: const MATERIALS := {
  10: 	"floor": "res://assets/materials/concrete_floor.tres",
  11: 	"wall": "res://assets/materials/beige_wall.tres",
  12: 	"equipment": "res://assets/materials/equipment_paint.tres",
  13: }
  14: ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
  15: const KIND := {
  16: 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
  17: 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
  18: }
  19: ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
  20: ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
  21: ## vehicle area an open slab east of the bay (x 8..14).
  22: const AREAS := {
  23: 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
  24: 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
  25: 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
  26: 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
  27: 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [9, 3], [11, 3], [13, 3]], "anchor": [11, 2]},
  28: }
  29: ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
  30: const WALLS := [
  31: 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
  32: 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
  33: 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
  34: 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
  35: 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
  36: 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
  37: ]
  38: const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
  39: ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
  40: ## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
  41: const EQUIPMENT_PLACES := [
  42: 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
  43: 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
  44: 	["van.glb", 11.4, 1.6, 90],
  45: ]
  46: ## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
  47: ## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
  48: static func apron_cells() -> Array:
  49: 	var taken := {}
  50: 	for id in AREAS:
  51: 		for cell in AREAS[id]["floors"]:
  52: 			taken[Vector2i(cell[0], cell[1])] = true
  53: 	var out: Array = []
  54: 	for x in range(-1, 18, 2):
  55: 		for z in range(-1, 10, 2):
  56: 			if not taken.has(Vector2i(x, z)):
  57: 				out.append([x, z])
  58: 	return out
  59: ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
  60: const VIEWS := {
  61: 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
  62: 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
  63: 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
  64: 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
  65: 	## R4 photo mode: one view per remaining area, and close-ups from standing eye height inside two rooms (walls are 3 m).
  66: 	"dispatch": [Vector3(2.0, 8.0, 9.5), Vector3(2.0, 0.0, 5.0), 50.0],
  67: 	"drying-storage": [Vector3(6.0, 8.0, 9.5), Vector3(6.0, 0.0, 5.0), 50.0],
  68: 	"vehicle-area": [Vector3(11.0, 9.0, 8.5), Vector3(11.0, 0.0, 2.0), 50.0],
  69: 	"equipment-close": [Vector3(6.0, 1.9, 3.75), Vector3(6.0, 0.0, 1.7), 60.0],
  70: 	"storage-close": [Vector3(7.7, 1.6, 5.5), Vector3(5.1, 0.6, 5.1), 60.0],
  71: }
  72: const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
  73: const TILT_ZOOM_S := 3.0
  74: const VIEW_MOVE_S := 1.0
  75: const REFRESH_S := 1.0
  76: 
  77: signal camera_arrived
  78: 
  79: var _client: RWServiceClient
  80: var _hud: RWHud
  81: var _cam: Camera3D
  82: var _labels := {}
  83: var _from: Array = []
  84: var _to: Array = []
  85: var _t := 0.0
  86: var _dur := 0.0
  87: var _moving := false
  88: 
  89: 
  90: func _ready() -> void:
  91: 	add_child(build_world())
  92: 	add_child(build_environment())
  93: 	add_child(build_sun())
  94: 	_cam = Camera3D.new()
  95: 	add_child(_cam)
  96: 	_cam.make_current()
  97: 	_set_pose(VIEWS["wide-start"])
  98: 	_hud = RWHud.new()
  99: 	add_child(_hud)
 100: 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
 101: 	_client = RWServiceClient.new(url)
 102: 	add_child(_client)
 103: 	_client.state_changed.connect(_show)
 104: 	var timer := Timer.new()
 105: 	timer.wait_time = REFRESH_S
 106: 	timer.autostart = true
 107: 	timer.timeout.connect(func() -> void: _client.refresh())
 108: 	add_child(timer)
 109: 	await refresh()
 110: 	await show_view("wide", TILT_ZOOM_S)
 111: 
 112: 
 113: ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
 114: static func build_environment() -> WorldEnvironment:
 115: 	var env := WorldEnvironment.new()
 116: 	env.name = "Environment"
 117: 	env.environment = load(ENVIRONMENT)
 118: 	return env
 119: 
 120: 
 121: ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
 122: ## The physical sky takes its sun position and colour from this light.
 123: static func build_sun() -> DirectionalLight3D:
 124: 	var sun := DirectionalLight3D.new()
 125: 	sun.name = "Sun"
 126: 	sun.rotation_degrees = Vector3(-55, 35, 0)
 127: 	sun.light_color = Color(1.0, 0.96, 0.9)
 128: 	sun.light_energy = 1.3
 129: 	sun.light_angular_distance = 0.5
 130: 	sun.shadow_enabled = true
 131: 	sun.directional_shadow_max_distance = 60.0
 132: 	return sun
 133: 
 134: 
 135: ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
 136: func build_world() -> Node3D:
 137: 	var world := Node3D.new()
 138: 	world.name = "World"
 139: 	for id in AREAS:
 140: 		var area := Node3D.new()
 141: 		area.name = "area_" + id  # ":" is not allowed in a node name
 142: 		var anchor: Array = AREAS[id]["anchor"]
 143: 		area.position = Vector3(anchor[0], 0, anchor[1])
 144: 		world.add_child(area)
 145: 		for cell in AREAS[id]["floors"]:
 146: 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 147: 		var label := Label3D.new()
 148: 		label.name = "label_" + id
 149: 		label.text = ""
 150: 		label.font_size = 64
 151: 		label.pixel_size = 0.005
 152: 		label.outline_size = 12
 153: 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
 154: 		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 155: 		world.add_child(label)
 156: 	for cell in apron_cells():
 157: 		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 158: 	for w in WALLS:
 159: 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 160: 	for p in POSTS:
 161: 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
 162: 	for e in EQUIPMENT_PLACES:
 163: 		world.add_child(_place(e[0], e[1], e[2], e[3]))
 164: 	return world
 165: 
 166: 
 167: ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
 168: func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 169: 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 170: 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 171: 	piece.position = Vector3(x, 0, z)
 172: 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
 173: 	var mat: Material = load(MATERIALS[KIND[file]])
 174: 	for mi in _meshes(piece, []):
 175: 		for i in mi.mesh.get_surface_count():
 176: 			mi.set_surface_override_material(i, mat)
 177: 	return piece
 178: 
 179: 
 180: static func _meshes(node: Node, out: Array) -> Array:
 181: 	if node is MeshInstance3D:
 182: 		out.append(node)
 183: 	for child in node.get_children():
 184: 		_meshes(child, out)
 185: 	return out
 186: 
 187: 
 188: ## Reads the service and renders what it returned.
 189: func refresh() -> Dictionary:
 190: 	return await _client.refresh()
 191: 
 192: 
 193: func _show(state: Dictionary) -> void:
 194: 	_hud.show_state(state)
 195: 	var areas: Array = []
 196: 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
 197: 		areas = state.homeBase.get("areas", [])
 198: 	for id in AREAS:
 199: 		var text := ""
 200: 		for a in areas:
 201: 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
 202: 				text = String(a.get("label", ""))
 203: 		var label: Label3D = get_node_or_null("World/label_" + id)
 204: 		if label != null:
 205: 			label.text = text
 206: 
 207: 
 208: ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
 209: func displayed_state() -> Dictionary:
 210: 	var shown := _hud.displayed()
 211: 	var labels := {}
 212: 	for id in AREAS:
 213: 		var label: Label3D = get_node_or_null("World/label_" + id)
 214: 		labels[id] = label.text if label != null else ""
 215: 	shown["area_labels"] = labels
 216: 	return shown
 217: 
 218: 
 219: ## Moves the owner camera to a named view over `seconds`, then returns.
 220: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
 221: 	if not VIEWS.has(view):
 222: 		push_error("unknown camera view: " + view)
 223: 		return
 224: 	_from = [_cam.position, _target(), _cam.fov]
 225: 	_to = VIEWS[view]
 226: 	_t = 0.0
 227: 	_dur = maxf(seconds, 0.001)
 228: 	_moving = true
 229: 	await camera_arrived
 230: 
 231: 
 232: ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
 233: func camera_ready() -> void:
 234: 	if _moving:
 235: 		await camera_arrived
 236: 
 237: 
 238: func _process(delta: float) -> void:
 239: 	if not _moving:
 240: 		return
 241: 	_t = minf(_t + delta, _dur)
 242: 	var k := smoothstep(0.0, 1.0, _t / _dur)
 243: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
 244: 	if _t >= _dur:
 245: 		_moving = false
 246: 		camera_arrived.emit()
 247: 
 248: 
 249: func _set_pose(pose: Array) -> void:
 250: 	_cam.position = pose[0]
 251: 	_cam.look_at(pose[1])
 252: 	_cam.fov = pose[2]
 253: 	set_meta("look_target", pose[1])
 254: 
 255: 
 256: func _target() -> Vector3:
 257: 	return get_meta("look_target", Vector3.ZERO)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'
Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 55
Get-Content -LiteralPath 'tools/check_kit.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 265ms:
# Realism, growth and expansion plan (draft v0.1, 11 October 2026)

Founder ask (goal set in session 5): growth, expansion, and graphic updates toward realism, so the game becomes
something people want to play and make part of their learning journey.

This is a plan, not a build. It changes no level, no rule and no asset. Everything below stays inside the BRIEF:
one world state, many renderers (the service owns every rule); fictional data; included free inference only,
no spend, no metered or rented compute (decision 13); under 150,000 triangles on screen and 2 GB of textures
resident; levels only as the manifest defines them. Where a step needs a founder decision it is marked D-n.

## Where we are (facts from the receipts)

- L1 is built and filmed: a textured concrete and beige-wall home base, five labelled areas, seven equipment
  props, HUD with six nav items and four stats, owner camera tilt-and-zoom. Scene budget used: 1,032 of
  150,000 triangles. Frame rate on this PC at 1080p: 144.9 fps average, 0 stalls (record-only).
- Review round 1 returned BLOCKED on checker gaps, not on look. Round 2 is running on eb1b569.
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (first thought inside-out; R2 measured it and its faces point outward, so the dark look came from the pre-R1 lighting).
  No vehicle mesh. No sky, no shadows from a real sky, flat ambient light. This is why the game reads as a
  diagram, not a place.

## What "realism" means here, in plain words

A frame should look like a photo of a real Queensland restoration yard on a weekday: sunlight with soft
shadows, a sky, worn concrete, equipment with real proportions and labels, a van, dust in the air, and a HUD
that looks like a business tool. Players should recognise the equipment from their own job.

Three things make that happen, in order of effect per hour of work:

1. Light and sky (biggest change, lowest cost). Today: flat colour background, constant ambient. Godot 4.7
   can do, for free, with no new assets: a sun with soft shadows, sky-based ambient light from an HDRI, screen
   space ambient occlusion (corners get dark), SDFGI (light bounces off the walls), glow, a filmic tone map,
   and a touch of fog. One Poly Haven HDRI sky (CC0, same licence as our textures) gives real reflections and
   sky light. Expected result: the same L1 scene looks like a photo instead of a drawing.
2. Real props (medium cost, biggest recognition win). Replace the box stand-ins with CC0 models (Poly Haven
   has 3D models under the same CC0 terms as its textures) and Blender-built equipment to real dimensions,
   then add decals and labels (brand-free). A van for the vehicle area. Worn-edge and dirt layers on the kit.
3. Detail and life (ongoing). Signage, pallets, hoses, cables, a whiteboard with the day's jobs from the
   service state, moisture-map boards, weather from the service's time zone (rain in Brisbane at 3 pm).
   Every visible fact must come from the service, so each of these is a renderer of state, never a rule.

## The free path (no decision needed, no spend)

| Step | What changes | Evidence that it worked |
|---|---|---|
| R1 Lighting pass on L1 | New Environment: HDRI sky (Poly Haven, CC0), sun shadows, SSAO, SDFGI, filmic tone map, light fog; camera exposure | Same filmed run; checkpoint PNGs re-filmed; benchmark stays over PRF-22 (60 fps avg, 45 fps 1 percent low) |
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier (R2 measured it: it was not inside-out; its dark look came from the pre-R1 lighting) | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |
| R5 Yard and van | A van at the real size of its class (Toyota HiAce SLWB van) in the vehicle area, built in tools/build_equipment.py; a concrete apron of floor kit around the building so views end at a yard | check_kit and scene audit pass; tools/check_r5.py (van and apron placed); photo frames in receipts/R5 |

## Steps that need a founder decision

- D1 Poly Haven 3D models as an approved source. BRIEF lists Poly Haven for textures and skies only.
  Recommendation: approve, same CC0 licence, logged per file like the textures.
- D2 The seven art quality-bar points. The manifest and blueprint cite them for L18, L19 and L21, but no
  document in this repo lists them. They must be written down before any art is judged. Recommendation:
  draft them from Spec 03 next session and ratify as a manifest wording change (no level change).
- D3 Included free inference for props. Decision 13 allows it; this repo denies the generation MCP servers
  (artlist, higgsfield, minimax) in its settings, so any generated prop would be made outside this repo and
  imported with its licence logged. Recommendation: Blender and CC0 first; generation only for things
  Blender cannot do cheaply (fabric, cluttered shelves), each logged with provider terms.
- D4 Anything paid stays banned (stop condition 1). No decision needed unless the founder wants to change it.

## Growth and expansion: what to build next, in manifest order

The manifest is ratified; growth means finishing Tier A (the owner slice, L1 to L8) so there is a game loop
to play, then the levels that make the world bigger.

1. L2 Technician claim (prerequisite L1). The first job: a water-loss site, moisture zones on film, a
   decision card with four options, consequences from the service, return to home base with the change
   visible. This is the moment the game becomes a game.
2. L3 Workforce and recruitment, L4 baseline and first resource decision, L5 claim management.
3. L6 Regional map, Queensland: zoom from Australia to Queensland, claims as markers from service state.
   This is the expansion level: it makes the world feel bigger than one yard.
4. L8 Business coaching session: the first-session loop (business confirmed, warehouse seen, person invited,
   baseline seen, one decision, growth effect, next step) in one sitting, no registration wall.
5. L14 Growth, finances, succession and branches; L15 Equipment and supplier bay: the business grows on
   screen (second branch, bigger bay).
6. L21 Art direction pass and L22 Performance: the formal realism gate. R1 to R4 above are done early so
   L21 is a check, not a rebuild.

Learning journey: every level already maps to Spec 03 pathways (PLAYER_PATHWAY_MAP.md). Realism serves it
by making the simulated workplace recognisable; the evidence ladder (LEARNED to VERIFIED) and the rule that
simulation never creates professional status do not change.

## Order of work, next sessions

1. Finish L1: round 2 verdict, receipts, HANDOFF. (In progress.)
2. R1 lighting pass on L1 as its own commit with the full gate, verify and review (it changes tracked
   code, so it binds a new review). Record frame rate before and after.
3. Write L2 exact checks (docs/checks/L2-exact-checks.md) and show them before building, per the manifest
   rule. Build L2.
4. R2 equipment at real scale alongside L2 (the claim site needs the same equipment).
5. D2 quality-bar points drafted for ratification.

## Risks

- R-a Realism features cost frame time. SDFGI and SSAO are the expensive ones; PRF-22 (60 fps average,
  45 fps 1 percent low at 1080p medium) is the limit, measured by the existing benchmark, record-only until
  L22. Mitigation: presets (L22) and measure after every pass.
- R-b Look drifts from the rule "nothing shown that the service does not hold". Mitigation: decorative
  detail is allowed; any number, name, state or weather must come from state (NEG-6 already flags a
  decorative region with no operational data).
- R-c Asset provenance. Every file logged in ASSET_LOG with source and licence, md5 against the publisher
  where one exists (the texture check already does this).
# HANDOFF ���?" Restoration World

## Session 6, part 3: R4 photo mode and IICRC research (read this first)

Done-gate contract v9 (w_30d324a55062): the seven R2 criteria plus C8, the filmed photo run.

- R3 (textures and the Poly Haven HDRI) waits for the founder: it needs a download, which needs the founder's word. R4 was done first.
- R4 (71780a8): five new camera views in home_base.gd (dispatch, drying storage, vehicle area, and close-ups from 1.6-1.9 m inside the equipment bay and drying storage). Camera poses only. client/harness/runs/l1-photo.json creates the fictional business and saves one frame per view (8 views).
- Receipts (08a9c06, receipts/R4): photo run ACCEPTED, 429 film frames decoded, 8 checkpoint frames at 1920x1080, film controls rejected; Phase 4 gate PASS.
- What the frames show (for the founder): the close-ups show the real-size air movers and LGR dehumidifiers clearly. Still unreal: the floor texture repeats in an obvious ring pattern, the vehicle area has no vehicle, and the yard ends in a grey void.
- verify on 08a9c06: C1-C4 and C6-C8 exit 0; C5 (the L1 filmed run) exit 1. It was the known stall, and this time the trace was kept: the run stopped at "capture wide: waiting for the frame to draw" (engine frame 153) and the film held 0 frames.
- Stall found and fixed. A heartbeat thread in run_executor.gd (RUN BEAT, every 5 s) showed that in a stall the engine keeps running (process frames rise about 26 a second) but stops drawing (drawn frames stuck at 18-20, or 155). Its main-thread half (RUN WINDOW) showed the cause: mode=1, can_draw=false, the film window was minimised. Godot does not draw a minimised window, so a capture waits for a frame that never comes. Loops on the uncommitted fix branch: 3 stalls in 8 runs, then 2 in 3 with the window report. The SDFGI/GPU guess was wrong. The founder said the film window kept coming to the front and interrupting other work, which is the likely source of the minimises.
- Fix: in Movie Maker mode only, the film window takes no focus (project.godot, window/size/no_focus.movie) and the run executor moves it past the right edge of every screen with its minimise button off; if it is still minimised it is restored off-screen and a RUN STEP line says so. run_level.py now keeps the whole client output in client-output.txt in every run's out directory. Controls: a run that minimises its own window at frame 40 fails (exit 1, can_draw=false) without the restore and passes with it (file restored byte for byte both times). With the fix: 6 of 6 and then 4 of 4 normal filmed runs passed; the window sat at x=5320, unfocused, drawing.
- Rule for later work (founder, 12 Oct): rendering runs stay in the background and must never take focus or come to the front.
- Cross-vendor review round 1 (receipts/R4/round1-codex.md, REVIEWED-HEAD 3804978): VERDICT BLOCKED, three findings: the storage close-up camera stood outside the room; the minimise restore also ran in ordinary and headless runs; the C8 recipe held a carriage return (JSON "\\r" in %TEMP%\\rw-r4-verify). Fixes in 5770ce7 (camera at (7.7, 1.6, 5.5) inside drying storage; restore only in non-headless Movie Maker runs; contract v10 w_2a248b5175ae with a forward slash). Minimise controls rerun on the guarded code: fail without the restore (exit 1), pass with it (exit 0). Receipts e7ff290; donectl verify PASS on 480ea28 (C1 to C8).
- R4 CLEARED. Cross-vendor review round 2 (receipts/R4/round2-codex.md, REVIEWED-HEAD 480ea28): VERDICT CLEARED FOR USE, no blocking finding; all three round 1 findings confirmed resolved; the reviewer decoded all 428 film frames. Notes kept as follow-ups: 425 VK_ERROR_OUT_OF_HOST_MEMORY presentation errors in the off-screen film run (frames and film still decode); the window is moved off-screen after it is created, so a brief appearance at start is not ruled out; no local deadline inside the executor (run_level's 180 s limit bounds it); image checks do not prove a frame shows its named view; realism gaps (repeated floor rings, flat paint, empty office and dispatch, no vehicle, grey surroundings). R4 is ready for the founder to accept.
- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step. Review round 1 follows.
- Research (ebc6260, docs only): docs/research/IICRC-S500-facts.md (S500 2021 facts in our own words with section references, from the founder's Drive; no standard text copied) and docs/research/IICRC-school-media.md (training-video links from IICRC-approved schools, including an Australian flood house; links only, nothing downloaded, titles not yet watched).

## Session 6, part 2: R2 equipment at real scale

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
- Cross-vendor review round 1 (receipts/R2/round1-codex.md, REVIEWED-HEAD f761fc4): VERDICT BLOCKED, two BLOCKING findings in check_kit.py. (1) A sparse accessor could override every position with half its value; the checker read only the base buffer, so a half-size file passed. Fix: equipment files may use no glTF extension, no sparse accessor, no morph target and float positions only; controls (sparse halving, declared extension) caught; with the sparse refusal removed the control is reported missed (exit 1). (2) Closed parts were joined through shared points, so an inward shell touching the body at one vertex hid inside the body's positive volume. Fix: parts join through shared edges only; control (inward tetrahedron touching at one vertex) caught; with point joining restored it is reported missed (exit 1). Also from the review: the scene audit now measures each placed equipment mesh as Godot loaded it against the real size, a second reader beside check_kit; control (half size with half-size UVs, so metre UVs still hold) caught, missed with the check off (exit 1). check_kit: 13 controls; scene audit: 17. ASSET_LOG inventory total corrected (note 8). Notes kept as follow-ups: equipment is partly hidden by walls in the wide and office views and the moisture meter by the foreground wall in the equipment-bay view (6); flat paint, empty rooms and grey surroundings still read as a diagram (6); the benchmark ceiling and missing build digest (9).
- Cross-vendor review round 2 (receipts/R2/round2-codex.md, REVIEWED-HEAD 0ac2a92): VERDICT BLOCKED, one BLOCKING finding: check_kit measured every mesh in the file, so an unused full-size mesh hid a half-size mesh that the scene draws. Fix: an equipment file must have exactly one scene, no animation or skin, and every mesh drawn by a node of that scene; only drawn meshes are measured. Control (the reviewer's case) caught; with the refusal off it is reported missed (exit 1). check_kit: 14 controls. Note 8 fixed: the empty-post control now gives the post mesh path back, and an untouched world is audited after all controls (with the restore removed, that check fails with exit 1; with it, the equipment controls no longer report empty posts). Note 3: REALISM-GROWTH-PLAN.md now says the dehumidifier was not inside-out. Round 1 findings confirmed resolved.
- Cross-vendor review round 3 (receipts/R2/round3-codex.md, REVIEWED-HEAD 7491854): VERDICT BLOCKED, one BLOCKING finding: a second buffer embedded as a data URI held half-size data that is drawn, while check_kit read the full-size bytes in the BIN chunk. Fix: the equipment data layout is now an allow-list (one buffer stored in the BIN chunk with no uri, every buffer view inside it, every accessor inside its view); anything else is refused. Controls (data-URI buffer, accessor outside its view) caught; check_kit 16 controls. The scene audit's real-size check (Godot's own reader) stays as the second line.
- Cross-vendor review round 4 (receipts/R2/round4-codex.md, REVIEWED-HEAD 0d0b9c9): VERDICT CLEARED FOR USE, no blocking finding. All round 1 to 3 cases caught, each control reported missed when its fix is removed; the reviewer found no further glTF route by which check_kit reads different geometry from what Godot draws (a bounded result). Notes kept as follow-ups: NaN normals or UVs are not explicitly refused by check_kit or the scene audit (invalid glTF; robustness work); the wide view hides most equipment behind walls, the office view crops the storage label, and the moisture meter cannot be identified behind the equipment-bay foreground wall (camera views, plan step R4); flat paint, solid inlets, empty rooms and grey surroundings still read as unreal; the benchmark ceiling and missing build digest stay open. The plan introduction was corrected on the dehumidifier after the review (docs only). R2 is ready for the founder to accept.
- Filmed-run stall seen again on 12 Oct (receipt run on 054b321): the client was stopped at the 180 s cap with exit 1, the film grew to 625 MB with no finalised frames, and only the wide checkpoint was saved, so it stopped after the first capture. Its RUN STEP lines were printed to the console and not kept, so where it stopped is not known. The immediate re-run passed (281 frames). Follow-up: run_level.py should save the full client output to a file in the out directory whenever a run fails.
- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.

## Session 6: R1 lighting pass

Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.

- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).
- Cross-vendor review round 1 (receipts/R1/round1-codex.md, REVIEWED-HEAD 2fb38cf): VERDICT BLOCKED, one BLOCKING finding: the look audit checked only the ambient source, so the sky source with a zero sky share and a flat ambient colour passed. Fix: the sky must give at least 0.75 of the ambient light; new control (sky source, share 0, flat colour) caught; with the check removed the control is reported not caught (exit 1). Notes acted on: the audit's coverage claim is narrowed (5), and RUN STEP lines now cover the test-service check, setup, first refresh, each send and each refresh (9). Notes kept as follow-ups: the frame still reads as a diagram (2), drying storage and dispatch are cropped in the close views (3, 4), the benchmark receipts carry no build digest (7), the plan named a Poly Haven HDRI and R1 used the built-in sky (10).
- Cross-vendor review round 2 (receipts/R1/round2-codex.md, REVIEWED-HEAD 6ce1729): VERDICT CLEARED FOR USE, no blocking finding. Round 1 finding resolved (13 look controls caught); film 282 frames decoded on 3dc6aee; benchmark above PRF-22. Notes carried as follow-ups: the frame still reads as a diagram (grey surroundings, empty rooms, primitive equipment, repeated floor); drying storage and dispatch are cropped in the close views; the benchmark receipts carry no exported-build digest; the plan named a Poly Haven HDRI and R1 used the built-in sky (the HDRI needs the founder's word); internal waits inside called methods are not traced. R1 is ready for the founder to accept.
- Follow-ups found: the camera looks down past the yard into a flat grey void (the physical sky's ground); a ground beyond the yard needs an audited kit tile. The R1 review brief is docs/checks/R1-REVIEW-PROMPT.md.
- D2 draft: docs/checks/ART-QUALITY-BAR.md lists the seven quality-bar points, taken from Spec 03 section 9.3 "Visual language" (seven design goals). That these are the manifest's seven points is an inference for the founder to confirm. Spec 03 says stylised-realistic, not unnecessarily photorealistic; the draft flags this against the realism goal.
- L2 exact checks: docs/checks/L2-exact-checks.md (draft, committed after the R1 review). The founder approves them before L2 is built.

## Session 5, part 2: L1 built

Founder decisions this part: all six Poly Haven texture files OK (recorded per file in textures-manifest.json, commit 98ad4dd) and "go ahead with L1". All local; nothing pushed, merged, published or paid for. The shell was locked out once by a cwd drift into client/; the founder made a temporary junction client\docs -> docs, the shell was moved back to the root and the junction was removed (Python os.rmdir; docs/ intact, 39 files).

L1 (UNI-2953) per docs/checks/L1-exact-checks.md, built and checked:
"""Mesh inventory check (Phase 5, UNI-2952) for the room kit AND the equipment props.

For every .glb under client/assets/kit and client/assets/equipment:
  - the file must be listed in its manifest and every listed file must exist (inventory both ways);
  - its sha256 must equal the manifest sha256;
  - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
    POSITION count / 3 when unindexed) and must equal the manifest count;
  - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
    that they are metres);
  - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
    the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
    carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
    once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
    outward side of its face. A closed part is a set of triangles joined through shared edges; parts that only touch
    at a point are separate (review R2 round 1, finding 2).
  - equipment only: the file may use no glTF extension, no sparse accessor, and float positions only, because the
    checks read the buffer values directly and would otherwise measure something other than what is drawn (review R2
    round 1, finding 1). It must have exactly one scene, no animation or skin, and every mesh must be drawn by a node of
    that scene; only drawn meshes are measured, so an unused full-size mesh cannot hide a half-size drawn one (review
    R2 round 2, finding 1). The data layout is an allow-list, not a deny-list: exactly one buffer, stored in the GLB
    BIN chunk (no uri) and no longer than it; every buffer view on that buffer and inside it; every accessor inside its
    buffer view. Anything else is refused, so the checker always reads the bytes that are drawn (review R2 round 3,
    finding 1: a second buffer embedded as a data URI).
The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
instantiates the kit yet; a scene check belongs to L1).

Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs, a sparse override that
halves the piece, a declared extension, an inward shell touching the piece at one vertex, an unused full-size mesh beside
a drawn half-size one, a second buffer as a data URI holding half-size data, an accessor reaching outside its buffer
view) and fails unless every control is caught.
"""
import hashlib
import json
import os
import struct
import sys

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
SETS = {
    "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
}
BUDGET = 150_000
TRIANGLES = 4  # glTF primitive.mode default
REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts


def glb_json(path_or_bytes):
    data = path_or_bytes if isinstance(path_or_bytes, (bytes, bytearray)) else open(path_or_bytes, "rb").read()
    magic, _version, _length = struct.unpack_from("<4sII", data, 0)
    if magic != b"glTF":
        raise ValueError("not a GLB")
    chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
    if chunk_type != b"JSON":
        raise ValueError("first chunk is not JSON")
    return json.loads(data[20:20 + chunk_len]), data


def triangles_in(doc):
    """Triangle count derived from the primitives, not from any declaration."""
    total = 0
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            mode = pr.get("mode", TRIANGLES)
            if mode != TRIANGLES:
                raise ValueError(f"primitive mode {mode} is not TRIANGLES")
            if "indices" in pr:
                n = doc["accessors"][pr["indices"]]["count"]
            else:
                n = doc["accessors"][pr["attributes"]["POSITION"]]["count"]
            if n % 3:
                raise ValueError(f"vertex count {n} is not a multiple of 3")
            total += n // 3
    return total


def glb_bin(raw):
    """The BIN chunk of a GLB (empty bytes when it has none)."""
    jl = struct.unpack_from("<I", raw, 12)[0]
    off = 20 + jl
    if off + 8 > len(raw):
        return b""
    bl, kind = struct.unpack_from("<I4s", raw, off)
    return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""


def glb_pack(doc, binary):
    body = json.dumps(doc).encode("utf-8")
    body += b" " * (-len(body) % 4)
    binary = bytes(binary) + b"\0" * (-len(binary) % 4)
    out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
    return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out


def accessor_span(doc, i):
    """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
    a = doc["accessors"][i]
    bv = doc["bufferViews"][a["bufferView"]]
    fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
    stride = bv.get("byteStride") or struct.calcsize(fmt)
    return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]


def read_accessor(doc, binary, i):
    base, stride, fmt, count = accessor_span(doc, i)
    return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]


def _sub(a, b):
    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])


def _cross(a, b):
    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])


def _dot(a, b):
    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]


def equipment_geometry(f, doc, binary, real):
    """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
    wound outward with outward normals. Returns a list of problems."""
    problems = []
    for n in doc.get("nodes", []):
        if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
            problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
    used = sorted(set(doc.get("extensionsUsed", [])) | set(doc.get("extensionsRequired", [])))
    if used:
        problems.append(f"equipment/{f}: declares glTF extensions {used}; the checker reads plain buffers only")
    for i, a in enumerate(doc.get("accessors", [])):
        if "sparse" in a:
            problems.append(f"equipment/{f}: accessor {i} is sparse; the checker reads plain buffers only")
        if "bufferView" not in a:
            problems.append(f"equipment/{f}: accessor {i} has no buffer view")
    for mesh in doc.get("meshes", []):
        for pr in mesh.get("primitives", []):
            if "targets" in pr:
                problems.append(f"equipment/{f}: a primitive has morph targets")
            if doc["accessors"][pr["attributes"]["POSITION"]].get("componentType") != 5126:
                problems.append(f"equipment/{f}: positions are not 32-bit floats")
    buffers = doc.get("buffers", [])
    if len(buffers) != 1 or "uri" in buffers[0] or buffers[0].get("byteLength", -1) > len(binary):
        problems.append(f"equipment/{f}: must have exactly one buffer, stored in the GLB BIN chunk (no uri) and no longer than it")
    for j, bv in enumerate(doc.get("bufferViews", [])):
        if bv.get("buffer") != 0 or bv.get("byteOffset", 0) + bv.get("byteLength", 0) > len(binary):
            problems.append(f"equipment/{f}: buffer view {j} is not inside the GLB BIN chunk")
    for i, a in enumerate(doc.get("accessors", [])):
        if "bufferView" not in a or a.get("componentType") not in COMPONENT or a.get("type") not in WIDTH:
            continue  # reported above, or unreadable below
        bv = doc["bufferViews"][a["bufferView"]]
        size = struct.calcsize("<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]])
        stride = bv.get("byteStride") or size
        end = a.get("byteOffset", 0) + stride * (a["count"] - 1) + size if a["count"] else 0
        if end > bv.get("byteLength", 0):
            problems.append(f"equipment/{f}: accessor {i} reads outside its buffer view")
    for key in ("animations", "skins"):
        if doc.get(key):
            problems.append(f"equipment/{f}: has {key}; they could move or resize what is drawn")
    scenes = doc.get("scenes", [])
    drawn = set()
    if len(scenes) != 1:
        problems.append(f"equipment/{f}: has {len(scenes)} scenes; exactly one is required")
    else:
        stack = list(scenes[0].get("nodes", []))
        while stack:
            node = doc["nodes"][stack.pop()]
            if "mesh" in node:
                drawn.add(node["mesh"])
            stack += node.get("children", [])
    for i in range(len(doc.get("meshes", []))):
        if i not in drawn:
            problems.append(f"equipment/{f}: mesh {i} is not drawn by the scene")
    if problems:
        return problems
    tris, normals_in = [], 0
    for mesh in (doc["meshes"][i] for i in sorted(drawn)):
        for pr in mesh.get("primitives", []):
            pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
            idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
            nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
            if nrm is None:
                problems.append(f"equipment/{f}: a primitive has no vertex normals")
            for t in range(0, len(idx) - 2, 3):
                a, b, c = (pos[idx[t + k]] for k in range(3))
                tris.append((a, b, c))
                face = _cross(_sub(b, a), _sub(c, a))
                if nrm is not None:
                    normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
    if not tris:
        return problems + [f"equipment/{f}: no triangles to measure"]
    size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
    want = real["pieces"].get(f)
    if want is None:
        problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
    else:
        tol = real["tolerance"]
        for axis, got, ref in zip("xyz", size, want["size_m"]):
            if abs(got - ref) > tol * ref:
                problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
    if normals_in:
        problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
    # Closed parts: weld positions, then join triangles that share an edge (not merely a point), then check each part.
    def key(p):
        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
    parent = list(range(len(tris)))

    def root(i):
        while parent[i] != i:
            parent[i] = parent[parent[i]]
            i = parent[i]
        return i
    keyed = [tuple(key(p) for p in t) for t in tris]
    first_with_edge = {}
    for i, t in enumerate(keyed):
        for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
            u = (min(e), max(e))
            if u in first_with_edge:
                parent[root(i)] = root(first_with_edge[u])
            else:
                first_with_edge[u] = i
    parts = {}
    for i, (t, raw_t) in enumerate(zip(keyed, tris)):
        parts.setdefault(root(i), []).append((t, raw_t))
    for n, part in enumerate(parts.values()):
        directed = {}
        volume = 0.0
        for t, (a, b, c) in part:
            for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
                directed[e] = directed.get(e, 0) + 1
            volume += _dot(a, _cross(b, c)) / 6.0
        bad = [e for e, k in directed.items() if k != 1 or directed.get((e[1], e[0]), 0) != 1]
        if bad:
            problems.append(f"equipment/{f}: part {n} is not closed with consistent winding ({len(bad)} edges; a flipped or missing face)")
        elif volume <= 0:
            problems.append(f"equipment/{f}: part {n} is inside-out (signed volume {volume:.6f} m3)")
    return problems


def check_set(name, files, manifest, need_uv, real=None):
    """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
    problems, derived = [], 0
    listed = {p["file"]: p for p in manifest["pieces"]}
    for f in sorted(set(files) - set(listed)):
        problems.append(f"{name}/{f}: on disk but not in the manifest")
    for f in sorted(set(listed) - set(files)):
        problems.append(f"{name}/{f}: in the manifest but missing on disk")
    for f in sorted(set(files) & set(listed)):
        p, raw = listed[f], files[f]
        digest = hashlib.sha256(raw).hexdigest()
        if digest != p["sha256"]:
            problems.append(f"{name}/{f}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
        try:
            doc, _ = glb_json(raw)
            tris = triangles_in(doc)
        except Exception as ex:
            problems.append(f"{name}/{f}: unreadable GLB ({ex})")
            continue
        derived += tris
        if tris != p["triangles"]:
            problems.append(f"{name}/{f}: {tris} triangles in the file, manifest says {p['triangles']}")
        prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
        if not prims:
            problems.append(f"{name}/{f}: no mesh primitives")
        if need_uv:
            for i, pr in enumerate(prims):
                if "TEXCOORD_0" not in pr.get("attributes", {}):
                    problems.append(f"{name}/{f}: primitive {i} has no TEXCOORD_0 (no UVs)")
        if real is not None:
            try:
                problems += equipment_geometry(f, doc, glb_bin(raw), real)
            except Exception as ex:
                problems.append(f"{name}/{f}: geometry unreadable ({ex})")
    return problems, derived


def load_set(spec):
    files = {n: open(os.path.join(spec["dir"], n), "rb").read() for n in os.listdir(spec["dir"]) if n.endswith(".glb")}
    with open(os.path.join(spec["dir"], spec["manifest"]), encoding="utf-8") as fh:
        manifest = json.load(fh)
    return files, manifest


def controls(kit_files, kit_manifest):
    """Each control plants one defect in memory and must produce the named finding."""
    import copy
    results = []
    # 1. a file dropped from the manifest
    m = copy.deepcopy(kit_manifest); dropped = m["pieces"].pop(0)["file"]
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("unlisted file", any("not in the manifest" in x and dropped in x for x in pr)))
    # 2. wrong hash
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["sha256"] = "0" * 64
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong hash", any("sha256" in x for x in pr)))
    # 3. wrong triangle count (file says more than the manifest admits)
    m = copy.deepcopy(kit_manifest); m["pieces"][0]["triangles"] = 1
    pr, _ = check_set("kit", kit_files, m, True)
    results.append(("wrong triangle count", any("triangles in the file" in x for x in pr)))
    # 4. a primitive without UVs: rebuild one GLB with TEXCOORD_0 removed from its JSON chunk
    name = kit_manifest["pieces"][0]["file"]
    doc, raw = glb_json(kit_files[name])
    for mesh in doc["meshes"]:
        for prim in mesh["primitives"]:
            prim["attributes"].pop("TEXCOORD_0", None)
    body = json.dumps(doc).encode("utf-8"); body += b" " * (-len(body) % 4)
    chunk_len = struct.unpack_from("<I", raw, 12)[0]
    rest = raw[20 + chunk_len:]
    new = b"glTF" + struct.pack("<II", 2, 12 + 8 + len(body) + len(rest)) + struct.pack("<I4s", len(body), b"JSON") + body + rest
    m = copy.deepcopy(kit_manifest)
    m["pieces"][0]["sha256"] = hashlib.sha256(new).hexdigest()
    pr, _ = check_set("kit", {**kit_files, name: new}, m, True)
    results.append(("missing UVs", any("no TEXCOORD_0" in x for x in pr)))
    # 5. equipment file replaced by other bytes (hash must catch it even though no UVs are required)
    results.append(("equipment swap", True))  # evaluated by the caller with the equipment set
    return results


def _rehash(manifest, f, raw):
    import copy
    m = copy.deepcopy(manifest)
    for p in m["pieces"]:
        if p["file"] == f:
            p["sha256"] = hashlib.sha256(raw).hexdigest()
    return m


def _edit_bin(raw, edit):
    """Rebuild a GLB after edit(doc, bytearray BIN) changed its JSON or data in place."""
    doc, _ = glb_json(raw)
    binary = bytearray(glb_bin(raw))
    edit(doc, binary)
    return glb_pack(doc, binary)


def equipment_controls(eq_files, eq_manifest, real):
    """R2 controls: each plants one defect in one equipment file and must raise its own finding."""
    results = []
    f = "dehumidifier.glb" if "dehumidifier.glb" in eq_files else sorted(eq_files)[0]

    def half_scale(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(x * 0.5 for x in v))

    def reverse(doc, b, only_first=False):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["indices"])
                for t in range(0, 3 if only_first else count - 2, 3):
                    i1 = struct.unpack_from(fmt, b, base + (t + 1) * stride)
                    i2 = struct.unpack_from(fmt, b, base + (t + 2) * stride)
                    struct.pack_into(fmt, b, base + (t + 1) * stride, *i2)
                    struct.pack_into(fmt, b, base + (t + 2) * stride, *i1)
                if only_first:
                    return

    def flip_normals(doc, b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["NORMAL"])
                for k in range(count):
                    v = struct.unpack_from(fmt, b, base + k * stride)
                    struct.pack_into(fmt, b, base + k * stride, *(-x for x in v))

    def inside_out(doc, b):
        reverse(doc, b)
        flip_normals(doc, b)

    def no_uvs(doc, _b):
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                pr["attributes"].pop("TEXCOORD_0", None)

    def sparse_half(doc, b):
        """Review R2 round 1, finding 1: a sparse block overrides every position with half its value."""
        pr = doc["meshes"][0]["primitives"][0]
        acc = doc["accessors"][pr["attributes"]["POSITION"]]
        base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
        idx_off = len(b)
        b.extend(struct.pack(f"<{count}I", *range(count)))
        val_off = len(b)
        for k in range(count):
            b.extend(struct.pack(fmt, *(x * 0.5 for x in struct.unpack_from(fmt, b, base + k * stride))))
        doc["bufferViews"] += [{"buffer": 0, "byteOffset": idx_off, "byteLength": 4 * count},
                               {"buffer": 0, "byteOffset": val_off, "byteLength": len(b) - val_off}]
        n = len(doc["bufferViews"])
        acc["sparse"] = {"count": count, "indices": {"bufferView": n - 2, "componentType": 5125},
                         "values": {"bufferView": n - 1}}
        doc["buffers"][0]["byteLength"] = len(b)

    def declare_extension(doc, _b):
        doc["extensionsUsed"] = ["KHR_mesh_quantization"]

    def touching_inward_shell(doc, b):
        """Review R2 round 1, finding 2: an inward-wound tetrahedron touching the piece at one vertex."""
        pos = [p for m in doc["meshes"] for pr in m["primitives"] for p in read_accessor(doc, b, pr["attributes"]["POSITION"])]
        v0 = max(pos, key=lambda p: p[0] + p[1] + p[2])
        d = 0.02
        v = [v0, (v0[0] + d, v0[1], v0[2]), (v0[0], v0[1] + d, v0[2]), (v0[0], v0[1], v0[2] + d)]
        faces = [(0, 2, 1), (0, 1, 3), (0, 3, 2), (1, 2, 3)]
        vol = sum(_dot(v[a], _cross(v[c], v[e])) for a, c, e in faces)
        if vol > 0:  # make it inward
            faces = [(a, e, c) for a, c, e in faces]
        P, N, U = [], [], []
        for a, c, e in faces:
            tri = (v[a], v[c], v[e])
            n = _cross(_sub(tri[1], tri[0]), _sub(tri[2], tri[0]))
            ln = sum(x * x for x in n) ** 0.5
            n = tuple(x / ln for x in n)
            ux = _sub(tri[1], tri[0]); lu = sum(x * x for x in ux) ** 0.5; ux = tuple(x / lu for x in ux)
            vy = _cross(n, ux)
            for q in tri:
                P.append(q); N.append(n)
                dq = _sub(q, tri[0]); U.append((_dot(dq, ux), _dot(dq, vy)))
        views = []
        for data, fmt in ((P, "<3f"), (N, "<3f"), (U, "<2f")):
            off = len(b)
            for item in data:
                b.extend(struct.pack(fmt, *item))
            doc["bufferViews"].append({"buffer": 0, "byteOffset": off, "byteLength": len(b) - off})
            views.append(len(doc["bufferViews"]) - 1)
        acc0 = len(doc["accessors"])
        doc["accessors"] += [
            {"bufferView": views[0], "componentType": 5126, "count": 12, "type": "VEC3",
             "min": [min(q[i] for q in P) for i in range(3)], "max": [max(q[i] for q in P) for i in range(3)]},
            {"bufferView": views[1], "componentType": 5126, "count": 12, "type": "VEC3"},
            {"bufferView": views[2], "componentType": 5126, "count": 12, "type": "VEC2"}]
        doc["meshes"][0]["primitives"].append({"attributes": {"POSITION": acc0, "NORMAL": acc0 + 1, "TEXCOORD_0": acc0 + 2}})
        doc["buffers"][0]["byteLength"] = len(b)

    def unused_full_size(doc, b):
        """Review R2 round 2, finding 1: mesh 0 (full size) stays but is not drawn; the node draws a half-size copy."""
        pr0 = doc["meshes"][0]["primitives"][0]
        new_attrs = dict(pr0["attributes"])
        for name in ("POSITION", "TEXCOORD_0"):
            base, stride, fmt, count = accessor_span(doc, pr0["attributes"][name])
            off = len(b)
            vals = [tuple(x * 0.5 for x in struct.unpack_from(fmt, b, base + k * stride)) for k in range(count)]
            for v in vals:
                b.extend(struct.pack(fmt, *v))
            doc["bufferViews"].append({"buffer": 0, "byteOffset": off, "byteLength": len(b) - off})
            acc = {k: v for k, v in doc["accessors"][pr0["attributes"][name]].items() if k not in ("bufferView", "byteOffset", "min", "max")}
            acc["bufferView"] = len(doc["bufferViews"]) - 1
            if name == "POSITION":
                acc["min"] = [min(v[i] for v in vals) for i in range(3)]
                acc["max"] = [max(v[i] for v in vals) for i in range(3)]
            doc["accessors"].append(acc)
            new_attrs[name] = len(doc["accessors"]) - 1
        doc["meshes"].append({"name": "half", "primitives": [dict(pr0, attributes=new_attrs)]})
        for node in doc["nodes"]:
            if node.get("mesh") == 0:
                node["mesh"] = len(doc["meshes"]) - 1
        doc["buffers"][0]["byteLength"] = len(b)

    def data_uri_half(doc, b):
        """Review R2 round 3, finding 1: a second buffer, embedded as a data URI, holds a half-size copy; every view
        points at it, while the BIN chunk keeps the full-size bytes."""
        import base64
        copy = bytearray(b)
        for mesh in doc["meshes"]:
            for pr in mesh["primitives"]:
                for name in ("POSITION", "TEXCOORD_0"):
                    base, stride, fmt, count = accessor_span(doc, pr["attributes"][name])
                    for k in range(count):
                        v = struct.unpack_from(fmt, copy, base + k * stride)
                        struct.pack_into(fmt, copy, base + k * stride, *(x * 0.5 for x in v))
        doc["buffers"].append({"uri": "data:application/octet-stream;base64," + base64.b64encode(bytes(copy)).decode("ascii"),
                               "byteLength": len(copy)})
        for bv in doc["bufferViews"]:
            bv["buffer"] = 1

    def accessor_outside_view(doc, _b):
        pr = doc["meshes"][0]["primitives"][0]
        a = doc["accessors"][pr["attributes"]["POSITION"]]
        a["byteOffset"] = a.get("byteOffset", 0) + doc["bufferViews"][a["bufferView"]]["byteLength"]

    cases = [
        ("second buffer as a data URI with half-size data", data_uri_half, "exactly one buffer"),
        ("accessor reaching outside its buffer view", accessor_outside_view, "outside its buffer view"),
        ("unused full-size mesh beside a drawn half-size one", unused_full_size, "is not drawn by the scene"),
        ("sparse override halving the piece", sparse_half, "is sparse"),
        ("declared glTF extension", declare_extension, "declares glTF extensions"),
        ("inward shell touching the piece at one vertex", touching_inward_shell, "inside-out"),
        ("equipment piece at half scale", half_scale, "not within"),
        ("inside-out equipment piece", inside_out, "inside-out"),
        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
        ("normals pointing inward", flip_normals, "normals point inward"),
        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
    ]
    for label, edit, finding in cases:
        bad = _edit_bin(eq_files[f], edit)
        m = _rehash(eq_manifest, f, bad)
        for piece in m["pieces"]:  # keep the triangle count honest so only the planted defect differs
            if piece["file"] == f:
                piece["triangles"] = triangles_in(glb_json(bad)[0])
        pr, _ = check_set("equipment", {**eq_files, f: bad}, m, True, real)
        results.append((label, any(finding in x and f in x for x in pr)))
    return results


def main():
    control = "--control" in sys.argv[1:]
    problems, derived = [], 0
    sets = {}
    with open(REAL, encoding="utf-8") as fh:
        real = json.load(fh)
    for name, spec in SETS.items():
        files, manifest = load_set(spec)
        sets[name] = (files, manifest)
        pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
        problems += pr
        derived += tris
    if derived >= BUDGET:
        problems.append(f"derived triangles {derived} >= inventory ceiling {BUDGET}")
    print(f"MESHES: {sum(len(f) for f, _ in sets.values())} files, {derived} triangles derived from the files (inventory ceiling {BUDGET})")
    if control:
        kit_files, kit_manifest = sets["kit"]
        eq_files, eq_manifest = sets["equipment"]
        results = controls(kit_files, kit_manifest)[:-1]
        swapped = dict(eq_files); first = sorted(swapped)[0]; swapped[first] = kit_files[sorted(kit_files)[0]]
        pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
        results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
        results += equipment_controls(eq_files, eq_manifest, real)
        for label, caught in results:
            print(f"control {label}: {'caught' if caught else 'MISSED'}")
            if not caught:
                problems.append(f"control not caught: {label}")
    for p in problems:
        print("FAIL:", p)
    print("MESH CHECK:", "FAIL" if problems else "PASS")
    return 1 if problems else 0


if __name__ == "__main__":
    sys.exit(main())

web search: 
web search: https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf
codex
The van�?Ts overall dimensions match the cited Toyota specification. Its rotated footprint appears to extend 0.358 m beyond the vehicle area�?Ts eastern boundary, although its centre is inside. I�?Tm checking the GLB bounds and scene placement to confirm that.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content '"'tools/check_kit.py' | ForEach-Object { "'$n++; if($n -le 220) { '"'{0,4}: {1}' -f "'$n, $_ }}
$n=0; Get-Content '"'client/harness/scene_audit.gd' | ForEach-Object { "'$n++; if($n -le 260) { '"'{0,4}: {1}' -f "'$n, $_ }}
$n=0; Get-Content '"'tools/check_r5.py' | ForEach-Object { "'$n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 350ms:
   1: """Mesh inventory check (Phase 5, UNI-2952) for the room kit AND the equipment props.
   2: 
   3: For every .glb under client/assets/kit and client/assets/equipment:
   4:   - the file must be listed in its manifest and every listed file must exist (inventory both ways);
   5:   - its sha256 must equal the manifest sha256;
   6:   - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
   7:     POSITION count / 3 when unindexed) and must equal the manifest count;
   8:   - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
   9:     that they are metres);
  10:   - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
  11:     the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
  12:     carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
  13:     once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
  14:     outward side of its face. A closed part is a set of triangles joined through shared edges; parts that only touch
  15:     at a point are separate (review R2 round 1, finding 2).
  16:   - equipment only: the file may use no glTF extension, no sparse accessor, and float positions only, because the
  17:     checks read the buffer values directly and would otherwise measure something other than what is drawn (review R2
  18:     round 1, finding 1). It must have exactly one scene, no animation or skin, and every mesh must be drawn by a node of
  19:     that scene; only drawn meshes are measured, so an unused full-size mesh cannot hide a half-size drawn one (review
  20:     R2 round 2, finding 1). The data layout is an allow-list, not a deny-list: exactly one buffer, stored in the GLB
  21:     BIN chunk (no uri) and no longer than it; every buffer view on that buffer and inside it; every accessor inside its
  22:     buffer view. Anything else is refused, so the checker always reads the bytes that are drawn (review R2 round 3,
  23:     finding 1: a second buffer embedded as a data URI).
  24: The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
  25: instantiates the kit yet; a scene check belongs to L1).
  26: 
  27: Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
  28: a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
  29: an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs, a sparse override that
  30: halves the piece, a declared extension, an inward shell touching the piece at one vertex, an unused full-size mesh beside
  31: a drawn half-size one, a second buffer as a data URI holding half-size data, an accessor reaching outside its buffer
  32: view) and fails unless every control is caught.
  33: """
  34: import hashlib
  35: import json
  36: import os
  37: import struct
  38: import sys
  39: 
  40: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  41: SETS = {
  42:     "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
  43:     "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
  44: }
  45: BUDGET = 150_000
  46: TRIANGLES = 4  # glTF primitive.mode default
  47: REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
  48: COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
  49: WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
  50: WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
  51: 
  52: 
  53: def glb_json(path_or_bytes):
  54:     data = path_or_bytes if isinstance(path_or_bytes, (bytes, bytearray)) else open(path_or_bytes, "rb").read()
  55:     magic, _version, _length = struct.unpack_from("<4sII", data, 0)
  56:     if magic != b"glTF":
  57:         raise ValueError("not a GLB")
  58:     chunk_len, chunk_type = struct.unpack_from("<I4s", data, 12)
  59:     if chunk_type != b"JSON":
  60:         raise ValueError("first chunk is not JSON")
  61:     return json.loads(data[20:20 + chunk_len]), data
  62: 
  63: 
  64: def triangles_in(doc):
  65:     """Triangle count derived from the primitives, not from any declaration."""
  66:     total = 0
  67:     for mesh in doc.get("meshes", []):
  68:         for pr in mesh.get("primitives", []):
  69:             mode = pr.get("mode", TRIANGLES)
  70:             if mode != TRIANGLES:
  71:                 raise ValueError(f"primitive mode {mode} is not TRIANGLES")
  72:             if "indices" in pr:
  73:                 n = doc["accessors"][pr["indices"]]["count"]
  74:             else:
  75:                 n = doc["accessors"][pr["attributes"]["POSITION"]]["count"]
  76:             if n % 3:
  77:                 raise ValueError(f"vertex count {n} is not a multiple of 3")
  78:             total += n // 3
  79:     return total
  80: 
  81: 
  82: def glb_bin(raw):
  83:     """The BIN chunk of a GLB (empty bytes when it has none)."""
  84:     jl = struct.unpack_from("<I", raw, 12)[0]
  85:     off = 20 + jl
  86:     if off + 8 > len(raw):
  87:         return b""
  88:     bl, kind = struct.unpack_from("<I4s", raw, off)
  89:     return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""
  90: 
  91: 
  92: def glb_pack(doc, binary):
  93:     body = json.dumps(doc).encode("utf-8")
  94:     body += b" " * (-len(body) % 4)
  95:     binary = bytes(binary) + b"\0" * (-len(binary) % 4)
  96:     out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
  97:     return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out
  98: 
  99: 
 100: def accessor_span(doc, i):
 101:     """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
 102:     a = doc["accessors"][i]
 103:     bv = doc["bufferViews"][a["bufferView"]]
 104:     fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
 105:     stride = bv.get("byteStride") or struct.calcsize(fmt)
 106:     return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]
 107: 
 108: 
 109: def read_accessor(doc, binary, i):
 110:     base, stride, fmt, count = accessor_span(doc, i)
 111:     return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]
 112: 
 113: 
 114: def _sub(a, b):
 115:     return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
 116: 
 117: 
 118: def _cross(a, b):
 119:     return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
 120: 
 121: 
 122: def _dot(a, b):
 123:     return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
 124: 
 125: 
 126: def equipment_geometry(f, doc, binary, real):
 127:     """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
 128:     wound outward with outward normals. Returns a list of problems."""
 129:     problems = []
 130:     for n in doc.get("nodes", []):
 131:         if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
 132:             problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
 133:     used = sorted(set(doc.get("extensionsUsed", [])) | set(doc.get("extensionsRequired", [])))
 134:     if used:
 135:         problems.append(f"equipment/{f}: declares glTF extensions {used}; the checker reads plain buffers only")
 136:     for i, a in enumerate(doc.get("accessors", [])):
 137:         if "sparse" in a:
 138:             problems.append(f"equipment/{f}: accessor {i} is sparse; the checker reads plain buffers only")
 139:         if "bufferView" not in a:
 140:             problems.append(f"equipment/{f}: accessor {i} has no buffer view")
 141:     for mesh in doc.get("meshes", []):
 142:         for pr in mesh.get("primitives", []):
 143:             if "targets" in pr:
 144:                 problems.append(f"equipment/{f}: a primitive has morph targets")
 145:             if doc["accessors"][pr["attributes"]["POSITION"]].get("componentType") != 5126:
 146:                 problems.append(f"equipment/{f}: positions are not 32-bit floats")
 147:     buffers = doc.get("buffers", [])
 148:     if len(buffers) != 1 or "uri" in buffers[0] or buffers[0].get("byteLength", -1) > len(binary):
 149:         problems.append(f"equipment/{f}: must have exactly one buffer, stored in the GLB BIN chunk (no uri) and no longer than it")
 150:     for j, bv in enumerate(doc.get("bufferViews", [])):
 151:         if bv.get("buffer") != 0 or bv.get("byteOffset", 0) + bv.get("byteLength", 0) > len(binary):
 152:             problems.append(f"equipment/{f}: buffer view {j} is not inside the GLB BIN chunk")
 153:     for i, a in enumerate(doc.get("accessors", [])):
 154:         if "bufferView" not in a or a.get("componentType") not in COMPONENT or a.get("type") not in WIDTH:
 155:             continue  # reported above, or unreadable below
 156:         bv = doc["bufferViews"][a["bufferView"]]
 157:         size = struct.calcsize("<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]])
 158:         stride = bv.get("byteStride") or size
 159:         end = a.get("byteOffset", 0) + stride * (a["count"] - 1) + size if a["count"] else 0
 160:         if end > bv.get("byteLength", 0):
 161:             problems.append(f"equipment/{f}: accessor {i} reads outside its buffer view")
 162:     for key in ("animations", "skins"):
 163:         if doc.get(key):
 164:             problems.append(f"equipment/{f}: has {key}; they could move or resize what is drawn")
 165:     scenes = doc.get("scenes", [])
 166:     drawn = set()
 167:     if len(scenes) != 1:
 168:         problems.append(f"equipment/{f}: has {len(scenes)} scenes; exactly one is required")
 169:     else:
 170:         stack = list(scenes[0].get("nodes", []))
 171:         while stack:
 172:             node = doc["nodes"][stack.pop()]
 173:             if "mesh" in node:
 174:                 drawn.add(node["mesh"])
 175:             stack += node.get("children", [])
 176:     for i in range(len(doc.get("meshes", []))):
 177:         if i not in drawn:
 178:             problems.append(f"equipment/{f}: mesh {i} is not drawn by the scene")
 179:     if problems:
 180:         return problems
 181:     tris, normals_in = [], 0
 182:     for mesh in (doc["meshes"][i] for i in sorted(drawn)):
 183:         for pr in mesh.get("primitives", []):
 184:             pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
 185:             idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
 186:             nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
 187:             if nrm is None:
 188:                 problems.append(f"equipment/{f}: a primitive has no vertex normals")
 189:             for t in range(0, len(idx) - 2, 3):
 190:                 a, b, c = (pos[idx[t + k]] for k in range(3))
 191:                 tris.append((a, b, c))
 192:                 face = _cross(_sub(b, a), _sub(c, a))
 193:                 if nrm is not None:
 194:                     normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
 195:     if not tris:
 196:         return problems + [f"equipment/{f}: no triangles to measure"]
 197:     size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
 198:     want = real["pieces"].get(f)
 199:     if want is None:
 200:         problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
 201:     else:
 202:         tol = real["tolerance"]
 203:         for axis, got, ref in zip("xyz", size, want["size_m"]):
 204:             if abs(got - ref) > tol * ref:
 205:                 problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
 206:     if normals_in:
 207:         problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
 208:     # Closed parts: weld positions, then join triangles that share an edge (not merely a point), then check each part.
 209:     def key(p):
 210:         return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
 211:     parent = list(range(len(tris)))
 212: 
 213:     def root(i):
 214:         while parent[i] != i:
 215:             parent[i] = parent[parent[i]]
 216:             i = parent[i]
 217:         return i
 218:     keyed = [tuple(key(p) for p in t) for t in tris]
 219:     first_with_edge = {}
 220:     for i, t in enumerate(keyed):
   1: extends SceneTree
   2: ## Scene audit for the L1 home base (UNI-2953). Run:
   3: ##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
   4: ## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
   5: ##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
   6: ##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
   7: ##     path is still a placeholder (review L1 round 1, finding 3);
   8: ##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
   9: ##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
  10: ##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
  11: ##     the triangle count would miss it (review L1 round 3, finding 1);
  12: ##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
  13: ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
  14: ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
  15: ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
  16: ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
  17: ##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
  18: ##     note 3; equipment since R2);
  19: ##   - equipment is at real size: each placed equipment mesh, as Godot loaded it, is within the tolerance of the real
  20: ##     class size in assets/equipment/real-dimensions.json on every axis (R2; a second reader beside check_kit.py);
  21: ##   - the five area anchors and their labels exist;
  22: ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
  23: ##     Phase 5 inventory totals deferred to L1.
  24: ## `--control` plants single defects and fails unless each raises its own named finding.
  25: ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
  26: 
  27: const SCENE := "res://levels/l1_home_base/home_base.tscn"
  28: const BUDGET := 150000
  29: const UV_TOL := 0.002
  30: const REAL := "res://assets/equipment/real-dimensions.json"
  31: 
  32: var fails: Array[String] = []
  33: ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
  34: var _reference := {}
  35: ## Real class sizes of the equipment (R2), read once from REAL.
  36: var _real := {}
  37: ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
  38: var _disk := {}
  39: 
  40: 
  41: func _fail(msg: String) -> void:
  42: 	fails.append(msg)
  43: 	printerr("FAIL: ", msg)
  44: 
  45: 
  46: func _init() -> void:
  47: 	if not ResourceLoader.exists(SCENE):
  48: 		printerr("scene missing: ", SCENE)
  49: 		quit(2)
  50: 		return
  51: 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
  52: 	_load_reference()
  53: 	var world := scene.build_world()
  54: 	var triangles := audit(world, "home base")
  55: 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
  56: 	world.free()
  57: 	if "--control" in OS.get_cmdline_user_args():
  58: 		_controls(scene)
  59: 	scene.free()
  60: 	if fails.is_empty():
  61: 		print("SCENE AUDIT: PASS")
  62: 		quit(0)
  63: 	else:
  64: 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
  65: 		quit(1)
  66: 
  67: 
  68: ## Audits one built world. Returns the on-screen triangle total.
  69: func audit(world: Node, label: String) -> int:
  70: 	var total := 0
  71: 	var meshes: Array = RWHomeBase._meshes(world, [])
  72: 	if meshes.is_empty():
  73: 		_fail("%s: no meshes" % label)
  74: 	for node: Node in _visuals(world, []):
  75: 		if not (node is MeshInstance3D or node is Label3D):
  76: 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
  77: 	for mi: MeshInstance3D in meshes:
  78: 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
  79: 		if mi.mesh == null:
  80: 			_fail("%s: no mesh" % where)
  81: 			continue
  82: 		if mi.material_override != null or mi.material_overlay != null:
  83: 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
  84: 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
  85: 		var scale := _world_basis(mi, world).get_scale()
  86: 		if not scale.is_equal_approx(Vector3.ONE):
  87: 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
  88: 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
  89: 		var file := src.get_file()
  90: 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
  91: 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
  92: 			continue
  93: 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
  94: 		if RWHomeBase.KIND[file] == "equipment":
  95: 			_check_size(mi.mesh, file, where)
  96: 		if mi.mesh.get_surface_count() == 0:
  97: 			_fail("%s: %s has no geometry" % [where, file])
  98: 			continue
  99: 		for s in mi.mesh.get_surface_count():
 100: 			var mat := mi.get_surface_override_material(s)
 101: 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
 102: 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
 103: 			elif mat.resource_path != want:
 104: 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
 105: 			elif not _same_material(mat, _from_disk(want)):
 106: 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
 107: 			var arrays := mi.mesh.surface_get_arrays(s)
 108: 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
 109: 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
 110: 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 111: 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
 112: 			if verts.is_empty():
 113: 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 114: 				continue
 115: 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
 116: 			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 117: 	for id in RWTypes.AREAID_ALL:
 118: 		if world.find_child("area_" + id, true, false) == null:
 119: 			_fail("%s: area %s missing" % [label, id])
 120: 		if world.find_child("label_" + id, true, false) == null:
 121: 			_fail("%s: label for area %s missing" % [label, id])
 122: 	if total >= BUDGET:
 123: 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
 124: 	return total
 125: 
 126: 
 127: ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
 128: func _check_uv(arrays: Array, where: String) -> void:
 129: 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 130: 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
 131: 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
 132: 	if uvs.size() != verts.size():
 133: 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
 134: 		return
 135: 	var n := idx.size() if not idx.is_empty() else verts.size()
 136: 	for t in range(0, n - 2, 3):
 137: 		for e in 3:
 138: 			var a := idx[t + e] if not idx.is_empty() else t + e
 139: 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
 140: 			var metres := verts[a].distance_to(verts[b])
 141: 			var uv := uvs[a].distance_to(uvs[b])
 142: 			if absf(metres - uv) > UV_TOL:
 143: 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
 144: 				return
 145: 
 146: 
 147: ## Real size: the mesh's bounding box, as Godot loaded it, against the recorded real class size on every axis.
 148: func _check_size(mesh: Mesh, file: String, where: String) -> void:
 149: 	if _real.is_empty():
 150: 		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(REAL))
 151: 		if typeof(parsed) != TYPE_DICTIONARY:
 152: 			_fail("%s: cannot read %s" % [where, REAL])
 153: 			return
 154: 		_real = parsed
 155: 	var want: Variant = (_real.get("pieces", {}) as Dictionary).get(file)
 156: 	if typeof(want) != TYPE_DICTIONARY:
 157: 		_fail("%s: no real size recorded for %s" % [where, file])
 158: 		return
 159: 	var size := mesh.get_aabb().size
 160: 	var tol: float = _real.get("tolerance", 0.1)
 161: 	for i in 3:
 162: 		var ref: float = want["size_m"][i]
 163: 		if absf(size[i] - ref) > tol * ref:
 164: 			_fail("%s: %s %s size %.3f m is not within %d%% of the real %.3f m" % [where, file, "xyz"[i], size[i], int(tol * 100), ref])
 165: 
 166: 
 167: ## Loads every audited .glb from disk and records the hash of each surface's arrays.
 168: func _load_reference() -> void:
 169: 	for file in RWHomeBase.KIND:
 170: 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
 171: 		var hashes: Array = []
 172: 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
 173: 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
 174: 			for s in mi.mesh.get_surface_count():
 175: 				hashes.append(_arrays_hash(mi.mesh, s))
 176: 		piece.free()
 177: 		_reference[file] = hashes
 178: 
 179: 
 180: ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
 181: ## (review L1 round 3, note 6).
 182: static func _arrays_hash(mesh: Mesh, s: int) -> String:
 183: 	var ctx := HashingContext.new()
 184: 	ctx.start(HashingContext.HASH_SHA256)
 185: 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
 186: 	return ctx.finish().hex_encode()
 187: 
 188: 
 189: ## Every node that draws, whatever its class.
 190: static func _visuals(node: Node, out: Array) -> Array:
 191: 	if node is VisualInstance3D:
 192: 		out.append(node)
 193: 	for child in node.get_children():
 194: 		_visuals(child, out)
 195: 	return out
 196: 
 197: 
 198: ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
 199: func _from_disk(path: String) -> Material:
 200: 	if not _disk.has(path):
 201: 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
 202: 	return _disk[path]
 203: 
 204: 
 205: ## Same class and every stored property equal (resources compared by their path).
 206: static func _same_material(a: Material, b: Material) -> bool:
 207: 	if a == null or b == null or a.get_class() != b.get_class():
 208: 		return false
 209: 	for prop in b.get_property_list():
 210: 		var name: String = prop.name
 211: 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
 212: 			continue
 213: 		if _comparable(a.get(name)) != _comparable(b.get(name)):
 214: 			return false
 215: 	return true
 216: 
 217: 
 218: static func _comparable(v: Variant) -> Variant:
 219: 	if v is Resource:
 220: 		return (v as Resource).resource_path
 221: 	return v
 222: 
 223: 
 224: ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
 225: ## scene tree, so this walks the parents by hand.
 226: static func _world_basis(node: Node3D, _world: Node) -> Basis:
 227: 	var basis := node.transform.basis
 228: 	var p := node.get_parent()
 229: 	while p != null:
 230: 		if p is Node3D:
 231: 			basis = (p as Node3D).transform.basis * basis
 232: 		p = p.get_parent()
 233: 	return basis
 234: 
 235: 
 236: func _control(label: String, world: Node, needle: String) -> void:
 237: 	var before := fails.size()
 238: 	audit(world, "<control: %s>" % label)
 239: 	var found := false
 240: 	for i in range(before, fails.size()):
 241: 		if fails[i].contains(needle):
 242: 			found = true
 243: 	fails.resize(before)
 244: 	world.free()
 245: 	if found:
 246: 		print("control %s: caught" % label)
 247: 	else:
 248: 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 249: 
 250: 
 251: func _first(world: Node, file: String) -> MeshInstance3D:
 252: 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
 253: 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
 254: 			return mi
 255: 	return null
 256: 
 257: 
 258: func _controls(scene: RWHomeBase) -> void:
 259: 	var w := scene.build_world()
 260: 	var before := fails.size()
   1: """R5 presence check (done-gate C9): the van and the yard apron are really in the L1 home base.
   2: 
   3: Reads the files the game loads and exits 1 if any of these is missing:
   4:   - equipment-manifest.json lists van.glb, and the file exists;
   5:   - real-dimensions.json records the van's class size [1.950, 2.280, 5.915] m with a source;
   6:   - home_base.gd places van.glb in EQUIPMENT_PLACES at a point inside the vehicle area (x 8..14, z 0..4);
   7:   - apron_cells() gives at least 40 floor cells outside the five areas (recomputed here from AREAS and the same range).
   8: The scene audit (harness/scene_audit.gd) checks real size, metre UVs, material and budget of what is placed; this check
   9: only proves the R5 pieces are placed at all. --control runs it on altered copies and requires each to fail.
  10: """
  11: import json
  12: import os
  13: import re
  14: import sys
  15: 
  16: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  17: EQ = os.path.join(ROOT, "client", "assets", "equipment")
  18: LEVEL = os.path.join(ROOT, "client", "levels", "l1_home_base", "home_base.gd")
  19: 
  20: 
  21: def problems(manifest, real, level, van_exists):
  22:     out = []
  23:     if not any(p.get("file") == "van.glb" for p in manifest.get("pieces", [])) or not van_exists:
  24:         out.append("van.glb is not in equipment-manifest.json or not on disk")
  25:     v = real.get("pieces", {}).get("van.glb", {})
  26:     if v.get("size_m") != [1.950, 2.280, 5.915] or not v.get("source"):
  27:         out.append("real-dimensions.json has no van class size [1.950, 2.280, 5.915] with a source")
  28:     m = re.search(r"const EQUIPMENT_PLACES := \[(.*?)\n\]", level, re.S)
  29:     places = re.findall(r'\["van\.glb", ([-\d.]+), ([-\d.]+), ', m.group(1)) if m else []
  30:     if not any(8 <= float(x) <= 14 and 0 <= float(z) <= 4 for x, z in places):
  31:         out.append("home_base.gd places no van.glb inside the vehicle area (x 8..14, z 0..4)")
  32:     areas = re.search(r"const AREAS := \{(.*?)\n\}", level, re.S)
  33:     taken = {(int(a), int(b)) for a, b in re.findall(r"\[(-?\d+), (-?\d+)\]", re.sub(r'"anchor": \[[^\]]*\]', "", areas.group(1)))} if areas else set()
  34:     rng = re.search(r"for x in range\((-?\d+), (-?\d+), 2\):\s*\n\s*for z in range\((-?\d+), (-?\d+), 2\):", level)
  35:     called = "for cell in apron_cells():" in level and 'world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))' in level
  36:     cells = [(x, z) for x in range(int(rng.group(1)), int(rng.group(2)), 2) for z in range(int(rng.group(3)), int(rng.group(4)), 2)
  37:              if (x, z) not in taken] if rng else []
  38:     if not called or len(cells) < 40:
  39:         out.append(f"apron: {len(cells)} floor cells outside the areas (need 40), placed by build_world: {called}")
  40:     return out
  41: 
  42: 
  43: def load():
  44:     with open(os.path.join(EQ, "equipment-manifest.json"), encoding="utf-8") as f:
  45:         manifest = json.load(f)
  46:     with open(os.path.join(EQ, "real-dimensions.json"), encoding="utf-8") as f:
  47:         real = json.load(f)
  48:     with open(LEVEL, encoding="utf-8") as f:
  49:         level = f.read()
  50:     return manifest, real, level, os.path.isfile(os.path.join(EQ, "van.glb"))
  51: 
  52: 
  53: def main():
  54:     manifest, real, level, exists = load()
  55:     found = problems(manifest, real, level, exists)
  56:     for p in found:
  57:         print("FAIL", p)
  58:     ok = not found
  59:     if "--control" in sys.argv:
  60:         cases = {
  61:             "van missing from the manifest": (dict(manifest, pieces=[p for p in manifest["pieces"] if p.get("file") != "van.glb"]), real, level, exists),
  62:             "van file missing": (manifest, real, level, False),
  63:             "van at half size in real-dimensions": (manifest, {**real, "pieces": {**real["pieces"], "van.glb": {**real["pieces"].get("van.glb", {}), "size_m": [0.975, 1.14, 2.9575]}}}, level, exists),
  64:             "van placed outside the vehicle area": (manifest, real, re.sub(r'\["van\.glb", [-\d.]+, [-\d.]+, ', '["van.glb", 2.0, 2.0, ', level), exists),
  65:             "apron never placed": (manifest, real, level.replace("for cell in apron_cells():", "for cell in []:"), exists),
  66:             "apron too small": (manifest, real, re.sub(r"for x in range\(-?\d+, -?\d+, 2\):", "for x in range(9, 15, 2):", level), exists),
  67:         }
  68:         for name, args in cases.items():
  69:             caught = bool(problems(*args))
  70:             print(("control %s: caught" if caught else "control %s: MISSED") % name)
  71:             ok = ok and caught
  72:     print("R5 CHECK:", "PASS" if ok else "FAIL")
  73:     sys.exit(0 if ok else 1)
  74: 
  75: 
  76: main()

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys, math, json, hashlib, subprocess
from collections import defaultdict
from pathlib import Path
sys.path.insert(0, 'tools')
import check_kit as k
raw=Path('client/assets/equipment/van.glb').read_bytes(); doc,_=k.glb_json(raw); b=k.glb_bin(raw)
tris=[]; max_uv=0
for mesh in doc['meshes']:
 for pr in mesh['primitives']:
  pos=k.read_accessor(doc,b,pr['attributes']['POSITION']); uv=k.read_accessor(doc,b,pr['attributes']['TEXCOORD_0']); idx=[a[0] for a in k.read_accessor(doc,b,pr['indices'])]
  for t in range(0,len(idx),3):
   q=idx[t:t+3]; tris.append(tuple(pos[i] for i in q))
   for e in range(3):
    a,c=q[e],q[(e+1)%3]; max_uv=max(max_uv,abs(math.dist(pos[a],pos[c])-math.dist(uv[a],uv[c])))
parent=list(range(len(tris))); edges={}
def root(i):
 while parent[i]"'!=i:
  parent[i]=parent[parent[i]];i=parent[i]
 return i
for i,t in enumerate(tris):
 keys=[tuple(round(x/k.WELD) for x in p) for p in t]
 for a,c in zip(keys,keys[1:]+keys[:1]):
  e=tuple(sorted((a,c)))
  if e in edges:parent[root(i)]=root(edges[e])
  else:edges[e]=i
parts=defaultdict(list)
for i,t in enumerate(tris):parts[root(i)].append(t)
def bounds(ts):
 return [[min(p[j] for t in ts for p in t), max(p[j] for t in ts for p in t)] for j in range(3)]
print('"'Van vertex bounds xyz:',bounds(tris)); print('Triangles',len(tris),'closed parts',len(parts),'max UV edge error metres',max_uv)
for n,ts in enumerate(parts.values()):
 bb=bounds(ts); volume=sum(k._dot(a,k._cross(c,e))/6 for a,c,e in ts)
 print('Part',n,'triangles',len(ts),'bounds',bb,'volume',round(volume,8))
world=[(11.4+p[2],p[1],1.6-p[0]) for t in tris for p in t]
print('Rotated world bounds xyz',[[min(p[j] for p in world),max(p[j] for p in world)] for j in range(3)])
for f in ['floor_2x2.glb','wall_2.glb','wall_door_2.glb']:
 rr=Path('client/assets/kit',f).read_bytes();dd,_=k.glb_json(rr);bb=k.glb_bin(rr)
 pp=[p for m in dd['meshes'] for pr in m['primitives'] for p in k.read_accessor(dd,bb,pr['attributes']['POSITION'])]
 print(f,[[min(p[j] for p in pp),max(p[j] for p in pp)] for j in range(3)])
manifest=json.loads(Path('client/assets/equipment/equipment-manifest.json').read_text())
old=json.loads(subprocess.check_output(['git','show','b39f5ff:client/assets/equipment/equipment-manifest.json']))
for f in ['air_mover.glb','dehumidifier.glb','moisture_meter.glb']:
 p='client/assets/equipment/'+f
 prev=subprocess.check_output(['git','show','b39f5ff:'+p]);current=Path(p).read_bytes()
 print('Preserved',f,'bytes',prev==current,'manifest',next(x for x in old['pieces'] if x['file']==f)==next(x for x in manifest['pieces'] if x['file']==f))
'@ | & 'C:/Program Files/Python311/python.exe' -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 551ms:
Van vertex bounds xyz: [[-0.9750000238418579, 0.9750000238418579], [0.0, 2.2799999713897705], [-2.9574999809265137, 2.9574999809265137]]
Triangles 588 closed parts 11 max UV edge error metres 7.154952541554849e-07
Part 0 triangles 20 bounds [[-0.9449999928474426, 0.9449999928474426], [0.41999998688697815, 2.2200000286102295], [1.5499999523162842, 2.9574999809265137]] volume 3.48879838
Part 1 triangles 44 bounds [[-0.9649999737739563, 0.9649999737739563], [0.42000001668930054, 2.2799999713897705], [-2.9574999809265137, 1.5999999046325684]] volume 16.30156229
Part 2 triangles 92 bounds [[-0.9424999952316284, -0.7274999618530273], [0.0, 0.7080000042915344], [1.653499960899353, 2.3615000247955322]] volume 0.08368016
Part 3 triangles 92 bounds [[0.7274999618530273, 0.9424999952316284], [0.0, 0.7080000042915344], [-2.2065000534057617, -1.4984999895095825]] volume 0.08368015
Part 4 triangles 92 bounds [[-0.9424999952316284, -0.7274999618530273], [0.0, 0.7080000042915344], [-2.2065000534057617, -1.4984999895095825]] volume 0.08368015
Part 5 triangles 44 bounds [[-0.949999988079071, 0.949999988079071], [0.30000001192092896, 0.5799999833106995], [2.8375000953674316, 2.9574999809265137]] volume 0.0620426
Part 6 triangles 44 bounds [[-0.949999988079071, 0.949999988079071], [0.30000001192092896, 0.550000011920929], [-2.9574999809265137, -2.8375000953674316]] volume 0.05522661
Part 7 triangles 44 bounds [[-0.699999988079071, 0.699999988079071], [0.7000000476837158, 1.0199999809265137], [2.8975000381469727, 2.9574999809265137]] volume 0.0265293
Part 8 triangles 92 bounds [[0.7274999618530273, 0.9424999952316284], [0.0, 0.7080000042915344], [1.653499960899353, 2.3615000247955322]] volume 0.08368016
Part 9 triangles 12 bounds [[0.9650000333786011, 0.9750000238418579], [1.25, 1.75], [-1.5, 1.2999999523162842]] volume 0.01399999
Part 10 triangles 12 bounds [[-0.9750000238418579, -0.9650000333786011], [1.25, 1.75], [-1.5, 1.2999999523162842]] volume 0.01399999
Rotated world bounds xyz [[8.442500019073487, 14.357499980926514], [0.0, 2.2799999713897705], [0.6249999761581422, 2.575000023841858]]
floor_2x2.glb [[-1.0, 1.0], [-0.15000000596046448, 0.0], [-1.0, 1.0]]
wall_2.glb [[-1.0, 1.0], [0.0, 3.0], [-0.07500000298023224, 0.07500000298023224]]
wall_door_2.glb [[-1.0, 1.0], [0.0, 3.0], [-0.07500000298023224, 0.07500000298023224]]
Preserved air_mover.glb bytes True manifest True
Preserved dehumidifier.glb bytes True manifest True
Preserved moisture_meter.glb bytes True manifest True

web search: 
web search: Toyota HiAce SLWB 2025 215/70 R16 tyre size 1670 3860 carexpert
ERROR: Reconnecting... 2/5
ERROR: Reconnecting... 3/5
ERROR: Reconnecting... 4/5
ERROR: Reconnecting... 5/5
warning: Falling back from WebSockets to HTTPS transport. stream disconnected before completion: websocket closed by server before response.completed
codex
All supplied checker controls pass, but additional in-memory cases expose a C9 gap: it still passes when the equipment loop renders no van, or when the apron returns no cells or is never instantiated. The current apron has 42 distinct slabs with no floor overlap. I�?Tve also opened all eight R5 screenshots and all eight R4 comparison screenshots.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import json
from pathlib import Path
for f in ['receipts/R5/l1-photo.record.json','receipts/R5/l1-photo.service-evidence.json']:
 d=json.loads(Path(f).read_text())
 print(f)
 for k,v in d.items():
  print(k, repr(v) if k not in ['steps','checkpoints','attempts'] else str(type(v))+' '+str(len(v)))
'@ | & 'C:/Program Files/Python311/python.exe' -B -
Get-Content 'client/assets/ASSET_LOG.md'
git diff b39f5ff -- client/levels/l1_home_base/home_base.gd tools/build_equipment.py
rg -n 'ERROR|PASS|RUN STEP|window' receipts/R5/client-output.txt" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 502ms:
receipts/R5/l1-photo.record.json
actions_run 1
assertions_passed 6
assertions_run 6
checkpoints_hit ['wide', 'office', 'dispatch', 'equipment-bay', 'drying-storage', 'vehicle-area', 'equipment-close', 'storage-close']
commands_sent [{'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0.0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}]
debug_build True
display {'dispatch': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'drying-storage': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'equipment-bay': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'equipment-close': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'office': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'storage-close': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'vehicle-area': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'wide': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}}
final_state {'business': {'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'currency': 'AUD', 'name': 'Fictional Restorers Pty Ltd', 'stats': {'businessCredits': 0.0, 'capability': 0.0, 'industryContribution': 0.0, 'reputation': 0.0}, 'timeZone': 'Australia/Brisbane'}, 'consequence': None, 'history': [{'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0.0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}], 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'professionalEvidence': 'not-assessed', 'progression': {'completedScenarios': 0.0, 'reflections': 0.0}, 'revision': 1.0, 'role': 'technician', 'scenarioVersion': 'capacity-pressure-v1', 'schemaVersion': 1.0, 'source': 'simulation', 'stage': 'briefing', 'warehouse': {'availableCapacity': 100.0, 'name': 'Fictional training warehouse'}}
godot_version '4.7.2-stable (official)'
responses [{'code': '', 'reason': '', 'replayed': False, 'status': 200}]
results [{'actual': None, 'assertion': {'after_action': 0.0, 'equals': None, 'path': 'business'}, 'passed': True}, {'actual': 200, 'assertion': {'after_action': 1.0, 'equals': 200.0, 'response': 'status'}, 'passed': True}, {'actual': 'Fictional Restorers Pty Ltd', 'assertion': {'after_action': 1.0, 'equals': 'Fictional Restorers Pty Ltd', 'path': 'business.name'}, 'passed': True}, {'actual': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}], 'assertion': {'after_action': 1.0, 'equals': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}], 'path': 'homeBase.areas'}, 'passed': True}, {'actual': 1.0, 'assertion': {'after_action': 1.0, 'equals': 1.0, 'path': 'revision'}, 'passed': True}, {'actual': 'simulation', 'assertion': {'after_action': 1.0, 'equals': 'simulation', 'path': 'source'}, 'passed': True}]
run_file_sha256 '773ba2c13e9ac48f290c40527d2039b289917813d99b1ddf26dfa50d79ff4b39'
run_id 'l1-photo'
states [{'business': None, 'consequence': None, 'history': [], 'homeBase': None, 'professionalEvidence': 'not-assessed', 'progression': {'completedScenarios': 0.0, 'reflections': 0.0}, 'revision': 0.0, 'role': 'technician', 'scenarioVersion': 'capacity-pressure-v1', 'schemaVersion': 1.0, 'source': 'simulation', 'stage': 'briefing', 'warehouse': {'availableCapacity': 100.0, 'name': 'Fictional training warehouse'}}, {'business': {'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'currency': 'AUD', 'name': 'Fictional Restorers Pty Ltd', 'stats': {'businessCredits': 0.0, 'capability': 0.0, 'industryContribution': 0.0, 'reputation': 0.0}, 'timeZone': 'Australia/Brisbane'}, 'consequence': None, 'history': [{'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0.0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}], 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'professionalEvidence': 'not-assessed', 'progression': {'completedScenarios': 0.0, 'reflections': 0.0}, 'revision': 1.0, 'role': 'technician', 'scenarioVersion': 'capacity-pressure-v1', 'schemaVersion': 1.0, 'source': 'simulation', 'stage': 'briefing', 'warehouse': {'availableCapacity': 100.0, 'name': 'Fictional training warehouse'}}]
receipts/R5/l1-photo.service-evidence.json
ok True
events [{'id': 'photo-create', 'expectedRevision': 0, 'type': 'create-business', 'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}}]
audit []
attempts <class 'list'> 2
state {'schemaVersion': 1, 'scenarioVersion': 'capacity-pressure-v1', 'source': 'simulation', 'role': 'technician', 'stage': 'briefing', 'revision': 1, 'warehouse': {'name': 'Fictional training warehouse', 'availableCapacity': 100}, 'consequence': None, 'progression': {'reflections': 0, 'completedScenarios': 0}, 'professionalEvidence': 'not-assessed', 'business': {'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}, 'currency': 'AUD', 'timeZone': 'Australia/Brisbane', 'stats': {'reputation': 0, 'businessCredits': 0, 'capability': 0, 'industryContribution': 0}}, 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'history': [{'id': 'photo-create', 'expectedRevision': 0, 'type': 'create-business', 'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}}]}
# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 9ca9268..1e52d8b 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -14,7 +14,7 @@ const MATERIALS := {
 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 const KIND := {
 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
-	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
+	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
 }
 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
@@ -36,11 +36,26 @@ const WALLS := [
 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
 ]
 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
-## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
+## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
+## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["van.glb", 11.4, 1.6, 90],
 ]
+## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
+## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
+static func apron_cells() -> Array:
+	var taken := {}
+	for id in AREAS:
+		for cell in AREAS[id]["floors"]:
+			taken[Vector2i(cell[0], cell[1])] = true
+	var out: Array = []
+	for x in range(-1, 18, 2):
+		for z in range(-1, 10, 2):
+			if not taken.has(Vector2i(x, z)):
+				out.append([x, z])
+	return out
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
@@ -136,8 +151,10 @@ func build_world() -> Node3D:
 		label.pixel_size = 0.005
 		label.outline_size = 12
 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
-		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
+		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 		world.add_child(label)
+	for cell in apron_cells():
+		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 	for w in WALLS:
 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 	for p in POSTS:
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 9cb61cf..70f91c5 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -64,6 +64,15 @@ def prism(bm, profile_xz, y0, y1):
         f.smooth = abs(f.normal.y) < 0.5
 
 
+def prism_x(bm, profile_yz, x0, x1):
+    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
+    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
+
+
 def air_mover(bm):
     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
     cx, cz = -0.023, 0.235  # scroll centre
@@ -118,6 +127,23 @@ def moisture_meter(bm):
         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 
 
+def van(bm):
+    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
+    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
+    front, rear, half = -2.9575, 2.9575, 0.965
+    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
+    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
+    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
+    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
+    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
+    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
+    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
+        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
+            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
+    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
+    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
+
+
 def metre_uvs(bm):
     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
     uv = bm.loops.layers.uv.verify()
@@ -131,7 +157,7 @@ def metre_uvs(bm):
             l[uv].uv = (d.dot(u), d.dot(w))
 
 
-PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
+PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 
 
 def main():
5:RUN STEP f=0 film window moved off-screen to x=5320
6:RUN STEP f=0 test service check start
7:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
9:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
11:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
13:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
15:RUN STEP f=7 test service check done
16:RUN STEP f=7 setup start
17:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
19:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
21:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
23:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
25:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
27:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
29:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
31:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
33:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
35:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
37:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
39:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
41:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
43:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
45:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
47:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
49:RUN STEP f=23 setup done
50:RUN STEP f=23 first refresh start
51:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
53:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
55:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
57:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
59:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
61:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
63:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
65:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
67:RUN STEP f=31 first refresh done
68:RUN STEP f=31 camera_ready start
69:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
71:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
73:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
75:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
77:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
79:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
81:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
83:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
85:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
87:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
89:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
91:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
93:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
95:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
97:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
99:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
101:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
103:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
105:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
107:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
109:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
111:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
113:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
115:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
117:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
119:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
121:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
123:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
125:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
127:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
129:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
131:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
133:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
135:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
137:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
139:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
141:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
145:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
147:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
149:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
151:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
153:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
155:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
157:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
159:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
161:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
163:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
165:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
167:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
169:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
171:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
173:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
175:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
177:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
179:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
181:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
183:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
185:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
187:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
189:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
191:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
193:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
195:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
197:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
199:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
201:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
203:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
205:RUN STEP f=98 camera_ready done
206:RUN STEP f=98 action 1: send start
207:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
209:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
211:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
213:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
215:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
217:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
219:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
221:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
223:RUN STEP f=106 action 1: send done
224:RUN STEP f=106 action 1: refresh start
225:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
227:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
229:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
231:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
233:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
235:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
237:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
239:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
241:RUN STEP f=114 action 1: refresh done
242:RUN STEP f=114 capture wide: camera to wide
243:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
245:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
247:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
249:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
251:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
253:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
255:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
257:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
259:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
261:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
263:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
265:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
267:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
269:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
271:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
273:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
275:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
277:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
279:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
281:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
283:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
285:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
287:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
289:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
291:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
293:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
295:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
297:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
299:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
301:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
303:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
305:RUN STEP f=145 capture wide: refresh
306:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
308:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
310:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
312:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
316:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
318:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
320:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
322:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
324:RUN STEP f=153 capture wide: waiting for the frame to draw
325:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
327:RUN STEP f=153 capture wide: frame drawn
328:RUN STEP f=153 capture office: camera to office
329:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
331:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
333:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
335:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
337:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
339:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
341:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
343:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
345:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
347:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
349:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
351:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
353:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
355:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
357:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
359:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
361:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
363:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
365:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
367:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
369:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
371:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
373:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
375:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
377:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
379:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
381:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
383:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
385:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
387:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
389:RUN STEP f=184 capture office: refresh
390:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
392:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
394:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
396:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
398:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
400:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
402:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
404:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
406:RUN STEP f=192 capture office: waiting for the frame to draw
407:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
409:RUN STEP f=192 capture office: frame drawn
410:RUN STEP f=192 capture dispatch: camera to dispatch
411:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
413:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
415:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
417:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
419:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
421:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
423:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
425:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
427:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
429:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
431:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
433:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
435:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
437:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
439:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
441:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
443:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
447:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
449:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
451:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
453:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
455:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
457:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
459:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
461:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
463:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
465:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
467:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
469:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
471:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
473:RUN STEP f=223 capture dispatch: refresh
474:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
476:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
478:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
480:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
482:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
484:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
486:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
488:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
490:RUN STEP f=231 capture dispatch: waiting for the frame to draw
491:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
493:RUN STEP f=231 capture dispatch: frame drawn
494:RUN STEP f=231 capture equipment-bay: camera to equipment-bay
495:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
497:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
499:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
501:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
503:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
505:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
507:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
509:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
511:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
513:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
515:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
517:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
519:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
521:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
523:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
525:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
527:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
529:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
531:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
533:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
535:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
537:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
539:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
541:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
543:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
545:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
547:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
549:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
551:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
553:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
555:RUN STEP f=262 capture equipment-bay: refresh
556:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
558:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
560:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
562:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
564:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
566:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
568:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
570:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
572:RUN STEP f=270 capture equipment-bay: waiting for the frame to draw
573:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
575:RUN STEP f=270 capture equipment-bay: frame drawn
577:RUN STEP f=270 capture drying-storage: camera to drying-storage
579:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
581:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
583:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
585:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
587:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
589:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
591:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
593:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
595:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
597:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
599:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
601:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
603:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
605:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
607:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
609:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
611:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
613:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
615:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
617:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
619:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
621:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
623:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
625:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
627:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
629:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
631:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
633:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
635:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
637:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
639:RUN STEP f=301 capture drying-storage: refresh
640:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
642:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
644:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
646:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
648:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
650:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
652:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
654:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
656:RUN STEP f=309 capture drying-storage: waiting for the frame to draw
657:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
659:RUN STEP f=309 capture drying-storage: frame drawn
660:RUN STEP f=309 capture vehicle-area: camera to vehicle-area
661:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
663:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
665:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
667:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
669:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
671:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
673:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
675:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
677:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
679:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
681:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
685:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
687:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
689:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
691:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
693:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
695:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
697:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
699:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
701:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
703:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
705:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
707:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
709:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
711:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
713:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
715:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
717:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
719:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
721:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
723:RUN STEP f=340 capture vehicle-area: refresh
724:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
726:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
728:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
730:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
732:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
734:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
736:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
738:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
740:RUN STEP f=348 capture vehicle-area: waiting for the frame to draw
741:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
743:RUN STEP f=348 capture vehicle-area: frame drawn
744:RUN STEP f=348 capture equipment-close: camera to equipment-close
745:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
747:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
749:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
751:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
753:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
755:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
757:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
759:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
761:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
763:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
765:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
767:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
769:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
771:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
773:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
775:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
777:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
779:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
781:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
783:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
785:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
787:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
789:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
791:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
795:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
797:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
799:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
801:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
803:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
805:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
807:RUN STEP f=379 capture equipment-close: refresh
808:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
810:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
812:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
814:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
816:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
818:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
820:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
822:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
824:RUN STEP f=387 capture equipment-close: waiting for the frame to draw
825:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
827:RUN STEP f=387 capture equipment-close: frame drawn
828:RUN STEP f=387 capture storage-close: camera to storage-close
829:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
831:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
833:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
835:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
837:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
839:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
841:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
843:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
845:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
847:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
849:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
851:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
853:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
855:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
857:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
859:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
861:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
863:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
865:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
867:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
869:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
871:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
873:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
875:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
877:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
879:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
881:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
883:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
885:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
887:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
889:RUN STEP f=418 capture storage-close: refresh
890:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
892:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
894:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
896:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
898:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
900:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
902:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
904:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
906:RUN STEP f=426 capture storage-close: waiting for the frame to draw
907:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).
909:RUN STEP f=426 capture storage-close: frame drawn
912:ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff b39f5ff -- client/levels/l1_home_base/home_base.gd tools/build_equipment.py
Get-Content 'client/assets/ASSET_LOG.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import json, subprocess
from pathlib import Path
r=json.loads(Path('receipts/R5/l1-photo.record.json').read_text());s=json.loads(Path('receipts/R5/l1-photo.service-evidence.json').read_text())
print('Full recorded state equals service state:',r['final_state']==s['state'])
labels={a['id']:a['label'] for a in s['state']['homeBase']['areas']}
print('Every checkpoint labels equal service labels:',all(v['area_labels']==labels for v in r['display'].values()))
print('Service attempt entries:',s['attempts'])
p=Path('receipts/R5/client-output.txt');lines=p.read_text(errors='replace').splitlines();errs=[(i+1,t) for i,t in enumerate(lines) if 'ERROR:' in t]
print('Client error count',len(errs));print('Distinct errors',sorted(set(t for _,t in errs)));print('First error',errs[:1]);print('Client tail',lines[-10:])
active=json.loads(subprocess.check_output(['git','show','b39f5ff:.claude/done/ACTIVE.json']))
old_id=next(iter(active['by_identity'].values()));old=json.loads(subprocess.check_output(['git','show','b39f5ff:.claude/done/work/'+old_id+'/contract.json']))
now=json.loads(Path('.claude/done/work/w_4989e0e3de9c/contract.json').read_text())
print('C1-C8 exact preserved:',old['criteria']==now['criteria'][:8])
print('Diff receipt head to reviewed head:')
print(subprocess.check_output(['git','diff','--stat','faab02c','HEAD','--','client','tools']).decode())
'@ | & 'C:/Program Files/Python311/python.exe' -B -
git -C 'D:/ug-wt-rw-service' rev-parse HEAD
git -C 'D:/ug-wt-rw-service' status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 429ms:
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 9ca9268..1e52d8b 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -14,7 +14,7 @@ const MATERIALS := {
 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 const KIND := {
 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
-	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
+	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
 }
 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
@@ -36,11 +36,26 @@ const WALLS := [
 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
 ]
 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
-## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
+## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
+## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["van.glb", 11.4, 1.6, 90],
 ]
+## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
+## Cells x -1..17, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
+static func apron_cells() -> Array:
+	var taken := {}
+	for id in AREAS:
+		for cell in AREAS[id]["floors"]:
+			taken[Vector2i(cell[0], cell[1])] = true
+	var out: Array = []
+	for x in range(-1, 18, 2):
+		for z in range(-1, 10, 2):
+			if not taken.has(Vector2i(x, z)):
+				out.append([x, z])
+	return out
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
@@ -136,8 +151,10 @@ func build_world() -> Node3D:
 		label.pixel_size = 0.005
 		label.outline_size = 12
 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
-		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
+		label.position = Vector3(anchor[0], 2.9 if id == "vehicle-area" else 3.4, anchor[1])  # above the van roof (2.28 m)
 		world.add_child(label)
+	for cell in apron_cells():
+		world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
 	for w in WALLS:
 		world.add_child(_place(w[0], w[1], w[2], w[3]))
 	for p in POSTS:
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 9cb61cf..70f91c5 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -64,6 +64,15 @@ def prism(bm, profile_xz, y0, y1):
         f.smooth = abs(f.normal.y) < 0.5
 
 
+def prism_x(bm, profile_yz, x0, x1):
+    """Closed prism: a polygon in the y-z plane extruded along x from x0 to x1 (the side view of a vehicle)."""
+    verts = [bm.verts.new((x0, y, z)) for y, z in profile_yz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(x1 - x0, 0, 0))
+
+
 def air_mover(bm):
     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
     cx, cz = -0.023, 0.235  # scroll centre
@@ -118,6 +127,23 @@ def moisture_meter(bm):
         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
 
 
+def van(bm):
+    """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
+    track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
+    front, rear, half = -2.9575, 2.9575, 0.965
+    box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06)  # load box with the high roof
+    # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
+    prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02)
+    box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02)  # front bumper
+    box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02)  # rear bumper
+    box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01)  # grille
+    for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
+        for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
+            cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24)
+    box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75))  # window band, left side
+    box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75))  # window band, right side (outer face at the 1.95 m class width)
+
+
 def metre_uvs(bm):
     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
     uv = bm.loops.layers.uv.verify()
@@ -131,7 +157,7 @@ def metre_uvs(bm):
             l[uv].uv = (d.dot(u), d.dot(w))
 
 
-PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
+PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 
 
 def main():
# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/van.glb (R5, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: high-roof load box, cab with bonnet and sloped windscreen, bumpers, grille, four wheels on the real wheelbase and track, side window bands; real size of the class of the Toyota HiAce SLWB van, 1.950 x 2.280 x 5.915 m (Toyota Australia spec table, Aug 2025; source in real-dimensions.json). One flat paint like the other props, so no glass or lights yet | project-owned, no third-party content; no downloaded model; no make, badge or brand shown | as above: 588 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 9 meshes, 1,944 triangles derived from the GLB files by tools/check_kit.py since R5 (1,356 at R2 ; 212 before R2; inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; since R2 they carry metre UVs and no textures.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles. R5 (12 Oct 2026) added the van in the vehicle area and a concrete apron of 42 more floor slabs around the building (apron_cells() in home_base.gd): 98 instances, 5,356 triangles on screen, measured by the scene audit.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

 succeeded in 779ms:
Full recorded state equals service state: True
Every checkpoint labels equal service labels: True
Service attempt entries: [{'seq': 1, 'kind': 'control', 'actor': None, 'input': 'briefing', 'control': 'goto', 'outcome': 'accepted', 'code': None, 'reason': None, 'status': 200, 'state': {'schemaVersion': 1, 'scenarioVersion': 'capacity-pressure-v1', 'source': 'simulation', 'role': 'technician', 'stage': 'briefing', 'revision': 0, 'warehouse': {'name': 'Fictional training warehouse', 'availableCapacity': 100}, 'consequence': None, 'progression': {'reflections': 0, 'completedScenarios': 0}, 'professionalEvidence': 'not-assessed', 'business': None, 'homeBase': None, 'history': []}}, {'seq': 2, 'kind': 'command', 'actor': 'local-test-identity', 'input': {'address': {'country': 'AU', 'line1': '12 Fictional Road', 'postcode': '4006', 'region': 'QLD', 'suburb': 'Fortitude Valley'}, 'expectedRevision': 0, 'id': 'photo-create', 'name': 'Fictional Restorers Pty Ltd', 'type': 'create-business'}, 'control': None, 'outcome': 'accepted', 'code': None, 'reason': None, 'status': 200, 'state': {'schemaVersion': 1, 'scenarioVersion': 'capacity-pressure-v1', 'source': 'simulation', 'role': 'technician', 'stage': 'briefing', 'revision': 1, 'warehouse': {'name': 'Fictional training warehouse', 'availableCapacity': 100}, 'consequence': None, 'progression': {'reflections': 0, 'completedScenarios': 0}, 'professionalEvidence': 'not-assessed', 'business': {'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}, 'currency': 'AUD', 'timeZone': 'Australia/Brisbane', 'stats': {'reputation': 0, 'businessCredits': 0, 'capability': 0, 'industryContribution': 0}}, 'homeBase': {'areas': [{'id': 'office', 'label': 'Office'}, {'id': 'dispatch', 'label': 'Dispatch'}, {'id': 'equipment-bay', 'label': 'Equipment bay'}, {'id': 'vehicle-area', 'label': 'Vehicle area'}, {'id': 'drying-storage', 'label': 'Drying storage'}]}, 'history': [{'id': 'photo-create', 'expectedRevision': 0, 'type': 'create-business', 'name': 'Fictional Restorers Pty Ltd', 'address': {'line1': '12 Fictional Road', 'suburb': 'Fortitude Valley', 'region': 'QLD', 'postcode': '4006', 'country': 'AU'}}]}}]
Client error count 425
Distinct errors ["ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."]
First error [(7, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).")]
Client tail ['RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true', "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).", '   at: command_queue_execute_and_present (drivers/vulkan/rendering_device_driver_vulkan.cpp:3356)', '--------------------------------------------------------------------------------', 'Done recording movie at path: C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\receipts\\R5\\run.avi', '428 frames at 30 FPS (movie length: 00:00:14:08), recorded in 00:00:37 (37% of real-time speed).', 'CPU render time: 0.22 seconds (average: 0.51 ms/frame)', 'GPU render time: 13.39 seconds (average: 31.29 ms/frame)', 'Encoding time: 10.80 seconds (average: 25.24 ms/frame)', '--------------------------------------------------------------------------------']
C1-C8 exact preserved: True
Diff receipt head to reviewed head:

b21b932255ce41049cf503cf0b06f58804323dae

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content 'receipts/R5/round1-codex.md'
rg --files client/assets/equipment -g '*.json'
git rev-parse HEAD
git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
client/assets/equipment\real-dimensions.json
client/assets/equipment\equipment-manifest.json
005340f959941e722d49bcb2523edd37c22c4415
?? receipts/R5/round1-codex.md

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import json,math,sys
from pathlib import Path
sys.path.insert(0,'tools');import check_kit as k
raw=Path('client/assets/equipment/van.glb').read_bytes();d,_=k.glb_json(raw);b=k.glb_bin(raw)
real=json.loads(Path('client/assets/equipment/real-dimensions.json').read_text())
print('Van geometry findings',k.equipment_geometry('van.glb',d,b,real))
print('Nominal 215/70 R16 diameter:',16*0.0254+2*0.215*0.70,'modelled:',0.708)
for f,patterns in {
'client/assets/equipment/real-dimensions.json':['\"van.glb\"','\"published\"','\"source\"'],
'.claude/done/work/w_4989e0e3de9c/contract.json':['\"id\": \"C9\"','The van and the apron'],
'receipts/R5/level-run.json':['client_commit','\"verdict\"'],
'docs/HANDOFF.md':['R5 yard and van'],
'receipts/R5/client-output.txt':['ERROR:']}.items():
 lines=Path(f).read_text(errors='replace').splitlines()
 print(f,[(i+1,l[:150]) for i,l in enumerate(lines) if any(p in l for p in patterns)][:10])
'@ | & 'C:/Program Files/Python311/python.exe' -B -
git diff --name-only b39f5ff -- client tools docs .claude/done
git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 453ms:
Van geometry findings []
Nominal 215/70 R16 diameter: 0.7074 modelled: 0.708
client/assets/equipment/real-dimensions.json [(10, '      "published": "16 in x 16 in x 19.5 in (L x W x H)",'), (11, '      "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",'), (17, '      "published": "24 in W x 40.5 in H x 23 in D",'), (18, '      "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",'), (24, '      "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",'), (25, '      "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",'), (28, '    "van.glb": {'), (31, '      "published": "1950 mm wide x 2280 mm high x 5915 mm long; wheelbase 3860 mm; track 1670 mm; front overhang 950 mm, rear overhang 1105 mm",'), (32, '      "source": "https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf (Toyota Australia spec tabl')]
.claude/done/work/w_4989e0e3de9c/contract.json [(64, '      "id": "C9",'), (65, '      "text": "The van and the apron are really in the scene: equipment-manifest.json lists van.glb; real-dimensions.json records its class size [1.95')]
receipts/R5/level-run.json [(2, '  "client_commit": "faab02c980249cc967f4120c19f18ff928989356",'), (48, '  "verdict": "PASS"')]
docs/HANDOFF.md [(17, '- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m')]
receipts/R5/client-output.txt [(7, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (9, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (11, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (13, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (17, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (19, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (21, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (23, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (25, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY)."), (27, "ERROR: Couldn't present to Vulkan queue (VkResult error VK_ERROR_OUT_OF_HOST_MEMORY).")]
.claude/done/ACTIVE.json
.claude/done/work/w_4989e0e3de9c/contract.json
.claude/done/work/w_4989e0e3de9c/lock.json
client/assets/ASSET_LOG.md
client/assets/equipment/equipment-manifest.json
client/assets/equipment/real-dimensions.json
client/assets/equipment/van.glb
client/assets/equipment/van.glb.import
client/levels/l1_home_base/home_base.gd
docs/HANDOFF.md
docs/REALISM-GROWTH-PLAN.md
docs/checks/R5-REVIEW-PROMPT.md
tools/build_equipment.py
tools/check_r5.py
?? receipts/R5/round1-codex.md

codex
1. **BLOCKING — C9 can pass with no van or apron rendered.**  
   **Input:** In-memory copies of `home_base.gd` with either the equipment loop changed to `for e in []:` (line 162), the apron’s `out.append([x, z])` replaced with `pass` (line 57), or apron instantiation replaced with `pass` (line 157).  
   **Expected:** Each case fails the presence check.  
   **Actual:** Each returns zero problems from [check_r5.py:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_r5.py:28>). It checks declarations and source substrings rather than the built scene. The scene audit checks existing meshes but requires no van or apron instances (`scene_audit.gd:71–124`). C9’s rendered-presence claim is unsupported. Inspect actual instances and add controls for these three omissions.

2. **BLOCKING — The van extends outside the vehicle area.**  
   **Input:** The committed GLB placed at `(11.4, 0, 1.6)`, rotated 90°, in [home_base.gd:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:44>).  
   **Expected:** Its footprint lies inside the vehicle area, `x=8..14`, `z=0..4`.  
   **Actual:** Bounds calculated from vertex positions after rotation are `x=8.4425..14.3575`, `z=0.625..2.575`. The front extends **0.3575 m** beyond the eastern boundary. `check_r5.py:30` accepts it because it checks only the origin.

3. **NOTE — Van dimensions, parts and source are supported.**  
   **Input:** Committed `van.glb`, [build_equipment.py:130](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/build_equipment.py:130>) and `real-dimensions.json:28`.  
   **Expected:** Class dimensions within 10% on every axis; correct wheelbase, track, overhangs and tyre size; closed outward-wound parts with metre UVs; no displayed brand.  
   **Actual:** Vertex bounds measure **1.950 × 2.280 × 5.915 m**. Wheelbase is 3.860 m, track 1.670 m, and overhangs 0.950/1.105 m, matching [Toyota’s August 2025 specification](https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf). Tyres measure 0.215 m wide and 0.708 m across, consistent with the nominal 0.7074 m diameter of the [listed 215/70 R16 tyres](https://origin.carexpert.com.au/toyota/hiace/2025-2-8l-panel-van-rwd-diesel-automatic-jo8gwkga20250828). All 11 parts pass closure, winding and normal checks; maximum UV-edge error is approximately **0.000000715 m**. No make, badge or brand appears.

4. **NOTE — Ground contact, facing and service label are supported.**  
   **Input:** Current placement and label code (`home_base.gd:40–44,154,193–205`).  
   **Expected:** Ground contact, no building intersection, rear facing the bay door, readable service label.  
   **Actual:** Tyre bottoms and slab tops both lie at `y=0`. The van clears the building; its front faces `+x`, with its rear toward the bay. The label sits at 2.9 m above the 2.28 m roof and reads “Vehicle area” in the wide and vehicle-area frames. All eight recorded label snapshots equal the service’s labels. Finding 2 remains the placement exception.

5. **NOTE — The current apron satisfies geometry and budget requirements.**  
   **Input:** `apron_cells()` and floor placement (`home_base.gd:48–58,145–157`).  
   **Expected:** 42 distinct audited slabs on the 2 m grid, without overlapping existing floors or exceeding budget.  
   **Actual:** There are 18 unique area cells and 42 unique apron cells, with zero intersection. Floor bounds are `x/z=-1..1`, `y=-0.15..0`; adjacent slabs share edges without overlapping interiors. The scene audit reports **98 meshes / 5,356 triangles**, below 150,000. No reviewed floor-count or mesh-count constraint is broken.

6. **NOTE — Existing asset checks cover the present van; supplied controls pass.**  
   **Input:** Current assets and scene, running all three authorized checkers with controls.  
   **Expected:** Validate hashes, real size, UVs, materials and budget; reject every supplied defect.  
   **Actual:** All three pass. `check_kit` reports **9 files / 1,944 triangles**, and all six R5 controls are caught. Coverage includes file hashes (`check_kit.py:255–276`), equipment classification (`home_base.gd:17`), loaded size, material, surface geometry hashes and metre UVs (`scene_audit.gd:93–116,128–164`). These checks validate present geometry; they do not resolve finding 1.

7. **NOTE — Change scope and preservation are supported.**  
   **Input:** Diff against `b39f5ff`, asset bytes and manifest entries, contract and service metadata.  
   **Expected:** Only the stated R5 changes; older props and service unchanged.  
   **Actual:** Changes match the brief, including done-gate activation/lock metadata. No rule, HUD, material or lighting change appears. All three older GLBs and their manifest entries are identical to baseline. C1–C8 are unchanged. The service remains clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Photo receipts reference `faab02c`, whose client/tools content matches the reviewed head. No tracked files were modified during this review.

8. **NOTE — Realism gaps remain visible.**  
   **Input:** All eight R5 PNGs, compared with all eight R4 PNGs; camera views at `home_base.gd:60–70`, van construction at `build_equipment.py:130–144`.  
   **Expected:** Identify remaining visual limitations for subsequent work.  
   **Actual:** The wide and vehicle-area views show a solid yellow van with painted-over windows and wheels, no visible glass or lamps, and no wheel arches. Repeated floor rings dominate the yard and equipment close-up. Office and dispatch remain empty, while roofless walls and floating labels preserve a diagram-like appearance. Grey surroundings remain beyond the apron, particularly in wide, office and vehicle-area views. Storage-close equipment remains very dark.

9. **NOTE — The recorded photo run still contains presentation errors.**  
   **Input:** `receipts/R5/client-output.txt:7` onward and `level-run.json:48`.  
   **Expected:** Assess whether the receipt represents an error-free run.  
   **Actual:** It contains **425 `VK_ERROR_OUT_OF_HOST_MEMORY` presentation errors**, while reporting exit 0, 428 recorded frames and PASS. The checkpoint images visibly contain the expected scene. This is the previously documented R4 limitation, not evidence of a new R5 regression.

VERDICT: BLOCKED
REVIEWED-HEAD: 005340f959941e722d49bcb2523edd37c22c4415
tokens used
211,639
1. **BLOCKING — C9 can pass with no van or apron rendered.**  
   **Input:** In-memory copies of `home_base.gd` with either the equipment loop changed to `for e in []:` (line 162), the apron’s `out.append([x, z])` replaced with `pass` (line 57), or apron instantiation replaced with `pass` (line 157).  
   **Expected:** Each case fails the presence check.  
   **Actual:** Each returns zero problems from [check_r5.py:28](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_r5.py:28>). It checks declarations and source substrings rather than the built scene. The scene audit checks existing meshes but requires no van or apron instances (`scene_audit.gd:71–124`). C9’s rendered-presence claim is unsupported. Inspect actual instances and add controls for these three omissions.

2. **BLOCKING — The van extends outside the vehicle area.**  
   **Input:** The committed GLB placed at `(11.4, 0, 1.6)`, rotated 90°, in [home_base.gd:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:44>).  
   **Expected:** Its footprint lies inside the vehicle area, `x=8..14`, `z=0..4`.  
   **Actual:** Bounds calculated from vertex positions after rotation are `x=8.4425..14.3575`, `z=0.625..2.575`. The front extends **0.3575 m** beyond the eastern boundary. `check_r5.py:30` accepts it because it checks only the origin.

3. **NOTE — Van dimensions, parts and source are supported.**  
   **Input:** Committed `van.glb`, [build_equipment.py:130](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/build_equipment.py:130>) and `real-dimensions.json:28`.  
   **Expected:** Class dimensions within 10% on every axis; correct wheelbase, track, overhangs and tyre size; closed outward-wound parts with metre UVs; no displayed brand.  
   **Actual:** Vertex bounds measure **1.950 × 2.280 × 5.915 m**. Wheelbase is 3.860 m, track 1.670 m, and overhangs 0.950/1.105 m, matching [Toyota’s August 2025 specification](https://www.toyota.com.au/-/media/toyota/main-site/vehicle-hubs/hiace/files/20250828_hiace_spec-sheet.pdf). Tyres measure 0.215 m wide and 0.708 m across, consistent with the nominal 0.7074 m diameter of the [listed 215/70 R16 tyres](https://origin.carexpert.com.au/toyota/hiace/2025-2-8l-panel-van-rwd-diesel-automatic-jo8gwkga20250828). All 11 parts pass closure, winding and normal checks; maximum UV-edge error is approximately **0.000000715 m**. No make, badge or brand appears.

4. **NOTE — Ground contact, facing and service label are supported.**  
   **Input:** Current placement and label code (`home_base.gd:40–44,154,193–205`).  
   **Expected:** Ground contact, no building intersection, rear facing the bay door, readable service label.  
   **Actual:** Tyre bottoms and slab tops both lie at `y=0`. The van clears the building; its front faces `+x`, with its rear toward the bay. The label sits at 2.9 m above the 2.28 m roof and reads “Vehicle area” in the wide and vehicle-area frames. All eight recorded label snapshots equal the service’s labels. Finding 2 remains the placement exception.

5. **NOTE — The current apron satisfies geometry and budget requirements.**  
   **Input:** `apron_cells()` and floor placement (`home_base.gd:48–58,145–157`).  
   **Expected:** 42 distinct audited slabs on the 2 m grid, without overlapping existing floors or exceeding budget.  
   **Actual:** There are 18 unique area cells and 42 unique apron cells, with zero intersection. Floor bounds are `x/z=-1..1`, `y=-0.15..0`; adjacent slabs share edges without overlapping interiors. The scene audit reports **98 meshes / 5,356 triangles**, below 150,000. No reviewed floor-count or mesh-count constraint is broken.

6. **NOTE — Existing asset checks cover the present van; supplied controls pass.**  
   **Input:** Current assets and scene, running all three authorized checkers with controls.  
   **Expected:** Validate hashes, real size, UVs, materials and budget; reject every supplied defect.  
   **Actual:** All three pass. `check_kit` reports **9 files / 1,944 triangles**, and all six R5 controls are caught. Coverage includes file hashes (`check_kit.py:255–276`), equipment classification (`home_base.gd:17`), loaded size, material, surface geometry hashes and metre UVs (`scene_audit.gd:93–116,128–164`). These checks validate present geometry; they do not resolve finding 1.

7. **NOTE — Change scope and preservation are supported.**  
   **Input:** Diff against `b39f5ff`, asset bytes and manifest entries, contract and service metadata.  
   **Expected:** Only the stated R5 changes; older props and service unchanged.  
   **Actual:** Changes match the brief, including done-gate activation/lock metadata. No rule, HUD, material or lighting change appears. All three older GLBs and their manifest entries are identical to baseline. C1–C8 are unchanged. The service remains clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Photo receipts reference `faab02c`, whose client/tools content matches the reviewed head. No tracked files were modified during this review.

8. **NOTE — Realism gaps remain visible.**  
   **Input:** All eight R5 PNGs, compared with all eight R4 PNGs; camera views at `home_base.gd:60–70`, van construction at `build_equipment.py:130–144`.  
   **Expected:** Identify remaining visual limitations for subsequent work.  
   **Actual:** The wide and vehicle-area views show a solid yellow van with painted-over windows and wheels, no visible glass or lamps, and no wheel arches. Repeated floor rings dominate the yard and equipment close-up. Office and dispatch remain empty, while roofless walls and floating labels preserve a diagram-like appearance. Grey surroundings remain beyond the apron, particularly in wide, office and vehicle-area views. Storage-close equipment remains very dark.

9. **NOTE — The recorded photo run still contains presentation errors.**  
   **Input:** `receipts/R5/client-output.txt:7` onward and `level-run.json:48`.  
   **Expected:** Assess whether the receipt represents an error-free run.  
   **Actual:** It contains **425 `VK_ERROR_OUT_OF_HOST_MEMORY` presentation errors**, while reporting exit 0, 428 recorded frames and PASS. The checkpoint images visibly contain the expected scene. This is the previously documented R4 limitation, not evidence of a new R5 regression.

VERDICT: BLOCKED
REVIEWED-HEAD: 005340f959941e722d49bcb2523edd37c22c4415

REVIEWED-HEAD: 005340f959941e722d49bcb2523edd37c22c4415
