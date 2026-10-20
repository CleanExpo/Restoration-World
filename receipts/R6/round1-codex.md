Reading additional input from stdin...
OpenAI Codex v0.160.0
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: read-only
reasoning effort: high
reasoning summaries: none
session id: 01a14e75-b8c3-7460-9f03-6198c3671b4c
--------
user
Read docs/checks/R6-REVIEW-PROMPT.md and follow it exactly.
2026-10-18T10:01:42.131275Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T10:01:42.837160Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
codex
I’ll read the review prompt and follow its instructions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R6-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 373ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R6 review brief (cross-vendor, equipment materials by role)

This is a quality-assurance review of step R6 of docs/REALISM-GROWTH-PLAN.md: each L1 equipment prop gets more than one material (paint, trim, glass), so it stops reading as one flat colour.

You are an independent reviewer. R5 (yard and van) was cleared by review round 4 (receipts/R5/round4-codex.md, reviewed head 9b2265c). Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R6). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with 395c73b, the R5 handoff commit: `git diff 395c73b -- client tools .claude/done`):
- tools/build_equipment.py: every part has a role (ROLES = paint, white_paint, trim, glass), exported as its Blender material, so each .glb has one primitive per role used. Untagged parts are paint. The van load box and cab are white_paint; bumpers, grille and wheels are trim; side windows and a new 10 mm windscreen panel on the sloped cab face are glass. Air mover and dehumidifier: paint and trim. Moisture meter: paint, trim and glass (display window).
- client/assets/equipment/*.glb rebuilt; equipment-manifest.json hashes updated; van triangles 588 -> 600 (the windscreen).
- client/assets/materials/van_paint.tres, trim.tres, glass.tres (new, untextured ORMMaterial3D).
- client/levels/l1_home_base/home_base.gd: ROLE_MATERIALS maps a role to its material; _place() paints each equipment surface by its surface name (the glTF material name). An unknown role is reported with push_error and that surface is skipped (it keeps the file's own material). Kit pieces are unchanged.
- client/harness/material_audit.gd: UNTEXTURED lists the four role materials, so each is audited as an untextured ORMMaterial3D.
- client/harness/scene_audit.gd: the reference now maps each surface's geometry hash to its role, read from the .glb on disk; an equipment surface must carry ROLE_MATERIALS[role] and equal that material parsed from disk; kit surfaces still take MATERIALS[KIND]. Two new controls: dehumidifier trim painted with body paint, van glass painted as trim (both must report "has the wrong material").
- tools/check_kit.py: equipment_roles(): every equipment primitive names a role in ROLES, no role is on two primitives, and a piece has at least two roles. Two new controls: a material named chrome ("unknown role"), every primitive on one role ("only one role").
- Done-gate contract w_798795f7f981 (.claude/done/work/w_798795f7f981/contract.json): the nine criteria of v14 (w_8abf17893a64) copied verbatim, re-made for branch rw/r6-wip because a contract binds to one branch. Before the edits (d1f1707) C3 and C4 exited 1 and the other seven exited 0.
- tools/run_harness.py: NODE_DIR is the Node installer folder or, when that folder has no node.exe, the nvm-windows link C:/nvm/nodejs (the installer folder is gone on this machine, so the done gate's bare PATH could not find node and C1, C2, C5 and C8 failed on 11b4d9f).
- Evidence: receipts/R6/ (photo run, level-run.json, record, service evidence, checkpoints/*.png); receipts/phase4/; done-gate verify PASS on 3a5a183 (C1 to C9, all exit 0).

Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), tools/build_equipment.py, tools/check_kit.py, tools/run_harness.py, client/levels/l1_home_base/home_base.gd, client/harness/scene_audit.gd, client/harness/material_audit.gd, client/assets/materials/*.tres, client/assets/equipment/*.json, .claude/done/work/w_798795f7f981/contract.json, receipts/R6/* (open every PNG), receipts/R5/checkpoints/*.png (before). You may run the checkers read-only, writing only into a temporary directory: `python tools/check_kit.py --control`, and the Godot audits `--headless --path client --script res://harness/scene_audit.gd -- --control` and `res://harness/material_audit.gd -- --control`. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Roles in the files: does each .glb have one primitive per role, named through its glTF material, with the roles the builder assigns? Did the rebuild change any geometry other than the roles and the van windscreen (sizes, closed solids, outward winding, metre UVs, triangle counts)?
2. Painting: does every drawn equipment surface carry the material for its role, and every kit surface its kind's material? What happens to a surface with an unknown role, and is that safe?
3. Checks: can the scene audit, the material audit or check_kit pass while a surface carries the wrong role's material, a material outside the audited set, or a material that only took over an audited path? Can check_kit pass with a role name that home_base.gd does not map? Each new control must fail when its check is removed.
4. Materials: are the four role materials untextured ORMMaterial3D within the material audit's rules, and is anything about them unaudited that matters?
5. Scope: did anything change other than the roles, the windscreen, the three new materials, the painting, the three checkers, the run_harness.py node lookup, the contract and docs (no rule, service, HUD, lighting or camera change)?
6. Look: name what still makes the frames read as unreal, with the view where it shows (for the founder's next steps).

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git status --short; git diff --stat 395c73b -- client tools .claude/done; Get-ChildItem -LiteralPath 'receipts/R6' -Recurse -File | Select-Object FullName,Length; Get-ChildItem -LiteralPath 'receipts/R5/checkpoints' -Filter '*.png' | Select-Object FullName,Length" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 232ms:
17ef69d48b0baf80680a5b675dcc175a16fedcf2

 succeeded in 290ms:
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

 succeeded in 551ms:
?? receipts/R6/round1-codex.md
 .claude/done/ACTIVE.json                        |   3 +-
 .claude/done/work/w_7711e1b7e40f/contract.json  |  70 +++++++++++++++++++++
 .claude/done/work/w_7711e1b7e40f/lock.json      |   9 +++
 .claude/done/work/w_798795f7f981/contract.json  |  70 +++++++++++++++++++++
 .claude/done/work/w_798795f7f981/lock.json      |   9 +++
 .claude/done/work/w_8abf17893a64/contract.json  |  70 +++++++++++++++++++++
 .claude/done/work/w_8abf17893a64/lock.json      |   9 +++
 client/assets/equipment/air_mover.glb           | Bin 48368 -> 49512 bytes
 client/assets/equipment/dehumidifier.glb        | Bin 52824 -> 53936 bytes
 client/assets/equipment/equipment-manifest.json |  10 +--
 client/assets/equipment/moisture_meter.glb      | Bin 12964 -> 15020 bytes
 client/assets/equipment/van.glb                 | Bin 52364 -> 55428 bytes
 client/assets/materials/glass.tres              |   7 +++
 client/assets/materials/trim.tres               |   6 ++
 client/assets/materials/van_paint.tres          |   7 +++
 client/harness/material_audit.gd                |   7 ++-
 client/harness/scene_audit.gd                   |  56 +++++++++++++----
 client/levels/l1_home_base/home_base.gd         |  21 ++++++-
 tools/build_equipment.py                        |  78 ++++++++++++++++--------
 tools/check_kit.py                              |  35 ++++++++++-
 tools/run_harness.py                            |   4 +-
 21 files changed, 421 insertions(+), 50 deletions(-)

FullName                                                                                        Length
--------                                                                                        ------
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\client-output.txt                   3527
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\l1-photo.record.json               13398
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\l1-photo.service-evidence.json      3336
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\level-run.json                      1889
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\round1-codex.md                        0
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\run.avi                         75818966
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\dispatch.png         2051851
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\drying-storage.png   2421828
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\equipment-bay.png    1908342
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\equipment-close.png  2314161
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\office.png           1606424
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\storage-close.png    1928437
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\vehicle-area.png     2085928
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\checkpoints\wide.png             1941883
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\dispatch.png         2052603
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\drying-storage.png   2421010
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\equipment-bay.png    1915856
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\equipment-close.png  2318804
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\office.png           1608431
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\storage-close.png    1936729
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\vehicle-area.png     2080907
C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R5\checkpoints\wide.png             1940020



codex
I’m using the code-review skill for this read-only review. I’ll check geometry, painting and audit coverage, then compare every R6 checkpoint with R5. I found an existing empty `receipts/R6/round1-codex.md`; I’ll leave it unchanged.
2026-10-18T10:01:58.198585Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T10:01:58.542130Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
2026-10-18T10:02:01.651397Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://openai-mcp.higgsfield.ai/.well-known/oauth-protected-resource/mcp\", scope=\"openid email profile\"" })
2026-10-18T10:02:02.082423Z ERROR rmcp::transport::worker: worker quit with fatal: Transport channel closed, when AuthRequired(AuthRequiredError { www_authenticate_header: "Bearer resource_metadata=\"https://mcp.firecrawl.dev/.well-known/oauth-protected-resource/v2/mcp-oauth\", error=\"invalid_token\", error_description=\"Firecrawl credentials required: OAuth access token (Authorization: Bearer fco_...) or API key (x-firecrawl-api-key)\"" })
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/run_harness.py'; Get-Content -LiteralPath 'receipts/R6/level-run.json'; Get-Content -LiteralPath 'receipts/R6/l1-photo.service-evidence.json'; Get-Content -LiteralPath 'receipts/R6/client-output.txt'; Get-Content -LiteralPath 'receipts/R6/l1-photo.record.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'; Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 150; Get-Content -LiteralPath '.claude/done/work/w_798795f7f981/contract.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/harness/material_audit.gd'; Get-Content -LiteralPath 'client/harness/scene_audit.gd'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 312ms:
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
- R5 yard and van (faab02c; contract v11 w_4989e0e3de9c, C1 to C9): a van at the real size of the Toyota HiAce SLWB van class (1.950 x 2.280 x 5.915 m, wheelbase 3.860 m, from the Toyota Australia spec table Aug 2025) built in tools/build_equipment.py (588 triangles) and placed in the vehicle area with its rear to the bay door; 42 apron floor slabs around the building (apron_cells()); vehicle-area label raised to 2.9 m. The three older props were not rebuilt (a fresh Blender export changes their bytes, not their geometry, so the committed files were kept). New tools/check_r5.py (C9, six controls caught). check_kit PASS, scene audit PASS (98 meshes, 5,356 triangles, 17 controls caught). Receipts ebd9273: photo run PASS, Phase 4 PASS; donectl verify PASS. The van uses the one equipment paint, so it is all yellow with no glass or lights; a second material per prop is the next step.
- R5 review round 1 (receipts/R5/round1-codex.md, REVIEWED-HEAD 005340f): VERDICT BLOCKED, two findings: (1) check_r5.py read source text, so a world that never drew the van or the apron passed C9; (2) the van front stood 0.36 m past the vehicle area (x 8..14). Fixes: the scene audit now checks the built scene (_check_yard: a van is drawn with its drawn outline inside the vehicle area floor; at least 40 apron slabs outside the areas), with three controls (van not drawn, apron not drawn, van front past the area) caught, and all three reported missed with the check off (exit 1); check_r5.py keeps only the data checks (4 controls); the vehicle area is now x 8..16 (two more slabs; the 0.15 m wall at x 8 left only 1 cm for a 5.915 m van), the van stands at x 11.6 (drawn x 8.64..14.56), the apron range grew to x -1..19 (46 slabs). Scene: 104 meshes, 5,428 triangles. Contract v12 (C4 covers the yard, C9 is the data check).
- R5 review round 2 (receipts/R5/round2-codex.md, REVIEWED-HEAD 2e6ec1b): VERDICT BLOCKED, one finding: a hidden van or apron mesh still counted as drawn; note 5: the vehicle floor came from declarations and stacked apron slabs counted once each. Fix (scene_audit.gd only): a mesh counts only when it and every parent is visible; the apron counts distinct cells; every vehicle-area floor cell must be drawn. Five new controls caught; with the checks off, four are reported missed (exit 1).
- R5 review round 3 (receipts/R5/round3-codex.md, REVIEWED-HEAD f4f8378): VERDICT BLOCKED, one finding: a mesh with render layers 0 still counted as drawn. Fix (scene_audit.gd only): a mesh counts only when its layers overlap the cameras' cull mask (Godot default 0xFFFFF, checked by a control). Two new controls caught; with the check off, both reported missed (exit 1).
- R5 review round 4 (receipts/R5/round4-codex.md, REVIEWED-HEAD 9b2265c): VERDICT CLEARED FOR USE. R5 is cleared; acceptance and any push are the founder's. Next: R6, a second and third material per prop (paint, trim, glass).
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

Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
- Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
- Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
- Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
- gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
- Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
- Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
- Review A2 (receipts/roundA2-codex.md, REVIEWED-HEAD ddd7823): `VERDICT: CLEARED FOR USE`. All four A1 findings resolved with file and line. The reviewer independently decoded all eight GLBs (212 triangles, hashes match, UVs match the metre projection) and confirmed the ARM/ORM channel order and +Y normals against Godot's documentation. Six NOTES, none blocking: (1) live publisher provenance stays UNPROVEN inside the reviewer's offline sandbox, and `--control` there exits 1 because the publisher-mismatch control needs fetched data (on this PC with network it passes); (2) authors and physical size are checked for presence, not correctness; (3) a UV-scale regression inside a GLB would pass check_kit (only presence of TEXCOORD_0 is checked); (4) a GLB with its BIN chunk removed would pass check_kit; (5) normal_scale 0 would pass the material audit; (6) scene budgets stay deferred to L1. Carry (3), (4), (5) into the L1 checks when a scene first uses the kit.
- Phase 4 gate re-run on client ddd7823 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0).
- Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
- Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).

Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).

Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.

---

## Session 4 update

PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.

Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.

Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.

Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.

Review rounds and what cleared them:
- P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
- P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
- P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
- Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.

State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.

Do not change tracked code without a new gate run and review: a review binds to the exact commit.

Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).

Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.

---

## Session 3 update

STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.

Done this session (all local; nothing pushed, merged or published, nothing paid for):
- Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
- Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
- Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
  1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
  2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
- Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
- This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.

Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.

Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).

{
  "schema": "done/1",
  "work_id": "w_798795f7f981",
  "version": 1,
  "supersedes": null,
  "goal": "R6 on rw/r6-wip. Replaces w_8abf17893a64 (v14), whose lock is bound to main@ and does not authorise rw/r6-wip. Goal and the 9 criteria C1-C9 are copied verbatim from v14. v14 goal: R6 surfaces by role on the L1 equipment (docs/REALISM-GROWTH-PLAN.md, R5 review note 8: the van is all yellow, tyres and windows included): tools/build_equipment.py gives every part a role (paint, white_paint, trim, glass) as its Blender material, so each .glb has one primitive per role; three new untextured audited materials (trim, glass, van paint); home_base.gd paints each surface by its role; the van gets white paint, black tyres and bumpers, and glass side windows and windscreen. Sizes and placements unchanged; triangle counts unchanged except the van's new windscreen panel (12 triangles). No download, no spend.",
  "created_at_utc": "2026-10-18T09:28:49Z",
  "identity_key": "rw/r6-wip@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
  "baseline_observed": {
    "head": "d1f1707be19350a9403a09c1090f4169540060c2",
    "branch": "rw/r6-wip",
    "dirty_count": 1
  },
  "criteria": [
    {
      "id": "C1",
      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
      "timeout": 600
    },
    {
      "id": "C2",
      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
      "timeout": 300
    },
    {
      "id": "C3",
      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding R6: the untextured list holds equipment paint, van paint, trim and glass; each passes the untextured checks.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C4",
      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding R5 (review R5 round 1): on the built scene a van is drawn with its drawn outline inside the vehicle area floor, and at least 40 apron floor slabs are drawn outside the five areas; controls (van not drawn, apron not drawn, van front past the vehicle area) are each caught. R6: an equipment surface's material comes from its role, read from the audited file's surface of the same geometry hash (not from the instance), so a trim surface painted with body paint, or glass painted as trim, fails; controls for both are caught.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C5",
      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
      "timeout": 900
    },
    {
      "id": "C6",
      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C7",
      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught R6: every equipment primitive's material is one of paint, white_paint, trim, glass, and each piece has at least two roles; controls (an unknown role, a piece with one role) each fail.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
      "timeout": 300
    },
    {
      "id": "C8",
      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
      "timeout": 600
    },
    {
      "id": "C9",
      "text": "The van is registered where the checkers read it: equipment-manifest.json lists van.glb, the file is on disk, and real-dimensions.json records its class size [1.950, 2.280, 5.915] m with a source. Checked by tools/check_r5.py (exit 1 on any gap; --control: four altered copies each fail). Placement is C4.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_r5.py",
      "timeout": 60
    }
  ]
}

 succeeded in 343ms:
"""Run scripted harness runs end to end and check each completion record.

For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
run file, then accept or reject the completion record with check_completion.py.
Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
target the isolated test service only).

Usage: python tools/run_harness.py [--service-dir D:\\ug-wt-rw-service] [--out receipts/phase4] run1.json ...
"""
import argparse
import json
import os
import shutil
import subprocess
import sys
import time
import urllib.request

ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
CLIENT = os.path.join(ROOT, "client")
# The done gate runs recipes with a System32-only PATH and no APPDATA, so PATH lookups fall back to where WinGet and the
# Node installer put things (USERPROFILE survives the gate's environment filter).
GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""),
                                                        "AppData", "Local", "Microsoft", "WinGet", "Links", "godot_console.exe")
# The Node installer's folder, or the link nvm-windows keeps pointing at its active version.
NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
                "C:/Program Files/nodejs")
GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"


def tool_env():
    """The environment for node-based tools (tsx.cmd, vitest.cmd, tsc.cmd call `node` by name): PATH gains the Node install
    directory when `node` is not already on it."""
    env = dict(os.environ)
    if shutil.which("node") is None and os.path.isfile(os.path.join(NODE_DIR, "node.exe")):
        env["PATH"] = env.get("PATH", "") + os.pathsep + NODE_DIR
    return env
sys.path.insert(0, os.path.join(ROOT, "tools"))
import check_completion  # noqa: E402


def start_service(service_dir, mode, port):
    web = os.path.join(service_dir, "apps", "web")
    tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
    proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
                            cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False, env=tool_env())
    url = f"http://127.0.0.1:{port}"
    for _ in range(100):
        try:
            with urllib.request.urlopen(url + "/health", timeout=1) as r:
                health = json.load(r)
                if health.get("mode") == mode:
                    return proc, url
        except OSError:
            time.sleep(0.3)
    proc.kill()
    raise SystemExit(f"{mode} service did not start")


def stop(proc):
    subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)


def fetch_evidence(url):
    with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp:
        return resp.read()


def run_client(run_file, record, service_url):
    args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
            f"--rw-test-service={service_url}"]
    return subprocess.run(args, capture_output=True, text=True, timeout=180)


def tree_clean(path):
    """True when nothing tracked or untracked differs from HEAD, receipts and the done-gate state aside. Recorded beside the
    commit hash so evidence names the code it was made from (review L1 round 1, finding 6)."""
    r = subprocess.run([GIT, "-C", path, "status", "--porcelain", "--untracked-files=all", "--", ".",
                        ":(exclude)receipts", ":(exclude).claude/done"], capture_output=True, text=True)
    return r.returncode == 0 and r.stdout.strip() == ""


def git_head(path):
    r = subprocess.run([GIT, "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
    return r.stdout.strip()


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
    ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
    ap.add_argument("runs", nargs="+")
    a = ap.parse_args()
    a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
    os.makedirs(a.out, exist_ok=True)
    summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
    ok_all = True

    proc, url = start_service(a.service_dir, "test", 8788)
    try:
        for run_file in a.runs:
            run_file = os.path.abspath(run_file)
            name = os.path.splitext(os.path.basename(run_file))[0]
            record = os.path.join(a.out, f"{name}.record.json")
            if os.path.exists(record):
                os.remove(record)
            # The service is shared across runs, so note how many attempts it has logged BEFORE this client launches:
            # every attempt after that point belongs to this run and must be accounted for by the checker.
            attempts_before = len(json.loads(fetch_evidence(url))["attempts"])
            # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
            r = run_client(run_file, record, url)
            # Independent evidence, fetched by the harness (not the client) straight from the service.
            evidence = os.path.join(a.out, f"{name}.service-evidence.json")
            with open(evidence, "wb") as f:
                f.write(fetch_evidence(url))
            problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
                        if os.path.exists(record) else ["no record written"])
            accepted = not problems
            ok_all &= accepted
            summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "attempts_before": attempts_before,
                                     "problems": problems}
            print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
    finally:
        stop(proc)

    # Control: a live service must be refused by the debug client (exit 2, error recorded).
    proc, url = start_service(a.service_dir, "live", 8789)
    try:
        record = os.path.join(a.out, "control-live-service.record.json")
        r = run_client(os.path.abspath(a.runs[0]), record, url)
        rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
        refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
        ok_all &= refused
        summary["control_live_service_refused"] = refused
        print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
    finally:
        stop(proc)

    summary["verdict"] = "PASS" if ok_all else "FAIL"
    with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
        json.dump(summary, f, indent=2)
    print("RUN HARNESS:", summary["verdict"])
    return 0 if ok_all else 1


if __name__ == "__main__":
    sys.exit(main())
{
  "client_commit": "960fe069991497f22d3b6ea5f914d42a118763cb",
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
  "avi_sha256": "877b9179e9c7778cd362429f19703eb08c1f987867c211bf48465b1e25314c24",
  "avi_bytes": 75818966,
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
{"ok":true,"events":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"photo-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org
Vulkan 1.4.303 - Forward+ - Using Device #0: NVIDIA - NVIDIA GeForce GTX 1050

Movie Maker mode enabled, recording movie in 1920�-1080 @ 30 FPS...
RUN STEP f=0 film window moved off-screen to x=5320
RUN STEP f=0 test service check start
RUN STEP f=7 test service check done
RUN STEP f=7 setup start
RUN STEP f=23 setup done
RUN STEP f=23 first refresh start
RUN STEP f=31 first refresh done
RUN STEP f=31 camera_ready start
RUN STEP f=98 camera_ready done
RUN STEP f=98 action 1: send start
RUN BEAT t=6097 f=105 drawn=105
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=106 action 1: send done
RUN STEP f=106 action 1: refresh start
RUN STEP f=114 action 1: refresh done
RUN STEP f=114 capture wide: camera to wide
RUN STEP f=145 capture wide: refresh
RUN STEP f=153 capture wide: waiting for the frame to draw
RUN STEP f=153 capture wide: frame drawn
RUN STEP f=153 capture office: camera to office
RUN STEP f=184 capture office: refresh
RUN STEP f=192 capture office: waiting for the frame to draw
RUN STEP f=192 capture office: frame drawn
RUN STEP f=192 capture dispatch: camera to dispatch
RUN BEAT t=11130 f=194 drawn=194
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=223 capture dispatch: refresh
RUN STEP f=231 capture dispatch: waiting for the frame to draw
RUN STEP f=231 capture dispatch: frame drawn
RUN STEP f=231 capture equipment-bay: camera to equipment-bay
RUN STEP f=262 capture equipment-bay: refresh
RUN STEP f=270 capture equipment-bay: waiting for the frame to draw
RUN STEP f=270 capture equipment-bay: frame drawn
RUN STEP f=270 capture drying-storage: camera to drying-storage
RUN BEAT t=16157 f=279 drawn=279
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=301 capture drying-storage: refresh
RUN STEP f=309 capture drying-storage: waiting for the frame to draw
RUN STEP f=309 capture drying-storage: frame drawn
RUN STEP f=309 capture vehicle-area: camera to vehicle-area
RUN STEP f=340 capture vehicle-area: refresh
RUN STEP f=348 capture vehicle-area: waiting for the frame to draw
RUN STEP f=348 capture vehicle-area: frame drawn
RUN STEP f=348 capture equipment-close: camera to equipment-close
RUN BEAT t=21180 f=359 drawn=359
RUN WINDOW mode=0 can_draw=true focused=false render_loop=true low_cpu=false pos=(5320, 0) no_focus=true
RUN STEP f=379 capture equipment-close: refresh
RUN STEP f=387 capture equipment-close: waiting for the frame to draw
RUN STEP f=387 capture equipment-close: frame drawn
RUN STEP f=387 capture storage-close: camera to storage-close
RUN STEP f=418 capture storage-close: refresh
RUN STEP f=426 capture storage-close: waiting for the frame to draw
RUN STEP f=426 capture storage-close: frame drawn
--------------------------------------------------------------------------------
Done recording movie at path: C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\R6\run.avi
428 frames at 30 FPS (movie length: 00:00:14:08), recorded in 00:00:25 (56% of real-time speed).
CPU render time: 0.18 seconds (average: 0.42 ms/frame)
GPU render time: 7.10 seconds (average: 16.60 ms/frame)
Encoding time: 8.78 seconds (average: 20.51 ms/frame)
--------------------------------------------------------------------------------
{
  "actions_run": 1,
  "assertions_passed": 6,
  "assertions_run": 6,
  "checkpoints_hit": [
    "wide",
    "office",
    "dispatch",
    "equipment-bay",
    "drying-storage",
    "vehicle-area",
    "equipment-close",
    "storage-close"
  ],
  "commands_sent": [
    {
      "address": {
        "country": "AU",
        "line1": "12 Fictional Road",
        "postcode": "4006",
        "region": "QLD",
        "suburb": "Fortitude Valley"
      },
      "expectedRevision": 0.0,
      "id": "photo-create",
      "name": "Fictional Restorers Pty Ltd",
      "type": "create-business"
    }
  ],
  "debug_build": true,
  "display": {
    "dispatch": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "drying-storage": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "equipment-bay": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "equipment-close": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "office": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "storage-close": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "vehicle-area": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    },
    "wide": {
      "address": "12 Fictional Road, Fortitude Valley QLD 4006, AU",
      "area_labels": {
        "dispatch": "Dispatch",
        "drying-storage": "Drying storage",
        "equipment-bay": "Equipment bay",
        "office": "Office",
        "vehicle-area": "Vehicle area"
      },
      "business_name": "Fictional Restorers Pty Ltd",
      "currency": "AUD",
      "nav": [
        "Home Base",
        "Missions",
        "Training",
        "Business",
        "Community",
        "Opportunities"
      ],
      "revision": "1",
      "stage": "briefing",
      "stats": {
        "Business Credits": "0",
        "Capability": "0",
        "Industry Contribution": "0",
        "Reputation": "0"
      },
      "time_zone": "Australia/Brisbane"
    }
  },
  "final_state": {
    "business": {
      "address": {
        "country": "AU",
        "line1": "12 Fictional Road",
        "postcode": "4006",
        "region": "QLD",
        "suburb": "Fortitude Valley"
      },
      "currency": "AUD",
      "name": "Fictional Restorers Pty Ltd",
      "stats": {
        "businessCredits": 0.0,
        "capability": 0.0,
        "industryContribution": 0.0,
        "reputation": 0.0
      },
      "timeZone": "Australia/Brisbane"
    },
    "consequence": null,
    "history": [
      {
        "address": {
          "country": "AU",
          "line1": "12 Fictional Road",
          "postcode": "4006",
          "region": "QLD",
          "suburb": "Fortitude Valley"
        },
        "expectedRevision": 0.0,
        "id": "photo-create",
        "name": "Fictional Restorers Pty Ltd",
        "type": "create-business"
      }
    ],
    "homeBase": {
      "areas": [
        {
          "id": "office",
          "label": "Office"
        },
        {
          "id": "dispatch",
          "label": "Dispatch"
        },
        {
          "id": "equipment-bay",
          "label": "Equipment bay"
        },
        {
          "id": "vehicle-area",
          "label": "Vehicle area"
        },
        {
          "id": "drying-storage",
          "label": "Drying storage"
        }
      ]
    },
    "professionalEvidence": "not-assessed",
    "progression": {
      "completedScenarios": 0.0,
      "reflections": 0.0
    },
    "revision": 1.0,
    "role": "technician",
    "scenarioVersion": "capacity-pressure-v1",
    "schemaVersion": 1.0,
    "source": "simulation",
    "stage": "briefing",
    "warehouse": {
      "availableCapacity": 100.0,
      "name": "Fictional training warehouse"
    }
  },
  "godot_version": "4.7.2-stable (official)",
  "responses": [
    {
      "code": "",
      "reason": "",
      "replayed": false,
      "status": 200
    }
  ],
  "results": [
    {
      "actual": null,
      "assertion": {
        "after_action": 0.0,
        "equals": null,
        "path": "business"
      },
      "passed": true
    },
    {
      "actual": 200,
      "assertion": {
        "after_action": 1.0,
        "equals": 200.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "Fictional Restorers Pty Ltd",
      "assertion": {
        "after_action": 1.0,
        "equals": "Fictional Restorers Pty Ltd",
        "path": "business.name"
      },
      "passed": true
    },
    {
      "actual": [
        {
          "id": "office",
          "label": "Office"
        },
        {
          "id": "dispatch",
          "label": "Dispatch"
        },
        {
          "id": "equipment-bay",
          "label": "Equipment bay"
        },
        {
          "id": "vehicle-area",
          "label": "Vehicle area"
        },
        {
          "id": "drying-storage",
          "label": "Drying storage"
        }
      ],
      "assertion": {
        "after_action": 1.0,
        "equals": [
          {
            "id": "office",
            "label": "Office"
          },
          {
            "id": "dispatch",
            "label": "Dispatch"
          },
          {
            "id": "equipment-bay",
            "label": "Equipment bay"
          },
          {
            "id": "vehicle-area",
            "label": "Vehicle area"
          },
          {
            "id": "drying-storage",
            "label": "Drying storage"
          }
        ],
        "path": "homeBase.areas"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "simulation",
      "assertion": {
        "after_action": 1.0,
        "equals": "simulation",
        "path": "source"
      },
      "passed": true
    }
  ],
  "run_file_sha256": "773ba2c13e9ac48f290c40527d2039b289917813d99b1ddf26dfa50d79ff4b39",
  "run_id": "l1-photo",
  "states": [
    {
      "business": null,
      "consequence": null,
      "history": [],
      "homeBase": null,
      "professionalEvidence": "not-assessed",
      "progression": {
        "completedScenarios": 0.0,
        "reflections": 0.0
      },
      "revision": 0.0,
      "role": "technician",
      "scenarioVersion": "capacity-pressure-v1",
      "schemaVersion": 1.0,
      "source": "simulation",
      "stage": "briefing",
      "warehouse": {
        "availableCapacity": 100.0,
        "name": "Fictional training warehouse"
      }
    },
    {
      "business": {
        "address": {
          "country": "AU",
          "line1": "12 Fictional Road",
          "postcode": "4006",
          "region": "QLD",
          "suburb": "Fortitude Valley"
        },
        "currency": "AUD",
        "name": "Fictional Restorers Pty Ltd",
        "stats": {
          "businessCredits": 0.0,
          "capability": 0.0,
          "industryContribution": 0.0,
          "reputation": 0.0
        },
        "timeZone": "Australia/Brisbane"
      },
      "consequence": null,
      "history": [
        {
          "address": {
            "country": "AU",
            "line1": "12 Fictional Road",
            "postcode": "4006",
            "region": "QLD",
            "suburb": "Fortitude Valley"
          },
          "expectedRevision": 0.0,
          "id": "photo-create",
          "name": "Fictional Restorers Pty Ltd",
          "type": "create-business"
        }
      ],
      "homeBase": {
        "areas": [
          {
            "id": "office",
            "label": "Office"
          },
          {
            "id": "dispatch",
            "label": "Dispatch"
          },
          {
            "id": "equipment-bay",
            "label": "Equipment bay"
          },
          {
            "id": "vehicle-area",
            "label": "Vehicle area"
          },
          {
            "id": "drying-storage",
            "label": "Drying storage"
          }
        ]
      },
      "professionalEvidence": "not-assessed",
      "progression": {
        "completedScenarios": 0.0,
        "reflections": 0.0
      },
      "revision": 1.0,
      "role": "technician",
      "scenarioVersion": "capacity-pressure-v1",
      "schemaVersion": 1.0,
      "source": "simulation",
      "stage": "briefing",
      "warehouse": {
        "availableCapacity": 100.0,
        "name": "Fictional training warehouse"
      }
    }
  ]
}

 succeeded in 358ms:
extends SceneTree
## Semantic material audit (Phase 5, UNI-2952). Run:
##   <godot console exe> --headless --path client --script res://harness/material_audit.gd [-- --control]
## Inventory: every .tres under res://assets/materials must be in MATERIALS and vice versa.
## For each material: it is an ORMMaterial3D; each slot holds the texture at the canonical path
## res://assets/textures/<asset>_<suffix>_1k.jpg whose manifest entry has that asset AND that map (albedo = Diffuse,
## ORM = arm, normal = nor_gl); the image is 1024x1024; uv1_scale = 1 / physical size (kit UVs are in metres);
## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
## normal_scale must be 1 (review A2 note 5). UNTEXTURED materials (the R6 equipment roles: paint, van paint, trim, glass) must be ORMMaterial3D with every
## texture slot empty, roughness in 0..1 and triplanar off.
## `--control` plants single defects in memory and fails unless each one produces its own named finding.
## Exit 0 = all pass, 1 = a check failed, 2 = could not run.

const MATERIALS := {
	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
	"res://assets/materials/beige_wall.tres": "beige_wall_001",
}
const UNTEXTURED: Array[String] = [
	"res://assets/materials/equipment_paint.tres", "res://assets/materials/van_paint.tres",
	"res://assets/materials/trim.tres", "res://assets/materials/glass.tres",
]
const MATERIAL_DIR := "res://assets/materials"
const TEXTURE_DIR := "res://assets/textures/"
const MANIFEST := TEXTURE_DIR + "textures-manifest.json"
const EXPECTED_PX := 1024
const SLOTS := {"albedo": ["Diffuse", "diff"], "orm": ["arm", "arm"], "normal": ["nor_gl", "nor_gl"]}
const IMPORT_PARAMS := {
	"process/channel_remap/red": 0, "process/channel_remap/green": 1, "process/channel_remap/blue": 2,
	"process/channel_remap/alpha": 3, "process/normal_map_invert_y": false, "roughness/src_normal": "",
	"process/size_limit": 0, "mipmaps/generate": true, "compress/mode": 2,
}

var fails: Array[String] = []
var logged := {}
var parsed := {}


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _check_texture(mat_name: String, slot: String, tex: Texture2D, asset: String) -> void:
	var want_map: String = SLOTS[slot][0]
	var want_path: String = TEXTURE_DIR + asset + "_" + SLOTS[slot][1] + "_1k.jpg"
	if tex == null:
		_fail("%s: %s slot is empty" % [mat_name, slot])
		return
	if tex.resource_path != want_path:
		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, tex.resource_path, want_path])
		return
	var file := want_path.get_file()
	if not logged.has(file):
		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
		return
	var entry: Dictionary = logged[file]
	if entry.get("asset", "") != asset or entry.get("map", "") != want_map:
		_fail("%s: %s manifest entry is asset %s map %s, expected %s %s" % [mat_name, slot, entry.get("asset"), entry.get("map"), asset, want_map])
	var img := tex.get_image()
	if img == null:
		_fail("%s: %s image could not be read" % [mat_name, slot])
	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])
	_check_import(mat_name, slot, want_path)


func _check_import(mat_name: String, slot: String, path: String) -> void:
	var cfg := ConfigFile.new()
	if cfg.load(path + ".import") != OK:
		_fail("%s: %s has no readable .import file" % [mat_name, slot])
		return
	_check_import_cfg(mat_name, slot, path, cfg)


func _check_import_cfg(mat_name: String, slot: String, path: String, cfg: ConfigFile) -> void:
	if cfg.get_value("deps", "source_file", "") != path:
		_fail("%s: %s .import source_file is %s" % [mat_name, slot, cfg.get_value("deps", "source_file", "")])
	for key in IMPORT_PARAMS:
		var got = cfg.get_value("params", key, null)
		if got != IMPORT_PARAMS[key]:
			_fail("%s: %s import %s is %s, expected %s" % [mat_name, slot, key, str(got), str(IMPORT_PARAMS[key])])


func _audit(path: String, mat, asset: String) -> void:
	if not (mat is ORMMaterial3D):
		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
		return
	var m: ORMMaterial3D = mat
	_check_texture(path, "albedo", m.albedo_texture, asset)
	_check_texture(path, "orm", m.orm_texture, asset)
	if not m.normal_enabled:
		_fail("%s: normal mapping disabled" % path)
	_check_texture(path, "normal", m.normal_texture, asset)
	var size_m := 0.0
	for e in parsed["files"]:
		if e["asset"] == asset:
			size_m = float(e["physical_size_m"])
	if size_m <= 0.0:
		_fail("%s: no physical_size_m logged for %s" % [path, asset])
	else:
		var want := 1.0 / size_m
		for i in 3:
			if abs(m.uv1_scale[i] - want) > 0.001:
				_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
	if m.uv1_triplanar:
		_fail("%s: triplanar on; kit UVs are authored in metres" % path)
	if m.texture_repeat == false:
		_fail("%s: texture_repeat off; tiling disabled" % path)
	if absf(m.normal_scale - 1.0) > 0.001:
		_fail("%s: normal_scale %f, expected 1 (the publisher's normal map as shipped)" % [path, m.normal_scale])
	print("checked ", path)


func _audit_untextured(path: String, mat) -> void:
	if not (mat is ORMMaterial3D):
		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
		return
	var m: ORMMaterial3D = mat
	for slot in BaseMaterial3D.TEXTURE_MAX:  # every slot, not three named ones (review L1 round 1, note 14)
		if m.get_texture(slot) != null:
			_fail("%s: untextured material has a texture in its slot %d" % [path, slot])
	if m.roughness < 0.0 or m.roughness > 1.0:
		_fail("%s: roughness %f outside 0..1" % [path, m.roughness])
	if m.uv1_triplanar:
		_fail("%s: triplanar on" % path)
	print("checked ", path, " (untextured)")


func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String) -> void:
	var before := fails.size()
	_audit("<control: %s>" % label, mat, asset)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _good(asset: String) -> ORMMaterial3D:
	var m := ORMMaterial3D.new()
	m.albedo_texture = load(TEXTURE_DIR + asset + "_diff_1k.jpg")
	m.orm_texture = load(TEXTURE_DIR + asset + "_arm_1k.jpg")
	m.normal_enabled = true
	m.normal_texture = load(TEXTURE_DIR + asset + "_nor_gl_1k.jpg")
	m.uv1_scale = Vector3.ONE / 3.0
	return m


func _init() -> void:
	if not FileAccess.file_exists(MANIFEST):
		printerr("manifest missing: ", MANIFEST)
		quit(2)
		return
	var p = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
	if typeof(p) != TYPE_DICTIONARY or not p.has("files"):
		printerr("manifest unreadable")
		quit(2)
		return
	parsed = p
	for e in parsed["files"]:
		logged[e["file"]] = e
	# inventory: discovered materials must equal the audited set
	var found := {}
	for f in DirAccess.get_files_at(MATERIAL_DIR):
		if f.ends_with(".tres"):
			found[MATERIAL_DIR + "/" + f] = true
	for path in found:
		if not (MATERIALS.has(path) or UNTEXTURED.has(path)):
			_fail("%s: material on disk but not audited (add it to MATERIALS or UNTEXTURED)" % path)
	for path in MATERIALS.keys() + UNTEXTURED:
		if not found.has(path):
			_fail("%s: audited material missing on disk" % path)
	for path in MATERIALS:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit(path, mat, MATERIALS[path])
	for path in UNTEXTURED:
		var mat = load(path)
		if mat == null:
			_fail("%s: did not load" % path)
			continue
		_audit_untextured(path, mat)
	if "--control" in OS.get_cmdline_user_args():
		var a := "beige_wall_001"
		var g := _good(a)
		var before := fails.size()
		_audit("<control: good in-memory material>", g, a)
		if fails.size() != before:
			_fail("control baseline: a correct in-memory material produced findings")
		var c := _good(a); c.albedo_texture = c.orm_texture
		_control("ARM map in the albedo slot", c, a, "albedo slot holds")
		c = _good(a); c.normal_enabled = false
		_control("normal mapping off", c, a, "normal mapping disabled")
		c = _good(a); c.normal_texture = load(TEXTURE_DIR + "anti_slip_concrete_nor_gl_1k.jpg")
		_control("normal map from another asset", c, a, "normal slot holds")
		c = _good(a); c.uv1_scale = Vector3.ONE
		_control("wrong UV scale", c, a, "uv1_scale")
		c = _good(a); c.uv1_triplanar = true
		_control("triplanar on", c, a, "triplanar")
		c = _good(a); c.texture_repeat = false
		_control("tiling off", c, a, "texture_repeat off")
		c = _good(a); c.orm_texture = null
		_control("empty ORM slot", c, a, "orm slot is empty")
		c = _good(a); c.normal_scale = 0.0
		_control("normal_scale 0", c, a, "normal_scale")
		var u := ORMMaterial3D.new(); u.albedo_texture = load(TEXTURE_DIR + a + "_diff_1k.jpg")
		var before_u := fails.size()
		_audit_untextured("<control: untextured material with a texture>", u)
		var hit_u := false
		for i in range(before_u, fails.size()):
			if fails[i].contains("has a texture in its"):
				hit_u = true
		fails.resize(before_u)
		if hit_u:
			print("control untextured material with a texture: caught")
		else:
			_fail("control not caught: untextured material with a texture")
		# import-setting controls: a real .import file with one parameter changed in memory
		var tex_path := TEXTURE_DIR + a + "_nor_gl_1k.jpg"
		var bad_params := {
			"normal map Y inverted on import": ["process/normal_map_invert_y", true, "normal_map_invert_y"],
			"roughness channel remapped on import": ["process/channel_remap/green", 2, "channel_remap/green"],
			"mipmaps off on import": ["mipmaps/generate", false, "mipmaps/generate"],
		}
		for label in bad_params:
			var cfg := ConfigFile.new()
			if cfg.load(tex_path + ".import") != OK:
				_fail("control %s: could not load %s.import" % [label, tex_path])
				continue
			cfg.set_value("params", bad_params[label][0], bad_params[label][1])
			var before2 := fails.size()
			_check_import_cfg("<control: %s>" % label, "normal", tex_path, cfg)
			var hit := false
			for i in range(before2, fails.size()):
				if fails[i].contains(bad_params[label][2]):
					hit = true
			fails.resize(before2)
			if hit:
				print("control %s: caught" % label)
			else:
				_fail("control not caught: %s" % label)
	if fails.is_empty():
		print("MATERIAL AUDIT: PASS (", MATERIALS.size() + UNTEXTURED.size(), " materials)")
		quit(0)
	else:
		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)
extends SceneTree
## Scene audit for the L1 home base (UNI-2953). Run:
##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
##     path is still a placeholder (review L1 round 1, finding 3);
##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
##     the triangle count would miss it (review L1 round 3, finding 1);
##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
##   - every kit surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), and every
##     equipment surface the material for its role, read from the surface name in the .glb on disk (ROLE_MATERIALS, R6);
##     nothing else, and the attached material equals the file parsed from disk property by property, so a material that
##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
##     note 3; equipment since R2);
##   - equipment is at real size: each placed equipment mesh, as Godot loaded it, is within the tolerance of the real
##     class size in assets/equipment/real-dimensions.json on every axis (R2; a second reader beside check_kit.py);
##   - the five area anchors and their labels exist;
##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
##     Phase 5 inventory totals deferred to L1.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const SCENE := "res://levels/l1_home_base/home_base.tscn"
const BUDGET := 150000
const UV_TOL := 0.002
const REAL := "res://assets/equipment/real-dimensions.json"

var fails: Array[String] = []
## file name -> {sha256 of a surface's arrays: that surface's name (its role, R6)}, loaded from the audited .glb files
## themselves (the reference).
var _reference := {}
## Real class sizes of the equipment (R2), read once from REAL.
var _real := {}
## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
var _disk := {}


func _fail(msg: String) -> void:
	fails.append(msg)
	printerr("FAIL: ", msg)


func _init() -> void:
	if not ResourceLoader.exists(SCENE):
		printerr("scene missing: ", SCENE)
		quit(2)
		return
	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
	_load_reference()
	var world := scene.build_world()
	var triangles := audit(world, "home base")
	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
	world.free()
	if "--control" in OS.get_cmdline_user_args():
		_controls(scene)
	scene.free()
	if fails.is_empty():
		print("SCENE AUDIT: PASS")
		quit(0)
	else:
		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
		quit(1)


## Audits one built world. Returns the on-screen triangle total.
func audit(world: Node, label: String) -> int:
	var total := 0
	var meshes: Array = RWHomeBase._meshes(world, [])
	if meshes.is_empty():
		_fail("%s: no meshes" % label)
	for node: Node in _visuals(world, []):
		if not (node is MeshInstance3D or node is Label3D):
			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
	for mi: MeshInstance3D in meshes:
		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
		if mi.mesh == null:
			_fail("%s: no mesh" % where)
			continue
		if mi.material_override != null or mi.material_overlay != null:
			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
		var scale := _world_basis(mi, world).get_scale()
		if not scale.is_equal_approx(Vector3.ONE):
			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
		var src := String(mi.mesh.resource_path).get_slice("::", 0)
		var file := src.get_file()
		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
			continue
		if RWHomeBase.KIND[file] == "equipment":
			_check_size(mi.mesh, file, where)
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			var mat := mi.get_surface_override_material(s)
			var h := _arrays_hash(mi.mesh, s)
			var want := _want(file, h)
			if mat == null or not (RWHomeBase.MATERIALS.values() + RWHomeBase.ROLE_MATERIALS.values()).has(mat.resource_path):
				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
			elif want != "" and mat.resource_path != want:
				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
			elif not _same_material(mat, _from_disk(mat.resource_path)):
				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, mat.resource_path])
			var arrays := mi.mesh.surface_get_arrays(s)
			if not (_reference.get(file, {}) as Dictionary).has(h):
				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			if verts.is_empty():
				_fail("%s: %s surface %d has no vertices" % [where, file, s])
				continue
			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
	_check_yard(meshes, label)
	for id in RWTypes.AREAID_ALL:
		if world.find_child("area_" + id, true, false) == null:
			_fail("%s: area %s missing" % [label, id])
		if world.find_child("label_" + id, true, false) == null:
			_fail("%s: label for area %s missing" % [label, id])
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


## R5, on the built scene (review R5 rounds 1 and 2): only meshes that are visible through every parent count as drawn.
## Every vehicle-area floor cell is drawn; a van is drawn and its drawn outline (mesh bounds through every parent
## transform) lies inside the vehicle area's floor; at least APRON_MIN distinct cells outside the five areas carry a
## drawn floor slab (slabs stacked on one cell count once).
const APRON_MIN := 40
## Cull mask of every camera the client makes: no client code changes cull_mask, so it is Godot's default (all 20 layers).
## The controls check that a new Camera3D still has this mask.
const CAMERA_MASK := 0xFFFFF


func _check_yard(meshes: Array, label: String) -> void:
	var lo := Vector2(INF, INF)
	var hi := Vector2(-INF, -INF)
	var taken := {}
	for id in RWHomeBase.AREAS:
		for cell in RWHomeBase.AREAS[id]["floors"]:
			taken[Vector2i(cell[0], cell[1])] = true
			if id == "vehicle-area":
				lo = Vector2(minf(lo.x, cell[0] - 1), minf(lo.y, cell[1] - 1))
				hi = Vector2(maxf(hi.x, cell[0] + 1), maxf(hi.y, cell[1] + 1))
	var vans := 0
	var apron := {}
	var vehicle_drawn := {}
	for mi: MeshInstance3D in meshes:
		if mi.mesh == null or not _drawn(mi):
			continue
		var file := String(mi.mesh.resource_path).get_slice("::", 0).get_file()
		var box := _world_xform(mi) * mi.mesh.get_aabb()
		if file == "van.glb":
			vans += 1
			if box.position.x < lo.x - 0.001 or box.position.z < lo.y - 0.001 or box.end.x > hi.x + 0.001 or box.end.z > hi.y + 0.001:
				_fail("%s: van drawn at x %.3f..%.3f, z %.3f..%.3f is not inside the vehicle area x %.1f..%.1f, z %.1f..%.1f" % [
					label, box.position.x, box.end.x, box.position.z, box.end.z, lo.x, hi.x, lo.y, hi.y])
		elif file == "floor_2x2.glb":
			var c := box.get_center()
			var cell := Vector2i(roundi(c.x), roundi(c.z))
			if not taken.has(cell):
				apron[cell] = true
			else:
				vehicle_drawn[cell] = true
	for cell in RWHomeBase.AREAS["vehicle-area"]["floors"]:
		if not vehicle_drawn.has(Vector2i(cell[0], cell[1])):
			_fail("%s: vehicle area floor cell %s is not drawn" % [label, cell])
	if vans == 0:
		_fail("%s: no van is drawn" % label)
	if apron.size() < APRON_MIN:
		_fail("%s: apron has %d drawn cells outside the areas, need %d" % [label, apron.size(), APRON_MIN])


## Drawn means visible through every Node3D up to the root (Godot does not render a hidden node or its children), and on
## at least one render layer the cameras show (review R5 round 3: a mesh with layers 0 renders through no camera).
static func _drawn(node: Node) -> bool:
	if node is VisualInstance3D and ((node as VisualInstance3D).layers & CAMERA_MASK) == 0:
		return false
	var n := node
	while n != null:
		if n is Node3D and not (n as Node3D).visible:
			return false
		n = n.get_parent()
	return true


## The node's full transform up to the root (the World root is not in a scene tree, so the parents are walked by hand).
static func _world_xform(node: Node3D) -> Transform3D:
	var t := node.transform
	var p := node.get_parent()
	while p != null:
		if p is Node3D:
			t = (p as Node3D).transform * t
		p = p.get_parent()
	return t


## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
func _check_uv(arrays: Array, where: String) -> void:
	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
	if uvs.size() != verts.size():
		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
		return
	var n := idx.size() if not idx.is_empty() else verts.size()
	for t in range(0, n - 2, 3):
		for e in 3:
			var a := idx[t + e] if not idx.is_empty() else t + e
			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
			var metres := verts[a].distance_to(verts[b])
			var uv := uvs[a].distance_to(uvs[b])
			if absf(metres - uv) > UV_TOL:
				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
				return


## Real size: the mesh's bounding box, as Godot loaded it, against the recorded real class size on every axis.
func _check_size(mesh: Mesh, file: String, where: String) -> void:
	if _real.is_empty():
		var parsed: Variant = JSON.parse_string(FileAccess.get_file_as_string(REAL))
		if typeof(parsed) != TYPE_DICTIONARY:
			_fail("%s: cannot read %s" % [where, REAL])
			return
		_real = parsed
	var want: Variant = (_real.get("pieces", {}) as Dictionary).get(file)
	if typeof(want) != TYPE_DICTIONARY:
		_fail("%s: no real size recorded for %s" % [where, file])
		return
	var size := mesh.get_aabb().size
	var tol: float = _real.get("tolerance", 0.1)
	for i in 3:
		var ref: float = want["size_m"][i]
		if absf(size[i] - ref) > tol * ref:
			_fail("%s: %s %s size %.3f m is not within %d%% of the real %.3f m" % [where, file, "xyz"[i], size[i], int(tol * 100), ref])


## Loads every audited .glb from disk and records the hash of each surface's arrays.
func _load_reference() -> void:
	for file in RWHomeBase.KIND:
		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
		var hashes := {}
		var piece: Node = (load(dir + file) as PackedScene).instantiate()
		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
			for s in mi.mesh.get_surface_count():
				hashes[_arrays_hash(mi.mesh, s)] = mi.mesh.surface_get_name(s)
		piece.free()
		_reference[file] = hashes


## The material a surface must carry: a kit piece takes its kind's material; an equipment surface takes the material for
## the role its geometry has in the file on disk (R6). "" means the geometry is not in the file (the geometry check fails).
func _want(file: String, h: String) -> String:
	if RWHomeBase.KIND[file] != "equipment":
		return RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
	var role: String = (_reference.get(file, {}) as Dictionary).get(h, "")
	return RWHomeBase.ROLE_MATERIALS.get(role, "")


## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
## (review L1 round 3, note 6).
static func _arrays_hash(mesh: Mesh, s: int) -> String:
	var ctx := HashingContext.new()
	ctx.start(HashingContext.HASH_SHA256)
	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
	return ctx.finish().hex_encode()


## Every node that draws, whatever its class.
static func _visuals(node: Node, out: Array) -> Array:
	if node is VisualInstance3D:
		out.append(node)
	for child in node.get_children():
		_visuals(child, out)
	return out


## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
func _from_disk(path: String) -> Material:
	if not _disk.has(path):
		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
	return _disk[path]


## Same class and every stored property equal (resources compared by their path).
static func _same_material(a: Material, b: Material) -> bool:
	if a == null or b == null or a.get_class() != b.get_class():
		return false
	for prop in b.get_property_list():
		var name: String = prop.name
		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
			continue
		if _comparable(a.get(name)) != _comparable(b.get(name)):
			return false
	return true


static func _comparable(v: Variant) -> Variant:
	if v is Resource:
		return (v as Resource).resource_path
	return v


## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
## scene tree, so this walks the parents by hand.
static func _world_basis(node: Node3D, _world: Node) -> Basis:
	var basis := node.transform.basis
	var p := node.get_parent()
	while p != null:
		if p is Node3D:
			basis = (p as Node3D).transform.basis * basis
		p = p.get_parent()
	return basis


func _control(label: String, world: Node, needle: String) -> void:
	var before := fails.size()
	audit(world, "<control: %s>" % label)
	var found := false
	for i in range(before, fails.size()):
		if fails[i].contains(needle):
			found = true
	fails.resize(before)
	world.free()
	if found:
		print("control %s: caught" % label)
	else:
		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])


func _first(world: Node, file: String) -> MeshInstance3D:
	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
			return mi
	return null


## The index of the surface whose name in the .glb is `role` (R6). A missing role is itself a finding.
func _surface_with_role(mi: MeshInstance3D, file: String, role: String) -> int:
	for s in mi.mesh.get_surface_count():
		if mi.mesh.surface_get_name(s) == role:
			return s
	_fail("control setup: %s has no surface named %s" % [file, role])
	return 0


func _controls(scene: RWHomeBase) -> void:
	var w := scene.build_world()
	var before := fails.size()
	audit(w, "<control: untouched world>")
	if fails.size() != before:
		_fail("control baseline: the untouched world produced findings")
	w.free()

	w = scene.build_world()
	var cube := MeshInstance3D.new()
	cube.mesh = BoxMesh.new()
	w.add_child(cube)
	_control("placeholder cube", w, "not from the audited kit")

	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
	w = scene.build_world()
	w.add_child(CSGBox3D.new())
	_control("CSG box in the world", w, "cannot check")

	w = scene.build_world()
	var mmi := MultiMeshInstance3D.new()
	var mm := MultiMesh.new()
	mm.transform_format = MultiMesh.TRANSFORM_3D
	mm.mesh = BoxMesh.new()
	mm.instance_count = 1
	mmi.multimesh = mm
	w.add_child(mmi)
	_control("MultiMesh of boxes in the world", w, "cannot check")

	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
	w = scene.build_world()
	var lines := MeshInstance3D.new()
	var lm := ArrayMesh.new()
	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
	lines.mesh = lm
	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
	w.add_child(lines)
	_control("audited floor arrays drawn as lines", w, "does not match the audited file")

	w = scene.build_world()
	var floor := _first(w, "floor_2x2.glb")
	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
	_control("floor with the wall material", w, "wrong material")

	w = scene.build_world()
	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
	_control("unaudited material on a wall", w, "not an audited material")

	w = scene.build_world()
	_first(w, "corner_post.glb").set_surface_override_material(0, null)
	_control("no material on a post", w, "not an audited material")

	w = scene.build_world()
	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
	_control("material_override on a floor", w, "material_override")

	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
	w = scene.build_world()
	var forged := MeshInstance3D.new()
	var am := ArrayMesh.new()
	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
	forged.mesh = am
	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
	w.add_child(forged)
	_control("procedural mesh carrying an audited path", w, "does not match the audited file")

	w = scene.build_world()
	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
	_control("kit instance scaled by two", w, "is scaled")

	w = scene.build_world()
	w.scale = Vector3(2, 2, 2)
	_control("World root scaled by two", w, "is scaled")

	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
	w = scene.build_world()
	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
	var forged_mat := ShaderMaterial.new()
	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
	w = scene.build_world()
	var clean_from := fails.size()
	audit(w, "<control aftermath: untouched world after the path takeover>")
	w.free()
	if fails.size() != clean_from:
		_fail("control aftermath: the path takeover leaked into later worlds")

	w = scene.build_world()
	w.find_child("area_office", true, false).free()
	_control("office anchor removed", w, "area office missing")

	w = scene.build_world()
	var post := _first(w, "corner_post.glb")
	var post_real: Mesh = post.mesh
	var post_path: String = post.mesh.resource_path
	var empty := ArrayMesh.new()
	empty.take_over_path(post_path)
	post.mesh = empty
	_control("kit mesh with no geometry", w, "has no geometry")
	post_real.take_over_path(post_path)  # give the path back (review R2 round 2, note 8)

	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
	w = scene.build_world()
	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
	var scaled := PackedVector2Array()
	for uv in arrays[Mesh.ARRAY_TEX_UV]:
		scaled.append(uv * 0.5)
	arrays[Mesh.ARRAY_TEX_UV] = scaled
	var before2 := fails.size()
	_check_uv(arrays, "<control: UVs at half scale>")
	var hit := false
	for i in range(before2, fails.size()):
		if fails[i].contains("not in metres"):
			hit = true
	fails.resize(before2)
	w.free()
	if hit:
		print("control UVs at half scale: caught")
	else:
		_fail("control not caught: UVs at half scale")

	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
	w = scene.build_world()
	var dh := _first(w, "dehumidifier.glb")
	var dh_path: String = dh.mesh.resource_path
	var dh_real: Mesh = dh.mesh
	var fake := ArrayMesh.new()
	for s in dh_real.get_surface_count():
		var a := dh_real.surface_get_arrays(s)
		var half := PackedVector2Array()
		for uv in a[Mesh.ARRAY_TEX_UV]:
			half.append(uv * 0.5)
		a[Mesh.ARRAY_TEX_UV] = half
		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	fake.take_over_path(dh_path)
	dh.mesh = fake
	for s in fake.get_surface_count():
		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
	_control("equipment UVs at half scale", w, "not in metres")
	dh_real.take_over_path(dh_path)

	# R2 round 1: a dehumidifier at half size with half-size UVs keeps metre UVs, so only the real-size check can see it.
	w = scene.build_world()
	dh = _first(w, "dehumidifier.glb")
	dh_real = dh.mesh
	var small := ArrayMesh.new()
	for s in dh_real.get_surface_count():
		var a := dh_real.surface_get_arrays(s)
		var verts := PackedVector3Array()
		for v in a[Mesh.ARRAY_VERTEX]:
			verts.append(v * 0.5)
		var uvs := PackedVector2Array()
		for uv in a[Mesh.ARRAY_TEX_UV]:
			uvs.append(uv * 0.5)
		a[Mesh.ARRAY_VERTEX] = verts
		a[Mesh.ARRAY_TEX_UV] = uvs
		small.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
	small.take_over_path(dh_path)
	dh.mesh = small
	for s in small.get_surface_count():
		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
	_control("equipment at half size with metre UVs", w, "is not within")
	dh_real.take_over_path(dh_path)

	# R6: each equipment surface takes the material for its role; an audited material on the wrong role is refused.
	w = scene.build_world()
	var dh_body := _first(w, "dehumidifier.glb")
	dh_body.set_surface_override_material(_surface_with_role(dh_body, "dehumidifier.glb", "trim"), load(RWHomeBase.ROLE_MATERIALS["paint"]))
	_control("dehumidifier trim painted with body paint", w, "has the wrong material")

	w = scene.build_world()
	var van_body := _first(w, "van.glb")
	van_body.set_surface_override_material(_surface_with_role(van_body, "van.glb", "glass"), load(RWHomeBase.ROLE_MATERIALS["trim"]))
	_control("van glass painted as trim", w, "has the wrong material")

	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
	w = scene.build_world()
	var van := _first(w, "van.glb")
	van.get_parent().remove_child(van)
	van.free()
	_control("van not drawn", w, "no van is drawn")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			mi.get_parent().remove_child(mi)
			mi.free()
	_control("apron not drawn", w, "apron has")

	w = scene.build_world()
	(_first(w, "van.glb").get_parent() as Node3D).position.x += 1.6
	_control("van front past the vehicle area", w, "is not inside the vehicle area")

	# R5 round 2, finding 1: a hidden mesh, or a mesh under a hidden parent, is not drawn.
	w = scene.build_world()
	_first(w, "van.glb").visible = false
	_control("van mesh hidden", w, "no van is drawn")

	w = scene.build_world()
	(_first(w, "van.glb").get_parent() as Node3D).visible = false
	_control("van parent hidden", w, "no van is drawn")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			(mi.get_parent() as Node3D).visible = false
	_control("apron hidden", w, "apron has")

	# R5 round 3, finding 1: a mesh on no render layer the cameras show is not drawn.
	var cam := Camera3D.new()
	if cam.cull_mask != CAMERA_MASK:
		_fail("control: Camera3D default cull_mask is %d, scene audit assumes %d" % [cam.cull_mask, CAMERA_MASK])
	cam.free()

	w = scene.build_world()
	_first(w, "van.glb").layers = 0
	_control("van on no render layer", w, "no van is drawn")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			mi.layers = 0
	_control("apron on no render layer", w, "apron has")

	# R5 round 2, note 5: slabs stacked on one cell count once; the vehicle-area floor itself must be drawn.
	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and (c.x < -0.5 or c.x > 16.5 or c.z > 6.5 or c.z < -0.5):
			(mi.get_parent() as Node3D).position = Vector3(-1, 0, -1)
	_control("apron stacked on one cell", w, "apron has")

	w = scene.build_world()
	for mi: MeshInstance3D in RWHomeBase._meshes(w, []):
		var c := (_world_xform(mi) * mi.mesh.get_aabb()).get_center()
		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == "floor_2x2.glb" and c.x > 8.5 and c.x < 15.5 and c.z > 0.5 and c.z < 3.5:
			mi.get_parent().remove_child(mi)
			mi.free()
	_control("vehicle area floor removed", w, "vehicle area floor cell")

	# After every control: an untouched world must be clean again, so no control leaked into the next (R2 round 2, note 8).
	w = scene.build_world()
	var before_end := fails.size()
	audit(w, "<control aftermath: untouched world after all controls>")
	w.free()
	if fails.size() != before_end:
		_fail("control aftermath: a control leaked into later worlds")
	else:
		print("control aftermath after all controls: clean")

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff 395c73b -- client/levels/l1_home_base/home_base.gd client/harness/scene_audit.gd client/harness/material_audit.gd tools/check_kit.py tools/run_harness.py client/assets/materials; git diff --name-status 395c73b; Get-Content -LiteralPath '.claude/done/work/w_798795f7f981/contract.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 338ms:
diff --git a/client/assets/materials/glass.tres b/client/assets/materials/glass.tres
new file mode 100644
index 0000000..5dcf871
--- /dev/null
+++ b/client/assets/materials/glass.tres
@@ -0,0 +1,7 @@
+[gd_resource type="ORMMaterial3D" format=3]
+
+[resource]
+resource_name = "glass"
+albedo_color = Color(0.1, 0.13, 0.16, 1)
+metallic = 0.2
+roughness = 0.05
diff --git a/client/assets/materials/trim.tres b/client/assets/materials/trim.tres
new file mode 100644
index 0000000..360c54e
--- /dev/null
+++ b/client/assets/materials/trim.tres
@@ -0,0 +1,6 @@
+[gd_resource type="ORMMaterial3D" format=3]
+
+[resource]
+resource_name = "trim"
+albedo_color = Color(0.06, 0.06, 0.065, 1)
+roughness = 0.85
diff --git a/client/assets/materials/van_paint.tres b/client/assets/materials/van_paint.tres
new file mode 100644
index 0000000..b132244
--- /dev/null
+++ b/client/assets/materials/van_paint.tres
@@ -0,0 +1,7 @@
+[gd_resource type="ORMMaterial3D" format=3]
+
+[resource]
+resource_name = "van_paint"
+albedo_color = Color(0.88, 0.89, 0.9, 1)
+metallic = 0.1
+roughness = 0.4
diff --git a/client/harness/material_audit.gd b/client/harness/material_audit.gd
index 7a96861..2caaff8 100644
--- a/client/harness/material_audit.gd
+++ b/client/harness/material_audit.gd
@@ -8,7 +8,7 @@ extends SceneTree
 ## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
 ## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
 ## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
-## normal_scale must be 1 (review A2 note 5). UNTEXTURED materials (equipment paint, L1) must be ORMMaterial3D with every
+## normal_scale must be 1 (review A2 note 5). UNTEXTURED materials (the R6 equipment roles: paint, van paint, trim, glass) must be ORMMaterial3D with every
 ## texture slot empty, roughness in 0..1 and triplanar off.
 ## `--control` plants single defects in memory and fails unless each one produces its own named finding.
 ## Exit 0 = all pass, 1 = a check failed, 2 = could not run.
@@ -17,7 +17,10 @@ const MATERIALS := {
 	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
 	"res://assets/materials/beige_wall.tres": "beige_wall_001",
 }
-const UNTEXTURED: Array[String] = ["res://assets/materials/equipment_paint.tres"]
+const UNTEXTURED: Array[String] = [
+	"res://assets/materials/equipment_paint.tres", "res://assets/materials/van_paint.tres",
+	"res://assets/materials/trim.tres", "res://assets/materials/glass.tres",
+]
 const MATERIAL_DIR := "res://assets/materials"
 const TEXTURE_DIR := "res://assets/textures/"
 const MANIFEST := TEXTURE_DIR + "textures-manifest.json"
diff --git a/client/harness/scene_audit.gd b/client/harness/scene_audit.gd
index e751556..3586dd4 100644
--- a/client/harness/scene_audit.gd
+++ b/client/harness/scene_audit.gd
@@ -11,9 +11,10 @@ extends SceneTree
 ##     the triangle count would miss it (review L1 round 3, finding 1);
 ##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
 ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
-##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
-##     attached material equals the file parsed from disk property by property, so a material that merely took over the
-##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
+##   - every kit surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), and every
+##     equipment surface the material for its role, read from the surface name in the .glb on disk (ROLE_MATERIALS, R6);
+##     nothing else, and the attached material equals the file parsed from disk property by property, so a material that
+##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
 ##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
 ##     note 3; equipment since R2);
 ##   - equipment is at real size: each placed equipment mesh, as Godot loaded it, is within the tolerance of the real
@@ -30,7 +31,8 @@ const UV_TOL := 0.002
 const REAL := "res://assets/equipment/real-dimensions.json"
 
 var fails: Array[String] = []
-## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
+## file name -> {sha256 of a surface's arrays: that surface's name (its role, R6)}, loaded from the audited .glb files
+## themselves (the reference).
 var _reference := {}
 ## Real class sizes of the equipment (R2), read once from REAL.
 var _real := {}
@@ -90,7 +92,6 @@ func audit(world: Node, label: String) -> int:
 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
 			continue
-		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
 		if RWHomeBase.KIND[file] == "equipment":
 			_check_size(mi.mesh, file, where)
 		if mi.mesh.get_surface_count() == 0:
@@ -98,14 +99,16 @@ func audit(world: Node, label: String) -> int:
 			continue
 		for s in mi.mesh.get_surface_count():
 			var mat := mi.get_surface_override_material(s)
-			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
+			var h := _arrays_hash(mi.mesh, s)
+			var want := _want(file, h)
+			if mat == null or not (RWHomeBase.MATERIALS.values() + RWHomeBase.ROLE_MATERIALS.values()).has(mat.resource_path):
 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
-			elif mat.resource_path != want:
+			elif want != "" and mat.resource_path != want:
 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
-			elif not _same_material(mat, _from_disk(want)):
-				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
+			elif not _same_material(mat, _from_disk(mat.resource_path)):
+				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, mat.resource_path])
 			var arrays := mi.mesh.surface_get_arrays(s)
-			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
+			if not (_reference.get(file, {}) as Dictionary).has(h):
 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
@@ -242,15 +245,24 @@ func _check_size(mesh: Mesh, file: String, where: String) -> void:
 func _load_reference() -> void:
 	for file in RWHomeBase.KIND:
 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
-		var hashes: Array = []
+		var hashes := {}
 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
 			for s in mi.mesh.get_surface_count():
-				hashes.append(_arrays_hash(mi.mesh, s))
+				hashes[_arrays_hash(mi.mesh, s)] = mi.mesh.surface_get_name(s)
 		piece.free()
 		_reference[file] = hashes
 
 
+## The material a surface must carry: a kit piece takes its kind's material; an equipment surface takes the material for
+## the role its geometry has in the file on disk (R6). "" means the geometry is not in the file (the geometry check fails).
+func _want(file: String, h: String) -> String:
+	if RWHomeBase.KIND[file] != "equipment":
+		return RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
+	var role: String = (_reference.get(file, {}) as Dictionary).get(h, "")
+	return RWHomeBase.ROLE_MATERIALS.get(role, "")
+
+
 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
 ## (review L1 round 3, note 6).
 static func _arrays_hash(mesh: Mesh, s: int) -> String:
@@ -329,6 +341,15 @@ func _first(world: Node, file: String) -> MeshInstance3D:
 	return null
 
 
+## The index of the surface whose name in the .glb is `role` (R6). A missing role is itself a finding.
+func _surface_with_role(mi: MeshInstance3D, file: String, role: String) -> int:
+	for s in mi.mesh.get_surface_count():
+		if mi.mesh.surface_get_name(s) == role:
+			return s
+	_fail("control setup: %s has no surface named %s" % [file, role])
+	return 0
+
+
 func _controls(scene: RWHomeBase) -> void:
 	var w := scene.build_world()
 	var before := fails.size()
@@ -500,6 +521,17 @@ func _controls(scene: RWHomeBase) -> void:
 	_control("equipment at half size with metre UVs", w, "is not within")
 	dh_real.take_over_path(dh_path)
 
+	# R6: each equipment surface takes the material for its role; an audited material on the wrong role is refused.
+	w = scene.build_world()
+	var dh_body := _first(w, "dehumidifier.glb")
+	dh_body.set_surface_override_material(_surface_with_role(dh_body, "dehumidifier.glb", "trim"), load(RWHomeBase.ROLE_MATERIALS["paint"]))
+	_control("dehumidifier trim painted with body paint", w, "has the wrong material")
+
+	w = scene.build_world()
+	var van_body := _first(w, "van.glb")
+	van_body.set_surface_override_material(_surface_with_role(van_body, "van.glb", "glass"), load(RWHomeBase.ROLE_MATERIALS["trim"]))
+	_control("van glass painted as trim", w, "has the wrong material")
+
 	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
 	w = scene.build_world()
 	var van := _first(w, "van.glb")
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index 1fa4b70..1184cff 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -11,6 +11,13 @@ const MATERIALS := {
 	"wall": "res://assets/materials/beige_wall.tres",
 	"equipment": "res://assets/materials/equipment_paint.tres",
 }
+## R6: an equipment surface takes the material for its role. tools/build_equipment.py names each surface after its role.
+const ROLE_MATERIALS := {
+	"paint": "res://assets/materials/equipment_paint.tres",
+	"white_paint": "res://assets/materials/van_paint.tres",
+	"trim": "res://assets/materials/trim.tres",
+	"glass": "res://assets/materials/glass.tres",
+}
 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
 const KIND := {
 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
@@ -164,16 +171,26 @@ func build_world() -> Node3D:
 	return world
 
 
-## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
+## One kit or equipment piece at (x, z) on the floor. A kit surface takes the audited material for its kind; an
+## equipment surface takes the audited material for its role (R6).
 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 	piece.position = Vector3(x, 0, z)
 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
+	var is_equipment: bool = KIND[file] == "equipment"
 	var mat: Material = load(MATERIALS[KIND[file]])
 	for mi in _meshes(piece, []):
 		for i in mi.mesh.get_surface_count():
-			mi.set_surface_override_material(i, mat)
+			if is_equipment:
+				var role: String = mi.mesh.surface_get_name(i)
+				var path: String = ROLE_MATERIALS.get(role, "")
+				if path == "":
+					push_error("%s surface %d has unknown role '%s'; surface skipped" % [file, i, role])
+					continue
+				mi.set_surface_override_material(i, load(path))
+			else:
+				mi.set_surface_override_material(i, mat)
 	return piece
 
 
diff --git a/tools/check_kit.py b/tools/check_kit.py
index 3245eda..39ce224 100644
--- a/tools/check_kit.py
+++ b/tools/check_kit.py
@@ -21,6 +21,8 @@ For every .glb under client/assets/kit and client/assets/equipment:
     BIN chunk (no uri) and no longer than it; every buffer view on that buffer and inside it; every accessor inside its
     buffer view. Anything else is refused, so the checker always reads the bytes that are drawn (review R2 round 3,
     finding 1: a second buffer embedded as a data URI).
+  - equipment only (R6): every primitive names its role through its glTF material, the name is one of ROLES (the keys
+    of home_base.gd ROLE_MATERIALS), no role is on more than one primitive, and a piece has at least two roles.
 The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
 instantiates the kit yet; a scene check belongs to L1).
 
@@ -29,7 +31,7 @@ a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap
 an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs, a sparse override that
 halves the piece, a declared extension, an inward shell touching the piece at one vertex, an unused full-size mesh beside
 a drawn half-size one, a second buffer as a data URI holding half-size data, an accessor reaching outside its buffer
-view) and fails unless every control is caught.
+view, a material named for no role, every primitive on one role) and fails unless every control is caught.
 """
 import hashlib
 import json
@@ -48,6 +50,7 @@ REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json
 COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
 WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
 WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
+ROLES = ("paint", "white_paint", "trim", "glass")  # home_base.gd ROLE_MATERIALS keys (R6)
 
 
 def glb_json(path_or_bytes):
@@ -242,6 +245,25 @@ def equipment_geometry(f, doc, binary, real):
     return problems
 
 
+def equipment_roles(f, doc):
+    """R6: each primitive's material name is its role; the scene paints the surface with that role's material."""
+    problems, seen = [], []
+    names = [m.get("name", "") for m in doc.get("materials", [])]
+    for mi, mesh in enumerate(doc.get("meshes", [])):
+        for pi, pr in enumerate(mesh.get("primitives", [])):
+            i = pr.get("material")
+            role = names[i] if isinstance(i, int) and 0 <= i < len(names) else None
+            if role not in ROLES:
+                problems.append(f"equipment/{f}: mesh {mi} primitive {pi} has unknown role {role!r} (expected one of {', '.join(ROLES)})")
+            elif role in seen:
+                problems.append(f"equipment/{f}: role {role} is on more than one primitive")
+            else:
+                seen.append(role)
+    if len(seen) < 2:
+        problems.append(f"equipment/{f}: only one role ({', '.join(seen) or 'none'}); a piece needs at least two")
+    return problems
+
+
 def check_set(name, files, manifest, need_uv, real=None):
     """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
     problems, derived = [], 0
@@ -276,6 +298,7 @@ def check_set(name, files, manifest, need_uv, real=None):
                 problems += equipment_geometry(f, doc, glb_bin(raw), real)
             except Exception as ex:
                 problems.append(f"{name}/{f}: geometry unreadable ({ex})")
+            problems += equipment_roles(f, doc)
     return problems, derived
 
 
@@ -483,7 +506,17 @@ def equipment_controls(eq_files, eq_manifest, real):
         a = doc["accessors"][pr["attributes"]["POSITION"]]
         a["byteOffset"] = a.get("byteOffset", 0) + doc["bufferViews"][a["bufferView"]]["byteLength"]
 
+    def chrome_role(doc, _b):
+        doc["materials"][0]["name"] = "chrome"
+
+    def one_role(doc, _b):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                pr["material"] = 0
+
     cases = [
+        ("material named for no role", chrome_role, "unknown role"),
+        ("every primitive on one role", one_role, "only one role"),
         ("second buffer as a data URI with half-size data", data_uri_half, "exactly one buffer"),
         ("accessor reaching outside its buffer view", accessor_outside_view, "outside its buffer view"),
         ("unused full-size mesh beside a drawn half-size one", unused_full_size, "is not drawn by the scene"),
diff --git a/tools/run_harness.py b/tools/run_harness.py
index 4631764..dcdbbe0 100644
--- a/tools/run_harness.py
+++ b/tools/run_harness.py
@@ -22,7 +22,9 @@ CLIENT = os.path.join(ROOT, "client")
 # Node installer put things (USERPROFILE survives the gate's environment filter).
 GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""),
                                                         "AppData", "Local", "Microsoft", "WinGet", "Links", "godot_console.exe")
-NODE_DIR = "C:/Program Files/nodejs"
+# The Node installer's folder, or the link nvm-windows keeps pointing at its active version.
+NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
+                "C:/Program Files/nodejs")
 GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"
 
 
M	.claude/done/ACTIVE.json
A	.claude/done/work/w_7711e1b7e40f/contract.json
A	.claude/done/work/w_7711e1b7e40f/lock.json
A	.claude/done/work/w_798795f7f981/contract.json
A	.claude/done/work/w_798795f7f981/lock.json
A	.claude/done/work/w_8abf17893a64/contract.json
A	.claude/done/work/w_8abf17893a64/lock.json
M	client/assets/equipment/air_mover.glb
M	client/assets/equipment/dehumidifier.glb
M	client/assets/equipment/equipment-manifest.json
M	client/assets/equipment/moisture_meter.glb
M	client/assets/equipment/van.glb
A	client/assets/materials/glass.tres
A	client/assets/materials/trim.tres
A	client/assets/materials/van_paint.tres
M	client/harness/material_audit.gd
M	client/harness/scene_audit.gd
M	client/levels/l1_home_base/home_base.gd
A	docs/checks/R6-REVIEW-PROMPT.md
A	docs/session-handoffs/handoff-20261018-1700.md
A	receipts/R6/checkpoints/dispatch.png
A	receipts/R6/checkpoints/drying-storage.png
A	receipts/R6/checkpoints/equipment-bay.png
A	receipts/R6/checkpoints/equipment-close.png
A	receipts/R6/checkpoints/office.png
A	receipts/R6/checkpoints/storage-close.png
A	receipts/R6/checkpoints/vehicle-area.png
A	receipts/R6/checkpoints/wide.png
A	receipts/R6/client-output.txt
A	receipts/R6/l1-photo.record.json
A	receipts/R6/l1-photo.service-evidence.json
A	receipts/R6/level-run.json
A	receipts/check-report/codex.md
A	receipts/gate-receipts/check-report-acd40cb.json
A	receipts/gate-receipts/full-history-395c73b.json
M	receipts/phase4/bench-selftest.json
M	receipts/phase4/control/run-harness.json
M	receipts/phase4/export-check.json
M	receipts/phase4/phase4-check.json
M	receipts/phase4/phase4-check.txt
M	receipts/phase4/run-harness.json
A	receipts/push-full-history/codex.md
M	tools/build_equipment.py
M	tools/check_kit.py
M	tools/run_harness.py
{
  "schema": "done/1",
  "work_id": "w_798795f7f981",
  "version": 1,
  "supersedes": null,
  "goal": "R6 on rw/r6-wip. Replaces w_8abf17893a64 (v14), whose lock is bound to main@ and does not authorise rw/r6-wip. Goal and the 9 criteria C1-C9 are copied verbatim from v14. v14 goal: R6 surfaces by role on the L1 equipment (docs/REALISM-GROWTH-PLAN.md, R5 review note 8: the van is all yellow, tyres and windows included): tools/build_equipment.py gives every part a role (paint, white_paint, trim, glass) as its Blender material, so each .glb has one primitive per role; three new untextured audited materials (trim, glass, van paint); home_base.gd paints each surface by its role; the van gets white paint, black tyres and bumpers, and glass side windows and windscreen. Sizes and placements unchanged; triangle counts unchanged except the van's new windscreen panel (12 triangles). No download, no spend.",
  "created_at_utc": "2026-10-18T09:28:49Z",
  "identity_key": "rw/r6-wip@C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\.git",
  "baseline_observed": {
    "head": "d1f1707be19350a9403a09c1090f4169540060c2",
    "branch": "rw/r6-wip",
    "dirty_count": 1
  },
  "criteria": [
    {
      "id": "C1",
      "text": "Service worktree D:/ug-wt-rw-service: vitest for restoration-world passes (scenario incl. create-business accept/refuse with reason, service owner-role check and attempt-log reason, schema parity) and the strict type check passes",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/service_check.py",
      "timeout": 600
    },
    {
      "id": "C2",
      "text": "client/core/rw_types.gd equals a fresh generation from world.schema.json byte for byte (business, homeBase, country, currency, area and address-reason enums included)",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_types.py",
      "timeout": 300
    },
    {
      "id": "C3",
      "text": "Headless Godot 4.7.2 material audit: every material under res://assets/materials audited (textured kit materials bound to canonical textures, 1024 px, uv1_scale = 1 / physical size, normal_scale 1, tiling on; untextured equipment paint has empty slots); single-defect controls each raise their own finding R6: the untextured list holds equipment paint, van paint, trim and glass; each passes the untextured checks.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/material_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C4",
      "text": "Headless Godot 4.7.2 scene audit of the home base: every MeshInstance3D comes from an audited kit or equipment .glb (no primitive placeholder meshes), every surface carries the audited material for its kind, kit and equipment surfaces carry metre UVs (every triangle edge as long in UV as in metres), on-screen triangle total under 150000, five area labels present; single-defect controls each raise their own finding R5 (review R5 round 1): on the built scene a van is drawn with its drawn outline inside the vehicle area floor, and at least 40 apron floor slabs are drawn outside the five areas; controls (van not drawn, apron not drawn, van front past the vehicle area) are each caught. R6: an equipment surface's material comes from its role, read from the audited file's surface of the same geometry hash (not from the instance), so a trim surface painted with body paint, or glass painted as trim, fails; controls for both are caught.",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/scene_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C5",
      "text": "Filmed L1 run against the isolated test service: run file l1-home-base.json with 4 actions and the ACC-1a..NEG-1 assertions is ACCEPTED by check_completion against the service attempt log; run.avi has frames; checkpoint PNGs wide, office, equipment-bay exist and are not blank; the HUD display snapshot equals the service state at every checkpoint; controls (altered display, missing PNG, blank PNG) are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-home-base.json --out %TEMP%\\rw-l1-verify",
      "timeout": 900
    },
    {
      "id": "C6",
      "text": "Headless Godot 4.7.2 look audit of the home base environment and sun (R1): sky background with a PhysicalSkyMaterial, ambient and reflected light from the sky, filmic tone map, SSAO, SDFGI, glow and fog on with fog density at most 0.01, sun shadows on with angular distance above 0 (soft shadows); one control per setting turns it off or changes it and each raises its own finding",
      "recipe": "\"C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe\" --headless --path client --script res://harness/look_audit.gd -- --control",
      "timeout": 600
    },
    {
      "id": "C7",
      "text": "Mesh inventory (R2): every kit and equipment .glb is in its manifest with matching sha256 and triangle count derived from the file; kit and equipment primitives carry UVs; each equipment piece's size, read from the GLB position bounds, is within 10 percent of its recorded real class dimensions on every axis; every closed part of every equipment piece has its faces pointing outward (positive signed volume); controls (unlisted file, wrong hash, wrong triangle count, missing UVs, equipment swap, piece at half scale, inside-out part, equipment without UVs) are each caught R6: every equipment primitive's material is one of paint, white_paint, trim, glass, and each piece has at least two roles; controls (an unknown role, a piece with one role) each fail.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_kit.py --control",
      "timeout": 300
    },
    {
      "id": "C8",
      "text": "Filmed R4 photo run against the isolated test service: run file l1-photo.json creates the fictional business and is ACCEPTED by check_completion against the service attempt log; one checkpoint frame per named view (wide, office, dispatch, equipment-bay, drying-storage, vehicle-area, equipment-close, storage-close) exists at 1920x1080 and is not blank; every film frame decodes; the display snapshot equals the service state at every checkpoint; the film controls are each rejected",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/run_level.py client/harness/runs/l1-photo.json --out %TEMP%/rw-r4-verify",
      "timeout": 600
    },
    {
      "id": "C9",
      "text": "The van is registered where the checkers read it: equipment-manifest.json lists van.glb, the file is on disk, and real-dimensions.json records its class size [1.950, 2.280, 5.915] m with a source. Checked by tools/check_r5.py (exit 1 on any gap; --control: four altered copies each fail). Placement is C4.",
      "recipe": "\"C:/Program Files/Python311/python.exe\" tools/check_r5.py",
      "timeout": 60
    }
  ]
}

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/harness/scene_audit.gd' | ForEach-Object { "'$n++; if ($n -le 145 -or ($n -ge 265 -and $n -le 340)) { '"'{0,4} {1}' -f "'$n,$_ } }; $n=0; Get-Content -LiteralPath '"'client/harness/material_audit.gd' | ForEach-Object { "'$n++; if ($n -le 210 -or $n -ge 300) { '"'{0,4} {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 371ms:
   1 extends SceneTree
   2 ## Scene audit for the L1 home base (UNI-2953). Run:
   3 ##   <godot console exe> --headless --path client --script res://harness/scene_audit.gd [-- --control]
   4 ## Walks the geometry RWHomeBase.build_world() produces (no service, no scene tree needed) and checks every mesh:
   5 ##   - it comes from an audited kit or equipment .glb (a primitive or any other mesh is a placeholder and fails, ACC-1b), and its
   6 ##     geometry is byte-identical to a surface of that file loaded from disk, so a mesh that merely carries an audited resource
   7 ##     path is still a placeholder (review L1 round 1, finding 3);
   8 ##   - nothing else renders in its place: no material_override or material_overlay on the instance (round 1, finding 2);
   9 ##   - nothing else renders at all: any VisualInstance3D in the world other than a MeshInstance3D or a Label3D (CSG shapes,
  10 ##     MultiMesh instances, particles, sprites, decals) fails, because the audit cannot read its geometry or material and
  11 ##     the triangle count would miss it (review L1 round 3, finding 1);
  12 ##   - the instance is not scaled, so metre UVs stay metres on screen (round 1, note 12);
  13 ##   - it has geometry (a .glb whose binary chunk was lost has none; review A2 note 4);
  14 ##   - every kit surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), and every
  15 ##     equipment surface the material for its role, read from the surface name in the .glb on disk (ROLE_MATERIALS, R6);
  16 ##     nothing else, and the attached material equals the file parsed from disk property by property, so a material that
  17 ##     merely took over the audited path (take_over_path) is refused (review L1 round 2, finding 1);
  18 ##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
  19 ##     note 3; equipment since R2);
  20 ##   - equipment is at real size: each placed equipment mesh, as Godot loaded it, is within the tolerance of the real
  21 ##     class size in assets/equipment/real-dimensions.json on every axis (R2; a second reader beside check_kit.py);
  22 ##   - the five area anchors and their labels exist;
  23 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
  24 ##     Phase 5 inventory totals deferred to L1.
  25 ## `--control` plants single defects and fails unless each raises its own named finding.
  26 ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
  27 
  28 const SCENE := "res://levels/l1_home_base/home_base.tscn"
  29 const BUDGET := 150000
  30 const UV_TOL := 0.002
  31 const REAL := "res://assets/equipment/real-dimensions.json"
  32 
  33 var fails: Array[String] = []
  34 ## file name -> {sha256 of a surface's arrays: that surface's name (its role, R6)}, loaded from the audited .glb files
  35 ## themselves (the reference).
  36 var _reference := {}
  37 ## Real class sizes of the equipment (R2), read once from REAL.
  38 var _real := {}
  39 ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
  40 var _disk := {}
  41 
  42 
  43 func _fail(msg: String) -> void:
  44 	fails.append(msg)
  45 	printerr("FAIL: ", msg)
  46 
  47 
  48 func _init() -> void:
  49 	if not ResourceLoader.exists(SCENE):
  50 		printerr("scene missing: ", SCENE)
  51 		quit(2)
  52 		return
  53 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
  54 	_load_reference()
  55 	var world := scene.build_world()
  56 	var triangles := audit(world, "home base")
  57 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
  58 	world.free()
  59 	if "--control" in OS.get_cmdline_user_args():
  60 		_controls(scene)
  61 	scene.free()
  62 	if fails.is_empty():
  63 		print("SCENE AUDIT: PASS")
  64 		quit(0)
  65 	else:
  66 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
  67 		quit(1)
  68 
  69 
  70 ## Audits one built world. Returns the on-screen triangle total.
  71 func audit(world: Node, label: String) -> int:
  72 	var total := 0
  73 	var meshes: Array = RWHomeBase._meshes(world, [])
  74 	if meshes.is_empty():
  75 		_fail("%s: no meshes" % label)
  76 	for node: Node in _visuals(world, []):
  77 		if not (node is MeshInstance3D or node is Label3D):
  78 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
  79 	for mi: MeshInstance3D in meshes:
  80 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
  81 		if mi.mesh == null:
  82 			_fail("%s: no mesh" % where)
  83 			continue
  84 		if mi.material_override != null or mi.material_overlay != null:
  85 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
  86 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
  87 		var scale := _world_basis(mi, world).get_scale()
  88 		if not scale.is_equal_approx(Vector3.ONE):
  89 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
  90 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
  91 		var file := src.get_file()
  92 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
  93 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
  94 			continue
  95 		if RWHomeBase.KIND[file] == "equipment":
  96 			_check_size(mi.mesh, file, where)
  97 		if mi.mesh.get_surface_count() == 0:
  98 			_fail("%s: %s has no geometry" % [where, file])
  99 			continue
 100 		for s in mi.mesh.get_surface_count():
 101 			var mat := mi.get_surface_override_material(s)
 102 			var h := _arrays_hash(mi.mesh, s)
 103 			var want := _want(file, h)
 104 			if mat == null or not (RWHomeBase.MATERIALS.values() + RWHomeBase.ROLE_MATERIALS.values()).has(mat.resource_path):
 105 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
 106 			elif want != "" and mat.resource_path != want:
 107 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
 108 			elif not _same_material(mat, _from_disk(mat.resource_path)):
 109 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, mat.resource_path])
 110 			var arrays := mi.mesh.surface_get_arrays(s)
 111 			if not (_reference.get(file, {}) as Dictionary).has(h):
 112 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
 113 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
 114 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
 115 			if verts.is_empty():
 116 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 117 				continue
 118 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
 119 			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 120 	_check_yard(meshes, label)
 121 	for id in RWTypes.AREAID_ALL:
 122 		if world.find_child("area_" + id, true, false) == null:
 123 			_fail("%s: area %s missing" % [label, id])
 124 		if world.find_child("label_" + id, true, false) == null:
 125 			_fail("%s: label for area %s missing" % [label, id])
 126 	if total >= BUDGET:
 127 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
 128 	return total
 129 
 130 
 131 ## R5, on the built scene (review R5 rounds 1 and 2): only meshes that are visible through every parent count as drawn.
 132 ## Every vehicle-area floor cell is drawn; a van is drawn and its drawn outline (mesh bounds through every parent
 133 ## transform) lies inside the vehicle area's floor; at least APRON_MIN distinct cells outside the five areas carry a
 134 ## drawn floor slab (slabs stacked on one cell count once).
 135 const APRON_MIN := 40
 136 ## Cull mask of every camera the client makes: no client code changes cull_mask, so it is Godot's default (all 20 layers).
 137 ## The controls check that a new Camera3D still has this mask.
 138 const CAMERA_MASK := 0xFFFFF
 139 
 140 
 141 func _check_yard(meshes: Array, label: String) -> void:
 142 	var lo := Vector2(INF, INF)
 143 	var hi := Vector2(-INF, -INF)
 144 	var taken := {}
 145 	for id in RWHomeBase.AREAS:
 265 
 266 ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
 267 ## (review L1 round 3, note 6).
 268 static func _arrays_hash(mesh: Mesh, s: int) -> String:
 269 	var ctx := HashingContext.new()
 270 	ctx.start(HashingContext.HASH_SHA256)
 271 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
 272 	return ctx.finish().hex_encode()
 273 
 274 
 275 ## Every node that draws, whatever its class.
 276 static func _visuals(node: Node, out: Array) -> Array:
 277 	if node is VisualInstance3D:
 278 		out.append(node)
 279 	for child in node.get_children():
 280 		_visuals(child, out)
 281 	return out
 282 
 283 
 284 ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
 285 func _from_disk(path: String) -> Material:
 286 	if not _disk.has(path):
 287 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
 288 	return _disk[path]
 289 
 290 
 291 ## Same class and every stored property equal (resources compared by their path).
 292 static func _same_material(a: Material, b: Material) -> bool:
 293 	if a == null or b == null or a.get_class() != b.get_class():
 294 		return false
 295 	for prop in b.get_property_list():
 296 		var name: String = prop.name
 297 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
 298 			continue
 299 		if _comparable(a.get(name)) != _comparable(b.get(name)):
 300 			return false
 301 	return true
 302 
 303 
 304 static func _comparable(v: Variant) -> Variant:
 305 	if v is Resource:
 306 		return (v as Resource).resource_path
 307 	return v
 308 
 309 
 310 ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
 311 ## scene tree, so this walks the parents by hand.
 312 static func _world_basis(node: Node3D, _world: Node) -> Basis:
 313 	var basis := node.transform.basis
 314 	var p := node.get_parent()
 315 	while p != null:
 316 		if p is Node3D:
 317 			basis = (p as Node3D).transform.basis * basis
 318 		p = p.get_parent()
 319 	return basis
 320 
 321 
 322 func _control(label: String, world: Node, needle: String) -> void:
 323 	var before := fails.size()
 324 	audit(world, "<control: %s>" % label)
 325 	var found := false
 326 	for i in range(before, fails.size()):
 327 		if fails[i].contains(needle):
 328 			found = true
 329 	fails.resize(before)
 330 	world.free()
 331 	if found:
 332 		print("control %s: caught" % label)
 333 	else:
 334 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 335 
 336 
 337 func _first(world: Node, file: String) -> MeshInstance3D:
 338 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
 339 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
 340 			return mi
   1 extends SceneTree
   2 ## Semantic material audit (Phase 5, UNI-2952). Run:
   3 ##   <godot console exe> --headless --path client --script res://harness/material_audit.gd [-- --control]
   4 ## Inventory: every .tres under res://assets/materials must be in MATERIALS and vice versa.
   5 ## For each material: it is an ORMMaterial3D; each slot holds the texture at the canonical path
   6 ## res://assets/textures/<asset>_<suffix>_1k.jpg whose manifest entry has that asset AND that map (albedo = Diffuse,
   7 ## ORM = arm, normal = nor_gl); the image is 1024x1024; uv1_scale = 1 / physical size (kit UVs are in metres);
   8 ## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
   9 ## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
  10 ## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
  11 ## normal_scale must be 1 (review A2 note 5). UNTEXTURED materials (the R6 equipment roles: paint, van paint, trim, glass) must be ORMMaterial3D with every
  12 ## texture slot empty, roughness in 0..1 and triplanar off.
  13 ## `--control` plants single defects in memory and fails unless each one produces its own named finding.
  14 ## Exit 0 = all pass, 1 = a check failed, 2 = could not run.
  15 
  16 const MATERIALS := {
  17 	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
  18 	"res://assets/materials/beige_wall.tres": "beige_wall_001",
  19 }
  20 const UNTEXTURED: Array[String] = [
  21 	"res://assets/materials/equipment_paint.tres", "res://assets/materials/van_paint.tres",
  22 	"res://assets/materials/trim.tres", "res://assets/materials/glass.tres",
  23 ]
  24 const MATERIAL_DIR := "res://assets/materials"
  25 const TEXTURE_DIR := "res://assets/textures/"
  26 const MANIFEST := TEXTURE_DIR + "textures-manifest.json"
  27 const EXPECTED_PX := 1024
  28 const SLOTS := {"albedo": ["Diffuse", "diff"], "orm": ["arm", "arm"], "normal": ["nor_gl", "nor_gl"]}
  29 const IMPORT_PARAMS := {
  30 	"process/channel_remap/red": 0, "process/channel_remap/green": 1, "process/channel_remap/blue": 2,
  31 	"process/channel_remap/alpha": 3, "process/normal_map_invert_y": false, "roughness/src_normal": "",
  32 	"process/size_limit": 0, "mipmaps/generate": true, "compress/mode": 2,
  33 }
  34 
  35 var fails: Array[String] = []
  36 var logged := {}
  37 var parsed := {}
  38 
  39 
  40 func _fail(msg: String) -> void:
  41 	fails.append(msg)
  42 	printerr("FAIL: ", msg)
  43 
  44 
  45 func _check_texture(mat_name: String, slot: String, tex: Texture2D, asset: String) -> void:
  46 	var want_map: String = SLOTS[slot][0]
  47 	var want_path: String = TEXTURE_DIR + asset + "_" + SLOTS[slot][1] + "_1k.jpg"
  48 	if tex == null:
  49 		_fail("%s: %s slot is empty" % [mat_name, slot])
  50 		return
  51 	if tex.resource_path != want_path:
  52 		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, tex.resource_path, want_path])
  53 		return
  54 	var file := want_path.get_file()
  55 	if not logged.has(file):
  56 		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
  57 		return
  58 	var entry: Dictionary = logged[file]
  59 	if entry.get("asset", "") != asset or entry.get("map", "") != want_map:
  60 		_fail("%s: %s manifest entry is asset %s map %s, expected %s %s" % [mat_name, slot, entry.get("asset"), entry.get("map"), asset, want_map])
  61 	var img := tex.get_image()
  62 	if img == null:
  63 		_fail("%s: %s image could not be read" % [mat_name, slot])
  64 	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
  65 		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])
  66 	_check_import(mat_name, slot, want_path)
  67 
  68 
  69 func _check_import(mat_name: String, slot: String, path: String) -> void:
  70 	var cfg := ConfigFile.new()
  71 	if cfg.load(path + ".import") != OK:
  72 		_fail("%s: %s has no readable .import file" % [mat_name, slot])
  73 		return
  74 	_check_import_cfg(mat_name, slot, path, cfg)
  75 
  76 
  77 func _check_import_cfg(mat_name: String, slot: String, path: String, cfg: ConfigFile) -> void:
  78 	if cfg.get_value("deps", "source_file", "") != path:
  79 		_fail("%s: %s .import source_file is %s" % [mat_name, slot, cfg.get_value("deps", "source_file", "")])
  80 	for key in IMPORT_PARAMS:
  81 		var got = cfg.get_value("params", key, null)
  82 		if got != IMPORT_PARAMS[key]:
  83 			_fail("%s: %s import %s is %s, expected %s" % [mat_name, slot, key, str(got), str(IMPORT_PARAMS[key])])
  84 
  85 
  86 func _audit(path: String, mat, asset: String) -> void:
  87 	if not (mat is ORMMaterial3D):
  88 		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
  89 		return
  90 	var m: ORMMaterial3D = mat
  91 	_check_texture(path, "albedo", m.albedo_texture, asset)
  92 	_check_texture(path, "orm", m.orm_texture, asset)
  93 	if not m.normal_enabled:
  94 		_fail("%s: normal mapping disabled" % path)
  95 	_check_texture(path, "normal", m.normal_texture, asset)
  96 	var size_m := 0.0
  97 	for e in parsed["files"]:
  98 		if e["asset"] == asset:
  99 			size_m = float(e["physical_size_m"])
 100 	if size_m <= 0.0:
 101 		_fail("%s: no physical_size_m logged for %s" % [path, asset])
 102 	else:
 103 		var want := 1.0 / size_m
 104 		for i in 3:
 105 			if abs(m.uv1_scale[i] - want) > 0.001:
 106 				_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
 107 	if m.uv1_triplanar:
 108 		_fail("%s: triplanar on; kit UVs are authored in metres" % path)
 109 	if m.texture_repeat == false:
 110 		_fail("%s: texture_repeat off; tiling disabled" % path)
 111 	if absf(m.normal_scale - 1.0) > 0.001:
 112 		_fail("%s: normal_scale %f, expected 1 (the publisher's normal map as shipped)" % [path, m.normal_scale])
 113 	print("checked ", path)
 114 
 115 
 116 func _audit_untextured(path: String, mat) -> void:
 117 	if not (mat is ORMMaterial3D):
 118 		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
 119 		return
 120 	var m: ORMMaterial3D = mat
 121 	for slot in BaseMaterial3D.TEXTURE_MAX:  # every slot, not three named ones (review L1 round 1, note 14)
 122 		if m.get_texture(slot) != null:
 123 			_fail("%s: untextured material has a texture in its slot %d" % [path, slot])
 124 	if m.roughness < 0.0 or m.roughness > 1.0:
 125 		_fail("%s: roughness %f outside 0..1" % [path, m.roughness])
 126 	if m.uv1_triplanar:
 127 		_fail("%s: triplanar on" % path)
 128 	print("checked ", path, " (untextured)")
 129 
 130 
 131 func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String) -> void:
 132 	var before := fails.size()
 133 	_audit("<control: %s>" % label, mat, asset)
 134 	var found := false
 135 	for i in range(before, fails.size()):
 136 		if fails[i].contains(needle):
 137 			found = true
 138 	fails.resize(before)
 139 	if found:
 140 		print("control %s: caught" % label)
 141 	else:
 142 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 143 
 144 
 145 func _good(asset: String) -> ORMMaterial3D:
 146 	var m := ORMMaterial3D.new()
 147 	m.albedo_texture = load(TEXTURE_DIR + asset + "_diff_1k.jpg")
 148 	m.orm_texture = load(TEXTURE_DIR + asset + "_arm_1k.jpg")
 149 	m.normal_enabled = true
 150 	m.normal_texture = load(TEXTURE_DIR + asset + "_nor_gl_1k.jpg")
 151 	m.uv1_scale = Vector3.ONE / 3.0
 152 	return m
 153 
 154 
 155 func _init() -> void:
 156 	if not FileAccess.file_exists(MANIFEST):
 157 		printerr("manifest missing: ", MANIFEST)
 158 		quit(2)
 159 		return
 160 	var p = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
 161 	if typeof(p) != TYPE_DICTIONARY or not p.has("files"):
 162 		printerr("manifest unreadable")
 163 		quit(2)
 164 		return
 165 	parsed = p
 166 	for e in parsed["files"]:
 167 		logged[e["file"]] = e
 168 	# inventory: discovered materials must equal the audited set
 169 	var found := {}
 170 	for f in DirAccess.get_files_at(MATERIAL_DIR):
 171 		if f.ends_with(".tres"):
 172 			found[MATERIAL_DIR + "/" + f] = true
 173 	for path in found:
 174 		if not (MATERIALS.has(path) or UNTEXTURED.has(path)):
 175 			_fail("%s: material on disk but not audited (add it to MATERIALS or UNTEXTURED)" % path)
 176 	for path in MATERIALS.keys() + UNTEXTURED:
 177 		if not found.has(path):
 178 			_fail("%s: audited material missing on disk" % path)
 179 	for path in MATERIALS:
 180 		var mat = load(path)
 181 		if mat == null:
 182 			_fail("%s: did not load" % path)
 183 			continue
 184 		_audit(path, mat, MATERIALS[path])
 185 	for path in UNTEXTURED:
 186 		var mat = load(path)
 187 		if mat == null:
 188 			_fail("%s: did not load" % path)
 189 			continue
 190 		_audit_untextured(path, mat)
 191 	if "--control" in OS.get_cmdline_user_args():
 192 		var a := "beige_wall_001"
 193 		var g := _good(a)
 194 		var before := fails.size()
 195 		_audit("<control: good in-memory material>", g, a)
 196 		if fails.size() != before:
 197 			_fail("control baseline: a correct in-memory material produced findings")
 198 		var c := _good(a); c.albedo_texture = c.orm_texture
 199 		_control("ARM map in the albedo slot", c, a, "albedo slot holds")
 200 		c = _good(a); c.normal_enabled = false
 201 		_control("normal mapping off", c, a, "normal mapping disabled")
 202 		c = _good(a); c.normal_texture = load(TEXTURE_DIR + "anti_slip_concrete_nor_gl_1k.jpg")
 203 		_control("normal map from another asset", c, a, "normal slot holds")
 204 		c = _good(a); c.uv1_scale = Vector3.ONE
 205 		_control("wrong UV scale", c, a, "uv1_scale")
 206 		c = _good(a); c.uv1_triplanar = true
 207 		_control("triplanar on", c, a, "triplanar")
 208 		c = _good(a); c.texture_repeat = false
 209 		_control("tiling off", c, a, "texture_repeat off")
 210 		c = _good(a); c.orm_texture = null

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_kit.py --control' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file \""'$env:TEMP/r6-review-scene.log" --script res://harness/scene_audit.gd -- --control' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file \""'$env:TEMP/r6-review-material.log" --script res://harness/material_audit.gd -- --control' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 517ms:
MESHES: 9 files, 1956 triangles derived from the files (inventory ceiling 150000)
control unlisted file: caught
control wrong hash: caught
control wrong triangle count: caught
control missing UVs: caught
control equipment swap: caught
control material named for no role: caught
control every primitive on one role: caught
control second buffer as a data URI with half-size data: caught
control accessor reaching outside its buffer view: caught
control unused full-size mesh beside a drawn half-size one: caught
control sparse override halving the piece: caught
control declared glTF extension: caught
control inward shell touching the piece at one vertex: caught
control equipment piece at half scale: caught
control inside-out equipment piece: caught
control one flipped face: caught
control normals pointing inward: caught
control equipment without UVs: caught
MESH CHECK: PASS

 succeeded in 657ms:
ERROR: Failed to open log file for writing: C:\Users/DISAST~1/AppData/Local/Temp/r6-review-material.log
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
checked res://assets/materials/equipment_paint.tres (untextured)
checked res://assets/materials/van_paint.tres (untextured)
checked res://assets/materials/trim.tres (untextured)
checked res://assets/materials/glass.tres (untextured)
checked <control: good in-memory material>
FAIL: <control: ARM map in the albedo slot>: albedo slot holds res://assets/textures/beige_wall_001_arm_1k.jpg, expected res://assets/textures/beige_wall_001_diff_1k.jpg
checked <control: ARM map in the albedo slot>
control ARM map in the albedo slot: caught
FAIL: <control: normal mapping off>: normal mapping disabled
checked <control: normal mapping off>
control normal mapping off: caught
FAIL: <control: normal map from another asset>: normal slot holds res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg, expected res://assets/textures/beige_wall_001_nor_gl_1k.jpg
checked <control: normal map from another asset>
control normal map from another asset: caught
FAIL: <control: wrong UV scale>: uv1_scale[0]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: wrong UV scale>: uv1_scale[1]=1.000000, expected 1/3.00 m = 0.333333
FAIL: <control: wrong UV scale>: uv1_scale[2]=1.000000, expected 1/3.00 m = 0.333333
checked <control: wrong UV scale>
control wrong UV scale: caught
FAIL: <control: triplanar on>: triplanar on; kit UVs are authored in metres
checked <control: triplanar on>
control triplanar on: caught
FAIL: <control: tiling off>: texture_repeat off; tiling disabled
checked <control: tiling off>
control tiling off: caught
FAIL: <control: empty ORM slot>: orm slot is empty
checked <control: empty ORM slot>
control empty ORM slot: caught
FAIL: <control: normal_scale 0>: normal_scale 0.000000, expected 1 (the publisher's normal map as shipped)
checked <control: normal_scale 0>
control normal_scale 0: caught
FAIL: <control: untextured material with a texture>: untextured material has a texture in its slot 0
checked <control: untextured material with a texture> (untextured)
control untextured material with a texture: caught
FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
control normal map Y inverted on import: caught
FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
control roughness channel remapped on import: caught
FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
control mipmaps off on import: caught
MATERIAL AUDIT: PASS (6 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 5009ms:
ERROR: Failed to open log file for writing: C:\Users/DISAST~1/AppData/Local/Temp/r6-review-scene.log
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

SCENE AUDIT: 104 meshes, 5440 triangles on screen (budget 150000)
FAIL: <control: placeholder cube>: @MeshInstance3D@290: mesh  is not from the audited kit or equipment files (placeholder?)
control placeholder cube: caught
FAIL: <control: CSG box in the world>: @CSGBox3D@387 renders with CSGBox3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control CSG box in the world: caught
FAIL: <control: MultiMesh of boxes in the world>: @MultiMeshInstance3D@484 renders with MultiMeshInstance3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control MultiMesh of boxes in the world: caught
FAIL: <control: audited floor arrays drawn as lines>: @MeshInstance3D@581: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
control audited floor arrays drawn as lines: caught
FAIL: <control: floor with the wall material>: floor_2x2: floor_2x2.glb surface 0 has the wrong material res://assets/materials/beige_wall.tres, expected res://assets/materials/concrete_floor.tres
control floor with the wall material: caught
FAIL: <control: unaudited material on a wall>: wall_2: wall_2.glb surface 0 material  is not an audited material
control unaudited material on a wall: caught
FAIL: <control: no material on a post>: corner_post: corner_post.glb surface 0 material <none> is not an audited material
control no material on a post: caught
FAIL: <control: material_override on a floor>: floor_2x2: material_override or material_overlay is set (); only the audited surface materials may render
control material_override on a floor: caught
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@1062: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@1062: floor_2x2.glb surface 0: UV edge 0.3333 != 1.0000 m (UVs not in metres)
control procedural mesh carrying an audited path: caught
FAIL: <control: kit instance scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
control kit instance scaled by two: caught
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: floor_2x2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_door_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: wall_2: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: corner_post: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: air_mover: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: air_mover: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: dehumidifier: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: moisture_meter: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: dehumidifier: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: dehumidifier: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: air_mover: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: van: instance is scaled (2.0, 2.0, 2.0); kit UVs are metres only at scale 1
FAIL: <control: World root scaled by two>: van drawn at x 17.285..29.115, z 1.250..5.150 is not inside the vehicle area x 8.0..16.0, z 0.0..4.0
FAIL: <control: World root scaled by two>: vehicle area floor cell [9, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [11, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [13, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [15, 1] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [9, 3] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [11, 3] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [13, 3] is not drawn
FAIL: <control: World root scaled by two>: vehicle area floor cell [15, 3] is not drawn
control World root scaled by two: caught
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material does not equal the audited material on disk at res://assets/materials/concrete_floor.tres (took over the path?)
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
FAIL: <control: ShaderMaterial that took over the audited floor path>: floor_2x2: floor_2x2.glb surface 0 material  is not an audited material
control ShaderMaterial that took over the audited floor path: caught
FAIL: <control: office anchor removed>: area office missing
control office anchor removed: caught
FAIL: <control: kit mesh with no geometry>: corner_post: corner_post.glb has no geometry
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: kit mesh with no geometry>: corner_post: mesh  is not from the audited kit or equipment files (placeholder?)
control kit mesh with no geometry: caught
FAIL: <control: UVs at half scale>: UV edge 1.5000 != 3.0000 m (UVs not in metres)
control UVs at half scale: caught
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0: UV edge 0.0212 != 0.0424 m (UVs not in metres)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 1 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 1: UV edge 0.0070 != 0.0140 m (UVs not in metres)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
control equipment UVs at half scale: caught
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb x size 0.305 m is not within 10% of the real 0.610 m
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb y size 0.515 m is not within 10% of the real 1.029 m
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb z size 0.285 m is not within 10% of the real 0.584 m
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: dehumidifier.glb surface 1 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: equipment at half size with metre UVs>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
control equipment at half size with metre UVs: caught
FAIL: <control: dehumidifier trim painted with body paint>: dehumidifier: dehumidifier.glb surface 1 has the wrong material res://assets/materials/equipment_paint.tres, expected res://assets/materials/trim.tres
control dehumidifier trim painted with body paint: caught
FAIL: <control: van glass painted as trim>: van: van.glb surface 2 has the wrong material res://assets/materials/trim.tres, expected res://assets/materials/glass.tres
control van glass painted as trim: caught
FAIL: <control: van not drawn>: no van is drawn
control van not drawn: caught
FAIL: <control: apron not drawn>: apron has 4 drawn cells outside the areas, need 40
control apron not drawn: caught
FAIL: <control: van front past the vehicle area>: van drawn at x 10.243..16.158, z 0.625..2.575 is not inside the vehicle area x 8.0..16.0, z 0.0..4.0
control van front past the vehicle area: caught
FAIL: <control: van mesh hidden>: no van is drawn
control van mesh hidden: caught
FAIL: <control: van parent hidden>: no van is drawn
control van parent hidden: caught
FAIL: <control: apron hidden>: apron has 4 drawn cells outside the areas, need 40
ERROR: Parameter "material" is null.
   at: material_get_instance_shader_parameters (servers/rendering/dummy/storage/material_storage.cpp:264)
   GDScript backtrace (most recent call first):
       [0] _control (res://harness/scene_audit.gd:330)
       [1] _controls (res://harness/scene_audit.gd:568)
       [2] _init (res://harness/scene_audit.gd:60)
control apron hidden: caught
FAIL: <control: van on no render layer>: no van is drawn
control van on no render layer: caught
FAIL: <control: apron on no render layer>: apron has 4 drawn cells outside the areas, need 40
ERROR: Parameter "material" is null.
   at: material_get_instance_shader_parameters (servers/rendering/dummy/storage/material_storage.cpp:264)
   GDScript backtrace (most recent call first):
       [0] _control (res://harness/scene_audit.gd:330)
       [1] _controls (res://harness/scene_audit.gd:585)
       [2] _init (res://harness/scene_audit.gd:60)
control apron on no render layer: caught
FAIL: <control: apron stacked on one cell>: apron has 5 drawn cells outside the areas, need 40
ERROR: Parameter "material" is null.
   at: material_get_instance_shader_parameters (servers/rendering/dummy/storage/material_storage.cpp:264)
   GDScript backtrace (most recent call first):
       [0] _control (res://harness/scene_audit.gd:330)
       [1] _controls (res://harness/scene_audit.gd:593)
       [2] _init (res://harness/scene_audit.gd:60)
control apron stacked on one cell: caught
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [9, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [11, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [13, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [15, 1] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [9, 3] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [11, 3] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [13, 3] is not drawn
FAIL: <control: vehicle area floor removed>: vehicle area floor cell [15, 3] is not drawn
control vehicle area floor removed: caught
control aftermath after all controls: clean
SCENE AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

codex
All three permitted checkers passed with controls. The scene audit reports 104 meshes and 5,440 triangles. I’m checking two possible gaps: role names are duplicated across the checker and client, and the material audit does not inspect extra render passes. The geometry comparison and image review are still in progress.
ERROR: Reconnecting... 2/5
ERROR: Reconnecting... 3/5
ERROR: Reconnecting... 4/5
ERROR: Reconnecting... 5/5
warning: Falling back from WebSockets to HTTPS transport. stream disconnected before completion: websocket closed by server before response.completed
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'tools/run_harness.py' | ForEach-Object { "'$n++; '"'{0,4} {1}' -f "'$n,$_ }; Get-Content -LiteralPath '"'receipts/R6/level-run.json'; Get-Content -LiteralPath 'receipts/R6/l1-photo.service-evidence.json'; Get-ChildItem -LiteralPath 'client/assets/materials' -Filter '*.tres' | ForEach-Object { "'$_.Name; Get-Content -LiteralPath $_.FullName }; $n=0; Get-Content -LiteralPath '"'tools/check_kit.py' | ForEach-Object { "'$n++; if (($n -ge 270 -and $n -le 310) -or $n -ge 510) { '"'{0,4} {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 233ms:
   1 """Run scripted harness runs end to end and check each completion record.
   2 
   3 For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
   4 run file, then accept or reject the completion record with check_completion.py.
   5 Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
   6 target the isolated test service only).
   7 
   8 Usage: python tools/run_harness.py [--service-dir D:\\ug-wt-rw-service] [--out receipts/phase4] run1.json ...
   9 """
  10 import argparse
  11 import json
  12 import os
  13 import shutil
  14 import subprocess
  15 import sys
  16 import time
  17 import urllib.request
  18 
  19 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  20 CLIENT = os.path.join(ROOT, "client")
  21 # The done gate runs recipes with a System32-only PATH and no APPDATA, so PATH lookups fall back to where WinGet and the
  22 # Node installer put things (USERPROFILE survives the gate's environment filter).
  23 GODOT = shutil.which("godot_console") or os.path.join(os.environ.get("USERPROFILE", ""),
  24                                                         "AppData", "Local", "Microsoft", "WinGet", "Links", "godot_console.exe")
  25 # The Node installer's folder, or the link nvm-windows keeps pointing at its active version.
  26 NODE_DIR = next((d for d in ("C:/Program Files/nodejs", "C:/nvm/nodejs") if os.path.isfile(os.path.join(d, "node.exe"))),
  27                 "C:/Program Files/nodejs")
  28 GIT = shutil.which("git") or "C:/Program Files/Git/cmd/git.exe"
  29 
  30 
  31 def tool_env():
  32     """The environment for node-based tools (tsx.cmd, vitest.cmd, tsc.cmd call `node` by name): PATH gains the Node install
  33     directory when `node` is not already on it."""
  34     env = dict(os.environ)
  35     if shutil.which("node") is None and os.path.isfile(os.path.join(NODE_DIR, "node.exe")):
  36         env["PATH"] = env.get("PATH", "") + os.pathsep + NODE_DIR
  37     return env
  38 sys.path.insert(0, os.path.join(ROOT, "tools"))
  39 import check_completion  # noqa: E402
  40 
  41 
  42 def start_service(service_dir, mode, port):
  43     web = os.path.join(service_dir, "apps", "web")
  44     tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
  45     proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
  46                             cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False, env=tool_env())
  47     url = f"http://127.0.0.1:{port}"
  48     for _ in range(100):
  49         try:
  50             with urllib.request.urlopen(url + "/health", timeout=1) as r:
  51                 health = json.load(r)
  52                 if health.get("mode") == mode:
  53                     return proc, url
  54         except OSError:
  55             time.sleep(0.3)
  56     proc.kill()
  57     raise SystemExit(f"{mode} service did not start")
  58 
  59 
  60 def stop(proc):
  61     subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
  62 
  63 
  64 def fetch_evidence(url):
  65     with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp:
  66         return resp.read()
  67 
  68 
  69 def run_client(run_file, record, service_url):
  70     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
  71             f"--rw-test-service={service_url}"]
  72     return subprocess.run(args, capture_output=True, text=True, timeout=180)
  73 
  74 
  75 def tree_clean(path):
  76     """True when nothing tracked or untracked differs from HEAD, receipts and the done-gate state aside. Recorded beside the
  77     commit hash so evidence names the code it was made from (review L1 round 1, finding 6)."""
  78     r = subprocess.run([GIT, "-C", path, "status", "--porcelain", "--untracked-files=all", "--", ".",
  79                         ":(exclude)receipts", ":(exclude).claude/done"], capture_output=True, text=True)
  80     return r.returncode == 0 and r.stdout.strip() == ""
  81 
  82 
  83 def git_head(path):
  84     r = subprocess.run([GIT, "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
  85     return r.stdout.strip()
  86 
  87 
  88 def main():
  89     ap = argparse.ArgumentParser()
  90     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
  91     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  92     ap.add_argument("runs", nargs="+")
  93     a = ap.parse_args()
  94     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
  95     os.makedirs(a.out, exist_ok=True)
  96     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
  97     ok_all = True
  98 
  99     proc, url = start_service(a.service_dir, "test", 8788)
 100     try:
 101         for run_file in a.runs:
 102             run_file = os.path.abspath(run_file)
 103             name = os.path.splitext(os.path.basename(run_file))[0]
 104             record = os.path.join(a.out, f"{name}.record.json")
 105             if os.path.exists(record):
 106                 os.remove(record)
 107             # The service is shared across runs, so note how many attempts it has logged BEFORE this client launches:
 108             # every attempt after that point belongs to this run and must be accounted for by the checker.
 109             attempts_before = len(json.loads(fetch_evidence(url))["attempts"])
 110             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
 111             r = run_client(run_file, record, url)
 112             # Independent evidence, fetched by the harness (not the client) straight from the service.
 113             evidence = os.path.join(a.out, f"{name}.service-evidence.json")
 114             with open(evidence, "wb") as f:
 115                 f.write(fetch_evidence(url))
 116             problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
 117                         if os.path.exists(record) else ["no record written"])
 118             accepted = not problems
 119             ok_all &= accepted
 120             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "attempts_before": attempts_before,
 121                                      "problems": problems}
 122             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
 123     finally:
 124         stop(proc)
 125 
 126     # Control: a live service must be refused by the debug client (exit 2, error recorded).
 127     proc, url = start_service(a.service_dir, "live", 8789)
 128     try:
 129         record = os.path.join(a.out, "control-live-service.record.json")
 130         r = run_client(os.path.abspath(a.runs[0]), record, url)
 131         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
 132         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
 133         ok_all &= refused
 134         summary["control_live_service_refused"] = refused
 135         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
 136     finally:
 137         stop(proc)
 138 
 139     summary["verdict"] = "PASS" if ok_all else "FAIL"
 140     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
 141         json.dump(summary, f, indent=2)
 142     print("RUN HARNESS:", summary["verdict"])
 143     return 0 if ok_all else 1
 144 
 145 
 146 if __name__ == "__main__":
 147     sys.exit(main())
{
  "client_commit": "960fe069991497f22d3b6ea5f914d42a118763cb",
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
  "avi_sha256": "877b9179e9c7778cd362429f19703eb08c1f987867c211bf48465b1e25314c24",
  "avi_bytes": 75818966,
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
{"ok":true,"events":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"photo-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"photo-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}
beige_wall.tres
[gd_resource type="ORMMaterial3D" load_steps=4 format=3]

[ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_diff_1k.jpg" id="1"]
[ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_arm_1k.jpg" id="2"]
[ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_nor_gl_1k.jpg" id="3"]

[resource]
resource_name = "beige_wall"
albedo_texture = ExtResource("1")
orm_texture = ExtResource("2")
normal_enabled = true
normal_texture = ExtResource("3")
uv1_scale = Vector3(0.333333, 0.333333, 0.333333)
concrete_floor.tres
[gd_resource type="ORMMaterial3D" load_steps=4 format=3]

[ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_diff_1k.jpg" id="1"]
[ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_arm_1k.jpg" id="2"]
[ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg" id="3"]

[resource]
resource_name = "concrete_floor"
albedo_texture = ExtResource("1")
orm_texture = ExtResource("2")
normal_enabled = true
normal_texture = ExtResource("3")
uv1_scale = Vector3(0.4, 0.4, 0.4)
equipment_paint.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "equipment_paint"
albedo_color = Color(0.82, 0.62, 0.16, 1)
metallic = 0.1
roughness = 0.55
glass.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "glass"
albedo_color = Color(0.1, 0.13, 0.16, 1)
metallic = 0.2
roughness = 0.05
trim.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "trim"
albedo_color = Color(0.06, 0.06, 0.065, 1)
roughness = 0.85
van_paint.tres
[gd_resource type="ORMMaterial3D" format=3]

[resource]
resource_name = "van_paint"
albedo_color = Color(0.88, 0.89, 0.9, 1)
metallic = 0.1
roughness = 0.4
 270     listed = {p["file"]: p for p in manifest["pieces"]}
 271     for f in sorted(set(files) - set(listed)):
 272         problems.append(f"{name}/{f}: on disk but not in the manifest")
 273     for f in sorted(set(listed) - set(files)):
 274         problems.append(f"{name}/{f}: in the manifest but missing on disk")
 275     for f in sorted(set(files) & set(listed)):
 276         p, raw = listed[f], files[f]
 277         digest = hashlib.sha256(raw).hexdigest()
 278         if digest != p["sha256"]:
 279             problems.append(f"{name}/{f}: sha256 {digest[:12]} != manifest {p['sha256'][:12]}")
 280         try:
 281             doc, _ = glb_json(raw)
 282             tris = triangles_in(doc)
 283         except Exception as ex:
 284             problems.append(f"{name}/{f}: unreadable GLB ({ex})")
 285             continue
 286         derived += tris
 287         if tris != p["triangles"]:
 288             problems.append(f"{name}/{f}: {tris} triangles in the file, manifest says {p['triangles']}")
 289         prims = [pr for m in doc.get("meshes", []) for pr in m.get("primitives", [])]
 290         if not prims:
 291             problems.append(f"{name}/{f}: no mesh primitives")
 292         if need_uv:
 293             for i, pr in enumerate(prims):
 294                 if "TEXCOORD_0" not in pr.get("attributes", {}):
 295                     problems.append(f"{name}/{f}: primitive {i} has no TEXCOORD_0 (no UVs)")
 296         if real is not None:
 297             try:
 298                 problems += equipment_geometry(f, doc, glb_bin(raw), real)
 299             except Exception as ex:
 300                 problems.append(f"{name}/{f}: geometry unreadable ({ex})")
 301             problems += equipment_roles(f, doc)
 302     return problems, derived
 303 
 304 
 305 def load_set(spec):
 306     files = {n: open(os.path.join(spec["dir"], n), "rb").read() for n in os.listdir(spec["dir"]) if n.endswith(".glb")}
 307     with open(os.path.join(spec["dir"], spec["manifest"]), encoding="utf-8") as fh:
 308         manifest = json.load(fh)
 309     return files, manifest
 310 
 510         doc["materials"][0]["name"] = "chrome"
 511 
 512     def one_role(doc, _b):
 513         for mesh in doc["meshes"]:
 514             for pr in mesh["primitives"]:
 515                 pr["material"] = 0
 516 
 517     cases = [
 518         ("material named for no role", chrome_role, "unknown role"),
 519         ("every primitive on one role", one_role, "only one role"),
 520         ("second buffer as a data URI with half-size data", data_uri_half, "exactly one buffer"),
 521         ("accessor reaching outside its buffer view", accessor_outside_view, "outside its buffer view"),
 522         ("unused full-size mesh beside a drawn half-size one", unused_full_size, "is not drawn by the scene"),
 523         ("sparse override halving the piece", sparse_half, "is sparse"),
 524         ("declared glTF extension", declare_extension, "declares glTF extensions"),
 525         ("inward shell touching the piece at one vertex", touching_inward_shell, "inside-out"),
 526         ("equipment piece at half scale", half_scale, "not within"),
 527         ("inside-out equipment piece", inside_out, "inside-out"),
 528         ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
 529         ("normals pointing inward", flip_normals, "normals point inward"),
 530         ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
 531     ]
 532     for label, edit, finding in cases:
 533         bad = _edit_bin(eq_files[f], edit)
 534         m = _rehash(eq_manifest, f, bad)
 535         for piece in m["pieces"]:  # keep the triangle count honest so only the planted defect differs
 536             if piece["file"] == f:
 537                 piece["triangles"] = triangles_in(glb_json(bad)[0])
 538         pr, _ = check_set("equipment", {**eq_files, f: bad}, m, True, real)
 539         results.append((label, any(finding in x and f in x for x in pr)))
 540     return results
 541 
 542 
 543 def main():
 544     control = "--control" in sys.argv[1:]
 545     problems, derived = [], 0
 546     sets = {}
 547     with open(REAL, encoding="utf-8") as fh:
 548         real = json.load(fh)
 549     for name, spec in SETS.items():
 550         files, manifest = load_set(spec)
 551         sets[name] = (files, manifest)
 552         pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
 553         problems += pr
 554         derived += tris
 555     if derived >= BUDGET:
 556         problems.append(f"derived triangles {derived} >= inventory ceiling {BUDGET}")
 557     print(f"MESHES: {sum(len(f) for f, _ in sets.values())} files, {derived} triangles derived from the files (inventory ceiling {BUDGET})")
 558     if control:
 559         kit_files, kit_manifest = sets["kit"]
 560         eq_files, eq_manifest = sets["equipment"]
 561         results = controls(kit_files, kit_manifest)[:-1]
 562         swapped = dict(eq_files); first = sorted(swapped)[0]; swapped[first] = kit_files[sorted(kit_files)[0]]
 563         pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
 564         results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
 565         results += equipment_controls(eq_files, eq_manifest, real)
 566         for label, caught in results:
 567             print(f"control {label}: {'caught' if caught else 'MISSED'}")
 568             if not caught:
 569                 problems.append(f"control not caught: {label}")
 570     for p in problems:
 571         print("FAIL:", p)
 572     print("MESH CHECK:", "FAIL" if problems else "PASS")
 573     return 1 if problems else 0
 574 
 575 
 576 if __name__ == "__main__":
 577     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import pathlib, contextlib, io
p=pathlib.Path('tools/check_kit.py')
source=p.read_text(encoding='utf-8')
for label, old, new in [('unknown-role check removed', 'if role not in ROLES:', 'if False:'), ('multi-role check removed', 'if len(seen) < 2:', 'if False:')]:
    assert source.count(old)==1
    scope={'__file__':str(p.resolve()), '__name__':'r6_mutation_check'}
    exec(compile(source.replace(old,new),str(p),'exec'),scope)
    output=io.StringIO()
    with contextlib.redirect_stdout(output):
        code=scope['main'].__globals__['sys'].argv[:]
        scope['sys'].argv=['check_kit.py','--control']
        result=scope['main']()
        scope['sys'].argv=code
    print(label,'exit',result)
    for line in output.getvalue().splitlines():
        if 'material named for no role' in line or 'every primitive on one role' in line or line.startswith('MESH CHECK'):
            print(line)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 304ms:
Traceback (most recent call last):
  File "<stdin>", line 12, in <module>
  File "tools\check_kit.py", line 563, in main
    pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "tools\check_kit.py", line 301, in check_set
    problems += equipment_roles(f, doc)
                ^^^^^^^^^^^^^^^^^^^^^^^
  File "tools\check_kit.py", line 263, in equipment_roles
    problems.append(f"equipment/{f}: only one role ({', '.join(seen) or 'none'}); a piece needs at least two")
                                                     ^^^^^^^^^^^^^^^
TypeError: sequence item 0: expected str instance, NoneType found

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import pathlib, contextlib, io
p=pathlib.Path('tools/check_kit.py'); source=p.read_text(encoding='utf-8')
unknown_line=next(s for s in source.splitlines() if 'problems.append' in s and 'has unknown role' in s)
for label, changed in [('unknown-role check removed', source.replace(unknown_line,'                pass')), ('multi-role check removed', source.replace('if len(seen) < 2:', 'if False:'))]:
    scope={'__file__':str(p.resolve()), '__name__':'r6_mutation_check'}
    exec(compile(changed,str(p),'exec'),scope)
    output=io.StringIO()
    with contextlib.redirect_stdout(output):
        saved=scope['sys'].argv[:]; scope['sys'].argv=['check_kit.py','--control']
        result=scope['main'](); scope['sys'].argv=saved
    print(label,'exit',result)
    for line in output.getvalue().splitlines():
        if 'material named for no role' in line or 'every primitive on one role' in line or line.startswith('MESH CHECK'):
            print(line)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 710ms:
unknown-role check removed exit 1
control material named for no role: MISSED
control every primitive on one role: caught
FAIL: control not caught: material named for no role
MESH CHECK: FAIL
multi-role check removed exit 1
control material named for no role: caught
control every primitive on one role: MISSED
FAIL: control not caught: every primitive on one role
MESH CHECK: FAIL

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import pathlib,json,subprocess,hashlib,struct
root=pathlib.Path.cwd()
contract=json.loads((root/'.claude/done/work/w_798795f7f981/contract.json').read_text())
previous=json.loads(subprocess.check_output(['git','show','HEAD:.claude/done/work/w_8abf17893a64/contract.json']))
print('C1-C9 equal v14:',contract['criteria']==previous['criteria'])
r=json.loads((root/'receipts/R6/l1-photo.record.json').read_text()); e=json.loads((root/'receipts/R6/l1-photo.service-evidence.json').read_text())
print('Record: assertions',r['assertions_passed'],'/',r['assertions_run'],'checkpoints',len(r['checkpoints_hit']),'service state matches',r['final_state']==e['state'])
print('Checkpoint display snapshots identical:',len({json.dumps(x,sort_keys=True) for x in r['display'].values()})==1)
level=json.loads((root/'receipts/R6/level-run.json').read_text())
film=root/'receipts/R6/run.avi'
print('Film hash matches receipt:',hashlib.file_digest(film.open('rb'),'sha256').hexdigest()==level['avi_sha256'])
print('PNG sizes:',[(p.name,struct.unpack('>II',p.read_bytes()[16:24])) for p in (root/'receipts/R6/checkpoints').glob('*.png')])
base=level['client_commit']
print('Recorded-head to reviewed-head rendering/code changes:')
print(subprocess.check_output(['git','diff','--name-only',base,'HEAD','--','client','tools'],text=True))
print('Current git status:')
print(subprocess.check_output(['git','status','--short'],text=True))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 418ms:
C1-C9 equal v14: True
Record: assertions 6 / 6 checkpoints 8 service state matches True
Checkpoint display snapshots identical: True
Film hash matches receipt: True
PNG sizes: [('dispatch.png', (1920, 1080)), ('drying-storage.png', (1920, 1080)), ('equipment-bay.png', (1920, 1080)), ('equipment-close.png', (1920, 1080)), ('office.png', (1920, 1080)), ('storage-close.png', (1920, 1080)), ('vehicle-area.png', (1920, 1080)), ('wide.png', (1920, 1080))]
Recorded-head to reviewed-head rendering/code changes:

Current git status:
?? receipts/R6/round1-codex.md


codex
The GLBs have the expected roles and triangle counts. Two wheel caps were also retessellated during export, but their shape, winding and metre UVs are preserved. I’ve opened all 16 R5/R6 PNGs and confirmed that the recorded rendering code matches the reviewed head.

The remaining audit gap is `next_pass`: an audited material can reference an embedded material outside the audited set, and neither audit rejects it. I’m checking the final references and separating executed tests from source-level conclusions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$n=0; Get-Content -LiteralPath '"'client/levels/l1_home_base/home_base.gd' | ForEach-Object { "'$n++; if ($n -le 65 -or ($n -ge 171 -and $n -le 199)) { '"'{0,4} {1}' -f "'$n,$_ } }; $n=0; Get-Content -LiteralPath '"'tools/build_equipment.py' | ForEach-Object { "'$n++; if ($n -ge 100) { '"'{0,4} {1}' -f "'$n,$_ } }; $n=0; Get-Content -LiteralPath '"'client/harness/scene_audit.gd' | ForEach-Object { "'$n++; if (($n -ge 242 -and $n -le 265) -or ($n -ge 520 -and $n -le 538)) { '"'{0,4} {1}' -f "'$n,$_ } }; git rev-parse HEAD; git diff --exit-code' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 316ms:
   1 class_name RWHomeBase
   2 extends Node3D
   3 ## L1 home base (UNI-2953). Builds the owner's home base from the audited room kit and materials, shows the state
   4 ## the service holds (and nothing else), and plays the owner camera: a wide shot that tilts and zooms to the building.
   5 ## Rules live in the service; this scene renders. The scene audit (harness/scene_audit.gd) walks build_world().
   6 
   7 const KIT := "res://assets/kit/"
   8 const EQUIPMENT := "res://assets/equipment/"
   9 const MATERIALS := {
  10 	"floor": "res://assets/materials/concrete_floor.tres",
  11 	"wall": "res://assets/materials/beige_wall.tres",
  12 	"equipment": "res://assets/materials/equipment_paint.tres",
  13 }
  14 ## R6: an equipment surface takes the material for its role. tools/build_equipment.py names each surface after its role.
  15 const ROLE_MATERIALS := {
  16 	"paint": "res://assets/materials/equipment_paint.tres",
  17 	"white_paint": "res://assets/materials/van_paint.tres",
  18 	"trim": "res://assets/materials/trim.tres",
  19 	"glass": "res://assets/materials/glass.tres",
  20 }
  21 ## The material every mesh file takes. The scene audit refuses a mesh whose file is not listed here.
  22 const KIND := {
  23 	"floor_2x2.glb": "floor", "ceiling_2x2.glb": "floor", "wall_2.glb": "wall", "wall_door_2.glb": "wall", "corner_post.glb": "wall",
  24 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment", "van.glb": "equipment",
  25 }
  26 ## Metres on the kit's 2 m grid, y up, z toward the camera. Area ids are the service's (RWTypes.AREAID_*).
  27 ## Building: office and equipment bay at the back (z 0..4), dispatch and drying storage at the front (z 4..6),
  28 ## vehicle area an open slab east of the bay (x 8..16; R5 made it 8 m so a 5.9 m van fits clear of the bay wall).
  29 const AREAS := {
  30 	"office": {"floors": [[1, 1], [3, 1], [1, 3], [3, 3]], "anchor": [2, 2]},
  31 	"dispatch": {"floors": [[1, 5], [3, 5]], "anchor": [2, 5]},
  32 	"equipment-bay": {"floors": [[5, 1], [7, 1], [5, 3], [7, 3]], "anchor": [6, 2]},
  33 	"drying-storage": {"floors": [[5, 5], [7, 5]], "anchor": [6, 5]},
  34 	"vehicle-area": {"floors": [[9, 1], [11, 1], [13, 1], [15, 1], [9, 3], [11, 3], [13, 3], [15, 3]], "anchor": [11, 2]},
  35 }
  36 ## [file, x, z, rotation about y in degrees]. Walls along x have rotation 0; walls along z have 90.
  37 const WALLS := [
  38 	["wall_2.glb", 1, 0, 0], ["wall_2.glb", 3, 0, 0], ["wall_2.glb", 5, 0, 0], ["wall_2.glb", 7, 0, 0],
  39 	["wall_door_2.glb", 1, 6, 0], ["wall_2.glb", 3, 6, 0], ["wall_door_2.glb", 5, 6, 0], ["wall_2.glb", 7, 6, 0],
  40 	["wall_door_2.glb", 1, 4, 0], ["wall_2.glb", 3, 4, 0], ["wall_2.glb", 5, 4, 0], ["wall_door_2.glb", 7, 4, 0],
  41 	["wall_2.glb", 0, 1, 90], ["wall_2.glb", 0, 3, 90], ["wall_2.glb", 0, 5, 90],
  42 	["wall_door_2.glb", 8, 1, 90], ["wall_2.glb", 8, 3, 90], ["wall_2.glb", 8, 5, 90],
  43 	["wall_door_2.glb", 4, 1, 90], ["wall_2.glb", 4, 3, 90], ["wall_2.glb", 4, 5, 90],
  44 ]
  45 const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6], [8, 6]]
  46 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares. R5: the van stands in
  47 ## the vehicle area with its rear doors to the equipment-bay door (x 8, z 1); rotation 90 turns its front (+z) to +x.
  48 const EQUIPMENT_PLACES := [
  49 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
  50 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
  51 	["van.glb", 11.6, 1.6, 90],
  52 ]
  53 ## R5: concrete apron (2 m floor kit cell centres) around the building and the vehicle area, so the views end at a yard.
  54 ## Cells x -1..19, z -1..9 on the 2 m grid, minus the cells the five areas already floor.
  55 static func apron_cells() -> Array:
  56 	var taken := {}
  57 	for id in AREAS:
  58 		for cell in AREAS[id]["floors"]:
  59 			taken[Vector2i(cell[0], cell[1])] = true
  60 	var out: Array = []
  61 	for x in range(-1, 20, 2):
  62 		for z in range(-1, 10, 2):
  63 			if not taken.has(Vector2i(x, z)):
  64 				out.append([x, z])
  65 	return out
 171 	return world
 172 
 173 
 174 ## One kit or equipment piece at (x, z) on the floor. A kit surface takes the audited material for its kind; an
 175 ## equipment surface takes the audited material for its role (R6).
 176 func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
 177 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
 178 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
 179 	piece.position = Vector3(x, 0, z)
 180 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
 181 	var is_equipment: bool = KIND[file] == "equipment"
 182 	var mat: Material = load(MATERIALS[KIND[file]])
 183 	for mi in _meshes(piece, []):
 184 		for i in mi.mesh.get_surface_count():
 185 			if is_equipment:
 186 				var role: String = mi.mesh.surface_get_name(i)
 187 				var path: String = ROLE_MATERIALS.get(role, "")
 188 				if path == "":
 189 					push_error("%s surface %d has unknown role '%s'; surface skipped" % [file, i, role])
 190 					continue
 191 				mi.set_surface_override_material(i, load(path))
 192 			else:
 193 				mi.set_surface_override_material(i, mat)
 194 	return piece
 195 
 196 
 197 static func _meshes(node: Node, out: Array) -> Array:
 198 	if node is MeshInstance3D:
 199 		out.append(node)
 100     bottom = pts[-1][1]
 101     profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
 102     prism(bm, profile, -0.13, 0.13)
 103     for side in (-1, 1):  # air inlets on both sides
 104         lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
 105         role(bm, "trim", lambda: cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24))
 106     role(bm, "trim", lambda: cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16))  # motor hub on the front
 107     for y in (-0.2025, 0.1675):  # skids
 108         role(bm, "trim", lambda: box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006))
 109     for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
 110         role(bm, "trim", lambda: box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045)))
 111     for x in (-0.12, 0.10):  # handle posts and bar
 112         role(bm, "trim", lambda: box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475)))
 113     role(bm, "trim", lambda: cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12))
 114 
 115 
 116 def dehumidifier(bm):
 117     """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
 118     box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
 119     role(bm, "trim", lambda: box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005))  # intake grille frame on the front
 120     for k in range(7):  # grille louvres
 121         z = 0.33 + k * 0.07
 122         role(bm, "trim", lambda: box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014)))
 123     role(bm, "trim", lambda: box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008))  # control panel on top, front
 124     for x in (-0.2825, 0.2825):  # rear wheels
 125         role(bm, "trim", lambda: cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24))
 126     role(bm, "trim", lambda: cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10))  # axle
 127     for x in (-0.2, 0.2):  # front feet
 128         role(bm, "trim", lambda: box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005))
 129     for x in (-0.2, 0.2):  # handle posts at the back
 130         role(bm, "trim", lambda: box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0)))
 131     role(bm, "trim", lambda: cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12))  # handle bar
 132 
 133 
 134 def moisture_meter(bm):
 135     """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
 136     box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
 137     role(bm, "glass", lambda: box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028)))  # display window
 138     role(bm, "trim", lambda: box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027)))  # button
 139     role(bm, "trim", lambda: box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02)))  # pin head
 140     for x in (-0.008, 0.008):  # pins
 141         role(bm, "trim", lambda: cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8))
 142 
 143 
 144 def van(bm):
 145     """Long-wheelbase high-roof van, class of the Toyota HiAce SLWB van: 1.950 x 2.280 x 5.915 m, wheelbase 3.860 m,
 146     track 1.670 m, front overhang 0.950 m, rear overhang 1.105 m, 215/70 R16 tyres (about 0.71 m across). Front at -y."""
 147     front, rear, half = -2.9575, 2.9575, 0.965
 148     role(bm, "white_paint", lambda: box(bm, (-half, -1.60, 0.42), (half, rear, 2.28), bevel=0.06))  # load box with the high roof
 149     # Cab in side view: bonnet, sloped windscreen, roof joining the load box.
 150     role(bm, "white_paint", lambda: prism_x(bm, [(front, 0.42), (-1.55, 0.42), (-1.55, 2.22), (-1.95, 2.22), (-2.55, 1.30), (front, 1.12)], -half + 0.02, half - 0.02))
 151     role(bm, "trim", lambda: box(bm, (-0.95, front - 0.0, 0.30), (0.95, front + 0.12, 0.58), bevel=0.02))  # front bumper
 152     role(bm, "trim", lambda: box(bm, (-0.95, rear - 0.12, 0.30), (0.95, rear, 0.55), bevel=0.02))  # rear bumper
 153     role(bm, "trim", lambda: box(bm, (-0.70, front - 0.0, 0.70), (0.70, front + 0.06, 1.02), bevel=0.01))  # grille
 154     for y in (-2.0075, 1.8525):  # front and rear axles (wheelbase 3.860 m)
 155         for x in (-0.835, 0.835):  # wheel centres on the 1.670 m track
 156             role(bm, "trim", lambda: cylinder(bm, 0.354, x - 0.1075, x + 0.1075, "x", (0, y, 0.354), 24))
 157     role(bm, "glass", lambda: box(bm, (-0.975, -1.30, 1.25), (-0.965, 1.50, 1.75)))  # side window, left
 158     role(bm, "glass", lambda: box(bm, (0.965, -1.30, 1.25), (0.975, 1.50, 1.75)))  # side window, right (outer face at the 1.95 m class width)
 159     # R6: windscreen, a 10 mm glass panel lying on the cab's sloped face (y -1.95..-2.55), inset 8% at each end of the slope.
 160     a, b = Vector((-1.95, 2.22)), Vector((-2.55, 1.30))
 161     n = Vector((-(b - a).y, (b - a).x)).normalized()  # (y, z) normal of the slope
 162     if n.x > 0:  # outward is forward (-y) and up
 163         n = -n
 164     p0, p1 = a + 0.08 * (b - a), a + 0.92 * (b - a)
 165     role(bm, "glass", lambda: prism_x(bm, [tuple(p0), tuple(p1), tuple(p1 + 0.01 * n), tuple(p0 + 0.01 * n)], -0.80, 0.80))
 166 
 167 
 168 def metre_uvs(bm):
 169     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
 170     uv = bm.loops.layers.uv.verify()
 171     for f in bm.faces:
 172         a, b, c = (l.vert.co for l in f.loops)
 173         u = (b - a).normalized()
 174         n = (b - a).cross(c - a).normalized()
 175         w = n.cross(u)
 176         for l in f.loops:
 177             d = l.vert.co - a
 178             l[uv].uv = (d.dot(u), d.dot(w))
 179 
 180 
 181 PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter, "van": van}
 182 
 183 
 184 def main():
 185     os.makedirs(OUT, exist_ok=True)
 186     manifest = []
 187     for name, build in PIECES.items():
 188         clear()
 189         bm = bmesh.new()
 190         build(bm)
 191         bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
 192         bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
 193         metre_uvs(bm)
 194         used = sorted({f.material_index for f in bm.faces})  # one material slot per role this piece uses, in ROLES order
 195         for f in bm.faces:
 196             f.material_index = used.index(f.material_index)
 197         mesh = bpy.data.meshes.new(name)
 198         bm.to_mesh(mesh)
 199         bm.free()
 200         for i in used:
 201             mesh.materials.append(bpy.data.materials.get(ROLES[i]) or bpy.data.materials.new(ROLES[i]))
 202         obj = bpy.data.objects.new(name, mesh)
 203         bpy.context.collection.objects.link(obj)
 204         bpy.context.view_layer.objects.active = obj
 205         obj.select_set(True)
 206         path = os.path.join(OUT, name + ".glb")
 207         bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
 208         with open(path, "rb") as f:
 209             digest = hashlib.sha256(f.read()).hexdigest()
 210         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
 211                          "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
 212                          "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
 213                          "licence": "project-owned, no third-party content"})
 214     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
 215         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
 216     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")
 217 
 218 
 219 main()
 242 
 243 
 244 ## Loads every audited .glb from disk and records the hash of each surface's arrays.
 245 func _load_reference() -> void:
 246 	for file in RWHomeBase.KIND:
 247 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
 248 		var hashes := {}
 249 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
 250 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
 251 			for s in mi.mesh.get_surface_count():
 252 				hashes[_arrays_hash(mi.mesh, s)] = mi.mesh.surface_get_name(s)
 253 		piece.free()
 254 		_reference[file] = hashes
 255 
 256 
 257 ## The material a surface must carry: a kit piece takes its kind's material; an equipment surface takes the material for
 258 ## the role its geometry has in the file on disk (R6). "" means the geometry is not in the file (the geometry check fails).
 259 func _want(file: String, h: String) -> String:
 260 	if RWHomeBase.KIND[file] != "equipment":
 261 		return RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
 262 	var role: String = (_reference.get(file, {}) as Dictionary).get(h, "")
 263 	return RWHomeBase.ROLE_MATERIALS.get(role, "")
 264 
 265 
 520 		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
 521 	_control("equipment at half size with metre UVs", w, "is not within")
 522 	dh_real.take_over_path(dh_path)
 523 
 524 	# R6: each equipment surface takes the material for its role; an audited material on the wrong role is refused.
 525 	w = scene.build_world()
 526 	var dh_body := _first(w, "dehumidifier.glb")
 527 	dh_body.set_surface_override_material(_surface_with_role(dh_body, "dehumidifier.glb", "trim"), load(RWHomeBase.ROLE_MATERIALS["paint"]))
 528 	_control("dehumidifier trim painted with body paint", w, "has the wrong material")
 529 
 530 	w = scene.build_world()
 531 	var van_body := _first(w, "van.glb")
 532 	van_body.set_surface_override_material(_surface_with_role(van_body, "van.glb", "glass"), load(RWHomeBase.ROLE_MATERIALS["trim"]))
 533 	_control("van glass painted as trim", w, "has the wrong material")
 534 
 535 	# R5 round 1, finding 1: the van and the apron must be drawn, and the van must stay inside the vehicle area.
 536 	w = scene.build_world()
 537 	var van := _first(w, "van.glb")
 538 	van.get_parent().remove_child(van)
17ef69d48b0baf80680a5b675dcc175a16fedcf2

codex
1. **BLOCKING — An extra material pass escapes auditing (requirements 3–4).**  
   **Input:** Give `trim.tres` an embedded `ShaderMaterial` through `next_pass`, retaining its valid untextured ORMMaterial3D properties.  
   **Expected:** Reject the additional material outside the audited set.  
   **Actual, by source inspection:** [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) checks the parent’s type, textures, roughness and triplanar flag, but never checks `next_pass`. Its inventory only discovers `.tres` files. [scene_audit.gd:108](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:108>) accepts that parent when it equals the disk material, allowing the embedded pass to render. Reject extra passes or audit their complete chain, with a negative control. This mutation was not executed.

2. **NOTE — Accepted role names can drift from the client mapping (requirement 3).**  
   **Input:** Remove `glass` from `ROLE_MATERIALS`, leaving the GLBs unchanged.  
   **Expected:** `check_kit` rejects the unmapped role.  
   **Actual, by source inspection:** [check_kit.py:53](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:53>) validates an independent hardcoded tuple and would still accept `glass`. The current lists match, and the normal scene build would fail its audit because the override is missing. Cross-check the two lists; also reject an unmapped reference role explicitly instead of returning an empty expected material at `scene_audit.gd:263`.

3. **NOTE — Geometry requirements pass, with harmless wheel-cap retessellation (requirement 1).**  
   **Input:** Compare all equipment GLBs against `395c73b`.  
   **Expected:** Unique primitives named through their role materials; preserved dimensions, outward closed solids, metre UVs and counts except the windscreen.  
   **Actual:** Independent binary comparison confirms:

   | Prop | Roles and triangle counts | Total before → after |
   |---|---|---|
   | Air mover | paint 120; trim 424 | 544 → 544 |
   | Dehumidifier | paint 44; trim 548 | 592 → 592 |
   | Moisture meter | paint 44; trim 80; glass 12 | 136 → 136 |
   | Van | white_paint 64; trim 500; glass 36 | 588 → 600 |

   Assignments match the builder. Sizes, closedness, winding, normals and metre UVs pass; manifest hashes match. However, 44 existing wheel-cap triangles in each of the dehumidifier and van were retessellated at [build_equipment.py:192](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/build_equipment.py:192>). Their boundaries, areas and shapes remain identical. The literal claim that only the windscreen geometry changed needs this qualification.

4. **NOTE — Current painting passes; unknown roles retain their embedded material (requirement 2).**  
   **Input:** Build the current world, then consider an equipment surface named `chrome`.  
   **Expected:** Current equipment receives role materials and kit receives kind materials; unsupported roles are reported.  
   **Actual:** The scene audit passes for the current world. [home_base.gd:185](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:185>) assigns the correct overrides. An unknown role logs an error and skips assigning an override; the surface still renders its embedded material. Both current checkers reject that state. This is guarded during verification, but runtime handling does not hide the unaudited surface.

5. **NOTE — Written material rules pass; appearance values remain largely unconstrained (requirement 4).**  
   **Input:** Audit the four committed role materials.  
   **Expected:** Untextured ORMMaterial3D, roughness within 0–1, triplanar disabled.  
   **Actual:** All four pass. Roughness is paint `0.55`, white paint `0.4`, trim `0.85`, glass `0.05`. [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) does not enforce intended colours, metallic values or transparency. Those are appearance limitations; the additional-pass omission in finding 1 affects the audited-material guarantee.

6. **NOTE — Controls pass, with a mutation-test limitation (requirement 3).**  
   **Input:** Run all three permitted checkers with `--control`.  
   **Expected:** Reject wrong-role overrides, unaudited materials and root materials taking over an audited path.  
   **Actual:** All three exit `0` and report PASS. Both new scene controls produce “has the wrong material”; existing unaudited-material and path-takeover controls are caught. Removing each new Python role check **in memory** makes its corresponding control report MISSED and the checker return `1`. The scene controls at [scene_audit.gd:524](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:524>) require that specific finding, so removing its check would fail them by inspection; this Godot mutation was not executed. Godot also emitted environment-related logging/certificate errors and dummy-renderer errors during controls, while reporting a clean aftermath and PASS.

7. **NOTE — Scope and recorded evidence support the intended change (requirement 5).**  
   **Input:** Compare against `395c73b` and inspect R6 receipts and the contract.  
   **Expected:** Only the described rendering, builder, checker, Node lookup, contract and documentation changes.  
   **Actual:** No rule, HUD, lighting or camera changes appear in the diff. Service receipts record unchanged commit `b21b932255ce41049cf503cf0b06f58804323dae`. Contract C1–C9 equal v14 verbatim. The recorded client commit has no `client` or `tools` differences from this head. Receipts show six assertions passed, matching service final state, eight 1920×1080 checkpoints and 428 decoded film frames; the film hash matches. The fresh scene audit reports **104 meshes and 5,440 triangles**. No tracked files were changed during this review.

8. **NOTE — Material separation improves recognition, but realism gaps remain (requirement 6).**  
   **Input:** Open all eight R6 PNGs and their eight R5 counterparts.  
   **Expected:** Clear material separation and a more believable restoration yard.  
   **Actual:** White bodywork, dark tyres/windows and contrasting equipment trim are visible improvements. `vehicle-area` still shows a sharply faceted van with blank panels and opaque dark windows. `equipment-close` and `storage-close` show uniform paint, little wear or labelling, and dark trim that obscures grille detail. Repeating floor rings dominate every view. `office` and `dispatch` remain empty; `wide` exposes the grey surroundings and roofless model appearance. Elevated views and large floating labels still read as a diagram.

VERDICT: BLOCKED
REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2
tokens used
96,479
1. **BLOCKING — An extra material pass escapes auditing (requirements 3–4).**  
   **Input:** Give `trim.tres` an embedded `ShaderMaterial` through `next_pass`, retaining its valid untextured ORMMaterial3D properties.  
   **Expected:** Reject the additional material outside the audited set.  
   **Actual, by source inspection:** [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) checks the parent’s type, textures, roughness and triplanar flag, but never checks `next_pass`. Its inventory only discovers `.tres` files. [scene_audit.gd:108](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:108>) accepts that parent when it equals the disk material, allowing the embedded pass to render. Reject extra passes or audit their complete chain, with a negative control. This mutation was not executed.

2. **NOTE — Accepted role names can drift from the client mapping (requirement 3).**  
   **Input:** Remove `glass` from `ROLE_MATERIALS`, leaving the GLBs unchanged.  
   **Expected:** `check_kit` rejects the unmapped role.  
   **Actual, by source inspection:** [check_kit.py:53](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:53>) validates an independent hardcoded tuple and would still accept `glass`. The current lists match, and the normal scene build would fail its audit because the override is missing. Cross-check the two lists; also reject an unmapped reference role explicitly instead of returning an empty expected material at `scene_audit.gd:263`.

3. **NOTE — Geometry requirements pass, with harmless wheel-cap retessellation (requirement 1).**  
   **Input:** Compare all equipment GLBs against `395c73b`.  
   **Expected:** Unique primitives named through their role materials; preserved dimensions, outward closed solids, metre UVs and counts except the windscreen.  
   **Actual:** Independent binary comparison confirms:

   | Prop | Roles and triangle counts | Total before → after |
   |---|---|---|
   | Air mover | paint 120; trim 424 | 544 → 544 |
   | Dehumidifier | paint 44; trim 548 | 592 → 592 |
   | Moisture meter | paint 44; trim 80; glass 12 | 136 → 136 |
   | Van | white_paint 64; trim 500; glass 36 | 588 → 600 |

   Assignments match the builder. Sizes, closedness, winding, normals and metre UVs pass; manifest hashes match. However, 44 existing wheel-cap triangles in each of the dehumidifier and van were retessellated at [build_equipment.py:192](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/build_equipment.py:192>). Their boundaries, areas and shapes remain identical. The literal claim that only the windscreen geometry changed needs this qualification.

4. **NOTE — Current painting passes; unknown roles retain their embedded material (requirement 2).**  
   **Input:** Build the current world, then consider an equipment surface named `chrome`.  
   **Expected:** Current equipment receives role materials and kit receives kind materials; unsupported roles are reported.  
   **Actual:** The scene audit passes for the current world. [home_base.gd:185](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:185>) assigns the correct overrides. An unknown role logs an error and skips assigning an override; the surface still renders its embedded material. Both current checkers reject that state. This is guarded during verification, but runtime handling does not hide the unaudited surface.

5. **NOTE — Written material rules pass; appearance values remain largely unconstrained (requirement 4).**  
   **Input:** Audit the four committed role materials.  
   **Expected:** Untextured ORMMaterial3D, roughness within 0–1, triplanar disabled.  
   **Actual:** All four pass. Roughness is paint `0.55`, white paint `0.4`, trim `0.85`, glass `0.05`. [material_audit.gd:116](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/material_audit.gd:116>) does not enforce intended colours, metallic values or transparency. Those are appearance limitations; the additional-pass omission in finding 1 affects the audited-material guarantee.

6. **NOTE — Controls pass, with a mutation-test limitation (requirement 3).**  
   **Input:** Run all three permitted checkers with `--control`.  
   **Expected:** Reject wrong-role overrides, unaudited materials and root materials taking over an audited path.  
   **Actual:** All three exit `0` and report PASS. Both new scene controls produce “has the wrong material”; existing unaudited-material and path-takeover controls are caught. Removing each new Python role check **in memory** makes its corresponding control report MISSED and the checker return `1`. The scene controls at [scene_audit.gd:524](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:524>) require that specific finding, so removing its check would fail them by inspection; this Godot mutation was not executed. Godot also emitted environment-related logging/certificate errors and dummy-renderer errors during controls, while reporting a clean aftermath and PASS.

7. **NOTE — Scope and recorded evidence support the intended change (requirement 5).**  
   **Input:** Compare against `395c73b` and inspect R6 receipts and the contract.  
   **Expected:** Only the described rendering, builder, checker, Node lookup, contract and documentation changes.  
   **Actual:** No rule, HUD, lighting or camera changes appear in the diff. Service receipts record unchanged commit `b21b932255ce41049cf503cf0b06f58804323dae`. Contract C1–C9 equal v14 verbatim. The recorded client commit has no `client` or `tools` differences from this head. Receipts show six assertions passed, matching service final state, eight 1920×1080 checkpoints and 428 decoded film frames; the film hash matches. The fresh scene audit reports **104 meshes and 5,440 triangles**. No tracked files were changed during this review.

8. **NOTE — Material separation improves recognition, but realism gaps remain (requirement 6).**  
   **Input:** Open all eight R6 PNGs and their eight R5 counterparts.  
   **Expected:** Clear material separation and a more believable restoration yard.  
   **Actual:** White bodywork, dark tyres/windows and contrasting equipment trim are visible improvements. `vehicle-area` still shows a sharply faceted van with blank panels and opaque dark windows. `equipment-close` and `storage-close` show uniform paint, little wear or labelling, and dark trim that obscures grille detail. Repeating floor rings dominate every view. `office` and `dispatch` remain empty; `wide` exposes the grey surroundings and roofless model appearance. Elevated views and large floating labels still read as a diagram.

VERDICT: BLOCKED
REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2

REVIEWED-HEAD: 17ef69d48b0baf80680a5b675dcc175a16fedcf2
