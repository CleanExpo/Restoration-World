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
session id: 01a12cc9-9ddf-76f2-a865-ffabb0a09850
--------
user
Read docs/checks/R2-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the review prompt and follow its required scope and reporting format.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R2-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 487ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R2 review brief (cross-vendor, equipment at real scale)

This is a quality-assurance review of step R2 of docs/REALISM-GROWTH-PLAN.md: the three equipment props are rebuilt at the real size of their class, and the checkers prove size, face direction and UVs from the files.

You are an independent reviewer. R1 (lighting) was cleared by review round 2 (receipts/R1/round2-codex.md, reviewed head 6ce1729). Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R2). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with a72a096: `git diff a72a096 -- client tools docs`):
- client/assets/equipment/real-dimensions.json (new): the real class size of each prop with its published figures and a source URL. Brand models are size references only and are not shown in the game. tools/build_equipment.py does not read this file.
- tools/build_equipment.py: rebuilds the air mover, dehumidifier and moisture meter in Blender 4.5 at those sizes, with more parts, every part a closed solid, and metre UVs on every triangle (each triangle unfolded flat in its own plane). The three .glb files and equipment-manifest.json are its output.
- tools/check_kit.py: for equipment, reads the size from the vertex positions (not the accessor min/max) and requires every axis within 10 percent of the real size; refuses a node transform; requires every closed part to be wound consistently (each edge once in each direction) with a positive signed volume, and every vertex normal on the outward side; requires UVs. Five new controls.
- client/harness/scene_audit.gd: the metre-UV check now covers equipment as well as the kit; one new control.
- client/levels/l1_home_base/home_base.gd: the two drying-storage dehumidifiers moved apart so the real-width units do not overlap. Nothing else in the scene changed.
- The L1 note said the dehumidifier was inside-out. R2 measured the old file and found it was not; HANDOFF and ASSET_LOG say so.
- Evidence: receipts/R2/ holds the filmed run on the R2 commit (level-run.json, checkpoints/*.png); receipts/R1/checkpoints/*.png are the frames before R2. The Phase 4 gate (receipts/phase4/) and done-gate contract v8 (seven criteria: the six R1 criteria plus the mesh inventory check) ran on this commit.

Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), client/assets/ASSET_LOG.md, client/assets/equipment/real-dimensions.json, client/assets/equipment/equipment-manifest.json, tools/build_equipment.py, tools/check_kit.py, client/harness/scene_audit.gd, client/levels/l1_home_base/home_base.gd, receipts/R2/* (open every PNG and compare with receipts/R1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Blender 4.5: C:/Program Files/Blender Foundation/Blender 4.5/blender.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Real size: does each recorded size match its cited source, and does each built file match the recorded size? Is the axis mapping right (GLB x width, y height, z depth)? Could a file at the wrong size, or with a node scale, pass check_kit?
2. Face direction: could an inside-out part, a single flipped face, or inward normals pass? Is the claim that the old dehumidifier was not inside-out supported?
3. UVs: do the equipment UVs measure metres, and does the scene audit now check them on equipment? Does each new control fail for its own reason?
4. Look: compare each R2 checkpoint frame with its R1 frame. Is the equipment recognisable by type and at a believable size next to the walls and doors? Is anything harder to read, clipped or overlapping? Name what still makes it read as unreal.
5. Scope: did anything other than the equipment files, the two placements and the checkers change (service, rules, HUD, labels, camera, lighting, kit, materials)? Do all L1 and R1 checks still pass?
6. Assets and spend: was any file downloaded, bought or generated outside the build script? Is ASSET_LOG accurate per file? Any credential, publishing step, or real person or business shown in the game.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'Get-Content -LiteralPath "$env:USERPROFILE/.codex/skills/code-review/SKILL.md"' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD; git status --short; git diff --stat a72a096 -- client tools docs; rg --files receipts/R2 receipts/R1/checkpoints; Get-Content -LiteralPath 'client/assets/equipment/real-dimensions.json'; Get-Content -LiteralPath 'client/assets/equipment/equipment-manifest.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 589ms:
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

 succeeded in 825ms:
f761fc47adffd7bfa8d536235e1fb176d44eec1c
?? receipts/R2/round1-codex.md
 client/assets/ASSET_LOG.md                      |   9 +-
 client/assets/equipment/air_mover.glb           | Bin 4140 -> 48368 bytes
 client/assets/equipment/dehumidifier.glb        | Bin 2152 -> 52824 bytes
 client/assets/equipment/equipment-manifest.json |  39 +++--
 client/assets/equipment/moisture_meter.glb      | Bin 2808 -> 12964 bytes
 client/assets/equipment/real-dimensions.json    |  29 ++++
 client/harness/scene_audit.gd                   |  27 ++-
 client/levels/l1_home_base/home_base.gd         |   2 +-
 docs/HANDOFF.md                                 |  14 +-
 docs/checks/R2-REVIEW-PROMPT.md                 |  26 +++
 tools/build_equipment.py                        | 171 ++++++++++++++-----
 tools/check_kit.py                              | 215 +++++++++++++++++++++++-
 12 files changed, 454 insertions(+), 78 deletions(-)
receipts/R1/checkpoints\wide.png
receipts/R1/checkpoints\office.png
receipts/R1/checkpoints\equipment-bay.png
receipts/R2\round1-codex.md
receipts/R2\level-run.json
receipts/R2\l1-home-base.service-evidence.json
receipts/R2\l1-home-base.record.json
receipts/R2\l1-after-r2.json
receipts/R2\checkpoints\wide.png
receipts/R2\checkpoints\office.png
receipts/R2\checkpoints\equipment-bay.png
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
    }
  ]
}

codex
I’m applying the code-review skill. I’ll verify the GLB geometry and controls, compare all checkpoint images, and check scope and asset provenance against the brief.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'; Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 130; Get-Content -LiteralPath 'client/assets/ASSET_LOG.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff a72a096 -- client tools docs; Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'; Get-Content -LiteralPath 'receipts/R2/level-run.json'; Get-Content -LiteralPath 'receipts/R2/l1-after-r2.json'; Get-Content -LiteralPath 'receipts/R2/l1-home-base.record.json'; Get-Content -LiteralPath 'receipts/R2/l1-home-base.service-evidence.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff --name-status a72a096; git -C D:/ug-wt-rw-service rev-parse HEAD; git -C D:/ug-wt-rw-service status --short; Get-Command python, blender, godot -ErrorAction SilentlyContinue | Select-Object Name,Source' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 327ms:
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
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (faces inside-out).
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
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |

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

## Session 6, part 2: R2 equipment at real scale (read this first)

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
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

---

## Session 2 update

STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).

# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

 succeeded in 474ms:
diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
index 195fba4..cbc0ed2 100644
--- a/client/assets/ASSET_LOG.md
+++ b/client/assets/ASSET_LOG.md
@@ -5,7 +5,10 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | Asset | Source | Licence | Check |
 |---|---|---|---|
 | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
-| client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
+| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
+| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
+| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
+| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
 | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
 
@@ -24,6 +27,6 @@ Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit
 
 Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
 
-L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
+L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.
 
-Not done yet: equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).
+Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
diff --git a/client/assets/equipment/air_mover.glb b/client/assets/equipment/air_mover.glb
index 3b02414..c593fdb 100644
Binary files a/client/assets/equipment/air_mover.glb and b/client/assets/equipment/air_mover.glb differ
diff --git a/client/assets/equipment/dehumidifier.glb b/client/assets/equipment/dehumidifier.glb
index b42e53b..596e24d 100644
Binary files a/client/assets/equipment/dehumidifier.glb and b/client/assets/equipment/dehumidifier.glb differ
diff --git a/client/assets/equipment/equipment-manifest.json b/client/assets/equipment/equipment-manifest.json
index 9d4d735..0ac4659 100644
--- a/client/assets/equipment/equipment-manifest.json
+++ b/client/assets/equipment/equipment-manifest.json
@@ -4,40 +4,43 @@
     {
       "name": "air_mover",
       "file": "air_mover.glb",
-      "triangles": 68,
+      "triangles": 544,
       "dimensions_m": [
-        0.62,
-        0.44,
-        0.4
+        0.406,
+        0.405,
+        0.495
       ],
-      "sha256": "ad30994c15d5e7c3304a672dc095ffd0037e18ff2e2616de441380c5509db3d8",
-      "source": "tools/build_equipment.py (modelled from primitives)",
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "01e521c216330f8033b3ad58a3a05f8cc2897ff642950e943372bcf05b02de06",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
     },
     {
       "name": "dehumidifier",
       "file": "dehumidifier.glb",
-      "triangles": 24,
+      "triangles": 592,
       "dimensions_m": [
-        0.4,
-        0.3,
-        0.71
+        0.61,
+        0.571,
+        1.029
       ],
-      "sha256": "d188f3bd48ac92230c5ab2c1c35d50b86f6e31fe348c019a080fac6812cd85b4",
-      "source": "tools/build_equipment.py (modelled from primitives)",
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "6077d2fa3b930b0c971487ea41a12b310e525feb2e7887c37758a60250c5fde9",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
     },
     {
       "name": "moisture_meter",
       "file": "moisture_meter.glb",
-      "triangles": 36,
+      "triangles": 136,
       "dimensions_m": [
-        0.07,
-        0.17,
-        0.06
+        0.049,
+        0.18,
+        0.028
       ],
-      "sha256": "5643fd2b81ab5d8fe815fc4a6207cbfc183f7dda52fb5c4b0f6373fcafbe356d",
-      "source": "tools/build_equipment.py (modelled from primitives)",
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "6c2fc683dcdb3f234060dc7eaa228fe97c2d3932bbd1d156874cd1a6e365174d",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
     }
   ]
diff --git a/client/assets/equipment/moisture_meter.glb b/client/assets/equipment/moisture_meter.glb
index 2dde45b..629b633 100644
Binary files a/client/assets/equipment/moisture_meter.glb and b/client/assets/equipment/moisture_meter.glb differ
diff --git a/client/assets/equipment/real-dimensions.json b/client/assets/equipment/real-dimensions.json
new file mode 100644
index 0000000..fd4f5d0
--- /dev/null
+++ b/client/assets/equipment/real-dimensions.json
@@ -0,0 +1,29 @@
+{
+  "purpose": "Real class dimensions for each equipment prop (R2, docs/REALISM-GROWTH-PLAN.md). tools/check_kit.py reads each .glb's size from its vertex positions and requires every axis within tolerance of size_m. tools/build_equipment.py does not read this file, so the builder cannot set its own target.",
+  "axes": "size_m is [x, y, z] in the GLB (glTF, y up): x = width, y = height, z = depth. In Godot the prop's front faces +z (toward the owner camera).",
+  "tolerance": 0.1,
+  "read_on": "2026-10-12",
+  "pieces": {
+    "air_mover.glb": {
+      "class": "centrifugal (snail-shell) carpet air mover, 1/2 hp, with handle",
+      "reference": "B-Air VP-50H",
+      "published": "16 in x 16 in x 19.5 in (L x W x H)",
+      "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",
+      "size_m": [0.406, 0.495, 0.406]
+    },
+    "dehumidifier.glb": {
+      "class": "low-grain refrigerant (LGR) commercial dehumidifier on wheels",
+      "reference": "Dri-Eaz LGR 3500i (F411)",
+      "published": "24 in W x 40.5 in H x 23 in D",
+      "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",
+      "size_m": [0.610, 1.029, 0.584]
+    },
+    "moisture_meter.glb": {
+      "class": "hand-held pin moisture meter, lying flat",
+      "reference": "Protimeter Mini (BLD2000)",
+      "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
+      "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
+      "size_m": [0.049, 0.028, 0.180]
+    }
+  }
+}
diff --git a/client/harness/scene_audit.gd b/client/harness/scene_audit.gd
index 69cba3a..3723c49 100644
--- a/client/harness/scene_audit.gd
+++ b/client/harness/scene_audit.gd
@@ -14,7 +14,8 @@ extends SceneTree
 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
-##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
+##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
+##     note 3; equipment since R2);
 ##   - the five area anchors and their labels exist;
 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
 ##     Phase 5 inventory totals deferred to L1.
@@ -105,8 +106,7 @@ func audit(world: Node, label: String) -> int:
 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 				continue
 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
-			if src.begins_with(RWHomeBase.KIT):
-				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
+			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 	for id in RWTypes.AREAID_ALL:
 		if world.find_child("area_" + id, true, false) == null:
 			_fail("%s: area %s missing" % [label, id])
@@ -351,3 +351,24 @@ func _controls(scene: RWHomeBase) -> void:
 		print("control UVs at half scale: caught")
 	else:
 		_fail("control not caught: UVs at half scale")
+
+	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
+	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
+	w = scene.build_world()
+	var dh := _first(w, "dehumidifier.glb")
+	var dh_path: String = dh.mesh.resource_path
+	var dh_real: Mesh = dh.mesh
+	var fake := ArrayMesh.new()
+	for s in dh_real.get_surface_count():
+		var a := dh_real.surface_get_arrays(s)
+		var half := PackedVector2Array()
+		for uv in a[Mesh.ARRAY_TEX_UV]:
+			half.append(uv * 0.5)
+		a[Mesh.ARRAY_TEX_UV] = half
+		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
+	fake.take_over_path(dh_path)
+	dh.mesh = fake
+	for s in fake.get_surface_count():
+		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
+	_control("equipment UVs at half scale", w, "not in metres")
+	dh_real.take_over_path(dh_path)
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index de47afc..6ecf55a 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -39,7 +39,7 @@ const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6],
 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
-	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
 ]
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
diff --git a/docs/HANDOFF.md b/docs/HANDOFF.md
index 512c2e4..bc6db92 100644
--- a/docs/HANDOFF.md
+++ b/docs/HANDOFF.md
@@ -1,6 +1,18 @@
 # HANDOFF — Restoration World
 
-## Session 6: R1 lighting pass (read this first)
+## Session 6, part 2: R2 equipment at real scale (read this first)
+
+Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.
+
+- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
+- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
+- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
+- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
+- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
+- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
+- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.
+
+## Session 6: R1 lighting pass
 
 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
 
diff --git a/docs/checks/R2-REVIEW-PROMPT.md b/docs/checks/R2-REVIEW-PROMPT.md
new file mode 100644
index 0000000..21960fb
--- /dev/null
+++ b/docs/checks/R2-REVIEW-PROMPT.md
@@ -0,0 +1,26 @@
+# R2 review brief (cross-vendor, equipment at real scale)
+
+This is a quality-assurance review of step R2 of docs/REALISM-GROWTH-PLAN.md: the three equipment props are rebuilt at the real size of their class, and the checkers prove size, face direction and UVs from the files.
+
+You are an independent reviewer. R1 (lighting) was cleared by review round 2 (receipts/R1/round2-codex.md, reviewed head 6ce1729). Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R2). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
+
+What changed (compare with a72a096: `git diff a72a096 -- client tools docs`):
+- client/assets/equipment/real-dimensions.json (new): the real class size of each prop with its published figures and a source URL. Brand models are size references only and are not shown in the game. tools/build_equipment.py does not read this file.
+- tools/build_equipment.py: rebuilds the air mover, dehumidifier and moisture meter in Blender 4.5 at those sizes, with more parts, every part a closed solid, and metre UVs on every triangle (each triangle unfolded flat in its own plane). The three .glb files and equipment-manifest.json are its output.
+- tools/check_kit.py: for equipment, reads the size from the vertex positions (not the accessor min/max) and requires every axis within 10 percent of the real size; refuses a node transform; requires every closed part to be wound consistently (each edge once in each direction) with a positive signed volume, and every vertex normal on the outward side; requires UVs. Five new controls.
+- client/harness/scene_audit.gd: the metre-UV check now covers equipment as well as the kit; one new control.
+- client/levels/l1_home_base/home_base.gd: the two drying-storage dehumidifiers moved apart so the real-width units do not overlap. Nothing else in the scene changed.
+- The L1 note said the dehumidifier was inside-out. R2 measured the old file and found it was not; HANDOFF and ASSET_LOG say so.
+- Evidence: receipts/R2/ holds the filmed run on the R2 commit (level-run.json, checkpoints/*.png); receipts/R1/checkpoints/*.png are the frames before R2. The Phase 4 gate (receipts/phase4/) and done-gate contract v8 (seven criteria: the six R1 criteria plus the mesh inventory check) ran on this commit.
+
+Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), client/assets/ASSET_LOG.md, client/assets/equipment/real-dimensions.json, client/assets/equipment/equipment-manifest.json, tools/build_equipment.py, tools/check_kit.py, client/harness/scene_audit.gd, client/levels/l1_home_base/home_base.gd, receipts/R2/* (open every PNG and compare with receipts/R1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Blender 4.5: C:/Program Files/Blender Foundation/Blender 4.5/blender.exe. Do not change tracked files.
+
+Check each requirement and say whether the evidence supports it:
+1. Real size: does each recorded size match its cited source, and does each built file match the recorded size? Is the axis mapping right (GLB x width, y height, z depth)? Could a file at the wrong size, or with a node scale, pass check_kit?
+2. Face direction: could an inside-out part, a single flipped face, or inward normals pass? Is the claim that the old dehumidifier was not inside-out supported?
+3. UVs: do the equipment UVs measure metres, and does the scene audit now check them on equipment? Does each new control fail for its own reason?
+4. Look: compare each R2 checkpoint frame with its R1 frame. Is the equipment recognisable by type and at a believable size next to the walls and doors? Is anything harder to read, clipped or overlapping? Name what still makes it read as unreal.
+5. Scope: did anything other than the equipment files, the two placements and the checkers change (service, rules, HUD, labels, camera, lighting, kit, materials)? Do all L1 and R1 checks still pass?
+6. Assets and spend: was any file downloaded, bought or generated outside the build script? Is ASSET_LOG accurate per file? Any credential, publishing step, or real person or business shown in the game.
+
+Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 10540a8..9cb61cf 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -1,8 +1,13 @@
-"""Builds the core training-equipment props (Phase 5, UNI-2952) headless in Blender, one .glb each.
+"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).
 
 Run:  blender --background --python tools/build_equipment.py -- <out dir>
-Simple low-poly stand-ins modelled from primitives in this script (source: this script, licence: project-owned).
-Origin sits at floor level, centred. Writes <out dir>/equipment-manifest.json.
+Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
+R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
+this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
+faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
+UV as in metres), the same rule as the room kit.
+Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
+owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
 """
 import bpy
 import bmesh
@@ -21,41 +26,109 @@ def clear():
     bpy.ops.object.delete()
 
 
-def make(name, build):
-    bm = bmesh.new()
-    build(bm)
-    mesh = bpy.data.meshes.new(name)
-    bm.to_mesh(mesh)
-    bm.free()
-    obj = bpy.data.objects.new(name, mesh)
-    bpy.context.collection.objects.link(obj)
-    return obj
-
-
-def box(bm, size, center):
-    bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
-
-
-def cylinder(bm, radius, depth, center, segments=12):
-    bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
-                          matrix=Matrix.Translation(center))
-
-
-def air_mover(bm):  # snail-shell blower on the floor
-    cylinder(bm, 0.22, 0.30, Vector((0, 0, 0.25)))
-    box(bm, (0.30, 0.20, 0.18), Vector((0.25, 0, 0.18)))
-    box(bm, (0.08, 0.40, 0.05), Vector((0, 0, 0.025)))
-
-
-def dehumidifier(bm):  # upright box with a top handle
-    box(bm, (0.40, 0.30, 0.65), Vector((0, 0, 0.325)))
-    box(bm, (0.25, 0.04, 0.04), Vector((0, 0, 0.69)))
-
-
-def moisture_meter(bm):  # hand-held meter lying flat
-    box(bm, (0.07, 0.16, 0.025), Vector((0, 0, 0.0125)))
-    box(bm, (0.01, 0.01, 0.06), Vector((0.015, 0.085, 0.03)))
-    box(bm, (0.01, 0.01, 0.06), Vector((-0.015, 0.085, 0.03)))
+def box(bm, lo, hi, bevel=0.0):
+    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
+    size = Vector(hi) - Vector(lo)
+    center = (Vector(hi) + Vector(lo)) / 2
+    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
+    if bevel > 0:
+        verts = made["verts"]
+        edges = list({e for v in verts for e in v.link_edges})
+        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)
+
+
+def cylinder(bm, radius, lo, hi, axis, center, segments=20):
+    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
+    depth = hi - lo
+    mid = (lo + hi) / 2
+    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
+    at = Vector(center)
+    at["xyz".index(axis)] = mid
+    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
+                                 matrix=Matrix.Translation(at) @ rot)
+    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
+    for f in {f for v in made["verts"] for f in v.link_faces}:
+        f.normal_update()
+        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat
+
+
+def prism(bm, profile_xz, y0, y1):
+    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
+    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
+    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
+        f.normal_update()
+        f.smooth = abs(f.normal.y) < 0.5
+
+
+def air_mover(bm):
+    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
+    cx, cz = -0.023, 0.235  # scroll centre
+    pts = []
+    steps = 28
+    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
+        t = 1.5 * math.pi * k / steps
+        r = 0.150 + 0.045 * k / steps
+        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
+    x_out = 0.203
+    bottom = pts[-1][1]
+    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
+    prism(bm, profile, -0.13, 0.13)
+    for side in (-1, 1):  # air inlets on both sides
+        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
+        cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
+    cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
+    for y in (-0.2025, 0.1675):  # skids
+        box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
+    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
+        box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
+    for x in (-0.12, 0.10):  # handle posts and bar
+        box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
+    cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
+
+
+def dehumidifier(bm):
+    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
+    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
+    box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
+    for k in range(7):  # grille louvres
+        z = 0.33 + k * 0.07
+        box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
+    box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
+    for x in (-0.2825, 0.2825):  # rear wheels
+        cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
+    cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
+    for x in (-0.2, 0.2):  # front feet
+        box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
+    for x in (-0.2, 0.2):  # handle posts at the back
+        box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
+    cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
+
+
+def moisture_meter(bm):
+    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
+    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
+    box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
+    box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
+    box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
+    for x in (-0.008, 0.008):  # pins
+        cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
+
+
+def metre_uvs(bm):
+    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
+    uv = bm.loops.layers.uv.verify()
+    for f in bm.faces:
+        a, b, c = (l.vert.co for l in f.loops)
+        u = (b - a).normalized()
+        n = (b - a).cross(c - a).normalized()
+        w = n.cross(u)
+        for l in f.loops:
+            d = l.vert.co - a
+            l[uv].uv = (d.dot(u), d.dot(w))
 
 
 PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
@@ -66,20 +139,26 @@ def main():
     manifest = []
     for name, build in PIECES.items():
         clear()
-        obj = make(name, build)
+        bm = bmesh.new()
+        build(bm)
+        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
+        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
+        metre_uvs(bm)
+        mesh = bpy.data.meshes.new(name)
+        bm.to_mesh(mesh)
+        bm.free()
+        obj = bpy.data.objects.new(name, mesh)
+        bpy.context.collection.objects.link(obj)
         bpy.context.view_layer.objects.active = obj
         obj.select_set(True)
-        bpy.ops.object.mode_set(mode="EDIT")
-        bpy.ops.mesh.select_all(action="SELECT")
-        bpy.ops.mesh.quads_convert_to_tris()
-        bpy.ops.object.mode_set(mode="OBJECT")
         path = os.path.join(OUT, name + ".glb")
-        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB")
+        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
         with open(path, "rb") as f:
             digest = hashlib.sha256(f.read()).hexdigest()
         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
-                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "sha256": digest,
-                         "source": "tools/build_equipment.py (modelled from primitives)", "licence": "project-owned, no third-party content"})
+                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
+                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
+                         "licence": "project-owned, no third-party content"})
     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")
diff --git a/tools/check_kit.py b/tools/check_kit.py
index f70ccaa..d2be118 100644
--- a/tools/check_kit.py
+++ b/tools/check_kit.py
@@ -5,12 +5,20 @@ For every .glb under client/assets/kit and client/assets/equipment:
   - its sha256 must equal the manifest sha256;
   - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
     POSITION count / 3 when unindexed) and must equal the manifest count;
-  - kit pieces must carry TEXCOORD_0 on every primitive (equipment props carry no textures yet).
+  - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
+    that they are metres);
+  - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
+    the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
+    carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
+    once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
+    outward side of its face.
 The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
 instantiates the kit yet; a scene check belongs to L1).
 
 Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
-a wrong hash, a wrong triangle count, a primitive without UVs) and fails unless every control is caught.
+a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
+an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs) and fails unless every
+control is caught.
 """
 import hashlib
 import json
@@ -21,10 +29,14 @@ import sys
 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
 SETS = {
     "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
-    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": False},
+    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
 }
 BUDGET = 150_000
 TRIANGLES = 4  # glTF primitive.mode default
+REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
+COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
+WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
+WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
 
 
 def glb_json(path_or_bytes):
@@ -56,7 +68,117 @@ def triangles_in(doc):
     return total
 
 
-def check_set(name, files, manifest, need_uv):
+def glb_bin(raw):
+    """The BIN chunk of a GLB (empty bytes when it has none)."""
+    jl = struct.unpack_from("<I", raw, 12)[0]
+    off = 20 + jl
+    if off + 8 > len(raw):
+        return b""
+    bl, kind = struct.unpack_from("<I4s", raw, off)
+    return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""
+
+
+def glb_pack(doc, binary):
+    body = json.dumps(doc).encode("utf-8")
+    body += b" " * (-len(body) % 4)
+    binary = bytes(binary) + b"\0" * (-len(binary) % 4)
+    out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
+    return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out
+
+
+def accessor_span(doc, i):
+    """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
+    a = doc["accessors"][i]
+    bv = doc["bufferViews"][a["bufferView"]]
+    fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
+    stride = bv.get("byteStride") or struct.calcsize(fmt)
+    return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]
+
+
+def read_accessor(doc, binary, i):
+    base, stride, fmt, count = accessor_span(doc, i)
+    return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]
+
+
+def _sub(a, b):
+    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
+
+
+def _cross(a, b):
+    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
+
+
+def _dot(a, b):
+    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
+
+
+def equipment_geometry(f, doc, binary, real):
+    """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
+    wound outward with outward normals. Returns a list of problems."""
+    problems = []
+    for n in doc.get("nodes", []):
+        if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
+            problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
+    tris, normals_in = [], 0
+    for mesh in doc.get("meshes", []):
+        for pr in mesh.get("primitives", []):
+            pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
+            idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
+            nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
+            if nrm is None:
+                problems.append(f"equipment/{f}: a primitive has no vertex normals")
+            for t in range(0, len(idx) - 2, 3):
+                a, b, c = (pos[idx[t + k]] for k in range(3))
+                tris.append((a, b, c))
+                face = _cross(_sub(b, a), _sub(c, a))
+                if nrm is not None:
+                    normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
+    if not tris:
+        return problems + [f"equipment/{f}: no triangles to measure"]
+    size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
+    want = real["pieces"].get(f)
+    if want is None:
+        problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
+    else:
+        tol = real["tolerance"]
+        for axis, got, ref in zip("xyz", size, want["size_m"]):
+            if abs(got - ref) > tol * ref:
+                problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
+    if normals_in:
+        problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
+    # Closed parts: weld positions, join triangles that share a welded point, then check each part.
+    def key(p):
+        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
+    parent = {}
+
+    def root(k):
+        while parent.setdefault(k, k) != k:
+            parent[k] = parent[parent[k]]
+            k = parent[k]
+        return k
+    keyed = [tuple(key(p) for p in t) for t in tris]
+    for t in keyed:
+        for k in t[1:]:
+            parent[root(k)] = root(t[0])
+    parts = {}
+    for t, raw_t in zip(keyed, tris):
+        parts.setdefault(root(t[0]), []).append((t, raw_t))
+    for n, part in enumerate(parts.values()):
+        directed = {}
+        volume = 0.0
+        for t, (a, b, c) in part:
+            for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
+                directed[e] = directed.get(e, 0) + 1
+            volume += _dot(a, _cross(b, c)) / 6.0
+        bad = [e for e, k in directed.items() if k != 1 or directed.get((e[1], e[0]), 0) != 1]
+        if bad:
+            problems.append(f"equipment/{f}: part {n} is not closed with consistent winding ({len(bad)} edges; a flipped or missing face)")
+        elif volume <= 0:
+            problems.append(f"equipment/{f}: part {n} is inside-out (signed volume {volume:.6f} m3)")
+    return problems
+
+
+def check_set(name, files, manifest, need_uv, real=None):
     """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
     problems, derived = [], 0
     listed = {p["file"]: p for p in manifest["pieces"]}
@@ -85,6 +207,11 @@ def check_set(name, files, manifest, need_uv):
             for i, pr in enumerate(prims):
                 if "TEXCOORD_0" not in pr.get("attributes", {}):
                     problems.append(f"{name}/{f}: primitive {i} has no TEXCOORD_0 (no UVs)")
+        if real is not None:
+            try:
+                problems += equipment_geometry(f, doc, glb_bin(raw), real)
+            except Exception as ex:
+                problems.append(f"{name}/{f}: geometry unreadable ({ex})")
     return problems, derived
 
 
@@ -130,14 +257,89 @@ def controls(kit_files, kit_manifest):
     return results
 
 
+def _rehash(manifest, f, raw):
+    import copy
+    m = copy.deepcopy(manifest)
+    for p in m["pieces"]:
+        if p["file"] == f:
+            p["sha256"] = hashlib.sha256(raw).hexdigest()
+    return m
+
+
+def _edit_bin(raw, edit):
+    """Rebuild a GLB after edit(doc, bytearray BIN) changed its JSON or data in place."""
+    doc, _ = glb_json(raw)
+    binary = bytearray(glb_bin(raw))
+    edit(doc, binary)
+    return glb_pack(doc, binary)
+
+
+def equipment_controls(eq_files, eq_manifest, real):
+    """R2 controls: each plants one defect in one equipment file and must raise its own finding."""
+    results = []
+    f = "dehumidifier.glb" if "dehumidifier.glb" in eq_files else sorted(eq_files)[0]
+
+    def half_scale(doc, b):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
+                for k in range(count):
+                    v = struct.unpack_from(fmt, b, base + k * stride)
+                    struct.pack_into(fmt, b, base + k * stride, *(x * 0.5 for x in v))
+
+    def reverse(doc, b, only_first=False):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                base, stride, fmt, count = accessor_span(doc, pr["indices"])
+                for t in range(0, 3 if only_first else count - 2, 3):
+                    i1 = struct.unpack_from(fmt, b, base + (t + 1) * stride)
+                    i2 = struct.unpack_from(fmt, b, base + (t + 2) * stride)
+                    struct.pack_into(fmt, b, base + (t + 1) * stride, *i2)
+                    struct.pack_into(fmt, b, base + (t + 2) * stride, *i1)
+                if only_first:
+                    return
+
+    def flip_normals(doc, b):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["NORMAL"])
+                for k in range(count):
+                    v = struct.unpack_from(fmt, b, base + k * stride)
+                    struct.pack_into(fmt, b, base + k * stride, *(-x for x in v))
+
+    def inside_out(doc, b):
+        reverse(doc, b)
+        flip_normals(doc, b)
+
+    def no_uvs(doc, _b):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                pr["attributes"].pop("TEXCOORD_0", None)
+
+    cases = [
+        ("equipment piece at half scale", half_scale, "not within"),
+        ("inside-out equipment piece", inside_out, "inside-out"),
+        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
+        ("normals pointing inward", flip_normals, "normals point inward"),
+        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
+    ]
+    for label, edit, finding in cases:
+        bad = _edit_bin(eq_files[f], edit)
+        pr, _ = check_set("equipment", {**eq_files, f: bad}, _rehash(eq_manifest, f, bad), True, real)
+        results.append((label, any(finding in x and f in x for x in pr)))
+    return results
+
+
 def main():
     control = "--control" in sys.argv[1:]
     problems, derived = [], 0
     sets = {}
+    with open(REAL, encoding="utf-8") as fh:
+        real = json.load(fh)
     for name, spec in SETS.items():
         files, manifest = load_set(spec)
         sets[name] = (files, manifest)
-        pr, tris = check_set(name, files, manifest, spec["uv"])
+        pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
         problems += pr
         derived += tris
     if derived >= BUDGET:
@@ -148,8 +350,9 @@ def main():
         eq_files, eq_manifest = sets["equipment"]
         results = controls(kit_files, kit_manifest)[:-1]
         swapped = dict(eq_files); first = sorted(swapped)[0]; swapped[first] = kit_files[sorted(kit_files)[0]]
-        pr, _ = check_set("equipment", swapped, eq_manifest, False)
+        pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
         results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
+        results += equipment_controls(eq_files, eq_manifest, real)
         for label, caught in results:
             print(f"control {label}: {'caught' if caught else 'MISSED'}")
             if not caught:
PASS service_tests_and_typecheck
s deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 69ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 69ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 4ms[0m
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
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.520s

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
frames=10225 avg_fps=340.8 1%low=140.2 p99=3.94ms max=68.68ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
{
  "client_commit": "8f90249cb783864b4ae13a5e5b35f78417573f68",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-home-base",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    281,
    281
  ],
  "avi_sha256": "9fb07f82125ec0fb6b03a60e8781b8e9b56302a4a6cd183b82dfcd490d5b96dc",
  "avi_bytes": 33954204,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "equipment-bay": "checkpoints\\equipment-bay.png"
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
{
  "avg_fps": 144.887436941231,
  "avg_frame_ms": 6.90190965560125,
  "duration_s": 300.0,
  "frames": 43467,
  "max_frame_ms": 96.926,
  "measured_s": 300.005307,
  "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
  "one_percent_low_fps": 137.463951263815,
  "p99_frame_ms": 7.008,
  "scene": "res://levels/l1_home_base/home_base.tscn",
  "scene_verified_running": true,
  "settings": {
    "adapter": "NVIDIA GeForce GTX 1050",
    "debug_build": false,
    "driver": "vulkan",
    "godot_version": "4.7.2-stable (official)",
    "renderer": "forward_plus",
    "resolution": "1920x1080",
    "vsync": "disabled"
  },
  "stall_threshold_ms": 100.0,
  "stalls": 0,
  "warmup_s": 60.0,
  "thresholds_stated_in_advance": {
    "avg_fps_min": 60,
    "one_percent_low_fps_min": 45,
    "stall_threshold_ms": 100,
    "allowed_stalls": null
  },
  "service": "live service on 8787 during the run",
  "evaluation": {
    "mode": "record-only (before L22)",
    "would_pass": {
      "avg_fps": true,
      "one_percent_low_fps": true
    }
  }
}
{
  "actions_run": 4,
  "assertions_passed": 30,
  "assertions_run": 30,
  "checkpoints_hit": [
    "wide",
    "office",
    "equipment-bay"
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
      "id": "l1-create",
      "name": "Fictional Restorers Pty Ltd",
      "type": "create-business"
    },
    {
      "address": {
        "country": "US",
        "line1": "1 Example Street",
        "postcode": "97477",
        "region": "OR",
        "suburb": "Springfield"
      },
      "expectedRevision": 1.0,
      "id": "l1-abroad",
      "name": "Offshore Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "AU",
        "line1": "3 Fictional Lane",
        "region": "QLD",
        "suburb": "Newmarket"
      },
      "expectedRevision": 1.0,
      "id": "l1-missing",
      "name": "Incomplete Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "NZ",
        "line1": "9 Fictional Street",
        "postcode": "1011",
        "region": "Auckland",
        "suburb": "Ponsonby"
      },
      "expectedRevision": 1.0,
      "id": "l1-second",
      "name": "Second Restorers",
      "type": "create-business"
    }
  ],
  "debug_build": true,
  "display": {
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
        "id": "l1-create",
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
    },
    {
      "code": "invalid-address",
      "reason": "country-outside-au-nz",
      "replayed": false,
      "status": 400
    },
    {
      "code": "invalid-command",
      "reason": "",
      "replayed": false,
      "status": 400
    },
    {
      "code": "invalid-stage",
      "reason": "",
      "replayed": false,
      "status": 409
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
      "actual": null,
      "assertion": {
        "after_action": 0.0,
        "equals": null,
        "path": "homeBase"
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
      "actual": "AU",
      "assertion": {
        "after_action": 1.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "QLD",
      "assertion": {
        "after_action": 1.0,
        "equals": "QLD",
        "path": "business.address.region"
      },
      "passed": true
    },
    {
      "actual": "4006",
      "assertion": {
        "after_action": 1.0,
        "equals": "4006",
        "path": "business.address.postcode"
      },
      "passed": true
    },
    {
      "actual": "AUD",
      "assertion": {
        "after_action": 1.0,
        "equals": "AUD",
        "path": "business.currency"
      },
      "passed": true
    },
    {
      "actual": "Australia/Brisbane",
      "assertion": {
        "after_action": 1.0,
        "equals": "Australia/Brisbane",
        "path": "business.timeZone"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.reputation"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.businessCredits"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.capability"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.industryContribution"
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
      "actual": "briefing",
      "assertion": {
        "after_action": 1.0,
        "equals": "briefing",
        "path": "stage"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 2.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-address",
      "assertion": {
        "after_action": 2.0,
        "equals": "invalid-address",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": "country-outside-au-nz",
      "assertion": {
        "after_action": 2.0,
        "equals": "country-outside-au-nz",
        "response": "reason"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 2.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "Fictional Restorers Pty Ltd",
      "assertion": {
        "after_action": 2.0,
        "equals": "Fictional Restorers Pty Ltd",
        "path": "business.name"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 3.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-command",
      "assertion": {
        "after_action": 3.0,
        "equals": "invalid-command",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 3.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": 409,
      "assertion": {
        "after_action": 4.0,
        "equals": 409.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-stage",
      "assertion": {
        "after_action": 4.0,
        "equals": "invalid-stage",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 4.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "AU",
      "assertion": {
        "after_action": 4.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "simulation",
      "assertion": {
        "after_action": 4.0,
        "equals": "simulation",
        "path": "source"
      },
      "passed": true
    },
    {
      "actual": "not-assessed",
      "assertion": {
        "after_action": 4.0,
        "equals": "not-assessed",
        "path": "professionalEvidence"
      },
      "passed": true
    }
  ],
  "run_file_sha256": "6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781",
  "run_id": "l1-home-base",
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
          "id": "l1-create",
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
          "id": "l1-create",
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
          "id": "l1-create",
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
          "id": "l1-create",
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
{"ok":true,"events":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"l1-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":3,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"US","line1":"1 Example Street","postcode":"97477","region":"OR","suburb":"Springfield"},"expectedRevision":1,"id":"l1-abroad","name":"Offshore Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-address","reason":"country-outside-au-nz","status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":4,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"3 Fictional Lane","region":"QLD","suburb":"Newmarket"},"expectedRevision":1,"id":"l1-missing","name":"Incomplete Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-command","reason":null,"status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":5,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"NZ","line1":"9 Fictional Street","postcode":"1011","region":"Auckland","suburb":"Ponsonby"},"expectedRevision":1,"id":"l1-second","name":"Second Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-stage","reason":null,"status":409,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}

 exited 1 in 783ms:
M	.claude/done/ACTIVE.json
A	.claude/done/work/w_0aff42f806d3/contract.json
A	.claude/done/work/w_0aff42f806d3/lock.json
M	client/assets/ASSET_LOG.md
M	client/assets/equipment/air_mover.glb
M	client/assets/equipment/dehumidifier.glb
M	client/assets/equipment/equipment-manifest.json
M	client/assets/equipment/moisture_meter.glb
A	client/assets/equipment/real-dimensions.json
M	client/harness/scene_audit.gd
M	client/levels/l1_home_base/home_base.gd
M	docs/HANDOFF.md
A	docs/checks/R2-REVIEW-PROMPT.md
A	receipts/R2/checkpoints/equipment-bay.png
A	receipts/R2/checkpoints/office.png
A	receipts/R2/checkpoints/wide.png
A	receipts/R2/l1-after-r2.json
A	receipts/R2/l1-home-base.record.json
A	receipts/R2/l1-home-base.service-evidence.json
A	receipts/R2/level-run.json
M	receipts/phase4/bench-selftest.json
M	receipts/phase4/control/run-harness.json
M	receipts/phase4/export-check.json
M	receipts/phase4/phase4-check.json
M	receipts/phase4/phase4-check.txt
M	receipts/phase4/run-harness.json
M	tools/build_equipment.py
M	tools/check_kit.py
b21b932255ce41049cf503cf0b06f58804323dae

Name       Source                                                                     
----       ------                                                                     
python.exe C:\Program Files\Python311\python.exe                                      
godot.exe  C:\Users\Disaster Recovery 4\AppData\Local\Microsoft\WinGet\Links\godot.exe



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/assets/ASSET_LOG.md'; Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'; Get-Content -LiteralPath 'receipts/R2/level-run.json'; Get-Content -LiteralPath 'receipts/R2/l1-after-r2.json'; git diff a72a096 -- client/levels/l1_home_base/home_base.gd client/harness/scene_audit.gd tools/build_equipment.py" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 297ms:
# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
PASS service_tests_and_typecheck
s deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 69ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 69ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 4ms[0m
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
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.520s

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
frames=10225 avg_fps=340.8 1%low=140.2 p99=3.94ms max=68.68ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
{
  "client_commit": "8f90249cb783864b4ae13a5e5b35f78417573f68",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-home-base",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    281,
    281
  ],
  "avi_sha256": "9fb07f82125ec0fb6b03a60e8781b8e9b56302a4a6cd183b82dfcd490d5b96dc",
  "avi_bytes": 33954204,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "equipment-bay": "checkpoints\\equipment-bay.png"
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
{
  "avg_fps": 144.887436941231,
  "avg_frame_ms": 6.90190965560125,
  "duration_s": 300.0,
  "frames": 43467,
  "max_frame_ms": 96.926,
  "measured_s": 300.005307,
  "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
  "one_percent_low_fps": 137.463951263815,
  "p99_frame_ms": 7.008,
  "scene": "res://levels/l1_home_base/home_base.tscn",
  "scene_verified_running": true,
  "settings": {
    "adapter": "NVIDIA GeForce GTX 1050",
    "debug_build": false,
    "driver": "vulkan",
    "godot_version": "4.7.2-stable (official)",
    "renderer": "forward_plus",
    "resolution": "1920x1080",
    "vsync": "disabled"
  },
  "stall_threshold_ms": 100.0,
  "stalls": 0,
  "warmup_s": 60.0,
  "thresholds_stated_in_advance": {
    "avg_fps_min": 60,
    "one_percent_low_fps_min": 45,
    "stall_threshold_ms": 100,
    "allowed_stalls": null
  },
  "service": "live service on 8787 during the run",
  "evaluation": {
    "mode": "record-only (before L22)",
    "would_pass": {
      "avg_fps": true,
      "one_percent_low_fps": true
    }
  }
}
diff --git a/client/harness/scene_audit.gd b/client/harness/scene_audit.gd
index 69cba3a..3723c49 100644
--- a/client/harness/scene_audit.gd
+++ b/client/harness/scene_audit.gd
@@ -14,7 +14,8 @@ extends SceneTree
 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
-##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
+##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
+##     note 3; equipment since R2);
 ##   - the five area anchors and their labels exist;
 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
 ##     Phase 5 inventory totals deferred to L1.
@@ -105,8 +106,7 @@ func audit(world: Node, label: String) -> int:
 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 				continue
 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
-			if src.begins_with(RWHomeBase.KIT):
-				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
+			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 	for id in RWTypes.AREAID_ALL:
 		if world.find_child("area_" + id, true, false) == null:
 			_fail("%s: area %s missing" % [label, id])
@@ -351,3 +351,24 @@ func _controls(scene: RWHomeBase) -> void:
 		print("control UVs at half scale: caught")
 	else:
 		_fail("control not caught: UVs at half scale")
+
+	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
+	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
+	w = scene.build_world()
+	var dh := _first(w, "dehumidifier.glb")
+	var dh_path: String = dh.mesh.resource_path
+	var dh_real: Mesh = dh.mesh
+	var fake := ArrayMesh.new()
+	for s in dh_real.get_surface_count():
+		var a := dh_real.surface_get_arrays(s)
+		var half := PackedVector2Array()
+		for uv in a[Mesh.ARRAY_TEX_UV]:
+			half.append(uv * 0.5)
+		a[Mesh.ARRAY_TEX_UV] = half
+		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
+	fake.take_over_path(dh_path)
+	dh.mesh = fake
+	for s in fake.get_surface_count():
+		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
+	_control("equipment UVs at half scale", w, "not in metres")
+	dh_real.take_over_path(dh_path)
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index de47afc..6ecf55a 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -39,7 +39,7 @@ const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6],
 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
-	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
 ]
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 10540a8..9cb61cf 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -1,8 +1,13 @@
-"""Builds the core training-equipment props (Phase 5, UNI-2952) headless in Blender, one .glb each.
+"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).
 
 Run:  blender --background --python tools/build_equipment.py -- <out dir>
-Simple low-poly stand-ins modelled from primitives in this script (source: this script, licence: project-owned).
-Origin sits at floor level, centred. Writes <out dir>/equipment-manifest.json.
+Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
+R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
+this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
+faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
+UV as in metres), the same rule as the room kit.
+Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
+owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
 """
 import bpy
 import bmesh
@@ -21,41 +26,109 @@ def clear():
     bpy.ops.object.delete()
 
 
-def make(name, build):
-    bm = bmesh.new()
-    build(bm)
-    mesh = bpy.data.meshes.new(name)
-    bm.to_mesh(mesh)
-    bm.free()
-    obj = bpy.data.objects.new(name, mesh)
-    bpy.context.collection.objects.link(obj)
-    return obj
-
-
-def box(bm, size, center):
-    bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
-
-
-def cylinder(bm, radius, depth, center, segments=12):
-    bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
-                          matrix=Matrix.Translation(center))
-
-
-def air_mover(bm):  # snail-shell blower on the floor
-    cylinder(bm, 0.22, 0.30, Vector((0, 0, 0.25)))
-    box(bm, (0.30, 0.20, 0.18), Vector((0.25, 0, 0.18)))
-    box(bm, (0.08, 0.40, 0.05), Vector((0, 0, 0.025)))
-
-
-def dehumidifier(bm):  # upright box with a top handle
-    box(bm, (0.40, 0.30, 0.65), Vector((0, 0, 0.325)))
-    box(bm, (0.25, 0.04, 0.04), Vector((0, 0, 0.69)))
-
-
-def moisture_meter(bm):  # hand-held meter lying flat
-    box(bm, (0.07, 0.16, 0.025), Vector((0, 0, 0.0125)))
-    box(bm, (0.01, 0.01, 0.06), Vector((0.015, 0.085, 0.03)))
-    box(bm, (0.01, 0.01, 0.06), Vector((-0.015, 0.085, 0.03)))
+def box(bm, lo, hi, bevel=0.0):
+    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
+    size = Vector(hi) - Vector(lo)
+    center = (Vector(hi) + Vector(lo)) / 2
+    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
+    if bevel > 0:
+        verts = made["verts"]
+        edges = list({e for v in verts for e in v.link_edges})
+        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)
+
+
+def cylinder(bm, radius, lo, hi, axis, center, segments=20):
+    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
+    depth = hi - lo
+    mid = (lo + hi) / 2
+    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
+    at = Vector(center)
+    at["xyz".index(axis)] = mid
+    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
+                                 matrix=Matrix.Translation(at) @ rot)
+    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
+    for f in {f for v in made["verts"] for f in v.link_faces}:
+        f.normal_update()
+        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat
+
+
+def prism(bm, profile_xz, y0, y1):
+    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
+    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
+    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
+        f.normal_update()
+        f.smooth = abs(f.normal.y) < 0.5
+
+
+def air_mover(bm):
+    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
+    cx, cz = -0.023, 0.235  # scroll centre
+    pts = []
+    steps = 28
+    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
+        t = 1.5 * math.pi * k / steps
+        r = 0.150 + 0.045 * k / steps
+        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
+    x_out = 0.203
+    bottom = pts[-1][1]
+    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
+    prism(bm, profile, -0.13, 0.13)
+    for side in (-1, 1):  # air inlets on both sides
+        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
+        cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
+    cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
+    for y in (-0.2025, 0.1675):  # skids
+        box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
+    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
+        box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
+    for x in (-0.12, 0.10):  # handle posts and bar
+        box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
+    cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
+
+
+def dehumidifier(bm):
+    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
+    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
+    box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
+    for k in range(7):  # grille louvres
+        z = 0.33 + k * 0.07
+        box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
+    box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
+    for x in (-0.2825, 0.2825):  # rear wheels
+        cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
+    cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
+    for x in (-0.2, 0.2):  # front feet
+        box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
+    for x in (-0.2, 0.2):  # handle posts at the back
+        box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
+    cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
+
+
+def moisture_meter(bm):
+    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
+    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
+    box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
+    box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
+    box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
+    for x in (-0.008, 0.008):  # pins
+        cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
+
+
+def metre_uvs(bm):
+    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
+    uv = bm.loops.layers.uv.verify()
+    for f in bm.faces:
+        a, b, c = (l.vert.co for l in f.loops)
+        u = (b - a).normalized()
+        n = (b - a).cross(c - a).normalized()
+        w = n.cross(u)
+        for l in f.loops:
+            d = l.vert.co - a
+            l[uv].uv = (d.dot(u), d.dot(w))
 
 
 PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
@@ -66,20 +139,26 @@ def main():
     manifest = []
     for name, build in PIECES.items():
         clear()
-        obj = make(name, build)
+        bm = bmesh.new()
+        build(bm)
+        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
+        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
+        metre_uvs(bm)
+        mesh = bpy.data.meshes.new(name)
+        bm.to_mesh(mesh)
+        bm.free()
+        obj = bpy.data.objects.new(name, mesh)
+        bpy.context.collection.objects.link(obj)
         bpy.context.view_layer.objects.active = obj
         obj.select_set(True)
-        bpy.ops.object.mode_set(mode="EDIT")
-        bpy.ops.mesh.select_all(action="SELECT")
-        bpy.ops.mesh.quads_convert_to_tris()
-        bpy.ops.object.mode_set(mode="OBJECT")
         path = os.path.join(OUT, name + ".glb")
-        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB")
+        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
         with open(path, "rb") as f:
             digest = hashlib.sha256(f.read()).hexdigest()
         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
-                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "sha256": digest,
-                         "source": "tools/build_equipment.py (modelled from primitives)", "licence": "project-owned, no third-party content"})
+                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
+                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
+                         "licence": "project-owned, no third-party content"})
     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")

web search: 
web search: https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890
web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; names=['tools/build_equipment.py','client/levels/l1_home_base/home_base.gd','client/harness/scene_audit.gd']; [(print('\\nFILE '+n),[print(str(i)+': '+l) for i,l in enumerate(Path(n).read_text(encoding='utf-8').splitlines(),1)]) for n in names]\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"import json; from pathlib import Path; paths=['receipts/R2/l1-home-base.record.json','receipts/R2/l1-home-base.service-evidence.json']; [(print(p),print(json.dumps(json.loads(Path(p).read_text()),indent=2)[:4500])) for p in paths]; print('HANDOFF'); print('\\n'.join(Path('docs/HANDOFF.md').read_text(encoding='utf-8').splitlines()[:22]))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 236ms:

FILE tools/build_equipment.py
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
67: def air_mover(bm):
68:     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
69:     cx, cz = -0.023, 0.235  # scroll centre
70:     pts = []
71:     steps = 28
72:     for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
73:         t = 1.5 * math.pi * k / steps
74:         r = 0.150 + 0.045 * k / steps
75:         pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
76:     x_out = 0.203
77:     bottom = pts[-1][1]
78:     profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
79:     prism(bm, profile, -0.13, 0.13)
80:     for side in (-1, 1):  # air inlets on both sides
81:         lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
82:         cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
83:     cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
84:     for y in (-0.2025, 0.1675):  # skids
85:         box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
86:     for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
87:         box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
88:     for x in (-0.12, 0.10):  # handle posts and bar
89:         box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
90:     cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
91: 
92: 
93: def dehumidifier(bm):
94:     """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
95:     box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
96:     box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
97:     for k in range(7):  # grille louvres
98:         z = 0.33 + k * 0.07
99:         box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
100:     box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
101:     for x in (-0.2825, 0.2825):  # rear wheels
102:         cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
103:     cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
104:     for x in (-0.2, 0.2):  # front feet
105:         box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
106:     for x in (-0.2, 0.2):  # handle posts at the back
107:         box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
108:     cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
109: 
110: 
111: def moisture_meter(bm):
112:     """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
113:     box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
114:     box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
115:     box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
116:     box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
117:     for x in (-0.008, 0.008):  # pins
118:         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
119: 
120: 
121: def metre_uvs(bm):
122:     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
123:     uv = bm.loops.layers.uv.verify()
124:     for f in bm.faces:
125:         a, b, c = (l.vert.co for l in f.loops)
126:         u = (b - a).normalized()
127:         n = (b - a).cross(c - a).normalized()
128:         w = n.cross(u)
129:         for l in f.loops:
130:             d = l.vert.co - a
131:             l[uv].uv = (d.dot(u), d.dot(w))
132: 
133: 
134: PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
135: 
136: 
137: def main():
138:     os.makedirs(OUT, exist_ok=True)
139:     manifest = []
140:     for name, build in PIECES.items():
141:         clear()
142:         bm = bmesh.new()
143:         build(bm)
144:         bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
145:         bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
146:         metre_uvs(bm)
147:         mesh = bpy.data.meshes.new(name)
148:         bm.to_mesh(mesh)
149:         bm.free()
150:         obj = bpy.data.objects.new(name, mesh)
151:         bpy.context.collection.objects.link(obj)
152:         bpy.context.view_layer.objects.active = obj
153:         obj.select_set(True)
154:         path = os.path.join(OUT, name + ".glb")
155:         bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
156:         with open(path, "rb") as f:
157:             digest = hashlib.sha256(f.read()).hexdigest()
158:         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
159:                          "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
160:                          "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
161:                          "licence": "project-owned, no third-party content"})
162:     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
163:         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
164:     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")
165: 
166: 
167: main()

FILE client/levels/l1_home_base/home_base.gd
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
17: 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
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
39: ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
40: const EQUIPMENT_PLACES := [
41: 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
42: 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
43: ]
44: ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
45: const VIEWS := {
46: 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
47: 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
48: 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
49: 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
50: }
51: const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
52: const TILT_ZOOM_S := 3.0
53: const VIEW_MOVE_S := 1.0
54: const REFRESH_S := 1.0
55: 
56: signal camera_arrived
57: 
58: var _client: RWServiceClient
59: var _hud: RWHud
60: var _cam: Camera3D
61: var _labels := {}
62: var _from: Array = []
63: var _to: Array = []
64: var _t := 0.0
65: var _dur := 0.0
66: var _moving := false
67: 
68: 
69: func _ready() -> void:
70: 	add_child(build_world())
71: 	add_child(build_environment())
72: 	add_child(build_sun())
73: 	_cam = Camera3D.new()
74: 	add_child(_cam)
75: 	_cam.make_current()
76: 	_set_pose(VIEWS["wide-start"])
77: 	_hud = RWHud.new()
78: 	add_child(_hud)
79: 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
80: 	_client = RWServiceClient.new(url)
81: 	add_child(_client)
82: 	_client.state_changed.connect(_show)
83: 	var timer := Timer.new()
84: 	timer.wait_time = REFRESH_S
85: 	timer.autostart = true
86: 	timer.timeout.connect(func() -> void: _client.refresh())
87: 	add_child(timer)
88: 	await refresh()
89: 	await show_view("wide", TILT_ZOOM_S)
90: 
91: 
92: ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
93: static func build_environment() -> WorldEnvironment:
94: 	var env := WorldEnvironment.new()
95: 	env.name = "Environment"
96: 	env.environment = load(ENVIRONMENT)
97: 	return env
98: 
99: 
100: ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
101: ## The physical sky takes its sun position and colour from this light.
102: static func build_sun() -> DirectionalLight3D:
103: 	var sun := DirectionalLight3D.new()
104: 	sun.name = "Sun"
105: 	sun.rotation_degrees = Vector3(-55, 35, 0)
106: 	sun.light_color = Color(1.0, 0.96, 0.9)
107: 	sun.light_energy = 1.3
108: 	sun.light_angular_distance = 0.5
109: 	sun.shadow_enabled = true
110: 	sun.directional_shadow_max_distance = 60.0
111: 	return sun
112: 
113: 
114: ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
115: func build_world() -> Node3D:
116: 	var world := Node3D.new()
117: 	world.name = "World"
118: 	for id in AREAS:
119: 		var area := Node3D.new()
120: 		area.name = "area_" + id  # ":" is not allowed in a node name
121: 		var anchor: Array = AREAS[id]["anchor"]
122: 		area.position = Vector3(anchor[0], 0, anchor[1])
123: 		world.add_child(area)
124: 		for cell in AREAS[id]["floors"]:
125: 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
126: 		var label := Label3D.new()
127: 		label.name = "label_" + id
128: 		label.text = ""
129: 		label.font_size = 64
130: 		label.pixel_size = 0.005
131: 		label.outline_size = 12
132: 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
133: 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
134: 		world.add_child(label)
135: 	for w in WALLS:
136: 		world.add_child(_place(w[0], w[1], w[2], w[3]))
137: 	for p in POSTS:
138: 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
139: 	for e in EQUIPMENT_PLACES:
140: 		world.add_child(_place(e[0], e[1], e[2], e[3]))
141: 	return world
142: 
143: 
144: ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
145: func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
146: 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
147: 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
148: 	piece.position = Vector3(x, 0, z)
149: 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
150: 	var mat: Material = load(MATERIALS[KIND[file]])
151: 	for mi in _meshes(piece, []):
152: 		for i in mi.mesh.get_surface_count():
153: 			mi.set_surface_override_material(i, mat)
154: 	return piece
155: 
156: 
157: static func _meshes(node: Node, out: Array) -> Array:
158: 	if node is MeshInstance3D:
159: 		out.append(node)
160: 	for child in node.get_children():
161: 		_meshes(child, out)
162: 	return out
163: 
164: 
165: ## Reads the service and renders what it returned.
166: func refresh() -> Dictionary:
167: 	return await _client.refresh()
168: 
169: 
170: func _show(state: Dictionary) -> void:
171: 	_hud.show_state(state)
172: 	var areas: Array = []
173: 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
174: 		areas = state.homeBase.get("areas", [])
175: 	for id in AREAS:
176: 		var text := ""
177: 		for a in areas:
178: 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
179: 				text = String(a.get("label", ""))
180: 		var label: Label3D = get_node_or_null("World/label_" + id)
181: 		if label != null:
182: 			label.text = text
183: 
184: 
185: ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
186: func displayed_state() -> Dictionary:
187: 	var shown := _hud.displayed()
188: 	var labels := {}
189: 	for id in AREAS:
190: 		var label: Label3D = get_node_or_null("World/label_" + id)
191: 		labels[id] = label.text if label != null else ""
192: 	shown["area_labels"] = labels
193: 	return shown
194: 
195: 
196: ## Moves the owner camera to a named view over `seconds`, then returns.
197: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
198: 	if not VIEWS.has(view):
199: 		push_error("unknown camera view: " + view)
200: 		return
201: 	_from = [_cam.position, _target(), _cam.fov]
202: 	_to = VIEWS[view]
203: 	_t = 0.0
204: 	_dur = maxf(seconds, 0.001)
205: 	_moving = true
206: 	await camera_arrived
207: 
208: 
209: ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
210: func camera_ready() -> void:
211: 	if _moving:
212: 		await camera_arrived
213: 
214: 
215: func _process(delta: float) -> void:
216: 	if not _moving:
217: 		return
218: 	_t = minf(_t + delta, _dur)
219: 	var k := smoothstep(0.0, 1.0, _t / _dur)
220: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
221: 	if _t >= _dur:
222: 		_moving = false
223: 		camera_arrived.emit()
224: 
225: 
226: func _set_pose(pose: Array) -> void:
227: 	_cam.position = pose[0]
228: 	_cam.look_at(pose[1])
229: 	_cam.fov = pose[2]
230: 	set_meta("look_target", pose[1])
231: 
232: 
233: func _target() -> Vector3:
234: 	return get_meta("look_target", Vector3.ZERO)

FILE client/harness/scene_audit.gd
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
19: ##   - the five area anchors and their labels exist;
20: ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
21: ##     Phase 5 inventory totals deferred to L1.
22: ## `--control` plants single defects and fails unless each raises its own named finding.
23: ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
24: 
25: const SCENE := "res://levels/l1_home_base/home_base.tscn"
26: const BUDGET := 150000
27: const UV_TOL := 0.002
28: 
29: var fails: Array[String] = []
30: ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
31: var _reference := {}
32: ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
33: var _disk := {}
34: 
35: 
36: func _fail(msg: String) -> void:
37: 	fails.append(msg)
38: 	printerr("FAIL: ", msg)
39: 
40: 
41: func _init() -> void:
42: 	if not ResourceLoader.exists(SCENE):
43: 		printerr("scene missing: ", SCENE)
44: 		quit(2)
45: 		return
46: 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
47: 	_load_reference()
48: 	var world := scene.build_world()
49: 	var triangles := audit(world, "home base")
50: 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
51: 	world.free()
52: 	if "--control" in OS.get_cmdline_user_args():
53: 		_controls(scene)
54: 	scene.free()
55: 	if fails.is_empty():
56: 		print("SCENE AUDIT: PASS")
57: 		quit(0)
58: 	else:
59: 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
60: 		quit(1)
61: 
62: 
63: ## Audits one built world. Returns the on-screen triangle total.
64: func audit(world: Node, label: String) -> int:
65: 	var total := 0
66: 	var meshes: Array = RWHomeBase._meshes(world, [])
67: 	if meshes.is_empty():
68: 		_fail("%s: no meshes" % label)
69: 	for node: Node in _visuals(world, []):
70: 		if not (node is MeshInstance3D or node is Label3D):
71: 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
72: 	for mi: MeshInstance3D in meshes:
73: 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
74: 		if mi.mesh == null:
75: 			_fail("%s: no mesh" % where)
76: 			continue
77: 		if mi.material_override != null or mi.material_overlay != null:
78: 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
79: 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
80: 		var scale := _world_basis(mi, world).get_scale()
81: 		if not scale.is_equal_approx(Vector3.ONE):
82: 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
83: 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
84: 		var file := src.get_file()
85: 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
86: 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
87: 			continue
88: 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
89: 		if mi.mesh.get_surface_count() == 0:
90: 			_fail("%s: %s has no geometry" % [where, file])
91: 			continue
92: 		for s in mi.mesh.get_surface_count():
93: 			var mat := mi.get_surface_override_material(s)
94: 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
95: 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
96: 			elif mat.resource_path != want:
97: 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
98: 			elif not _same_material(mat, _from_disk(want)):
99: 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
100: 			var arrays := mi.mesh.surface_get_arrays(s)
101: 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
102: 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
103: 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
104: 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
105: 			if verts.is_empty():
106: 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
107: 				continue
108: 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
109: 			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
110: 	for id in RWTypes.AREAID_ALL:
111: 		if world.find_child("area_" + id, true, false) == null:
112: 			_fail("%s: area %s missing" % [label, id])
113: 		if world.find_child("label_" + id, true, false) == null:
114: 			_fail("%s: label for area %s missing" % [label, id])
115: 	if total >= BUDGET:
116: 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
117: 	return total
118: 
119: 
120: ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
121: func _check_uv(arrays: Array, where: String) -> void:
122: 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
123: 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
124: 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
125: 	if uvs.size() != verts.size():
126: 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
127: 		return
128: 	var n := idx.size() if not idx.is_empty() else verts.size()
129: 	for t in range(0, n - 2, 3):
130: 		for e in 3:
131: 			var a := idx[t + e] if not idx.is_empty() else t + e
132: 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
133: 			var metres := verts[a].distance_to(verts[b])
134: 			var uv := uvs[a].distance_to(uvs[b])
135: 			if absf(metres - uv) > UV_TOL:
136: 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
137: 				return
138: 
139: 
140: ## Loads every audited .glb from disk and records the hash of each surface's arrays.
141: func _load_reference() -> void:
142: 	for file in RWHomeBase.KIND:
143: 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
144: 		var hashes: Array = []
145: 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
146: 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
147: 			for s in mi.mesh.get_surface_count():
148: 				hashes.append(_arrays_hash(mi.mesh, s))
149: 		piece.free()
150: 		_reference[file] = hashes
151: 
152: 
153: ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
154: ## (review L1 round 3, note 6).
155: static func _arrays_hash(mesh: Mesh, s: int) -> String:
156: 	var ctx := HashingContext.new()
157: 	ctx.start(HashingContext.HASH_SHA256)
158: 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
159: 	return ctx.finish().hex_encode()
160: 
161: 
162: ## Every node that draws, whatever its class.
163: static func _visuals(node: Node, out: Array) -> Array:
164: 	if node is VisualInstance3D:
165: 		out.append(node)
166: 	for child in node.get_children():
167: 		_visuals(child, out)
168: 	return out
169: 
170: 
171: ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
172: func _from_disk(path: String) -> Material:
173: 	if not _disk.has(path):
174: 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
175: 	return _disk[path]
176: 
177: 
178: ## Same class and every stored property equal (resources compared by their path).
179: static func _same_material(a: Material, b: Material) -> bool:
180: 	if a == null or b == null or a.get_class() != b.get_class():
181: 		return false
182: 	for prop in b.get_property_list():
183: 		var name: String = prop.name
184: 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
185: 			continue
186: 		if _comparable(a.get(name)) != _comparable(b.get(name)):
187: 			return false
188: 	return true
189: 
190: 
191: static func _comparable(v: Variant) -> Variant:
192: 	if v is Resource:
193: 		return (v as Resource).resource_path
194: 	return v
195: 
196: 
197: ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
198: ## scene tree, so this walks the parents by hand.
199: static func _world_basis(node: Node3D, _world: Node) -> Basis:
200: 	var basis := node.transform.basis
201: 	var p := node.get_parent()
202: 	while p != null:
203: 		if p is Node3D:
204: 			basis = (p as Node3D).transform.basis * basis
205: 		p = p.get_parent()
206: 	return basis
207: 
208: 
209: func _control(label: String, world: Node, needle: String) -> void:
210: 	var before := fails.size()
211: 	audit(world, "<control: %s>" % label)
212: 	var found := false
213: 	for i in range(before, fails.size()):
214: 		if fails[i].contains(needle):
215: 			found = true
216: 	fails.resize(before)
217: 	world.free()
218: 	if found:
219: 		print("control %s: caught" % label)
220: 	else:
221: 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
222: 
223: 
224: func _first(world: Node, file: String) -> MeshInstance3D:
225: 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
226: 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
227: 			return mi
228: 	return null
229: 
230: 
231: func _controls(scene: RWHomeBase) -> void:
232: 	var w := scene.build_world()
233: 	var before := fails.size()
234: 	audit(w, "<control: untouched world>")
235: 	if fails.size() != before:
236: 		_fail("control baseline: the untouched world produced findings")
237: 	w.free()
238: 
239: 	w = scene.build_world()
240: 	var cube := MeshInstance3D.new()
241: 	cube.mesh = BoxMesh.new()
242: 	w.add_child(cube)
243: 	_control("placeholder cube", w, "not from the audited kit")
244: 
245: 	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
246: 	w = scene.build_world()
247: 	w.add_child(CSGBox3D.new())
248: 	_control("CSG box in the world", w, "cannot check")
249: 
250: 	w = scene.build_world()
251: 	var mmi := MultiMeshInstance3D.new()
252: 	var mm := MultiMesh.new()
253: 	mm.transform_format = MultiMesh.TRANSFORM_3D
254: 	mm.mesh = BoxMesh.new()
255: 	mm.instance_count = 1
256: 	mmi.multimesh = mm
257: 	w.add_child(mmi)
258: 	_control("MultiMesh of boxes in the world", w, "cannot check")
259: 
260: 	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
261: 	w = scene.build_world()
262: 	var lines := MeshInstance3D.new()
263: 	var lm := ArrayMesh.new()
264: 	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
265: 	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
266: 	lines.mesh = lm
267: 	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
268: 	w.add_child(lines)
269: 	_control("audited floor arrays drawn as lines", w, "does not match the audited file")
270: 
271: 	w = scene.build_world()
272: 	var floor := _first(w, "floor_2x2.glb")
273: 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
274: 	_control("floor with the wall material", w, "wrong material")
275: 
276: 	w = scene.build_world()
277: 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
278: 	_control("unaudited material on a wall", w, "not an audited material")
279: 
280: 	w = scene.build_world()
281: 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
282: 	_control("no material on a post", w, "not an audited material")
283: 
284: 	w = scene.build_world()
285: 	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
286: 	_control("material_override on a floor", w, "material_override")
287: 
288: 	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
289: 	w = scene.build_world()
290: 	var forged := MeshInstance3D.new()
291: 	var am := ArrayMesh.new()
292: 	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
293: 	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
294: 	forged.mesh = am
295: 	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
296: 	w.add_child(forged)
297: 	_control("procedural mesh carrying an audited path", w, "does not match the audited file")
298: 
299: 	w = scene.build_world()
300: 	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
301: 	_control("kit instance scaled by two", w, "is scaled")
302: 
303: 	w = scene.build_world()
304: 	w.scale = Vector3(2, 2, 2)
305: 	_control("World root scaled by two", w, "is scaled")
306: 
307: 	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
308: 	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
309: 	w = scene.build_world()
310: 	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
311: 	var forged_mat := ShaderMaterial.new()
312: 	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
313: 	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
314: 	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
315: 	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
316: 	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
317: 	w = scene.build_world()
318: 	var clean_from := fails.size()
319: 	audit(w, "<control aftermath: untouched world after the path takeover>")
320: 	w.free()
321: 	if fails.size() != clean_from:
322: 		_fail("control aftermath: the path takeover leaked into later worlds")
323: 
324: 	w = scene.build_world()
325: 	w.find_child("area_office", true, false).free()
326: 	_control("office anchor removed", w, "area office missing")
327: 
328: 	w = scene.build_world()
329: 	var post := _first(w, "corner_post.glb")
330: 	var empty := ArrayMesh.new()
331: 	empty.take_over_path(post.mesh.resource_path)
332: 	post.mesh = empty
333: 	_control("kit mesh with no geometry", w, "has no geometry")
334: 
335: 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
336: 	w = scene.build_world()
337: 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
338: 	var scaled := PackedVector2Array()
339: 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
340: 		scaled.append(uv * 0.5)
341: 	arrays[Mesh.ARRAY_TEX_UV] = scaled
342: 	var before2 := fails.size()
343: 	_check_uv(arrays, "<control: UVs at half scale>")
344: 	var hit := false
345: 	for i in range(before2, fails.size()):
346: 		if fails[i].contains("not in metres"):
347: 			hit = true
348: 	fails.resize(before2)
349: 	w.free()
350: 	if hit:
351: 		print("control UVs at half scale: caught")
352: 	else:
353: 		_fail("control not caught: UVs at half scale")
354: 
355: 	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
356: 	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
357: 	w = scene.build_world()
358: 	var dh := _first(w, "dehumidifier.glb")
359: 	var dh_path: String = dh.mesh.resource_path
360: 	var dh_real: Mesh = dh.mesh
361: 	var fake := ArrayMesh.new()
362: 	for s in dh_real.get_surface_count():
363: 		var a := dh_real.surface_get_arrays(s)
364: 		var half := PackedVector2Array()
365: 		for uv in a[Mesh.ARRAY_TEX_UV]:
366: 			half.append(uv * 0.5)
367: 		a[Mesh.ARRAY_TEX_UV] = half
368: 		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
369: 	fake.take_over_path(dh_path)
370: 	dh.mesh = fake
371: 	for s in fake.get_surface_count():
372: 		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
373: 	_control("equipment UVs at half scale", w, "not in metres")
374: 	dh_real.take_over_path(dh_path)

 succeeded in 279ms:
receipts/R2/l1-home-base.record.json
{
  "actions_run": 4,
  "assertions_passed": 30,
  "assertions_run": 30,
  "checkpoints_hit": [
    "wide",
    "office",
    "equipment-bay"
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
      "id": "l1-create",
      "name": "Fictional Restorers Pty Ltd",
      "type": "create-business"
    },
    {
      "address": {
        "country": "US",
        "line1": "1 Example Street",
        "postcode": "97477",
        "region": "OR",
        "suburb": "Springfield"
      },
      "expectedRevision": 1.0,
      "id": "l1-abroad",
      "name": "Offshore Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "AU",
        "line1": "3 Fictional Lane",
        "region": "QLD",
        "suburb": "Newmarket"
      },
      "expectedRevision": 1.0,
      "id": "l1-missing",
      "name": "Incomplete Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "NZ",
        "line1": "9 Fictional Street",
        "postcode": "1011",
        "region": "Auckland",
        "suburb": "Ponsonby"
      },
      "expectedRevision": 1.0,
      "id": "l1-second",
      "name": "Second Restorers",
      "type": "create-business"
    }
  ],
  "debug_build": true,
  "display": {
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
          "suburb": "Fortitude V
receipts/R2/l1-home-base.service-evidence.json
{
  "ok": true,
  "events": [
    {
      "id": "l1-create",
      "expectedRevision": 0,
      "type": "create-business",
      "name": "Fictional Restorers Pty Ltd",
      "address": {
        "line1": "12 Fictional Road",
        "suburb": "Fortitude Valley",
        "region": "QLD",
        "postcode": "4006",
        "country": "AU"
      }
    }
  ],
  "audit": [],
  "attempts": [
    {
      "seq": 1,
      "kind": "control",
      "actor": null,
      "input": "briefing",
      "control": "goto",
      "outcome": "accepted",
      "code": null,
      "reason": null,
      "status": 200,
      "state": {
        "schemaVersion": 1,
        "scenarioVersion": "capacity-pressure-v1",
        "source": "simulation",
        "role": "technician",
        "stage": "briefing",
        "revision": 0,
        "warehouse": {
          "name": "Fictional training warehouse",
          "availableCapacity": 100
        },
        "consequence": null,
        "progression": {
          "reflections": 0,
          "completedScenarios": 0
        },
        "professionalEvidence": "not-assessed",
        "business": null,
        "homeBase": null,
        "history": []
      }
    },
    {
      "seq": 2,
      "kind": "command",
      "actor": "local-test-identity",
      "input": {
        "address": {
          "country": "AU",
          "line1": "12 Fictional Road",
          "postcode": "4006",
          "region": "QLD",
          "suburb": "Fortitude Valley"
        },
        "expectedRevision": 0,
        "id": "l1-create",
        "name": "Fictional Restorers Pty Ltd",
        "type": "create-business"
      },
      "control": null,
      "outcome": "accepted",
      "code": null,
      "reason": null,
      "status": 200,
      "state": {
        "schemaVersion": 1,
        "scenarioVersion": "capacity-pressure-v1",
        "source": "simulation",
        "role": "technician",
        "stage": "briefing",
        "revision": 1,
        "warehouse": {
          "name": "Fictional training warehouse",
          "availableCapacity": 100
        },
        "consequence": null,
        "progression": {
          "reflections": 0,
          "completedScenarios": 0
        },
        "professionalEvidence": "not-assessed",
        "business": {
          "name": "Fictional Restorers Pty Ltd",
          "address": {
            "line1": "12 Fictional Road",
            "suburb": "Fortitude Valley",
            "region": "QLD",
            "postcode": "4006",
            "country": "AU"
          },
          "currency": "AUD",
          "timeZone": "Australia/Brisbane",
          "stats": {
            "reputation": 0,
            "businessCredits": 0,
            "capability": 0,
            "industryContribution": 0
          }
        },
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
        "history": [
          {
            "id": "l1-create",
            "expectedRevision": 0,
            "type": "create-business",
            "name": "Fictional Restorers Pty Ltd",
            "address": {
              "line1": "12 Fictional Road",
              "suburb": "Fortitude Valley",
              "region": "QLD",
              "postcode": "4006",
              "country": "AU"
            }
          }
        ]
      }
    },
    {
      "seq": 3,
      "kind": "command",
      "actor": "local-test-identity",
      "input": {
        "address": {
          "country": "US",
          "line1": "1 Example Street",
          "postcode": "97477",
          "region": "OR",
          "suburb": "Springfield"
        },
        "expectedRevision": 1,
        "id": "l1-abroad",
        "name": "Offshore Restorers",
        "type": "create-business"
      },
      "control": null,
      "outcome": "rejected",
      "code": "invalid-address",
      "reason": "country-outside-au-nz",
      "status": 400,
      "state": {
        "schemaVersion": 1,
        "scenarioVersion": "capacity-pressure-v1",
        "source": "simulati
HANDOFF
# HANDOFF � Restoration World

## Session 6, part 2: R2 equipment at real scale (read this first)

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.

## Session 6: R1 lighting pass

Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.

- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).

web search: "110133_lgr_3500i_spec_sheet.pdf" ...
codex
All six checkpoint images are open and compared. The air movers and dehumidifiers have clearer shapes and believable proportions; the moisture meter is largely hidden by the foreground wall. I also found a stale asset-log statement that says the equipment has no UVs. I’m checking the numerical evidence and whether each control detects its intended defect.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/check_kit.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 243ms:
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
    outward side of its face.
The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
instantiates the kit yet; a scene check belongs to L1).

Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs) and fails unless every
control is caught.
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
    tris, normals_in = [], 0
    for mesh in doc.get("meshes", []):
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
    # Closed parts: weld positions, join triangles that share a welded point, then check each part.
    def key(p):
        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
    parent = {}

    def root(k):
        while parent.setdefault(k, k) != k:
            parent[k] = parent[parent[k]]
            k = parent[k]
        return k
    keyed = [tuple(key(p) for p in t) for t in tris]
    for t in keyed:
        for k in t[1:]:
            parent[root(k)] = root(t[0])
    parts = {}
    for t, raw_t in zip(keyed, tris):
        parts.setdefault(root(t[0]), []).append((t, raw_t))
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

    cases = [
        ("equipment piece at half scale", half_scale, "not within"),
        ("inside-out equipment piece", inside_out, "inside-out"),
        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
        ("normals pointing inward", flip_normals, "normals point inward"),
        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
    ]
    for label, edit, finding in cases:
        bad = _edit_bin(eq_files[f], edit)
        pr, _ = check_set("equipment", {**eq_files, f: bad}, _rehash(eq_manifest, f, bad), True, real)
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
web search: https://www.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/harness/scene_audit.gd' -TotalCount 210; Get-Content -LiteralPath 'client/levels/l1_home_base/home_base.gd' -TotalCount 150" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 277ms:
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
##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
##     attached material equals the file parsed from disk property by property, so a material that merely took over the
##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
##     note 3; equipment since R2);
##   - the five area anchors and their labels exist;
##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
##     Phase 5 inventory totals deferred to L1.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const SCENE := "res://levels/l1_home_base/home_base.tscn"
const BUDGET := 150000
const UV_TOL := 0.002

var fails: Array[String] = []
## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
var _reference := {}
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
		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			var mat := mi.get_surface_override_material(s)
			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
			elif mat.resource_path != want:
				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
			elif not _same_material(mat, _from_disk(want)):
				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
			var arrays := mi.mesh.surface_get_arrays(s)
			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			if verts.is_empty():
				_fail("%s: %s surface %d has no vertices" % [where, file, s])
				continue
			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
	for id in RWTypes.AREAID_ALL:
		if world.find_child("area_" + id, true, false) == null:
			_fail("%s: area %s missing" % [label, id])
		if world.find_child("label_" + id, true, false) == null:
			_fail("%s: label for area %s missing" % [label, id])
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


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


## Loads every audited .glb from disk and records the hash of each surface's arrays.
func _load_reference() -> void:
	for file in RWHomeBase.KIND:
		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
		var hashes: Array = []
		var piece: Node = (load(dir + file) as PackedScene).instantiate()
		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
			for s in mi.mesh.get_surface_count():
				hashes.append(_arrays_hash(mi.mesh, s))
		piece.free()
		_reference[file] = hashes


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
	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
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
## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
const EQUIPMENT_PLACES := [
	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
]
## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
const VIEWS := {
	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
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
		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
		world.add_child(label)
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/scene_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/look_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/material_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 497ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

FAIL: <control: flat colour background>: background is not a sky
control flat colour background: caught
FAIL: <control: procedural sky instead of physical>: sky is not drawn by a PhysicalSkyMaterial
control procedural sky instead of physical: caught
FAIL: <control: flat ambient colour>: ambient light does not come from the sky
control flat ambient colour: caught
FAIL: <control: sky source but zero sky share, flat colour>: sky gives 0.00 of the ambient light (below 0.75); the rest is a flat colour
control sky source but zero sky share, flat colour: caught
FAIL: <control: reflections off>: reflections do not come from the sky
control reflections off: caught
FAIL: <control: linear tone map>: tone map is not filmic
control linear tone map: caught
FAIL: <control: SSAO off>: SSAO is off
control SSAO off: caught
FAIL: <control: SDFGI off>: SDFGI is off
control SDFGI off: caught
FAIL: <control: glow off>: glow is off
control glow off: caught
FAIL: <control: fog off>: fog is off
control fog off: caught
FAIL: <control: fog thick enough to hide the yard>: fog density 0.0500 is not in (0, 0.01]
control fog thick enough to hide the yard: caught
FAIL: <control: sun shadows off>: sun casts no shadows
control sun shadows off: caught
FAIL: <control: hard-edged sun shadows>: sun shadows have a hard edge (angular distance 0)
control hard-edged sun shadows: caught
LOOK AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 508ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
checked res://assets/materials/equipment_paint.tres (untextured)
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
checked <control: triplanar on>
control triplanar on: caught
FAIL: <control: triplanar on>: triplanar on; kit UVs are authored in metres
checked <control: tiling off>
control tiling off: caught
FAIL: <control: tiling off>: texture_repeat off; tiling disabled
FAIL: <control: empty ORM slot>: orm slot is empty
checked <control: empty ORM slot>
control empty ORM slot: caught
checked <control: normal_scale 0>
control normal_scale 0: caught
FAIL: <control: normal_scale 0>: normal_scale 0.000000, expected 1 (the publisher's normal map as shipped)
FAIL: <control: untextured material with a texture>: untextured material has a texture in its slot 0
checked <control: untextured material with a texture> (untextured)
control untextured material with a texture: caught
FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
control normal map Y inverted on import: caught
control roughness channel remapped on import: caught
FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
control mipmaps off on import: caught
MATERIAL AUDIT: PASS (3 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 1979ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

SCENE AUDIT: 55 meshes, 4264 triangles on screen (budget 150000)
FAIL: <control: placeholder cube>: @MeshInstance3D@146: mesh  is not from the audited kit or equipment files (placeholder?)
control placeholder cube: caught
FAIL: <control: CSG box in the world>: @CSGBox3D@195 renders with CSGBox3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control CSG box in the world: caught
FAIL: <control: MultiMesh of boxes in the world>: @MultiMeshInstance3D@244 renders with MultiMeshInstance3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control MultiMesh of boxes in the world: caught
FAIL: <control: audited floor arrays drawn as lines>: @MeshInstance3D@293: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
control audited floor arrays drawn as lines: caught
FAIL: <control: floor with the wall material>: floor_2x2: floor_2x2.glb surface 0 has the wrong material res://assets/materials/beige_wall.tres, expected res://assets/materials/concrete_floor.tres
control floor with the wall material: caught
FAIL: <control: unaudited material on a wall>: wall_2: wall_2.glb surface 0 material  is not an audited material
control unaudited material on a wall: caught
FAIL: <control: no material on a post>: corner_post: corner_post.glb surface 0 material <none> is not an audited material
control no material on a post: caught
FAIL: <control: material_override on a floor>: floor_2x2: material_override or material_overlay is set (); only the audited surface materials may render
control material_override on a floor: caught
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@534: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@534: floor_2x2.glb surface 0: UV edge 0.3333 != 1.0000 m (UVs not in metres)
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
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0: UV edge 0.2200 != 0.4400 m (UVs not in metres)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
control equipment UVs at half scale: caught
SCENE AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff --stat 8f90249cb783864b4ae13a5e5b35f78417573f68 HEAD -- client tools docs; git status --short; python -B -c \"from pathlib import Path; import json; files=['client/assets/ASSET_LOG.md','client/assets/equipment/real-dimensions.json','receipts/R2/level-run.json','receipts/R2/l1-after-r2.json']; [(print('\\nFILE '+p),[print(f'{i}: {l}') for i,l in enumerate(Path(p).read_text(encoding='utf-8').splitlines(),1)]) for p in files]\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; import json; r=json.loads(Path('receipts/R2/l1-home-base.record.json').read_text()); s=json.loads(Path('receipts/R2/l1-home-base.service-evidence.json').read_text()); print('record fields',list(r)); print('attempt outcomes',[(a['seq'],a['kind'],a['outcome'],a['code'],a['reason']) for a in s['attempts']]); print('final state equals service',r['final_state']==s['state']); print('display',r['display']); print('record tail',json.dumps({k:v for k,v in r.items() if k not in ['commands_sent','display','final_state','assertions','responses','states']},indent=2)[-6500:])\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 261ms:
record fields ['actions_run', 'assertions_passed', 'assertions_run', 'checkpoints_hit', 'commands_sent', 'debug_build', 'display', 'final_state', 'godot_version', 'responses', 'results', 'run_file_sha256', 'run_id', 'states']
attempt outcomes [(1, 'control', 'accepted', None, None), (2, 'command', 'accepted', None, None), (3, 'command', 'rejected', 'invalid-address', 'country-outside-au-nz'), (4, 'command', 'rejected', 'invalid-command', None), (5, 'command', 'rejected', 'invalid-stage', None)]
final state equals service True
display {'equipment-bay': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'office': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'wide': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}}
record tail ficial)",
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
      "actual": null,
      "assertion": {
        "after_action": 0.0,
        "equals": null,
        "path": "homeBase"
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
      "actual": "AU",
      "assertion": {
        "after_action": 1.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "QLD",
      "assertion": {
        "after_action": 1.0,
        "equals": "QLD",
        "path": "business.address.region"
      },
      "passed": true
    },
    {
      "actual": "4006",
      "assertion": {
        "after_action": 1.0,
        "equals": "4006",
        "path": "business.address.postcode"
      },
      "passed": true
    },
    {
      "actual": "AUD",
      "assertion": {
        "after_action": 1.0,
        "equals": "AUD",
        "path": "business.currency"
      },
      "passed": true
    },
    {
      "actual": "Australia/Brisbane",
      "assertion": {
        "after_action": 1.0,
        "equals": "Australia/Brisbane",
        "path": "business.timeZone"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.reputation"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.businessCredits"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.capability"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.industryContribution"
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
      "actual": "briefing",
      "assertion": {
        "after_action": 1.0,
        "equals": "briefing",
        "path": "stage"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 2.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-address",
      "assertion": {
        "after_action": 2.0,
        "equals": "invalid-address",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": "country-outside-au-nz",
      "assertion": {
        "after_action": 2.0,
        "equals": "country-outside-au-nz",
        "response": "reason"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 2.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "Fictional Restorers Pty Ltd",
      "assertion": {
        "after_action": 2.0,
        "equals": "Fictional Restorers Pty Ltd",
        "path": "business.name"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 3.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-command",
      "assertion": {
        "after_action": 3.0,
        "equals": "invalid-command",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 3.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": 409,
      "assertion": {
        "after_action": 4.0,
        "equals": 409.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-stage",
      "assertion": {
        "after_action": 4.0,
        "equals": "invalid-stage",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 4.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "AU",
      "assertion": {
        "after_action": 4.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "simulation",
      "assertion": {
        "after_action": 4.0,
        "equals": "simulation",
        "path": "source"
      },
      "passed": true
    },
    {
      "actual": "not-assessed",
      "assertion": {
        "after_action": 4.0,
        "equals": "not-assessed",
        "path": "professionalEvidence"
      },
      "passed": true
    }
  ],
  "run_file_sha256": "6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781",
  "run_id": "l1-home-base"
}

 succeeded in 336ms:
 docs/HANDOFF.md | 1 +
 1 file changed, 1 insertion(+)
?? receipts/R2/round1-codex.md

FILE client/assets/ASSET_LOG.md
1: # Asset log (Phase 5, UNI-2952)
2: 
3: Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
4: 
5: | Asset | Source | Licence | Check |
6: |---|---|---|---|
7: | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
8: | client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
9: | client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
10: | client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
11: | client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
12: | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
13: | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
14: 
15: | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
16: | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
17: | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
18: | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
19: 
20: Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
21: 
22: Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
23: 
24: gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
25: 
26: Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
27: 
28: Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
29: 
30: L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.
31: 
32: Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

FILE client/assets/equipment/real-dimensions.json
1: {
2:   "purpose": "Real class dimensions for each equipment prop (R2, docs/REALISM-GROWTH-PLAN.md). tools/check_kit.py reads each .glb's size from its vertex positions and requires every axis within tolerance of size_m. tools/build_equipment.py does not read this file, so the builder cannot set its own target.",
3:   "axes": "size_m is [x, y, z] in the GLB (glTF, y up): x = width, y = height, z = depth. In Godot the prop's front faces +z (toward the owner camera).",
4:   "tolerance": 0.1,
5:   "read_on": "2026-10-12",
6:   "pieces": {
7:     "air_mover.glb": {
8:       "class": "centrifugal (snail-shell) carpet air mover, 1/2 hp, with handle",
9:       "reference": "B-Air VP-50H",
10:       "published": "16 in x 16 in x 19.5 in (L x W x H)",
11:       "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",
12:       "size_m": [0.406, 0.495, 0.406]
13:     },
14:     "dehumidifier.glb": {
15:       "class": "low-grain refrigerant (LGR) commercial dehumidifier on wheels",
16:       "reference": "Dri-Eaz LGR 3500i (F411)",
17:       "published": "24 in W x 40.5 in H x 23 in D",
18:       "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",
19:       "size_m": [0.610, 1.029, 0.584]
20:     },
21:     "moisture_meter.glb": {
22:       "class": "hand-held pin moisture meter, lying flat",
23:       "reference": "Protimeter Mini (BLD2000)",
24:       "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
25:       "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
26:       "size_m": [0.049, 0.028, 0.180]
27:     }
28:   }
29: }

FILE receipts/R2/level-run.json
1: {
2:   "client_commit": "8f90249cb783864b4ae13a5e5b35f78417573f68",
3:   "client_tree_clean": true,
4:   "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
5:   "service_tree_clean": true,
6:   "run": "l1-home-base",
7:   "film": {
8:     "fps": 30,
9:     "resolution": "1920x1080",
10:     "note": "Movie Maker recording; record-keeping only, never a performance measure"
11:   },
12:   "client_exit": 0,
13:   "attempts_before": 0,
14:   "problems": [],
15:   "avi_frames": [
16:     281,
17:     281
18:   ],
19:   "avi_sha256": "9fb07f82125ec0fb6b03a60e8781b8e9b56302a4a6cd183b82dfcd490d5b96dc",
20:   "avi_bytes": 33954204,
21:   "checkpoints": {
22:     "wide": "checkpoints\\wide.png",
23:     "office": "checkpoints\\office.png",
24:     "equipment-bay": "checkpoints\\equipment-bay.png"
25:   },
26:   "controls": {
27:     "display shows a business name the service never held": true,
28:     "display shows a stat value the service never held": true,
29:     "display shows a field the service does not hold": true,
30:     "checkpoint without a display snapshot": true,
31:     "missing checkpoint frame": true,
32:     "blank checkpoint frame": true,
33:     "checkpoint frame at the wrong resolution": true,
34:     "film truncated to its header": true,
35:     "film that is not an AVI": true,
36:     "film whose frame chunks hold no images": true,
37:     "film whose frame chunks hold bare JPEG markers": true,
38:     "film whose frames hold JPEG markers around padding": true,
39:     "film whose frames are hollow JPEG segments": true,
40:     "film whose frames are JPEGs at half the run resolution": true,
41:     "film whose frames decode but show no picture": true
42:   },
43:   "verdict": "PASS"
44: }

FILE receipts/R2/l1-after-r2.json
1: {
2:   "avg_fps": 144.887436941231,
3:   "avg_frame_ms": 6.90190965560125,
4:   "duration_s": 300.0,
5:   "frames": 43467,
6:   "max_frame_ms": 96.926,
7:   "measured_s": 300.005307,
8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
9:   "one_percent_low_fps": 137.463951263815,
10:   "p99_frame_ms": 7.008,
11:   "scene": "res://levels/l1_home_base/home_base.tscn",
12:   "scene_verified_running": true,
13:   "settings": {
14:     "adapter": "NVIDIA GeForce GTX 1050",
15:     "debug_build": false,
16:     "driver": "vulkan",
17:     "godot_version": "4.7.2-stable (official)",
18:     "renderer": "forward_plus",
19:     "resolution": "1920x1080",
20:     "vsync": "disabled"
21:   },
22:   "stall_threshold_ms": 100.0,
23:   "stalls": 0,
24:   "warmup_s": 60.0,
25:   "thresholds_stated_in_advance": {
26:     "avg_fps_min": 60,
27:     "one_percent_low_fps_min": 45,
28:     "stall_threshold_ms": 100,
29:     "allowed_stalls": null
30:   },
31:   "service": "live service on 8787 during the run",
32:   "evaluation": {
33:     "mode": "record-only (before L22)",
34:     "would_pass": {
35:       "avg_fps": true,
36:       "one_percent_low_fps": true
37:     }
38:   }
39: }

web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/build_equipment.py' -TotalCount 35; python -B -c \"import json; from pathlib import Path; r=json.loads(Path('receipts/R2/l1-home-base.record.json').read_text()); s=json.loads(Path('receipts/R2/l1-home-base.service-evidence.json').read_text()); problems=[]; attempts=[a for a in s['attempts'] if a['kind']=='command']; states=[s['attempts'][0]['state']]+[a['state'] for a in attempts]; print('commands match',r['commands_sent']==[a['input'] for a in attempts]); print('states match',r['states']==states); print('responses',r['responses']);
for i,x in enumerate(r['results']):
 a=x['assertion']; n=int(a['after_action']); v=r['responses'][n-1].get(a['response']) if 'response' in a else states[n]
 if 'path' in a:
  for key in a['path'].split('.'): v=v[key]
 if v"'!=a['"'equals'] or v"'!=x['"'actual'] or not x['passed']: problems.append(i)
print('assertions recomputed',len(r['results']),'problems',problems)\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 344ms:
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
commands match True
states match True
responses [{'code': '', 'reason': '', 'replayed': False, 'status': 200}, {'code': 'invalid-address', 'reason': 'country-outside-au-nz', 'replayed': False, 'status': 400}, {'code': 'invalid-command', 'reason': '', 'replayed': False, 'status': 400}, {'code': 'invalid-stage', 'reason': '', 'replayed': False, 'status': 409}]
assertions recomputed 30 problems []

codex
The current assets and all shipped controls pass. Two additional in-memory test cases expose checker gaps: a half-size mesh can pass through sparse accessor overrides, and an inward closed part can pass when it shares one vertex with a larger outward part. I’m validating both reproductions before assigning the verdict.
web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,json,struct
sys.path.insert(0,'tools')
import check_kit as c
files,manifest=c.load_set(c.SETS['equipment'])
real=json.load(open(c.REAL))
f='dehumidifier.glb'
def sparse_half(doc,b):
 def view(data):
  b.extend(b'\\0'*(-len(b)%4))
  i=len(doc['bufferViews']); doc['bufferViews'].append({'buffer':0,'byteOffset':len(b),'byteLength':len(data)})
  b.extend(data); return i
 for mesh in doc['meshes']:
  for pr in mesh['primitives']:
   for attr in ['POSITION','TEXCOORD_0']:
    ai=pr['attributes'][attr]; a=doc['accessors'][ai]; vals=c.read_accessor(doc,b,ai)
    iv=view(struct.pack('<'+'H'*len(vals),*range(len(vals))))
    vv=view(b''.join(struct.pack('<'+'f'*len(v),*(x*.5 for x in v)) for v in vals))
    a['sparse']={'count':len(vals),'indices':{'bufferView':iv,'componentType':5123},'values':{'bufferView':vv}}
    for k in ['min','max']:
     if k in a: a[k]=[x*.5 for x in a[k]]
 doc['buffers'][0]['byteLength']=len(b)
bad=c._edit_bin(files[f],sparse_half)
print('sparse mutation findings',c.check_set('equipment',{**files,f:bad},c._rehash(manifest,f,bad),True,real)[0])
doc,_=c.glb_json(bad); binary=c.glb_bin(bad)
a=doc['accessors'][doc['meshes'][0]['primitives'][0]['attributes']['POSITION']]
bv=doc['bufferViews'][a['sparse']['values']['bufferView']]
pos=[struct.unpack_from('<fff',binary,bv['byteOffset']+i*12) for i in range(a['count'])]
print('effective sparse dimensions',[max(v[i] for v in pos)-min(v[i] for v in pos) for i in range(3)])
print('node transforms',doc['nodes']); print('buffer length',doc['buffers'][0]['byteLength'],len(binary))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 345ms:
sparse mutation findings []
effective sparse dimensions [0.3050000071525574, 0.5145000219345093, 0.2854999899864197]
node transforms [{'mesh': 0, 'name': 'dehumidifier'}]
buffer length 88000 88000

web search: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n 'PHASE 4 CHECK|PASS service_tests|gdunit_client|Overall Summary|completion_checker|export_scan|scripted_runs' receipts/phase4/phase4-check.txt; rg -n 'def accessor_span|def read_accessor|for t in keyed|parent\\[root|for n, part|elif volume|normals_in|cases =|node.*transform' tools/check_kit.py; Get-Content -LiteralPath 'receipts/R2/round1-codex.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Program Files/Blender Foundation/Blender 4.5/blender.exe' --background --factory-startup --disable-autoexec --python-expr 'import pathlib,bmesh; ns={\"__name__\":\"review\"}; exec(pathlib.Path(\"tools/build_equipment.py\").read_text(),ns); print(\"REVIEW BLENDER\",ns[\"bpy\"].app.version_string); [(lambda bm,name,build: (build(bm),bmesh.ops.recalc_face_normals(bm,faces=bm.faces[:]),bmesh.ops.triangulate(bm,faces=bm.faces[:],quad_method=\"BEAUTY\",ngon_method=\"EAR_CLIP\"),ns[\"metre_uvs\"](bm),print(name,\"triangles\",len(bm.faces),\"Blender dimensions\",[max(v.co[i] for v in bm.verts)-min(v.co[i] for v in bm.verts) for i in range(3)]),bm.free()))(bmesh.new(),name,build) for name,build in ns[\"PIECES\"].items()]'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 769ms:
1:PASS service_tests_and_typecheck
55:PASS gdunit_client_tests_pass
67:[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
91:[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
100:PASS completion_checker_unit_tests
107:PASS export_scan_and_exported_smoke_test
119:PASS scripted_runs_accepted_and_live_control_refused
160:PHASE 4 CHECK: PASS
89:def accessor_span(doc, i):
98:def read_accessor(doc, binary, i):
116:    """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
121:            problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
122:    tris, normals_in = [], 0
135:                    normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
147:    if normals_in:
148:        problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
160:    for t in keyed:
162:            parent[root(k)] = root(t[0])
166:    for n, part in enumerate(parts.values()):
176:        elif volume <= 0:
319:    cases = [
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
session id: 01a12cc9-9ddf-76f2-a865-ffabb0a09850
--------
user
Read docs/checks/R2-REVIEW-PROMPT.md and follow it exactly.
codex
I�?Tll read the review prompt and follow its required scope and reporting format.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/R2-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 487ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# R2 review brief (cross-vendor, equipment at real scale)

This is a quality-assurance review of step R2 of docs/REALISM-GROWTH-PLAN.md: the three equipment props are rebuilt at the real size of their class, and the checkers prove size, face direction and UVs from the files.

You are an independent reviewer. R1 (lighting) was cleared by review round 2 (receipts/R1/round2-codex.md, reviewed head 6ce1729). Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R2). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.

What changed (compare with a72a096: `git diff a72a096 -- client tools docs`):
- client/assets/equipment/real-dimensions.json (new): the real class size of each prop with its published figures and a source URL. Brand models are size references only and are not shown in the game. tools/build_equipment.py does not read this file.
- tools/build_equipment.py: rebuilds the air mover, dehumidifier and moisture meter in Blender 4.5 at those sizes, with more parts, every part a closed solid, and metre UVs on every triangle (each triangle unfolded flat in its own plane). The three .glb files and equipment-manifest.json are its output.
- tools/check_kit.py: for equipment, reads the size from the vertex positions (not the accessor min/max) and requires every axis within 10 percent of the real size; refuses a node transform; requires every closed part to be wound consistently (each edge once in each direction) with a positive signed volume, and every vertex normal on the outward side; requires UVs. Five new controls.
- client/harness/scene_audit.gd: the metre-UV check now covers equipment as well as the kit; one new control.
- client/levels/l1_home_base/home_base.gd: the two drying-storage dehumidifiers moved apart so the real-width units do not overlap. Nothing else in the scene changed.
- The L1 note said the dehumidifier was inside-out. R2 measured the old file and found it was not; HANDOFF and ASSET_LOG say so.
- Evidence: receipts/R2/ holds the filmed run on the R2 commit (level-run.json, checkpoints/*.png); receipts/R1/checkpoints/*.png are the frames before R2. The Phase 4 gate (receipts/phase4/) and done-gate contract v8 (seven criteria: the six R1 criteria plus the mesh inventory check) ran on this commit.

Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), client/assets/ASSET_LOG.md, client/assets/equipment/real-dimensions.json, client/assets/equipment/equipment-manifest.json, tools/build_equipment.py, tools/check_kit.py, client/harness/scene_audit.gd, client/levels/l1_home_base/home_base.gd, receipts/R2/* (open every PNG and compare with receipts/R1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Blender 4.5: C:/Program Files/Blender Foundation/Blender 4.5/blender.exe. Do not change tracked files.

Check each requirement and say whether the evidence supports it:
1. Real size: does each recorded size match its cited source, and does each built file match the recorded size? Is the axis mapping right (GLB x width, y height, z depth)? Could a file at the wrong size, or with a node scale, pass check_kit?
2. Face direction: could an inside-out part, a single flipped face, or inward normals pass? Is the claim that the old dehumidifier was not inside-out supported?
3. UVs: do the equipment UVs measure metres, and does the scene audit now check them on equipment? Does each new control fail for its own reason?
4. Look: compare each R2 checkpoint frame with its R1 frame. Is the equipment recognisable by type and at a believable size next to the walls and doors? Is anything harder to read, clipped or overlapping? Name what still makes it read as unreal.
5. Scope: did anything other than the equipment files, the two placements and the checkers change (service, rules, HUD, labels, camera, lighting, kit, materials)? Do all L1 and R1 checks still pass?
6. Assets and spend: was any file downloaded, bought or generated outside the build script? Is ASSET_LOG accurate per file? Any credential, publishing step, or real person or business shown in the game.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'Get-Content -LiteralPath "$env:USERPROFILE/.codex/skills/code-review/SKILL.md"' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git rev-parse HEAD; git status --short; git diff --stat a72a096 -- client tools docs; rg --files receipts/R2 receipts/R1/checkpoints; Get-Content -LiteralPath 'client/assets/equipment/real-dimensions.json'; Get-Content -LiteralPath 'client/assets/equipment/equipment-manifest.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 589ms:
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

 succeeded in 825ms:
f761fc47adffd7bfa8d536235e1fb176d44eec1c
?? receipts/R2/round1-codex.md
 client/assets/ASSET_LOG.md                      |   9 +-
 client/assets/equipment/air_mover.glb           | Bin 4140 -> 48368 bytes
 client/assets/equipment/dehumidifier.glb        | Bin 2152 -> 52824 bytes
 client/assets/equipment/equipment-manifest.json |  39 +++--
 client/assets/equipment/moisture_meter.glb      | Bin 2808 -> 12964 bytes
 client/assets/equipment/real-dimensions.json    |  29 ++++
 client/harness/scene_audit.gd                   |  27 ++-
 client/levels/l1_home_base/home_base.gd         |   2 +-
 docs/HANDOFF.md                                 |  14 +-
 docs/checks/R2-REVIEW-PROMPT.md                 |  26 +++
 tools/build_equipment.py                        | 171 ++++++++++++++-----
 tools/check_kit.py                              | 215 +++++++++++++++++++++++-
 12 files changed, 454 insertions(+), 78 deletions(-)
receipts/R1/checkpoints\wide.png
receipts/R1/checkpoints\office.png
receipts/R1/checkpoints\equipment-bay.png
receipts/R2\round1-codex.md
receipts/R2\level-run.json
receipts/R2\l1-home-base.service-evidence.json
receipts/R2\l1-home-base.record.json
receipts/R2\l1-after-r2.json
receipts/R2\checkpoints\wide.png
receipts/R2\checkpoints\office.png
receipts/R2\checkpoints\equipment-bay.png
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
    }
  ]
}

codex
I�?Tm applying the code-review skill. I�?Tll verify the GLB geometry and controls, compare all checkpoint images, and check scope and asset provenance against the brief.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'docs/REALISM-GROWTH-PLAN.md'; Get-Content -LiteralPath 'docs/HANDOFF.md' -TotalCount 130; Get-Content -LiteralPath 'client/assets/ASSET_LOG.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff a72a096 -- client tools docs; Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'; Get-Content -LiteralPath 'receipts/R2/level-run.json'; Get-Content -LiteralPath 'receipts/R2/l1-after-r2.json'; Get-Content -LiteralPath 'receipts/R2/l1-home-base.record.json'; Get-Content -LiteralPath 'receipts/R2/l1-home-base.service-evidence.json'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff --name-status a72a096; git -C D:/ug-wt-rw-service rev-parse HEAD; git -C D:/ug-wt-rw-service status --short; Get-Command python, blender, godot -ErrorAction SilentlyContinue | Select-Object Name,Source' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 327ms:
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
- The equipment props are procedural stand-ins (boxes); the dehumidifier renders dark (faces inside-out).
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
| R2 Equipment to real scale | Blender-built air mover, dehumidifier, moisture meter at real dimensions, with UVs and the kit material rule; fix the inside-out dehumidifier | check_kit and scene audit pass; triangle count recorded; ASSET_LOG per file |
| R3 Kit wear | Second texture set per surface (edge wear, grime) from Poly Haven; material audit extended to the new slots | material audit controls caught |
| R4 Photo mode | Camera views for the review frames: wide, each area, close-up; already in home_base.gd VIEWS | Frames per view in receipts |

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

## Session 6, part 2: R2 equipment at real scale (read this first)

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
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

---

## Session 2 update

STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).

# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

 succeeded in 474ms:
diff --git a/client/assets/ASSET_LOG.md b/client/assets/ASSET_LOG.md
index 195fba4..cbc0ed2 100644
--- a/client/assets/ASSET_LOG.md
+++ b/client/assets/ASSET_LOG.md
@@ -5,7 +5,10 @@ Every asset: source, licence, spend. Brief decision 13: free inference only, no
 | Asset | Source | Licence | Check |
 |---|---|---|---|
 | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
-| client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
+| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
+| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
+| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
+| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
 | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
 | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
 
@@ -24,6 +27,6 @@ Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit
 
 Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
 
-L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side (its faces are likely inside-out in tools/build_equipment.py); not changed here because the equipment files are the reviewed Phase 5 artefacts.
+L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.
 
-Not done yet: equipment from "included free inference" (these props are procedural stand-ins); dehumidifier face orientation (above).
+Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
diff --git a/client/assets/equipment/air_mover.glb b/client/assets/equipment/air_mover.glb
index 3b02414..c593fdb 100644
Binary files a/client/assets/equipment/air_mover.glb and b/client/assets/equipment/air_mover.glb differ
diff --git a/client/assets/equipment/dehumidifier.glb b/client/assets/equipment/dehumidifier.glb
index b42e53b..596e24d 100644
Binary files a/client/assets/equipment/dehumidifier.glb and b/client/assets/equipment/dehumidifier.glb differ
diff --git a/client/assets/equipment/equipment-manifest.json b/client/assets/equipment/equipment-manifest.json
index 9d4d735..0ac4659 100644
--- a/client/assets/equipment/equipment-manifest.json
+++ b/client/assets/equipment/equipment-manifest.json
@@ -4,40 +4,43 @@
     {
       "name": "air_mover",
       "file": "air_mover.glb",
-      "triangles": 68,
+      "triangles": 544,
       "dimensions_m": [
-        0.62,
-        0.44,
-        0.4
+        0.406,
+        0.405,
+        0.495
       ],
-      "sha256": "ad30994c15d5e7c3304a672dc095ffd0037e18ff2e2616de441380c5509db3d8",
-      "source": "tools/build_equipment.py (modelled from primitives)",
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "01e521c216330f8033b3ad58a3a05f8cc2897ff642950e943372bcf05b02de06",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
     },
     {
       "name": "dehumidifier",
       "file": "dehumidifier.glb",
-      "triangles": 24,
+      "triangles": 592,
       "dimensions_m": [
-        0.4,
-        0.3,
-        0.71
+        0.61,
+        0.571,
+        1.029
       ],
-      "sha256": "d188f3bd48ac92230c5ab2c1c35d50b86f6e31fe348c019a080fac6812cd85b4",
-      "source": "tools/build_equipment.py (modelled from primitives)",
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "6077d2fa3b930b0c971487ea41a12b310e525feb2e7887c37758a60250c5fde9",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
     },
     {
       "name": "moisture_meter",
       "file": "moisture_meter.glb",
-      "triangles": 36,
+      "triangles": 136,
       "dimensions_m": [
-        0.07,
-        0.17,
-        0.06
+        0.049,
+        0.18,
+        0.028
       ],
-      "sha256": "5643fd2b81ab5d8fe815fc4a6207cbfc183f7dda52fb5c4b0f6373fcafbe356d",
-      "source": "tools/build_equipment.py (modelled from primitives)",
+      "dimensions_axes": "Blender x, y, z (z up)",
+      "sha256": "6c2fc683dcdb3f234060dc7eaa228fe97c2d3932bbd1d156874cd1a6e365174d",
+      "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
       "licence": "project-owned, no third-party content"
     }
   ]
diff --git a/client/assets/equipment/moisture_meter.glb b/client/assets/equipment/moisture_meter.glb
index 2dde45b..629b633 100644
Binary files a/client/assets/equipment/moisture_meter.glb and b/client/assets/equipment/moisture_meter.glb differ
diff --git a/client/assets/equipment/real-dimensions.json b/client/assets/equipment/real-dimensions.json
new file mode 100644
index 0000000..fd4f5d0
--- /dev/null
+++ b/client/assets/equipment/real-dimensions.json
@@ -0,0 +1,29 @@
+{
+  "purpose": "Real class dimensions for each equipment prop (R2, docs/REALISM-GROWTH-PLAN.md). tools/check_kit.py reads each .glb's size from its vertex positions and requires every axis within tolerance of size_m. tools/build_equipment.py does not read this file, so the builder cannot set its own target.",
+  "axes": "size_m is [x, y, z] in the GLB (glTF, y up): x = width, y = height, z = depth. In Godot the prop's front faces +z (toward the owner camera).",
+  "tolerance": 0.1,
+  "read_on": "2026-10-12",
+  "pieces": {
+    "air_mover.glb": {
+      "class": "centrifugal (snail-shell) carpet air mover, 1/2 hp, with handle",
+      "reference": "B-Air VP-50H",
+      "published": "16 in x 16 in x 19.5 in (L x W x H)",
+      "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",
+      "size_m": [0.406, 0.495, 0.406]
+    },
+    "dehumidifier.glb": {
+      "class": "low-grain refrigerant (LGR) commercial dehumidifier on wheels",
+      "reference": "Dri-Eaz LGR 3500i (F411)",
+      "published": "24 in W x 40.5 in H x 23 in D",
+      "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",
+      "size_m": [0.610, 1.029, 0.584]
+    },
+    "moisture_meter.glb": {
+      "class": "hand-held pin moisture meter, lying flat",
+      "reference": "Protimeter Mini (BLD2000)",
+      "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
+      "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
+      "size_m": [0.049, 0.028, 0.180]
+    }
+  }
+}
diff --git a/client/harness/scene_audit.gd b/client/harness/scene_audit.gd
index 69cba3a..3723c49 100644
--- a/client/harness/scene_audit.gd
+++ b/client/harness/scene_audit.gd
@@ -14,7 +14,8 @@ extends SceneTree
 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
-##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
+##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
+##     note 3; equipment since R2);
 ##   - the five area anchors and their labels exist;
 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
 ##     Phase 5 inventory totals deferred to L1.
@@ -105,8 +106,7 @@ func audit(world: Node, label: String) -> int:
 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 				continue
 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
-			if src.begins_with(RWHomeBase.KIT):
-				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
+			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 	for id in RWTypes.AREAID_ALL:
 		if world.find_child("area_" + id, true, false) == null:
 			_fail("%s: area %s missing" % [label, id])
@@ -351,3 +351,24 @@ func _controls(scene: RWHomeBase) -> void:
 		print("control UVs at half scale: caught")
 	else:
 		_fail("control not caught: UVs at half scale")
+
+	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
+	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
+	w = scene.build_world()
+	var dh := _first(w, "dehumidifier.glb")
+	var dh_path: String = dh.mesh.resource_path
+	var dh_real: Mesh = dh.mesh
+	var fake := ArrayMesh.new()
+	for s in dh_real.get_surface_count():
+		var a := dh_real.surface_get_arrays(s)
+		var half := PackedVector2Array()
+		for uv in a[Mesh.ARRAY_TEX_UV]:
+			half.append(uv * 0.5)
+		a[Mesh.ARRAY_TEX_UV] = half
+		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
+	fake.take_over_path(dh_path)
+	dh.mesh = fake
+	for s in fake.get_surface_count():
+		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
+	_control("equipment UVs at half scale", w, "not in metres")
+	dh_real.take_over_path(dh_path)
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index de47afc..6ecf55a 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -39,7 +39,7 @@ const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6],
 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
-	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
 ]
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
diff --git a/docs/HANDOFF.md b/docs/HANDOFF.md
index 512c2e4..bc6db92 100644
--- a/docs/HANDOFF.md
+++ b/docs/HANDOFF.md
@@ -1,6 +1,18 @@
 # HANDOFF �?" Restoration World
 
-## Session 6: R1 lighting pass (read this first)
+## Session 6, part 2: R2 equipment at real scale (read this first)
+
+Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.
+
+- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
+- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
+- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
+- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
+- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
+- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
+- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.
+
+## Session 6: R1 lighting pass
 
 Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.
 
diff --git a/docs/checks/R2-REVIEW-PROMPT.md b/docs/checks/R2-REVIEW-PROMPT.md
new file mode 100644
index 0000000..21960fb
--- /dev/null
+++ b/docs/checks/R2-REVIEW-PROMPT.md
@@ -0,0 +1,26 @@
+# R2 review brief (cross-vendor, equipment at real scale)
+
+This is a quality-assurance review of step R2 of docs/REALISM-GROWTH-PLAN.md: the three equipment props are rebuilt at the real size of their class, and the checkers prove size, face direction and UVs from the files.
+
+You are an independent reviewer. R1 (lighting) was cleared by review round 2 (receipts/R1/round2-codex.md, reviewed head 6ce1729). Two repositories: this one (Godot 4.7.2 client, tools, receipts) and the service worktree D:/ug-wt-rw-service (TypeScript, branch rw/uni-2951-service, commit b21b9322; unchanged by R2). The rule: ONE WORLD STATE, MANY RENDERERS. Rules live only in the service; the Godot client renders.
+
+What changed (compare with a72a096: `git diff a72a096 -- client tools docs`):
+- client/assets/equipment/real-dimensions.json (new): the real class size of each prop with its published figures and a source URL. Brand models are size references only and are not shown in the game. tools/build_equipment.py does not read this file.
+- tools/build_equipment.py: rebuilds the air mover, dehumidifier and moisture meter in Blender 4.5 at those sizes, with more parts, every part a closed solid, and metre UVs on every triangle (each triangle unfolded flat in its own plane). The three .glb files and equipment-manifest.json are its output.
+- tools/check_kit.py: for equipment, reads the size from the vertex positions (not the accessor min/max) and requires every axis within 10 percent of the real size; refuses a node transform; requires every closed part to be wound consistently (each edge once in each direction) with a positive signed volume, and every vertex normal on the outward side; requires UVs. Five new controls.
+- client/harness/scene_audit.gd: the metre-UV check now covers equipment as well as the kit; one new control.
+- client/levels/l1_home_base/home_base.gd: the two drying-storage dehumidifiers moved apart so the real-width units do not overlap. Nothing else in the scene changed.
+- The L1 note said the dehumidifier was inside-out. R2 measured the old file and found it was not; HANDOFF and ASSET_LOG say so.
+- Evidence: receipts/R2/ holds the filmed run on the R2 commit (level-run.json, checkpoints/*.png); receipts/R1/checkpoints/*.png are the frames before R2. The Phase 4 gate (receipts/phase4/) and done-gate contract v8 (seven criteria: the six R1 criteria plus the mesh inventory check) ran on this commit.
+
+Read only: docs/REALISM-GROWTH-PLAN.md, docs/HANDOFF.md (top section), client/assets/ASSET_LOG.md, client/assets/equipment/real-dimensions.json, client/assets/equipment/equipment-manifest.json, tools/build_equipment.py, tools/check_kit.py, client/harness/scene_audit.gd, client/levels/l1_home_base/home_base.gd, receipts/R2/* (open every PNG and compare with receipts/R1/checkpoints/*.png), receipts/phase4/phase4-check.txt. You may run the checkers and tools read-only, writing only into a temporary directory. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Blender 4.5: C:/Program Files/Blender Foundation/Blender 4.5/blender.exe. Do not change tracked files.
+
+Check each requirement and say whether the evidence supports it:
+1. Real size: does each recorded size match its cited source, and does each built file match the recorded size? Is the axis mapping right (GLB x width, y height, z depth)? Could a file at the wrong size, or with a node scale, pass check_kit?
+2. Face direction: could an inside-out part, a single flipped face, or inward normals pass? Is the claim that the old dehumidifier was not inside-out supported?
+3. UVs: do the equipment UVs measure metres, and does the scene audit now check them on equipment? Does each new control fail for its own reason?
+4. Look: compare each R2 checkpoint frame with its R1 frame. Is the equipment recognisable by type and at a believable size next to the walls and doors? Is anything harder to read, clipped or overlapping? Name what still makes it read as unreal.
+5. Scope: did anything other than the equipment files, the two placements and the checkers change (service, rules, HUD, labels, camera, lighting, kit, materials)? Do all L1 and R1 checks still pass?
+6. Assets and spend: was any file downloaded, bought or generated outside the build script? Is ASSET_LOG accurate per file? Any credential, publishing step, or real person or business shown in the game.
+
+Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 10540a8..9cb61cf 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -1,8 +1,13 @@
-"""Builds the core training-equipment props (Phase 5, UNI-2952) headless in Blender, one .glb each.
+"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).
 
 Run:  blender --background --python tools/build_equipment.py -- <out dir>
-Simple low-poly stand-ins modelled from primitives in this script (source: this script, licence: project-owned).
-Origin sits at floor level, centred. Writes <out dir>/equipment-manifest.json.
+Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
+R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
+this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
+faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
+UV as in metres), the same rule as the room kit.
+Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
+owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
 """
 import bpy
 import bmesh
@@ -21,41 +26,109 @@ def clear():
     bpy.ops.object.delete()
 
 
-def make(name, build):
-    bm = bmesh.new()
-    build(bm)
-    mesh = bpy.data.meshes.new(name)
-    bm.to_mesh(mesh)
-    bm.free()
-    obj = bpy.data.objects.new(name, mesh)
-    bpy.context.collection.objects.link(obj)
-    return obj
-
-
-def box(bm, size, center):
-    bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
-
-
-def cylinder(bm, radius, depth, center, segments=12):
-    bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
-                          matrix=Matrix.Translation(center))
-
-
-def air_mover(bm):  # snail-shell blower on the floor
-    cylinder(bm, 0.22, 0.30, Vector((0, 0, 0.25)))
-    box(bm, (0.30, 0.20, 0.18), Vector((0.25, 0, 0.18)))
-    box(bm, (0.08, 0.40, 0.05), Vector((0, 0, 0.025)))
-
-
-def dehumidifier(bm):  # upright box with a top handle
-    box(bm, (0.40, 0.30, 0.65), Vector((0, 0, 0.325)))
-    box(bm, (0.25, 0.04, 0.04), Vector((0, 0, 0.69)))
-
-
-def moisture_meter(bm):  # hand-held meter lying flat
-    box(bm, (0.07, 0.16, 0.025), Vector((0, 0, 0.0125)))
-    box(bm, (0.01, 0.01, 0.06), Vector((0.015, 0.085, 0.03)))
-    box(bm, (0.01, 0.01, 0.06), Vector((-0.015, 0.085, 0.03)))
+def box(bm, lo, hi, bevel=0.0):
+    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
+    size = Vector(hi) - Vector(lo)
+    center = (Vector(hi) + Vector(lo)) / 2
+    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
+    if bevel > 0:
+        verts = made["verts"]
+        edges = list({e for v in verts for e in v.link_edges})
+        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)
+
+
+def cylinder(bm, radius, lo, hi, axis, center, segments=20):
+    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
+    depth = hi - lo
+    mid = (lo + hi) / 2
+    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
+    at = Vector(center)
+    at["xyz".index(axis)] = mid
+    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
+                                 matrix=Matrix.Translation(at) @ rot)
+    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
+    for f in {f for v in made["verts"] for f in v.link_faces}:
+        f.normal_update()
+        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat
+
+
+def prism(bm, profile_xz, y0, y1):
+    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
+    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
+    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
+        f.normal_update()
+        f.smooth = abs(f.normal.y) < 0.5
+
+
+def air_mover(bm):
+    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
+    cx, cz = -0.023, 0.235  # scroll centre
+    pts = []
+    steps = 28
+    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
+        t = 1.5 * math.pi * k / steps
+        r = 0.150 + 0.045 * k / steps
+        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
+    x_out = 0.203
+    bottom = pts[-1][1]
+    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
+    prism(bm, profile, -0.13, 0.13)
+    for side in (-1, 1):  # air inlets on both sides
+        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
+        cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
+    cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
+    for y in (-0.2025, 0.1675):  # skids
+        box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
+    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
+        box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
+    for x in (-0.12, 0.10):  # handle posts and bar
+        box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
+    cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
+
+
+def dehumidifier(bm):
+    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
+    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
+    box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
+    for k in range(7):  # grille louvres
+        z = 0.33 + k * 0.07
+        box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
+    box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
+    for x in (-0.2825, 0.2825):  # rear wheels
+        cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
+    cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
+    for x in (-0.2, 0.2):  # front feet
+        box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
+    for x in (-0.2, 0.2):  # handle posts at the back
+        box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
+    cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
+
+
+def moisture_meter(bm):
+    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
+    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
+    box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
+    box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
+    box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
+    for x in (-0.008, 0.008):  # pins
+        cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
+
+
+def metre_uvs(bm):
+    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
+    uv = bm.loops.layers.uv.verify()
+    for f in bm.faces:
+        a, b, c = (l.vert.co for l in f.loops)
+        u = (b - a).normalized()
+        n = (b - a).cross(c - a).normalized()
+        w = n.cross(u)
+        for l in f.loops:
+            d = l.vert.co - a
+            l[uv].uv = (d.dot(u), d.dot(w))
 
 
 PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
@@ -66,20 +139,26 @@ def main():
     manifest = []
     for name, build in PIECES.items():
         clear()
-        obj = make(name, build)
+        bm = bmesh.new()
+        build(bm)
+        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
+        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
+        metre_uvs(bm)
+        mesh = bpy.data.meshes.new(name)
+        bm.to_mesh(mesh)
+        bm.free()
+        obj = bpy.data.objects.new(name, mesh)
+        bpy.context.collection.objects.link(obj)
         bpy.context.view_layer.objects.active = obj
         obj.select_set(True)
-        bpy.ops.object.mode_set(mode="EDIT")
-        bpy.ops.mesh.select_all(action="SELECT")
-        bpy.ops.mesh.quads_convert_to_tris()
-        bpy.ops.object.mode_set(mode="OBJECT")
         path = os.path.join(OUT, name + ".glb")
-        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB")
+        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
         with open(path, "rb") as f:
             digest = hashlib.sha256(f.read()).hexdigest()
         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
-                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "sha256": digest,
-                         "source": "tools/build_equipment.py (modelled from primitives)", "licence": "project-owned, no third-party content"})
+                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
+                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
+                         "licence": "project-owned, no third-party content"})
     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")
diff --git a/tools/check_kit.py b/tools/check_kit.py
index f70ccaa..d2be118 100644
--- a/tools/check_kit.py
+++ b/tools/check_kit.py
@@ -5,12 +5,20 @@ For every .glb under client/assets/kit and client/assets/equipment:
   - its sha256 must equal the manifest sha256;
   - its triangle count is DERIVED from the GLB (indices accessor count / 3 per TRIANGLES primitive, or
     POSITION count / 3 when unindexed) and must equal the manifest count;
-  - kit pieces must carry TEXCOORD_0 on every primitive (equipment props carry no textures yet).
+  - kit and equipment pieces must carry TEXCOORD_0 on every primitive (equipment UVs since R2; the scene audit checks
+    that they are metres);
+  - equipment only (R2): the size of the piece, read from its vertex positions (not the accessor min/max), must be within
+    the tolerance of the real class dimensions in client/assets/equipment/real-dimensions.json on every axis; no node may
+    carry a transform (the size must live in the mesh); every closed part must have consistent winding (each edge used
+    once in each direction) and a positive signed volume (faces point outward), and every vertex normal must lie on the
+    outward side of its face.
 The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
 instantiates the kit yet; a scene check belongs to L1).
 
 Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
-a wrong hash, a wrong triangle count, a primitive without UVs) and fails unless every control is caught.
+a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
+an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs) and fails unless every
+control is caught.
 """
 import hashlib
 import json
@@ -21,10 +29,14 @@ import sys
 ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
 SETS = {
     "kit": {"dir": os.path.join(ROOT, "client", "assets", "kit"), "manifest": "kit-manifest.json", "uv": True},
-    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": False},
+    "equipment": {"dir": os.path.join(ROOT, "client", "assets", "equipment"), "manifest": "equipment-manifest.json", "uv": True},
 }
 BUDGET = 150_000
 TRIANGLES = 4  # glTF primitive.mode default
+REAL = os.path.join(ROOT, "client", "assets", "equipment", "real-dimensions.json")
+COMPONENT = {5121: "B", 5123: "H", 5125: "I", 5126: "f"}
+WIDTH = {"SCALAR": 1, "VEC2": 2, "VEC3": 3, "VEC4": 4}
+WELD = 1e-5  # metres: positions closer than this are the same point when finding closed parts
 
 
 def glb_json(path_or_bytes):
@@ -56,7 +68,117 @@ def triangles_in(doc):
     return total
 
 
-def check_set(name, files, manifest, need_uv):
+def glb_bin(raw):
+    """The BIN chunk of a GLB (empty bytes when it has none)."""
+    jl = struct.unpack_from("<I", raw, 12)[0]
+    off = 20 + jl
+    if off + 8 > len(raw):
+        return b""
+    bl, kind = struct.unpack_from("<I4s", raw, off)
+    return raw[off + 8:off + 8 + bl] if kind == b"BIN\0" else b""
+
+
+def glb_pack(doc, binary):
+    body = json.dumps(doc).encode("utf-8")
+    body += b" " * (-len(body) % 4)
+    binary = bytes(binary) + b"\0" * (-len(binary) % 4)
+    out = struct.pack("<I4s", len(body), b"JSON") + body + struct.pack("<I4s", len(binary), b"BIN\0") + binary
+    return b"glTF" + struct.pack("<II", 2, 12 + len(out)) + out
+
+
+def accessor_span(doc, i):
+    """(byte offset into BIN, element stride, struct format, element count) for accessor i."""
+    a = doc["accessors"][i]
+    bv = doc["bufferViews"][a["bufferView"]]
+    fmt = "<" + COMPONENT[a["componentType"]] * WIDTH[a["type"]]
+    stride = bv.get("byteStride") or struct.calcsize(fmt)
+    return bv.get("byteOffset", 0) + a.get("byteOffset", 0), stride, fmt, a["count"]
+
+
+def read_accessor(doc, binary, i):
+    base, stride, fmt, count = accessor_span(doc, i)
+    return [struct.unpack_from(fmt, binary, base + k * stride) for k in range(count)]
+
+
+def _sub(a, b):
+    return (a[0] - b[0], a[1] - b[1], a[2] - b[2])
+
+
+def _cross(a, b):
+    return (a[1] * b[2] - a[2] * b[1], a[2] * b[0] - a[0] * b[2], a[0] * b[1] - a[1] * b[0])
+
+
+def _dot(a, b):
+    return a[0] * b[0] + a[1] * b[1] + a[2] * b[2]
+
+
+def equipment_geometry(f, doc, binary, real):
+    """R2 checks on one equipment piece: size from the vertex positions, no node transform, and every closed part
+    wound outward with outward normals. Returns a list of problems."""
+    problems = []
+    for n in doc.get("nodes", []):
+        if any(k in n for k in ("matrix", "translation", "rotation", "scale")):
+            problems.append(f"equipment/{f}: node {n.get('name', '?')} carries a transform; the size must live in the mesh")
+    tris, normals_in = [], 0
+    for mesh in doc.get("meshes", []):
+        for pr in mesh.get("primitives", []):
+            pos = read_accessor(doc, binary, pr["attributes"]["POSITION"])
+            idx = [x[0] for x in read_accessor(doc, binary, pr["indices"])] if "indices" in pr else list(range(len(pos)))
+            nrm = read_accessor(doc, binary, pr["attributes"]["NORMAL"]) if "NORMAL" in pr["attributes"] else None
+            if nrm is None:
+                problems.append(f"equipment/{f}: a primitive has no vertex normals")
+            for t in range(0, len(idx) - 2, 3):
+                a, b, c = (pos[idx[t + k]] for k in range(3))
+                tris.append((a, b, c))
+                face = _cross(_sub(b, a), _sub(c, a))
+                if nrm is not None:
+                    normals_in += sum(1 for k in range(3) if _dot(face, nrm[idx[t + k]]) <= 0)
+    if not tris:
+        return problems + [f"equipment/{f}: no triangles to measure"]
+    size = [max(p[i] for t in tris for p in t) - min(p[i] for t in tris for p in t) for i in range(3)]
+    want = real["pieces"].get(f)
+    if want is None:
+        problems.append(f"equipment/{f}: no real class dimensions recorded in real-dimensions.json")
+    else:
+        tol = real["tolerance"]
+        for axis, got, ref in zip("xyz", size, want["size_m"]):
+            if abs(got - ref) > tol * ref:
+                problems.append(f"equipment/{f}: {axis} size {got:.3f} m is not within {tol:.0%} of the real {ref:.3f} m ({want['reference']})")
+    if normals_in:
+        problems.append(f"equipment/{f}: {normals_in} vertex normals point inward (against the face winding)")
+    # Closed parts: weld positions, join triangles that share a welded point, then check each part.
+    def key(p):
+        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
+    parent = {}
+
+    def root(k):
+        while parent.setdefault(k, k) != k:
+            parent[k] = parent[parent[k]]
+            k = parent[k]
+        return k
+    keyed = [tuple(key(p) for p in t) for t in tris]
+    for t in keyed:
+        for k in t[1:]:
+            parent[root(k)] = root(t[0])
+    parts = {}
+    for t, raw_t in zip(keyed, tris):
+        parts.setdefault(root(t[0]), []).append((t, raw_t))
+    for n, part in enumerate(parts.values()):
+        directed = {}
+        volume = 0.0
+        for t, (a, b, c) in part:
+            for e in ((t[0], t[1]), (t[1], t[2]), (t[2], t[0])):
+                directed[e] = directed.get(e, 0) + 1
+            volume += _dot(a, _cross(b, c)) / 6.0
+        bad = [e for e, k in directed.items() if k != 1 or directed.get((e[1], e[0]), 0) != 1]
+        if bad:
+            problems.append(f"equipment/{f}: part {n} is not closed with consistent winding ({len(bad)} edges; a flipped or missing face)")
+        elif volume <= 0:
+            problems.append(f"equipment/{f}: part {n} is inside-out (signed volume {volume:.6f} m3)")
+    return problems
+
+
+def check_set(name, files, manifest, need_uv, real=None):
     """files: {filename: bytes}. manifest: parsed manifest dict. Returns (problems, derived_triangles)."""
     problems, derived = [], 0
     listed = {p["file"]: p for p in manifest["pieces"]}
@@ -85,6 +207,11 @@ def check_set(name, files, manifest, need_uv):
             for i, pr in enumerate(prims):
                 if "TEXCOORD_0" not in pr.get("attributes", {}):
                     problems.append(f"{name}/{f}: primitive {i} has no TEXCOORD_0 (no UVs)")
+        if real is not None:
+            try:
+                problems += equipment_geometry(f, doc, glb_bin(raw), real)
+            except Exception as ex:
+                problems.append(f"{name}/{f}: geometry unreadable ({ex})")
     return problems, derived
 
 
@@ -130,14 +257,89 @@ def controls(kit_files, kit_manifest):
     return results
 
 
+def _rehash(manifest, f, raw):
+    import copy
+    m = copy.deepcopy(manifest)
+    for p in m["pieces"]:
+        if p["file"] == f:
+            p["sha256"] = hashlib.sha256(raw).hexdigest()
+    return m
+
+
+def _edit_bin(raw, edit):
+    """Rebuild a GLB after edit(doc, bytearray BIN) changed its JSON or data in place."""
+    doc, _ = glb_json(raw)
+    binary = bytearray(glb_bin(raw))
+    edit(doc, binary)
+    return glb_pack(doc, binary)
+
+
+def equipment_controls(eq_files, eq_manifest, real):
+    """R2 controls: each plants one defect in one equipment file and must raise its own finding."""
+    results = []
+    f = "dehumidifier.glb" if "dehumidifier.glb" in eq_files else sorted(eq_files)[0]
+
+    def half_scale(doc, b):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["POSITION"])
+                for k in range(count):
+                    v = struct.unpack_from(fmt, b, base + k * stride)
+                    struct.pack_into(fmt, b, base + k * stride, *(x * 0.5 for x in v))
+
+    def reverse(doc, b, only_first=False):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                base, stride, fmt, count = accessor_span(doc, pr["indices"])
+                for t in range(0, 3 if only_first else count - 2, 3):
+                    i1 = struct.unpack_from(fmt, b, base + (t + 1) * stride)
+                    i2 = struct.unpack_from(fmt, b, base + (t + 2) * stride)
+                    struct.pack_into(fmt, b, base + (t + 1) * stride, *i2)
+                    struct.pack_into(fmt, b, base + (t + 2) * stride, *i1)
+                if only_first:
+                    return
+
+    def flip_normals(doc, b):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                base, stride, fmt, count = accessor_span(doc, pr["attributes"]["NORMAL"])
+                for k in range(count):
+                    v = struct.unpack_from(fmt, b, base + k * stride)
+                    struct.pack_into(fmt, b, base + k * stride, *(-x for x in v))
+
+    def inside_out(doc, b):
+        reverse(doc, b)
+        flip_normals(doc, b)
+
+    def no_uvs(doc, _b):
+        for mesh in doc["meshes"]:
+            for pr in mesh["primitives"]:
+                pr["attributes"].pop("TEXCOORD_0", None)
+
+    cases = [
+        ("equipment piece at half scale", half_scale, "not within"),
+        ("inside-out equipment piece", inside_out, "inside-out"),
+        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
+        ("normals pointing inward", flip_normals, "normals point inward"),
+        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
+    ]
+    for label, edit, finding in cases:
+        bad = _edit_bin(eq_files[f], edit)
+        pr, _ = check_set("equipment", {**eq_files, f: bad}, _rehash(eq_manifest, f, bad), True, real)
+        results.append((label, any(finding in x and f in x for x in pr)))
+    return results
+
+
 def main():
     control = "--control" in sys.argv[1:]
     problems, derived = [], 0
     sets = {}
+    with open(REAL, encoding="utf-8") as fh:
+        real = json.load(fh)
     for name, spec in SETS.items():
         files, manifest = load_set(spec)
         sets[name] = (files, manifest)
-        pr, tris = check_set(name, files, manifest, spec["uv"])
+        pr, tris = check_set(name, files, manifest, spec["uv"], real if name == "equipment" else None)
         problems += pr
         derived += tris
     if derived >= BUDGET:
@@ -148,8 +350,9 @@ def main():
         eq_files, eq_manifest = sets["equipment"]
         results = controls(kit_files, kit_manifest)[:-1]
         swapped = dict(eq_files); first = sorted(swapped)[0]; swapped[first] = kit_files[sorted(kit_files)[0]]
-        pr, _ = check_set("equipment", swapped, eq_manifest, False)
+        pr, _ = check_set("equipment", swapped, eq_manifest, True, real)
         results.append(("equipment swap", any("sha256" in x and first in x for x in pr)))
+        results += equipment_controls(eq_files, eq_manifest, real)
         for label, caught in results:
             print(f"control {label}: {'caught' if caught else 'MISSED'}")
             if not caught:
PASS service_tests_and_typecheck
s deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 69ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 69ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 4ms[0m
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
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.520s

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
frames=10225 avg_fps=340.8 1%low=140.2 p99=3.94ms max=68.68ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
{
  "client_commit": "8f90249cb783864b4ae13a5e5b35f78417573f68",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-home-base",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    281,
    281
  ],
  "avi_sha256": "9fb07f82125ec0fb6b03a60e8781b8e9b56302a4a6cd183b82dfcd490d5b96dc",
  "avi_bytes": 33954204,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "equipment-bay": "checkpoints\\equipment-bay.png"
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
{
  "avg_fps": 144.887436941231,
  "avg_frame_ms": 6.90190965560125,
  "duration_s": 300.0,
  "frames": 43467,
  "max_frame_ms": 96.926,
  "measured_s": 300.005307,
  "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
  "one_percent_low_fps": 137.463951263815,
  "p99_frame_ms": 7.008,
  "scene": "res://levels/l1_home_base/home_base.tscn",
  "scene_verified_running": true,
  "settings": {
    "adapter": "NVIDIA GeForce GTX 1050",
    "debug_build": false,
    "driver": "vulkan",
    "godot_version": "4.7.2-stable (official)",
    "renderer": "forward_plus",
    "resolution": "1920x1080",
    "vsync": "disabled"
  },
  "stall_threshold_ms": 100.0,
  "stalls": 0,
  "warmup_s": 60.0,
  "thresholds_stated_in_advance": {
    "avg_fps_min": 60,
    "one_percent_low_fps_min": 45,
    "stall_threshold_ms": 100,
    "allowed_stalls": null
  },
  "service": "live service on 8787 during the run",
  "evaluation": {
    "mode": "record-only (before L22)",
    "would_pass": {
      "avg_fps": true,
      "one_percent_low_fps": true
    }
  }
}
{
  "actions_run": 4,
  "assertions_passed": 30,
  "assertions_run": 30,
  "checkpoints_hit": [
    "wide",
    "office",
    "equipment-bay"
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
      "id": "l1-create",
      "name": "Fictional Restorers Pty Ltd",
      "type": "create-business"
    },
    {
      "address": {
        "country": "US",
        "line1": "1 Example Street",
        "postcode": "97477",
        "region": "OR",
        "suburb": "Springfield"
      },
      "expectedRevision": 1.0,
      "id": "l1-abroad",
      "name": "Offshore Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "AU",
        "line1": "3 Fictional Lane",
        "region": "QLD",
        "suburb": "Newmarket"
      },
      "expectedRevision": 1.0,
      "id": "l1-missing",
      "name": "Incomplete Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "NZ",
        "line1": "9 Fictional Street",
        "postcode": "1011",
        "region": "Auckland",
        "suburb": "Ponsonby"
      },
      "expectedRevision": 1.0,
      "id": "l1-second",
      "name": "Second Restorers",
      "type": "create-business"
    }
  ],
  "debug_build": true,
  "display": {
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
        "id": "l1-create",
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
    },
    {
      "code": "invalid-address",
      "reason": "country-outside-au-nz",
      "replayed": false,
      "status": 400
    },
    {
      "code": "invalid-command",
      "reason": "",
      "replayed": false,
      "status": 400
    },
    {
      "code": "invalid-stage",
      "reason": "",
      "replayed": false,
      "status": 409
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
      "actual": null,
      "assertion": {
        "after_action": 0.0,
        "equals": null,
        "path": "homeBase"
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
      "actual": "AU",
      "assertion": {
        "after_action": 1.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "QLD",
      "assertion": {
        "after_action": 1.0,
        "equals": "QLD",
        "path": "business.address.region"
      },
      "passed": true
    },
    {
      "actual": "4006",
      "assertion": {
        "after_action": 1.0,
        "equals": "4006",
        "path": "business.address.postcode"
      },
      "passed": true
    },
    {
      "actual": "AUD",
      "assertion": {
        "after_action": 1.0,
        "equals": "AUD",
        "path": "business.currency"
      },
      "passed": true
    },
    {
      "actual": "Australia/Brisbane",
      "assertion": {
        "after_action": 1.0,
        "equals": "Australia/Brisbane",
        "path": "business.timeZone"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.reputation"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.businessCredits"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.capability"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.industryContribution"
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
      "actual": "briefing",
      "assertion": {
        "after_action": 1.0,
        "equals": "briefing",
        "path": "stage"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 2.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-address",
      "assertion": {
        "after_action": 2.0,
        "equals": "invalid-address",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": "country-outside-au-nz",
      "assertion": {
        "after_action": 2.0,
        "equals": "country-outside-au-nz",
        "response": "reason"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 2.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "Fictional Restorers Pty Ltd",
      "assertion": {
        "after_action": 2.0,
        "equals": "Fictional Restorers Pty Ltd",
        "path": "business.name"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 3.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-command",
      "assertion": {
        "after_action": 3.0,
        "equals": "invalid-command",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 3.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": 409,
      "assertion": {
        "after_action": 4.0,
        "equals": 409.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-stage",
      "assertion": {
        "after_action": 4.0,
        "equals": "invalid-stage",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 4.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "AU",
      "assertion": {
        "after_action": 4.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "simulation",
      "assertion": {
        "after_action": 4.0,
        "equals": "simulation",
        "path": "source"
      },
      "passed": true
    },
    {
      "actual": "not-assessed",
      "assertion": {
        "after_action": 4.0,
        "equals": "not-assessed",
        "path": "professionalEvidence"
      },
      "passed": true
    }
  ],
  "run_file_sha256": "6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781",
  "run_id": "l1-home-base",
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
          "id": "l1-create",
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
          "id": "l1-create",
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
          "id": "l1-create",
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
          "id": "l1-create",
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
{"ok":true,"events":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}],"audit":[],"attempts":[{"seq":1,"kind":"control","actor":null,"input":"briefing","control":"goto","outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":0,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":null,"homeBase":null,"history":[]}},{"seq":2,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"12 Fictional Road","postcode":"4006","region":"QLD","suburb":"Fortitude Valley"},"expectedRevision":0,"id":"l1-create","name":"Fictional Restorers Pty Ltd","type":"create-business"},"control":null,"outcome":"accepted","code":null,"reason":null,"status":200,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":3,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"US","line1":"1 Example Street","postcode":"97477","region":"OR","suburb":"Springfield"},"expectedRevision":1,"id":"l1-abroad","name":"Offshore Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-address","reason":"country-outside-au-nz","status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":4,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"AU","line1":"3 Fictional Lane","region":"QLD","suburb":"Newmarket"},"expectedRevision":1,"id":"l1-missing","name":"Incomplete Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-command","reason":null,"status":400,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}},{"seq":5,"kind":"command","actor":"local-test-identity","input":{"address":{"country":"NZ","line1":"9 Fictional Street","postcode":"1011","region":"Auckland","suburb":"Ponsonby"},"expectedRevision":1,"id":"l1-second","name":"Second Restorers","type":"create-business"},"control":null,"outcome":"rejected","code":"invalid-stage","reason":null,"status":409,"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}],"state":{"schemaVersion":1,"scenarioVersion":"capacity-pressure-v1","source":"simulation","role":"technician","stage":"briefing","revision":1,"warehouse":{"name":"Fictional training warehouse","availableCapacity":100},"consequence":null,"progression":{"reflections":0,"completedScenarios":0},"professionalEvidence":"not-assessed","business":{"name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"},"currency":"AUD","timeZone":"Australia/Brisbane","stats":{"reputation":0,"businessCredits":0,"capability":0,"industryContribution":0}},"homeBase":{"areas":[{"id":"office","label":"Office"},{"id":"dispatch","label":"Dispatch"},{"id":"equipment-bay","label":"Equipment bay"},{"id":"vehicle-area","label":"Vehicle area"},{"id":"drying-storage","label":"Drying storage"}]},"history":[{"id":"l1-create","expectedRevision":0,"type":"create-business","name":"Fictional Restorers Pty Ltd","address":{"line1":"12 Fictional Road","suburb":"Fortitude Valley","region":"QLD","postcode":"4006","country":"AU"}}]}}

 exited 1 in 783ms:
M	.claude/done/ACTIVE.json
A	.claude/done/work/w_0aff42f806d3/contract.json
A	.claude/done/work/w_0aff42f806d3/lock.json
M	client/assets/ASSET_LOG.md
M	client/assets/equipment/air_mover.glb
M	client/assets/equipment/dehumidifier.glb
M	client/assets/equipment/equipment-manifest.json
M	client/assets/equipment/moisture_meter.glb
A	client/assets/equipment/real-dimensions.json
M	client/harness/scene_audit.gd
M	client/levels/l1_home_base/home_base.gd
M	docs/HANDOFF.md
A	docs/checks/R2-REVIEW-PROMPT.md
A	receipts/R2/checkpoints/equipment-bay.png
A	receipts/R2/checkpoints/office.png
A	receipts/R2/checkpoints/wide.png
A	receipts/R2/l1-after-r2.json
A	receipts/R2/l1-home-base.record.json
A	receipts/R2/l1-home-base.service-evidence.json
A	receipts/R2/level-run.json
M	receipts/phase4/bench-selftest.json
M	receipts/phase4/control/run-harness.json
M	receipts/phase4/export-check.json
M	receipts/phase4/phase4-check.json
M	receipts/phase4/phase4-check.txt
M	receipts/phase4/run-harness.json
M	tools/build_equipment.py
M	tools/check_kit.py
b21b932255ce41049cf503cf0b06f58804323dae

Name       Source                                                                     
----       ------                                                                     
python.exe C:\Program Files\Python311\python.exe                                      
godot.exe  C:\Users\Disaster Recovery 4\AppData\Local\Microsoft\WinGet\Links\godot.exe



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/assets/ASSET_LOG.md'; Get-Content -LiteralPath 'receipts/phase4/phase4-check.txt'; Get-Content -LiteralPath 'receipts/R2/level-run.json'; Get-Content -LiteralPath 'receipts/R2/l1-after-r2.json'; git diff a72a096 -- client/levels/l1_home_base/home_base.gd client/harness/scene_audit.gd tools/build_equipment.py" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 297ms:
# Asset log (Phase 5, UNI-2952)

Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.

| Asset | Source | Licence | Check |
|---|---|---|---|
| client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
| client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
| client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
| client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
| client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
| client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
| client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |

| client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
| client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
| client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
| client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |

Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.

Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.

gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.

Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.

Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.

L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.

Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).
PASS service_tests_and_typecheck
s deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m6:55:14 am[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_displayed_reads_the_labels_not_a_cache[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_hud_shows_only_values_the_service_holds[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 7ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 69ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 8 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (8/8)[0m
[38;2;233;150;122mTotal execution time: 69ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_58/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
hook 'GdUnitHtmlTestReporter' installed.[0m
[38;2;100;149;237mSession hook 'GdUnitXMLTestReporter' installed.[0m
[38;2;0;206;209mRun Test Suite: [0m[38;2;250;235;215mres://tests_control/test_must_fail.gd[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests_control/test_must_fail.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_control_deliberately_fails[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 4ms[0m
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
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_59/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.520s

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
frames=10225 avg_fps=340.8 1%low=140.2 p99=3.94ms max=68.68ms stalls=0 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
{
  "client_commit": "8f90249cb783864b4ae13a5e5b35f78417573f68",
  "client_tree_clean": true,
  "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
  "service_tree_clean": true,
  "run": "l1-home-base",
  "film": {
    "fps": 30,
    "resolution": "1920x1080",
    "note": "Movie Maker recording; record-keeping only, never a performance measure"
  },
  "client_exit": 0,
  "attempts_before": 0,
  "problems": [],
  "avi_frames": [
    281,
    281
  ],
  "avi_sha256": "9fb07f82125ec0fb6b03a60e8781b8e9b56302a4a6cd183b82dfcd490d5b96dc",
  "avi_bytes": 33954204,
  "checkpoints": {
    "wide": "checkpoints\\wide.png",
    "office": "checkpoints\\office.png",
    "equipment-bay": "checkpoints\\equipment-bay.png"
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
{
  "avg_fps": 144.887436941231,
  "avg_frame_ms": 6.90190965560125,
  "duration_s": 300.0,
  "frames": 43467,
  "max_frame_ms": 96.926,
  "measured_s": 300.005307,
  "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
  "one_percent_low_fps": 137.463951263815,
  "p99_frame_ms": 7.008,
  "scene": "res://levels/l1_home_base/home_base.tscn",
  "scene_verified_running": true,
  "settings": {
    "adapter": "NVIDIA GeForce GTX 1050",
    "debug_build": false,
    "driver": "vulkan",
    "godot_version": "4.7.2-stable (official)",
    "renderer": "forward_plus",
    "resolution": "1920x1080",
    "vsync": "disabled"
  },
  "stall_threshold_ms": 100.0,
  "stalls": 0,
  "warmup_s": 60.0,
  "thresholds_stated_in_advance": {
    "avg_fps_min": 60,
    "one_percent_low_fps_min": 45,
    "stall_threshold_ms": 100,
    "allowed_stalls": null
  },
  "service": "live service on 8787 during the run",
  "evaluation": {
    "mode": "record-only (before L22)",
    "would_pass": {
      "avg_fps": true,
      "one_percent_low_fps": true
    }
  }
}
diff --git a/client/harness/scene_audit.gd b/client/harness/scene_audit.gd
index 69cba3a..3723c49 100644
--- a/client/harness/scene_audit.gd
+++ b/client/harness/scene_audit.gd
@@ -14,7 +14,8 @@ extends SceneTree
 ##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
 ##     attached material equals the file parsed from disk property by property, so a material that merely took over the
 ##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
-##   - kit pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2 note 3);
+##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
+##     note 3; equipment since R2);
 ##   - the five area anchors and their labels exist;
 ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
 ##     Phase 5 inventory totals deferred to L1.
@@ -105,8 +106,7 @@ func audit(world: Node, label: String) -> int:
 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
 				continue
 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
-			if src.begins_with(RWHomeBase.KIT):
-				_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
+			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
 	for id in RWTypes.AREAID_ALL:
 		if world.find_child("area_" + id, true, false) == null:
 			_fail("%s: area %s missing" % [label, id])
@@ -351,3 +351,24 @@ func _controls(scene: RWHomeBase) -> void:
 		print("control UVs at half scale: caught")
 	else:
 		_fail("control not caught: UVs at half scale")
+
+	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
+	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
+	w = scene.build_world()
+	var dh := _first(w, "dehumidifier.glb")
+	var dh_path: String = dh.mesh.resource_path
+	var dh_real: Mesh = dh.mesh
+	var fake := ArrayMesh.new()
+	for s in dh_real.get_surface_count():
+		var a := dh_real.surface_get_arrays(s)
+		var half := PackedVector2Array()
+		for uv in a[Mesh.ARRAY_TEX_UV]:
+			half.append(uv * 0.5)
+		a[Mesh.ARRAY_TEX_UV] = half
+		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
+	fake.take_over_path(dh_path)
+	dh.mesh = fake
+	for s in fake.get_surface_count():
+		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
+	_control("equipment UVs at half scale", w, "not in metres")
+	dh_real.take_over_path(dh_path)
diff --git a/client/levels/l1_home_base/home_base.gd b/client/levels/l1_home_base/home_base.gd
index de47afc..6ecf55a 100644
--- a/client/levels/l1_home_base/home_base.gd
+++ b/client/levels/l1_home_base/home_base.gd
@@ -39,7 +39,7 @@ const POSTS := [[0, 0], [4, 0], [8, 0], [0, 4], [4, 4], [8, 4], [0, 6], [4, 6],
 ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
 const EQUIPMENT_PLACES := [
 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
-	["dehumidifier.glb", 4.8, 5.2, 0], ["dehumidifier.glb", 5.4, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
+	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
 ]
 ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
 const VIEWS := {
diff --git a/tools/build_equipment.py b/tools/build_equipment.py
index 10540a8..9cb61cf 100644
--- a/tools/build_equipment.py
+++ b/tools/build_equipment.py
@@ -1,8 +1,13 @@
-"""Builds the core training-equipment props (Phase 5, UNI-2952) headless in Blender, one .glb each.
+"""Builds the core training-equipment props headless in Blender, one .glb each (Phase 5 UNI-2952; real scale since R2).
 
 Run:  blender --background --python tools/build_equipment.py -- <out dir>
-Simple low-poly stand-ins modelled from primitives in this script (source: this script, licence: project-owned).
-Origin sits at floor level, centred. Writes <out dir>/equipment-manifest.json.
+Modelled in this script from simple solids (source: this script, licence: project-owned, no third-party content).
+R2: each prop is built at the real size of its class (sources in client/assets/equipment/real-dimensions.json, which
+this script does not read; tools/check_kit.py compares the built files with it). Every part is a closed solid with its
+faces pointing outward, and every triangle carries metre UVs (unfolded flat in its own plane, so each edge is as long in
+UV as in metres), the same rule as the room kit.
+Axes (Blender, z up): x = width, z = height, -y = the front, which becomes +z in the GLB and in Godot (toward the
+owner camera). Origin at floor level, centred. Writes <out dir>/equipment-manifest.json.
 """
 import bpy
 import bmesh
@@ -21,41 +26,109 @@ def clear():
     bpy.ops.object.delete()
 
 
-def make(name, build):
-    bm = bmesh.new()
-    build(bm)
-    mesh = bpy.data.meshes.new(name)
-    bm.to_mesh(mesh)
-    bm.free()
-    obj = bpy.data.objects.new(name, mesh)
-    bpy.context.collection.objects.link(obj)
-    return obj
-
-
-def box(bm, size, center):
-    bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
-
-
-def cylinder(bm, radius, depth, center, segments=12):
-    bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
-                          matrix=Matrix.Translation(center))
-
-
-def air_mover(bm):  # snail-shell blower on the floor
-    cylinder(bm, 0.22, 0.30, Vector((0, 0, 0.25)))
-    box(bm, (0.30, 0.20, 0.18), Vector((0.25, 0, 0.18)))
-    box(bm, (0.08, 0.40, 0.05), Vector((0, 0, 0.025)))
-
-
-def dehumidifier(bm):  # upright box with a top handle
-    box(bm, (0.40, 0.30, 0.65), Vector((0, 0, 0.325)))
-    box(bm, (0.25, 0.04, 0.04), Vector((0, 0, 0.69)))
-
-
-def moisture_meter(bm):  # hand-held meter lying flat
-    box(bm, (0.07, 0.16, 0.025), Vector((0, 0, 0.0125)))
-    box(bm, (0.01, 0.01, 0.06), Vector((0.015, 0.085, 0.03)))
-    box(bm, (0.01, 0.01, 0.06), Vector((-0.015, 0.085, 0.03)))
+def box(bm, lo, hi, bevel=0.0):
+    """Closed box from corner lo to corner hi; bevel > 0 chamfers its edges (one segment, still closed)."""
+    size = Vector(hi) - Vector(lo)
+    center = (Vector(hi) + Vector(lo)) / 2
+    made = bmesh.ops.create_cube(bm, size=1.0, matrix=Matrix.Translation(center) @ Matrix.Diagonal((*size, 1.0)))
+    if bevel > 0:
+        verts = made["verts"]
+        edges = list({e for v in verts for e in v.link_edges})
+        bmesh.ops.bevel(bm, geom=verts + edges, offset=bevel, segments=1, affect="EDGES", profile=0.5)
+
+
+def cylinder(bm, radius, lo, hi, axis, center, segments=20):
+    """Closed cylinder along axis ("x", "y" or "z") from lo to hi, centred on the other two coordinates in center."""
+    depth = hi - lo
+    mid = (lo + hi) / 2
+    rot = {"x": Matrix.Rotation(math.pi / 2, 4, "Y"), "y": Matrix.Rotation(math.pi / 2, 4, "X"), "z": Matrix.Identity(4)}[axis]
+    at = Vector(center)
+    at["xyz".index(axis)] = mid
+    made = bmesh.ops.create_cone(bm, cap_ends=True, segments=segments, radius1=radius, radius2=radius, depth=depth,
+                                 matrix=Matrix.Translation(at) @ rot)
+    ax = Vector((1, 0, 0)) if axis == "x" else Vector((0, 1, 0)) if axis == "y" else Vector((0, 0, 1))
+    for f in {f for v in made["verts"] for f in v.link_faces}:
+        f.normal_update()
+        f.smooth = abs(f.normal.dot(ax)) < 0.5  # round sides smooth, flat caps flat
+
+
+def prism(bm, profile_xz, y0, y1):
+    """Closed prism: a polygon in the x-z plane (counter-clockwise) extruded from y0 to y1. Sides smooth."""
+    verts = [bm.verts.new((x, y0, z)) for x, z in profile_xz]
+    face = bm.faces.new(verts)
+    ext = bmesh.ops.extrude_face_region(bm, geom=[face])
+    moved = [g for g in ext["geom"] if isinstance(g, bmesh.types.BMVert)]
+    bmesh.ops.translate(bm, verts=moved, vec=(0, y1 - y0, 0))
+    for f in [g for g in ext["geom"] if isinstance(g, bmesh.types.BMFace)]:
+        f.normal_update()
+        f.smooth = abs(f.normal.y) < 0.5
+
+
+def air_mover(bm):
+    """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
+    cx, cz = -0.023, 0.235  # scroll centre
+    pts = []
+    steps = 28
+    for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
+        t = 1.5 * math.pi * k / steps
+        r = 0.150 + 0.045 * k / steps
+        pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
+    x_out = 0.203
+    bottom = pts[-1][1]
+    profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
+    prism(bm, profile, -0.13, 0.13)
+    for side in (-1, 1):  # air inlets on both sides
+        lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
+        cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
+    cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
+    for y in (-0.2025, 0.1675):  # skids
+        box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
+    for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
+        box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
+    for x in (-0.12, 0.10):  # handle posts and bar
+        box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
+    cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
+
+
+def dehumidifier(bm):
+    """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
+    box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
+    box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
+    for k in range(7):  # grille louvres
+        z = 0.33 + k * 0.07
+        box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
+    box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
+    for x in (-0.2825, 0.2825):  # rear wheels
+        cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
+    cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
+    for x in (-0.2, 0.2):  # front feet
+        box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
+    for x in (-0.2, 0.2):  # handle posts at the back
+        box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
+    cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
+
+
+def moisture_meter(bm):
+    """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
+    box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
+    box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
+    box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
+    box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
+    for x in (-0.008, 0.008):  # pins
+        cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
+
+
+def metre_uvs(bm):
+    """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
+    uv = bm.loops.layers.uv.verify()
+    for f in bm.faces:
+        a, b, c = (l.vert.co for l in f.loops)
+        u = (b - a).normalized()
+        n = (b - a).cross(c - a).normalized()
+        w = n.cross(u)
+        for l in f.loops:
+            d = l.vert.co - a
+            l[uv].uv = (d.dot(u), d.dot(w))
 
 
 PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
@@ -66,20 +139,26 @@ def main():
     manifest = []
     for name, build in PIECES.items():
         clear()
-        obj = make(name, build)
+        bm = bmesh.new()
+        build(bm)
+        bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
+        bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
+        metre_uvs(bm)
+        mesh = bpy.data.meshes.new(name)
+        bm.to_mesh(mesh)
+        bm.free()
+        obj = bpy.data.objects.new(name, mesh)
+        bpy.context.collection.objects.link(obj)
         bpy.context.view_layer.objects.active = obj
         obj.select_set(True)
-        bpy.ops.object.mode_set(mode="EDIT")
-        bpy.ops.mesh.select_all(action="SELECT")
-        bpy.ops.mesh.quads_convert_to_tris()
-        bpy.ops.object.mode_set(mode="OBJECT")
         path = os.path.join(OUT, name + ".glb")
-        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB")
+        bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
         with open(path, "rb") as f:
             digest = hashlib.sha256(f.read()).hexdigest()
         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
-                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "sha256": digest,
-                         "source": "tools/build_equipment.py (modelled from primitives)", "licence": "project-owned, no third-party content"})
+                         "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
+                         "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
+                         "licence": "project-owned, no third-party content"})
     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")

web search: 
web search: https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890
web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; names=['tools/build_equipment.py','client/levels/l1_home_base/home_base.gd','client/harness/scene_audit.gd']; [(print('\\nFILE '+n),[print(str(i)+': '+l) for i,l in enumerate(Path(n).read_text(encoding='utf-8').splitlines(),1)]) for n in names]\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"import json; from pathlib import Path; paths=['receipts/R2/l1-home-base.record.json','receipts/R2/l1-home-base.service-evidence.json']; [(print(p),print(json.dumps(json.loads(Path(p).read_text()),indent=2)[:4500])) for p in paths]; print('HANDOFF'); print('\\n'.join(Path('docs/HANDOFF.md').read_text(encoding='utf-8').splitlines()[:22]))\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 236ms:

FILE tools/build_equipment.py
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
67: def air_mover(bm):
68:     """Centrifugal (snail-shell) air mover, class of the B-Air VP-50H: about 0.41 x 0.50 x 0.41 m."""
69:     cx, cz = -0.023, 0.235  # scroll centre
70:     pts = []
71:     steps = 28
72:     for k in range(steps + 1):  # spiral from the tongue (right) up, over, down to the bottom: radius 0.150 -> 0.195
73:         t = 1.5 * math.pi * k / steps
74:         r = 0.150 + 0.045 * k / steps
75:         pts.append((cx + r * math.cos(t), cz + r * math.sin(t)))
76:     x_out = 0.203
77:     bottom = pts[-1][1]
78:     profile = [(x_out, cz)] + pts + [(x_out, bottom)]  # top wall of the outlet, scroll, bottom wall
79:     prism(bm, profile, -0.13, 0.13)
80:     for side in (-1, 1):  # air inlets on both sides
81:         lo, hi = (0.13, 0.15) if side > 0 else (-0.15, -0.13)
82:         cylinder(bm, 0.11, lo, hi, "y", (cx, 0, cz), 24)
83:     cylinder(bm, 0.05, -0.178, -0.15, "y", (cx, 0, cz), 16)  # motor hub on the front
84:     for y in (-0.2025, 0.1675):  # skids
85:         box(bm, (-0.17, y, 0.0), (0.17, y + 0.035, 0.04), bevel=0.006)
86:     for x in (-0.12, 0.12):  # cross bars joining the skids under the housing
87:         box(bm, (x - 0.015, -0.19, 0.02), (x + 0.015, 0.19, 0.045))
88:     for x in (-0.12, 0.10):  # handle posts and bar
89:         box(bm, (x - 0.0125, -0.0125, 0.36), (x + 0.0125, 0.0125, 0.475))
90:     cylinder(bm, 0.0125, -0.135, 0.115, "x", (0, 0, 0.4825), 12)
91: 
92: 
93: def dehumidifier(bm):
94:     """Low-grain refrigerant (LGR) dehumidifier on wheels, class of the Dri-Eaz LGR 3500i: 0.61 x 1.03 x 0.58 m."""
95:     box(bm, (-0.27, -0.25, 0.07), (0.27, 0.25, 0.93), bevel=0.03)  # body
96:     box(bm, (-0.23, -0.265, 0.30), (0.23, -0.25, 0.80), bevel=0.005)  # intake grille frame on the front
97:     for k in range(7):  # grille louvres
98:         z = 0.33 + k * 0.07
99:         box(bm, (-0.22, -0.285, z), (0.22, -0.265, z + 0.014))
100:     box(bm, (-0.18, -0.23, 0.93), (0.18, -0.05, 0.965), bevel=0.008)  # control panel on top, front
101:     for x in (-0.2825, 0.2825):  # rear wheels
102:         cylinder(bm, 0.10, x - 0.0225, x + 0.0225, "x", (0, 0.185, 0.10), 24)
103:     cylinder(bm, 0.015, -0.26, 0.26, "x", (0, 0.185, 0.10), 10)  # axle
104:     for x in (-0.2, 0.2):  # front feet
105:         box(bm, (x - 0.03, -0.20, 0.0), (x + 0.03, -0.14, 0.07), bevel=0.005)
106:     for x in (-0.2, 0.2):  # handle posts at the back
107:         box(bm, (x - 0.015, 0.255, 0.60), (x + 0.015, 0.285, 1.0))
108:     cylinder(bm, 0.016, -0.22, 0.22, "x", (0, 0.27, 1.013), 12)  # handle bar
109: 
110: 
111: def moisture_meter(bm):
112:     """Hand-held pin moisture meter lying flat, class of the Protimeter Mini: 0.049 x 0.028 x 0.18 m."""
113:     box(bm, (-0.0245, -0.065, 0.0), (0.0245, 0.09, 0.024), bevel=0.004)  # body
114:     box(bm, (-0.016, 0.0, 0.024), (0.016, 0.05, 0.028))  # display window
115:     box(bm, (-0.006, 0.062, 0.024), (0.006, 0.072, 0.027))  # button
116:     box(bm, (-0.014, -0.075, 0.004), (0.014, -0.065, 0.02))  # pin head
117:     for x in (-0.008, 0.008):  # pins
118:         cylinder(bm, 0.0015, -0.09, -0.075, "y", (x, 0, 0.012), 8)
119: 
120: 
121: def metre_uvs(bm):
122:     """Every triangle unfolded flat in its own plane: each edge is as long in UV as in metres."""
123:     uv = bm.loops.layers.uv.verify()
124:     for f in bm.faces:
125:         a, b, c = (l.vert.co for l in f.loops)
126:         u = (b - a).normalized()
127:         n = (b - a).cross(c - a).normalized()
128:         w = n.cross(u)
129:         for l in f.loops:
130:             d = l.vert.co - a
131:             l[uv].uv = (d.dot(u), d.dot(w))
132: 
133: 
134: PIECES = {"air_mover": air_mover, "dehumidifier": dehumidifier, "moisture_meter": moisture_meter}
135: 
136: 
137: def main():
138:     os.makedirs(OUT, exist_ok=True)
139:     manifest = []
140:     for name, build in PIECES.items():
141:         clear()
142:         bm = bmesh.new()
143:         build(bm)
144:         bmesh.ops.recalc_face_normals(bm, faces=bm.faces[:])
145:         bmesh.ops.triangulate(bm, faces=bm.faces[:], quad_method="BEAUTY", ngon_method="EAR_CLIP")
146:         metre_uvs(bm)
147:         mesh = bpy.data.meshes.new(name)
148:         bm.to_mesh(mesh)
149:         bm.free()
150:         obj = bpy.data.objects.new(name, mesh)
151:         bpy.context.collection.objects.link(obj)
152:         bpy.context.view_layer.objects.active = obj
153:         obj.select_set(True)
154:         path = os.path.join(OUT, name + ".glb")
155:         bpy.ops.export_scene.gltf(filepath=path, export_format="GLB", use_selection=True)
156:         with open(path, "rb") as f:
157:             digest = hashlib.sha256(f.read()).hexdigest()
158:         manifest.append({"name": name, "file": name + ".glb", "triangles": len(obj.data.polygons),
159:                          "dimensions_m": [round(d, 3) for d in obj.dimensions], "dimensions_axes": "Blender x, y, z (z up)",
160:                          "sha256": digest, "source": "tools/build_equipment.py (modelled from simple solids at real class size)",
161:                          "licence": "project-owned, no third-party content"})
162:     with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
163:         json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
164:     print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")
165: 
166: 
167: main()

FILE client/levels/l1_home_base/home_base.gd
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
17: 	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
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
39: ## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
40: const EQUIPMENT_PLACES := [
41: 	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
42: 	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
43: ]
44: ## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
45: const VIEWS := {
46: 	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
47: 	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
48: 	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
49: 	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
50: }
51: const ENVIRONMENT := "res://assets/environment/training_room_env.tres"
52: const TILT_ZOOM_S := 3.0
53: const VIEW_MOVE_S := 1.0
54: const REFRESH_S := 1.0
55: 
56: signal camera_arrived
57: 
58: var _client: RWServiceClient
59: var _hud: RWHud
60: var _cam: Camera3D
61: var _labels := {}
62: var _from: Array = []
63: var _to: Array = []
64: var _t := 0.0
65: var _dur := 0.0
66: var _moving := false
67: 
68: 
69: func _ready() -> void:
70: 	add_child(build_world())
71: 	add_child(build_environment())
72: 	add_child(build_sun())
73: 	_cam = Camera3D.new()
74: 	add_child(_cam)
75: 	_cam.make_current()
76: 	_set_pose(VIEWS["wide-start"])
77: 	_hud = RWHud.new()
78: 	add_child(_hud)
79: 	var url: String = load("res://core/boot.gd").user_arg("--rw-service=")
80: 	_client = RWServiceClient.new(url)
81: 	add_child(_client)
82: 	_client.state_changed.connect(_show)
83: 	var timer := Timer.new()
84: 	timer.wait_time = REFRESH_S
85: 	timer.autostart = true
86: 	timer.timeout.connect(func() -> void: _client.refresh())
87: 	add_child(timer)
88: 	await refresh()
89: 	await show_view("wide", TILT_ZOOM_S)
90: 
91: 
92: ## The sky, ambient light, tone map and post effects (R1 lighting pass). The look audit (harness/look_audit.gd) checks it.
93: static func build_environment() -> WorldEnvironment:
94: 	var env := WorldEnvironment.new()
95: 	env.name = "Environment"
96: 	env.environment = load(ENVIRONMENT)
97: 	return env
98: 
99: 
100: ## Late-morning Queensland sun: warm, soft-edged shadows (angular distance), shadows out to the vehicle area.
101: ## The physical sky takes its sun position and colour from this light.
102: static func build_sun() -> DirectionalLight3D:
103: 	var sun := DirectionalLight3D.new()
104: 	sun.name = "Sun"
105: 	sun.rotation_degrees = Vector3(-55, 35, 0)
106: 	sun.light_color = Color(1.0, 0.96, 0.9)
107: 	sun.light_energy = 1.3
108: 	sun.light_angular_distance = 0.5
109: 	sun.shadow_enabled = true
110: 	sun.directional_shadow_max_distance = 60.0
111: 	return sun
112: 
113: 
114: ## Builds the geometry and the five area anchors with their labels. Deterministic; needs no scene tree or service.
115: func build_world() -> Node3D:
116: 	var world := Node3D.new()
117: 	world.name = "World"
118: 	for id in AREAS:
119: 		var area := Node3D.new()
120: 		area.name = "area_" + id  # ":" is not allowed in a node name
121: 		var anchor: Array = AREAS[id]["anchor"]
122: 		area.position = Vector3(anchor[0], 0, anchor[1])
123: 		world.add_child(area)
124: 		for cell in AREAS[id]["floors"]:
125: 			world.add_child(_place("floor_2x2.glb", cell[0], cell[1], 0))
126: 		var label := Label3D.new()
127: 		label.name = "label_" + id
128: 		label.text = ""
129: 		label.font_size = 64
130: 		label.pixel_size = 0.005
131: 		label.outline_size = 12
132: 		label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
133: 		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
134: 		world.add_child(label)
135: 	for w in WALLS:
136: 		world.add_child(_place(w[0], w[1], w[2], w[3]))
137: 	for p in POSTS:
138: 		world.add_child(_place("corner_post.glb", p[0], p[1], 0))
139: 	for e in EQUIPMENT_PLACES:
140: 		world.add_child(_place(e[0], e[1], e[2], e[3]))
141: 	return world
142: 
143: 
144: ## One kit or equipment piece at (x, z) on the floor, with the audited material for its kind on every surface.
145: func _place(file: String, x: float, z: float, rot_deg: float) -> Node3D:
146: 	var dir := EQUIPMENT if KIND[file] == "equipment" else KIT
147: 	var piece: Node3D = (load(dir + file) as PackedScene).instantiate()
148: 	piece.position = Vector3(x, 0, z)
149: 	piece.rotation_degrees = Vector3(0, rot_deg, 0)
150: 	var mat: Material = load(MATERIALS[KIND[file]])
151: 	for mi in _meshes(piece, []):
152: 		for i in mi.mesh.get_surface_count():
153: 			mi.set_surface_override_material(i, mat)
154: 	return piece
155: 
156: 
157: static func _meshes(node: Node, out: Array) -> Array:
158: 	if node is MeshInstance3D:
159: 		out.append(node)
160: 	for child in node.get_children():
161: 		_meshes(child, out)
162: 	return out
163: 
164: 
165: ## Reads the service and renders what it returned.
166: func refresh() -> Dictionary:
167: 	return await _client.refresh()
168: 
169: 
170: func _show(state: Dictionary) -> void:
171: 	_hud.show_state(state)
172: 	var areas: Array = []
173: 	if typeof(state.get("homeBase")) == TYPE_DICTIONARY:
174: 		areas = state.homeBase.get("areas", [])
175: 	for id in AREAS:
176: 		var text := ""
177: 		for a in areas:
178: 			if typeof(a) == TYPE_DICTIONARY and a.get("id") == id:
179: 				text = String(a.get("label", ""))
180: 		var label: Label3D = get_node_or_null("World/label_" + id)
181: 		if label != null:
182: 			label.text = text
183: 
184: 
185: ## Exactly what is on screen: HUD values plus the five area labels. A checker compares this with the service state.
186: func displayed_state() -> Dictionary:
187: 	var shown := _hud.displayed()
188: 	var labels := {}
189: 	for id in AREAS:
190: 		var label: Label3D = get_node_or_null("World/label_" + id)
191: 		labels[id] = label.text if label != null else ""
192: 	shown["area_labels"] = labels
193: 	return shown
194: 
195: 
196: ## Moves the owner camera to a named view over `seconds`, then returns.
197: func show_view(view: String, seconds: float = VIEW_MOVE_S) -> void:
198: 	if not VIEWS.has(view):
199: 		push_error("unknown camera view: " + view)
200: 		return
201: 	_from = [_cam.position, _target(), _cam.fov]
202: 	_to = VIEWS[view]
203: 	_t = 0.0
204: 	_dur = maxf(seconds, 0.001)
205: 	_moving = true
206: 	await camera_arrived
207: 
208: 
209: ## Returns once the opening tilt-and-zoom (or any camera move) has finished.
210: func camera_ready() -> void:
211: 	if _moving:
212: 		await camera_arrived
213: 
214: 
215: func _process(delta: float) -> void:
216: 	if not _moving:
217: 		return
218: 	_t = minf(_t + delta, _dur)
219: 	var k := smoothstep(0.0, 1.0, _t / _dur)
220: 	_set_pose([_from[0].lerp(_to[0], k), _from[1].lerp(_to[1], k), lerpf(_from[2], _to[2], k)])
221: 	if _t >= _dur:
222: 		_moving = false
223: 		camera_arrived.emit()
224: 
225: 
226: func _set_pose(pose: Array) -> void:
227: 	_cam.position = pose[0]
228: 	_cam.look_at(pose[1])
229: 	_cam.fov = pose[2]
230: 	set_meta("look_target", pose[1])
231: 
232: 
233: func _target() -> Vector3:
234: 	return get_meta("look_target", Vector3.ZERO)

FILE client/harness/scene_audit.gd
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
19: ##   - the five area anchors and their labels exist;
20: ##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
21: ##     Phase 5 inventory totals deferred to L1.
22: ## `--control` plants single defects and fails unless each raises its own named finding.
23: ## Exit 0 = pass, 1 = a check failed, 2 = could not run.
24: 
25: const SCENE := "res://levels/l1_home_base/home_base.tscn"
26: const BUDGET := 150000
27: const UV_TOL := 0.002
28: 
29: var fails: Array[String] = []
30: ## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
31: var _reference := {}
32: ## material path -> the material parsed from disk, bypassing the resource cache (what the material audit audited).
33: var _disk := {}
34: 
35: 
36: func _fail(msg: String) -> void:
37: 	fails.append(msg)
38: 	printerr("FAIL: ", msg)
39: 
40: 
41: func _init() -> void:
42: 	if not ResourceLoader.exists(SCENE):
43: 		printerr("scene missing: ", SCENE)
44: 		quit(2)
45: 		return
46: 	var scene: RWHomeBase = (load(SCENE) as PackedScene).instantiate()
47: 	_load_reference()
48: 	var world := scene.build_world()
49: 	var triangles := audit(world, "home base")
50: 	print("SCENE AUDIT: %d meshes, %d triangles on screen (budget %d)" % [RWHomeBase._meshes(world, []).size(), triangles, BUDGET])
51: 	world.free()
52: 	if "--control" in OS.get_cmdline_user_args():
53: 		_controls(scene)
54: 	scene.free()
55: 	if fails.is_empty():
56: 		print("SCENE AUDIT: PASS")
57: 		quit(0)
58: 	else:
59: 		print("SCENE AUDIT: FAIL (", fails.size(), " problems)")
60: 		quit(1)
61: 
62: 
63: ## Audits one built world. Returns the on-screen triangle total.
64: func audit(world: Node, label: String) -> int:
65: 	var total := 0
66: 	var meshes: Array = RWHomeBase._meshes(world, [])
67: 	if meshes.is_empty():
68: 		_fail("%s: no meshes" % label)
69: 	for node: Node in _visuals(world, []):
70: 		if not (node is MeshInstance3D or node is Label3D):
71: 			_fail("%s: %s renders with %s, which the audit cannot check (only MeshInstance3D and Label3D may render)" % [label, node.get_path() if node.is_inside_tree() else node.name, node.get_class()])
72: 	for mi: MeshInstance3D in meshes:
73: 		var where := "%s: %s" % [label, mi.get_path() if mi.is_inside_tree() else mi.name]
74: 		if mi.mesh == null:
75: 			_fail("%s: no mesh" % where)
76: 			continue
77: 		if mi.material_override != null or mi.material_overlay != null:
78: 			_fail("%s: material_override or material_overlay is set (%s); only the audited surface materials may render" % [where,
79: 				mi.material_override.resource_path if mi.material_override else mi.material_overlay.resource_path])
80: 		var scale := _world_basis(mi, world).get_scale()
81: 		if not scale.is_equal_approx(Vector3.ONE):
82: 			_fail("%s: instance is scaled %s; kit UVs are metres only at scale 1" % [where, scale])
83: 		var src := String(mi.mesh.resource_path).get_slice("::", 0)
84: 		var file := src.get_file()
85: 		if not ((src.begins_with(RWHomeBase.KIT) or src.begins_with(RWHomeBase.EQUIPMENT)) and RWHomeBase.KIND.has(file)):
86: 			_fail("%s: mesh %s is not from the audited kit or equipment files (placeholder?)" % [where, mi.mesh.resource_path])
87: 			continue
88: 		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
89: 		if mi.mesh.get_surface_count() == 0:
90: 			_fail("%s: %s has no geometry" % [where, file])
91: 			continue
92: 		for s in mi.mesh.get_surface_count():
93: 			var mat := mi.get_surface_override_material(s)
94: 			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
95: 				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
96: 			elif mat.resource_path != want:
97: 				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
98: 			elif not _same_material(mat, _from_disk(want)):
99: 				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
100: 			var arrays := mi.mesh.surface_get_arrays(s)
101: 			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
102: 				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
103: 			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
104: 			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
105: 			if verts.is_empty():
106: 				_fail("%s: %s surface %d has no vertices" % [where, file, s])
107: 				continue
108: 			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
109: 			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
110: 	for id in RWTypes.AREAID_ALL:
111: 		if world.find_child("area_" + id, true, false) == null:
112: 			_fail("%s: area %s missing" % [label, id])
113: 		if world.find_child("label_" + id, true, false) == null:
114: 			_fail("%s: label for area %s missing" % [label, id])
115: 	if total >= BUDGET:
116: 		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
117: 	return total
118: 
119: 
120: ## Metre UVs: for every triangle edge, UV length equals 3D length (box projection along the face's axis keeps lengths).
121: func _check_uv(arrays: Array, where: String) -> void:
122: 	var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
123: 	var uvs: PackedVector2Array = arrays[Mesh.ARRAY_TEX_UV] if arrays[Mesh.ARRAY_TEX_UV] != null else PackedVector2Array()
124: 	var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
125: 	if uvs.size() != verts.size():
126: 		_fail("%s: no UVs (%d uv for %d vertices)" % [where, uvs.size(), verts.size()])
127: 		return
128: 	var n := idx.size() if not idx.is_empty() else verts.size()
129: 	for t in range(0, n - 2, 3):
130: 		for e in 3:
131: 			var a := idx[t + e] if not idx.is_empty() else t + e
132: 			var b := idx[t + (e + 1) % 3] if not idx.is_empty() else t + (e + 1) % 3
133: 			var metres := verts[a].distance_to(verts[b])
134: 			var uv := uvs[a].distance_to(uvs[b])
135: 			if absf(metres - uv) > UV_TOL:
136: 				_fail("%s: UV edge %.4f != %.4f m (UVs not in metres)" % [where, uv, metres])
137: 				return
138: 
139: 
140: ## Loads every audited .glb from disk and records the hash of each surface's arrays.
141: func _load_reference() -> void:
142: 	for file in RWHomeBase.KIND:
143: 		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
144: 		var hashes: Array = []
145: 		var piece: Node = (load(dir + file) as PackedScene).instantiate()
146: 		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
147: 			for s in mi.mesh.get_surface_count():
148: 				hashes.append(_arrays_hash(mi.mesh, s))
149: 		piece.free()
150: 		_reference[file] = hashes
151: 
152: 
153: ## sha256 of a surface's primitive type and arrays: the same arrays drawn as lines or points are a different surface
154: ## (review L1 round 3, note 6).
155: static func _arrays_hash(mesh: Mesh, s: int) -> String:
156: 	var ctx := HashingContext.new()
157: 	ctx.start(HashingContext.HASH_SHA256)
158: 	ctx.update(var_to_bytes([mesh.surface_get_primitive_type(s), mesh.surface_get_arrays(s)]))
159: 	return ctx.finish().hex_encode()
160: 
161: 
162: ## Every node that draws, whatever its class.
163: static func _visuals(node: Node, out: Array) -> Array:
164: 	if node is VisualInstance3D:
165: 		out.append(node)
166: 	for child in node.get_children():
167: 		_visuals(child, out)
168: 	return out
169: 
170: 
171: ## The material as the file on disk defines it, loaded past the cache so a take_over_path forgery cannot answer for it.
172: func _from_disk(path: String) -> Material:
173: 	if not _disk.has(path):
174: 		_disk[path] = ResourceLoader.load(path, "", ResourceLoader.CACHE_MODE_IGNORE)
175: 	return _disk[path]
176: 
177: 
178: ## Same class and every stored property equal (resources compared by their path).
179: static func _same_material(a: Material, b: Material) -> bool:
180: 	if a == null or b == null or a.get_class() != b.get_class():
181: 		return false
182: 	for prop in b.get_property_list():
183: 		var name: String = prop.name
184: 		if not (prop.usage & PROPERTY_USAGE_STORAGE) or name in ["resource_path", "resource_name", "resource_local_to_scene", "resource_scene_unique_id", "script"]:
185: 			continue
186: 		if _comparable(a.get(name)) != _comparable(b.get(name)):
187: 			return false
188: 	return true
189: 
190: 
191: static func _comparable(v: Variant) -> Variant:
192: 	if v is Resource:
193: 		return (v as Resource).resource_path
194: 	return v
195: 
196: 
197: ## The instance's basis in world space, the World root included (review L1 round 2, note 11); the root is not in a
198: ## scene tree, so this walks the parents by hand.
199: static func _world_basis(node: Node3D, _world: Node) -> Basis:
200: 	var basis := node.transform.basis
201: 	var p := node.get_parent()
202: 	while p != null:
203: 		if p is Node3D:
204: 			basis = (p as Node3D).transform.basis * basis
205: 		p = p.get_parent()
206: 	return basis
207: 
208: 
209: func _control(label: String, world: Node, needle: String) -> void:
210: 	var before := fails.size()
211: 	audit(world, "<control: %s>" % label)
212: 	var found := false
213: 	for i in range(before, fails.size()):
214: 		if fails[i].contains(needle):
215: 			found = true
216: 	fails.resize(before)
217: 	world.free()
218: 	if found:
219: 		print("control %s: caught" % label)
220: 	else:
221: 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
222: 
223: 
224: func _first(world: Node, file: String) -> MeshInstance3D:
225: 	for mi: MeshInstance3D in RWHomeBase._meshes(world, []):
226: 		if String(mi.mesh.resource_path).get_slice("::", 0).get_file() == file:
227: 			return mi
228: 	return null
229: 
230: 
231: func _controls(scene: RWHomeBase) -> void:
232: 	var w := scene.build_world()
233: 	var before := fails.size()
234: 	audit(w, "<control: untouched world>")
235: 	if fails.size() != before:
236: 		_fail("control baseline: the untouched world produced findings")
237: 	w.free()
238: 
239: 	w = scene.build_world()
240: 	var cube := MeshInstance3D.new()
241: 	cube.mesh = BoxMesh.new()
242: 	w.add_child(cube)
243: 	_control("placeholder cube", w, "not from the audited kit")
244: 
245: 	# Renderers that are not MeshInstance3D escaped the mesh walk entirely (round 3, finding 1).
246: 	w = scene.build_world()
247: 	w.add_child(CSGBox3D.new())
248: 	_control("CSG box in the world", w, "cannot check")
249: 
250: 	w = scene.build_world()
251: 	var mmi := MultiMeshInstance3D.new()
252: 	var mm := MultiMesh.new()
253: 	mm.transform_format = MultiMesh.TRANSFORM_3D
254: 	mm.mesh = BoxMesh.new()
255: 	mm.instance_count = 1
256: 	mmi.multimesh = mm
257: 	w.add_child(mmi)
258: 	_control("MultiMesh of boxes in the world", w, "cannot check")
259: 
260: 	# The audited floor arrays drawn as lines instead of triangles (round 3, note 6).
261: 	w = scene.build_world()
262: 	var lines := MeshInstance3D.new()
263: 	var lm := ArrayMesh.new()
264: 	lm.add_surface_from_arrays(Mesh.PRIMITIVE_LINES, _first(w, "floor_2x2.glb").mesh.surface_get_arrays(0))
265: 	lm.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::lines")
266: 	lines.mesh = lm
267: 	lines.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
268: 	w.add_child(lines)
269: 	_control("audited floor arrays drawn as lines", w, "does not match the audited file")
270: 
271: 	w = scene.build_world()
272: 	var floor := _first(w, "floor_2x2.glb")
273: 	floor.set_surface_override_material(0, load(RWHomeBase.MATERIALS["wall"]))
274: 	_control("floor with the wall material", w, "wrong material")
275: 
276: 	w = scene.build_world()
277: 	_first(w, "wall_2.glb").set_surface_override_material(0, StandardMaterial3D.new())
278: 	_control("unaudited material on a wall", w, "not an audited material")
279: 
280: 	w = scene.build_world()
281: 	_first(w, "corner_post.glb").set_surface_override_material(0, null)
282: 	_control("no material on a post", w, "not an audited material")
283: 
284: 	w = scene.build_world()
285: 	_first(w, "floor_2x2.glb").material_override = StandardMaterial3D.new()
286: 	_control("material_override on a floor", w, "material_override")
287: 
288: 	# A procedural mesh with the floor material and an unused resource path under the audited file (round 1, finding 3).
289: 	w = scene.build_world()
290: 	var forged := MeshInstance3D.new()
291: 	var am := ArrayMesh.new()
292: 	am.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, BoxMesh.new().get_mesh_arrays())
293: 	am.take_over_path(RWHomeBase.KIT + "floor_2x2.glb::forged")
294: 	forged.mesh = am
295: 	forged.set_surface_override_material(0, load(RWHomeBase.MATERIALS["floor"]))
296: 	w.add_child(forged)
297: 	_control("procedural mesh carrying an audited path", w, "does not match the audited file")
298: 
299: 	w = scene.build_world()
300: 	_first(w, "floor_2x2.glb").scale = Vector3(2, 2, 2)
301: 	_control("kit instance scaled by two", w, "is scaled")
302: 
303: 	w = scene.build_world()
304: 	w.scale = Vector3(2, 2, 2)
305: 	_control("World root scaled by two", w, "is scaled")
306: 
307: 	# A ShaderMaterial that takes over the audited floor path (round 2, finding 1). take_over_path replaces the
308: 	# cached material, so the cache entry is reloaded from disk right after, before the next control builds a world.
309: 	w = scene.build_world()
310: 	var real_floor: Material = load(RWHomeBase.MATERIALS["floor"])
311: 	var forged_mat := ShaderMaterial.new()
312: 	forged_mat.take_over_path(RWHomeBase.MATERIALS["floor"])
313: 	_first(w, "floor_2x2.glb").set_surface_override_material(0, forged_mat)
314: 	_control("ShaderMaterial that took over the audited floor path", w, "does not equal the audited material on disk")
315: 	# Give the path back to the original object, so later worlds load the real floor (round 4, note 6), and prove it.
316: 	real_floor.take_over_path(RWHomeBase.MATERIALS["floor"])
317: 	w = scene.build_world()
318: 	var clean_from := fails.size()
319: 	audit(w, "<control aftermath: untouched world after the path takeover>")
320: 	w.free()
321: 	if fails.size() != clean_from:
322: 		_fail("control aftermath: the path takeover leaked into later worlds")
323: 
324: 	w = scene.build_world()
325: 	w.find_child("area_office", true, false).free()
326: 	_control("office anchor removed", w, "area office missing")
327: 
328: 	w = scene.build_world()
329: 	var post := _first(w, "corner_post.glb")
330: 	var empty := ArrayMesh.new()
331: 	empty.take_over_path(post.mesh.resource_path)
332: 	post.mesh = empty
333: 	_control("kit mesh with no geometry", w, "has no geometry")
334: 
335: 	# UV scale regression inside a kit mesh (review A2 note 3): the same arrays with UVs at half scale.
336: 	w = scene.build_world()
337: 	var arrays := _first(w, "wall_2.glb").mesh.surface_get_arrays(0)
338: 	var scaled := PackedVector2Array()
339: 	for uv in arrays[Mesh.ARRAY_TEX_UV]:
340: 		scaled.append(uv * 0.5)
341: 	arrays[Mesh.ARRAY_TEX_UV] = scaled
342: 	var before2 := fails.size()
343: 	_check_uv(arrays, "<control: UVs at half scale>")
344: 	var hit := false
345: 	for i in range(before2, fails.size()):
346: 		if fails[i].contains("not in metres"):
347: 			hit = true
348: 	fails.resize(before2)
349: 	w.free()
350: 	if hit:
351: 		print("control UVs at half scale: caught")
352: 	else:
353: 		_fail("control not caught: UVs at half scale")
354: 
355: 	# R2: equipment carries metre UVs too. A dehumidifier mesh with half-scale UVs, under the audited path, must be
356: 	# refused by the audit itself; the real mesh gets its path back afterwards so nothing leaks into later controls.
357: 	w = scene.build_world()
358: 	var dh := _first(w, "dehumidifier.glb")
359: 	var dh_path: String = dh.mesh.resource_path
360: 	var dh_real: Mesh = dh.mesh
361: 	var fake := ArrayMesh.new()
362: 	for s in dh_real.get_surface_count():
363: 		var a := dh_real.surface_get_arrays(s)
364: 		var half := PackedVector2Array()
365: 		for uv in a[Mesh.ARRAY_TEX_UV]:
366: 			half.append(uv * 0.5)
367: 		a[Mesh.ARRAY_TEX_UV] = half
368: 		fake.add_surface_from_arrays(Mesh.PRIMITIVE_TRIANGLES, a)
369: 	fake.take_over_path(dh_path)
370: 	dh.mesh = fake
371: 	for s in fake.get_surface_count():
372: 		dh.set_surface_override_material(s, load(RWHomeBase.MATERIALS["equipment"]))
373: 	_control("equipment UVs at half scale", w, "not in metres")
374: 	dh_real.take_over_path(dh_path)

 succeeded in 279ms:
receipts/R2/l1-home-base.record.json
{
  "actions_run": 4,
  "assertions_passed": 30,
  "assertions_run": 30,
  "checkpoints_hit": [
    "wide",
    "office",
    "equipment-bay"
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
      "id": "l1-create",
      "name": "Fictional Restorers Pty Ltd",
      "type": "create-business"
    },
    {
      "address": {
        "country": "US",
        "line1": "1 Example Street",
        "postcode": "97477",
        "region": "OR",
        "suburb": "Springfield"
      },
      "expectedRevision": 1.0,
      "id": "l1-abroad",
      "name": "Offshore Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "AU",
        "line1": "3 Fictional Lane",
        "region": "QLD",
        "suburb": "Newmarket"
      },
      "expectedRevision": 1.0,
      "id": "l1-missing",
      "name": "Incomplete Restorers",
      "type": "create-business"
    },
    {
      "address": {
        "country": "NZ",
        "line1": "9 Fictional Street",
        "postcode": "1011",
        "region": "Auckland",
        "suburb": "Ponsonby"
      },
      "expectedRevision": 1.0,
      "id": "l1-second",
      "name": "Second Restorers",
      "type": "create-business"
    }
  ],
  "debug_build": true,
  "display": {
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
          "suburb": "Fortitude V
receipts/R2/l1-home-base.service-evidence.json
{
  "ok": true,
  "events": [
    {
      "id": "l1-create",
      "expectedRevision": 0,
      "type": "create-business",
      "name": "Fictional Restorers Pty Ltd",
      "address": {
        "line1": "12 Fictional Road",
        "suburb": "Fortitude Valley",
        "region": "QLD",
        "postcode": "4006",
        "country": "AU"
      }
    }
  ],
  "audit": [],
  "attempts": [
    {
      "seq": 1,
      "kind": "control",
      "actor": null,
      "input": "briefing",
      "control": "goto",
      "outcome": "accepted",
      "code": null,
      "reason": null,
      "status": 200,
      "state": {
        "schemaVersion": 1,
        "scenarioVersion": "capacity-pressure-v1",
        "source": "simulation",
        "role": "technician",
        "stage": "briefing",
        "revision": 0,
        "warehouse": {
          "name": "Fictional training warehouse",
          "availableCapacity": 100
        },
        "consequence": null,
        "progression": {
          "reflections": 0,
          "completedScenarios": 0
        },
        "professionalEvidence": "not-assessed",
        "business": null,
        "homeBase": null,
        "history": []
      }
    },
    {
      "seq": 2,
      "kind": "command",
      "actor": "local-test-identity",
      "input": {
        "address": {
          "country": "AU",
          "line1": "12 Fictional Road",
          "postcode": "4006",
          "region": "QLD",
          "suburb": "Fortitude Valley"
        },
        "expectedRevision": 0,
        "id": "l1-create",
        "name": "Fictional Restorers Pty Ltd",
        "type": "create-business"
      },
      "control": null,
      "outcome": "accepted",
      "code": null,
      "reason": null,
      "status": 200,
      "state": {
        "schemaVersion": 1,
        "scenarioVersion": "capacity-pressure-v1",
        "source": "simulation",
        "role": "technician",
        "stage": "briefing",
        "revision": 1,
        "warehouse": {
          "name": "Fictional training warehouse",
          "availableCapacity": 100
        },
        "consequence": null,
        "progression": {
          "reflections": 0,
          "completedScenarios": 0
        },
        "professionalEvidence": "not-assessed",
        "business": {
          "name": "Fictional Restorers Pty Ltd",
          "address": {
            "line1": "12 Fictional Road",
            "suburb": "Fortitude Valley",
            "region": "QLD",
            "postcode": "4006",
            "country": "AU"
          },
          "currency": "AUD",
          "timeZone": "Australia/Brisbane",
          "stats": {
            "reputation": 0,
            "businessCredits": 0,
            "capability": 0,
            "industryContribution": 0
          }
        },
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
        "history": [
          {
            "id": "l1-create",
            "expectedRevision": 0,
            "type": "create-business",
            "name": "Fictional Restorers Pty Ltd",
            "address": {
              "line1": "12 Fictional Road",
              "suburb": "Fortitude Valley",
              "region": "QLD",
              "postcode": "4006",
              "country": "AU"
            }
          }
        ]
      }
    },
    {
      "seq": 3,
      "kind": "command",
      "actor": "local-test-identity",
      "input": {
        "address": {
          "country": "US",
          "line1": "1 Example Street",
          "postcode": "97477",
          "region": "OR",
          "suburb": "Springfield"
        },
        "expectedRevision": 1,
        "id": "l1-abroad",
        "name": "Offshore Restorers",
        "type": "create-business"
      },
      "control": null,
      "outcome": "rejected",
      "code": "invalid-address",
      "reason": "country-outside-au-nz",
      "status": 400,
      "state": {
        "schemaVersion": 1,
        "scenarioVersion": "capacity-pressure-v1",
        "source": "simulati
HANDOFF
# HANDOFF ��� Restoration World

## Session 6, part 2: R2 equipment at real scale (read this first)

Done-gate contract v8 (w_0aff42f806d3): the six R1 criteria plus C7, the mesh inventory check with the R2 rules.

- Real sizes: client/assets/equipment/real-dimensions.json records each class with its published figures and source URL (air mover: B-Air VP-50H class; LGR dehumidifier: Dri-Eaz LGR 3500i class; pin meter: Protimeter Mini class). Brand models are size references only. The builder does not read the file.
- tools/build_equipment.py rebuilds the three props in Blender 4.5 at those sizes, with more parts (snail-shell housing, grille louvres, wheels, handles, pins), closed solids and metre UVs on every triangle. Built size within 2.3% of real on every axis. Triangles: air mover 544, dehumidifier 592, moisture meter 136; 4,264 on screen (was 1,032).
- tools/check_kit.py now reads each equipment piece's size from its vertex positions and requires every axis within 10% of the real size, refuses a node transform, requires every closed part to be wound consistently and outward with outward normals, and requires UVs. Five new controls (half scale, inside-out, one flipped face, inward normals, no UVs); ten in all, all caught. Run on the old stand-ins it fails every piece on size and UVs.
- The L1 note said the dehumidifier was inside-out. Measured: it was not (signed volume positive, all normals outward). Its dark look came from the pre-R1 flat lighting.
- client/harness/scene_audit.gd checks metre UVs on equipment too; new control (dehumidifier UVs at half scale) caught; with the old kit-only check it is reported not caught (exit 1). 16 controls.
- Benchmark after R2 (receipts/R2/l1-after-r2.json, exported player from 8f90249): 144.9 fps average, 137.5 fps 1 percent low, 0 stalls, worst frame 96.9 ms. This is NOT evidence that R2 is faster than R1 (104.6). The average frame time, 6.902 ms, equals the before-R1 run to four digits and the 99th percentile is 7.0 ms, which looks like a frame-rate ceiling near 145 fps outside Godot (the display refresh rate could not be read here). So this run cannot show what R2 costs, and the R1 drop to 104.6 is unexplained. Both pass PRF-22; record-only before L22. Follow-up: find the ceiling (driver frame limiter or display) before L22 makes the benchmark binding.
- home_base.gd: the two drying-storage dehumidifiers moved 5 cm apart each (x 4.75 and 5.45) so the real-width units do not overlap. Nothing else in the scene changed.

## Session 6: R1 lighting pass

Founder goal in force: growth, expansion and realism (docs/REALISM-GROWTH-PLAN.md). L1 is CLEARED (round 5, below). R1, the first realism step, relights the home base only. Done-gate contract v7 (w_207b1d16370b): the five L1 checks unchanged plus C6, the look audit.

- Environment: Godot's built-in physical sky (no download), sky ambient and reflections, filmic tone map (exposure 1.3), SSAO, SDFGI, glow, light fog. Sun: warm, energy 1.3, angular distance 0.5 (soft shadows), 60 m shadow distance. home_base.gd now builds both in build_environment() and build_sun(); nothing else in the scene changed.
- client/harness/look_audit.gd (new): checks the sky background, sky ambient (the sky gives at least 0.75 of it) and sky reflections, filmic tone map, SSAO, SDFGI, glow, light fog, sun shadows with a soft edge; thirteen controls. It does not check exposure, effect strengths, sun colour or energy, or shadow distance. On the pre-R1 environment it reports seven failures (exit 1).
- Benchmark before R1, current build, home base scene: 144.9 fps average, 138.2 fps 1 percent low, 0 stalls, worst frame 57.7 ms (two short headless audit runs overlapped the measurement; the average equals the earlier L1 record). After: receipts/R1/l1-after-r1.json.
- Filmed-run stalls: three runs (23:20, 23:32, 00:11) sent the first command and saved no frame. Cause not found; eight capped repeat runs did not stall. The client timeout is now 180 s and the run executor prints a RUN STEP line before and after each wait it makes itself: the test-service check, the setup, the first refresh, each command send, each refresh after a command, the camera move and each checkpoint capture (waits inside those calls are not traced).

web search: "110133_lgr_3500i_spec_sheet.pdf" ...
codex
All six checkpoint images are open and compared. The air movers and dehumidifiers have clearer shapes and believable proportions; the moisture meter is largely hidden by the foreground wall. I also found a stale asset-log statement that says the equipment has no UVs. I�?Tm checking the numerical evidence and whether each control detects its intended defect.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/check_kit.py'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 243ms:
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
    outward side of its face.
The derived total must stay under 150,000, which is an inventory total, not an on-screen budget (no scene
instantiates the kit yet; a scene check belongs to L1).

Exit 0 pass, 1 fail. `--control` additionally runs in-memory defect controls (a file dropped from the manifest,
a wrong hash, a wrong triangle count, a primitive without UVs, an equipment swap, an equipment piece at half scale,
an inside-out equipment piece, one flipped face, normals pointing inward, equipment without UVs) and fails unless every
control is caught.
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
    tris, normals_in = [], 0
    for mesh in doc.get("meshes", []):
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
    # Closed parts: weld positions, join triangles that share a welded point, then check each part.
    def key(p):
        return (round(p[0] / WELD), round(p[1] / WELD), round(p[2] / WELD))
    parent = {}

    def root(k):
        while parent.setdefault(k, k) != k:
            parent[k] = parent[parent[k]]
            k = parent[k]
        return k
    keyed = [tuple(key(p) for p in t) for t in tris]
    for t in keyed:
        for k in t[1:]:
            parent[root(k)] = root(t[0])
    parts = {}
    for t, raw_t in zip(keyed, tris):
        parts.setdefault(root(t[0]), []).append((t, raw_t))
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

    cases = [
        ("equipment piece at half scale", half_scale, "not within"),
        ("inside-out equipment piece", inside_out, "inside-out"),
        ("one flipped face", lambda d, b: reverse(d, b, only_first=True), "consistent winding"),
        ("normals pointing inward", flip_normals, "normals point inward"),
        ("equipment without UVs", no_uvs, "no TEXCOORD_0"),
    ]
    for label, edit, finding in cases:
        bad = _edit_bin(eq_files[f], edit)
        pr, _ = check_set("equipment", {**eq_files, f: bad}, _rehash(eq_manifest, f, bad), True, real)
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
web search: https://www.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'client/harness/scene_audit.gd' -TotalCount 210; Get-Content -LiteralPath 'client/levels/l1_home_base/home_base.gd' -TotalCount 150" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 277ms:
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
##   - every surface carries the audited material for the file's kind (home_base.gd KIND -> MATERIALS), nothing else, and the
##     attached material equals the file parsed from disk property by property, so a material that merely took over the
##     audited path (take_over_path) is refused (review L1 round 2, finding 1);
##   - kit and equipment pieces keep metre UVs: every triangle edge is as long in UV space as in metres (review A2
##     note 3; equipment since R2);
##   - the five area anchors and their labels exist;
##   - the on-screen triangle total (every placed instance) is under the 150,000 budget. This is the real scene budget the
##     Phase 5 inventory totals deferred to L1.
## `--control` plants single defects and fails unless each raises its own named finding.
## Exit 0 = pass, 1 = a check failed, 2 = could not run.

const SCENE := "res://levels/l1_home_base/home_base.tscn"
const BUDGET := 150000
const UV_TOL := 0.002

var fails: Array[String] = []
## file name -> sha256 of every surface's arrays, loaded from the audited .glb files themselves (the reference).
var _reference := {}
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
		var want: String = RWHomeBase.MATERIALS[RWHomeBase.KIND[file]]
		if mi.mesh.get_surface_count() == 0:
			_fail("%s: %s has no geometry" % [where, file])
			continue
		for s in mi.mesh.get_surface_count():
			var mat := mi.get_surface_override_material(s)
			if mat == null or not RWHomeBase.MATERIALS.values().has(mat.resource_path):
				_fail("%s: %s surface %d material %s is not an audited material" % [where, file, s, mat.resource_path if mat else "<none>"])
			elif mat.resource_path != want:
				_fail("%s: %s surface %d has the wrong material %s, expected %s" % [where, file, s, mat.resource_path, want])
			elif not _same_material(mat, _from_disk(want)):
				_fail("%s: %s surface %d material does not equal the audited material on disk at %s (took over the path?)" % [where, file, s, want])
			var arrays := mi.mesh.surface_get_arrays(s)
			if not (_reference.get(file, []) as Array).has(_arrays_hash(mi.mesh, s)):
				_fail("%s: %s surface %d geometry does not match the audited file (placeholder carrying an audited path?)" % [where, file, s])
			var verts: PackedVector3Array = arrays[Mesh.ARRAY_VERTEX]
			var idx: PackedInt32Array = arrays[Mesh.ARRAY_INDEX]
			if verts.is_empty():
				_fail("%s: %s surface %d has no vertices" % [where, file, s])
				continue
			total += (idx.size() if not idx.is_empty() else verts.size()) / 3
			_check_uv(arrays, "%s: %s surface %d" % [where, file, s])
	for id in RWTypes.AREAID_ALL:
		if world.find_child("area_" + id, true, false) == null:
			_fail("%s: area %s missing" % [label, id])
		if world.find_child("label_" + id, true, false) == null:
			_fail("%s: label for area %s missing" % [label, id])
	if total >= BUDGET:
		_fail("%s: %d triangles on screen, budget %d" % [label, total, BUDGET])
	return total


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


## Loads every audited .glb from disk and records the hash of each surface's arrays.
func _load_reference() -> void:
	for file in RWHomeBase.KIND:
		var dir: String = RWHomeBase.EQUIPMENT if RWHomeBase.KIND[file] == "equipment" else RWHomeBase.KIT
		var hashes: Array = []
		var piece: Node = (load(dir + file) as PackedScene).instantiate()
		for mi: MeshInstance3D in RWHomeBase._meshes(piece, []):
			for s in mi.mesh.get_surface_count():
				hashes.append(_arrays_hash(mi.mesh, s))
		piece.free()
		_reference[file] = hashes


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
	"air_mover.glb": "equipment", "dehumidifier.glb": "equipment", "moisture_meter.glb": "equipment",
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
## [file, x, z, rotation]. Equipment bay holds the working set; drying storage holds the spares.
const EQUIPMENT_PLACES := [
	["air_mover.glb", 4.7, 0.8, 0], ["air_mover.glb", 5.5, 0.8, 30], ["dehumidifier.glb", 7.3, 1.0, 0], ["moisture_meter.glb", 6.0, 2.6, 0],
	["dehumidifier.glb", 4.75, 5.2, 0], ["dehumidifier.glb", 5.45, 5.2, 0], ["air_mover.glb", 7.2, 5.0, 90],
]
## Camera poses: [position, look-at target, fov]. The owner camera opens on wide-start and tilts and zooms to wide.
const VIEWS := {
	"wide-start": [Vector3(7.0, 18.0, 28.0), Vector3(7.0, 0.0, 3.0), 70.0],
	"wide": [Vector3(7.0, 9.0, 14.0), Vector3(7.0, 0.5, 3.0), 45.0],
	"office": [Vector3(2.0, 9.0, 6.5), Vector3(2.0, 0.0, 2.0), 50.0],
	"equipment-bay": [Vector3(6.0, 8.0, 6.5), Vector3(6.0, 0.0, 2.0), 50.0],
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
		label.position = Vector3(anchor[0], 1.5 if id == "vehicle-area" else 3.4, anchor[1])
		world.add_child(label)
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/scene_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/look_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script res://harness/material_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 497ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

FAIL: <control: flat colour background>: background is not a sky
control flat colour background: caught
FAIL: <control: procedural sky instead of physical>: sky is not drawn by a PhysicalSkyMaterial
control procedural sky instead of physical: caught
FAIL: <control: flat ambient colour>: ambient light does not come from the sky
control flat ambient colour: caught
FAIL: <control: sky source but zero sky share, flat colour>: sky gives 0.00 of the ambient light (below 0.75); the rest is a flat colour
control sky source but zero sky share, flat colour: caught
FAIL: <control: reflections off>: reflections do not come from the sky
control reflections off: caught
FAIL: <control: linear tone map>: tone map is not filmic
control linear tone map: caught
FAIL: <control: SSAO off>: SSAO is off
control SSAO off: caught
FAIL: <control: SDFGI off>: SDFGI is off
control SDFGI off: caught
FAIL: <control: glow off>: glow is off
control glow off: caught
FAIL: <control: fog off>: fog is off
control fog off: caught
FAIL: <control: fog thick enough to hide the yard>: fog density 0.0500 is not in (0, 0.01]
control fog thick enough to hide the yard: caught
FAIL: <control: sun shadows off>: sun casts no shadows
control sun shadows off: caught
FAIL: <control: hard-edged sun shadows>: sun shadows have a hard edge (angular distance 0)
control hard-edged sun shadows: caught
LOOK AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 508ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
checked res://assets/materials/equipment_paint.tres (untextured)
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
checked <control: triplanar on>
control triplanar on: caught
FAIL: <control: triplanar on>: triplanar on; kit UVs are authored in metres
checked <control: tiling off>
control tiling off: caught
FAIL: <control: tiling off>: texture_repeat off; tiling disabled
FAIL: <control: empty ORM slot>: orm slot is empty
checked <control: empty ORM slot>
control empty ORM slot: caught
checked <control: normal_scale 0>
control normal_scale 0: caught
FAIL: <control: normal_scale 0>: normal_scale 0.000000, expected 1 (the publisher's normal map as shipped)
FAIL: <control: untextured material with a texture>: untextured material has a texture in its slot 0
checked <control: untextured material with a texture> (untextured)
control untextured material with a texture: caught
FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
control normal map Y inverted on import: caught
control roughness channel remapped on import: caught
FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
control mipmaps off on import: caught
MATERIAL AUDIT: PASS (3 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

 succeeded in 1979ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

SCENE AUDIT: 55 meshes, 4264 triangles on screen (budget 150000)
FAIL: <control: placeholder cube>: @MeshInstance3D@146: mesh  is not from the audited kit or equipment files (placeholder?)
control placeholder cube: caught
FAIL: <control: CSG box in the world>: @CSGBox3D@195 renders with CSGBox3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control CSG box in the world: caught
FAIL: <control: MultiMesh of boxes in the world>: @MultiMeshInstance3D@244 renders with MultiMeshInstance3D, which the audit cannot check (only MeshInstance3D and Label3D may render)
control MultiMesh of boxes in the world: caught
FAIL: <control: audited floor arrays drawn as lines>: @MeshInstance3D@293: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
control audited floor arrays drawn as lines: caught
FAIL: <control: floor with the wall material>: floor_2x2: floor_2x2.glb surface 0 has the wrong material res://assets/materials/beige_wall.tres, expected res://assets/materials/concrete_floor.tres
control floor with the wall material: caught
FAIL: <control: unaudited material on a wall>: wall_2: wall_2.glb surface 0 material  is not an audited material
control unaudited material on a wall: caught
FAIL: <control: no material on a post>: corner_post: corner_post.glb surface 0 material <none> is not an audited material
control no material on a post: caught
FAIL: <control: material_override on a floor>: floor_2x2: material_override or material_overlay is set (); only the audited surface materials may render
control material_override on a floor: caught
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@534: floor_2x2.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: procedural mesh carrying an audited path>: @MeshInstance3D@534: floor_2x2.glb surface 0: UV edge 0.3333 != 1.0000 m (UVs not in metres)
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
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: corner_post: corner_post.glb has no geometry
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0 geometry does not match the audited file (placeholder carrying an audited path?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: dehumidifier.glb surface 0: UV edge 0.2200 != 0.4400 m (UVs not in metres)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
FAIL: <control: equipment UVs at half scale>: dehumidifier: mesh  is not from the audited kit or equipment files (placeholder?)
control equipment UVs at half scale: caught
SCENE AUDIT: PASS
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "git diff --stat 8f90249cb783864b4ae13a5e5b35f78417573f68 HEAD -- client tools docs; git status --short; python -B -c \"from pathlib import Path; import json; files=['client/assets/ASSET_LOG.md','client/assets/equipment/real-dimensions.json','receipts/R2/level-run.json','receipts/R2/l1-after-r2.json']; [(print('\\nFILE '+p),[print(f'{i}: {l}') for i,l in enumerate(Path(p).read_text(encoding='utf-8').splitlines(),1)]) for p in files]\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c \"from pathlib import Path; import json; r=json.loads(Path('receipts/R2/l1-home-base.record.json').read_text()); s=json.loads(Path('receipts/R2/l1-home-base.service-evidence.json').read_text()); print('record fields',list(r)); print('attempt outcomes',[(a['seq'],a['kind'],a['outcome'],a['code'],a['reason']) for a in s['attempts']]); print('final state equals service',r['final_state']==s['state']); print('display',r['display']); print('record tail',json.dumps({k:v for k,v in r.items() if k not in ['commands_sent','display','final_state','assertions','responses','states']},indent=2)[-6500:])\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 261ms:
record fields ['actions_run', 'assertions_passed', 'assertions_run', 'checkpoints_hit', 'commands_sent', 'debug_build', 'display', 'final_state', 'godot_version', 'responses', 'results', 'run_file_sha256', 'run_id', 'states']
attempt outcomes [(1, 'control', 'accepted', None, None), (2, 'command', 'accepted', None, None), (3, 'command', 'rejected', 'invalid-address', 'country-outside-au-nz'), (4, 'command', 'rejected', 'invalid-command', None), (5, 'command', 'rejected', 'invalid-stage', None)]
final state equals service True
display {'equipment-bay': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'office': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}, 'wide': {'address': '12 Fictional Road, Fortitude Valley QLD 4006, AU', 'area_labels': {'dispatch': 'Dispatch', 'drying-storage': 'Drying storage', 'equipment-bay': 'Equipment bay', 'office': 'Office', 'vehicle-area': 'Vehicle area'}, 'business_name': 'Fictional Restorers Pty Ltd', 'currency': 'AUD', 'nav': ['Home Base', 'Missions', 'Training', 'Business', 'Community', 'Opportunities'], 'revision': '1', 'stage': 'briefing', 'stats': {'Business Credits': '0', 'Capability': '0', 'Industry Contribution': '0', 'Reputation': '0'}, 'time_zone': 'Australia/Brisbane'}}
record tail ficial)",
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
      "actual": null,
      "assertion": {
        "after_action": 0.0,
        "equals": null,
        "path": "homeBase"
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
      "actual": "AU",
      "assertion": {
        "after_action": 1.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "QLD",
      "assertion": {
        "after_action": 1.0,
        "equals": "QLD",
        "path": "business.address.region"
      },
      "passed": true
    },
    {
      "actual": "4006",
      "assertion": {
        "after_action": 1.0,
        "equals": "4006",
        "path": "business.address.postcode"
      },
      "passed": true
    },
    {
      "actual": "AUD",
      "assertion": {
        "after_action": 1.0,
        "equals": "AUD",
        "path": "business.currency"
      },
      "passed": true
    },
    {
      "actual": "Australia/Brisbane",
      "assertion": {
        "after_action": 1.0,
        "equals": "Australia/Brisbane",
        "path": "business.timeZone"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.reputation"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.businessCredits"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.capability"
      },
      "passed": true
    },
    {
      "actual": 0.0,
      "assertion": {
        "after_action": 1.0,
        "equals": 0.0,
        "path": "business.stats.industryContribution"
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
      "actual": "briefing",
      "assertion": {
        "after_action": 1.0,
        "equals": "briefing",
        "path": "stage"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 2.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-address",
      "assertion": {
        "after_action": 2.0,
        "equals": "invalid-address",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": "country-outside-au-nz",
      "assertion": {
        "after_action": 2.0,
        "equals": "country-outside-au-nz",
        "response": "reason"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 2.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "Fictional Restorers Pty Ltd",
      "assertion": {
        "after_action": 2.0,
        "equals": "Fictional Restorers Pty Ltd",
        "path": "business.name"
      },
      "passed": true
    },
    {
      "actual": 400,
      "assertion": {
        "after_action": 3.0,
        "equals": 400.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-command",
      "assertion": {
        "after_action": 3.0,
        "equals": "invalid-command",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 3.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": 409,
      "assertion": {
        "after_action": 4.0,
        "equals": 409.0,
        "response": "status"
      },
      "passed": true
    },
    {
      "actual": "invalid-stage",
      "assertion": {
        "after_action": 4.0,
        "equals": "invalid-stage",
        "response": "code"
      },
      "passed": true
    },
    {
      "actual": 1.0,
      "assertion": {
        "after_action": 4.0,
        "equals": 1.0,
        "path": "revision"
      },
      "passed": true
    },
    {
      "actual": "AU",
      "assertion": {
        "after_action": 4.0,
        "equals": "AU",
        "path": "business.address.country"
      },
      "passed": true
    },
    {
      "actual": "simulation",
      "assertion": {
        "after_action": 4.0,
        "equals": "simulation",
        "path": "source"
      },
      "passed": true
    },
    {
      "actual": "not-assessed",
      "assertion": {
        "after_action": 4.0,
        "equals": "not-assessed",
        "path": "professionalEvidence"
      },
      "passed": true
    }
  ],
  "run_file_sha256": "6a48f42e49ba37005e3b613f78d0b1a9d8e344d606cd0a2fbf79e36d43df3781",
  "run_id": "l1-home-base"
}

 succeeded in 336ms:
 docs/HANDOFF.md | 1 +
 1 file changed, 1 insertion(+)
?? receipts/R2/round1-codex.md

FILE client/assets/ASSET_LOG.md
1: # Asset log (Phase 5, UNI-2952)
2: 
3: Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
4: 
5: | Asset | Source | Licence | Check |
6: |---|---|---|---|
7: | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
8: | client/assets/equipment/air_mover.glb (R2, 12 Oct 2026) | tools/build_equipment.py, Blender 4.5: snail-shell housing, side inlets, motor hub, skids, handle; real size of the class of the B-Air VP-50H, 0.406 x 0.495 x 0.406 m (client/assets/equipment/real-dimensions.json, source listed there) | project-owned, no third-party content; no downloaded model | tools/check_kit.py: 544 triangles derived from the file, sha256, size within 10% of real on every axis, closed parts wound outward, normals outward, UVs; scene audit: metre UVs |
9: | client/assets/equipment/dehumidifier.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, intake grille with seven louvres, top control panel, rear wheels and axle, front feet, rear handle; real size of the class of the Dri-Eaz LGR 3500i, 0.610 x 1.029 x 0.584 m | project-owned, no third-party content; no downloaded model | as above: 592 triangles |
10: | client/assets/equipment/moisture_meter.glb (R2) | tools/build_equipment.py, Blender 4.5: bevelled body, display window, button, pin head, two pins, lying flat; real size of the class of the Protimeter Mini, 0.049 x 0.028 x 0.180 m | project-owned, no third-party content; no downloaded model | as above: 136 triangles |
11: | client/assets/equipment/real-dimensions.json (R2) | written by hand from published spec figures (URLs per piece, read 12 Oct 2026); the builder does not read it | facts only, no third-party content copied | read by tools/check_kit.py; brand models are size references only and are not shown or named in the game |
12: | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
13: | client/assets/environment/training_room_env.tres | written by hand; R1 (12 Oct 2026): Godot's built-in PhysicalSkyMaterial sky, sky ambient and reflections, filmic tone map, SSAO, SDFGI, glow, light fog | project-owned; no downloaded sky file (a Poly Haven HDRI still needs the founder's word) | client/harness/look_audit.gd checks the sky, sky ambient share, reflections, tone map, SSAO, SDFGI, glow, fog and soft sun shadows (not exposure, strengths, sun colour or energy, shadow distance), thirteen controls |
14: 
15: | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
16: | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
17: | client/assets/materials/equipment_paint.tres (L1) | written by hand (ORMMaterial3D, flat colour, no textures) | project-owned | material_audit.gd UNTEXTURED: every texture slot empty, roughness in 0..1, triplanar off; control: a texture in a slot is caught |
18: | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
19: 
20: Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
21: 
22: Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
23: 
24: gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
25: 
26: Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
27: 
28: Founder OK per texture file: RECORDED (commit 98ad4dd, "all six textures OK", 11 October 2026); textures-manifest.json carries `founder_ok` per file. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend.
29: 
30: L1 (UNI-2953): the home base scene (client/levels/l1_home_base/home_base.gd) places 55 instances of the kit and equipment files: 18 floor slabs, 15 walls, 6 door walls, 9 corner posts, 7 equipment props. On-screen total measured by client/harness/scene_audit.gd from the placed instances: 1,032 triangles (budget 150,000); the audit refuses any renderer other than MeshInstance3D and Label3D, so those instances are everything that draws. Six textures resident, 1024 px each, VRAM compressed. The vehicle area is a concrete slab with a label; no vehicle mesh exists yet. Follow-up found on the L1 frames: the dehumidifier prop renders dark from every side. R2 (12 Oct 2026) measured the old file: its faces were not inside-out (signed volume +0.0784 m3, all 72 vertex normals on the outward side); the dark look came from the pre-R1 flat lighting, which R1 replaced. R2 rebuilt all three props at real size; the on-screen total is now 4,264 triangles.
31: 
32: Not done yet: equipment from "included free inference" (the R2 props are still modelled from simple solids in a script, one flat paint material each).

FILE client/assets/equipment/real-dimensions.json
1: {
2:   "purpose": "Real class dimensions for each equipment prop (R2, docs/REALISM-GROWTH-PLAN.md). tools/check_kit.py reads each .glb's size from its vertex positions and requires every axis within tolerance of size_m. tools/build_equipment.py does not read this file, so the builder cannot set its own target.",
3:   "axes": "size_m is [x, y, z] in the GLB (glTF, y up): x = width, y = height, z = depth. In Godot the prop's front faces +z (toward the owner camera).",
4:   "tolerance": 0.1,
5:   "read_on": "2026-10-12",
6:   "pieces": {
7:     "air_mover.glb": {
8:       "class": "centrifugal (snail-shell) carpet air mover, 1/2 hp, with handle",
9:       "reference": "B-Air VP-50H",
10:       "published": "16 in x 16 in x 19.5 in (L x W x H)",
11:       "source": "https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890",
12:       "size_m": [0.406, 0.495, 0.406]
13:     },
14:     "dehumidifier.glb": {
15:       "class": "low-grain refrigerant (LGR) commercial dehumidifier on wheels",
16:       "reference": "Dri-Eaz LGR 3500i (F411)",
17:       "published": "24 in W x 40.5 in H x 23 in D",
18:       "source": "https://argo.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf",
19:       "size_m": [0.610, 1.029, 0.584]
20:     },
21:     "moisture_meter.glb": {
22:       "class": "hand-held pin moisture meter, lying flat",
23:       "reference": "Protimeter Mini (BLD2000)",
24:       "published": "180 mm x 28 mm x 49 mm; modelled lying flat: 49 mm wide, 28 mm thick, 180 mm long",
25:       "source": "https://tester.co.uk/protimeter-mini-moisture-meter (retailer listing; not the larger Protimeter Digital Mini)",
26:       "size_m": [0.049, 0.028, 0.180]
27:     }
28:   }
29: }

FILE receipts/R2/level-run.json
1: {
2:   "client_commit": "8f90249cb783864b4ae13a5e5b35f78417573f68",
3:   "client_tree_clean": true,
4:   "service_commit": "b21b932255ce41049cf503cf0b06f58804323dae",
5:   "service_tree_clean": true,
6:   "run": "l1-home-base",
7:   "film": {
8:     "fps": 30,
9:     "resolution": "1920x1080",
10:     "note": "Movie Maker recording; record-keeping only, never a performance measure"
11:   },
12:   "client_exit": 0,
13:   "attempts_before": 0,
14:   "problems": [],
15:   "avi_frames": [
16:     281,
17:     281
18:   ],
19:   "avi_sha256": "9fb07f82125ec0fb6b03a60e8781b8e9b56302a4a6cd183b82dfcd490d5b96dc",
20:   "avi_bytes": 33954204,
21:   "checkpoints": {
22:     "wide": "checkpoints\\wide.png",
23:     "office": "checkpoints\\office.png",
24:     "equipment-bay": "checkpoints\\equipment-bay.png"
25:   },
26:   "controls": {
27:     "display shows a business name the service never held": true,
28:     "display shows a stat value the service never held": true,
29:     "display shows a field the service does not hold": true,
30:     "checkpoint without a display snapshot": true,
31:     "missing checkpoint frame": true,
32:     "blank checkpoint frame": true,
33:     "checkpoint frame at the wrong resolution": true,
34:     "film truncated to its header": true,
35:     "film that is not an AVI": true,
36:     "film whose frame chunks hold no images": true,
37:     "film whose frame chunks hold bare JPEG markers": true,
38:     "film whose frames hold JPEG markers around padding": true,
39:     "film whose frames are hollow JPEG segments": true,
40:     "film whose frames are JPEGs at half the run resolution": true,
41:     "film whose frames decode but show no picture": true
42:   },
43:   "verdict": "PASS"
44: }

FILE receipts/R2/l1-after-r2.json
1: {
2:   "avg_fps": 144.887436941231,
3:   "avg_frame_ms": 6.90190965560125,
4:   "duration_s": 300.0,
5:   "frames": 43467,
6:   "max_frame_ms": 96.926,
7:   "measured_s": 300.005307,
8:   "method": "live wall-clock frame times (Time.get_ticks_usec per frame), vsync off, uncapped",
9:   "one_percent_low_fps": 137.463951263815,
10:   "p99_frame_ms": 7.008,
11:   "scene": "res://levels/l1_home_base/home_base.tscn",
12:   "scene_verified_running": true,
13:   "settings": {
14:     "adapter": "NVIDIA GeForce GTX 1050",
15:     "debug_build": false,
16:     "driver": "vulkan",
17:     "godot_version": "4.7.2-stable (official)",
18:     "renderer": "forward_plus",
19:     "resolution": "1920x1080",
20:     "vsync": "disabled"
21:   },
22:   "stall_threshold_ms": 100.0,
23:   "stalls": 0,
24:   "warmup_s": 60.0,
25:   "thresholds_stated_in_advance": {
26:     "avg_fps_min": 60,
27:     "one_percent_low_fps_min": 45,
28:     "stall_threshold_ms": 100,
29:     "allowed_stalls": null
30:   },
31:   "service": "live service on 8787 during the run",
32:   "evaluation": {
33:     "mode": "record-only (before L22)",
34:     "would_pass": {
35:       "avg_fps": true,
36:       "one_percent_low_fps": true
37:     }
38:   }
39: }

web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/build_equipment.py' -TotalCount 35; python -B -c \"import json; from pathlib import Path; r=json.loads(Path('receipts/R2/l1-home-base.record.json').read_text()); s=json.loads(Path('receipts/R2/l1-home-base.service-evidence.json').read_text()); problems=[]; attempts=[a for a in s['attempts'] if a['kind']=='command']; states=[s['attempts'][0]['state']]+[a['state'] for a in attempts]; print('commands match',r['commands_sent']==[a['input'] for a in attempts]); print('states match',r['states']==states); print('responses',r['responses']);
for i,x in enumerate(r['results']):
 a=x['assertion']; n=int(a['after_action']); v=r['responses'][n-1].get(a['response']) if 'response' in a else states[n]
 if 'path' in a:
  for key in a['path'].split('.'): v=v[key]
 if v"'!=a['"'equals'] or v"'!=x['"'actual'] or not x['passed']: problems.append(i)
print('assertions recomputed',len(r['results']),'problems',problems)\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 344ms:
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
commands match True
states match True
responses [{'code': '', 'reason': '', 'replayed': False, 'status': 200}, {'code': 'invalid-address', 'reason': 'country-outside-au-nz', 'replayed': False, 'status': 400}, {'code': 'invalid-command', 'reason': '', 'replayed': False, 'status': 400}, {'code': 'invalid-stage', 'reason': '', 'replayed': False, 'status': 409}]
assertions recomputed 30 problems []

codex
The current assets and all shipped controls pass. Two additional in-memory test cases expose checker gaps: a half-size mesh can pass through sparse accessor overrides, and an inward closed part can pass when it shares one vertex with a larger outward part. I�?Tm validating both reproductions before assigning the verdict.
web search: 
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,json,struct
sys.path.insert(0,'tools')
import check_kit as c
files,manifest=c.load_set(c.SETS['equipment'])
real=json.load(open(c.REAL))
f='dehumidifier.glb'
def sparse_half(doc,b):
 def view(data):
  b.extend(b'\\0'*(-len(b)%4))
  i=len(doc['bufferViews']); doc['bufferViews'].append({'buffer':0,'byteOffset':len(b),'byteLength':len(data)})
  b.extend(data); return i
 for mesh in doc['meshes']:
  for pr in mesh['primitives']:
   for attr in ['POSITION','TEXCOORD_0']:
    ai=pr['attributes'][attr]; a=doc['accessors'][ai]; vals=c.read_accessor(doc,b,ai)
    iv=view(struct.pack('<'+'H'*len(vals),*range(len(vals))))
    vv=view(b''.join(struct.pack('<'+'f'*len(v),*(x*.5 for x in v)) for v in vals))
    a['sparse']={'count':len(vals),'indices':{'bufferView':iv,'componentType':5123},'values':{'bufferView':vv}}
    for k in ['min','max']:
     if k in a: a[k]=[x*.5 for x in a[k]]
 doc['buffers'][0]['byteLength']=len(b)
bad=c._edit_bin(files[f],sparse_half)
print('sparse mutation findings',c.check_set('equipment',{**files,f:bad},c._rehash(manifest,f,bad),True,real)[0])
doc,_=c.glb_json(bad); binary=c.glb_bin(bad)
a=doc['accessors'][doc['meshes'][0]['primitives'][0]['attributes']['POSITION']]
bv=doc['bufferViews'][a['sparse']['values']['bufferView']]
pos=[struct.unpack_from('<fff',binary,bv['byteOffset']+i*12) for i in range(a['count'])]
print('effective sparse dimensions',[max(v[i] for v in pos)-min(v[i] for v in pos) for i in range(3)])
print('node transforms',doc['nodes']); print('buffer length',doc['buffers'][0]['byteLength'],len(binary))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 345ms:
sparse mutation findings []
effective sparse dimensions [0.3050000071525574, 0.5145000219345093, 0.2854999899864197]
node transforms [{'mesh': 0, 'name': 'dehumidifier'}]
buffer length 88000 88000

web search: https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n 'PHASE 4 CHECK|PASS service_tests|gdunit_client|Overall Summary|completion_checker|export_scan|scripted_runs' receipts/phase4/phase4-check.txt; rg -n 'def accessor_span|def read_accessor|for t in keyed|parent\\[root|for n, part|elif volume|normals_in|cases =|node.*transform' tools/check_kit.py; Get-Content -LiteralPath 'receipts/R2/round1-codex.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Program Files/Blender Foundation/Blender 4.5/blender.exe' --background --factory-startup --disable-autoexec --python-expr 'import pathlib,bmesh; ns={\"__name__\":\"review\"}; exec(pathlib.Path(\"tools/build_equipment.py\").read_text(),ns); print(\"REVIEW BLENDER\",ns[\"bpy\"].app.version_string); [(lambda bm,name,build: (build(bm),bmesh.ops.recalc_face_normals(bm,faces=bm.faces[:]),bmesh.ops.triangulate(bm,faces=bm.faces[:],quad_method=\"BEAUTY\",ngon_method=\"EAR_CLIP\"),ns[\"metre_uvs\"](bm),print(name,\"triangles\",len(bm.faces),\"Blender dimensions\",[max(v.co[i] for v in bm.verts)-min(v.co[i] for v in bm.verts) for i in range(3)]),bm.free()))(bmesh.new(),name,build) for name,build in ns[\"PIECES\"].items()]'" in C:\Users\Disaster Recovery 4\restoration-world-r0

 exited 1 in 933ms:
WARN (bke.appdir): C:\Users\blender\git\blender-v450\blender.git\source\blender\blenkernel\intern\appdir.cc:1193 tempdir_session_create: Could not generate a temp file name for 'C:\Users\DISAST~1\AppData\Local\Temp\blender_a18988'
WARN (bke.appdir): C:\Users\blender\git\blender-v450\blender.git\source\blender\blenkernel\intern\appdir.cc:1240 BKE_tempdir_init: Could not generate a temp session subdirectory, falling back to 'C:\Users\DISAST~1\AppData\Local\Temp\'
Blender 4.5.10 LTS (hash 6dc0b208d1b5 built 2026-05-19 01:33:42)
  File "<string>", line 1
    import pathlib,bmesh; ns={__name__:review}; exec(pathlib.Path(tools/build_equipment.py).read_text(),ns); print(REVIEW
                                                                                                                  ^
SyntaxError: '(' was never closed
Error: Cannot read file "C:\Users\Disaster Recovery 4\restoration-world-r0\BLENDER,ns[bpy].app.version_string); [(lambda bm,name,build: (build(bm),bmesh.ops.recalc_face_normals(bm,faces=bm.faces[:]),bmesh.ops.triangulate(bm,faces=bm.faces[:],quad_method=BEAUTY,ngon_method=EAR_CLIP),ns[metre_uvs](bm),print(name,triangles,len(bm.faces),Blender": No such file or directory

Blender quit

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess
code = '''import pathlib,bmesh
ns={'__name__':'review'}
exec(pathlib.Path('tools/build_equipment.py').read_text(),ns)
for name,build in ns['PIECES'].items():
 bm=bmesh.new(); build(bm)
 bmesh.ops.recalc_face_normals(bm,faces=bm.faces[:])
 bmesh.ops.triangulate(bm,faces=bm.faces[:],quad_method='BEAUTY',ngon_method='EAR_CLIP')
 ns['metre_uvs'](bm)
 print(name,'triangles',len(bm.faces),'Blender dimensions',[max(v.co[i] for v in bm.verts)-min(v.co[i] for v in bm.verts) for i in range(3)])
 bm.free()
'''
p=subprocess.run(['C:/Program Files/Blender Foundation/Blender 4.5/blender.exe','--background','--factory-startup','--disable-autoexec','--python-expr',code],capture_output=True,text=True)
print(p.stdout);print(p.stderr);print('exit',p.returncode)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 859ms:
WARN (bke.appdir): C:\Users\blender\git\blender-v450\blender.git\source\blender\blenkernel\intern\appdir.cc:1193 tempdir_session_create: Could not generate a temp file name for 'C:\Users\DISAST~1\AppData\Local\Temp\blender_a48604'
WARN (bke.appdir): C:\Users\blender\git\blender-v450\blender.git\source\blender\blenkernel\intern\appdir.cc:1240 BKE_tempdir_init: Could not generate a temp session subdirectory, falling back to 'C:\Users\DISAST~1\AppData\Local\Temp\'
Blender 4.5.10 LTS (hash 6dc0b208d1b5 built 2026-05-19 01:33:42)

Blender quit

Traceback (most recent call last):
  File "<string>", line 3, in <module>
  File "<string>", line 167, in <module>
  File "<string>", line 138, in main
  File "<frozen os>", line 225, in makedirs
PermissionError: [WinError 5] Access is denied: 'C:\\Users\\Disaster Recovery 4\\restoration-world-r0\\equipment'

exit 0

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'tools/build_equipment.py' -Tail 7; git status --short; git rev-parse HEAD" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 306ms:
                         "licence": "project-owned, no third-party content"})
    with open(os.path.join(OUT, "equipment-manifest.json"), "w", encoding="utf-8") as f:
        json.dump({"blender": bpy.app.version_string, "pieces": manifest}, f, indent=2)
    print("EQUIPMENT BUILT:", len(manifest), "pieces,", sum(p["triangles"] for p in manifest), "triangles")


main()
?? receipts/R2/round1-codex.md
f761fc47adffd7bfa8d536235e1fb176d44eec1c

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import subprocess
code = '''import pathlib,bmesh
ns={}
source=pathlib.Path('tools/build_equipment.py').read_text()
exec(source.rsplit('\\\\nmain()',1)[0],ns)
for name,build in ns['PIECES'].items():
 bm=bmesh.new(); build(bm)
 bmesh.ops.recalc_face_normals(bm,faces=bm.faces[:])
 bmesh.ops.triangulate(bm,faces=bm.faces[:],quad_method='BEAUTY',ngon_method='EAR_CLIP')
 ns['metre_uvs'](bm)
 print(name,'triangles',len(bm.faces),'Blender dimensions',[max(v.co[i] for v in bm.verts)-min(v.co[i] for v in bm.verts) for i in range(3)])
 bm.free()
'''
p=subprocess.run(['C:/Program Files/Blender Foundation/Blender 4.5/blender.exe','--background','--factory-startup','--disable-autoexec','--python-expr',code],capture_output=True,text=True)
print(p.stdout);print(p.stderr);print('exit',p.returncode)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys,json,struct,math
sys.path.insert(0,'tools'); import check_kit as c
files,m=c.load_set(c.SETS['equipment']); real=json.load(open(c.REAL)); f='dehumidifier.glb'
d,_=c.glb_json(files[f]); b=bytearray(c.glb_bin(files[f])); pr=d['meshes'][0]['primitives'][0]
pos=c.read_accessor(d,b,pr['attributes']['POSITION'])
p=next(p for p in pos if abs(p[0]-.27)<1e-6 and p[1]>.85)
vs=[p,(p[0]+.007,p[1],p[2]),(p[0],p[1]+.007,p[2]),(p[0],p[1],p[2]+.007)]
center=tuple(sum(v[i] for v in vs)/4 for i in range(3)); ps=[]; ns=[]; uvs=[]; vol=0
for fi in [(0,1,2),(0,3,1),(0,2,3),(1,3,2)]:
 a,q,r=[vs[i] for i in fi]; face=c._cross(c._sub(q,a),c._sub(r,a)); fc=tuple((a[i]+q[i]+r[i])/3 for i in range(3))
 if c._dot(face,c._sub(fc,center))>0:q,r=r,q; face=c._cross(c._sub(q,a),c._sub(r,a))
 n=tuple(x/math.sqrt(c._dot(face,face)) for x in face); u=c._sub(q,a); u=tuple(x/math.sqrt(c._dot(u,u)) for x in u); w=c._cross(n,u)
 for v in [a,q,r]:
  ps.append(v);ns.append(n); delta=c._sub(v,a);uvs.append((c._dot(delta,u),c._dot(delta,w)))
 vol+=c._dot(a,c._cross(q,r))/6
def accessor(vals,typ,ct=5126):
 fmt='<'+c.COMPONENT[ct]*c.WIDTH[typ]; blob=b''.join(struct.pack(fmt,*v) for v in vals)
 b.extend(b'\\0'*(-len(b)%4)); off=len(b); b.extend(blob)
 vi=len(d['bufferViews']); d['bufferViews'].append({'buffer':0,'byteOffset':off,'byteLength':len(blob)})
 ai=len(d['accessors']); a={'bufferView':vi,'componentType':ct,'count':len(vals),'type':typ}
 if typ=='VEC3':a['min']=[min(v[i] for v in vals) for i in range(3)];a['max']=[max(v[i] for v in vals) for i in range(3)]
 d['accessors'].append(a);return ai
attrs={'POSITION':accessor(ps,'VEC3'),'NORMAL':accessor(ns,'VEC3'),'TEXCOORD_0':accessor(uvs,'VEC2')}
ii=accessor([(i,) for i in range(12)],'SCALAR',5123)
d['meshes'][0]['primitives'].append({'attributes':attrs,'indices':ii,'mode':4}); d['buffers'][0]['byteLength']=len(b)
bad=c.glb_pack(d,b);m=c._rehash(m,f,bad)
for piece in m['pieces']:
 if piece['file']==f:piece['triangles']+=4
print('touching inward shell',p,'volume',vol,'findings',c.check_set('equipment',{**files,f:bad},m,True,real)[0])
base,stride,fmt,count=c.accessor_span(d,attrs['POSITION'])
for i in range(count):
 v=struct.unpack_from(fmt,b,base+i*stride); struct.pack_into(fmt,b,base+i*stride,v[0]+.001,v[1],v[2])
bad=c.glb_pack(d,b); print('detached inward shell findings',c.check_set('equipment',{**files,f:bad},c._rehash(m,f,bad),True,real)[0])
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 350ms:
touching inward shell (0.27000001072883606, 0.9000000357627869, 0.2199999988079071) volume -5.716666666635495e-08 findings []
detached inward shell findings ['equipment/dehumidifier.glb: part 18 is inside-out (signed volume -0.000000 m3)']

 succeeded in 899ms:
WARN (bke.appdir): C:\Users\blender\git\blender-v450\blender.git\source\blender\blenkernel\intern\appdir.cc:1193 tempdir_session_create: Could not generate a temp file name for 'C:\Users\DISAST~1\AppData\Local\Temp\blender_a38640'
WARN (bke.appdir): C:\Users\blender\git\blender-v450\blender.git\source\blender\blenkernel\intern\appdir.cc:1240 BKE_tempdir_init: Could not generate a temp session subdirectory, falling back to 'C:\Users\DISAST~1\AppData\Local\Temp\'
air_mover triangles 544 Blender dimensions [0.4062516987323761, 0.4050000011920929, 0.4950000047683716]
dehumidifier triangles 592 Blender dimensions [0.6100000143051147, 0.5709999799728394, 1.0290000438690186]
moisture_meter triangles 136 Blender dimensions [0.04899999871850014, 0.18000000715255737, 0.02800000086426735]
Blender 4.5.10 LTS (hash 6dc0b208d1b5 built 2026-05-19 01:33:42)

Blender quit


exit 0

codex
Both checker gaps are independently reproduced. The tracked assets still meet the size and UV requirements, and the Blender build functions reproduce their dimensions and triangle counts in memory. The existing audits pass. The verdict will be blocked on the two verifier gaps; the visual and documentation issues will be notes.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_kit.py --control; git rev-parse HEAD; git diff --quiet; git -C D:/ug-wt-rw-service branch --show-current; git -C D:/ug-wt-rw-service status --short' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 714ms:
MESHES: 8 files, 1356 triangles derived from the files (inventory ceiling 150000)
control unlisted file: caught
control wrong hash: caught
control wrong triangle count: caught
control missing UVs: caught
control equipment swap: caught
control equipment piece at half scale: caught
control inside-out equipment piece: caught
control one flipped face: caught
control normals pointing inward: caught
control equipment without UVs: caught
MESH CHECK: PASS
f761fc47adffd7bfa8d536235e1fb176d44eec1c
rw/uni-2951-service

codex
1. **BLOCKING — A half-size file can pass through sparse vertex overrides.** [tools/check_kit.py:98](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:98>)  
   **Input:** The dehumidifier GLB with valid sparse `POSITION` and `TEXCOORD_0` replacements halving every vertex and UV; bounds, buffer lengths and manifest hash updated; no node transform.  
   **Expected:** Reject effective dimensions of **0.305 × 0.5145 × 0.2855 m**.  
   **Actual:** `check_set()` returns no problems. `read_accessor()` ignores sparse replacements and measures the original buffer values. Sparse replacements are part of the [glTF specification](https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#sparse-accessors). Resolve them or explicitly reject them. Halving positions and UVs together also preserves metre edge lengths; the scene audit does not independently compare equipment dimensions with the recorded targets.

2. **BLOCKING — An inside-out closed part can pass when it touches another part at one vertex.** [tools/check_kit.py:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:160>)  
   **Input:** Add a consistently inward-wound tetrahedron touching one dehumidifier body vertex, with matching inward normals and metre UVs; update hash and triangle count. Overall dimensions remain unchanged.  
   **Expected:** Reject that shell’s negative signed volume.  
   **Actual:** No problems. Point-based grouping merges the inward shell with the outward body and tests their combined positive volume. Moving the same shell 1 mm away produces the expected inside-out failure. Check each shell connected through shared edges separately.

3. **NOTE — The tracked equipment has the recorded real-class dimensions.** [real-dimensions.json:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/equipment/real-dimensions.json:7>)  
   **Input:** The three tracked GLBs and their published size references.  
   **Expected:** Correct width/height/depth mapping and every axis within 10%.  
   **Actual:** Supported. The published figures match [HD Supply](https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890), the [Dri-Eaz specification sheet](https://www.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf), and the [Protimeter Mini listing](https://www.tester.co.uk/protimeter-mini-moisture-meter). The original dehumidifier URL was inaccessible through the browsing tool; the same document was available on the publisher’s other host.

   | GLB | Measured width × height × depth |
   |---|---|
   | Air mover | 0.406252 × 0.495 × 0.405 m |
   | Dehumidifier | 0.610 × 1.029 × 0.571 m |
   | Moisture meter | 0.049 × 0.028 × 0.180 m |

   Maximum deviation is approximately 2.23%. Blender build functions reproduce these dimensions and the 544/592/136 triangle counts in memory. Blender’s axes correctly become GLB x-width, y-height and z-depth. An additional rehashed node-scale test is rejected.

4. **NOTE — Current face direction and the old dehumidifier correction are supported.** [tools/check_kit.py:166](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:166>), [ASSET_LOG.md:30](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:30>)  
   **Input:** Current equipment and the old dehumidifier bytes from `a72a096`.  
   **Expected:** Current shells are closed and outward; the old-file claim agrees with measured geometry.  
   **Actual:** Supported. Current shells have positive volumes and outward normals. The old dehumidifier has two consistently wound shells with volumes approximately **+0.0780 and +0.0004 m³**, with outward normals. It was not inside-out. Lighting as the sole cause of its darkness remains an inference.

5. **NOTE — Metre UVs and all six new controls work on their intended cases.** [scene_audit.gd:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:109>), [tools/check_kit.py:319](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:319>)  
   **Input:** Tracked UVs, five equipment defect controls and the new equipment half-UV scene control.  
   **Expected:** Metre edge lengths; each planted defect produces its own named finding.  
   **Actual:** Supported. Maximum equipment UV edge error is below **0.000000083 m**. Half-size geometry, reversed winding, one flipped face, inward normals and missing UVs each trigger the corresponding finding after rehashing. The scene control specifically reports “UVs not in metres.” Inventory, scene, lighting and material audits all exit 0; their 10/16/13/12 controls are caught. These controls do not cover findings 1 and 2.

6. **NOTE — Recognition improves, but checkpoint visibility remains limited.** [home_base.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:45>)  
   **Input:** Every R2 checkpoint PNG compared with its R1 counterpart.  
   **Expected:** Recognisable equipment at believable scale, with readable framing and no overlap.  
   **Actual:** Air movers and dehumidifiers have clearer type-specific shapes and believable proportions beside doors and walls. In **wide**, most equipment remains hidden behind walls. In **office**, larger storage units suffer more partition occlusion and the storage label remains cropped. In **equipment-bay**, handles and louvres improve recognition, but the moisture meter remains largely hidden by the foreground wall. Storage units have approximately **9 cm** clearance; no new mesh overlap is apparent. Flat paint, solid-looking inlets, limited surface detail, empty rooms, repeated flooring, floating labels and grey surroundings still make the scene read as a diagram.

7. **NOTE — Scope and existing regression evidence are supported.** [home_base.gd:42](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:42>), [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>)  
   **Input:** Diff against `a72a096`, service worktree and R2 receipts.  
   **Expected:** Equipment, two placements and checker changes preserve existing behavior.  
   **Actual:** No changes to service rules, HUD, labels, camera, lighting, kit or materials. Additional changes are documentation, receipts and done-gate bookkeeping. Service remains clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Phase 4 records PASS, including eight client tests and 36 completion tests. R2’s four commands, states and all **30 assertions** independently agree with service evidence. Current scene audit reports **55 meshes and 4,264 triangles**; lighting and material audits pass. The full gate was inspected through receipts rather than rerun.

8. **NOTE — Per-file provenance is supported, but the inventory paragraph is stale.** [ASSET_LOG.md:8](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:8>), [ASSET_LOG.md:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:20>)  
   **Input:** Build script, manifests, asset log and changed-file inventory.  
   **Expected:** Accurate per-file origin, licence, spend and current totals.  
   **Actual:** The three props are supported as script-built solids, with matching hashes and triangle counts; no evidence of a new downloaded, purchased or externally generated asset, credential or publishing step appears. On-screen business data is fictional and reference brands are not shown. However, line 20 still states **212 inventory triangles** and equipment without UVs. Current inventory is **1,356 triangles**, and all equipment has UVs.

9. **NOTE — Performance receipts meet thresholds but cannot establish R2’s cost.** [l1-after-r2.json:2](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R2/l1-after-r2.json:2>), [level-run.json:2](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R2/level-run.json:2>)  
   **Input:** Recorded benchmark and filmed-run commit attribution.  
   **Expected:** Threshold evidence tied to the reviewed implementation.  
   **Actual:** Recorded **144.9 average fps, 137.5 one-percent-low fps and zero stalls** exceed the stated thresholds. The suspected frame ceiling prevents a reliable cost comparison. Receipts name `8f90249`; its client and tools match reviewed HEAD, with only one subsequent HANDOFF insertion within the reviewed directories. The benchmark lacks its own exported-build digest.

No tracked files were changed.

VERDICT: BLOCKED
REVIEWED-HEAD: f761fc47adffd7bfa8d536235e1fb176d44eec1c
tokens used
199,389
1. **BLOCKING — A half-size file can pass through sparse vertex overrides.** [tools/check_kit.py:98](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:98>)  
   **Input:** The dehumidifier GLB with valid sparse `POSITION` and `TEXCOORD_0` replacements halving every vertex and UV; bounds, buffer lengths and manifest hash updated; no node transform.  
   **Expected:** Reject effective dimensions of **0.305 × 0.5145 × 0.2855 m**.  
   **Actual:** `check_set()` returns no problems. `read_accessor()` ignores sparse replacements and measures the original buffer values. Sparse replacements are part of the [glTF specification](https://registry.khronos.org/glTF/specs/2.0/glTF-2.0.html#sparse-accessors). Resolve them or explicitly reject them. Halving positions and UVs together also preserves metre edge lengths; the scene audit does not independently compare equipment dimensions with the recorded targets.

2. **BLOCKING — An inside-out closed part can pass when it touches another part at one vertex.** [tools/check_kit.py:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:160>)  
   **Input:** Add a consistently inward-wound tetrahedron touching one dehumidifier body vertex, with matching inward normals and metre UVs; update hash and triangle count. Overall dimensions remain unchanged.  
   **Expected:** Reject that shell’s negative signed volume.  
   **Actual:** No problems. Point-based grouping merges the inward shell with the outward body and tests their combined positive volume. Moving the same shell 1 mm away produces the expected inside-out failure. Check each shell connected through shared edges separately.

3. **NOTE — The tracked equipment has the recorded real-class dimensions.** [real-dimensions.json:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/equipment/real-dimensions.json:7>)  
   **Input:** The three tracked GLBs and their published size references.  
   **Expected:** Correct width/height/depth mapping and every axis within 10%.  
   **Actual:** Supported. The published figures match [HD Supply](https://hdsupplysolutions.com/p/b-air-vp-50h-1-2-hp-air-mover-w-handle-and-caster-wheels-gray-p245890), the [Dri-Eaz specification sheet](https://www.webstaurantstore.com/documents/specsheets/110133_lgr_3500i_spec_sheet.pdf), and the [Protimeter Mini listing](https://www.tester.co.uk/protimeter-mini-moisture-meter). The original dehumidifier URL was inaccessible through the browsing tool; the same document was available on the publisher’s other host.

   | GLB | Measured width × height × depth |
   |---|---|
   | Air mover | 0.406252 × 0.495 × 0.405 m |
   | Dehumidifier | 0.610 × 1.029 × 0.571 m |
   | Moisture meter | 0.049 × 0.028 × 0.180 m |

   Maximum deviation is approximately 2.23%. Blender build functions reproduce these dimensions and the 544/592/136 triangle counts in memory. Blender’s axes correctly become GLB x-width, y-height and z-depth. An additional rehashed node-scale test is rejected.

4. **NOTE — Current face direction and the old dehumidifier correction are supported.** [tools/check_kit.py:166](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:166>), [ASSET_LOG.md:30](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:30>)  
   **Input:** Current equipment and the old dehumidifier bytes from `a72a096`.  
   **Expected:** Current shells are closed and outward; the old-file claim agrees with measured geometry.  
   **Actual:** Supported. Current shells have positive volumes and outward normals. The old dehumidifier has two consistently wound shells with volumes approximately **+0.0780 and +0.0004 m³**, with outward normals. It was not inside-out. Lighting as the sole cause of its darkness remains an inference.

5. **NOTE — Metre UVs and all six new controls work on their intended cases.** [scene_audit.gd:109](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/scene_audit.gd:109>), [tools/check_kit.py:319](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_kit.py:319>)  
   **Input:** Tracked UVs, five equipment defect controls and the new equipment half-UV scene control.  
   **Expected:** Metre edge lengths; each planted defect produces its own named finding.  
   **Actual:** Supported. Maximum equipment UV edge error is below **0.000000083 m**. Half-size geometry, reversed winding, one flipped face, inward normals and missing UVs each trigger the corresponding finding after rehashing. The scene control specifically reports “UVs not in metres.” Inventory, scene, lighting and material audits all exit 0; their 10/16/13/12 controls are caught. These controls do not cover findings 1 and 2.

6. **NOTE — Recognition improves, but checkpoint visibility remains limited.** [home_base.gd:45](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:45>)  
   **Input:** Every R2 checkpoint PNG compared with its R1 counterpart.  
   **Expected:** Recognisable equipment at believable scale, with readable framing and no overlap.  
   **Actual:** Air movers and dehumidifiers have clearer type-specific shapes and believable proportions beside doors and walls. In **wide**, most equipment remains hidden behind walls. In **office**, larger storage units suffer more partition occlusion and the storage label remains cropped. In **equipment-bay**, handles and louvres improve recognition, but the moisture meter remains largely hidden by the foreground wall. Storage units have approximately **9 cm** clearance; no new mesh overlap is apparent. Flat paint, solid-looking inlets, limited surface detail, empty rooms, repeated flooring, floating labels and grey surroundings still make the scene read as a diagram.

7. **NOTE — Scope and existing regression evidence are supported.** [home_base.gd:42](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/levels/l1_home_base/home_base.gd:42>), [phase4-check.txt:160](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:160>)  
   **Input:** Diff against `a72a096`, service worktree and R2 receipts.  
   **Expected:** Equipment, two placements and checker changes preserve existing behavior.  
   **Actual:** No changes to service rules, HUD, labels, camera, lighting, kit or materials. Additional changes are documentation, receipts and done-gate bookkeeping. Service remains clean at `b21b932255ce41049cf503cf0b06f58804323dae`. Phase 4 records PASS, including eight client tests and 36 completion tests. R2’s four commands, states and all **30 assertions** independently agree with service evidence. Current scene audit reports **55 meshes and 4,264 triangles**; lighting and material audits pass. The full gate was inspected through receipts rather than rerun.

8. **NOTE — Per-file provenance is supported, but the inventory paragraph is stale.** [ASSET_LOG.md:8](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:8>), [ASSET_LOG.md:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/assets/ASSET_LOG.md:20>)  
   **Input:** Build script, manifests, asset log and changed-file inventory.  
   **Expected:** Accurate per-file origin, licence, spend and current totals.  
   **Actual:** The three props are supported as script-built solids, with matching hashes and triangle counts; no evidence of a new downloaded, purchased or externally generated asset, credential or publishing step appears. On-screen business data is fictional and reference brands are not shown. However, line 20 still states **212 inventory triangles** and equipment without UVs. Current inventory is **1,356 triangles**, and all equipment has UVs.

9. **NOTE — Performance receipts meet thresholds but cannot establish R2’s cost.** [l1-after-r2.json:2](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R2/l1-after-r2.json:2>), [level-run.json:2](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/R2/level-run.json:2>)  
   **Input:** Recorded benchmark and filmed-run commit attribution.  
   **Expected:** Threshold evidence tied to the reviewed implementation.  
   **Actual:** Recorded **144.9 average fps, 137.5 one-percent-low fps and zero stalls** exceed the stated thresholds. The suspected frame ceiling prevents a reliable cost comparison. Receipts name `8f90249`; its client and tools match reviewed HEAD, with only one subsequent HANDOFF insertion within the reviewed directories. The benchmark lacks its own exported-build digest.

No tracked files were changed.

VERDICT: BLOCKED
REVIEWED-HEAD: f761fc47adffd7bfa8d536235e1fb176d44eec1c

REVIEWED-HEAD: f761fc47adffd7bfa8d536235e1fb176d44eec1c
