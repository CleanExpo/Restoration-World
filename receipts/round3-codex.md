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
session id: 01a11ffe-ca47-74a3-a394-3cbb565bc583
--------
user
Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. This is round 3. Do NOT read the receipts folder. Check that round 2 engineering blockers are fixed: global gates separated from scoped decisions; prerequisites declared for every level (including L19 and L21); L23 and L24 have named acceptance and negative tests; the Spec 03 crosswalk maps each requirement to a level test or GAP; wording errors are gone. Founder-decision items are expected to remain open and must be listed separately, not counted as engineering blockers. List remaining ENGINEERING blocking findings with file and line. End with exactly one final line: VERDICT: BLOCKED or VERDICT: CLEARED FOR PHASE 0-2 WORK.
codex
I’ll check the four documents against the round 2 blockers, keep founder decisions separate, and avoid the receipts folder.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 259ms:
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'AGENTS.md'; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 313ms:
Get-Content : Cannot find path 'AGENTS.md' because it does not exist.
At line:2 char:1
+ Get-Content -LiteralPath 'AGENTS.md'; git status --short
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : ObjectNotFound: (AGENTS.md:String) [Get-Content], ItemNotFoundException
    + FullyQualifiedErrorId : PathNotFound,Microsoft.PowerShell.Commands.GetContentCommand
 
fatal: not a git repository (or any of the parent directories): .git

codex
I’m using the code-review skill for this document review, with a separate read-only check of the crosswalk and level tests.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$reviewFiles = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$reviewFile in $reviewFiles) { Write-Output "FILE: $reviewFile"; $reviewLine = 0; Get-Content -LiteralPath $reviewFile | ForEach-Object { $reviewLine++; '"'{0,5}: {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 282ms:
FILE: docs/BRIEF.md
    1: # RESTORATION WORLD â€” BRIEF v1.2 (Godot 4.7 client, staged build)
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
   20: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred pending founder sign-off.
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
   33: - Founder ratification of LEVEL_MANIFEST.md v0.2 and the listed deferrals.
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
FILE: docs/PLAN.md
    1: # PLAN v1.3 â€” Restoration World (for round 3 review)
    2: 
    3: ## Two kinds of gate (consistent with BRIEF)
    4: 
    5: GLOBAL GATES (block all protected actions and all levels):
    6: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
    7: - G2 Manifest ratified: founder ratifies the manifest version in use (currently v0.3, pending).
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
FILE: docs/LEVEL_MANIFEST.md
    1: # LEVEL MANIFEST v0.3 â€” Restoration World (DRAFT, pending founder ratification)
    2: 
    3: Status: DRAFT. Supersedes v0.2. Not ratified. No level can be DONE until the founder ratifies this version.
    4: 
    5: Scope, from founder decisions of 9 October:
    6: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
    7: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
    8: - NRPG onboarding count: 24 as the founder stated. Spec 03 says 21. UNRESOLVED. L18â€“L19 are blocked on this until reconciled.
    9: - Build ahead of the Founder Master's order, playable slice only (L1â€“L8), fictional data.
   10: - Local test identity only. L23â€“L24 blocked on the real identity ruling.
   11: 
   12: Deferrals â€” approved by founder: external training provider (9.5), creator and event participant roles (9.4), scenario publishing governance (9.15 beyond validation), XR and spatial (9A).
   13: Deferrals â€” NOT YET APPROVED (listed as GAP, not deferred): referral and plumbing partner (9.5); experienced or returning professional (9.5); work-placement and career-entry (9.4, 9.5); restoration disciplines beyond water and drying (9.1C); districts beyond Home Base, Queensland map, and NRPG Headquarters (9.3Bâ€“9.3E).
   14: 
   15: Rules:
   16: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
   17: - A level declares its prerequisites. A prerequisite that is BLOCKED, not DONE, makes the level BLOCKED.
   18: - A level that depends on another level's evidence checks declares that dependency explicitly.
   19: 
   20: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
   21: 
   22: ---
   23: 
   24: ## TIER A â€” Owner-first vertical slice (L1â€“L8)
   25: 
   26: ### L1 â€” Business profile and home base
   27: - Prerequisites: none.
   28: - ACC-1a owner creates a fictional business profile: Australian address, AUD, local time.
   29: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
   30: - ACC-1c owner camera: wide shot tilting to the building.
   31: - ACC-1d HUD: six-item top nav and four-stat header.
   32: - RUL-1 home base state comes from the service.
   33: - NEG-1 creating a profile with a non-Australian or non-New Zealand address is refused.
   34: 
   35: ### L2 â€” Technician claim: loop proof
   36: - Prerequisites: L1.
   37: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
   38: - ACC-2b moisture zones and drying progress visible on film.
   39: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
   40: - ACC-2d chosen option changes state; consequence visible.
   41: - RUL-2 effects computed by the service only.
   42: - NEG-2 client attempts to change an effect value; the service rejects it.
   43: 
   44: ### L3 â€” Workforce setup and roles
   45: - Prerequisites: L1.
   46: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
   47: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
   48: - ACC-3c each role sees and performs only its permitted actions.
   49: - RUL-3a a role change keeps earned progression.
   50: - NEG-3a a role attempts an action outside its permissions; the action is denied with a reason and an audit entry.
   51: - NEG-3b a role attempts to read another role's restricted information; access denied.
   52: 
   53: ### L4 â€” Baseline capability and first resource decision
   54: - Prerequisites: L3.
   55: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
   56: - ACC-4b owner makes one resource or training decision; consequence visible.
   57: - ACC-4c non-game dashboard shows the same baseline and decision, with identical outcomes (RUL-4 parity).
   58: - NEG-4 a simulated value is shown without its simulation label; the check fails.
   59: 
   60: ### L5 â€” Claim management
   61: - Prerequisites: L2, L3.
   62: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
   63: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5).
   64: - ACC-5c claim progresses with no two roles online at once.
   65: 
   66: ### L6 â€” Regional map, Queensland
   67: - Prerequisites: L1.
   68: - ACC-6a map zooms Australia â†’ Queensland.
   69: - ACC-6b claim cluster shows as an operational marker from service state.
   70: - NEG-6 a decorative-only region with no operational data is flagged.
   71: 
   72: ### L7 â€” Mission Control twin
   73: - Prerequisites: L3, L4.
   74: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
   75: - ACC-7b simulated values labelled "simulation".
   76: - ACC-7c Mission Control World tab reads the same state (parity).
   77: - NEG-7 a value without provenance fails.
   78: 
   79: ### L8 â€” Business coaching: first session
   80: - Prerequisites: L1â€“L5.
   81: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
   82: - RUL-8a no registration wall before the world is visible.
   83: - NEG-8 a streak loss, timer or purchase-to-progress appears in the flow; the check fails.
   84: 
   85: ---
   86: 
   87: ## TIER B â€” Staff pathways, coaching depth, onboarding, content (L9â€“L20)
   88: 
   89: ### L9 â€” Team development
   90: - Prerequisites: L3, L4.
   91: - ACC-9 owner assigns training and mentoring; workload and fatigue shown.
   92: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
   93: 
   94: ### L10 â€” Management and operations
   95: - Prerequisites: L3, L5.
   96: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each action permitted by role.
   97: - NEG-10 a supervisor attempts an action reserved for the owner; denied.
   98: 
   99: ### L11 â€” Administration
  100: - Prerequisites: L3, L5.
  101: - ACC-11 admin completes intake, customer communication and document control.
  102: - RUL-11 poor documentation lowers claim quality.
  103: 
  104: ### L12 â€” Estimator
  105: - Prerequisites: L3, L5.
  106: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
  107: 
  108: ### L13 â€” Temporary and surge worker
  109: - Prerequisites: L2, L3.
  110: - ACC-13 completes short onboarding and one simple authorised task.
  111: - NEG-13 attempts a task outside authority; refused.
  112: 
  113: ### L14 â€” Business growth and branches
  114: - Prerequisites: L5, L9.
  115: - ACC-14 capacity and branch expansion change only from earned capability and quality.
  116: - RUL-14 spending alone changes no growth value.
  117: 
  118: ### L15 â€” Equipment and supplier bay
  119: - Prerequisites: L1.
  120: - ACC-15 supplier demo available.
  121: - RUL-15 buying a supplier item changes no earned value.
  122: 
  123: ### L16 â€” Events and Demo Day hall
  124: - Prerequisites: L8.
  125: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
  126: - RUL-16 each stage yields its stated value.
  127: 
  128: ### L17 â€” Claim loss set (12 scenarios Ã— 3 tiers)
  129: - Prerequisites: L2, L5.
  130: - ACC-17a 36 scenarios load from data validated against the authoring schema.
  131: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
  132: - RUL-17 a mastered scenario yields no repeat major points (farming test).
  133: 
  134: ### L18 â€” NRPG onboarding modules 1â€“12
  135: - Prerequisites: L1, L3. BLOCKED on onboarding count reconciliation for module numbering.
  136: - ACC-18 modules 1â€“12 completed in order; each records a learned state, never demonstrated.
  137: 
  138: ### L19 â€” NRPG onboarding modules 13â€“24, eligibility display
  139: - Prerequisites: L18, L24 (evidence verification). BLOCKED on onboarding count and L24.
  140: - ACC-19 modules 13â€“24 completed; NRPG eligibility is shown only when all modules and the evidence rules are met.
  141: - NEG-19 eligibility shown with fewer than all modules; the check fails.
  142: 
  143: ### L20 â€” Interlocking claim across roles
  144: - Prerequisites: L10, L11, L12, L13.
  145: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
  146: - RUL-20 a technician error creates a documentation consequence for the administrator.
  147: - ACC-20c asynchronous: progresses with no two roles online together.
  148: 
  149: ---
  150: 
  151: ## TIER C â€” Polish (L21â€“L22)
  152: 
  153: ### L21 â€” Art direction pass
  154: - Prerequisites: L1â€“L20, each DONE or explicitly listed as not in this build. A level BLOCKED or deferred is NOT silently excluded; the list is fixed in this manifest.
  155:   - Required DONE: L1â€“L17, L20.
  156:   - Required DONE once unblocked: L18, L19.
  157:   - Not required: L23, L24 (blocked).
  158: - ACC-21 all eight quality-bar points pass on the reviewer's frames.
  159: - MAT semantic audit on every mesh.
  160: 
  161: ### L22 â€” Performance and presets
  162: - Prerequisites: L21.
  163: - PRF-22 live benchmark at 1080p medium: average at or above 60 fps AND 1% low frame time, warm-up and fixed duration, stall threshold stated before measuring.
  164: 
  165: ---
  166: 
  167: ## TIER D â€” Blocked (L23â€“L24)
  168: 
  169: ### L23 â€” Identity and resume
  170: - Prerequisites: real identity ruling (BLOCKED). Local test identity only until then.
  171: - ACC-23a player signs in on one device; progress saved.
  172: - ACC-23b same player resumes on a second device; progress identical.
  173: - NEG-23a a second person cannot read the first person's progress.
  174: - NEG-23b a role change does not duplicate the person record.
  175: - Covers: 9.4 role stacking (full), 9.8 cross-device resume.
  176: 
  177: ### L24 â€” Learning and community records
  178: - Prerequisites: L23, professional evidence assessors named (BLOCKED).
  179: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off; recorded with assessor identity.
  180: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
  181: - NEG-24a simulated activity alone cannot reach DEMONSTRATED; the check fails if it does.
  182: - NEG-24b an expired record shows as expired, never as current.
  183: - ACC-24c community post can be reported and moderated; a post with a removed flag is hidden from non-moderators.
  184: - Covers: 9.12 verification, 11 community and moderation.
  185: 
  186: ---
  187: 
  188: ## Requirement crosswalk (Spec 03)
  189: 
  190: Each row names the level and test. Anything without a test is GAP.
  191: 
  192: | Spec 03 | Requirement | Level / test | Status |
  193: |---|---|---|---|
  194: | 9.1A | Consequence model | L2 ACC-2d, RUL-2 | covered |
  195: | 9.1B | Staff, roster, training, mentoring | L3, L9 | covered |
  196: | 9.1B | Recruitment, temporary labour | L13 | partial: temporary only |
  197: | 9.1B | Succession, team culture, branches | L14 | partial: branches only |
  198: | 9.1C | Water and structural drying | L2, L3 (equipment) | covered |
  199: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
  200: | 9.2 | Canonical 3D world, one state many renderers | L7 ACC-7c, L1 RUL-1 | covered |
  201: | 9.3A | Home base evolution | L1, L14 | partial |
  202: | 9.3B | CARSI Campus district | none | GAP (CARSI owns) |
  203: | 9.3C | NRPG Headquarters district | L19 (eligibility) | partial |
  204: | 9.3D | Disaster Recovery centre | none | GAP |
  205: | 9.3E | Synthex Media district | none | GAP |
  206: | 9.3F | Equipment and supplier district | L15 | covered |
  207: | 9.3G | Event and Demo Day district | L16 | covered |
  208: | 9.3H | Claim sites | L2, L17 | covered |
  209: | 9.3I | Regional map | L6 | covered |
  210: | 9.4 | Owner, management, admin, estimator, senior tech, tech, temp | L3, L10, L11, L12, L13 | covered for those roles |
  211: | 9.4 | New technician | L2 | partial |
  212: | 9.4 | Work-placement, external provider, trainer, creator | L9 (trainer); others none | GAP except trainer; external and creator deferred |
  213: | 9.4 | Role stacking, switching | L3 ACC-3b, L23 | covered |
  214: | 9.5 | Owner path | L1, L3, L4, L5, L8, L18, L19 | covered |
  215: | 9.5 | Management, admin, estimator, temporary paths | L10, L11, L12, L13 | covered |
  216: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved as deferred) |
  217: | 9.6 | Interlocking claim | L20 | covered |
  218: | 9.6A | First session, owner | L8 | covered |
  219: | 9.6A | First session, technician | L2 | partial |
  220: | 9.7 | Business fairness | L5 RUL-5 | covered |
  221: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 | covered |
  222: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
  223: | 9.9 | Consequence and trade-offs | L2, L3 | partial: unsafe-shortcut limit not tested |
  224: | 9.9 | Unsafe shortcut boundary | none | GAP |
  225: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
  226: | 9.11 | Accessibility and non-game mode | L4 ACC-4c | partial: text and dashboard only |
  227: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a | covered once assessors named |
  228: | 9.13 | Business digital twin | L7 | covered |
  229: | 9.14 | Hub and instance | L1, L2 | partial |
  230: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred |
  231: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
  232: | 10.2 | Four separate progression values | L4 NEG-4, L7 | partial: separation test missing |
  233: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
  234: | 10.4 | Claim quality scoring | L5, L11 | covered |
  235: | 11 | Events, Demo Days | L16 | covered |
  236: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
  237: | 9A | Spatial and XR | none | deferred (founder approved) |
  238: 
  239: GAP and partial rows need either a test or a founder-approved deferral before the manifest can be ratified.
  240: 
  241: ## Founder ratification required
  242: - Ratify v0.3 structure.
  243: - Approve or reject each deferral marked "not approved" above.
  244: - Resolve the onboarding count (24 vs 21).
  245: - Name assessors (L24).
FILE: docs/GOVERNANCE.md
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

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$reviewFiles = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$reviewFile in $reviewFiles) { Write-Output "FILE: $reviewFile"; $reviewLine = 0; Get-Content -Encoding UTF8 -LiteralPath $reviewFile | ForEach-Object { $reviewLine++; '"'{0,5}: {1}' -f "'$reviewLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 262ms:
FILE: docs/BRIEF.md
    1: # RESTORATION WORLD — BRIEF v1.2 (Godot 4.7 client, staged build)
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
   19: 4. Level manifest: levels 1–22 structure approved; exact checks written before each level is built.
   20: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred pending founder sign-off.
   21: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
   22: 7. Engine: Godot 4.7.
   23: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
   24: 9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
   25: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
   26: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
   27: 12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
   28: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
   29: 
   30: ## OPEN (blocking)
   31: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
   32: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
   33: - Founder ratification of LEVEL_MANIFEST.md v0.2 and the listed deferrals.
   34: - Onboarding count (decision 12).
   35: 
   36: ## ROUND 0 / ROUND 1 / ROUND 2 — CROSS-VENDOR REVIEW GATE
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
   62: - Ladder: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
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
   81: 3. Identity: levels 23–24 wait for the identity ruling.
   82: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
   83: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
   84: 6. A blocking review finding not cleared in three rounds.
   85: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
FILE: docs/PLAN.md
    1: # PLAN v1.3 — Restoration World (for round 3 review)
    2: 
    3: ## Two kinds of gate (consistent with BRIEF)
    4: 
    5: GLOBAL GATES (block all protected actions and all levels):
    6: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
    7: - G2 Manifest ratified: founder ratifies the manifest version in use (currently v0.3, pending).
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
   19: Phase 0 — Local preparation (allowed now)
   20: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
   21: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
   22: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
   23: 
   24: Phase 1 — Global gates (G1, G2, G3)
   25: - Founder approves enforcer and standing-loop versions (G1).
   26: - Founder ratifies manifest (G2).
   27: - Founder approves or rejects each deferral (G3).
   28: - Protected actions remain blocked until all three are closed.
   29: 
   30: Phase 2 — Repository and toolchain (requires G1 and G2)
   31: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
   32: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
   33: - Pin versions in receipts/toolchain.md.
   34: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
   35: 
   36: Phase 3 — Design and contracts (requires G2)
   37: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
   38: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
   39: - Shared JSON schema; generated GDScript types.
   40: 
   41: Phase 4 — Harness before any level (requires G2)
   42: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
   43: - Isolated test service for fixtures; server-side checks for normal commands.
   44: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
   45: - Separate live performance benchmark with stall threshold stated in advance.
   46: 
   47: Phase 5 — Foundation assets (requires G2)
   48: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
   49: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
   50: 
   51: Phase 6 — Levels (per manifest order, prerequisites enforced)
   52: - Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
   53: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
   54: - Before each level is built: exact checks written and shown to the founder.
   55: - Scoped decisions block only: D-onboarding (L18, L19), D-assessors (L24), D-identity (L23, L24).
   56: 
   57: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
   58: 
   59: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
   60: 
   61: Known open items: onboarding count; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
FILE: docs/LEVEL_MANIFEST.md
    1: # LEVEL MANIFEST v0.3 — Restoration World (DRAFT, pending founder ratification)
    2: 
    3: Status: DRAFT. Supersedes v0.2. Not ratified. No level can be DONE until the founder ratifies this version.
    4: 
    5: Scope, from founder decisions of 9 October:
    6: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
    7: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
    8: - NRPG onboarding count: 24 as the founder stated. Spec 03 says 21. UNRESOLVED. L18–L19 are blocked on this until reconciled.
    9: - Build ahead of the Founder Master's order, playable slice only (L1–L8), fictional data.
   10: - Local test identity only. L23–L24 blocked on the real identity ruling.
   11: 
   12: Deferrals — approved by founder: external training provider (9.5), creator and event participant roles (9.4), scenario publishing governance (9.15 beyond validation), XR and spatial (9A).
   13: Deferrals — NOT YET APPROVED (listed as GAP, not deferred): referral and plumbing partner (9.5); experienced or returning professional (9.5); work-placement and career-entry (9.4, 9.5); restoration disciplines beyond water and drying (9.1C); districts beyond Home Base, Queensland map, and NRPG Headquarters (9.3B–9.3E).
   14: 
   15: Rules:
   16: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
   17: - A level declares its prerequisites. A prerequisite that is BLOCKED, not DONE, makes the level BLOCKED.
   18: - A level that depends on another level's evidence checks declares that dependency explicitly.
   19: 
   20: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
   21: 
   22: ---
   23: 
   24: ## TIER A — Owner-first vertical slice (L1–L8)
   25: 
   26: ### L1 — Business profile and home base
   27: - Prerequisites: none.
   28: - ACC-1a owner creates a fictional business profile: Australian address, AUD, local time.
   29: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
   30: - ACC-1c owner camera: wide shot tilting to the building.
   31: - ACC-1d HUD: six-item top nav and four-stat header.
   32: - RUL-1 home base state comes from the service.
   33: - NEG-1 creating a profile with a non-Australian or non-New Zealand address is refused.
   34: 
   35: ### L2 — Technician claim: loop proof
   36: - Prerequisites: L1.
   37: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
   38: - ACC-2b moisture zones and drying progress visible on film.
   39: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
   40: - ACC-2d chosen option changes state; consequence visible.
   41: - RUL-2 effects computed by the service only.
   42: - NEG-2 client attempts to change an effect value; the service rejects it.
   43: 
   44: ### L3 — Workforce setup and roles
   45: - Prerequisites: L1.
   46: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
   47: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
   48: - ACC-3c each role sees and performs only its permitted actions.
   49: - RUL-3a a role change keeps earned progression.
   50: - NEG-3a a role attempts an action outside its permissions; the action is denied with a reason and an audit entry.
   51: - NEG-3b a role attempts to read another role's restricted information; access denied.
   52: 
   53: ### L4 — Baseline capability and first resource decision
   54: - Prerequisites: L3.
   55: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
   56: - ACC-4b owner makes one resource or training decision; consequence visible.
   57: - ACC-4c non-game dashboard shows the same baseline and decision, with identical outcomes (RUL-4 parity).
   58: - NEG-4 a simulated value is shown without its simulation label; the check fails.
   59: 
   60: ### L5 — Claim management
   61: - Prerequisites: L2, L3.
   62: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
   63: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5).
   64: - ACC-5c claim progresses with no two roles online at once.
   65: 
   66: ### L6 — Regional map, Queensland
   67: - Prerequisites: L1.
   68: - ACC-6a map zooms Australia → Queensland.
   69: - ACC-6b claim cluster shows as an operational marker from service state.
   70: - NEG-6 a decorative-only region with no operational data is flagged.
   71: 
   72: ### L7 — Mission Control twin
   73: - Prerequisites: L3, L4.
   74: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
   75: - ACC-7b simulated values labelled "simulation".
   76: - ACC-7c Mission Control World tab reads the same state (parity).
   77: - NEG-7 a value without provenance fails.
   78: 
   79: ### L8 — Business coaching: first session
   80: - Prerequisites: L1–L5.
   81: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
   82: - RUL-8a no registration wall before the world is visible.
   83: - NEG-8 a streak loss, timer or purchase-to-progress appears in the flow; the check fails.
   84: 
   85: ---
   86: 
   87: ## TIER B — Staff pathways, coaching depth, onboarding, content (L9–L20)
   88: 
   89: ### L9 — Team development
   90: - Prerequisites: L3, L4.
   91: - ACC-9 owner assigns training and mentoring; workload and fatigue shown.
   92: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
   93: 
   94: ### L10 — Management and operations
   95: - Prerequisites: L3, L5.
   96: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each action permitted by role.
   97: - NEG-10 a supervisor attempts an action reserved for the owner; denied.
   98: 
   99: ### L11 — Administration
  100: - Prerequisites: L3, L5.
  101: - ACC-11 admin completes intake, customer communication and document control.
  102: - RUL-11 poor documentation lowers claim quality.
  103: 
  104: ### L12 — Estimator
  105: - Prerequisites: L3, L5.
  106: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
  107: 
  108: ### L13 — Temporary and surge worker
  109: - Prerequisites: L2, L3.
  110: - ACC-13 completes short onboarding and one simple authorised task.
  111: - NEG-13 attempts a task outside authority; refused.
  112: 
  113: ### L14 — Business growth and branches
  114: - Prerequisites: L5, L9.
  115: - ACC-14 capacity and branch expansion change only from earned capability and quality.
  116: - RUL-14 spending alone changes no growth value.
  117: 
  118: ### L15 — Equipment and supplier bay
  119: - Prerequisites: L1.
  120: - ACC-15 supplier demo available.
  121: - RUL-15 buying a supplier item changes no earned value.
  122: 
  123: ### L16 — Events and Demo Day hall
  124: - Prerequisites: L8.
  125: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
  126: - RUL-16 each stage yields its stated value.
  127: 
  128: ### L17 — Claim loss set (12 scenarios × 3 tiers)
  129: - Prerequisites: L2, L5.
  130: - ACC-17a 36 scenarios load from data validated against the authoring schema.
  131: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
  132: - RUL-17 a mastered scenario yields no repeat major points (farming test).
  133: 
  134: ### L18 — NRPG onboarding modules 1–12
  135: - Prerequisites: L1, L3. BLOCKED on onboarding count reconciliation for module numbering.
  136: - ACC-18 modules 1–12 completed in order; each records a learned state, never demonstrated.
  137: 
  138: ### L19 — NRPG onboarding modules 13–24, eligibility display
  139: - Prerequisites: L18, L24 (evidence verification). BLOCKED on onboarding count and L24.
  140: - ACC-19 modules 13–24 completed; NRPG eligibility is shown only when all modules and the evidence rules are met.
  141: - NEG-19 eligibility shown with fewer than all modules; the check fails.
  142: 
  143: ### L20 — Interlocking claim across roles
  144: - Prerequisites: L10, L11, L12, L13.
  145: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
  146: - RUL-20 a technician error creates a documentation consequence for the administrator.
  147: - ACC-20c asynchronous: progresses with no two roles online together.
  148: 
  149: ---
  150: 
  151: ## TIER C — Polish (L21–L22)
  152: 
  153: ### L21 — Art direction pass
  154: - Prerequisites: L1–L20, each DONE or explicitly listed as not in this build. A level BLOCKED or deferred is NOT silently excluded; the list is fixed in this manifest.
  155:   - Required DONE: L1–L17, L20.
  156:   - Required DONE once unblocked: L18, L19.
  157:   - Not required: L23, L24 (blocked).
  158: - ACC-21 all eight quality-bar points pass on the reviewer's frames.
  159: - MAT semantic audit on every mesh.
  160: 
  161: ### L22 — Performance and presets
  162: - Prerequisites: L21.
  163: - PRF-22 live benchmark at 1080p medium: average at or above 60 fps AND 1% low frame time, warm-up and fixed duration, stall threshold stated before measuring.
  164: 
  165: ---
  166: 
  167: ## TIER D — Blocked (L23–L24)
  168: 
  169: ### L23 — Identity and resume
  170: - Prerequisites: real identity ruling (BLOCKED). Local test identity only until then.
  171: - ACC-23a player signs in on one device; progress saved.
  172: - ACC-23b same player resumes on a second device; progress identical.
  173: - NEG-23a a second person cannot read the first person's progress.
  174: - NEG-23b a role change does not duplicate the person record.
  175: - Covers: 9.4 role stacking (full), 9.8 cross-device resume.
  176: 
  177: ### L24 — Learning and community records
  178: - Prerequisites: L23, professional evidence assessors named (BLOCKED).
  179: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off; recorded with assessor identity.
  180: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
  181: - NEG-24a simulated activity alone cannot reach DEMONSTRATED; the check fails if it does.
  182: - NEG-24b an expired record shows as expired, never as current.
  183: - ACC-24c community post can be reported and moderated; a post with a removed flag is hidden from non-moderators.
  184: - Covers: 9.12 verification, 11 community and moderation.
  185: 
  186: ---
  187: 
  188: ## Requirement crosswalk (Spec 03)
  189: 
  190: Each row names the level and test. Anything without a test is GAP.
  191: 
  192: | Spec 03 | Requirement | Level / test | Status |
  193: |---|---|---|---|
  194: | 9.1A | Consequence model | L2 ACC-2d, RUL-2 | covered |
  195: | 9.1B | Staff, roster, training, mentoring | L3, L9 | covered |
  196: | 9.1B | Recruitment, temporary labour | L13 | partial: temporary only |
  197: | 9.1B | Succession, team culture, branches | L14 | partial: branches only |
  198: | 9.1C | Water and structural drying | L2, L3 (equipment) | covered |
  199: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
  200: | 9.2 | Canonical 3D world, one state many renderers | L7 ACC-7c, L1 RUL-1 | covered |
  201: | 9.3A | Home base evolution | L1, L14 | partial |
  202: | 9.3B | CARSI Campus district | none | GAP (CARSI owns) |
  203: | 9.3C | NRPG Headquarters district | L19 (eligibility) | partial |
  204: | 9.3D | Disaster Recovery centre | none | GAP |
  205: | 9.3E | Synthex Media district | none | GAP |
  206: | 9.3F | Equipment and supplier district | L15 | covered |
  207: | 9.3G | Event and Demo Day district | L16 | covered |
  208: | 9.3H | Claim sites | L2, L17 | covered |
  209: | 9.3I | Regional map | L6 | covered |
  210: | 9.4 | Owner, management, admin, estimator, senior tech, tech, temp | L3, L10, L11, L12, L13 | covered for those roles |
  211: | 9.4 | New technician | L2 | partial |
  212: | 9.4 | Work-placement, external provider, trainer, creator | L9 (trainer); others none | GAP except trainer; external and creator deferred |
  213: | 9.4 | Role stacking, switching | L3 ACC-3b, L23 | covered |
  214: | 9.5 | Owner path | L1, L3, L4, L5, L8, L18, L19 | covered |
  215: | 9.5 | Management, admin, estimator, temporary paths | L10, L11, L12, L13 | covered |
  216: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved as deferred) |
  217: | 9.6 | Interlocking claim | L20 | covered |
  218: | 9.6A | First session, owner | L8 | covered |
  219: | 9.6A | First session, technician | L2 | partial |
  220: | 9.7 | Business fairness | L5 RUL-5 | covered |
  221: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 | covered |
  222: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
  223: | 9.9 | Consequence and trade-offs | L2, L3 | partial: unsafe-shortcut limit not tested |
  224: | 9.9 | Unsafe shortcut boundary | none | GAP |
  225: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
  226: | 9.11 | Accessibility and non-game mode | L4 ACC-4c | partial: text and dashboard only |
  227: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a | covered once assessors named |
  228: | 9.13 | Business digital twin | L7 | covered |
  229: | 9.14 | Hub and instance | L1, L2 | partial |
  230: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred |
  231: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
  232: | 10.2 | Four separate progression values | L4 NEG-4, L7 | partial: separation test missing |
  233: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
  234: | 10.4 | Claim quality scoring | L5, L11 | covered |
  235: | 11 | Events, Demo Days | L16 | covered |
  236: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
  237: | 9A | Spatial and XR | none | deferred (founder approved) |
  238: 
  239: GAP and partial rows need either a test or a founder-approved deferral before the manifest can be ratified.
  240: 
  241: ## Founder ratification required
  242: - Ratify v0.3 structure.
  243: - Approve or reject each deferral marked "not approved" above.
  244: - Resolve the onboarding count (24 vs 21).
  245: - Name assessors (L24).
FILE: docs/GOVERNANCE.md
    1: # GOVERNANCE v1.1 — status and design (9 October)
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

codex
Every level now has a prerequisite declaration, and L23/L24 have named acceptance and negative tests. Remaining issues include crosswalk rows without test IDs, scoped decisions reappearing under global manifest ratification, and ambiguous L21 dependencies. I’m checking the exact lines and separating those contract defects from pending founder choices.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$manifestLines = Get-Content -Encoding UTF8 -LiteralPath '"'docs/LEVEL_MANIFEST.md'; "'$levelHeadings = @($manifestLines | Where-Object { $_ -match '"'"'^### L'"\\d+ ' }); "'$prereqLines = @($manifestLines | Where-Object { $_ -match '"'"'^- Prerequisites:'"' }); Write-Output \"Level headings: "'$($levelHeadings.Count); prerequisite declarations: $($prereqLines.Count)"; $manifestLineNumber = 0; foreach ($manifestLine in $manifestLines) { $manifestLineNumber++; if ($manifestLine -match '"'"'^'"\\| (9|10|11)' -and "'$manifestLine -notmatch '"'\\b(ACC|RUL|NEG)-\\d' -and "'$manifestLine -notmatch '"'GAP|deferred') { Write-Output ('{0}: {1}' -f "'$manifestLineNumber, $manifestLine) } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 247ms:
Level headings: 24; prerequisite declarations: 24
195: | 9.1B | Staff, roster, training, mentoring | L3, L9 | covered |
196: | 9.1B | Recruitment, temporary labour | L13 | partial: temporary only |
197: | 9.1B | Succession, team culture, branches | L14 | partial: branches only |
198: | 9.1C | Water and structural drying | L2, L3 (equipment) | covered |
201: | 9.3A | Home base evolution | L1, L14 | partial |
203: | 9.3C | NRPG Headquarters district | L19 (eligibility) | partial |
206: | 9.3F | Equipment and supplier district | L15 | covered |
207: | 9.3G | Event and Demo Day district | L16 | covered |
208: | 9.3H | Claim sites | L2, L17 | covered |
209: | 9.3I | Regional map | L6 | covered |
210: | 9.4 | Owner, management, admin, estimator, senior tech, tech, temp | L3, L10, L11, L12, L13 | covered for those roles |
211: | 9.4 | New technician | L2 | partial |
214: | 9.5 | Owner path | L1, L3, L4, L5, L8, L18, L19 | covered |
215: | 9.5 | Management, admin, estimator, temporary paths | L10, L11, L12, L13 | covered |
217: | 9.6 | Interlocking claim | L20 | covered |
218: | 9.6A | First session, owner | L8 | covered |
219: | 9.6A | First session, technician | L2 | partial |
223: | 9.9 | Consequence and trade-offs | L2, L3 | partial: unsafe-shortcut limit not tested |
228: | 9.13 | Business digital twin | L7 | covered |
229: | 9.14 | Hub and instance | L1, L2 | partial |
234: | 10.4 | Claim quality scoring | L5, L11 | covered |
235: | 11 | Events, Demo Days | L16 | covered |

codex
Engineering blockers remain. All 24 levels now declare prerequisites, L19 explicitly depends on L24, and L23/L24 have named acceptance and negative tests. Reviewed only the four requested documents; the receipts folder was not read.

1. **Scoped decisions still feed a global gate.** [LEVEL_MANIFEST.md:241](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:241>) lists onboarding reconciliation and assessor naming under “Founder ratification required,” while [PLAN.md:7](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:7>) makes ratification global. Separate structure ratification from those scoped decisions. Also reconcile G3’s “GAP” scope at PLAN:8 with the manifest’s requirement to resolve both GAP and partial rows at line 239.

2. **L21’s prerequisite contract remains ambiguous.** [LEVEL_MANIFEST.md:154](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:154>) requires L1–L20 DONE or explicitly excluded, but L18/L19 are merely “Required DONE once unblocked.” Neither appears in the exclusion list. Declare whether they block this build or are explicitly excluded. If required, their transitive L24 dependency remains required too.

3. **The crosswalk still fails the named-test-or-GAP requirement.** [LEVEL_MANIFEST.md:195](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:195>) and 21 other rows provide level references without test IDs or GAP/deferred status. Partial rows also leave individual requirements unaccounted for: recruitment, succession and team culture need separate mappings. Coverage is overstated at line 212: L9 tests owner-assigned training, not trainer-role actions. At line 227, professional-evidence coverage omits the revocation required by BRIEF:21. Add supporting tests or explicit GAP entries.

4. **Authority records disagree.** [BRIEF.md:33](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:33>) requests ratification of v0.2, while PLAN and the manifest require v0.3. BRIEF:20 also records external-provider, creator, publishing and XR deferrals as pending sign-off, whereas [LEVEL_MANIFEST.md:12](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:12>) calls them approved. Align the recorded version and approval status; the reviewer cannot infer founder approval.

5. **NEG-1 retains a contradictory address predicate.** [LEVEL_MANIFEST.md:33](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:33>) rejects a “non-Australian or non-New Zealand” address. Literally, an Australian address is non-New Zealand and vice versa. Specify rejection when the address is outside **both** countries.

6. **PRF-22’s pass condition is incomplete.** [LEVEL_MANIFEST.md:163](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:163>) says average ≥60 fps “AND 1% low frame time,” without a comparator or passing bound for that second metric. State an executable condition, or explicitly mark its threshold as a required pre-build specification.

**Founder decisions remaining open — not engineering blockers:** governance adoption and standing-loop confirmation; manifest v0.3 ratification; outstanding deferral approvals; onboarding count; assessor names; real identity model. Their openness does not contribute to this verdict.

VERDICT: BLOCKED
tokens used
50,106
Engineering blockers remain. All 24 levels now declare prerequisites, L19 explicitly depends on L24, and L23/L24 have named acceptance and negative tests. Reviewed only the four requested documents; the receipts folder was not read.

1. **Scoped decisions still feed a global gate.** [LEVEL_MANIFEST.md:241](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:241>) lists onboarding reconciliation and assessor naming under “Founder ratification required,” while [PLAN.md:7](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:7>) makes ratification global. Separate structure ratification from those scoped decisions. Also reconcile G3’s “GAP” scope at PLAN:8 with the manifest’s requirement to resolve both GAP and partial rows at line 239.

2. **L21’s prerequisite contract remains ambiguous.** [LEVEL_MANIFEST.md:154](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:154>) requires L1–L20 DONE or explicitly excluded, but L18/L19 are merely “Required DONE once unblocked.” Neither appears in the exclusion list. Declare whether they block this build or are explicitly excluded. If required, their transitive L24 dependency remains required too.

3. **The crosswalk still fails the named-test-or-GAP requirement.** [LEVEL_MANIFEST.md:195](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:195>) and 21 other rows provide level references without test IDs or GAP/deferred status. Partial rows also leave individual requirements unaccounted for: recruitment, succession and team culture need separate mappings. Coverage is overstated at line 212: L9 tests owner-assigned training, not trainer-role actions. At line 227, professional-evidence coverage omits the revocation required by BRIEF:21. Add supporting tests or explicit GAP entries.

4. **Authority records disagree.** [BRIEF.md:33](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:33>) requests ratification of v0.2, while PLAN and the manifest require v0.3. BRIEF:20 also records external-provider, creator, publishing and XR deferrals as pending sign-off, whereas [LEVEL_MANIFEST.md:12](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:12>) calls them approved. Align the recorded version and approval status; the reviewer cannot infer founder approval.

5. **NEG-1 retains a contradictory address predicate.** [LEVEL_MANIFEST.md:33](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:33>) rejects a “non-Australian or non-New Zealand” address. Literally, an Australian address is non-New Zealand and vice versa. Specify rejection when the address is outside **both** countries.

6. **PRF-22’s pass condition is incomplete.** [LEVEL_MANIFEST.md:163](</C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:163>) says average ≥60 fps “AND 1% low frame time,” without a comparator or passing bound for that second metric. State an executable condition, or explicitly mark its threshold as a required pre-build specification.

**Founder decisions remaining open — not engineering blockers:** governance adoption and standing-loop confirmation; manifest v0.3 ratification; outstanding deferral approvals; onboarding count; assessor names; real identity model. Their openness does not contribute to this verdict.

VERDICT: BLOCKED
