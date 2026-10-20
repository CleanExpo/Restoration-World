Reading additional input from stdin...
OpenAI Codex v0.160.1
--------
workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
model: gpt-6.1-sol
provider: openai
approval: never
sandbox: danger-full-access
reasoning effort: high
reasoning summaries: none
session id: 01a12002-2fbf-7eb3-a1c7-a080e5fcd39d
--------
user
Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. This is round 4. Do NOT read the receipts folder. Round 3 engineering blockers were: scoped decisions mixed into global ratification; L21 prerequisite ambiguity; crosswalk rows without test IDs or GAP; authority version and deferral status mismatch; NEG-1 address predicate; PRF-22 second metric unbounded. Verify each is fixed. Founder-decision items remain open and are not engineering blockers. Verify every crosswalk row has a test ID or GAP. List remaining ENGINEERING blocking findings with file and line. End with exactly one final line: VERDICT: BLOCKED or VERDICT: CLEARED FOR PHASE 0-2 WORK.
codex
I’ll check the four documents against the round 3 blockers, audit every crosswalk row, and keep founder decisions separate from engineering blockers. I won’t read the receipts folder.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g SKILL.md -g '"'!receipts/**'"' -g '"'!**/receipts/**'"' -g '"'!node_modules/**'"' -g '"'!.git/**'"' .codex .agents docs 2>"'$null' in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 297ms:

Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 318ms:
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
- [ ] Efficient algorithms (avoid O(nÂ²) when O(n) possible)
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
I’m using the code-review skill for this read-only review, with an independent reviewer checking the engineering fixes in parallel.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$paths = @('"'AGENTS.md','docs/AGENTS.md','docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$path in $paths) { if (Test-Path -LiteralPath $path) { $item = Get-Item -LiteralPath $path; $lines = (Get-Content -LiteralPath $path).Count; Write-Output "$path : $lines lines, $($item.Length) bytes" } }; if (Test-Path -LiteralPath '"'docs/AGENTS.md') { Get-Content -LiteralPath 'docs/AGENTS.md' }; if (Test-Path -LiteralPath 'AGENTS.md') { Get-Content -LiteralPath 'AGENTS.md' }" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 283ms:
docs/BRIEF.md : 85 lines, 7440 bytes
docs/PLAN.md : 61 lines, 3972 bytes
docs/LEVEL_MANIFEST.md : 275 lines, 16073 bytes
docs/GOVERNANCE.md : 15 lines, 1439 bytes

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$n = 0; Get-Content -LiteralPath docs/BRIEF.md | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$n = 0; Get-Content -LiteralPath docs/PLAN.md | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$n = 0; Get-Content -LiteralPath docs/LEVEL_MANIFEST.md | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$n = 0; Get-Content -LiteralPath docs/GOVERNANCE.md | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 353ms:
   1: # RESTORATION WORLD â€” BRIEF v1.3 (Godot 4.7 client, staged build)
   2: 
   3: ## AUTHORITY
   4: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
   5: - Source order, highest first:
   6:   1. Legal, safety and security rules (any source).
   7:   2. Founder Master Intent v1.2 (Google Drive).
   8:   3. Linear "Project $3B Spec 03".
   9:   4. Spec 06.
  10:   5. Linear UNI-2774.
  11:   6. This brief and LEVEL_MANIFEST.md.
  12: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
  13: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
  14: 
  15: ## FOUNDER DECISIONS RECORDED (9 October)
  16: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
  17: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
  18: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
  19: 4. Level manifest: levels 1â€“22 structure approved; exact checks written before each level is built.
  20: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
  21: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
  22: 7. Engine: Godot 4.7.
  23: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
  24: 9. Identity: one local test identity. Real identity model not decided; levels 23â€“24 blocked.
  25: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
  26: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
  27: 12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
  28: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
  29: 
  30: ## OPEN (blocking)
  31: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
  32: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
  33: - Founder ratification of LEVEL_MANIFEST.md v0.4 structure (gate G2) and approval of listed GAP rows.
  34: - Onboarding count (decision 12).
  35: 
  36: ## ROUND 0 / ROUND 1 / ROUND 2 â€” CROSS-VENDOR REVIEW GATE
  37: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
  38: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
  39: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
  40: - The review gates the next phase only. It does not certify the build.
  41: 
  42: ## ARCHITECTURE RULE
  43: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
  44: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
  45: - Mission Control's World tab reads the same state.
  46: - JSON schema defined once; GDScript types generated from it.
  47: 
  48: ## PLAYTEST HARNESS
  49: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
  50: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
  51: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
  52: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
  53: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
  54: 
  55: ## LEVELS
  56: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
  57: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
  58: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
  59: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
  60: 
  61: ## EVIDENCE AND LANGUAGE
  62: - Ladder: LEARNED â†’ REMEMBERED â†’ SIMULATED â†’ DEMONSTRATED â†’ VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
  63: - Never "certified" or "ready for certification" against a person.
  64: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
  65: - Australian and New Zealand addresses, AUD and local time.
  66: 
  67: ## ASSETS
  68: - Textures and skies: Poly Haven (CC0), licence recorded per file.
  69: - Buildings and rooms: modular kit modelled in Blender.
  70: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
  71: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  72: 
  73: ## RECEIPTS AND REPORTING
  74: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
  75: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
  76: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
  77: 
  78: ## STOP CONDITIONS
  79: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
  80: 2. Credentials: any sign-in the agent doesn't already hold.
  81: 3. Identity: levels 23â€“24 wait for the identity ruling.
  82: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  83: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
  84: 6. A blocking review finding not cleared in three rounds.
  85: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.

 succeeded in 369ms:
   1: # PLAN v1.4 â€” Restoration World (for round 3 review)
   2: 
   3: ## Two kinds of gate (consistent with BRIEF)
   4: 
   5: GLOBAL GATES (block all protected actions and all levels):
   6: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
   7: - G2 Manifest ratified: founder ratifies the manifest version in use (currently v0.4, pending).
   8: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
   9: 
  10: SCOPED DECISIONS (block only the levels that declare them):
  11: - D-onboarding: onboarding count 24 vs 21. Blocks L18 and L19 only.
  12: - D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
  13: - D-identity: real identity model. Blocks L23 and L24 only.
  14: 
  15: Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
  16: 
  17: ## Phases
  18: 
  19: Phase 0 â€” Local preparation (allowed now)
  20: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
  21: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
  22: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
  23: 
  24: Phase 1 â€” Global gates (G1, G2, G3)
  25: - Founder approves enforcer and standing-loop versions (G1).
  26: - Founder ratifies manifest (G2).
  27: - Founder approves or rejects each deferral (G3).
  28: - Protected actions remain blocked until all three are closed.
  29: 
  30: Phase 2 â€” Repository and toolchain (requires G1 and G2)
  31: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
  32: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
  33: - Pin versions in receipts/toolchain.md.
  34: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  35: 
  36: Phase 3 â€” Design and contracts (requires G2)
  37: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
  38: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
  39: - Shared JSON schema; generated GDScript types.
  40: 
  41: Phase 4 â€” Harness before any level (requires G2)
  42: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
  43: - Isolated test service for fixtures; server-side checks for normal commands.
  44: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
  45: - Separate live performance benchmark with stall threshold stated in advance.
  46: 
  47: Phase 5 â€” Foundation assets (requires G2)
  48: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
  49: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
  50: 
  51: Phase 6 â€” Levels (per manifest order, prerequisites enforced)
  52: - Tier A L1â€“L8, Tier B L9â€“L20, Tier C L21â€“L22, Tier D L23â€“L24.
  53: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
  54: - Before each level is built: exact checks written and shown to the founder.
  55: - Scoped decisions block only: D-onboarding (L18, L19), D-assessors (L24), D-identity (L23, L24).
  56: 
  57: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
  58: 
  59: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
  60: 
  61: Known open items: onboarding count; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).

 succeeded in 350ms:
   1: # GOVERNANCE v1.1 â€” status and design (9 October)
   2: 
   3: Design (decided):
   4: - Canonical copies live in this repo under docs/governance/, each with a SHA-256 fingerprint recorded here.
   5: - Desktop copies are mirrors. Every run compares fingerprints. A mismatch stops the run.
   6: - Only the founder approves a rule change. The agent may propose a change; it may not apply one.
   7: - Every protected action needs a receipt naming the exact rule fingerprints it passed under.
   8: 
   9: Status of each gate:
  10: - Self-improvement charter: ADOPTED with the sandbox swapped for a local folder on the desktop. Canonical copy to be written to docs/governance/charter.md.
  11: - Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
  12: - Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
  13: - Desktop status (checked): autonomy-ladder and proof-discipline found under .claude\skills. Named skills enforcer, self-improvement-charter and standing-loop not found at expected paths; enforcement-loop not at its expected path.
  14: 
  15: Gate for this repo right now: no protected action runs until the enforcer is adopted and fingerprinted. Local, reversible steps only until then.

 succeeded in 370ms:
   1: # LEVEL MANIFEST v0.4 â€” Restoration World (DRAFT, pending founder ratification)
   2: 
   3: Status: DRAFT. Supersedes v0.3. Not ratified. No level is DONE until the founder ratifies this version (gate G2).
   4: 
   5: Founder decisions recorded 9 October that shape this manifest:
   6: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
   7: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
   8: - Build ahead of the Founder Master's order, playable slice only (L1â€“L8), fictional data.
   9: - Local test identity only.
  10: - Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
  11: 
  12: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
  13: 
  14: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
  15: - D-onboarding: onboarding count, 24 (founder's stated) vs 21 (Spec 03). Blocks L18, L19.
  16: - D-assessors: named professional assessors. Blocks L24.
  17: - D-identity: real identity model. Blocks L23, L24.
  18: 
  19: Rules:
  20: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
  21: - A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
  22: - Prerequisites are transitive: a level inherits the blockers of everything it depends on.
  23: 
  24: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
  25: 
  26: ---
  27: 
  28: ## TIER A â€” Owner-first vertical slice (L1â€“L8)
  29: 
  30: ### L1 â€” Business profile and home base
  31: - Prerequisites: none.
  32: - ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
  33: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
  34: - ACC-1c owner camera: wide shot tilting to the building.
  35: - ACC-1d HUD: six-item top nav and four-stat header.
  36: - RUL-1 home base state comes from the service.
  37: - NEG-1 a profile with an address outside both Australia and New Zealand is refused.
  38: 
  39: ### L2 â€” Technician claim: loop proof and instance
  40: - Prerequisites: L1.
  41: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
  42: - ACC-2b moisture zones and drying progress visible on film.
  43: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
  44: - ACC-2d chosen option changes state; consequence visible.
  45: - ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
  46: - RUL-2a effects computed by the service only.
  47: - RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
  48: - NEG-2a a client attempts to change an effect value; the service rejects it.
  49: - NEG-2b an unsafe shortcut presented with no consequence fails the check.
  50: 
  51: ### L3 â€” Workforce, roles and recruitment
  52: - Prerequisites: L1.
  53: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
  54: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
  55: - ACC-3c each role sees and performs only its permitted actions.
  56: - ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
  57: - RUL-3a a role change keeps earned progression.
  58: - NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
  59: - NEG-3b a role attempts to read restricted information of another role; access denied.
  60: 
  61: ### L4 â€” Baseline capability and first resource decision
  62: - Prerequisites: L3.
  63: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
  64: - ACC-4b owner makes one resource or training decision; consequence visible.
  65: - ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
  66: - ACC-4d every decision card has a text alternative and keyboard-only operation.
  67: - NEG-4a a simulated value shown without its simulation label fails.
  68: - NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
  69: 
  70: ### L5 â€” Claim management and fairness
  71: - Prerequisites: L2, L3.
  72: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
  73: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
  74: - ACC-5c claim progresses with no two roles online at once.
  75: - ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
  76: - RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
  77: 
  78: ### L6 â€” Regional map, Queensland
  79: - Prerequisites: L1.
  80: - ACC-6a map zooms Australia â†’ Queensland.
  81: - ACC-6b claim cluster shows as an operational marker from service state.
  82: - ACC-6c breadcrumb shows WORLD â†’ REGION â†’ NETWORK â†’ BUSINESS.
  83: - NEG-6 a decorative region with no operational data is flagged.
  84: 
  85: ### L7 â€” Mission Control twin
  86: - Prerequisites: L3, L4.
  87: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
  88: - ACC-7b simulated values labelled "simulation".
  89: - ACC-7c Mission Control World tab reads the same state (parity).
  90: - NEG-7 a value without provenance fails.
  91: 
  92: ### L8 â€” Business coaching: first session
  93: - Prerequisites: L1â€“L5.
  94: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
  95: - RUL-8a no registration wall before the world is visible.
  96: - NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
  97: 
  98: ---
  99: 
 100: ## TIER B â€” Staff pathways, coaching depth, onboarding, content (L9â€“L20)
 101: 
 102: ### L9 â€” Team development, trainer role and culture
 103: - Prerequisites: L3, L4.
 104: - ACC-9a owner assigns training and mentoring; workload and fatigue shown.
 105: - ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
 106: - ACC-9c team culture score shown and labelled simulation.
 107: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
 108: 
 109: ### L10 â€” Management and operations
 110: - Prerequisites: L3, L5.
 111: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
 112: - NEG-10 a supervisor attempts an owner-only action; denied.
 113: 
 114: ### L11 â€” Administration
 115: - Prerequisites: L3, L5.
 116: - ACC-11 admin completes intake, customer communication and document control.
 117: - RUL-11 poor documentation lowers claim quality.
 118: 
 119: ### L12 â€” Estimator
 120: - Prerequisites: L3, L5.
 121: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
 122: 
 123: ### L13 â€” Temporary and surge worker
 124: - Prerequisites: L2, L3.
 125: - ACC-13 completes short onboarding and one simple authorised task.
 126: - NEG-13 attempts a task outside authority; refused.
 127: 
 128: ### L14 â€” Business growth, finances, succession and branches
 129: - Prerequisites: L5, L9.
 130: - ACC-14a capacity and branch expansion change only from earned capability and quality.
 131: - ACC-14b owner names a successor for a senior role; succession shown.
 132: - ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
 133: - RUL-14a spending alone changes no growth value.
 134: - RUL-14b business finances change only from decisions and claim outcomes.
 135: - NEG-14 a cosmetic upgrade with no capability milestone is refused.
 136: 
 137: ### L15 â€” Equipment and supplier bay
 138: - Prerequisites: L1.
 139: - ACC-15 supplier demo available.
 140: - RUL-15 buying a supplier item changes no earned value.
 141: 
 142: ### L16 â€” Events and Demo Day hall
 143: - Prerequisites: L8.
 144: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
 145: - RUL-16 each stage yields its stated value.
 146: 
 147: ### L17 â€” Claim loss set (12 scenarios Ã— 3 tiers)
 148: - Prerequisites: L2, L5.
 149: - ACC-17a 36 scenarios load from data validated against the authoring schema.
 150: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
 151: - RUL-17 a mastered scenario yields no repeat major points (farming test).
 152: 
 153: ### L18 â€” NRPG onboarding modules 1â€“12
 154: - Prerequisites: L1, L3. BLOCKED by D-onboarding for module numbering.
 155: - ACC-18a modules 1â€“12 completed in order.
 156: - ACC-18b each module records a learned state, never demonstrated.
 157: - ACC-18c art compliance check on this level's screens (quality-bar points 1â€“7).
 158: 
 159: ### L19 â€” NRPG onboarding modules 13â€“24, eligibility display
 160: - Prerequisites: L18; L24 (evidence verification). BLOCKED by D-onboarding and transitively by D-assessors and D-identity.
 161: - ACC-19a modules 13â€“24 completed.
 162: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
 163: - NEG-19 eligibility shown with fewer than all modules fails.
 164: - ACC-19c art compliance check on this level's screens.
 165: 
 166: ### L20 â€” Interlocking claim across roles
 167: - Prerequisites: L10, L11, L12, L13.
 168: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
 169: - RUL-20 a technician error creates a documentation consequence for the administrator.
 170: - ACC-20c asynchronous: progresses with no two roles online together.
 171: 
 172: ---
 173: 
 174: ## TIER C â€” Polish (L21â€“L22)
 175: 
 176: ### L21 â€” Art direction pass
 177: - Prerequisites (explicit list): L1â€“L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
 178: - ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1â€“L17 and L20.
 179: - MAT semantic audit on every mesh used in those levels.
 180: 
 181: ### L22 â€” Performance and presets
 182: - Prerequisites: L21.
 183: - PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
 184: 
 185: ---
 186: 
 187: ## TIER D â€” Blocked (L23â€“L24)
 188: 
 189: ### L23 â€” Identity and resume
 190: - Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
 191: - ACC-23a player signs in on one device; progress saved.
 192: - ACC-23b same player resumes on a second device; progress identical.
 193: - NEG-23a a second person cannot read the first person's progress.
 194: - NEG-23b a role change does not duplicate the person record.
 195: 
 196: ### L24 â€” Learning and community records
 197: - Prerequisites: L23; D-assessors (BLOCKED).
 198: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
 199: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
 200: - NEG-24a simulated activity alone cannot reach DEMONSTRATED.
 201: - NEG-24b an expired record shows as expired, never as current.
 202: - NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
 203: - ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
 204: 
 205: ---
 206: 
 207: ## Requirement crosswalk (Spec 03)
 208: 
 209: Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
 210: 
 211: | Spec 03 | Requirement | Level / test IDs | Status |
 212: |---|---|---|---|
 213: | 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
 214: | 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
 215: | 9.1B | Recruitment | L3 ACC-3d | covered |
 216: | 9.1B | Temporary labour | L13 ACC-13 | covered |
 217: | 9.1B | Succession | L14 ACC-14b | covered |
 218: | 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
 219: | 9.1B | Finances | L14 RUL-14b | covered |
 220: | 9.1B | Branches, performance | L14 ACC-14a | covered |
 221: | 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
 222: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
 223: | 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
 224: | 9.2 | Visual language | L21 ACC-21 | covered |
 225: | 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
 226: | 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
 227: | 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
 228: | 9.3D | Disaster Recovery centre | none | GAP |
 229: | 9.3E | Synthex Media district | none | GAP |
 230: | 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
 231: | 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
 232: | 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
 233: | 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
 234: | 9.3 | Navigation grammar | L6 ACC-6c | covered |
 235: | 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
 236: | 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
 237: | 9.4 | Trainer and mentor | L9 ACC-9b | covered |
 238: | 9.4 | Work placement, career entry | none | GAP (not approved) |
 239: | 9.4 | External training provider | none | deferred (decision 5) |
 240: | 9.4 | Creator and event participant | none | deferred (decision 5) |
 241: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
 242: | 9.5 | Owner path | L1, L3, L4, L5, L8, L18, L19 | covered |
 243: | 9.5 | Management, administration, estimator, temporary paths | L10, L11, L12, L13 | covered |
 244: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
 245: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
 246: | 9.6A | First session, owner | L8 ACC-8 | covered |
 247: | 9.6A | First session, technician | L2 ACC-2aâ€“2d | covered for the single claim |
 248: | 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
 249: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23aâ€“b | covered |
 250: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
 251: | 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
 252: | 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
 253: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
 254: | 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
 255: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
 256: | 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
 257: | 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
 258: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
 259: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
 260: | 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
 261: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
 262: | 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
 263: | 11 | Events, Demo Days | L16 ACC-16 | covered |
 264: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
 265: | 9A | Spatial and XR | none | deferred (decision 5) |
 266: 
 267: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
 268: 
 269: ## Founder ratification (gate G2 â€” structure only)
 270: - Ratify manifest v0.4 structure, including the transitive prerequisite rule and the explicit L21 list.
 271: - Approve or reject each GAP row listed above (not approved as deferrals).
 272: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
 273: 
 274: ## Scoped decisions (not part of ratification)
 275: - D-onboarding, D-assessors, D-identity: see top of this file.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$text = Get-Content -LiteralPath '"'docs/LEVEL_MANIFEST.md' -Encoding UTF8; "'$rows = @(); for ($i = 212; $i -lt 265; $i++) { $line = $text[$i]; if ($line -match '"'"'^'"\\|') { "'$cols = $line.Split('"'|'); "'$hasTest = $line -match '"'\\b(?:ACC|RUL|NEG)-\\d+'; "'$hasGap = $line -cmatch '"'\\bGAP\\b'; "'$rows += [pscustomobject]@{Line=($i+1);Spec=$cols[1].Trim();Requirement=$cols[2].Trim();TestID=$hasTest;GAP=$hasGap;Status=$cols[4].Trim()} } }; Write-Output "Crosswalk rows: $($rows.Count)"; Write-Output "Rows with test ID: $(@($rows | Where-Object TestID).Count)"; Write-Output "Rows with GAP: $(@($rows | Where-Object GAP).Count)"; Write-Output "Rows with neither test ID nor GAP: $(@($rows | Where-Object { -not $_.TestID -and -not $_.GAP }).Count)"; $rows | Where-Object { -not $_.TestID -and -not $_.GAP } | Format-Table -AutoSize; rg -n '"'v[0-9]|G[123]|ratif|defer|D-onboarding|D-assessors|D-identity|PRF|stall|frame time|L21|NEG-1' docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 310ms:
Crosswalk rows: 53
Rows with test ID: 42
Rows with GAP: 8
Rows with neither test ID nor GAP: 5

Line Spec Requirement                                            TestID   GAP Status               
---- ---- -----------                                            ------   --- ------               
 239 9.4  External training provider                              False False deferred (decision 5)
 240 9.4  Creator and event participant                           False False deferred (decision 5)
 242 9.5  Owner path                                              False False covered              
 243 9.5  Management, administration, estimator, temporary paths  False False covered              
 265 9A   Spatial and XR                                          False False deferred (decision 5)


docs/GOVERNANCE.md:1:# GOVERNANCE v1.1 — status and design (9 October)
docs/GOVERNANCE.md:11:- Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
docs/PLAN.md:1:# PLAN v1.4 — Restoration World (for round 3 review)
docs/PLAN.md:6:- G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
docs/PLAN.md:7:- G2 Manifest ratified: founder ratifies the manifest version in use (currently v0.4, pending).
docs/PLAN.md:8:- G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
docs/PLAN.md:11:- D-onboarding: onboarding count 24 vs 21. Blocks L18 and L19 only.
docs/PLAN.md:12:- D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
docs/PLAN.md:13:- D-identity: real identity model. Blocks L23 and L24 only.
docs/PLAN.md:21:- Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
docs/PLAN.md:24:Phase 1 — Global gates (G1, G2, G3)
docs/PLAN.md:25:- Founder approves enforcer and standing-loop versions (G1).
docs/PLAN.md:26:- Founder ratifies manifest (G2).
docs/PLAN.md:27:- Founder approves or rejects each deferral (G3).
docs/PLAN.md:30:Phase 2 — Repository and toolchain (requires G1 and G2)
docs/PLAN.md:32:- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
docs/PLAN.md:36:Phase 3 — Design and contracts (requires G2)
docs/PLAN.md:41:Phase 4 — Harness before any level (requires G2)
docs/PLAN.md:45:- Separate live performance benchmark with stall threshold stated in advance.
docs/PLAN.md:47:Phase 5 — Foundation assets (requires G2)
docs/PLAN.md:52:- Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
docs/PLAN.md:55:- Scoped decisions block only: D-onboarding (L18, L19), D-assessors (L24), D-identity (L23, L24).
docs/PLAN.md:61:Known open items: onboarding count; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
docs/LEVEL_MANIFEST.md:1:# LEVEL MANIFEST v0.4 — Restoration World (DRAFT, pending founder ratification)
docs/LEVEL_MANIFEST.md:3:Status: DRAFT. Supersedes v0.3. Not ratified. No level is DONE until the founder ratifies this version (gate G2).
docs/LEVEL_MANIFEST.md:12:Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
docs/LEVEL_MANIFEST.md:14:Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
docs/LEVEL_MANIFEST.md:15:- D-onboarding: onboarding count, 24 (founder's stated) vs 21 (Spec 03). Blocks L18, L19.
docs/LEVEL_MANIFEST.md:16:- D-assessors: named professional assessors. Blocks L24.
docs/LEVEL_MANIFEST.md:17:- D-identity: real identity model. Blocks L23, L24.
docs/LEVEL_MANIFEST.md:24:Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
docs/LEVEL_MANIFEST.md:37:- NEG-1 a profile with an address outside both Australia and New Zealand is refused.
docs/LEVEL_MANIFEST.md:112:- NEG-10 a supervisor attempts an owner-only action; denied.
docs/LEVEL_MANIFEST.md:126:- NEG-13 attempts a task outside authority; refused.
docs/LEVEL_MANIFEST.md:135:- NEG-14 a cosmetic upgrade with no capability milestone is refused.
docs/LEVEL_MANIFEST.md:154:- Prerequisites: L1, L3. BLOCKED by D-onboarding for module numbering.
docs/LEVEL_MANIFEST.md:160:- Prerequisites: L18; L24 (evidence verification). BLOCKED by D-onboarding and transitively by D-assessors and D-identity.
docs/LEVEL_MANIFEST.md:163:- NEG-19 eligibility shown with fewer than all modules fails.
docs/LEVEL_MANIFEST.md:174:## TIER C — Polish (L21–L22)
docs/LEVEL_MANIFEST.md:176:### L21 — Art direction pass
docs/LEVEL_MANIFEST.md:177:- Prerequisites (explicit list): L1–L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
docs/LEVEL_MANIFEST.md:182:- Prerequisites: L21.
docs/LEVEL_MANIFEST.md:183:- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
docs/LEVEL_MANIFEST.md:190:- Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
docs/LEVEL_MANIFEST.md:197:- Prerequisites: L23; D-assessors (BLOCKED).
docs/LEVEL_MANIFEST.md:209:Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
docs/LEVEL_MANIFEST.md:224:| 9.2 | Visual language | L21 ACC-21 | covered |
docs/LEVEL_MANIFEST.md:225:| 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
docs/LEVEL_MANIFEST.md:239:| 9.4 | External training provider | none | deferred (decision 5) |
docs/LEVEL_MANIFEST.md:240:| 9.4 | Creator and event participant | none | deferred (decision 5) |
docs/LEVEL_MANIFEST.md:244:| 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
docs/LEVEL_MANIFEST.md:255:| 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
docs/LEVEL_MANIFEST.md:258:| 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
docs/LEVEL_MANIFEST.md:265:| 9A | Spatial and XR | none | deferred (decision 5) |
docs/LEVEL_MANIFEST.md:267:Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
docs/LEVEL_MANIFEST.md:269:## Founder ratification (gate G2 — structure only)
docs/LEVEL_MANIFEST.md:270:- Ratify manifest v0.4 structure, including the transitive prerequisite rule and the explicit L21 list.
docs/LEVEL_MANIFEST.md:271:- Approve or reject each GAP row listed above (not approved as deferrals).
docs/LEVEL_MANIFEST.md:272:- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
docs/LEVEL_MANIFEST.md:274:## Scoped decisions (not part of ratification)
docs/LEVEL_MANIFEST.md:275:- D-onboarding, D-assessors, D-identity: see top of this file.
docs/BRIEF.md:1:# RESTORATION WORLD — BRIEF v1.3 (Godot 4.7 client, staged build)
docs/BRIEF.md:4:- Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
docs/BRIEF.md:7:  2. Founder Master Intent v1.2 (Google Drive).
docs/BRIEF.md:13:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md:16:1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
docs/BRIEF.md:18:3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
docs/BRIEF.md:20:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
docs/BRIEF.md:32:- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
docs/BRIEF.md:33:- Founder ratification of LEVEL_MANIFEST.md v0.4 structure (gate G2) and approval of listed GAP rows.
docs/BRIEF.md:52:- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.

codex
The crosswalk audit found 53 rows; five still have neither a test ID nor `GAP`. Two claim covered pathways using only level numbers, and three are approved deferrals. The other five round 3 fixes appear consistent within the documents.
codex
One ENGINEERING blocker remains: **crosswalk traceability is incomplete**, violating `docs/LEVEL_MANIFEST.md:209`.

Audited all **53 rows**: 48 have a test ID or `GAP`; five fail:

- **docs/LEVEL_MANIFEST.md:242, :243** — Owner and staff pathways claim coverage but list only levels. Add applicable test IDs or mark `GAP`.
- **docs/LEVEL_MANIFEST.md:239, :240, :265** — Approved deferrals contain neither test IDs nor `GAP`. Add `GAP` while preserving their approved-deferral status; no new founder decision is required.

The other five round 3 blockers are fixed:

| Check | Evidence |
|---|---|
| Scoped decisions separated from global ratification | LEVEL_MANIFEST.md:14, :274 |
| L21 prerequisites explicit | LEVEL_MANIFEST.md:177 |
| Manifest version and deferral statuses consistent | BRIEF.md:33; PLAN.md:7; LEVEL_MANIFEST.md:10, :12 |
| NEG-1 excludes addresses outside both Australia and New Zealand | LEVEL_MANIFEST.md:37 |
| PRF-22 bounds both metrics: average ≥60 fps, 1% low ≥45 fps | LEVEL_MANIFEST.md:183 |

No additional engineering blockers found. Open founder decisions are excluded from this verdict. Receipts were not read.

VERDICT: BLOCKED
tokens used
42,846
One ENGINEERING blocker remains: **crosswalk traceability is incomplete**, violating `docs/LEVEL_MANIFEST.md:209`.

Audited all **53 rows**: 48 have a test ID or `GAP`; five fail:

- **docs/LEVEL_MANIFEST.md:242, :243** — Owner and staff pathways claim coverage but list only levels. Add applicable test IDs or mark `GAP`.
- **docs/LEVEL_MANIFEST.md:239, :240, :265** — Approved deferrals contain neither test IDs nor `GAP`. Add `GAP` while preserving their approved-deferral status; no new founder decision is required.

The other five round 3 blockers are fixed:

| Check | Evidence |
|---|---|
| Scoped decisions separated from global ratification | LEVEL_MANIFEST.md:14, :274 |
| L21 prerequisites explicit | LEVEL_MANIFEST.md:177 |
| Manifest version and deferral statuses consistent | BRIEF.md:33; PLAN.md:7; LEVEL_MANIFEST.md:10, :12 |
| NEG-1 excludes addresses outside both Australia and New Zealand | LEVEL_MANIFEST.md:37 |
| PRF-22 bounds both metrics: average ≥60 fps, 1% low ≥45 fps | LEVEL_MANIFEST.md:183 |

No additional engineering blockers found. Open founder decisions are excluded from this verdict. Receipts were not read.

VERDICT: BLOCKED
