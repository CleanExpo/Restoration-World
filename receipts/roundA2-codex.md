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
session id: 01a12a73-ca4f-76e2-ae99-f3591fb038f5
--------
user
Read docs/checks/PHASE5-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the Phase 5 review prompt and follow its instructions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE5-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 336ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Phase 5 foundation assets review brief (cross-vendor, round A2 - re-checks the four BLOCKING findings in receipts/roundA1-codex.md, UNI-2952)

This is a quality-assurance review of a game's asset pipeline: is every asset's source and licence proven, do the budget and material checks measure what they claim, and does each control show that a check can fail?

You are an independent reviewer. Round A1 (reviewed head e4658ff) returned BLOCKED on four findings: (1) tools/check_kit.py never opened or inventoried the equipment .glb files; (2) triangle counts came from the manifest, not the files; (3) client/harness/material_audit.gd matched texture slots by file name only, so a renamed map passed; (4) roughness channel remap, normal Y inversion and tiling were never checked. Notes: fixed material list; one aggregate control instead of per-check controls; file totals described as budgets; sha256, authors and physical size unchecked. The changes since A1: check_kit.py now covers kit AND equipment (inventory both ways, sha256, triangles derived from the GLB index accessors and compared to the manifest, TEXCOORD_0 required for kit pieces) and `--control` plants five defects in memory; check_textures.py now also checks sha256, authors, physical size and that each file name is `<asset>_<map>_1k.jpg` for its entry's asset and map, and `--control` plants six defects; material_audit.gd binds each slot to the canonical `res://assets/textures/<asset>_<suffix>_1k.jpg` path AND to the manifest entry's asset and map, checks `texture_repeat`, reads each texture's `.import` (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps/generate true, compress/mode 2) and reconciles `res://assets/materials` against the audited set; `--control` plants ten single defects and each must raise its own named finding. The six `.import` files were changed to mipmaps on and VRAM compression and re-imported. ASSET_LOG.md now calls the sums inventory totals. First state, with file and line, whether each A1 finding is resolved. Then review the whole pipeline again. Phase 5 builds the foundation assets before the first level: a modular room kit and three equipment props modelled from primitives in headless Blender 4.5.10 (tools/build_room_kit.py, tools/build_equipment.py), a HUD theme and a shared environment written by hand, six Poly Haven CC0 texture files (two assets, three maps each, 1k jpg), two Godot ORMMaterial3D materials, and three checkers: tools/check_textures.py (every texture file is listed with source URL, licence and md5; the local md5 must equal both the manifest md5 and the md5 Poly Haven publishes live at api.polyhaven.com/files/<asset>; total bytes under 2 GB; a network failure is UNPROVEN, exit 2, never a pass), tools/check_kit.py (every kit .glb carries TEXCOORD_0, its sha256 matches kit-manifest.json, kit plus equipment triangles under 150,000), and client/harness/material_audit.gd run in headless Godot 4.7.2 (each material is ORMMaterial3D, its albedo is the asset's diff map, its ORM slot the asset's arm map, its normal the asset's nor_gl map, all three logged in textures-manifest.json and 1024x1024, uv1_scale equal to 1 over the texture's physical size because kit UVs are authored in world metres, triplanar off; with `-- --control` it also audits a deliberately broken in-memory material and fails unless that raises at least 4 findings). The asset ledger is client/assets/ASSET_LOG.md. The done-gate ran all three checkers against commit 61562b5 and recorded PASS for each.

Review against docs/BRIEF.md (section ASSETS, decision 13: free inference only, no overage, no metered or rented compute; nothing published), docs/PLAN.md (Phase 5) and UNI-2952 as quoted in ASSET_LOG.md (budget under 150,000 triangles on screen, under 2 GB textures resident, semantic material audit: roughness channel, normal orientation, scale, tiling). Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/HANDOFF.md (Session 5 section); client/assets/ASSET_LOG.md, client/assets/textures/textures-manifest.json, client/assets/textures/*.jpg.import, client/assets/materials/*.tres, client/assets/kit/kit-manifest.json, client/assets/equipment/equipment-manifest.json, client/assets/theme/hud_theme.tres, client/assets/environment/training_room_env.tres; client/harness/material_audit.gd; tools/build_room_kit.py, tools/build_equipment.py, tools/check_textures.py, tools/check_kit.py; the .glb files (parse the JSON chunk; do not trust the manifests alone).
- You may run the three checkers and the Blender build read-only into a temporary directory. Blender: C:/Users/Disaster Recovery 4/Tools/blender-4.5.10-windows-x64/blender.exe. Godot: C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe. Do not change tracked files.

Check each requirement, and say whether the evidence supports it:
1. Provenance: is every third-party byte in client/assets traced to a named source, a recorded licence and a publisher checksum? Can a texture file be swapped, renamed, re-encoded or added without check_textures.py failing? Does the live publisher check prove what it claims (right asset, right map, right resolution and format), and is a 403, timeout or changed API shape reported as UNPROVEN rather than silently passing?
2. Licence and spend: Poly Haven's licence is CC0 1.0. Is that recorded per file, with the authors named? Is there any asset whose source is "written by hand" or "modelled from primitives" that actually contains third-party content? Any spend, rented compute, credential or publishing step anywhere in the pipeline? The founder OK per texture file is recorded as pending; is that stated honestly everywhere it matters?
3. Geometry and UVs: do the kit meshes carry UVs on every primitive, and are those UVs in world metres as the builder claims (1 UV unit = 1 m; the glTF exporter flips V)? Does check_kit.py's TEXCOORD_0 test actually fail on the previous meshes (commit ab809ed) that had none? Does the sha256 in kit-manifest.json bind to the file bytes on disk? Is the triangle budget a real budget (on screen) or only a sum of files?
4. Materials: Poly Haven's arm map packs AO in red, roughness in green, metallic in blue; Godot's ORMMaterial3D orm_texture expects exactly that order. Is that correct, and does the audit check the right slot? Is the normal map the OpenGL (+Y) variant Godot expects? Is uv1_scale = 1 / physical size the right tiling given metre UVs, and will it hold for the wall pieces (2 m wide, 3 m tall) as well as the floor? Does the audit's `--control` broken material actually exercise the checks that matter, or could a wrong-but-plausible material (for example the arm map in the albedo slot, or the DirectX normal variant) pass?
5. Checker controls: for each of the three checkers, name one realistic defect it would miss. Is any check vacuous (cannot fail), or does any pass depend on a fixed list that goes stale when a file is added?
6. Anything claimed as stronger than the evidence shows in ASSET_LOG.md or HANDOFF.md.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly two lines: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`, then `REVIEWED-HEAD: <full sha of git rev-parse HEAD>`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Location; git rev-parse HEAD; Get-ChildItem -LiteralPath '.codex/skills/code-review/SKILL.md','.agents/skills/code-review/SKILL.md','C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md','C:/Users/Disaster Recovery 4/.agents/skills/code-review/SKILL.md' -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 325ms:

ddd78232980f3990d7bbca8a656938fa823188df
Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0
C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 209ms:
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
I’m using the code-review skill, with the prompt’s BLOCKING/NOTE format. I’ll split the read-only review into geometry, materials, and provenance checks, then reconcile the evidence into one report.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n -A 70 -B 5 'ASSETS|Decision 13|free inference|Phase 5|Session 5|61562b5|founder|Founder|2952' docs/BRIEF.md docs/PLAN.md docs/HANDOFF.md" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'tools/check_textures.py','client/assets/textures/textures-manifest.json','client/assets/ASSET_LOG.md'); foreach ("'$p in $paths) { Write-Output ('"'FILE '+"'$p); $i=0; Get-Content -LiteralPath $p | ForEach-Object { $i++; '"'{0,4}: {1}' -f "'$i,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 248ms:
docs/PLAN.md-4-
docs/PLAN.md-5-## Two kinds of gate (consistent with BRIEF)
docs/PLAN.md-6-
docs/PLAN.md-7-GLOBAL GATES (block all protected actions and all levels):
docs/PLAN.md-8-- G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
docs/PLAN.md:9:- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure and v0.5 onboarding change both ratified).
docs/PLAN.md:10:- G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
docs/PLAN.md-11-
docs/PLAN.md-12-SCOPED DECISIONS (block only the levels that declare them):
docs/PLAN.md-13-- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
docs/PLAN.md-14-- D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
docs/PLAN.md-15-- D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
docs/PLAN.md-16-- No other level (including L20, L21, L22) inherits either decision.
docs/PLAN.md-17-
docs/PLAN.md-18-Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
docs/PLAN.md-19-
docs/PLAN.md-20-## Phases
docs/PLAN.md-21-
docs/PLAN.md-22-Phase 0 — Local preparation (allowed now)
docs/PLAN.md-23-- Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
docs/PLAN.md:24:- Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
docs/PLAN.md-25-- Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
docs/PLAN.md-26-
docs/PLAN.md-27-Phase 1 — Global gates (G1, G2, G3)
docs/PLAN.md:28:- Founder approves enforcer and standing-loop versions (G1).
docs/PLAN.md:29:- Founder ratifies manifest (G2).
docs/PLAN.md:30:- Founder approves or rejects each deferral (G3).
docs/PLAN.md-31-- Protected actions remain blocked until all three are closed.
docs/PLAN.md-32-
docs/PLAN.md-33-Phase 2 — Repository and toolchain (requires G1 and G2)
docs/PLAN.md:34:- Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close — toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
docs/PLAN.md-35-- Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
docs/PLAN.md-36-- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
docs/PLAN.md-37-- Pin versions in receipts/toolchain.md.
docs/PLAN.md-38-- Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
docs/PLAN.md-39-
docs/PLAN.md-40-Phase 3 — Design and contracts (requires G2)
docs/PLAN.md-41-- Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
docs/PLAN.md-42-- Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
docs/PLAN.md-43-- Shared JSON schema; generated GDScript types.
docs/PLAN.md-44-
docs/PLAN.md-45-Phase 4 — Harness before any level (requires G2)
docs/PLAN.md-46-- DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
docs/PLAN.md-47-- Isolated test service for fixtures; server-side checks for normal commands.
docs/PLAN.md-48-- Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
docs/PLAN.md-49-- Separate live performance benchmark with stall threshold stated in advance.
docs/PLAN.md-50-
docs/PLAN.md:51:Phase 5 — Foundation assets (requires G2)
docs/PLAN.md-52-- Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
docs/PLAN.md:53:- Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
docs/PLAN.md-54-
docs/PLAN.md-55-Phase 6 — Levels (per manifest order, prerequisites enforced)
docs/PLAN.md-56-- Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
docs/PLAN.md-57-- Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
docs/PLAN.md:58:- Before each level is built: exact checks written and shown to the founder.
docs/PLAN.md-59-- Scoped decisions block only these levels: D-assessors → L19 and L24; D-identity → L19, L23 and L24.
docs/PLAN.md-60-
docs/PLAN.md:61:Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
docs/PLAN.md-62-
docs/PLAN.md:63:Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
docs/PLAN.md-64-
docs/PLAN.md-65-Known open items: assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
--
docs/BRIEF.md-1-# RESTORATION WORLD — BRIEF v1.4 (Godot 4.7 client, staged build)
docs/BRIEF.md-2-
docs/BRIEF.md-3-Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
docs/BRIEF.md-4-
docs/BRIEF.md-5-## AUTHORITY
docs/BRIEF.md:6:- Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
docs/BRIEF.md-7-- Source order, highest first:
docs/BRIEF.md-8-  1. Legal, safety and security rules (any source).
docs/BRIEF.md:9:  2. Founder Master Intent v1.2 (Google Drive).
docs/BRIEF.md-10-  3. Linear "Project $3B Spec 03".
docs/BRIEF.md-11-  4. Spec 06.
docs/BRIEF.md-12-  5. Linear UNI-2774.
docs/BRIEF.md-13-  6. This brief and LEVEL_MANIFEST.md.
docs/BRIEF.md-14-- A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
docs/BRIEF.md-15-- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md-16-
docs/BRIEF.md-17-## FOUNDER DECISIONS RECORDED (9 October)
docs/BRIEF.md-18-1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
docs/BRIEF.md:19:2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
docs/BRIEF.md-20-3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
docs/BRIEF.md-21-4. Level manifest: levels 1–22 structure approved; exact checks written before each level is built.
docs/BRIEF.md:22:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
docs/BRIEF.md-23-6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
docs/BRIEF.md-24-7. Engine: Godot 4.7.
docs/BRIEF.md:25:8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
docs/BRIEF.md-26-9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
docs/BRIEF.md-27-10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
docs/BRIEF.md-28-11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
docs/BRIEF.md:29:12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
docs/BRIEF.md:30:13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
docs/BRIEF.md-31-
docs/BRIEF.md-32-## OPEN (blocking)
docs/BRIEF.md-33-- Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
docs/BRIEF.md-34-- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
docs/BRIEF.md-35-- Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
docs/BRIEF.md-36-
docs/BRIEF.md-37-## ROUND 0 / ROUND 1 / ROUND 2 — CROSS-VENDOR REVIEW GATE
docs/BRIEF.md-38-- Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
docs/BRIEF.md-39-- Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
docs/BRIEF.md-40-- Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
docs/BRIEF.md-41-- The review gates the next phase only. It does not certify the build.
docs/BRIEF.md-42-
docs/BRIEF.md-43-## ARCHITECTURE RULE
docs/BRIEF.md-44-- ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
docs/BRIEF.md-45-- The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
docs/BRIEF.md-46-- Mission Control's World tab reads the same state.
docs/BRIEF.md-47-- JSON schema defined once; GDScript types generated from it.
docs/BRIEF.md-48-
docs/BRIEF.md-49-## PLAYTEST HARNESS
docs/BRIEF.md-50-- DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
docs/BRIEF.md-51-- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
docs/BRIEF.md-52-- Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
docs/BRIEF.md-53-- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
docs/BRIEF.md-54-- Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
docs/BRIEF.md-55-
docs/BRIEF.md-56-## LEVELS
docs/BRIEF.md-57-- Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
docs/BRIEF.md-58-- Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
docs/BRIEF.md-59-- A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
docs/BRIEF.md-60-- Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
docs/BRIEF.md-61-
docs/BRIEF.md-62-## EVIDENCE AND LANGUAGE
docs/BRIEF.md-63-- Ladder: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
docs/BRIEF.md-64-- Never "certified" or "ready for certification" against a person.
docs/BRIEF.md-65-- Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
docs/BRIEF.md-66-- Australian and New Zealand addresses, AUD and local time.
docs/BRIEF.md-67-
docs/BRIEF.md:68:## ASSETS
docs/BRIEF.md-69-- Textures and skies: Poly Haven (CC0), licence recorded per file.
docs/BRIEF.md-70-- Buildings and rooms: modular kit modelled in Blender.
docs/BRIEF.md:71:- Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
docs/BRIEF.md-72-- Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
docs/BRIEF.md-73-
docs/BRIEF.md-74-## RECEIPTS AND REPORTING
docs/BRIEF.md-75-- receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
docs/BRIEF.md-76-- One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
docs/BRIEF.md-77-- After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
docs/BRIEF.md-78-
docs/BRIEF.md-79-## STOP CONDITIONS
docs/BRIEF.md-80-1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
docs/BRIEF.md-81-2. Credentials: any sign-in the agent doesn't already hold.
docs/BRIEF.md-82-3. Identity: levels 23–24 wait for the identity ruling.
docs/BRIEF.md:83:4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
docs/BRIEF.md:84:5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
docs/BRIEF.md-85-6. A blocking review finding not cleared in three rounds.
docs/BRIEF.md-86-7. Governance not in place (see GOVERNANCE.md): no protected action runs.
--
docs/HANDOFF.md-1-# HANDOFF — Restoration World
docs/HANDOFF.md-2-
docs/HANDOFF.md:3:## Session 5 update (read this first)
docs/HANDOFF.md-4-
docs/HANDOFF.md:5:Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.
docs/HANDOFF.md-6-
docs/HANDOFF.md:7:Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
docs/HANDOFF.md-8-
docs/HANDOFF.md:9:Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
docs/HANDOFF.md-10-- Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
docs/HANDOFF.md-11-- Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
docs/HANDOFF.md-12-- Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
docs/HANDOFF.md-13-- gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
docs/HANDOFF.md:14:- Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
docs/HANDOFF.md-15-- Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
docs/HANDOFF.md-16-- Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
docs/HANDOFF.md-17-- Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
docs/HANDOFF.md-18-
docs/HANDOFF.md:19:Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).
docs/HANDOFF.md-20-
docs/HANDOFF.md:21:Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.
docs/HANDOFF.md-22-
docs/HANDOFF.md-23----
docs/HANDOFF.md-24-
docs/HANDOFF.md-25-## Session 4 update
docs/HANDOFF.md-26-
docs/HANDOFF.md:27:PHASE 4 REVIEW CLEARED. Round P11 returned `VERDICT: CLEARED FOR USE` with no blocking findings (receipts/roundP11-codex.md, reviewed head 6f5ff9ea9a6d4beedf488ca94b4c5b988a3e7af2; the gate PASS at 14/14 was run on the same code, commit 231fcfa, receipts committed as 6f5ff9e). The founder answered the Session 3 question by telling the agent to keep going ("continue"), which this session treated as approval of more Phase 4 fix rounds. All local; nothing pushed, merged, published or paid for.
docs/HANDOFF.md-28-
docs/HANDOFF.md:29:Founder decisions now open: (1) go-ahead for Phase 5 assets (UNI-2952) and L1 (UNI-2953), neither started; (2) whether to push branch rw/uni-2951-service (service worktree, 8deff5f5 and earlier) and this repo via `python docs/governance/enforcer/ship.py push --remote <remote> --branch <branch>` (needs a signed receipt for the exact commit; merges and publishes are founder-only). Nothing was pushed.
docs/HANDOFF.md-30-
docs/HANDOFF.md-31-Sweep wf_b27b4c54-f96 finished (22 agents, 0 errors). Its final critic judged another round on number scanners and JSON parsers unlikely to find a blocker. Two of its gaps were closed by reading code: run_harness.py:90-91 writes the service's evidence response as raw bytes (nothing re-serialised before the checker reads it), and scenario.ts:70-74 accepts only an exact key set whose only number is expectedRevision, with state numbers set to constants (scenario.ts:103), so no command number reaches state arithmetic. Angles the critic named that nobody has tested, in case a P12 is wanted: a lost or retried response in the Godot client, string classifiers in the checker (id and stage tests), run-file change between the client's read and the checker's read, evidence from a different listener than the client used, Python/Node/Godot version differences, replaying events through an independent reducer, numbers and strings the service puts in responses, live mode.
docs/HANDOFF.md-32-
docs/HANDOFF.md-33-Open P11 notes (none blocking): a missing run file path still raises FileNotFoundError instead of returning a reason (check_completion.py, the run-file open); the service keeps the last of a duplicated key in a direct HTTP command (the checker refuses duplicate-key files, Godot never writes them); checkpoint timing has no independent evidence; non-ASCII actor names are refused (service decodes the header as Latin-1); sign of zero not kept; fixed-port listener check; probe omissions; benchmark raw samples.
docs/HANDOFF.md-34-
docs/HANDOFF.md-35-Review rounds and what cleared them:
docs/HANDOFF.md-36-- P4 findings 1 and 2: RESOLVED (P5). P5 finding 3, invented response fields: RESOLVED (P6). P6 finding 2, nested bool vs number: RESOLVED (P7c).
docs/HANDOFF.md-37-- P7c finding 2, a number JSON cannot carry (1e400): RESOLVED (P9). P9 finding 2, 1e-400 reads as 0 and 0.10000000000000001 as 0.1: RESOLVED in the service (P10 confirmed, service 8deff5f5).
docs/HANDOFF.md-38-- P10 finding 2, a run file declaring 100.000000000000001 (Python and Godot read it as 100.0): fixed in the checker (tools/check_completion.py, commit 81f0dd6); RESOLVED (P11, forgery control F20).
docs/HANDOFF.md-39-- Pattern: every round finds one more spelling of one class, "what the client sent vs what the evidence holds". The service reader (http-server.ts readJson) and the checker (_read) now share one rule: a number's written digits must equal its value. An independent sweep (workflow numeric-fidelity-sweep, run wf_b27b4c54-f96: 5 read-only lenses plus skeptics) ran before round P11. Fixed from it (commits 04eda96, 90cd69f): the checker now reads checkpoint after_action (reachable whole number, hits in the client's order), finds setup events by position instead of the goto- id prefix, and refuses unreadable, non-object, repeated-key and over-nested files with a reason instead of raising. Sweep notes left open (fail-closed, not fixed): non-ASCII actor names are logged as Latin-1 by the service and the run is refused; the Godot client keeps about 15 significant digits; sign of zero is not kept; run_harness.py does not catch a checker error.
docs/HANDOFF.md-40-
docs/HANDOFF.md-41-State: client repo reviewed at 6f5ff9e; service worktree D:/ug-wt-rw-service branch rw/uni-2951-service at 8deff5f5 (unchanged since P10). Last full gate PASS: 14/14 on code 231fcfa / service 8deff5f5, 36 checker unit tests, forgery controls F8-F22.
docs/HANDOFF.md-42-
docs/HANDOFF.md-43-Do not change tracked code without a new gate run and review: a review binds to the exact commit.
docs/HANDOFF.md-44-
docs/HANDOFF.md:45:Lesson: never leave the shell in a subfolder. The tool hook paths in .claude/settings.json are relative to the repo root, so a shell left in tools\ blocked every tool call until the founder made a temporary folder link (tools\docs to docs\) and removed it again; verified removed, docs\ intact (38 files).
docs/HANDOFF.md-46-
docs/HANDOFF.md-47-Same notes still open as Session 3, plus: checkpoint positions and order are now checked, but their timing has no independent evidence; a missing path and an explicit null are conflated in an assertion; the harness accepts any listener on its fixed port; P3 notes 6, 11, 12, 14.
docs/HANDOFF.md-48-
docs/HANDOFF.md-49----
docs/HANDOFF.md-50-
docs/HANDOFF.md-51-## Session 3 update
docs/HANDOFF.md-52-
docs/HANDOFF.md:53:STOPPED again: Phase 4 review P4 returned BLOCKED (receipts/roundP4-codex.md, reviewed head 040789f). Do not start a 5th round or Phase 5 / L1 without a founder go-ahead.
docs/HANDOFF.md-54-
docs/HANDOFF.md-55-Done this session (all local; nothing pushed, merged or published, nothing paid for):
docs/HANDOFF.md:56:- Manifest v0.5 RATIFIED by the founder (UNI-2949): commit 85636d5. DR-001 closed. Gate G2 is fully ratified. Remaining open gate: G3 (GAP rows).
docs/HANDOFF.md-57-- Phase 4 gate re-run on c8e41f0 / service bac4ccc0: 70 service tests + strict tsc pass, 20 checker tests pass, phase4_check 14/14 PASS incl. 6 controls. Receipts committed: 040789f.
docs/HANDOFF.md-58-- Review P4: P3 findings 8 and 9 RESOLVED. Finding 10 only partly resolved. Two BLOCKING findings:
docs/HANDOFF.md-59-  1. Privileged control requests that fail transport checks (malformed /test/reset, /test/fixture, /test/goto return 400; oversized /test/goto returns 413) are rejected in http-server.ts:119 before logging, so the attempt log shows zero attempts. Fix: log them, add negative controls.
docs/HANDOFF.md-60-  2. check_completion.py:98 uses only the last control and ignores earlier attempts. A real sequence (goto, rejected hidden reflect, goto, three smoke actions) passed. Fix: run_harness.py:70 shares one service across runs, so capture an attempt-sequence baseline before each client launch and validate every attempt after it, including exactly the declared setup.
docs/HANDOFF.md-61-- Notes (not blocking): checkpoint positions (after_action) not verified; attempt snapshots mutable in-process (world-service.ts:122/179); probe.gd does not exercise --rw-run or reset/goto/fixture (P3 note 11); debug_console.gd:56 reads /world without a test-mode check; gen-gdscript.ts:36 hardcodes schema version 1; bench raw samples not kept.
docs/HANDOFF.md-62-- This is review round 4 on Phase 4 (P1, P3, P4 returned verdicts; P2 had none). BRIEF stop condition 6 (blocking finding not cleared in three rounds) still applies.
docs/HANDOFF.md-63-
docs/HANDOFF.md:64:Founder decision needed: approve a 5th round to fix the two blocking findings (recommended, both are small and the fix is specified above), or change the approach.
docs/HANDOFF.md-65-
docs/HANDOFF.md:66:Not started: Phase 5 assets (UNI-2952), L1 (UNI-2953).
docs/HANDOFF.md-67-
docs/HANDOFF.md-68----
docs/HANDOFF.md-69-
docs/HANDOFF.md-70-## Session 2 update
docs/HANDOFF.md-71-
docs/HANDOFF.md-72-STOPPED on BRIEF stop condition 6: a blocking review finding not cleared in three rounds (Phase 4, UNI-2951).
docs/HANDOFF.md-73-
docs/HANDOFF.md-74-Done this session (all local; nothing pushed, merged or published):
docs/HANDOFF.md:75:- Manifest v0.5 (UNI-2949): onboarding = 21 modules (Spec 03 §9.5); DR-001 logged in DECISION_REGISTER.md; BRIEF v1.4, PLAN v1.5. Review D3 BLOCKED, fixed; D4 CLEARED. Awaiting founder ratification of v0.5.
docs/HANDOFF.md-76-- Enforcer hook (UNI-2950, Done): .claude/settings.json, PreToolUse gate on every tool with onFailure=block, SessionStart injects PRODUCTION-RULES.md; PowerShell tool and codex/artlist/higgsfield/minimax MCP servers denied in this repo. Review H1 BLOCKED, fixed; H2 CLEARED. Enforcer classifier itself still NOT cleared.
docs/HANDOFF.md-77-- Phase 4 harness (UNI-2951, NOT cleared):
docs/HANDOFF.md-78-  - Service: local worktree D:\ug-wt-rw-service of CleanExpo/Unite-Group, local branch rw/uni-2951-service (from origin/codex/uni-2774-world-playtest), commits 4e901d44, 427c138b. Event-sourced WorldService around scenario.ts, service-owned permission check with denial audit, loopback HTTP, test-only privileged controls, JSON schema + GDScript generator. 66 vitest tests + strict tsc pass. node_modules is a junction to D:\Unite-Group\Unite-Group\apps\web\node_modules. The main Unite-Group checkout was not touched.
docs/HANDOFF.md-79-  - Client: client/ (Godot 4.7.2). DebugConsole and run executor under client/debug/, excluded from the player export. Export scan + exported smoke probe, completion-record checker, run driver, live benchmark (record-only), gdUnit4 v6.2.2 (works on 4.7.2; its README lists up to 4.6). Godot 4.7.2 export templates installed after SHA-512 match.
docs/HANDOFF.md-80-  - Gate: python tools/phase4_check.py -> 14/14 PASS incl. 6 controls (receipts/phase4/).
docs/HANDOFF.md-81-  - Reviews: P1 BLOCKED (4 findings); P2 NO VERDICT (reviewer provider content flag); P3 BLOCKED. P1 findings 1, 3, 4 resolved. Still open: completion records are not fully bound to service evidence (P3 findings 8-10): typed actions not bound to recorded commands; intermediate state contents not verified against the service; rejected attempts (invalid, stale, conflict, replay) not logged by the service.
docs/HANDOFF.md:82:- Recommended fix (needs founder go-ahead for a 4th review round): test service keeps an attempt log of every command (actor, command, result code, returned state); checker compares the record's commands, responses and states field-for-field against that log and binds each declared action to its command and actor. Then P4 review.
docs/HANDOFF.md-83-
docs/HANDOFF.md:84:Not started (halted by the stop): Phase 5 assets (UNI-2952), L1 (UNI-2953).
docs/HANDOFF.md-85-
docs/HANDOFF.md-86----
docs/HANDOFF.md-87-
docs/HANDOFF.md-88-# Session 1 handoff (original)
docs/HANDOFF.md-89-
docs/HANDOFF.md-90-## Who and what
docs/HANDOFF.md:91:- Phill McGurk, Founder/CEO Unite-Group. Not an engineer: plain English, dot points, give a recommendation. Hands-off: the agent does every step; he only pastes one block. No dates or calendars ("AI time frames"). Output ONLY the block when he asks for a paste block. Any agent that changes browser zoom sets it back to 80%.
docs/HANDOFF.md-92-- Restoration World: persistent restoration-industry game, Godot 4.7 desktop client. One world state, many renderers: rules live in a headless deterministic event-sourced service (TypeScript, Unite-Group apps/web). Godot renders, captures input, sends commands, owns no rules. Fictional data, one local test identity.
docs/HANDOFF.md:93:- Source order: legal/safety/security; Founder Master Intent v1.2; Linear "Project $3B Spec 03"; Spec 06; Linear UNI-2774; BRIEF.md and LEVEL_MANIFEST.md.
docs/HANDOFF.md-94-
docs/HANDOFF.md-95-## Standing constraints (do not relax)
docs/HANDOFF.md-96-- No self-certification. Every brief/gate needs a visible cross-vendor review (codex exec, stdin closed, output to receipts\).
docs/HANDOFF.md:97:- No spend, rented compute, paid asset or credential without approval. Nothing published, promoted, merged or sent to players. Paying Clients release is a separate founder action.
docs/HANDOFF.md-98-- Levels 23-24 blocked on identity. Never write "certified" against a person.
docs/HANDOFF.md-99-
docs/HANDOFF.md-100-## Where the work is
docs/HANDOFF.md-101-- Local repo (git, branch main, NOT pushed): C:\Users\Disaster Recovery 4\restoration-world-r0 on Phill's desktop. Latest commit 0c43d2d.
docs/HANDOFF.md:102:- GitHub target: CleanExpo/Restoration-World (private). Push is blocked until the founder turns on branch protection and confirms no agent push credentials.
docs/HANDOFF.md-103-- Docs: docs\BRIEF.md v1.3, PLAN.md v1.4, LEVEL_MANIFEST.md v0.4 (draft, not ratified), GOVERNANCE.md, five design docs (BLUEPRINT, PLAYER_PATHWAY_MAP, GAME_SYSTEMS_CONTRACT, PROGRESSION_EVIDENCE_MODEL, SCENARIO_AUTHORING_SPEC; review round D2 CLEARED), checks\L1-exact-checks.md (draft).
docs/HANDOFF.md-104-- Toolchain installed: Godot 4.7.2, Blender 4.5.10 LTS portable (C:\Users\Disaster Recovery 4\Tools\blender-4.5.10-windows-x64), gltf-transform 4.5.1, FFmpeg 8.1.1, Python 3.11, Node. gdUnit4 to be added inside the Godot project.
docs/HANDOFF.md-105-
docs/HANDOFF.md-106-## Governance state
docs/HANDOFF.md-107-- Enforcer (docs\governance\enforcer): default-deny hook with ONE gated door ship.py (HMAC-signed receipt, committed checks re-run, review stamped for HEAD, pushes only the receipt SHA to the one verified URL). 34 tests; red-then-green proof passed (receipts\proof-r10.txt).
docs/HANDOFF.md:108:- Cross-vendor review of the enforcer: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (provider cyber filter). Enforcer is NOT marked cleared. Real boundary = GitHub branch protection + no agent credentials + founder-only merges. Hook is not yet installed in a settings file.
docs/HANDOFF.md:109:- Founder gates: G1 approved (new enforcer written); G2 ratified "as written" (manifest v0.4 structure); G3 no GAP rows approved.
docs/HANDOFF.md-110-
docs/HANDOFF.md:111:## Founder decisions from the grill
docs/HANDOFF.md-112-- Standing loop: continue to next unit; stop after 3 zero-progress units.
docs/HANDOFF.md:113:- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified). NOT yet applied to BRIEF/MANIFEST; L18/L19 still show D-onboarding. Recommended: issue manifest v0.5 applying it and ratify.
docs/HANDOFF.md-114-- Assessors: two independent CARSI instructors (not yet named; blocks L24).
docs/HANDOFF.md-115-- Identity: test identity only for the build; real model undecided (blocks L23-L24).
docs/HANDOFF.md-116-- TradeHall: check repo deploy config first (CleanExpo/CleanExpo247-Coastal-Pavilion; read only; Vercel scope unite-group).
docs/HANDOFF.md-117-
docs/HANDOFF.md-118-## Open items
docs/HANDOFF.md:119:- Founder: confirm branch protection on Restoration-World; name two CARSI assessors; real identity model; approve/defer each GAP row; confirm PRF-22 (avg >=60 fps, 1% low >=45 fps, 60 s warm-up, 300 s run, stall >100 ms).
docs/HANDOFF.md-120-- Unverified: CI status of CleanExpo/Unite-Group main.
docs/HANDOFF.md-121-- Hook install: add PreToolUse hook setting in the repo and inject PRODUCTION-RULES.md.
docs/HANDOFF.md-122-- Phase 4 harness not started.
docs/HANDOFF.md-123-
docs/HANDOFF.md-124-## Next steps, in order
docs/HANDOFF.md-125-1. Manifest v0.5: apply 21-module decision; re-run design review.
docs/HANDOFF.md-126-2. Phase 4 harness: DebugConsole autoload (compiled out of player builds) + export scan + exported-client smoke test; isolated test service; run files end with completion record, runner rejects mismatched counts; separate live performance benchmark.
docs/HANDOFF.md:127:3. Phase 5 foundation assets (UNI-2952). DONE: Blender kit (5 pieces), equipment (3), HUD theme, shared environment, `client/assets/ASSET_LOG.md` (212 triangles, no spend), gltf-transform run (no gain on bare meshes). Phase 4 pushed to CleanExpo/Restoration-World as `rw/uni-2951-phase4` (no PR). OPEN: Poly Haven CC0 textures, one founder OK per file (name, source, size), licence logged per file; then re-run gltf-transform and check the 2 GB texture budget. Any new commit needs a fresh gate run, review and receipt before another push.
docs/HANDOFF.md:128:4. L1 per approved exact checks (checks\L1-exact-checks.md), shown to the founder before build.
docs/HANDOFF.md-129-5. Continue levels in manifest order; blocked prerequisites mark dependents BLOCKED.
docs/HANDOFF.md-130-
docs/HANDOFF.md-131-## Stop conditions
docs/HANDOFF.md:132:Money; credentials; identity; production release; founder-intent conflict (log to DECISION_REGISTER.md); blocking review finding not cleared in three rounds; governance not in place.

 succeeded in 403ms:
FILE tools/check_textures.py
   1: """Texture provenance and inventory check (Phase 5, UNI-2952).
   2: 
   3: Every file under client/assets/textures must be listed in textures-manifest.json. For each listed file:
   4:   - local bytes, md5 AND sha256 must equal the manifest; the file name must be <asset>_<map>_1k.jpg for the
   5:     entry's asset and map (Diffuse -> diff, nor_gl, arm), so an entry cannot describe a different map than it names;
   6:   - licence must be CC0 1.0, authors non-empty, physical_size_m > 0, source the polyhaven.org download URL;
   7:   - the md5 and URL Poly Haven publishes live (api.polyhaven.com/files/<asset>, map, 1k, jpg) must match.
   8: Total bytes must stay under 2 GB; that is a source-file inventory total, not resident texture memory.
   9: 
  10: Exit 0 = every check passed. Exit 1 = a check failed. Exit 2 = the publisher check could not run (network), which
  11: is NOT a pass. `--control` also plants in-memory defects (stray file, wrong md5, wrong sha256, missing authors,
  12: asset/map mismatch, publisher md5 mismatch) and fails unless every one is caught.
  13: """
  14: import copy
  15: import hashlib
  16: import json
  17: import os
  18: import sys
  19: import urllib.request
  20: 
  21: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  22: TEX = os.path.join(ROOT, "client", "assets", "textures")
  23: MANIFEST = os.path.join(TEX, "textures-manifest.json")
  24: BUDGET = 2 * 1024 ** 3
  25: API = "https://api.polyhaven.com/files/"
  26: MAP_SUFFIX = {"Diffuse": "diff", "nor_gl": "nor_gl", "arm": "arm"}
  27: 
  28: 
  29: def digests(raw):
  30:     return hashlib.md5(raw).hexdigest(), hashlib.sha256(raw).hexdigest()
  31: 
  32: 
  33: def fetch_published(asset):
  34:     # Poly Haven's API answers 403 to Python's default User-Agent; identify the tool instead.
  35:     req = urllib.request.Request(API + asset, headers={"User-Agent": "restoration-world-check-textures/1.0"})
  36:     with urllib.request.urlopen(req, timeout=30) as r:
  37:         return json.load(r)
  38: 
  39: 
  40: def check(files, manifest, publisher):
  41:     """files: {name: bytes}. publisher(asset) -> API dict or raises. Returns (problems, unproven, total_bytes)."""
  42:     problems, unproven, total = [], [], 0
  43:     listed = {e["file"]: e for e in manifest["files"]}
  44:     for name in sorted(set(files) - set(listed)):
  45:         problems.append(f"{name}: on disk but not in the manifest (no source, no licence)")
  46:     for name in sorted(set(listed) - set(files)):
  47:         problems.append(f"{name}: in the manifest but missing on disk")
  48:     cache = {}
  49:     for name, e in listed.items():
  50:         if name not in files:
  51:             continue
  52:         raw = files[name]
  53:         total += len(raw)
  54:         if len(raw) != e.get("bytes"):
  55:             problems.append(f"{name}: size {len(raw)} != manifest {e.get('bytes')}")
  56:         md5, sha = digests(raw)
  57:         if md5 != e.get("md5"):
  58:             problems.append(f"{name}: local md5 {md5} != manifest {e.get('md5')}")
  59:         if sha != e.get("sha256"):
  60:             problems.append(f"{name}: local sha256 {sha[:12]} != manifest {str(e.get('sha256'))[:12]}")
  61:         suffix = MAP_SUFFIX.get(e.get("map"))
  62:         if suffix is None or name != f"{e.get('asset')}_{suffix}_1k.jpg":
  63:             problems.append(f"{name}: name does not match asset {e.get('asset')!r} map {e.get('map')!r}")
  64:         if e.get("licence") != "CC0 1.0":
  65:             problems.append(f"{name}: licence is {e.get('licence')!r}, not CC0 1.0")
  66:         if not str(e.get("authors", "")).strip():
  67:             problems.append(f"{name}: no authors recorded")
  68:         if not (isinstance(e.get("physical_size_m"), (int, float)) and e["physical_size_m"] > 0):
  69:             problems.append(f"{name}: physical_size_m missing or not positive")
  70:         if not str(e.get("source", "")).startswith("https://dl.polyhaven.org/"):
  71:             problems.append(f"{name}: source is not a polyhaven.org download URL")
  72:         try:
  73:             if e["asset"] not in cache:
  74:                 cache[e["asset"]] = publisher(e["asset"])
  75:             pub = cache[e["asset"]][e["map"]]["1k"]["jpg"]
  76:             if pub["md5"] != md5:
  77:                 problems.append(f"{name}: publisher md5 {pub['md5']} != local {md5}")
  78:             if pub["url"] != e.get("source"):
  79:                 problems.append(f"{name}: publisher URL {pub['url']} != manifest source")
  80:         except Exception as ex:  # network or shape: cannot prove, so say so
  81:             unproven.append(f"{name}: publisher check could not run ({type(ex).__name__}: {ex})")
  82:     if total >= BUDGET:
  83:         problems.append(f"textures total {total} bytes >= inventory ceiling {BUDGET}")
  84:     return problems, unproven, total
  85: 
  86: 
  87: def controls(files, manifest, publisher):
  88:     """Each control plants one defect in memory and must produce the named finding."""
  89:     out = []
  90:     first = manifest["files"][0]["file"]
  91: 
  92:     def run(label, f, m, pub, needle):
  93:         pr, _, _ = check(f, m, pub)
  94:         out.append((label, any(needle in x for x in pr)))
  95: 
  96:     run("stray file", {**files, "stray.jpg": b"x"}, manifest, publisher, "stray.jpg: on disk but not in the manifest")
  97:     m = copy.deepcopy(manifest); m["files"][0]["md5"] = "0" * 32
  98:     run("wrong md5", files, m, publisher, "local md5")
  99:     m = copy.deepcopy(manifest); m["files"][0]["sha256"] = "0" * 64
 100:     run("wrong sha256", files, m, publisher, "local sha256")
 101:     m = copy.deepcopy(manifest); m["files"][0]["authors"] = ""
 102:     run("missing authors", files, m, publisher, "no authors")
 103:     m = copy.deepcopy(manifest); m["files"][0]["map"] = "arm" if m["files"][0]["map"] != "arm" else "Diffuse"
 104:     run("asset/map mismatch", files, m, publisher, "does not match asset")
 105: 
 106:     def bad_publisher(asset):
 107:         d = copy.deepcopy(publisher(asset))
 108:         for mp in d.values():
 109:             if isinstance(mp, dict) and isinstance(mp.get("1k"), dict) and "jpg" in mp["1k"]:
 110:                 mp["1k"]["jpg"]["md5"] = "f" * 32
 111:         return d
 112:     run("publisher md5 mismatch", files, manifest, bad_publisher, "publisher md5")
 113:     return out
 114: 
 115: 
 116: def main():
 117:     control = "--control" in sys.argv[1:]
 118:     with open(MANIFEST, encoding="utf-8") as f:
 119:         manifest = json.load(f)
 120:     files = {n: open(os.path.join(TEX, n), "rb").read() for n in os.listdir(TEX)
 121:              if n != os.path.basename(MANIFEST) and not n.endswith(".import")}
 122:     cache = {}
 123: 
 124:     def publisher(asset):
 125:         if asset not in cache:
 126:             cache[asset] = fetch_published(asset)
 127:         return cache[asset]
 128: 
 129:     problems, unproven, total = check(files, manifest, publisher)
 130:     print(f"TEXTURES: {len(manifest['files'])} listed, {len(files)} on disk, {total} bytes of source files (inventory ceiling {BUDGET})")
 131:     if control:
 132:         # controls use the already-fetched publisher data when available, so they do not depend on the network
 133:         def offline(asset):
 134:             if asset in cache:
 135:                 return cache[asset]
 136:             raise RuntimeError("publisher data unavailable")
 137:         for label, caught in controls(files, manifest, offline):
 138:             print(f"control {label}: {'caught' if caught else 'MISSED'}")
 139:             if not caught:
 140:                 problems.append(f"control not caught: {label}")
 141:     for p in problems:
 142:         print("FAIL:", p)
 143:     for u in unproven:
 144:         print("UNPROVEN:", u)
 145:     if problems:
 146:         print("TEXTURE CHECK: FAIL")
 147:         return 1
 148:     if unproven:
 149:         print("TEXTURE CHECK: UNPROVEN")
 150:         return 2
 151:     print("TEXTURE CHECK: PASS")
 152:     return 0
 153: 
 154: 
 155: if __name__ == "__main__":
 156:     sys.exit(main())
FILE client/assets/textures/textures-manifest.json
   1: {
   2:   "provider": "Poly Haven",
   3:   "licence": "CC0 1.0 (https://polyhaven.com/license)",
   4:   "resolution": "1k",
   5:   "format": "jpg",
   6:   "note": "md5 values come from https://api.polyhaven.com/files/<asset>; tools/check_textures.py re-fetches them live and compares against the local files. Founder OK per file: pending (presented in HANDOFF, session 5).",
   7:   "files": [
   8:     {"file": "anti_slip_concrete_diff_1k.jpg", "asset": "anti_slip_concrete", "map": "Diffuse", "physical_size_m": 2.5, "authors": "Charlotte Baglioni", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/anti_slip_concrete_diff_1k.jpg", "bytes": 1059399, "md5": "14c4c298c0f3d466ce7f5732e5ae190b", "sha256": "d3ec34d5eea2fe9cba9e9e11787488c49be6610dd8a07460ad310960eac60f24", "founder_ok": "pending"},
   9:     {"file": "anti_slip_concrete_nor_gl_1k.jpg", "asset": "anti_slip_concrete", "map": "nor_gl", "physical_size_m": 2.5, "authors": "Charlotte Baglioni", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/anti_slip_concrete_nor_gl_1k.jpg", "bytes": 973425, "md5": "3c55f6f198e75dd6fcb20c4e2e10f9cc", "sha256": "ec6cf4d4535c873b549fd5ec501ac48bfab3dbb72cc4953ee8f134aa8f02c521", "founder_ok": "pending"},
  10:     {"file": "anti_slip_concrete_arm_1k.jpg", "asset": "anti_slip_concrete", "map": "arm", "physical_size_m": 2.5, "authors": "Charlotte Baglioni", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/anti_slip_concrete_arm_1k.jpg", "bytes": 604707, "md5": "a3a3f9ff75cd5bc38af11d74b04d490e", "sha256": "478e222f9e83d36f8b7471c37681bafc48e3f7eb17e5a7a9f9629bfe2a93d72f", "founder_ok": "pending"},
  11:     {"file": "beige_wall_001_diff_1k.jpg", "asset": "beige_wall_001", "map": "Diffuse", "physical_size_m": 3.0, "authors": "Dimitrios Savva (photography), Rico Cilliers (processing)", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/beige_wall_001_diff_1k.jpg", "bytes": 33074, "md5": "a99610d7d72ec6fb20ae991ad69b3eb7", "sha256": "72104704d0b9bd3713c5f6238971252b63eccf6e61263059c674caa8f3d0fa6d", "founder_ok": "pending"},
  12:     {"file": "beige_wall_001_nor_gl_1k.jpg", "asset": "beige_wall_001", "map": "nor_gl", "physical_size_m": 3.0, "authors": "Dimitrios Savva (photography), Rico Cilliers (processing)", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/beige_wall_001_nor_gl_1k.jpg", "bytes": 153434, "md5": "2f5fc5b63c425b359089468f4d719ef5", "sha256": "cec747be50f91da0693986080b6f59ef868d53cb2ab7d577982165ece63ed75e", "founder_ok": "pending"},
  13:     {"file": "beige_wall_001_arm_1k.jpg", "asset": "beige_wall_001", "map": "arm", "physical_size_m": 3.0, "authors": "Dimitrios Savva (photography), Rico Cilliers (processing)", "licence": "CC0 1.0", "source": "https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/beige_wall_001_arm_1k.jpg", "bytes": 87358, "md5": "665a2f0a2669e423ecdab3719a396739", "sha256": "2382c7cccde8baedb61830a3c61264c5567aca4fbf825425fcc0544d40323f3d", "founder_ok": "pending"}
  14:   ]
  15: }
FILE client/assets/ASSET_LOG.md
   1: # Asset log (Phase 5, UNI-2952)
   2: 
   3: Every asset: source, licence, spend. Brief decision 13: free inference only, no overage, no metered or rented compute. Nothing here cost money.
   4: 
   5: | Asset | Source | Licence | Check |
   6: |---|---|---|---|
   7: | client/assets/kit/*.glb (5 room-kit pieces) | tools/build_room_kit.py, Blender 4.5, primitives | project-owned, no third-party content | kit-manifest.json: triangles, sha256 |
   8: | client/assets/equipment/*.glb (air mover, dehumidifier, moisture meter) | tools/build_equipment.py, Blender 4.5, primitives | project-owned, no third-party content | equipment-manifest.json: triangles, sha256 |
   9: | client/assets/theme/hud_theme.tres | written by hand | project-owned | loads as Theme in headless Godot |
  10: | client/assets/environment/training_room_env.tres | written by hand | project-owned | loads as Environment in headless Godot |
  11: 
  12: | client/assets/textures/anti_slip_concrete_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `anti_slip_concrete` (Charlotte Baglioni), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/anti_slip_concrete/ | CC0 1.0 | textures-manifest.json: md5 equals the publisher's live md5 (tools/check_textures.py), sha256, bytes; physical size 2.5 m |
  13: | client/assets/textures/beige_wall_001_{diff,nor_gl,arm}_1k.jpg | Poly Haven asset `beige_wall_001` (Dimitrios Savva photography, Rico Cilliers processing), 1k jpg, https://dl.polyhaven.org/file/ph-assets/Textures/jpg/1k/beige_wall_001/ | CC0 1.0 | same check; physical size 3 m |
  14: | client/assets/materials/concrete_floor.tres, beige_wall.tres | written by hand (ORMMaterial3D: albedo = diff, ORM = arm, normal = nor_gl, uv1_scale = 1 / physical size, texture_repeat on) | project-owned; textures as above | client/harness/material_audit.gd in headless Godot: each slot bound to the canonical texture path and to the manifest entry's asset and map, 1024 px, UV scale, triplanar off, tiling on; each texture's .import leaves channels alone (identity channel remap, no normal Y inversion, no roughness remap, no size limit) and imports for 3D (mipmaps on, VRAM compressed); material inventory on disk must equal the audited set; `-- --control` plants ten single defects and each must raise its own finding |
  15: 
  16: Inventory totals (file sums, not an on-screen or resident-memory measurement; no scene instantiates the kit until L1): 8 meshes, 212 triangles derived from the GLB files by tools/check_kit.py (inventory ceiling 150,000); 6 textures, 2,911,397 bytes of source jpg (inventory ceiling 2 GB). Equipment props are hashed, parsed and counted by the same checker as the kit; they carry no UVs or textures yet.
  17: 
  18: Review A1 (receipts/roundA1-codex.md, reviewed head e4658ff) returned BLOCKED on four checker gaps: equipment files unchecked, triangle counts taken from the manifest, material slots bound by file name only, import settings unchecked. All four are closed by the checks described above; round A2 re-reviews them.
  19: 
  20: gltf-transform 4.5.1 `optimize` was run on all 8 meshes (compression off, no textures yet). It saved 0 to 4 bytes per file, so the originals stay. Re-run it once textures exist.
  21: 
  22: Session 5: the five kit meshes were rebuilt with UVs in world metres (1 UV unit = 1 m, tools/build_room_kit.py `uv_metres`), so one material tiles true to scale on every piece. gltf-transform `optimize` (compression off) re-run on the rebuilt kit saved 48 to 52 bytes per file; the originals stay. Textures are not embedded in the .glb files: Godot materials reference the six shared jpg files once, so nothing is duplicated per mesh.
  23: 
  24: Founder OK per texture file: PENDING. The six files were present on disk when session 5 started (downloaded 11 Oct 19:11-19:12, no record of who or why); their bytes match Poly Haven's published md5, CC0, no spend. Each is listed in textures-manifest.json with `founder_ok: pending` until the founder says yes or no per file.
  25: 
  26: Not done yet: founder OK per texture file (see above); applying the materials to kit pieces in a scene (no scene uses the kit until L1); equipment from "included free inference" (these props are procedural stand-ins).

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'python -B tools/check_textures.py --control' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'docs/BRIEF.md','docs/PLAN.md'); foreach("'$p in $paths){Write-Output ('"'FILE '+"'$p);$i=0;Get-Content -LiteralPath $p | ForEach-Object {$i++;'"'{0,4}: {1}' -f "'$i,$_}}; $i=0; Get-Content -LiteralPath '"'docs/HANDOFF.md' -TotalCount 22 | ForEach-Object {"'$i++;'"'{0,4}: {1}' -f "'$i,$_}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 350ms:
FILE docs/BRIEF.md
   1: # RESTORATION WORLD �?" BRIEF v1.4 (Godot 4.7 client, staged build)
   2: 
   3: Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
   4: 
   5: ## AUTHORITY
   6: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
   7: - Source order, highest first:
   8:   1. Legal, safety and security rules (any source).
   9:   2. Founder Master Intent v1.2 (Google Drive).
  10:   3. Linear "Project $3B Spec 03".
  11:   4. Spec 06.
  12:   5. Linear UNI-2774.
  13:   6. This brief and LEVEL_MANIFEST.md.
  14: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
  15: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
  16: 
  17: ## FOUNDER DECISIONS RECORDED (9 October)
  18: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
  19: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
  20: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
  21: 4. Level manifest: levels 1�?"22 structure approved; exact checks written before each level is built.
  22: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
  23: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
  24: 7. Engine: Godot 4.7.
  25: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
  26: 9. Identity: one local test identity. Real identity model not decided; levels 23�?"24 blocked.
  27: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
  28: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
  29: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
  30: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
  31: 
  32: ## OPEN (blocking)
  33: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
  34: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
  35: - Approval of listed GAP rows (gate G3). The LEVEL_MANIFEST.md v0.5 onboarding change is ratified (gate G2).
  36: 
  37: ## ROUND 0 / ROUND 1 / ROUND 2 �?" CROSS-VENDOR REVIEW GATE
  38: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
  39: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
  40: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
  41: - The review gates the next phase only. It does not certify the build.
  42: 
  43: ## ARCHITECTURE RULE
  44: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
  45: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
  46: - Mission Control's World tab reads the same state.
  47: - JSON schema defined once; GDScript types generated from it.
  48: 
  49: ## PLAYTEST HARNESS
  50: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
  51: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
  52: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
  53: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
  54: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
  55: 
  56: ## LEVELS
  57: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
  58: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
  59: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
  60: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
  61: 
  62: ## EVIDENCE AND LANGUAGE
  63: - Ladder: LEARNED ��' REMEMBERED ��' SIMULATED ��' DEMONSTRATED ��' VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
  64: - Never "certified" or "ready for certification" against a person.
  65: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
  66: - Australian and New Zealand addresses, AUD and local time.
  67: 
  68: ## ASSETS
  69: - Textures and skies: Poly Haven (CC0), licence recorded per file.
  70: - Buildings and rooms: modular kit modelled in Blender.
  71: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
  72: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  73: 
  74: ## RECEIPTS AND REPORTING
  75: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
  76: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
  77: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
  78: 
  79: ## STOP CONDITIONS
  80: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
  81: 2. Credentials: any sign-in the agent doesn't already hold.
  82: 3. Identity: levels 23�?"24 wait for the identity ruling.
  83: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  84: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
  85: 6. A blocking review finding not cleared in three rounds.
  86: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
FILE docs/PLAN.md
   1: # PLAN v1.5 �?" Restoration World
   2: 
   3: Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
   4: 
   5: ## Two kinds of gate (consistent with BRIEF)
   6: 
   7: GLOBAL GATES (block all protected actions and all levels):
   8: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
   9: - G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure and v0.5 onboarding change both ratified).
  10: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
  11: 
  12: SCOPED DECISIONS (block only the levels that declare them):
  13: - D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
  14: - D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
  15: - D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
  16: - No other level (including L20, L21, L22) inherits either decision.
  17: 
  18: Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
  19: 
  20: ## Phases
  21: 
  22: Phase 0 �?" Local preparation (allowed now)
  23: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
  24: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
  25: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
  26: 
  27: Phase 1 �?" Global gates (G1, G2, G3)
  28: - Founder approves enforcer and standing-loop versions (G1).
  29: - Founder ratifies manifest (G2).
  30: - Founder approves or rejects each deferral (G3).
  31: - Protected actions remain blocked until all three are closed.
  32: 
  33: Phase 2 �?" Repository and toolchain (requires G1 and G2)
  34: - Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close �?" toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
  35: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
  36: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
  37: - Pin versions in receipts/toolchain.md.
  38: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  39: 
  40: Phase 3 �?" Design and contracts (requires G2)
  41: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
  42: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
  43: - Shared JSON schema; generated GDScript types.
  44: 
  45: Phase 4 �?" Harness before any level (requires G2)
  46: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
  47: - Isolated test service for fixtures; server-side checks for normal commands.
  48: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
  49: - Separate live performance benchmark with stall threshold stated in advance.
  50: 
  51: Phase 5 �?" Foundation assets (requires G2)
  52: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
  53: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
  54: 
  55: Phase 6 �?" Levels (per manifest order, prerequisites enforced)
  56: - Tier A L1�?"L8, Tier B L9�?"L20, Tier C L21�?"L22, Tier D L23�?"L24.
  57: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
  58: - Before each level is built: exact checks written and shown to the founder.
  59: - Scoped decisions block only these levels: D-assessors ��' L19 and L24; D-identity ��' L19, L23 and L24.
  60: 
  61: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
  62: 
  63: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
  64: 
  65: Known open items: assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
   1: # HANDOFF �?" Restoration World
   2: 
   3: ## Session 5 update (read this first)
   4: 
   5: Phase 5 (UNI-2952) continued, textures step. All local; nothing pushed, merged, published or paid for.
   6: 
   7: Found at start: six Poly Haven jpg files already in client/assets/textures (written 11 Oct 19:11-19:12, no log entry, no founder OK recorded, not committed), and receipts/roundP12-codex.md uncommitted: review P12 returned `VERDICT: CLEARED FOR USE`, REVIEWED-HEAD 1b193f6 (Phase 5 start commit; Phase 4 harness re-checked, no blocker, notes unchanged). Also .claude/settings.json.bak-20261011, an untracked backup of the hook settings whose only difference is `${CLAUDE_PROJECT_DIR}/` in front of the two hook script paths; the tracked settings.json is unchanged. Left in place.
   8: 
   9: Done this session, commit 61562b5 (done-gate contract w_414f5155ae49 v3, 3 criteria, `donectl verify` PASS bound to 61562b5: C1 check_textures, C2 check_kit, C3 material_audit with control, all exit 0; v1/v2 were superseded only to fix the Godot executable path in the C3 recipe, since cmd.exe does not resolve the WinGet link; two local-only lines were added to .git/info/exclude for the settings backup and the Godot log folder a headless run creates under client/Godot/):
  10: - Provenance: each texture's md5 equals the md5 Poly Haven publishes (api.polyhaven.com/files), licence CC0 1.0, 2,911,397 bytes total. Logged per file in client/assets/textures/textures-manifest.json and ASSET_LOG.md. Checker tools/check_textures.py re-fetches the publisher md5 live; a network failure is UNPROVEN (exit 2), never a pass. Control: a stray file in the folder makes it FAIL.
  11: - Kit rebuilt with UVs in world metres (tools/build_room_kit.py `uv_metres`); tools/check_kit.py checks TEXCOORD_0, sha256 vs manifest, triangle budget. Control: the previous .glb files have no TEXCOORD_0.
  12: - Two ORMMaterial3D materials (concrete_floor, beige_wall), audited in headless Godot by client/harness/material_audit.gd (slots, 1024 px, GL normal, uv1_scale = 1 / physical size). Control (`-- --control`): a broken material raises 6 findings.
  13: - gltf-transform re-run on the rebuilt kit: 48 to 52 bytes saved per file, originals kept.
  14: - Phase 4 gate re-run on client 61562b5 / service 8deff5f5: 14/14 PASS including 6 controls (receipts/phase4/, exit 0), so the new assets did not break the export scan, smoke probe or benchmark.
  15: - Cross-vendor review A1 (receipts/roundA1-codex.md, REVIEWED-HEAD e4658ff): `VERDICT: BLOCKED`, four BLOCKING findings, all checker gaps, none about the assets: (1) equipment .glb files never opened or inventoried; (2) triangle counts read from the manifest, not the files; (3) material slots matched by file name, so a renamed map passes; (4) roughness channel remap, normal Y inversion and tiling never checked. Notes: fixed material list, control not per-check, file totals are not scene budgets, sha256/authors/physical size unchecked, live provenance UNPROVEN in the reviewer's offline sandbox.
  16: - Round A2 fixes (this session): tools/check_kit.py hashes, parses and counts both kit and equipment from the GLB accessors and compares to the manifests, inventory both ways, `--control` plants five defects; tools/check_textures.py checks sha256, authors, physical size and that the file name matches the entry's asset and map, `--control` plants six defects; client/harness/material_audit.gd binds each slot to the canonical path and manifest asset+map, checks texture_repeat, reads each texture's .import (identity channel remap, normal_map_invert_y false, roughness/src_normal empty, size_limit 0, mipmaps on, compress/mode 2 VRAM) and reconciles the materials folder against the audited set, `--control` plants ten defects each asserted by its own finding. The six .import files were switched to mipmaps on and VRAM compression (what Godot's detect_3d would do on first 3D use) and re-imported. ASSET_LOG now calls the sums inventory totals.
  17: - Line endings: a Python patch step wrote CRLF into files that are LF in this repo; they were converted back. receipts/roundP12-codex.md (captured Codex output, mixed CRLF/LF like roundP11) was caught by that sweep and is now uniformly CRLF; its text, including the verdict and REVIEWED-HEAD lines, is unchanged. kit-manifest.json stays CRLF as Blender writes it (same as HEAD and equipment-manifest.json).
  18: 
  19: Founder decisions open: (1) OK or reject each of the six texture files (name, source, size in textures-manifest.json; all CC0, no spend); until then every entry says `founder_ok: pending`. (2) Go-ahead for L1 (UNI-2953), not started. (3) The Session 4 remote-publishing decisions are unchanged. Sending this commit to the remote needs a fresh gate run, review and receipt first (a review binds to the exact commit; P12 covers 1b193f6 only).
  20: 
  21: Next in Phase 5: apply the two materials to kit pieces when the first scene uses the kit (L1); equipment textures or "included free inference" props; then L1 per checks/L1-exact-checks.md.
  22: 

 exited 1 in 12875ms:
TEXTURES: 6 listed, 6 on disk, 2911397 bytes of source files (inventory ceiling 2147483648)
control stray file: caught
control wrong md5: caught
control wrong sha256: caught
control missing authors: caught
control asset/map mismatch: caught
control publisher md5 mismatch: MISSED
FAIL: control not caught: publisher md5 mismatch
UNPROVEN: anti_slip_concrete_diff_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: anti_slip_concrete_nor_gl_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: anti_slip_concrete_arm_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_diff_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_nor_gl_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
UNPROVEN: beige_wall_001_arm_1k.jpg: publisher check could not run (URLError: <urlopen error [WinError 10061] No connection could be made because the target machine actively refused it>)
TEXTURE CHECK: FAIL

web search: 
web search: site.polyhaven.com license CC0 textures authors ...
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "& 'C:/Users/Disaster Recovery 4/AppData/Local/Microsoft/WinGet/Packages/GodotEngine.GodotEngine_Microsoft.Winget.Source_8wekyb3d8bbwe/Godot_v4.7.2-stable_win64_console.exe' --headless --path client --log-file NUL --script harness/material_audit.gd -- --control" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$i=0; Get-Content -LiteralPath '"'client/harness/material_audit.gd' | ForEach-Object {"'$i++;'"'{0,4}: {1}' -f "'$i,$_}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 274ms:
   1: extends SceneTree
   2: ## Semantic material audit (Phase 5, UNI-2952). Run:
   3: ##   <godot console exe> --headless --path client --script res://harness/material_audit.gd [-- --control]
   4: ## Inventory: every .tres under res://assets/materials must be in MATERIALS and vice versa.
   5: ## For each material: it is an ORMMaterial3D; each slot holds the texture at the canonical path
   6: ## res://assets/textures/<asset>_<suffix>_1k.jpg whose manifest entry has that asset AND that map (albedo = Diffuse,
   7: ## ORM = arm, normal = nor_gl); the image is 1024x1024; uv1_scale = 1 / physical size (kit UVs are in metres);
   8: ## triplanar off; texture_repeat on (tiling). Each texture's .import file must leave the channels alone
   9: ## (channel_remap identity, normal_map_invert_y false, roughness/src_normal empty, size_limit 0) and import for 3D use
  10: ## (mipmaps on, VRAM compressed), so what the shader samples is what the publisher shipped.
  11: ## `--control` plants single defects in memory and fails unless each one produces its own named finding.
  12: ## Exit 0 = all pass, 1 = a check failed, 2 = could not run.
  13: 
  14: const MATERIALS := {
  15: 	"res://assets/materials/concrete_floor.tres": "anti_slip_concrete",
  16: 	"res://assets/materials/beige_wall.tres": "beige_wall_001",
  17: }
  18: const MATERIAL_DIR := "res://assets/materials"
  19: const TEXTURE_DIR := "res://assets/textures/"
  20: const MANIFEST := TEXTURE_DIR + "textures-manifest.json"
  21: const EXPECTED_PX := 1024
  22: const SLOTS := {"albedo": ["Diffuse", "diff"], "orm": ["arm", "arm"], "normal": ["nor_gl", "nor_gl"]}
  23: const IMPORT_PARAMS := {
  24: 	"process/channel_remap/red": 0, "process/channel_remap/green": 1, "process/channel_remap/blue": 2,
  25: 	"process/channel_remap/alpha": 3, "process/normal_map_invert_y": false, "roughness/src_normal": "",
  26: 	"process/size_limit": 0, "mipmaps/generate": true, "compress/mode": 2,
  27: }
  28: 
  29: var fails: Array[String] = []
  30: var logged := {}
  31: var parsed := {}
  32: 
  33: 
  34: func _fail(msg: String) -> void:
  35: 	fails.append(msg)
  36: 	printerr("FAIL: ", msg)
  37: 
  38: 
  39: func _check_texture(mat_name: String, slot: String, tex: Texture2D, asset: String) -> void:
  40: 	var want_map: String = SLOTS[slot][0]
  41: 	var want_path: String = TEXTURE_DIR + asset + "_" + SLOTS[slot][1] + "_1k.jpg"
  42: 	if tex == null:
  43: 		_fail("%s: %s slot is empty" % [mat_name, slot])
  44: 		return
  45: 	if tex.resource_path != want_path:
  46: 		_fail("%s: %s slot holds %s, expected %s" % [mat_name, slot, tex.resource_path, want_path])
  47: 		return
  48: 	var file := want_path.get_file()
  49: 	if not logged.has(file):
  50: 		_fail("%s: %s file %s is not in textures-manifest.json" % [mat_name, slot, file])
  51: 		return
  52: 	var entry: Dictionary = logged[file]
  53: 	if entry.get("asset", "") != asset or entry.get("map", "") != want_map:
  54: 		_fail("%s: %s manifest entry is asset %s map %s, expected %s %s" % [mat_name, slot, entry.get("asset"), entry.get("map"), asset, want_map])
  55: 	var img := tex.get_image()
  56: 	if img == null:
  57: 		_fail("%s: %s image could not be read" % [mat_name, slot])
  58: 	elif img.get_width() != EXPECTED_PX or img.get_height() != EXPECTED_PX:
  59: 		_fail("%s: %s is %dx%d, expected %dx%d" % [mat_name, slot, img.get_width(), img.get_height(), EXPECTED_PX, EXPECTED_PX])
  60: 	_check_import(mat_name, slot, want_path)
  61: 
  62: 
  63: func _check_import(mat_name: String, slot: String, path: String) -> void:
  64: 	var cfg := ConfigFile.new()
  65: 	if cfg.load(path + ".import") != OK:
  66: 		_fail("%s: %s has no readable .import file" % [mat_name, slot])
  67: 		return
  68: 	_check_import_cfg(mat_name, slot, path, cfg)
  69: 
  70: 
  71: func _check_import_cfg(mat_name: String, slot: String, path: String, cfg: ConfigFile) -> void:
  72: 	if cfg.get_value("deps", "source_file", "") != path:
  73: 		_fail("%s: %s .import source_file is %s" % [mat_name, slot, cfg.get_value("deps", "source_file", "")])
  74: 	for key in IMPORT_PARAMS:
  75: 		var got = cfg.get_value("params", key, null)
  76: 		if got != IMPORT_PARAMS[key]:
  77: 			_fail("%s: %s import %s is %s, expected %s" % [mat_name, slot, key, str(got), str(IMPORT_PARAMS[key])])
  78: 
  79: 
  80: func _audit(path: String, mat, asset: String) -> void:
  81: 	if not (mat is ORMMaterial3D):
  82: 		_fail("%s: is %s, expected ORMMaterial3D" % [path, mat.get_class()])
  83: 		return
  84: 	var m: ORMMaterial3D = mat
  85: 	_check_texture(path, "albedo", m.albedo_texture, asset)
  86: 	_check_texture(path, "orm", m.orm_texture, asset)
  87: 	if not m.normal_enabled:
  88: 		_fail("%s: normal mapping disabled" % path)
  89: 	_check_texture(path, "normal", m.normal_texture, asset)
  90: 	var size_m := 0.0
  91: 	for e in parsed["files"]:
  92: 		if e["asset"] == asset:
  93: 			size_m = float(e["physical_size_m"])
  94: 	if size_m <= 0.0:
  95: 		_fail("%s: no physical_size_m logged for %s" % [path, asset])
  96: 	else:
  97: 		var want := 1.0 / size_m
  98: 		for i in 3:
  99: 			if abs(m.uv1_scale[i] - want) > 0.001:
 100: 				_fail("%s: uv1_scale[%d]=%f, expected 1/%.2f m = %f" % [path, i, m.uv1_scale[i], size_m, want])
 101: 	if m.uv1_triplanar:
 102: 		_fail("%s: triplanar on; kit UVs are authored in metres" % path)
 103: 	if m.texture_repeat == false:
 104: 		_fail("%s: texture_repeat off; tiling disabled" % path)
 105: 	print("checked ", path)
 106: 
 107: 
 108: func _control(label: String, mat: ORMMaterial3D, asset: String, needle: String) -> void:
 109: 	var before := fails.size()
 110: 	_audit("<control: %s>" % label, mat, asset)
 111: 	var found := false
 112: 	for i in range(before, fails.size()):
 113: 		if fails[i].contains(needle):
 114: 			found = true
 115: 	fails.resize(before)
 116: 	if found:
 117: 		print("control %s: caught" % label)
 118: 	else:
 119: 		_fail("control not caught: %s (no finding containing '%s')" % [label, needle])
 120: 
 121: 
 122: func _good(asset: String) -> ORMMaterial3D:
 123: 	var m := ORMMaterial3D.new()
 124: 	m.albedo_texture = load(TEXTURE_DIR + asset + "_diff_1k.jpg")
 125: 	m.orm_texture = load(TEXTURE_DIR + asset + "_arm_1k.jpg")
 126: 	m.normal_enabled = true
 127: 	m.normal_texture = load(TEXTURE_DIR + asset + "_nor_gl_1k.jpg")
 128: 	m.uv1_scale = Vector3.ONE / 3.0
 129: 	return m
 130: 
 131: 
 132: func _init() -> void:
 133: 	if not FileAccess.file_exists(MANIFEST):
 134: 		printerr("manifest missing: ", MANIFEST)
 135: 		quit(2)
 136: 		return
 137: 	var p = JSON.parse_string(FileAccess.get_file_as_string(MANIFEST))
 138: 	if typeof(p) != TYPE_DICTIONARY or not p.has("files"):
 139: 		printerr("manifest unreadable")
 140: 		quit(2)
 141: 		return
 142: 	parsed = p
 143: 	for e in parsed["files"]:
 144: 		logged[e["file"]] = e
 145: 	# inventory: discovered materials must equal the audited set
 146: 	var found := {}
 147: 	for f in DirAccess.get_files_at(MATERIAL_DIR):
 148: 		if f.ends_with(".tres"):
 149: 			found[MATERIAL_DIR + "/" + f] = true
 150: 	for path in found:
 151: 		if not MATERIALS.has(path):
 152: 			_fail("%s: material on disk but not audited (add it to MATERIALS)" % path)
 153: 	for path in MATERIALS:
 154: 		if not found.has(path):
 155: 			_fail("%s: audited material missing on disk" % path)
 156: 	for path in MATERIALS:
 157: 		var mat = load(path)
 158: 		if mat == null:
 159: 			_fail("%s: did not load" % path)
 160: 			continue
 161: 		_audit(path, mat, MATERIALS[path])
 162: 	if "--control" in OS.get_cmdline_user_args():
 163: 		var a := "beige_wall_001"
 164: 		var g := _good(a)
 165: 		var before := fails.size()
 166: 		_audit("<control: good in-memory material>", g, a)
 167: 		if fails.size() != before:
 168: 			_fail("control baseline: a correct in-memory material produced findings")
 169: 		var c := _good(a); c.albedo_texture = c.orm_texture
 170: 		_control("ARM map in the albedo slot", c, a, "albedo slot holds")
 171: 		c = _good(a); c.normal_enabled = false
 172: 		_control("normal mapping off", c, a, "normal mapping disabled")
 173: 		c = _good(a); c.normal_texture = load(TEXTURE_DIR + "anti_slip_concrete_nor_gl_1k.jpg")
 174: 		_control("normal map from another asset", c, a, "normal slot holds")
 175: 		c = _good(a); c.uv1_scale = Vector3.ONE
 176: 		_control("wrong UV scale", c, a, "uv1_scale")
 177: 		c = _good(a); c.uv1_triplanar = true
 178: 		_control("triplanar on", c, a, "triplanar")
 179: 		c = _good(a); c.texture_repeat = false
 180: 		_control("tiling off", c, a, "texture_repeat off")
 181: 		c = _good(a); c.orm_texture = null
 182: 		_control("empty ORM slot", c, a, "orm slot is empty")
 183: 		# import-setting controls: a real .import file with one parameter changed in memory
 184: 		var tex_path := TEXTURE_DIR + a + "_nor_gl_1k.jpg"
 185: 		var bad_params := {
 186: 			"normal map Y inverted on import": ["process/normal_map_invert_y", true, "normal_map_invert_y"],
 187: 			"roughness channel remapped on import": ["process/channel_remap/green", 2, "channel_remap/green"],
 188: 			"mipmaps off on import": ["mipmaps/generate", false, "mipmaps/generate"],
 189: 		}
 190: 		for label in bad_params:
 191: 			var cfg := ConfigFile.new()
 192: 			if cfg.load(tex_path + ".import") != OK:
 193: 				_fail("control %s: could not load %s.import" % [label, tex_path])
 194: 				continue
 195: 			cfg.set_value("params", bad_params[label][0], bad_params[label][1])
 196: 			var before2 := fails.size()
 197: 			_check_import_cfg("<control: %s>" % label, "normal", tex_path, cfg)
 198: 			var hit := false
 199: 			for i in range(before2, fails.size()):
 200: 				if fails[i].contains(bad_params[label][2]):
 201: 					hit = true
 202: 			fails.resize(before2)
 203: 			if hit:
 204: 				print("control %s: caught" % label)
 205: 			else:
 206: 				_fail("control not caught: %s" % label)
 207: 	if fails.is_empty():
 208: 		print("MATERIAL AUDIT: PASS (", MATERIALS.size(), " materials)")
 209: 		quit(0)
 210: 	else:
 211: 		print("MATERIAL AUDIT: FAIL (", fails.size(), " problems)")
 212: 		quit(1)

 succeeded in 612ms:
WARNING: The path :NUL is a reserved Windows system pipe, so it can't be used for creating files.
   at: open_internal (drivers/windows/file_access_windows.cpp:105)
ERROR: Failed to open log file for writing: NUL
   at: rotate_file (core/io/logger.cpp:169)
Godot Engine v4.7.2.stable.official.ed1daf0bf - https://godotengine.org

checked res://assets/materials/concrete_floor.tres
checked res://assets/materials/beige_wall.tres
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
FAIL: <control: normal map Y inverted on import>: normal import process/normal_map_invert_y is true, expected false
control normal map Y inverted on import: caught
FAIL: <control: roughness channel remapped on import>: normal import process/channel_remap/green is 2, expected 1
control roughness channel remapped on import: caught
control mipmaps off on import: caught
FAIL: <control: mipmaps off on import>: normal import mipmaps/generate is false, expected true
MATERIAL AUDIT: PASS (2 materials)
ERROR: Failed to read the root certificate store.
   at: get_system_ca_certificates (platform/windows/os_windows.cpp:2582)

codex
The texture checker cannot reach Poly Haven from this sandbox, so live provenance is currently UNPROVEN. The material audit passed and caught all ten controls. I’m now testing realistic defects outside those controls and checking whether the recorded inventory totals support the budget claims.
web search: 
web search: https://api.polyhaven.com/files/anti_slip_concrete
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/assets/materials/beige_wall.tres','client/assets/materials/concrete_floor.tres','client/assets/theme/hud_theme.tres','client/assets/environment/training_room_env.tres'); foreach("'$p in $paths){Write-Output ('"'FILE '+"'$p);$i=0;Get-Content -LiteralPath $p | ForEach-Object {$i++;'"'{0,4}: {1}' -f "'$i,$_}}; Get-ChildItem -LiteralPath '"'client/assets/textures' -Filter '*.jpg.import' | ForEach-Object {Write-Output ('FILE '+"'$_.Name);$i=0;Get-Content -LiteralPath $_.FullName | ForEach-Object {$i++;'"'{0,4}: {1}' -f "'$i,$_}}' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 277ms:
FILE client/assets/materials/beige_wall.tres
   1: [gd_resource type="ORMMaterial3D" load_steps=4 format=3]
   2: 
   3: [ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_diff_1k.jpg" id="1"]
   4: [ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_arm_1k.jpg" id="2"]
   5: [ext_resource type="Texture2D" path="res://assets/textures/beige_wall_001_nor_gl_1k.jpg" id="3"]
   6: 
   7: [resource]
   8: resource_name = "beige_wall"
   9: albedo_texture = ExtResource("1")
  10: orm_texture = ExtResource("2")
  11: normal_enabled = true
  12: normal_texture = ExtResource("3")
  13: uv1_scale = Vector3(0.333333, 0.333333, 0.333333)
FILE client/assets/materials/concrete_floor.tres
   1: [gd_resource type="ORMMaterial3D" load_steps=4 format=3]
   2: 
   3: [ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_diff_1k.jpg" id="1"]
   4: [ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_arm_1k.jpg" id="2"]
   5: [ext_resource type="Texture2D" path="res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg" id="3"]
   6: 
   7: [resource]
   8: resource_name = "concrete_floor"
   9: albedo_texture = ExtResource("1")
  10: orm_texture = ExtResource("2")
  11: normal_enabled = true
  12: normal_texture = ExtResource("3")
  13: uv1_scale = Vector3(0.4, 0.4, 0.4)
FILE client/assets/theme/hud_theme.tres
   1: [gd_resource type="Theme" load_steps=3 format=3]
   2: 
   3: [sub_resource type="StyleBoxFlat" id="panel"]
   4: bg_color = Color(0.09, 0.11, 0.14, 0.92)
   5: border_width_left = 2
   6: border_width_top = 2
   7: border_width_right = 2
   8: border_width_bottom = 2
   9: border_color = Color(0.25, 0.55, 0.75, 1)
  10: corner_radius_top_left = 4
  11: corner_radius_top_right = 4
  12: corner_radius_bottom_right = 4
  13: corner_radius_bottom_left = 4
  14: content_margin_left = 12.0
  15: content_margin_top = 8.0
  16: content_margin_right = 12.0
  17: content_margin_bottom = 8.0
  18: 
  19: [sub_resource type="StyleBoxFlat" id="button"]
  20: bg_color = Color(0.16, 0.38, 0.55, 1)
  21: corner_radius_top_left = 4
  22: corner_radius_top_right = 4
  23: corner_radius_bottom_right = 4
  24: corner_radius_bottom_left = 4
  25: content_margin_left = 14.0
  26: content_margin_top = 6.0
  27: content_margin_right = 14.0
  28: content_margin_bottom = 6.0
  29: 
  30: [resource]
  31: default_font_size = 18
  32: Label/colors/font_color = Color(0.92, 0.95, 0.98, 1)
  33: Button/colors/font_color = Color(1, 1, 1, 1)
  34: Button/styles/normal = SubResource("button")
  35: PanelContainer/styles/panel = SubResource("panel")
FILE client/assets/environment/training_room_env.tres
   1: [gd_resource type="Environment" format=3]
   2: 
   3: [resource]
   4: background_mode = 1
   5: background_color = Color(0.55, 0.62, 0.70, 1)
   6: ambient_light_source = 2
   7: ambient_light_color = Color(0.85, 0.88, 0.92, 1)
   8: ambient_light_energy = 0.8
   9: tonemap_mode = 2
FILE anti_slip_concrete_arm_1k.jpg.import
   1: [remap]
   2: 
   3: importer="texture"
   4: type="CompressedTexture2D"
   5: uid="uid://ykomu0j1bt4s"
   6: path.s3tc="res://.godot/imported/anti_slip_concrete_arm_1k.jpg-ae7a83464066b8fe4648e75465900a80.s3tc.ctex"
   7: metadata={
   8: "imported_formats": ["s3tc_bptc"],
   9: "vram_texture": true
  10: }
  11: 
  12: [deps]
  13: 
  14: source_file="res://assets/textures/anti_slip_concrete_arm_1k.jpg"
  15: dest_files=["res://.godot/imported/anti_slip_concrete_arm_1k.jpg-ae7a83464066b8fe4648e75465900a80.s3tc.ctex"]
  16: 
  17: [params]
  18: 
  19: compress/mode=2
  20: compress/high_quality=false
  21: compress/lossy_quality=0.7
  22: compress/uastc_level=0
  23: compress/rdo_quality_loss=0.0
  24: compress/hdr_compression=1
  25: compress/normal_map=0
  26: compress/channel_pack=0
  27: mipmaps/generate=true
  28: mipmaps/limit=-1
  29: roughness/mode=0
  30: roughness/src_normal=""
  31: process/channel_remap/red=0
  32: process/channel_remap/green=1
  33: process/channel_remap/blue=2
  34: process/channel_remap/alpha=3
  35: process/fix_alpha_border=true
  36: process/premult_alpha=false
  37: process/normal_map_invert_y=false
  38: process/hdr_as_srgb=false
  39: process/hdr_clamp_exposure=false
  40: process/size_limit=0
  41: detect_3d/compress_to=1
FILE anti_slip_concrete_diff_1k.jpg.import
   1: [remap]
   2: 
   3: importer="texture"
   4: type="CompressedTexture2D"
   5: uid="uid://ci770jo20k41b"
   6: path.s3tc="res://.godot/imported/anti_slip_concrete_diff_1k.jpg-ad41605f708776cb4b15b8b8c909f4f3.s3tc.ctex"
   7: metadata={
   8: "imported_formats": ["s3tc_bptc"],
   9: "vram_texture": true
  10: }
  11: 
  12: [deps]
  13: 
  14: source_file="res://assets/textures/anti_slip_concrete_diff_1k.jpg"
  15: dest_files=["res://.godot/imported/anti_slip_concrete_diff_1k.jpg-ad41605f708776cb4b15b8b8c909f4f3.s3tc.ctex"]
  16: 
  17: [params]
  18: 
  19: compress/mode=2
  20: compress/high_quality=false
  21: compress/lossy_quality=0.7
  22: compress/uastc_level=0
  23: compress/rdo_quality_loss=0.0
  24: compress/hdr_compression=1
  25: compress/normal_map=0
  26: compress/channel_pack=0
  27: mipmaps/generate=true
  28: mipmaps/limit=-1
  29: roughness/mode=0
  30: roughness/src_normal=""
  31: process/channel_remap/red=0
  32: process/channel_remap/green=1
  33: process/channel_remap/blue=2
  34: process/channel_remap/alpha=3
  35: process/fix_alpha_border=true
  36: process/premult_alpha=false
  37: process/normal_map_invert_y=false
  38: process/hdr_as_srgb=false
  39: process/hdr_clamp_exposure=false
  40: process/size_limit=0
  41: detect_3d/compress_to=1
FILE anti_slip_concrete_nor_gl_1k.jpg.import
   1: [remap]
   2: 
   3: importer="texture"
   4: type="CompressedTexture2D"
   5: uid="uid://gbinuyg132gr"
   6: path.s3tc="res://.godot/imported/anti_slip_concrete_nor_gl_1k.jpg-4abaea8f084eaf6f12dec65c188059bd.s3tc.ctex"
   7: metadata={
   8: "imported_formats": ["s3tc_bptc"],
   9: "vram_texture": true
  10: }
  11: 
  12: [deps]
  13: 
  14: source_file="res://assets/textures/anti_slip_concrete_nor_gl_1k.jpg"
  15: dest_files=["res://.godot/imported/anti_slip_concrete_nor_gl_1k.jpg-4abaea8f084eaf6f12dec65c188059bd.s3tc.ctex"]
  16: 
  17: [params]
  18: 
  19: compress/mode=2
  20: compress/high_quality=false
  21: compress/lossy_quality=0.7
  22: compress/uastc_level=0
  23: compress/rdo_quality_loss=0.0
  24: compress/hdr_compression=1
  25: compress/normal_map=0
  26: compress/channel_pack=0
  27: mipmaps/generate=true
  28: mipmaps/limit=-1
  29: roughness/mode=0
  30: roughness/src_normal=""
  31: process/channel_remap/red=0
  32: process/channel_remap/green=1
  33: process/channel_remap/blue=2
  34: process/channel_remap/alpha=3
  35: process/fix_alpha_border=true
  36: process/premult_alpha=false
  37: process/normal_map_invert_y=false
  38: process/hdr_as_srgb=false
  39: process/hdr_clamp_exposure=false
  40: process/size_limit=0
  41: detect_3d/compress_to=1
FILE beige_wall_001_arm_1k.jpg.import
   1: [remap]
   2: 
   3: importer="texture"
   4: type="CompressedTexture2D"
   5: uid="uid://dfedb24ycac3h"
   6: path.s3tc="res://.godot/imported/beige_wall_001_arm_1k.jpg-4c0a984cf92a7c45a56d59e1ec33183a.s3tc.ctex"
   7: metadata={
   8: "imported_formats": ["s3tc_bptc"],
   9: "vram_texture": true
  10: }
  11: 
  12: [deps]
  13: 
  14: source_file="res://assets/textures/beige_wall_001_arm_1k.jpg"
  15: dest_files=["res://.godot/imported/beige_wall_001_arm_1k.jpg-4c0a984cf92a7c45a56d59e1ec33183a.s3tc.ctex"]
  16: 
  17: [params]
  18: 
  19: compress/mode=2
  20: compress/high_quality=false
  21: compress/lossy_quality=0.7
  22: compress/uastc_level=0
  23: compress/rdo_quality_loss=0.0
  24: compress/hdr_compression=1
  25: compress/normal_map=0
  26: compress/channel_pack=0
  27: mipmaps/generate=true
  28: mipmaps/limit=-1
  29: roughness/mode=0
  30: roughness/src_normal=""
  31: process/channel_remap/red=0
  32: process/channel_remap/green=1
  33: process/channel_remap/blue=2
  34: process/channel_remap/alpha=3
  35: process/fix_alpha_border=true
  36: process/premult_alpha=false
  37: process/normal_map_invert_y=false
  38: process/hdr_as_srgb=false
  39: process/hdr_clamp_exposure=false
  40: process/size_limit=0
  41: detect_3d/compress_to=1
FILE beige_wall_001_diff_1k.jpg.import
   1: [remap]
   2: 
   3: importer="texture"
   4: type="CompressedTexture2D"
   5: uid="uid://b4ctlryqo3q71"
   6: path.s3tc="res://.godot/imported/beige_wall_001_diff_1k.jpg-ed688d9cc562bb1b3f1486248bfd63f5.s3tc.ctex"
   7: metadata={
   8: "imported_formats": ["s3tc_bptc"],
   9: "vram_texture": true
  10: }
  11: 
  12: [deps]
  13: 
  14: source_file="res://assets/textures/beige_wall_001_diff_1k.jpg"
  15: dest_files=["res://.godot/imported/beige_wall_001_diff_1k.jpg-ed688d9cc562bb1b3f1486248bfd63f5.s3tc.ctex"]
  16: 
  17: [params]
  18: 
  19: compress/mode=2
  20: compress/high_quality=false
  21: compress/lossy_quality=0.7
  22: compress/uastc_level=0
  23: compress/rdo_quality_loss=0.0
  24: compress/hdr_compression=1
  25: compress/normal_map=0
  26: compress/channel_pack=0
  27: mipmaps/generate=true
  28: mipmaps/limit=-1
  29: roughness/mode=0
  30: roughness/src_normal=""
  31: process/channel_remap/red=0
  32: process/channel_remap/green=1
  33: process/channel_remap/blue=2
  34: process/channel_remap/alpha=3
  35: process/fix_alpha_border=true
  36: process/premult_alpha=false
  37: process/normal_map_invert_y=false
  38: process/hdr_as_srgb=false
  39: process/hdr_clamp_exposure=false
  40: process/size_limit=0
  41: detect_3d/compress_to=1
FILE beige_wall_001_nor_gl_1k.jpg.import
   1: [remap]
   2: 
   3: importer="texture"
   4: type="CompressedTexture2D"
   5: uid="uid://cgnsi1lg52hqr"
   6: path.s3tc="res://.godot/imported/beige_wall_001_nor_gl_1k.jpg-c0e0780b3587d07cace14bb2e9f11e5c.s3tc.ctex"
   7: metadata={
   8: "imported_formats": ["s3tc_bptc"],
   9: "vram_texture": true
  10: }
  11: 
  12: [deps]
  13: 
  14: source_file="res://assets/textures/beige_wall_001_nor_gl_1k.jpg"
  15: dest_files=["res://.godot/imported/beige_wall_001_nor_gl_1k.jpg-c0e0780b3587d07cace14bb2e9f11e5c.s3tc.ctex"]
  16: 
  17: [params]
  18: 
  19: compress/mode=2
  20: compress/high_quality=false
  21: compress/lossy_quality=0.7
  22: compress/uastc_level=0
  23: compress/rdo_quality_loss=0.0
  24: compress/hdr_compression=1
  25: compress/normal_map=0
  26: compress/channel_pack=0
  27: mipmaps/generate=true
  28: mipmaps/limit=-1
  29: roughness/mode=0
  30: roughness/src_normal=""
  31: process/channel_remap/red=0
  32: process/channel_remap/green=1
  33: process/channel_remap/blue=2
  34: process/channel_remap/alpha=3
  35: process/fix_alpha_border=true
  36: process/premult_alpha=false
  37: process/normal_map_invert_y=false
  38: process/hdr_as_srgb=false
  39: process/hdr_clamp_exposure=false
  40: process/size_limit=0
  41: detect_3d/compress_to=1

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import pathlib,json,copy,urllib.error,socket
p=pathlib.Path('tools/check_textures.py'); ns={'__file__':str(p.resolve()),'__name__':'review'};exec(compile(p.read_text(),str(p),'exec'),ns)
t=pathlib.Path(ns['TEX']);m=json.loads(pathlib.Path(ns['MANIFEST']).read_text());files={e['file']:(t/e['file']).read_bytes() for e in m['files']}
pubs={}
for e in m['files']:pubs.setdefault(e['asset'],{}).setdefault(e['map'],{}).setdefault('1k',{})['jpg']={'md5':e['md5'],'url':e['source']}
publisher=lambda a:pubs[a]
print('LOCAL+FIXTURE baseline:',ns['check'](files,m,publisher))
print('LOCAL+FIXTURE controls:',ns['controls'](files,m,publisher))
first=m['files'][0]['file']; second=m['files'][1]['file']
for label,f in [('swap',{**files,first:files[second]}),('reencode',{**files,first:files[first]+b'changed'}),('add',{**files,'extra.jpg':b'x'})]:
 pr,un,total=ns['check'](f,m,publisher);print(label, 'FAIL' if pr else 'PASS',pr)
f=files.copy();f['renamed.jpg']=f.pop(first);print('rename',ns['check'](f,m,publisher)[:2])
for label,ex in [('403',urllib.error.HTTPError('https://api.polyhaven.com/',403,'Forbidden',{},None)),('timeout',socket.timeout('timeout')),('changed API',KeyError('Diffuse'))]:
 def bad(a):raise ex
 pr,un,total=ns['check'](files,m,bad);print(label,'problems=',len(pr),'unproven=',len(un))
mut=copy.deepcopy(m);mut['files'][0]['authors']='Incorrect Person';mut['files'][0]['physical_size_m']=250
print('wrong metadata:',ns['check'](files,mut,publisher))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 402ms:
LOCAL+FIXTURE baseline: ([], [], 2911397)
LOCAL+FIXTURE controls: [('stray file', True), ('wrong md5', True), ('wrong sha256', True), ('missing authors', True), ('asset/map mismatch', True), ('publisher md5 mismatch', True)]
swap FAIL ['anti_slip_concrete_diff_1k.jpg: size 973425 != manifest 1059399', 'anti_slip_concrete_diff_1k.jpg: local md5 3c55f6f198e75dd6fcb20c4e2e10f9cc != manifest 14c4c298c0f3d466ce7f5732e5ae190b', 'anti_slip_concrete_diff_1k.jpg: local sha256 ec6cf4d4535c != manifest d3ec34d5eea2', 'anti_slip_concrete_diff_1k.jpg: publisher md5 14c4c298c0f3d466ce7f5732e5ae190b != local 3c55f6f198e75dd6fcb20c4e2e10f9cc']
reencode FAIL ['anti_slip_concrete_diff_1k.jpg: size 1059406 != manifest 1059399', 'anti_slip_concrete_diff_1k.jpg: local md5 97d335270d217232be13de5dc91a595e != manifest 14c4c298c0f3d466ce7f5732e5ae190b', 'anti_slip_concrete_diff_1k.jpg: local sha256 278a85f82b86 != manifest d3ec34d5eea2', 'anti_slip_concrete_diff_1k.jpg: publisher md5 14c4c298c0f3d466ce7f5732e5ae190b != local 97d335270d217232be13de5dc91a595e']
add FAIL ['extra.jpg: on disk but not in the manifest (no source, no licence)']
rename (['renamed.jpg: on disk but not in the manifest (no source, no licence)', 'anti_slip_concrete_diff_1k.jpg: in the manifest but missing on disk'], [])
403 problems= 0 unproven= 6
timeout problems= 0 unproven= 6
changed API problems= 0 unproven= 6
wrong metadata: ([], [], 2911397)

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git rev-parse HEAD; git diff --name-only -- docs/BRIEF.md docs/PLAN.md docs/HANDOFF.md client/assets client/harness/material_audit.gd tools/build_room_kit.py tools/build_equipment.py tools/check_textures.py tools/check_kit.py' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import pathlib,io,contextlib,sys,urllib.error
p=pathlib.Path('tools/check_textures.py');ns={'__file__':str(p.resolve()),'__name__':'review'};exec(compile(p.read_text(),str(p),'exec'),ns)
for label,ex in [('403',urllib.error.HTTPError('https://api.polyhaven.com/',403,'Forbidden',{},None)),('timeout',TimeoutError('timed out')),('API shape',KeyError('Diffuse'))]:
 def blocked(asset):raise ex
 ns['fetch_published']=blocked;sys.argv=['check_textures.py']
 out=io.StringIO()
 with contextlib.redirect_stdout(out):rc=ns['main']()
 print(label,'exit',rc,'UNPROVEN findings',out.getvalue().count('UNPROVEN:'),'last line',out.getvalue().splitlines()[-1])
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 225ms:
ddd78232980f3990d7bbca8a656938fa823188df

 succeeded in 343ms:
403 exit 2 UNPROVEN findings 6 last line TEXTURE CHECK: UNPROVEN
timeout exit 2 UNPROVEN findings 6 last line TEXTURE CHECK: UNPROVEN
API shape exit 2 UNPROVEN findings 6 last line TEXTURE CHECK: UNPROVEN

codex
All four A1 findings are resolved. Direct GLB decoding confirms 212 triangles and metre-based UVs, including the 2 m × 3 m walls. I found remaining checker gaps to report as notes; the current assets satisfy those checks. On-screen and resident-memory budgets remain deferred, as the ledger states.
web search: 
web search: https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html#class-basematerial3d-property-orm-texture
codex
All four A1 findings are **resolved**:

| A1 finding | Evidence |
|---|---|
| Equipment GLBs unchecked | `tools/check_kit.py:94` and `:137` inventory, hash, parse and count both directories. |
| Triangles taken from manifests | `tools/check_kit.py:41` derives counts from GLB primitive accessors; `:73` compares those counts with the manifest. |
| Material slots matched by filename only | `client/harness/material_audit.gd:39` requires the canonical resource path; `:52` checks the manifest’s asset and map. |
| Remapping, normal inversion and tiling unchecked | `client/harness/material_audit.gd:23`, `:71` and `:101` check import channel mapping, Y inversion, triplanar and texture repeat. |

The current assets support the foundation claims. Independent decoding of all eight GLBs confirms **212 actual triangles**, valid indices, matching hashes, and no embedded images or external buffers. Every kit primitive carries UVs. Decoded UVs match the builder’s metre projection and exporter V flip within floating-point precision. The historical `ab809ed` kit produces five missing-`TEXCOORD_0` findings.

Both materials use the correct diff/arm/nor_gl slots and 1024×1024 images. ARM’s AO/roughness/metallic channel order matches Godot’s ORM convention; Godot expects OpenGL +Y normals. Scale `0.4` correctly represents concrete’s 2.5 m extent, and `0.333333` represents the wall texture’s 3 m extent. A 2 m × 3 m wall therefore spans ⅔ × 1 texture repeat. [Godot material documentation](https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html#class-basematerial3d-property-orm-texture).

All six texture entries record source, CC0 1.0, authors, checksums and pending founder approval. The recorded authors and dimensions agree with the publisher’s [concrete page](https://polyhaven.com/a/anti_slip_concrete) and [wall page](https://polyhaven.com/a/beige_wall_001); the licence agrees with [Poly Haven’s licence](https://polyhaven.com/license). The builders use local primitives; the theme and environment contain local resource definitions and numeric settings. No spend, rented compute, credential or publishing operation appears in the reviewed pipeline. Procedural equipment stand-ins and pending texture approvals are honestly disclosed in `client/assets/ASSET_LOG.md:24–26` and `docs/HANDOFF.md:19–21`.

Verification: the kit checker passed with all five controls caught. Godot 4.7.2’s material audit passed with all ten controls caught. Texture swaps, byte changes, renames and additions failed in memory; all six texture controls caught their defects using publisher-shaped fixtures. Those fixtures establish checker behaviour, not live provenance. Material inventory rejects added top-level `.tres` files, so the fixed material list fails closed for that case. No tracked files changed.

1. **NOTE — Live provenance remains independently unproven in this review.**  
   **Input:** run the texture checker with this sandbox’s refused network connection.  
   **Expected:** report UNPROVEN, never PASS.  
   **Actual:** live verification was unavailable. Simulated HTTP 403, timeout and API-shape changes each returned UNPROVEN with exit 2. However, `--control` returned exit 1 because its publisher-mismatch control needs fetched data despite the comment claiming network independence. See `tools/check_textures.py:80`, `:106`, `:132` and `:145`. The historical PASS recorded at `docs/HANDOFF.md:9` was not reproduced live.

2. **NOTE — Texture metadata checks presence, not correctness.**  
   **Input:** change one entry’s author to “Incorrect Person” and physical size to 250 m, retaining valid texture bytes and publisher file metadata.  
   **Expected:** reject incorrect attribution and physical scale.  
   **Actual:** the in-memory check returned no problems. `tools/check_textures.py:66–69` requires only nonempty authors and positive size; its publisher lookup at `:75` verifies the map, resolution, format, checksum and URL. Current metadata is corroborated separately by the publisher pages.

3. **NOTE — A metre-UV regression passes the kit checker.**  
   **Input:** divide `wall_2.glb`’s binary U coordinates by 2 and V coordinates by 3, then update its generated manifest hash.  
   **Expected:** reject UVs that no longer represent metres.  
   **Actual:** the kit check returned no problems and 84 triangles. `tools/check_kit.py:84–87` checks attribute presence, not UV scale. The current UVs are correct; this is a future regression gap.

4. **NOTE — Missing GLB binary geometry can pass.**  
   **Input:** remove `wall_2.glb`’s BIN chunk while retaining accessor declarations and updating header length and manifest hash.  
   **Expected:** reject an unusable mesh.  
   **Actual:** the kit check returned no problems and 84 triangles. `tools/check_kit.py:30–38` and `:49–55` read declarations without validating their backing binary data. Independent decoding verified the current files’ binary data.

5. **NOTE — A plausible material can suppress normal detail and pass.**  
   **Input:** set a valid material’s `normal_scale` to zero while keeping normal mapping enabled and the correct texture.  
   **Expected:** identify ineffective normal mapping.  
   **Actual:** by source inspection, `client/harness/material_audit.gd:80–105` accepts this state because it never checks normal strength. Current materials use the default strength of 1. [Godot documents normal strength](https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html#class-basematerial3d-property-normal-scale).

6. **NOTE — Scene budgets remain deferred.**  
   **Input:** instantiate enough checked meshes to exceed 150,000 visible triangles, or load enough textures to exceed 2 GB resident memory.  
   **Expected:** fail the budgets specified in `docs/BRIEF.md:72`.  
   **Actual:** `tools/check_kit.py:137–145` still measures file triangles, and `tools/check_textures.py:53` measures source bytes. `client/assets/ASSET_LOG.md:16` now correctly calls these inventory totals and explicitly excludes scene and resident-memory measurements. Those budgets need verification when L1 instantiates the assets.

No BLOCKING defect was found in the current foundation assets. This review does not close pending founder approvals, the disclosed equipment-generation work, or scene-budget verification.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: ddd78232980f3990d7bbca8a656938fa823188df
tokens used
83,056
All four A1 findings are **resolved**:

| A1 finding | Evidence |
|---|---|
| Equipment GLBs unchecked | `tools/check_kit.py:94` and `:137` inventory, hash, parse and count both directories. |
| Triangles taken from manifests | `tools/check_kit.py:41` derives counts from GLB primitive accessors; `:73` compares those counts with the manifest. |
| Material slots matched by filename only | `client/harness/material_audit.gd:39` requires the canonical resource path; `:52` checks the manifest’s asset and map. |
| Remapping, normal inversion and tiling unchecked | `client/harness/material_audit.gd:23`, `:71` and `:101` check import channel mapping, Y inversion, triplanar and texture repeat. |

The current assets support the foundation claims. Independent decoding of all eight GLBs confirms **212 actual triangles**, valid indices, matching hashes, and no embedded images or external buffers. Every kit primitive carries UVs. Decoded UVs match the builder’s metre projection and exporter V flip within floating-point precision. The historical `ab809ed` kit produces five missing-`TEXCOORD_0` findings.

Both materials use the correct diff/arm/nor_gl slots and 1024×1024 images. ARM’s AO/roughness/metallic channel order matches Godot’s ORM convention; Godot expects OpenGL +Y normals. Scale `0.4` correctly represents concrete’s 2.5 m extent, and `0.333333` represents the wall texture’s 3 m extent. A 2 m × 3 m wall therefore spans ⅔ × 1 texture repeat. [Godot material documentation](https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html#class-basematerial3d-property-orm-texture).

All six texture entries record source, CC0 1.0, authors, checksums and pending founder approval. The recorded authors and dimensions agree with the publisher’s [concrete page](https://polyhaven.com/a/anti_slip_concrete) and [wall page](https://polyhaven.com/a/beige_wall_001); the licence agrees with [Poly Haven’s licence](https://polyhaven.com/license). The builders use local primitives; the theme and environment contain local resource definitions and numeric settings. No spend, rented compute, credential or publishing operation appears in the reviewed pipeline. Procedural equipment stand-ins and pending texture approvals are honestly disclosed in `client/assets/ASSET_LOG.md:24–26` and `docs/HANDOFF.md:19–21`.

Verification: the kit checker passed with all five controls caught. Godot 4.7.2’s material audit passed with all ten controls caught. Texture swaps, byte changes, renames and additions failed in memory; all six texture controls caught their defects using publisher-shaped fixtures. Those fixtures establish checker behaviour, not live provenance. Material inventory rejects added top-level `.tres` files, so the fixed material list fails closed for that case. No tracked files changed.

1. **NOTE — Live provenance remains independently unproven in this review.**  
   **Input:** run the texture checker with this sandbox’s refused network connection.  
   **Expected:** report UNPROVEN, never PASS.  
   **Actual:** live verification was unavailable. Simulated HTTP 403, timeout and API-shape changes each returned UNPROVEN with exit 2. However, `--control` returned exit 1 because its publisher-mismatch control needs fetched data despite the comment claiming network independence. See `tools/check_textures.py:80`, `:106`, `:132` and `:145`. The historical PASS recorded at `docs/HANDOFF.md:9` was not reproduced live.

2. **NOTE — Texture metadata checks presence, not correctness.**  
   **Input:** change one entry’s author to “Incorrect Person” and physical size to 250 m, retaining valid texture bytes and publisher file metadata.  
   **Expected:** reject incorrect attribution and physical scale.  
   **Actual:** the in-memory check returned no problems. `tools/check_textures.py:66–69` requires only nonempty authors and positive size; its publisher lookup at `:75` verifies the map, resolution, format, checksum and URL. Current metadata is corroborated separately by the publisher pages.

3. **NOTE — A metre-UV regression passes the kit checker.**  
   **Input:** divide `wall_2.glb`’s binary U coordinates by 2 and V coordinates by 3, then update its generated manifest hash.  
   **Expected:** reject UVs that no longer represent metres.  
   **Actual:** the kit check returned no problems and 84 triangles. `tools/check_kit.py:84–87` checks attribute presence, not UV scale. The current UVs are correct; this is a future regression gap.

4. **NOTE — Missing GLB binary geometry can pass.**  
   **Input:** remove `wall_2.glb`’s BIN chunk while retaining accessor declarations and updating header length and manifest hash.  
   **Expected:** reject an unusable mesh.  
   **Actual:** the kit check returned no problems and 84 triangles. `tools/check_kit.py:30–38` and `:49–55` read declarations without validating their backing binary data. Independent decoding verified the current files’ binary data.

5. **NOTE — A plausible material can suppress normal detail and pass.**  
   **Input:** set a valid material’s `normal_scale` to zero while keeping normal mapping enabled and the correct texture.  
   **Expected:** identify ineffective normal mapping.  
   **Actual:** by source inspection, `client/harness/material_audit.gd:80–105` accepts this state because it never checks normal strength. Current materials use the default strength of 1. [Godot documents normal strength](https://docs.godotengine.org/en/stable/classes/class_basematerial3d.html#class-basematerial3d-property-normal-scale).

6. **NOTE — Scene budgets remain deferred.**  
   **Input:** instantiate enough checked meshes to exceed 150,000 visible triangles, or load enough textures to exceed 2 GB resident memory.  
   **Expected:** fail the budgets specified in `docs/BRIEF.md:72`.  
   **Actual:** `tools/check_kit.py:137–145` still measures file triangles, and `tools/check_textures.py:53` measures source bytes. `client/assets/ASSET_LOG.md:16` now correctly calls these inventory totals and explicitly excludes scene and resident-memory measurements. Those budgets need verification when L1 instantiates the assets.

No BLOCKING defect was found in the current foundation assets. This review does not close pending founder approvals, the disclosed equipment-generation work, or scene-budget verification.

VERDICT: CLEARED FOR USE
REVIEWED-HEAD: ddd78232980f3990d7bbca8a656938fa823188df
codex exit 0
