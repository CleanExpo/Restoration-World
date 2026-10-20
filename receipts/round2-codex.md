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
session id: 01a11ff9-90df-71c3-86af-8cb3abe57633
--------
user
Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. This is round 2. Decisions recorded 9 October are in BRIEF.md under FOUNDER DECISIONS RECORDED. Check: whether each round 1 blocker is now fixed; whether the recorded decisions are consistent across the four files; whether levels L1-L24 each declare prerequisites and tests; whether Spec 03 sections are covered or listed as deferred; whether governance can block protected actions. List remaining BLOCKING findings with file and line, and separate them into those that need founder decisions versus engineering fixes. Then list non-blocking findings. End with a single verdict line: BLOCKED or CLEARED FOR PHASE 1.
codex
I’ll compare the round 1 blockers and recorded founder decisions against all four documents, then check level prerequisites, test coverage, Spec 03 coverage, and protected-action enforcement.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g SKILL.md -g '*ROUND*' -g '*review*' -g '*SPEC*' -g '*Spec*' -g '"'!node_modules'"' -g '"'!.git'"' docs .codex .agents" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 253ms:

rg: .codex: The system cannot find the file specified. (os error 2)
rg: .agents: The system cannot find the file specified. (os error 2)
Path                                             
----                                             
C:\Users\Disaster Recovery 4\restoration-world-r0



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g AGENTS.md -g '"'!node_modules'"' -g '"'!.git'"'; rg --files docs; Get-Item docs/BRIEF.md,docs/PLAN.md,docs/LEVEL_MANIFEST.md,docs/GOVERNANCE.md | Select-Object Name,Length; rg -n 'round|block|Spec 03|FOUNDER|RECORDED' docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g SKILL.md 'C:\\Users\\Disaster Recovery 4\\.codex\\skills' 'C:\\Users\\Disaster Recovery 4\\.agents\\skills' | Select-String 'code-review'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 287ms:

C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md



 succeeded in 335ms:
docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\GOVERNANCE.md
docs\BRIEF.md

docs/GOVERNANCE.md:12:- Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
docs/LEVEL_MANIFEST.md:6:- Onboarding count recorded as 24, as the founder stated. Spec 03 says 21. Spec 03 needs correcting or the Founder Master needs checking. Until then the 24 is the founder's stated count, not verified.
docs/LEVEL_MANIFEST.md:8:- Local test identity only. Levels 23 and 24 stay blocked on the real identity decision.
docs/LEVEL_MANIFEST.md:11:- DONE only when every test below passes on film with a completion record, material, performance and rules tests pass, the cross-vendor review returns no blocking finding, and receipts name both repositories and exact commits (see BRIEF).
docs/LEVEL_MANIFEST.md:13:- Every Spec 03 requirement a level claims must be named with an exact test. Requirements no level covers are listed as GAP and are blocked, not silently dropped.
docs/LEVEL_MANIFEST.md:14:- Prerequisites are declared for every level. A blocked prerequisite marks the level BLOCKED.
docs/LEVEL_MANIFEST.md:213:- Confirm the 24-onboarding-module count, or correct Spec 03 to 21.
docs/PLAN.md:1:# PLAN v1.2 — Restoration World (for round 2 review)
docs/PLAN.md:12:- Founder rules on the onboarding count (24 stated; Spec 03 says 21).
docs/PLAN.md:13:- Enforcer adopted and fingerprinted (protected actions stay blocked until then).
docs/PLAN.md:22:- Five design documents under docs/, each citing the Spec 03 section it implements.
docs/PLAN.md:33:- Tier A (owner-first slice) L1–L8, then Tier B L9–L20, Tier C L21–L22, Tier D L23–L24 blocked.
docs/PLAN.md:34:- Prerequisites enforced: a blocked prerequisite marks dependents BLOCKED.
docs/PLAN.md:42:Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
docs/PLAN.md:46:Known gaps: assessor names; onboarding count; Spec 03 coverage deferrals not yet signed; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
docs/BRIEF.md:8:  3. Linear "Project $3B Spec 03".
docs/BRIEF.md:13:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md:15:## FOUNDER DECISIONS RECORDED (9 October)
docs/BRIEF.md:18:3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
docs/BRIEF.md:20:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred pending founder sign-off.
docs/BRIEF.md:24:9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
docs/BRIEF.md:27:12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
docs/BRIEF.md:30:## OPEN (blocking)
docs/BRIEF.md:38:- Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
docs/BRIEF.md:39:- Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
docs/BRIEF.md:57:- Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
docs/BRIEF.md:59:- Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
docs/BRIEF.md:84:6. A blocking review finding not cleared in three rounds.
Name              Length
----              ------
BRIEF.md            7403
PLAN.md             3080
LEVEL_MANIFEST.md  11557
GOVERNANCE.md       1439



exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'; rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"' -g '"'!.omx/logs/**'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' | Select-Object -First 100" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$files = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$file in $files) { Write-Output $file; $line = 0; Get-Content $file | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 323ms:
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
receipts\round2-codex.md
receipts\round1-codex.md
receipts\round0-codex.md
docs\BRIEF.md
docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\GOVERNANCE.md

 succeeded in 327ms:
docs/BRIEF.md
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
docs/PLAN.md
   1: # PLAN v1.2 â€” Restoration World (for round 2 review)
   2: 
   3: Phase 0 â€” Local preparation (allowed now; local and reversible)
   4: - docs/ files: BRIEF v1.2, LEVEL_MANIFEST v0.2, GOVERNANCE v1.1, this plan.
   5: - Write canonical governance copies to docs/governance/ and record fingerprints.
   6: - Read the enforcer-v1 brief from Pi-Dev-Ops; propose adaptations for founder approval.
   7: - Install nothing. No spending. No network writes.
   8: 
   9: Phase 1 â€” Authority closure (global gate)
  10: - Founder ratifies LEVEL_MANIFEST v0.2 and the deferrals.
  11: - Founder names assessors for DEMONSTRATED and VERIFIED sign-off.
  12: - Founder rules on the onboarding count (24 stated; Spec 03 says 21).
  13: - Enforcer adopted and fingerprinted (protected actions stay blocked until then).
  14: 
  15: Phase 2 â€” Repository and toolchain (after Phase 1)
  16: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
  17: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs found by search). Install @gltf-transform/cli via npm. Add gdUnit4.
  18: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon, CLI versions.
  19: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  20: 
  21: Phase 3 â€” Design and contracts
  22: - Five design documents under docs/, each citing the Spec 03 section it implements.
  23: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
  24: - Shared JSON schema; generated GDScript types.
  25: 
  26: Phase 4 â€” Harness before any level
  27: - DebugConsole, export scan and exported-client smoke test; negative tests for privileged controls.
  28: - Isolated test service for fixtures; server-side checks for normal commands.
  29: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
  30: - Separate live performance benchmark with stall threshold.
  31: 
  32: Phase 5 â€” Levels, in manifest order, with prerequisites
  33: - Tier A (owner-first slice) L1â€“L8, then Tier B L9â€“L20, Tier C L21â€“L22, Tier D L23â€“L24 blocked.
  34: - Prerequisites enforced: a blocked prerequisite marks dependents BLOCKED.
  35: - Exact checks written and shown to the founder before each level is built.
  36: 
  37: Phase 6 â€” Assets (foundation before levels, not after)
  38: - Foundational assets (modular room kit, shared environment, HUD theme, core equipment) built before L1.
  39: - Each level then carries its own asset additions and its own material and performance checks.
  40: - Poly Haven textures (CC0), included free inference only, Blender cleanup, gltf-transform.
  41: 
  42: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
  43: 
  44: Release to Paying Clients is excluded from this plan. It needs a separate founder action after staging playtest.
  45: 
  46: Known gaps: assessor names; onboarding count; Spec 03 coverage deferrals not yet signed; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
docs/LEVEL_MANIFEST.md
   1: # LEVEL MANIFEST v0.2 â€” Restoration World (DRAFT, owner-first, pending founder ratification)
   2: 
   3: Status: DRAFT. Supersedes v0.1. Built from founder decisions recorded on 9 October:
   4: - Owner first; the technician claim is kept only as level 2 (the loop proof). The rest of the technician pathway belongs to CARSI.
   5: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
   6: - Onboarding count recorded as 24, as the founder stated. Spec 03 says 21. Spec 03 needs correcting or the Founder Master needs checking. Until then the 24 is the founder's stated count, not verified.
   7: - Build ahead of the Founder Master's order, playable slice only, on fictional data.
   8: - Local test identity only. Levels 23 and 24 stay blocked on the real identity decision.
   9: 
  10: Rules for every level:
  11: - DONE only when every test below passes on film with a completion record, material, performance and rules tests pass, the cross-vendor review returns no blocking finding, and receipts name both repositories and exact commits (see BRIEF).
  12: - A level's acceptance run fails if it ends before its final assertion.
  13: - Every Spec 03 requirement a level claims must be named with an exact test. Requirements no level covers are listed as GAP and are blocked, not silently dropped.
  14: - Prerequisites are declared for every level. A blocked prerequisite marks the level BLOCKED.
  15: 
  16: Test IDs: ACC-n acceptance assertion; RUL-n rules test in the world service; MAT material audit (semantic, not presence-only); PRF live performance benchmark; FIL film checkpoints read by the reviewer.
  17: 
  18: ---
  19: 
  20: ## TIER A â€” Owner-first vertical slice (levels 1â€“8)
  21: 
  22: ### L1 â€” Business profile and home base
  23: - Pathway: Business Owner Path, start.
  24: - Prerequisites: none.
  25: - ACC-1a owner creates a fictional business profile with an Australian address, AUD and local time.
  26: - ACC-1b the home base shows office, dispatch, equipment bay, vehicle area and drying storage.
  27: - ACC-1c owner camera: high wide shot tilting to the building.
  28: - ACC-1d HUD: six-item top nav and four-stat header present.
  29: - RUL-1 the home base state comes from the service, not the client.
  30: - Covers: 9.3A, 9.5 Business Owner Path (start), 9.6A.
  31: 
  32: ### L2 â€” Technician claim: the loop proof
  33: - Pathway: New Technician path, one claim only. Full technician pathway is CARSI's.
  34: - Prerequisites: L1.
  35: - ACC-2a a technician assigned to the owner's business enters the water-loss claim site from the home base.
  36: - ACC-2b wet room shows moisture zones; drying progress visible.
  37: - ACC-2c decision card: four options, each with stated drying time, cost, client satisfaction and reputation effects.
  38: - ACC-2d choosing an option changes state and the consequence is visible on film.
  39: - RUL-2 effects are computed by the service; the client only displays them.
  40: - Covers: 9.1A consequence, 9.9, 9.2.
  41: 
  42: ### L3 â€” Workforce setup and invite staff
  43: - Pathway: Business Owner Path (workforce setup, invite staff).
  44: - Prerequisites: L1.
  45: - ACC-3a owner adds three fictional people with roles (owner, senior technician, administrator).
  46: - ACC-3b one person holds two roles; the record is shared; no duplicate identity created.
  47: - ACC-3c each role sees only its permitted actions (action-scoped permissions).
  48: - RUL-3a a role change does not reset earned progression.
  49: - RUL-3b a denied action returns the reason and writes an audit entry.
  50: - Covers: 9.4 role stacking, 9.5 workforce setup, 9.8 one identity.
  51: 
  52: ### L4 â€” Baseline capability and first resource decision
  53: - Pathway: Business Owner Path (baseline capability); owner first-session.
  54: - Prerequisites: L3.
  55: - ACC-4a business-readiness view shows baseline capability with provenance labels (verified, self-declared, simulated, inferred).
  56: - ACC-4b owner makes one resource or training decision and sees the consequence.
  57: - ACC-4c non-game mode: the same baseline and decision are available as a text and dashboard view, with identical outcomes (RUL-4 parity).
  58: - Covers: 9.6A, 9.11 non-game mode, 9.13.
  59: 
  60: ### L5 â€” Claim management
  61: - Pathway: Business Owner Path (claim management).
  62: - Prerequisites: L2, L3.
  63: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
  64: - ACC-5b a quality outcome changes business growth; raw headcount changes nothing (RUL-5).
  65: - ACC-5c the claim progresses with no two roles online at once (asynchronous).
  66: - Covers: 9.6, 9.7, 10.4.
  67: 
  68: ### L6 â€” Regional map, Queensland
  69: - Prerequisites: L1.
  70: - ACC-6a map zooms Australia â†’ Queensland.
  71: - ACC-6b a claim cluster appears as an operational marker from service state.
  72: - ACC-6c no decorative-only geography.
  73: - Covers: 9.3 navigation grammar, 9.3I.
  74: 
  75: ### L7 â€” Mission Control twin
  76: - Prerequisites: L3, L4.
  77: - ACC-7a owner view shows staff, equipment and capability; every value carries a provenance label.
  78: - ACC-7b simulated values are labelled "simulation".
  79: - ACC-7c Mission Control World tab reads the same state (parity test).
  80: - RUL-7 a value without provenance fails.
  81: - Covers: 9.13, 9.2 one world state.
  82: 
  83: ### L8 â€” Business coaching: first session
  84: - Pathway: Business Owner first session, coaching entry point.
  85: - Prerequisites: L1â€“L5.
  86: - ACC-8 within one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven steps must complete; a missing step fails.
  87: - RUL-8a no registration wall before the world is visible (progressive profiling).
  88: - RUL-8b no engagement traps: no streak loss, no timers, no purchase-to-progress (9.8 dark-pattern list).
  89: - Covers: 9.6A, 9.8.
  90: 
  91: ---
  92: 
  93: ## TIER B â€” Staff pathways, coaching depth, onboarding and content (levels 9â€“20)
  94: 
  95: ### L9 â€” Team development plan
  96: - Pathway: Business Owner (team development); trainer and mentor role.
  97: - Prerequisites: L3, L4.
  98: - ACC-9 owner assigns training and mentoring; workload and fatigue shown; a mentor's activity raises a mentee's capability more than attendance alone (RUL-9).
  99: - Covers: 9.1B, 9.4 trainer/mentor, 10.3.
 100: 
 101: ### L10 â€” Management and operations path
 102: - Pathway: Management/Operations path (induction â†’ resource allocation â†’ supervision â†’ QA).
 103: - Prerequisites: L3, L5.
 104: - ACC-10 manager allocates resources, supervises a claim and runs a quality check; each action permitted by role only.
 105: - Covers: 9.4 management, 9.5 Management/Operations.
 106: 
 107: ### L11 â€” Administration path
 108: - Pathway: Administration path (intake â†’ scheduling â†’ authorisations â†’ document control).
 109: - Prerequisites: L3, L5.
 110: - ACC-11 admin completes intake, customer communication and document control; poor documentation lowers claim quality (RUL-11).
 111: - Covers: 9.4 administration, 9.5 Administration.
 112: 
 113: ### L12 â€” Estimator path
 114: - Pathway: Estimator path (scope â†’ documentation â†’ estimating â†’ complex claims).
 115: - Prerequisites: L3, L5.
 116: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence for the claim.
 117: - Covers: 9.4 estimator, 9.5 Estimator.
 118: 
 119: ### L13 â€” Temporary and surge worker path
 120: - Pathway: Temporary/surge worker (short onboarding â†’ WHS basics â†’ simple authorised tasks â†’ supervised field work).
 121: - Prerequisites: L2, L3.
 122: - ACC-13 worker completes short onboarding and one simple authorised task; a task outside authority is refused (RUL-13 permission test).
 123: - Covers: 9.4 temporary field assistant, 9.8 short role-bounded pathways.
 124: 
 125: ### L14 â€” Business growth and branches
 126: - Prerequisites: L5, L9.
 127: - ACC-14 capacity and branch expansion change only from earned capability and quality, not spending (RUL-14).
 128: - Covers: 9.1B, 9.3A growth, 10.1.
 129: 
 130: ### L15 â€” Equipment and supplier bay
 131: - Prerequisites: L1.
 132: - ACC-15 supplier demo available; buying supplier items changes no earned values (RUL-15).
 133: - Covers: 9.3F, 10.1.
 134: 
 135: ### L16 â€” Events and Demo Day hall
 136: - Prerequisites: L8.
 137: - ACC-16 attendance earns the lightest value; practical demonstration earns more; later application earns most (RUL-16, four-stage weighting).
 138: - Covers: 11, 10.3.
 139: 
 140: ### L17 â€” Claim loss set (12 scenarios Ã— 3 tiers)
 141: - Prerequisites: L2, L5.
 142: - ACC-17a 36 scenarios load from data files validated against the authoring schema.
 143: - ACC-17b a mastered scenario yields no repeat major points (farming test).
 144: - ACC-17c difficulty and replay variation: beginner, reduced guidance and independent modes each change the scenario as specified.
 145: - Covers: 9.10, 9.15 (validation only; publishing governance is deferred).
 146: 
 147: ### L18 â€” NRPG onboarding, modules 1â€“12
 148: - Pathway: NRPG/Business onboarding.
 149: - Prerequisites: L1, L3.
 150: - ACC-18 modules 1â€“12 completed in order; each module records a learning state (learned, not demonstrated).
 151: - Covers: 9.5 onboarding, 9.12 evidence ladder.
 152: 
 153: ### L19 â€” NRPG onboarding, modules 13â€“24
 154: - Prerequisites: L18.
 155: - ACC-19 modules 13â€“24 completed; NRPG eligibility shown only after all 24 and the evidence rules (see L24 for verification).
 156: - Covers: 9.5 NRPG eligibility, 9.12.
 157: 
 158: ### L20 â€” Interlocking claim across roles
 159: - Prerequisites: L10, L11, L12, L13.
 160: - ACC-20a one claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
 161: - ACC-20b a technician error creates a documentation consequence for the administrator (RUL-20).
 162: - ACC-20c asynchronous: the claim progresses with no two roles online together.
 163: - Covers: 9.6.
 164: 
 165: ---
 166: 
 167: ## TIER C â€” Polish (levels 21â€“22)
 168: 
 169: ### L21 â€” Art direction pass
 170: - Prerequisites: all of L1â€“L20 that are DONE.
 171: - ACC-21 all eight quality-bar points pass on the reviewer's frames.
 172: - ACC-21b no placeholder cubes in a filmed run.
 173: - MAT semantic audit on every mesh.
 174: - Covers: 9.2 visual language.
 175: 
 176: ### L22 â€” Performance and presets
 177: - Prerequisites: L21.
 178: - PRF-22 live benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported with warm-up and fixed duration. Movie Maker footage is not proof.
 179: - Stall threshold stated before measuring.
 180: - Covers: 9.2 efficiency.
 181: 
 182: ---
 183: 
 184: ## TIER D â€” Blocked on founder rulings (levels 23â€“24)
 185: 
 186: ### L23 â€” Identity and resume
 187: - BLOCKED: real identity model not decided. Local test identity only until ruled.
 188: - Covers: 9.4 role stacking (full), 9.8 cross-device resume.
 189: 
 190: ### L24 â€” Learning and community records
 191: - BLOCKED: depends on L23 and the professional evidence rules approved on 9 October (see BRIEF evidence rules).
 192: - Covers: 9.12 evidence (verification), 11 community and moderation.
 193: 
 194: ---
 195: 
 196: ## Deferred (founder-approved deferral, not built in this build)
 197: - External training provider pathway (9.5) â€” deferred.
 198: - Creator and event participant roles (9.4) â€” deferred.
 199: - Scenario publishing and review governance (9.15) â€” deferred beyond validation.
 200: - Referral and plumbing partner pathway (9.5) â€” deferred.
 201: - Experienced / returning professional pathway (9.5) â€” deferred.
 202: - XR and spatial (9A) â€” deferred.
 203: - Technician pathway beyond L2 â€” owned by CARSI.
 204: 
 205: Deferrals need the founder's explicit sign-off before they count. Until then each is a GAP.
 206: 
 207: ## Coverage summary
 208: - Covered by named tests: 9.3, 9.4 (except creator and external), 9.5 (owner, management, admin, estimator, temporary, onboarding), 9.6, 9.6A, 9.7, 9.8, 9.9, 9.10, 9.11 (non-game mode at L4), 9.12 (partly; verification at L24), 9.13, 9.14, 10.1â€“10.4, 11 (partly; community at L24).
 209: - GAP until ratified: 9.4 external provider and creator; 9.5 external provider, returning professional, referral partner; 9.15 publishing governance; 9A XR.
 210: 
 211: ## Founder ratification required
 212: - Ratify this structure and the deferrals above.
 213: - Confirm the 24-onboarding-module count, or correct Spec 03 to 21.
 214: - Confirm L2 is the only technician level in this build.
docs/GOVERNANCE.md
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

codex
I’m using the code-review skill for an independent adversarial check. The revised documents address several round 1 issues, but the manifest still has incomplete blocked levels and coverage claims that need checking against their tests.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$files = @('"'receipts/round1-codex.md','receipts/round0-codex.md','receipts/round2-codex.md'); foreach ("'$file in $files) { Write-Output $file; $line = 0; Get-Content -Encoding UTF8 $file | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "git status --short; git log -3 --oneline; rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"'; Get-ChildItem -Force | Select-Object Name,Mode; Test-Path docs/governance" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 329ms:
fatal: not a git repository (or any of the parent directories): .git
fatal: not a git repository (or any of the parent directories): .git
receipts\round2-codex.md
receipts\round1-codex.md
receipts\round0-codex.md
docs\PLAN.md
docs\LEVEL_MANIFEST.md
docs\GOVERNANCE.md
docs\BRIEF.md

Name     Mode  
----     ----  
docs     d-----
receipts d-----
False



 succeeded in 498ms:
receipts/round1-codex.md
   1: Reading additional input from stdin...
   2: OpenAI Codex v0.160.1
   3: --------
   4: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
   5: model: gpt-6.1-sol
   6: provider: openai
   7: approval: never
   8: sandbox: danger-full-access
   9: reasoning effort: high
  10: reasoning summaries: none
  11: session id: 01a11fd7-311c-7b53-8f27-bb0f792ea59d
  12: --------
  13: user
  14: Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. Previous round 0 blocking findings were: unresolved authority contradictions; governance skills not located; no authoritative level manifest; Spec 03 coverage gaps; a truncated acceptance run can pass; debug exclusion unproven; receipts not bound to code; evidence wording undefined; asset cost boundary unclear; continuation crossing blocked dependencies. Check whether each is now fixed. List remaining blocking findings and non-blocking findings. Note any that depend on founder decisions.
  15: codex
  16: I’ll review the four documents against each round 0 finding, check their supporting references, and separate remaining blockers from advisory issues and founder decisions.
  17: exec
  18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g SKILL.md -g BRIEF.md -g PLAN.md -g LEVEL_MANIFEST.md -g GOVERNANCE.md -g '*03*' -g '"'!node_modules'"' -g '"'!.git'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  19:  succeeded in 282ms:
  20: 
  21: docs\PLAN.md
  22: docs\LEVEL_MANIFEST.md
  23: docs\GOVERNANCE.md
  24: docs\BRIEF.md
  25: Path                                             
  26: ----                                             
  27: C:\Users\Disaster Recovery 4\restoration-world-r0
  28: 
  29: 
  30: 
  31: exec
  32: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content docs/BRIEF.md; Get-Content docs/PLAN.md; Get-Content docs/LEVEL_MANIFEST.md; Get-Content docs/GOVERNANCE.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
  33:  succeeded in 278ms:
  34: # RESTORATION WORLD â€” BRIEF v1.1 (Godot 4.7 client, staged build)
  35: 
  36: ## AUTHORITY
  37: - Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
  38: - Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
  39: - Routing: subscription lanes only. No paid API keys. No spend.
  40: - Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
  41: - Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.
  42: 
  43: ## ROUND 0 / ROUND 1 â€” CROSS-VENDOR REVIEW GATE
  44: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
  45: - Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
  46: - Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
  47: - The review does not certify the build. It gates the next phase only.
  48: 
  49: ## FOUNDER RULINGS OPEN (blocking)
  50: 1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
  51: 2. Build-order jump on fictional data: recommended yes, playable slice only.
  52: 3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
  53: 4. Technician-first order: recommended yes.
  54: 5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
  55: 6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.
  56: 
  57: ## ARCHITECTURE RULE
  58: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
  59: - The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
  60: - Mission Control's World tab reads the same state.
  61: - JSON schema defined once in a shared package; GDScript types generated from it.
  62: 
  63: ## PLAYTEST HARNESS (before any level)
  64: - DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
  65: - Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
  66: - Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
  67: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
  68: - Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.
  69: 
  70: ## LEVELS
  71: - Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
  72: - Tier D (23â€“24) blocked on founder rulings 3 and 5.
  73: - A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
  74: - Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.
  75: 
  76: ## QUALITY BAR
  77: - The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
  78: - Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
  79: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
  80: - Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.
  81: 
  82: ## ASSETS
  83: - Textures and skies: Poly Haven (CC0), licence recorded per file.
  84: - Buildings and rooms: modular kit modelled in Blender.
  85: - Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
  86: - Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  87: 
  88: ## RECEIPTS AND REPORTING
  89: - receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
  90: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
  91: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.
  92: 
  93: ## STOP CONDITIONS
  94: 1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
  95: 2. Credentials: any sign-in the agent does not already hold.
  96: 3. Identity: level 23 waits for ruling 3.
  97: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  98: 5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
  99: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
 100: 7. Governance not located (see GOVERNANCE.md): no protected action.
 101: # PLAN v1.1 â€” Round 1 execution plan (for review)
 102: 
 103: Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).
 104: 
 105: Status gates (in order; a later phase may not start until the earlier one is closed):
 106: 
 107: Phase 0 â€” Local preparation (allowed now; local and reversible)
 108: - Create docs/ files (this plan, brief, manifest, governance status).
 109: - Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
 110: - Install nothing. No spending. No network writes.
 111: 
 112: Phase 1 â€” Authority closure (blocks everything after it)
 113: - Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
 114: - Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
 115: - Any decision not ruled stays blocked. Dependent levels stay blocked.
 116: 
 117: Phase 2 â€” Repository and toolchain (after Phase 1 and governance closed)
 118: - Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
 119: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
 120: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
 121: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
 122: 
 123: Phase 3 â€” Design and contracts
 124: - Five design documents under docs/, each citing the Spec 03 section it implements.
 125: - Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
 126: - Shared JSON schema; generated GDScript types.
 127: 
 128: Phase 4 â€” Harness before any level
 129: - DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
 130: - Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
 131: - Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
 132: - Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.
 133: 
 134: Phase 5 â€” Levels
 135: - Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
 136: - A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
 137: - Draft PR per tier. Never marked ready. Never auto-merged.
 138: 
 139: Phase 6 â€” Assets
 140: - Textures and skies: Poly Haven (CC0), recorded with licence per file.
 141: - Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
 142: - Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.
 143: 
 144: Stop conditions
 145: - Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
 146: - Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.
 147: 
 148: Known gaps this plan does not resolve (and must not be silently closed):
 149: - Founder decisions 1â€“6 (see brief).
 150: - Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
 151: - Governance skill locations.
 152: - CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
 153: # LEVEL MANIFEST â€” Restoration World (DRAFT v0.1, pending founder ratification)
 154: 
 155: Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1â€“9.15, 9A and 10â€“11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.
 156: 
 157: Rules for every level:
 158: - DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
 159: - A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
 160: - Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
 161: - Fictional data and test identity only, until founder ruling on identity (level 23).
 162: 
 163: ## Test IDs
 164: - ACC-n: scripted acceptance assertion for level n.
 165: - RUL-n: rules test in the world service (headless, deterministic).
 166: - MAT: material audit (base colour, normal, roughness maps on every mesh).
 167: - PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
 168: - FIL: film checkpoints (PNG frames read by the reviewer).
 169: 
 170: ---
 171: 
 172: ## TIER A â€” Vertical slice (levels 1â€“8)
 173: 
 174: ### Level 1 â€” Home base starter
 175: - Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
 176: - Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
 177: - Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
 178: - Film: FIL-1 three checkpoints (wide, office, equipment bay).
 179: 
 180: ### Level 2 â€” Claim site: residential water loss
 181: - Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
 182: - Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
 183: - Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.
 184: 
 185: ### Level 3 â€” Equipment placement
 186: - Covers: 9.1C drying, 9.9 consequence (wrong equipment â†’ slower drying / higher cost), 9A equipment recognition.
 187: - Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
 188: - Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.
 189: 
 190: ### Level 4 â€” Documentation and evidence
 191: - Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
 192: - Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
 193: - Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).
 194: 
 195: ### Level 5 â€” CARSI Campus, one room
 196: - Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
 197: - Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
 198: - Rules: RUL-5 evidence ladder transitions are enforced: LEARNED â†’ REMEMBERED â†’ SIMULATED â†’ DEMONSTRATED â†’ VERIFIED; no skipping.
 199: 
 200: ### Level 6 â€” Regional map, Queensland
 201: - Covers: 9.3I regional map, 9.3 navigation grammar (WORLD â†’ REGION).
 202: - Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
 203: - Rules: RUL-6 map markers come from service state.
 204: 
 205: ### Level 7 â€” Mission Control twin
 206: - Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE â†’ MANY RENDERERS".
 207: - Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
 208: - Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.
 209: 
 210: ### Level 8 â€” First session technician
 211: - Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
 212: - Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
 213: - Rules: RUL-8 progressive profiling: no registration wall before the world is visible.
 214: 
 215: ---
 216: 
 217: ## TIER B â€” Content complete (levels 9â€“20)
 218: 
 219: ### Level 9 â€” Home base established
 220: - Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
 221: - Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).
 222: 
 223: ### Level 10 â€” Home base specialist
 224: - Covers: 9.4 role classes (specialist disciplines), 9.5 Technician â†’ Specialist path.
 225: - Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.
 226: 
 227: ### Level 11 â€” Home base network
 228: - Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
 229: - Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.
 230: 
 231: ### Level 12 â€” NRPG Headquarters / professional district
 232: - Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
 233: - Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).
 234: 
 235: ### Level 13 â€” Disaster Recovery centre
 236: - Covers: 9.3D consumer and demand layer, 9.5 Referral path.
 237: - Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).
 238: 
 239: ### Level 14 â€” Synthex Media / knowledge district
 240: - Covers: 9.3E, 11 community and moderation.
 241: - Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).
 242: 
 243: ### Level 15 â€” Equipment and supplier bay
 244: - Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
 245: - Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).
 246: 
 247: ### Level 16 â€” Events and Demo Day hall
 248: - Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
 249: - Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).
 250: 
 251: ### Level 17 â€” Claim sites loss set
 252: - Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
 253: - Acceptance: ACC-17 12 loss scenarios Ã— 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
 254: - Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.
 255: 
 256: ### Level 18 â€” Owner pathway
 257: - Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
 258: - Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.
 259: 
 260: ### Level 19 â€” Admin and estimator pathways
 261: - Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
 262: - Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.
 263: 
 264: ### Level 20 â€” Interlocking claim
 265: - Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
 266: - Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).
 267: 
 268: ---
 269: 
 270: ## TIER C â€” Polish (levels 21â€“22)
 271: 
 272: ### Level 21 â€” Art direction pass
 273: - Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
 274: - Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
 275: - Gate: MAT must pass on every mesh; the reviewer grades the frames.
 276: 
 277: ### Level 22 â€” Performance and presets
 278: - Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
 279: - Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.
 280: 
 281: ---
 282: 
 283: ## TIER D â€” Integration, blocked on founder rulings (levels 23â€“24)
 284: 
 285: ### Level 23 â€” Identity and resume
 286: - Blocked: identity model ruling (decision 3). Do not start.
 287: - Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.
 288: 
 289: ### Level 24 â€” Learning and community records
 290: - Blocked: depends on level 23 and the professional-evidence rules.
 291: - Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.
 292: 
 293: ---
 294: 
 295: ## Coverage table (Spec 03 requirements, where covered)
 296: 
 297: | Spec 03 section | Covered by | Status |
 298: |---|---|---|
 299: | 9.1 A consequence model | L2, L3 | covered |
 300: | 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
 301: | 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
 302: | 9.2 canonical 3D world | all | covered by brief architecture |
 303: | 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
 304: | 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
 305: | 9.4 role stacking | L23 | blocked on identity |
 306: | 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
 307: | 9.6 interlocking claims | L20 | covered |
 308: | 9.6A first session | L1, L8, L18 | covered |
 309: | 9.7 business fairness | L18 | covered |
 310: | 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
 311: | 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
 312: | 9.10 difficulty and replay | L17 | covered |
 313: | 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
 314: | 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
 315: | 9.13 business digital twin | L7 | covered |
 316: | 9.14 hub-and-instance | L1, L2, L11 | covered |
 317: | 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
 318: | 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
 319: | 10.1â€“10.4 economy and scoring | L4, L15, L16, L18 | covered |
 320: | 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |
 321: 
 322: GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.
 323: 
 324: ## Founder ratification required
 325: - Ratify or amend this manifest (decision 6 in the brief).
 326: - Assign or defer each GAP row.
 327: - Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
 328: # GOVERNANCE STATUS â€” checked from the desktop
 329: 
 330: Checked: 9 October, by the Codex review run and a direct check.
 331: 
 332: - Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
 333: - Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
 334: - A broader search of the home folder timed out and was not repeated.
 335: - Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.
 336: 
 337: Rule for this build:
 338: - No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
 339: - Until then the build may do only the local, reversible steps in PLAN.md Phase 0.
 340: 
 341: Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.
 342: 
 343: exec
 344: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"'; Get-ChildItem Env:USE_OMX_EXPLORE_CMD,Env:USERPROFILE -ErrorAction SilentlyContinue" in C:\Users\Disaster Recovery 4\restoration-world-r0
 345:  succeeded in 233ms:
 346: receipts\round1-codex.md
 347: receipts\round0-codex.md
 348: docs\PLAN.md
 349: docs\LEVEL_MANIFEST.md
 350: docs\GOVERNANCE.md
 351: docs\BRIEF.md
 352: 
 353: Name                           Value                                                                                   
 354: ----                           -----                                                                                   
 355: USE_OMX_EXPLORE_CMD            1                                                                                       
 356: USERPROFILE                    C:\Users\Disaster Recovery 4                                                            
 357: 
 358: 
 359: 
 360: exec
 361: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$docs = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$doc in $docs) { Write-Output "FILE: $doc"; $line = 0; Get-Content -Encoding UTF8 -LiteralPath $doc | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 362:  succeeded in 298ms:
 363: FILE: docs/BRIEF.md
 364:    1: # RESTORATION WORLD — BRIEF v1.1 (Godot 4.7 client, staged build)
 365:    2: 
 366:    3: ## AUTHORITY
 367:    4: - Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
 368:    5: - Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
 369:    6: - Routing: subscription lanes only. No paid API keys. No spend.
 370:    7: - Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
 371:    8: - Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.
 372:    9: 
 373:   10: ## ROUND 0 / ROUND 1 — CROSS-VENDOR REVIEW GATE
 374:   11: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
 375:   12: - Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
 376:   13: - Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
 377:   14: - The review does not certify the build. It gates the next phase only.
 378:   15: 
 379:   16: ## FOUNDER RULINGS OPEN (blocking)
 380:   17: 1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
 381:   18: 2. Build-order jump on fictional data: recommended yes, playable slice only.
 382:   19: 3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
 383:   20: 4. Technician-first order: recommended yes.
 384:   21: 5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
 385:   22: 6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.
 386:   23: 
 387:   24: ## ARCHITECTURE RULE
 388:   25: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
 389:   26: - The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
 390:   27: - Mission Control's World tab reads the same state.
 391:   28: - JSON schema defined once in a shared package; GDScript types generated from it.
 392:   29: 
 393:   30: ## PLAYTEST HARNESS (before any level)
 394:   31: - DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
 395:   32: - Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
 396:   33: - Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
 397:   34: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
 398:   35: - Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.
 399:   36: 
 400:   37: ## LEVELS
 401:   38: - Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
 402:   39: - Tier D (23–24) blocked on founder rulings 3 and 5.
 403:   40: - A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
 404:   41: - Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.
 405:   42: 
 406:   43: ## QUALITY BAR
 407:   44: - The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
 408:   45: - Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
 409:   46: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
 410:   47: - Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.
 411:   48: 
 412:   49: ## ASSETS
 413:   50: - Textures and skies: Poly Haven (CC0), licence recorded per file.
 414:   51: - Buildings and rooms: modular kit modelled in Blender.
 415:   52: - Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
 416:   53: - Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 417:   54: 
 418:   55: ## RECEIPTS AND REPORTING
 419:   56: - receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
 420:   57: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
 421:   58: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.
 422:   59: 
 423:   60: ## STOP CONDITIONS
 424:   61: 1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
 425:   62: 2. Credentials: any sign-in the agent does not already hold.
 426:   63: 3. Identity: level 23 waits for ruling 3.
 427:   64: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
 428:   65: 5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
 429:   66: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
 430:   67: 7. Governance not located (see GOVERNANCE.md): no protected action.
 431: FILE: docs/PLAN.md
 432:    1: # PLAN v1.1 — Round 1 execution plan (for review)
 433:    2: 
 434:    3: Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).
 435:    4: 
 436:    5: Status gates (in order; a later phase may not start until the earlier one is closed):
 437:    6: 
 438:    7: Phase 0 — Local preparation (allowed now; local and reversible)
 439:    8: - Create docs/ files (this plan, brief, manifest, governance status).
 440:    9: - Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
 441:   10: - Install nothing. No spending. No network writes.
 442:   11: 
 443:   12: Phase 1 — Authority closure (blocks everything after it)
 444:   13: - Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
 445:   14: - Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
 446:   15: - Any decision not ruled stays blocked. Dependent levels stay blocked.
 447:   16: 
 448:   17: Phase 2 — Repository and toolchain (after Phase 1 and governance closed)
 449:   18: - Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
 450:   19: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
 451:   20: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
 452:   21: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
 453:   22: 
 454:   23: Phase 3 — Design and contracts
 455:   24: - Five design documents under docs/, each citing the Spec 03 section it implements.
 456:   25: - Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
 457:   26: - Shared JSON schema; generated GDScript types.
 458:   27: 
 459:   28: Phase 4 — Harness before any level
 460:   29: - DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
 461:   30: - Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
 462:   31: - Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
 463:   32: - Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.
 464:   33: 
 465:   34: Phase 5 — Levels
 466:   35: - Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
 467:   36: - A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
 468:   37: - Draft PR per tier. Never marked ready. Never auto-merged.
 469:   38: 
 470:   39: Phase 6 — Assets
 471:   40: - Textures and skies: Poly Haven (CC0), recorded with licence per file.
 472:   41: - Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
 473:   42: - Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.
 474:   43: 
 475:   44: Stop conditions
 476:   45: - Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
 477:   46: - Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.
 478:   47: 
 479:   48: Known gaps this plan does not resolve (and must not be silently closed):
 480:   49: - Founder decisions 1–6 (see brief).
 481:   50: - Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
 482:   51: - Governance skill locations.
 483:   52: - CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
 484: FILE: docs/LEVEL_MANIFEST.md
 485:    1: # LEVEL MANIFEST — Restoration World (DRAFT v0.1, pending founder ratification)
 486:    2: 
 487:    3: Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1–9.15, 9A and 10–11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.
 488:    4: 
 489:    5: Rules for every level:
 490:    6: - DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
 491:    7: - A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
 492:    8: - Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
 493:    9: - Fictional data and test identity only, until founder ruling on identity (level 23).
 494:   10: 
 495:   11: ## Test IDs
 496:   12: - ACC-n: scripted acceptance assertion for level n.
 497:   13: - RUL-n: rules test in the world service (headless, deterministic).
 498:   14: - MAT: material audit (base colour, normal, roughness maps on every mesh).
 499:   15: - PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
 500:   16: - FIL: film checkpoints (PNG frames read by the reviewer).
 501:   17: 
 502:   18: ---
 503:   19: 
 504:   20: ## TIER A — Vertical slice (levels 1–8)
 505:   21: 
 506:   22: ### Level 1 — Home base starter
 507:   23: - Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
 508:   24: - Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
 509:   25: - Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
 510:   26: - Film: FIL-1 three checkpoints (wide, office, equipment bay).
 511:   27: 
 512:   28: ### Level 2 — Claim site: residential water loss
 513:   29: - Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
 514:   30: - Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
 515:   31: - Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.
 516:   32: 
 517:   33: ### Level 3 — Equipment placement
 518:   34: - Covers: 9.1C drying, 9.9 consequence (wrong equipment → slower drying / higher cost), 9A equipment recognition.
 519:   35: - Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
 520:   36: - Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.
 521:   37: 
 522:   38: ### Level 4 — Documentation and evidence
 523:   39: - Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
 524:   40: - Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
 525:   41: - Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).
 526:   42: 
 527:   43: ### Level 5 — CARSI Campus, one room
 528:   44: - Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
 529:   45: - Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
 530:   46: - Rules: RUL-5 evidence ladder transitions are enforced: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED; no skipping.
 531:   47: 
 532:   48: ### Level 6 — Regional map, Queensland
 533:   49: - Covers: 9.3I regional map, 9.3 navigation grammar (WORLD → REGION).
 534:   50: - Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
 535:   51: - Rules: RUL-6 map markers come from service state.
 536:   52: 
 537:   53: ### Level 7 — Mission Control twin
 538:   54: - Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE → MANY RENDERERS".
 539:   55: - Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
 540:   56: - Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.
 541:   57: 
 542:   58: ### Level 8 — First session technician
 543:   59: - Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
 544:   60: - Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
 545:   61: - Rules: RUL-8 progressive profiling: no registration wall before the world is visible.
 546:   62: 
 547:   63: ---
 548:   64: 
 549:   65: ## TIER B — Content complete (levels 9–20)
 550:   66: 
 551:   67: ### Level 9 — Home base established
 552:   68: - Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
 553:   69: - Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).
 554:   70: 
 555:   71: ### Level 10 — Home base specialist
 556:   72: - Covers: 9.4 role classes (specialist disciplines), 9.5 Technician → Specialist path.
 557:   73: - Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.
 558:   74: 
 559:   75: ### Level 11 — Home base network
 560:   76: - Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
 561:   77: - Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.
 562:   78: 
 563:   79: ### Level 12 — NRPG Headquarters / professional district
 564:   80: - Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
 565:   81: - Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).
 566:   82: 
 567:   83: ### Level 13 — Disaster Recovery centre
 568:   84: - Covers: 9.3D consumer and demand layer, 9.5 Referral path.
 569:   85: - Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).
 570:   86: 
 571:   87: ### Level 14 — Synthex Media / knowledge district
 572:   88: - Covers: 9.3E, 11 community and moderation.
 573:   89: - Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).
 574:   90: 
 575:   91: ### Level 15 — Equipment and supplier bay
 576:   92: - Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
 577:   93: - Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).
 578:   94: 
 579:   95: ### Level 16 — Events and Demo Day hall
 580:   96: - Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
 581:   97: - Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).
 582:   98: 
 583:   99: ### Level 17 — Claim sites loss set
 584:  100: - Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
 585:  101: - Acceptance: ACC-17 12 loss scenarios × 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
 586:  102: - Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.
 587:  103: 
 588:  104: ### Level 18 — Owner pathway
 589:  105: - Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
 590:  106: - Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.
 591:  107: 
 592:  108: ### Level 19 — Admin and estimator pathways
 593:  109: - Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
 594:  110: - Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.
 595:  111: 
 596:  112: ### Level 20 — Interlocking claim
 597:  113: - Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
 598:  114: - Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).
 599:  115: 
 600:  116: ---
 601:  117: 
 602:  118: ## TIER C — Polish (levels 21–22)
 603:  119: 
 604:  120: ### Level 21 — Art direction pass
 605:  121: - Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
 606:  122: - Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
 607:  123: - Gate: MAT must pass on every mesh; the reviewer grades the frames.
 608:  124: 
 609:  125: ### Level 22 — Performance and presets
 610:  126: - Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
 611:  127: - Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.
 612:  128: 
 613:  129: ---
 614:  130: 
 615:  131: ## TIER D — Integration, blocked on founder rulings (levels 23–24)
 616:  132: 
 617:  133: ### Level 23 — Identity and resume
 618:  134: - Blocked: identity model ruling (decision 3). Do not start.
 619:  135: - Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.
 620:  136: 
 621:  137: ### Level 24 — Learning and community records
 622:  138: - Blocked: depends on level 23 and the professional-evidence rules.
 623:  139: - Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.
 624:  140: 
 625:  141: ---
 626:  142: 
 627:  143: ## Coverage table (Spec 03 requirements, where covered)
 628:  144: 
 629:  145: | Spec 03 section | Covered by | Status |
 630:  146: |---|---|---|
 631:  147: | 9.1 A consequence model | L2, L3 | covered |
 632:  148: | 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
 633:  149: | 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
 634:  150: | 9.2 canonical 3D world | all | covered by brief architecture |
 635:  151: | 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
 636:  152: | 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
 637:  153: | 9.4 role stacking | L23 | blocked on identity |
 638:  154: | 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
 639:  155: | 9.6 interlocking claims | L20 | covered |
 640:  156: | 9.6A first session | L1, L8, L18 | covered |
 641:  157: | 9.7 business fairness | L18 | covered |
 642:  158: | 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
 643:  159: | 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
 644:  160: | 9.10 difficulty and replay | L17 | covered |
 645:  161: | 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
 646:  162: | 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
 647:  163: | 9.13 business digital twin | L7 | covered |
 648:  164: | 9.14 hub-and-instance | L1, L2, L11 | covered |
 649:  165: | 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
 650:  166: | 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
 651:  167: | 10.1–10.4 economy and scoring | L4, L15, L16, L18 | covered |
 652:  168: | 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |
 653:  169: 
 654:  170: GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.
 655:  171: 
 656:  172: ## Founder ratification required
 657:  173: - Ratify or amend this manifest (decision 6 in the brief).
 658:  174: - Assign or defer each GAP row.
 659:  175: - Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
 660: FILE: docs/GOVERNANCE.md
 661:    1: # GOVERNANCE STATUS — checked from the desktop
 662:    2: 
 663:    3: Checked: 9 October, by the Codex review run and a direct check.
 664:    4: 
 665:    5: - Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
 666:    6: - Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
 667:    7: - A broader search of the home folder timed out and was not repeated.
 668:    8: - Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.
 669:    9: 
 670:   10: Rule for this build:
 671:   11: - No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
 672:   12: - Until then the build may do only the local, reversible steps in PLAN.md Phase 0.
 673:   13: 
 674:   14: Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.
 675: 
 676: exec
 677: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content -Encoding UTF8 receipts/round0-codex.md; Get-Content -Encoding UTF8 receipts/round1-codex.md; Get-Command omx -ErrorAction SilentlyContinue | Select-Object Source; $skillRoots = @('"'.codex/skills','.agents/skills', (Join-Path "'$env:USERPROFILE '"'.codex/skills'), (Join-Path "'$env:USERPROFILE '"'.agents/skills')); foreach ("'$skillRoot in $skillRoots) { if (Test-Path -LiteralPath $skillRoot) { rg --files --hidden -g SKILL.md $skillRoot | rg '"'code-review|analyze|enforcer|standing-loop|self-improvement-charter|autonomy-ladder|proof-discipline' } }" in C:\Users\Disaster Recovery 4\restoration-world-r0
 678:  succeeded in 395ms:
 679: Reading additional input from stdin...
 680: OpenAI Codex v0.160.1
 681: --------
 682: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
 683: model: gpt-6.1-sol
 684: provider: openai
 685: approval: never
 686: sandbox: danger-full-access
 687: reasoning effort: high
 688: reasoning summaries: none
 689: session id: 01a11fd0-0112-7b11-b742-68138884deab
 690: --------
 691: user
 692: Review docs/BRIEF.md and docs/PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings.
 693: codex
 694: I’ll read the brief, plan, and Spec 03, then check for contradictions and gaps that could permit a false Done or a prohibited action.
 695: exec
 696: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g BRIEF.md -g PLAN.md -g '*03*' -g '*spec*' -g SKILL.md . .codex .agents 2>"'$null' in C:\Users\Disaster Recovery 4\restoration-world-r0
 697:  exited 1 in 281ms:
 698: 
 699: .\docs\PLAN.md
 700: .\docs\BRIEF.md
 701: Path                                             
 702: ----                                             
 703: C:\Users\Disaster Recovery 4\restoration-world-r0
 704: 
 705: 
 706: 
 707: exec
 708: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$paths = @('"'AGENTS.md','docs/AGENTS.md','docs/BRIEF.md','docs/PLAN.md'); foreach ("'$p in $paths) { if (Test-Path -LiteralPath $p) { Write-Output "FILE: $p"; $line = 0; Get-Content -LiteralPath $p | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } } }; rg --files --hidden -g '"'"'!node_modules'"' -g '"'!.git'"' -g '"'!.next'"' -g '"'!dist'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' -g '"'!yarn.lock'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 709: exec
 710: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$root = Split-Path -Parent (Get-Location); foreach ($p in @((Join-Path $root '"'AGENTS.md'), (Join-Path "'$env:USERPROFILE '"'AGENTS.md'))) { if (Test-Path -LiteralPath "'$p) { Write-Output "FILE: $p"; Get-Content -LiteralPath $p } }; Write-Output "OMX explore setting: $env:USE_OMX_EXPLORE_CMD"; rg --files --hidden -g SKILL.md .codex .agents "$env:USERPROFILE/.codex/skills" "$env:USERPROFILE/.agents/skills" 2>$null | Select-String '"'code-review|security-review' | Select-Object -First 4" in C:\Users\Disaster Recovery 4\restoration-world-r0
 711:  succeeded in 341ms:
 712: FILE: docs/BRIEF.md
 713:    1: # RESTORATION WORLD â€” HANDS-OFF BUILD TO DONE (Godot 4.7 client)
 714:    2: 
 715:    3: ## AUTHORITY
 716:    4: - You are authorised to do every step below yourself on this machine: install software with winget and npm, create and push branches, open draft PRs, run the game, film it, read the frames, and loop. Do not ask the founder to run commands, edit files or click anything. The founder's only input is this block.
 717:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend.
 718:    6: - Authority sources, in order: Founder Master Intent v1.2 (Google Drive, "LLM Mission Control" folder) > Linear document "Project $3B Spec 03 â€” Restoration World 3D/Game/XR" > Spec 06 (harness) > Linear UNI-2774 > this block. If they conflict, stop that unit and write the conflict to DECISION_REGISTER.md.
 719:    7: - Founder ruling recorded here: the game client is built now, ahead of the Master's build order, on fictional data and a test identity only. No real identity, payments, CARSI credit or production release.
 720:    8: 
 721:    9: ## ROUND 0 â€” CROSS-VENDOR REVIEW GATE (mandatory, before any build)
 722:   10: - Write this whole block and your proposed execution plan to docs/BRIEF.md and docs/PLAN.md in the repo you will create in step 1 (or in a temp folder until then).
 723:   11: - Run an independent review with Codex CLI (installed on this machine): `codex exec` with the instruction "Review BRIEF.md and PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings." Save the output to receipts/round0-codex.md.
 724:   12: - If any blocking finding: fix the plan, re-run, up to three rounds. Still blocking after three: STOP and report. Do not proceed on your own assessment.
 725:   13: 
 726:   14: ## STEP 1 â€” REPOSITORY AND TOOLCHAIN
 727:   15: - Create the GitHub repo CleanExpo/Restoration-World (private). Clone to D:\RestorationWorld (no spaces in the path; the home folder has a space that breaks tools). Protect main: require PR, require the review workflow, no force push. Never enable auto-merge.
 728:   16: - Install with winget (no accounts): Godot 4.7 stable (standard build), Blender, FFmpeg. Resolve exact package IDs with `winget search`. Install `@gltf-transform/cli` with npm. Download the Godot 4.7 export templates (.tpz) from the GitHub release and place them under %APPDATA%\Godot\export_templates\4.7.stable\. Add the gdUnit4 addon.
 729:   17: - Verify hardware: `nvidia-smi`; create the Godot project with the Forward+ renderer; if Vulkan fails on the GTX 1050, use Direct3D 12. Record the result in receipts/hardware.md.
 730:   18: 
 731:   19: ## STEP 2 â€” THE FIVE DESIGN DOCUMENTS (from Spec 03; reconcile, do not reinvent)
 732:   20: - RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md under docs/. Each cites the Spec 03 section it implements. Reconcile with the existing deterministic world reducer at apps/web/src/lib/restoration-world/scenario.ts on branch codex/uni-2774-world-playtest in CleanExpo/Unite-Group: that reducer's command/revision/replay model is the contract; port its semantics, do not fork its meaning.
 733:   21: - Architecture rule: ONE WORLD STATE, MANY RENDERERS. World state and all rules live in a headless, deterministic, event-sourced service (TypeScript, in Unite-Group apps/web behind an API route, fictional data, test identity). The Godot client renders, captures input and sends commands; it never owns a rule. Mission Control's World tab reads the same state. Define the JSON schema once in a shared package and generate the GDScript types from it.
 734:   22: 
 735:   23: ## STEP 3 â€” THE AGENT PLAYTEST HARNESS (build this before any level)
 736:   24: - A DebugConsole autoload, compiled out of player builds, reachable from user args after `--`: `--level=<id>`, `--state=<json file>`, `--weather=<id>`, `--give=<equipment>`, `--goto=<decision id>`, `--photo=<dir>`, `--script=<run file>`.
 737:   25: - Scripted runs: a run file lists actions (walk to, inspect, choose A/B/C/D, place equipment, wait N game-hours) and expected world-state assertions. Runner exits non-zero on any failed assertion.
 738:   26: - Filming: run every acceptance script with `godot --path . --write-movie receipts/<level>/run.avi --fixed-fps 30 --quit-after N -- --script=...`; also write PNG checkpoints. Convert with FFmpeg. Read the frames yourself before claiming anything visual.
 739:   27: - Unit tests: gdUnit4 headless for client logic; the service's own test suite for rules. Material audit script: fails any mesh lacking base colour, normal and roughness maps. Performance script: fails any level under 60 fps average at 1080p medium on this machine.
 740:   28: 
 741:   29: ## STEP 4 â€” LEVELS, IN ORDER, ONE AT A TIME (never stop at the end of one; select the next)
 742:   30: Tier A (vertical slice): 1 Home base starter Â· 2 Claim site residential water loss Â· 3 Equipment placement Â· 4 Documentation and evidence Â· 5 CARSI Campus one room Â· 6 Regional map Queensland Â· 7 Mission Control twin Â· 8 First session technician.
 743:   31: Tier B (content complete): 9 Home base established Â· 10 Home base specialist Â· 11 Home base network Â· 12 NRPG Headquarters Â· 13 Disaster Recovery centre Â· 14 Synthex Media Â· 15 Equipment and supplier bay Â· 16 Events and Demo Day hall Â· 17 Claim sites loss set (12 scenarios Ã— 3 tiers, data-driven from the room kit) Â· 18 Owner pathway Â· 19 Admin and estimator pathways Â· 20 Interlocking claim.
 744:   32: Tier C (polish): 21 Art direction pass Â· 22 Performance and presets.
 745:   33: Tier D (integration, blocked on founder rulings): 23 Identity and resume Â· 24 Learning and community records.
 746:   34: Done test per level and the full manifest: docs/LEVEL_MANIFEST.md, copied from the founder's plan. A level is DONE only when: its scripted acceptance run passes on film; the material, performance and rules tests pass; a Codex cross-vendor review of the level's code and frames returns no blocking finding; and the commit message carries the receipt paths.
 747:   35: 
 748:   36: ## STEP 5 â€” QUALITY BAR (graded by the cross-vendor reviewer on the frames, every level)
 749:   37: 1. Physical sun and sky, soft shadows, distance haze, baked bounce light; no flat ambient.
 750:   38: 2. Every surface physically based with real roughness and normal maps; no grey placeholders, no visible tiling at walking distance.
 751:   39: 3. One shared environment: volumetric fog, screen-space reflections, glow, ambient occlusion, AgX grading; no level overrides it.
 752:   40: 4. Recognisable restoration equipment, trucks and signage with Unite-Group branding; no placeholder cubes in a filmed run.
 753:   41: 5. Staffed activity: figures at work, vehicles moving, machines running with sound.
 754:   42: 6. Owner camera: high wide shot that tilts and zooms to a building; technician camera: first person with hands and tools.
 755:   43: 7. One HUD theme from the Experience Platform tokens: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities), four-stat header, Current Mission, Training Prompt, Staff Development and Next Opportunity panels, decision card with four options and their stated effects (drying time, cost, client satisfaction, reputation).
 756:   44: Overrides: Australian and New Zealand addresses, AUD, local time. Never the words "certified" or "ready for certification" against a person; use learned / simulated / demonstrated / verified. NRPG is the National Restoration Professionals Group. Reputation, business credits, capability and industry contribution are four separate values, all labelled simulation.
 757:   45: 
 758:   46: ## STEP 6 â€” ASSETS (free or already paid for; nothing generated locally)
 759:   47: - Textures and skies: Poly Haven (CC0). Buildings and rooms: a modular kit you model in Blender and reuse for every level. Equipment, vehicles, props: image-to-3D via the Higgsfield generate_3d tool within the current plan balance first; TRELLIS.2-4B or Hunyuan3D 2.1 on a free Hugging Face Space second. Clean and reduce every generated mesh in Blender headless; optimise glTF with gltf-transform. Characters: first-person hands and tools, small yard figures, HUD portraits; no rigged hero characters in this run. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 760:   48: 
 761:   49: ## STEP 7 â€” RECEIPTS AND REPORTING
 762:   50: - Per level: receipts/<level>/ holds run.avi, checkpoint PNGs, test results, material and performance reports, and the Codex review. Commit per verified level. Open one draft PR per tier with the receipts linked; never mark ready.
 763:   51: - After each level, post a comment on Linear UNI-2774 (Linear tool if available; otherwise append to docs/RECEIPTS.md) stating what passed, what failed, and the next level. Keep docs/HANDOFF.md current so a fresh session resumes without this block.
 764:   52: 
 765:   53: ## STOP CONDITIONS (halt and report; do not guess)
 766:   54: 1. Money: any purchase, cloud GPU, credits beyond the plan balance, paid asset or plugin.
 767:   55: 2. Credentials: any sign-in you do not already hold.
 768:   56: 3. Identity: level 23 waits for the founder's ruling.
 769:   57: 4. Production: nothing published, promoted or sent to players.
 770:   58: 5. Founder intent: a rule Spec 03 does not state, or a conflict between sources, goes to DECISION_REGISTER.md and you move to the next level.
 771:   59: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue on a level that does not depend on it.
 772:   60: 
 773:   61: ## CONTINUATION
 774:   62: - You do not stop at the end of a level. After every DONE, re-read docs/LEVEL_MANIFEST.md, select the next level, and continue. You stop only on a stop condition above or when every level not blocked on a founder ruling reads DONE.
 775: FILE: docs/PLAN.md
 776:    1: # PLAN â€” Round 0 execution plan (for review)
 777:    2: 
 778:    3: Scope: build Restoration World as a Godot 4.7 desktop client on fictional data and a test identity, per docs/BRIEF.md.
 779:    4: 
 780:    5: Order of work:
 781:    6: 1. Repo CleanExpo/Restoration-World (private, created). Clone to D:\RestorationWorld. Branch protection on main: PR required, review workflow required, no force push, no auto-merge.
 782:    7: 2. Toolchain via winget and npm. Hardware check and Forward+ / Direct3D 12 fallback recorded in receipts/hardware.md.
 783:    8: 3. Five design documents under docs/, each citing Spec 03, reconciled with the scenario.ts reducer on codex/uni-2774-world-playtest.
 784:    9: 4. Shared world-state service and JSON schema (headless, deterministic, event-sourced), then the Godot client as a renderer only.
 785:   10: 5. Playtest harness (DebugConsole, scripted runs, filming, material and performance audits) before any level.
 786:   11: 6. Levels 1 to 24 in the order in BRIEF.md. Each level DONE only with on-film acceptance, passing tests and a clean cross-vendor review. One draft PR per tier, never marked ready.
 787:   12: 
 788:   13: Known gaps this plan does not resolve:
 789:   14: - Founder rulings pending: engine visual ceiling (Godot vs 16 GB Unreal), build-order jump, identity model, technician-first order, the 21 vs 24 module count, approval of the five design documents.
 790:   15: - Level 23 is blocked on identity. Level 24 depends on learning records.
 791:   16: - Release to Paying Clients is out of scope until founder playtest sign-off on staging.
 792:   17: - The CI status of CleanExpo/Unite-Group main is unverified (2 October run red; 5 October commit may have cleared it).
 793: receipts\round0-codex.md
 794: docs\PLAN.md
 795: docs\BRIEF.md
 796: 
 797:  exited 1 in 339ms:
 798: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 799: # Global Session Rules
 800: 
 801: ## Token Economy
 802: - Prefer targeted file reads (offset/limit) over full-file reads.
 803: - Do not re-read files you just wrote or edited â€” the tool confirms success.
 804: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
 805: - Batch related edits into a single Edit call when they are in the same file region.
 806: 
 807: ## Communication
 808: - Lead with the action, not the explanation.
 809: - When reporting completion, state what changed and what was verified. Skip narration.
 810: - Use todo lists for multi-step tasks. Mark items complete as you go.
 811: 
 812: ## Context Preservation
 813: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
 814: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
 815: - When context pressure is high: proactively suggest compaction after saving state.
 816: 
 817: ## Verification
 818: - Always run the project's type-check command after code changes.
 819: - Run relevant tests before claiming completion.
 820: - Read source files before making claims about code you haven't seen.
 821: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 822: # Global Session Rules
 823: 
 824: ## Token Economy
 825: - Prefer targeted file reads (offset/limit) over full-file reads.
 826: - Do not re-read files you just wrote or edited â€” the tool confirms success.
 827: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
 828: - Batch related edits into a single Edit call when they are in the same file region.
 829: 
 830: ## Communication
 831: - Lead with the action, not the explanation.
 832: - When reporting completion, state what changed and what was verified. Skip narration.
 833: - Use todo lists for multi-step tasks. Mark items complete as you go.
 834: 
 835: ## Context Preservation
 836: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
 837: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
 838: - When context pressure is high: proactively suggest compaction after saving state.
 839: 
 840: ## Verification
 841: - Always run the project's type-check command after code changes.
 842: - Run relevant tests before claiming completion.
 843: - Read source files before making claims about code you haven't seen.
 844: OMX explore setting: 1
 845: 
 846: C:\Users\Disaster Recovery 4/.codex/skills\security-review\SKILL.md
 847: C:\Users\Disaster Recovery 4/.codex/skills\code-review\SKILL.md
 848: 
 849: 
 850: 
 851: exec
 852: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'receipts/round0-codex.md' -Encoding UTF8; omx explore --prompt \"Read-only lookup: locate authoritative Project 3B Spec 03 Restoration World 3D/Game/XR, Spec 06 harness, Founder Master Intent v1.2, LEVEL_MANIFEST.md, and governance skill paths enforcer, self-improvement-charter, autonomy-ladder, proof-discipline, standing-loop. Search workspace and targeted local ~/.claude/skills and nearby project directories. Return only matching paths and whether sources are absent; do not read credentials, execute scripts, mutate files, or perform network calls.\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 853:  exited 1 in 860ms:
 854: Reading additional input from stdin...
 855: OpenAI Codex v0.160.1
 856: --------
 857: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
 858: model: gpt-6.1-sol
 859: provider: openai
 860: approval: never
 861: sandbox: danger-full-access
 862: reasoning effort: high
 863: reasoning summaries: none
 864: session id: 01a11fd0-0112-7b11-b742-68138884deab
 865: --------
 866: user
 867: Review docs/BRIEF.md and docs/PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings.
 868: codex
 869: I’ll read the brief, plan, and Spec 03, then check for contradictions and gaps that could permit a false Done or a prohibited action.
 870: exec
 871: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g BRIEF.md -g PLAN.md -g '*03*' -g '*spec*' -g SKILL.md . .codex .agents 2>"'$null' in C:\Users\Disaster Recovery 4\restoration-world-r0
 872:  exited 1 in 281ms:
 873: 
 874: .\docs\PLAN.md
 875: .\docs\BRIEF.md
 876: Path                                             
 877: ----                                             
 878: C:\Users\Disaster Recovery 4\restoration-world-r0
 879: 
 880: 
 881: 
 882: exec
 883: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$paths = @('"'AGENTS.md','docs/AGENTS.md','docs/BRIEF.md','docs/PLAN.md'); foreach ("'$p in $paths) { if (Test-Path -LiteralPath $p) { Write-Output "FILE: $p"; $line = 0; Get-Content -LiteralPath $p | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } } }; rg --files --hidden -g '"'"'!node_modules'"' -g '"'!.git'"' -g '"'!.next'"' -g '"'!dist'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' -g '"'!yarn.lock'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 884: exec
 885: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$root = Split-Path -Parent (Get-Location); foreach ($p in @((Join-Path $root '"'AGENTS.md'), (Join-Path "'$env:USERPROFILE '"'AGENTS.md'))) { if (Test-Path -LiteralPath "'$p) { Write-Output "FILE: $p"; Get-Content -LiteralPath $p } }; Write-Output "OMX explore setting: $env:USE_OMX_EXPLORE_CMD"; rg --files --hidden -g SKILL.md .codex .agents "$env:USERPROFILE/.codex/skills" "$env:USERPROFILE/.agents/skills" 2>$null | Select-String '"'code-review|security-review' | Select-Object -First 4" in C:\Users\Disaster Recovery 4\restoration-world-r0
 886:  succeeded in 341ms:
 887: FILE: docs/BRIEF.md
 888:    1: # RESTORATION WORLD â€” HANDS-OFF BUILD TO DONE (Godot 4.7 client)
 889:    2: 
 890:    3: ## AUTHORITY
 891:    4: - You are authorised to do every step below yourself on this machine: install software with winget and npm, create and push branches, open draft PRs, run the game, film it, read the frames, and loop. Do not ask the founder to run commands, edit files or click anything. The founder's only input is this block.
 892:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend.
 893:    6: - Authority sources, in order: Founder Master Intent v1.2 (Google Drive, "LLM Mission Control" folder) > Linear document "Project $3B Spec 03 â€” Restoration World 3D/Game/XR" > Spec 06 (harness) > Linear UNI-2774 > this block. If they conflict, stop that unit and write the conflict to DECISION_REGISTER.md.
 894:    7: - Founder ruling recorded here: the game client is built now, ahead of the Master's build order, on fictional data and a test identity only. No real identity, payments, CARSI credit or production release.
 895:    8: 
 896:    9: ## ROUND 0 â€” CROSS-VENDOR REVIEW GATE (mandatory, before any build)
 897:   10: - Write this whole block and your proposed execution plan to docs/BRIEF.md and docs/PLAN.md in the repo you will create in step 1 (or in a temp folder until then).
 898:   11: - Run an independent review with Codex CLI (installed on this machine): `codex exec` with the instruction "Review BRIEF.md and PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings." Save the output to receipts/round0-codex.md.
 899:   12: - If any blocking finding: fix the plan, re-run, up to three rounds. Still blocking after three: STOP and report. Do not proceed on your own assessment.
 900:   13: 
 901:   14: ## STEP 1 â€” REPOSITORY AND TOOLCHAIN
 902:   15: - Create the GitHub repo CleanExpo/Restoration-World (private). Clone to D:\RestorationWorld (no spaces in the path; the home folder has a space that breaks tools). Protect main: require PR, require the review workflow, no force push. Never enable auto-merge.
 903:   16: - Install with winget (no accounts): Godot 4.7 stable (standard build), Blender, FFmpeg. Resolve exact package IDs with `winget search`. Install `@gltf-transform/cli` with npm. Download the Godot 4.7 export templates (.tpz) from the GitHub release and place them under %APPDATA%\Godot\export_templates\4.7.stable\. Add the gdUnit4 addon.
 904:   17: - Verify hardware: `nvidia-smi`; create the Godot project with the Forward+ renderer; if Vulkan fails on the GTX 1050, use Direct3D 12. Record the result in receipts/hardware.md.
 905:   18: 
 906:   19: ## STEP 2 â€” THE FIVE DESIGN DOCUMENTS (from Spec 03; reconcile, do not reinvent)
 907:   20: - RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md under docs/. Each cites the Spec 03 section it implements. Reconcile with the existing deterministic world reducer at apps/web/src/lib/restoration-world/scenario.ts on branch codex/uni-2774-world-playtest in CleanExpo/Unite-Group: that reducer's command/revision/replay model is the contract; port its semantics, do not fork its meaning.
 908:   21: - Architecture rule: ONE WORLD STATE, MANY RENDERERS. World state and all rules live in a headless, deterministic, event-sourced service (TypeScript, in Unite-Group apps/web behind an API route, fictional data, test identity). The Godot client renders, captures input and sends commands; it never owns a rule. Mission Control's World tab reads the same state. Define the JSON schema once in a shared package and generate the GDScript types from it.
 909:   22: 
 910:   23: ## STEP 3 â€” THE AGENT PLAYTEST HARNESS (build this before any level)
 911:   24: - A DebugConsole autoload, compiled out of player builds, reachable from user args after `--`: `--level=<id>`, `--state=<json file>`, `--weather=<id>`, `--give=<equipment>`, `--goto=<decision id>`, `--photo=<dir>`, `--script=<run file>`.
 912:   25: - Scripted runs: a run file lists actions (walk to, inspect, choose A/B/C/D, place equipment, wait N game-hours) and expected world-state assertions. Runner exits non-zero on any failed assertion.
 913:   26: - Filming: run every acceptance script with `godot --path . --write-movie receipts/<level>/run.avi --fixed-fps 30 --quit-after N -- --script=...`; also write PNG checkpoints. Convert with FFmpeg. Read the frames yourself before claiming anything visual.
 914:   27: - Unit tests: gdUnit4 headless for client logic; the service's own test suite for rules. Material audit script: fails any mesh lacking base colour, normal and roughness maps. Performance script: fails any level under 60 fps average at 1080p medium on this machine.
 915:   28: 
 916:   29: ## STEP 4 â€” LEVELS, IN ORDER, ONE AT A TIME (never stop at the end of one; select the next)
 917:   30: Tier A (vertical slice): 1 Home base starter Â· 2 Claim site residential water loss Â· 3 Equipment placement Â· 4 Documentation and evidence Â· 5 CARSI Campus one room Â· 6 Regional map Queensland Â· 7 Mission Control twin Â· 8 First session technician.
 918:   31: Tier B (content complete): 9 Home base established Â· 10 Home base specialist Â· 11 Home base network Â· 12 NRPG Headquarters Â· 13 Disaster Recovery centre Â· 14 Synthex Media Â· 15 Equipment and supplier bay Â· 16 Events and Demo Day hall Â· 17 Claim sites loss set (12 scenarios Ã— 3 tiers, data-driven from the room kit) Â· 18 Owner pathway Â· 19 Admin and estimator pathways Â· 20 Interlocking claim.
 919:   32: Tier C (polish): 21 Art direction pass Â· 22 Performance and presets.
 920:   33: Tier D (integration, blocked on founder rulings): 23 Identity and resume Â· 24 Learning and community records.
 921:   34: Done test per level and the full manifest: docs/LEVEL_MANIFEST.md, copied from the founder's plan. A level is DONE only when: its scripted acceptance run passes on film; the material, performance and rules tests pass; a Codex cross-vendor review of the level's code and frames returns no blocking finding; and the commit message carries the receipt paths.
 922:   35: 
 923:   36: ## STEP 5 â€” QUALITY BAR (graded by the cross-vendor reviewer on the frames, every level)
 924:   37: 1. Physical sun and sky, soft shadows, distance haze, baked bounce light; no flat ambient.
 925:   38: 2. Every surface physically based with real roughness and normal maps; no grey placeholders, no visible tiling at walking distance.
 926:   39: 3. One shared environment: volumetric fog, screen-space reflections, glow, ambient occlusion, AgX grading; no level overrides it.
 927:   40: 4. Recognisable restoration equipment, trucks and signage with Unite-Group branding; no placeholder cubes in a filmed run.
 928:   41: 5. Staffed activity: figures at work, vehicles moving, machines running with sound.
 929:   42: 6. Owner camera: high wide shot that tilts and zooms to a building; technician camera: first person with hands and tools.
 930:   43: 7. One HUD theme from the Experience Platform tokens: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities), four-stat header, Current Mission, Training Prompt, Staff Development and Next Opportunity panels, decision card with four options and their stated effects (drying time, cost, client satisfaction, reputation).
 931:   44: Overrides: Australian and New Zealand addresses, AUD, local time. Never the words "certified" or "ready for certification" against a person; use learned / simulated / demonstrated / verified. NRPG is the National Restoration Professionals Group. Reputation, business credits, capability and industry contribution are four separate values, all labelled simulation.
 932:   45: 
 933:   46: ## STEP 6 â€” ASSETS (free or already paid for; nothing generated locally)
 934:   47: - Textures and skies: Poly Haven (CC0). Buildings and rooms: a modular kit you model in Blender and reuse for every level. Equipment, vehicles, props: image-to-3D via the Higgsfield generate_3d tool within the current plan balance first; TRELLIS.2-4B or Hunyuan3D 2.1 on a free Hugging Face Space second. Clean and reduce every generated mesh in Blender headless; optimise glTF with gltf-transform. Characters: first-person hands and tools, small yard figures, HUD portraits; no rigged hero characters in this run. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 935:   48: 
 936:   49: ## STEP 7 â€” RECEIPTS AND REPORTING
 937:   50: - Per level: receipts/<level>/ holds run.avi, checkpoint PNGs, test results, material and performance reports, and the Codex review. Commit per verified level. Open one draft PR per tier with the receipts linked; never mark ready.
 938:   51: - After each level, post a comment on Linear UNI-2774 (Linear tool if available; otherwise append to docs/RECEIPTS.md) stating what passed, what failed, and the next level. Keep docs/HANDOFF.md current so a fresh session resumes without this block.
 939:   52: 
 940:   53: ## STOP CONDITIONS (halt and report; do not guess)
 941:   54: 1. Money: any purchase, cloud GPU, credits beyond the plan balance, paid asset or plugin.
 942:   55: 2. Credentials: any sign-in you do not already hold.
 943:   56: 3. Identity: level 23 waits for the founder's ruling.
 944:   57: 4. Production: nothing published, promoted or sent to players.
 945:   58: 5. Founder intent: a rule Spec 03 does not state, or a conflict between sources, goes to DECISION_REGISTER.md and you move to the next level.
 946:   59: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue on a level that does not depend on it.
 947:   60: 
 948:   61: ## CONTINUATION
 949:   62: - You do not stop at the end of a level. After every DONE, re-read docs/LEVEL_MANIFEST.md, select the next level, and continue. You stop only on a stop condition above or when every level not blocked on a founder ruling reads DONE.
 950: FILE: docs/PLAN.md
 951:    1: # PLAN â€” Round 0 execution plan (for review)
 952:    2: 
 953:    3: Scope: build Restoration World as a Godot 4.7 desktop client on fictional data and a test identity, per docs/BRIEF.md.
 954:    4: 
 955:    5: Order of work:
 956:    6: 1. Repo CleanExpo/Restoration-World (private, created). Clone to D:\RestorationWorld. Branch protection on main: PR required, review workflow required, no force push, no auto-merge.
 957:    7: 2. Toolchain via winget and npm. Hardware check and Forward+ / Direct3D 12 fallback recorded in receipts/hardware.md.
 958:    8: 3. Five design documents under docs/, each citing Spec 03, reconciled with the scenario.ts reducer on codex/uni-2774-world-playtest.
 959:    9: 4. Shared world-state service and JSON schema (headless, deterministic, event-sourced), then the Godot client as a renderer only.
 960:   10: 5. Playtest harness (DebugConsole, scripted runs, filming, material and performance audits) before any level.
 961:   11: 6. Levels 1 to 24 in the order in BRIEF.md. Each level DONE only with on-film acceptance, passing tests and a clean cross-vendor review. One draft PR per tier, never marked ready.
 962:   12: 
 963:   13: Known gaps this plan does not resolve:
 964:   14: - Founder rulings pending: engine visual ceiling (Godot vs 16 GB Unreal), build-order jump, identity model, technician-first order, the 21 vs 24 module count, approval of the five design documents.
 965:   15: - Level 23 is blocked on identity. Level 24 depends on learning records.
 966:   16: - Release to Paying Clients is out of scope until founder playtest sign-off on staging.
 967:   17: - The CI status of CleanExpo/Unite-Group main is unverified (2 October run red; 5 October commit may have cleared it).
 968: receipts\round0-codex.md
 969: docs\PLAN.md
 970: docs\BRIEF.md
 971: 
 972:  exited 1 in 339ms:
 973: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 974: # Global Session Rules
 975: 
 976: ## Token Economy
 977: - Prefer targeted file reads (offset/limit) over full-file reads.
 978: - Do not re-read files you just wrote or edited â€” the tool confirms success.
 979: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
 980: - Batch related edits into a single Edit call when they are in the same file region.
 981: 
 982: ## Communication
 983: - Lead with the action, not the explanation.
 984: - When reporting completion, state what changed and what was verified. Skip narration.
 985: - Use todo lists for multi-step tasks. Mark items complete as you go.
 986: 
 987: ## Context Preservation
 988: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
 989: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
 990: - When context pressure is high: proactively suggest compaction after saving state.
 991: 
 992: ## Verification
 993: - Always run the project's type-check command after code changes.
 994: - Run relevant tests before claiming completion.
 995: - Read source files before making claims about code you haven't seen.
 996: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 997: # Global Session Rules
 998: 
 999: ## Token Economy
1000: - Prefer targeted file reads (offset/limit) over full-file reads.
1001: - Do not re-read files you just wrote or edited â€” the tool confirms success.
1002: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
1003: - Batch related edits into a single Edit call when they are in the same file region.
1004: 
1005: ## Communication
1006: - Lead with the action, not the explanation.
1007: - When reporting completion, state what changed and what was verified. Skip narration.
1008: - Use todo lists for multi-step tasks. Mark items complete as you go.
1009: 
1010: ## Context Preservation
1011: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
1012: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
1013: - When context pressure is high: proactively suggest compaction after saving state.
1014: 
1015: ## Verification
1016: - Always run the project's type-check command after code changes.
1017: - Run relevant tests before claiming completion.
1018: - Read source files before making claims about code you haven't seen.
1019: OMX explore setting: 1
1020: 
1021: C:\Users\Disaster Recovery 4/.codex/skills\security-review\SKILL.md
1022: C:\Users\Disaster Recovery 4/.codex/skills\code-review\SKILL.md
1023: 
1024: 
1025: 
1026: exec
1027: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'receipts/round0-codex.md' -Encoding UTF8; omx explore --prompt \"Read-only lookup: locate authoritative Project 3B Spec 03 Restoration World 3D/Game/XR, Spec 06 harness, Founder Master Intent v1.2, LEVEL_MANIFEST.md, and governance skill paths enforcer, self-improvement-charter, autonomy-ladder, proof-discipline, standing-loop. Search workspace and targeted local ~/.claude/skills and nearby project directories. Return only matching paths and whether sources are absent; do not read credentials, execute scripts, mutate files, or perform network calls.\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
1028: Error: [explore] cargo was not found. Install a Rust toolchain, use a compatible packaged omx-explore prebuilt, or set OMX_EXPLORE_BIN to a prebuilt harness binary.
1029: 
1030: exec
1031: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$skillRoot = Join-Path $env:USERPROFILE '"'.claude/skills'; foreach ("'$s in @('"'enforcer','self-improvement-charter','autonomy-ladder','proof-discipline','standing-loop')) { "'$p = Join-Path $skillRoot "$s/SKILL.md"; if (Test-Path -LiteralPath $p) { Write-Output "FOUND: $p" } else { Write-Output "ABSENT: $p" } }; Get-ChildItem -LiteralPath (Split-Path -Parent (Get-Location)) -Directory -Name | Select-Object -First 35; if (Test-Path -LiteralPath '"'D:/RestorationWorld') { rg --files --hidden 'D:/RestorationWorld' -g '"'!node_modules'"' -g '"'!.git'"' -g '*SPEC*' -g '*Spec*' -g '*MANIFEST*' -g '*INTENT*' -g '*Intent*' }; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
1032:  exited 1 in 288ms:
1033: ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\enforcer\SKILL.md
1034: ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\self-improvement-charter\SKILL.md
1035: FOUND: C:\Users\Disaster Recovery 4\.claude\skills\autonomy-ladder\SKILL.md
1036: FOUND: C:\Users\Disaster Recovery 4\.claude\skills\proof-discipline\SKILL.md
1037: ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\standing-loop\SKILL.md
1038: %USERPROFILE%
1039: .adal
1040: .agent-browser
1041: .agents
1042: .antigravity
1043: .app-store
1044: .augment
1045: .aws
1046: .azure
1047: .bb9
1048: .beads
1049: .bun
1050: .cache
1051: .cagent
1052: .cerebrex
1053: .claude
1054: .claude-desktop
1055: .claude-flow
1056: .claude-mock
1057: .claude-profiles
1058: .claude-server-commander
1059: .claude-server-commander-logs
1060: .cli-proxy-api
1061: .cline
1062: .codebuddy
1063: .codeium
1064: .codex
1065: .commandcode
1066: .composio
1067: .config
1068: .continue
1069: .convex
1070: .copilot
1071: .cua-driver
1072: .cursor
1073: fatal: not a git repository (or any of the parent directories): .git
1074: 
1075: codex
1076: The plan leaves several founder rulings unresolved while scheduling the full build, and its Done gate depends on a missing level manifest. I’m checking the referenced authority sources before judging Spec 03 compliance.
1077: mcp: codex_apps/linear.search started
1078: mcp: codex_apps/google_drive.search started
1079: mcp: codex_apps/linear.get_issue started
1080: mcp: codex_apps/linear.search started
1081: exec
1082: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'rg --files --hidden "$env:USERPROFILE/.claude" -g '"'*enforcer*' -g '*charter*' -g '*standing-loop*' -g '*03*' -g '*MANIFEST*' -g '"'!node_modules'"' -g '"'!cache'"' -g '"'!projects'"' -g '"'!file-history'"' 2>"'$null | Select-Object -First 25' in C:\Users\Disaster Recovery 4\restoration-world-r0
1083:  succeeded in 284ms:
1084: C:\Users\Disaster Recovery 4/.claude\settings.json.bak-dedupe-20260829-203515
1085: C:\Users\Disaster Recovery 4/.claude\hooks\Stop\03_quality_gate.py
1086: C:\Users\Disaster Recovery 4/.claude\settings.json.bak.20260829-203424
1087: C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\score.py.bak-h0103
1088: C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\probes.py.bak-h0103
1089: C:\Users\Disaster Recovery 4/.claude\skills\enforcement-loop\install\03_quality_gate.py
1090: C:\Users\Disaster Recovery 4/.claude\skills\engineering-requirements\harness\fixture\supabase\migrations\003_rls_fix.sql
1091: 
1092: mcp: codex_apps/linear.get_issue (completed)
1093: mcp: codex_apps/linear.search (completed)
1094: mcp: codex_apps/linear.search (completed)
1095: mcp: codex_apps/google_drive.search (completed)
1096: mcp: codex_apps/linear.get_document started
1097: mcp: codex_apps/linear.get_document started
1098: mcp: codex_apps/linear.get_document (completed)
1099: mcp: codex_apps/linear.get_document (completed)
1100: web search: 
1101: web search: site.godotengine.org/releases 4.7 stable ...
1102: codex
1103: I retrieved Spec 03, Spec 06, and Founder Master Intent v1.2. Spec 03 requires safeguards that the plan does not put into its acceptance gate, including role permissions, scoring fairness, accessible alternatives, and simulation/evidence separation. I also found concrete false-Done paths: a recording can end before its final assertion, and editor tests do not prove that debug overrides are absent from the exported client.
1104: web search: 
1105: web search: https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html
1106: codex
1107: **Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**
1108: 
1109: I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1110: 
1111: Blocking findings:
1112: 
1113: 1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
1114: 
1115: 2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.
1116: 
1117: 3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
1118: 
1119: 4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1120: 
1121: 5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1122: 
1123: 6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
1124: 
1125: 7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.
1126: 
1127: 8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1128: 
1129: 9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.
1130: 
1131: 10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
1132: 
1133: Non-blocking findings:
1134: 
1135: - **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1136: - **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
1137: - **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
1138: - **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1139: - **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
1140: - **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.
1141: 
1142: Read-only review; no implementation, builds, spending or publishing performed.
1143: tokens used
1144: 85,456
1145: **Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**
1146: 
1147: I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1148: 
1149: Blocking findings:
1150: 
1151: 1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
1152: 
1153: 2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.
1154: 
1155: 3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
1156: 
1157: 4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1158: 
1159: 5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1160: 
1161: 6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
1162: 
1163: 7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.
1164: 
1165: 8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1166: 
1167: 9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.
1168: 
1169: 10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
1170: 
1171: Non-blocking findings:
1172: 
1173: - **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1174: - **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
1175: - **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
1176: - **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1177: - **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
1178: - **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.
1179: 
1180: Read-only review; no implementation, builds, spending or publishing performed.
1181: Reading additional input from stdin...
1182: OpenAI Codex v0.160.1
1183: --------
1184: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
1185: model: gpt-6.1-sol
1186: provider: openai
1187: approval: never
1188: sandbox: danger-full-access
1189: reasoning effort: high
1190: reasoning summaries: none
1191: session id: 01a11fd7-311c-7b53-8f27-bb0f792ea59d
1192: --------
1193: user
1194: Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. Previous round 0 blocking findings were: unresolved authority contradictions; governance skills not located; no authoritative level manifest; Spec 03 coverage gaps; a truncated acceptance run can pass; debug exclusion unproven; receipts not bound to code; evidence wording undefined; asset cost boundary unclear; continuation crossing blocked dependencies. Check whether each is now fixed. List remaining blocking findings and non-blocking findings. Note any that depend on founder decisions.
1195: codex
1196: I’ll review the four documents against each round 0 finding, check their supporting references, and separate remaining blockers from advisory issues and founder decisions.
1197: exec
1198: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g SKILL.md -g BRIEF.md -g PLAN.md -g LEVEL_MANIFEST.md -g GOVERNANCE.md -g '*03*' -g '"'!node_modules'"' -g '"'!.git'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
1199:  succeeded in 282ms:
1200: 
1201: docs\PLAN.md
1202: docs\LEVEL_MANIFEST.md
1203: docs\GOVERNANCE.md
1204: docs\BRIEF.md
1205: Path                                             
1206: ----                                             
1207: C:\Users\Disaster Recovery 4\restoration-world-r0
1208: 
1209: 
1210: 
1211: exec
1212: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content docs/BRIEF.md; Get-Content docs/PLAN.md; Get-Content docs/LEVEL_MANIFEST.md; Get-Content docs/GOVERNANCE.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
1213:  succeeded in 278ms:
1214: # RESTORATION WORLD â€” BRIEF v1.1 (Godot 4.7 client, staged build)
1215: 
1216: ## AUTHORITY
1217: - Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
1218: - Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
1219: - Routing: subscription lanes only. No paid API keys. No spend.
1220: - Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
1221: - Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.
1222: 
1223: ## ROUND 0 / ROUND 1 â€” CROSS-VENDOR REVIEW GATE
1224: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
1225: - Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
1226: - Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
1227: - The review does not certify the build. It gates the next phase only.
1228: 
1229: ## FOUNDER RULINGS OPEN (blocking)
1230: 1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
1231: 2. Build-order jump on fictional data: recommended yes, playable slice only.
1232: 3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
1233: 4. Technician-first order: recommended yes.
1234: 5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
1235: 6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.
1236: 
1237: ## ARCHITECTURE RULE
1238: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
1239: - The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
1240: - Mission Control's World tab reads the same state.
1241: - JSON schema defined once in a shared package; GDScript types generated from it.
1242: 
1243: ## PLAYTEST HARNESS (before any level)
1244: - DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
1245: - Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
1246: - Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
1247: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
1248: - Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.
1249: 
1250: ## LEVELS
1251: - Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
1252: - Tier D (23â€“24) blocked on founder rulings 3 and 5.
1253: - A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
1254: - Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.
1255: 
1256: ## QUALITY BAR
1257: - The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
1258: - Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
1259: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
1260: - Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.
1261: 
1262: ## ASSETS
1263: - Textures and skies: Poly Haven (CC0), licence recorded per file.
1264: - Buildings and rooms: modular kit modelled in Blender.
1265: - Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
1266: - Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
1267: 
1268: ## RECEIPTS AND REPORTING
1269: - receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
1270: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
1271: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.
1272: 
1273: ## STOP CONDITIONS
1274: 1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
1275: 2. Credentials: any sign-in the agent does not already hold.
1276: 3. Identity: level 23 waits for ruling 3.
1277: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
1278: 5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
1279: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
1280: 7. Governance not located (see GOVERNANCE.md): no protected action.
1281: # PLAN v1.1 â€” Round 1 execution plan (for review)
1282: 
1283: Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).
1284: 
1285: Status gates (in order; a later phase may not start until the earlier one is closed):
1286: 
1287: Phase 0 â€” Local preparation (allowed now; local and reversible)
1288: - Create docs/ files (this plan, brief, manifest, governance status).
1289: - Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
1290: - Install nothing. No spending. No network writes.
1291: 
1292: Phase 1 â€” Authority closure (blocks everything after it)
1293: - Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
1294: - Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
1295: - Any decision not ruled stays blocked. Dependent levels stay blocked.
1296: 
1297: Phase 2 â€” Repository and toolchain (after Phase 1 and governance closed)
1298: - Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
1299: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
1300: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
1301: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
1302: 
1303: Phase 3 â€” Design and contracts
1304: - Five design documents under docs/, each citing the Spec 03 section it implements.
1305: - Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
1306: - Shared JSON schema; generated GDScript types.
1307: 
1308: Phase 4 â€” Harness before any level
1309: - DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
1310: - Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
1311: - Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
1312: - Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.
1313: 
1314: Phase 5 â€” Levels
1315: - Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
1316: - A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
1317: - Draft PR per tier. Never marked ready. Never auto-merged.
1318: 
1319: Phase 6 â€” Assets
1320: - Textures and skies: Poly Haven (CC0), recorded with licence per file.
1321: - Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
1322: - Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.
1323: 
1324: Stop conditions
1325: - Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
1326: - Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.
1327: 
1328: Known gaps this plan does not resolve (and must not be silently closed):
1329: - Founder decisions 1â€“6 (see brief).
1330: - Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
1331: - Governance skill locations.
1332: - CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
1333: # LEVEL MANIFEST â€” Restoration World (DRAFT v0.1, pending founder ratification)
1334: 
1335: Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1â€“9.15, 9A and 10â€“11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.
1336: 
1337: Rules for every level:
1338: - DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
1339: - A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
1340: - Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
1341: - Fictional data and test identity only, until founder ruling on identity (level 23).
1342: 
1343: ## Test IDs
1344: - ACC-n: scripted acceptance assertion for level n.
1345: - RUL-n: rules test in the world service (headless, deterministic).
1346: - MAT: material audit (base colour, normal, roughness maps on every mesh).
1347: - PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
1348: - FIL: film checkpoints (PNG frames read by the reviewer).
1349: 
1350: ---
1351: 
1352: ## TIER A â€” Vertical slice (levels 1â€“8)
1353: 
1354: ### Level 1 â€” Home base starter
1355: - Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
1356: - Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
1357: - Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
1358: - Film: FIL-1 three checkpoints (wide, office, equipment bay).
1359: 
1360: ### Level 2 â€” Claim site: residential water loss
1361: - Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
1362: - Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
1363: - Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.
1364: 
1365: ### Level 3 â€” Equipment placement
1366: - Covers: 9.1C drying, 9.9 consequence (wrong equipment â†’ slower drying / higher cost), 9A equipment recognition.
1367: - Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
1368: - Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.
1369: 
1370: ### Level 4 â€” Documentation and evidence
1371: - Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
1372: - Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
1373: - Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).
1374: 
1375: ### Level 5 â€” CARSI Campus, one room
1376: - Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
1377: - Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
1378: - Rules: RUL-5 evidence ladder transitions are enforced: LEARNED â†’ REMEMBERED â†’ SIMULATED â†’ DEMONSTRATED â†’ VERIFIED; no skipping.
1379: 
1380: ### Level 6 â€” Regional map, Queensland
1381: - Covers: 9.3I regional map, 9.3 navigation grammar (WORLD â†’ REGION).
1382: - Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
1383: - Rules: RUL-6 map markers come from service state.
1384: 
1385: ### Level 7 â€” Mission Control twin
1386: - Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE â†’ MANY RENDERERS".
1387: - Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
1388: - Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.
1389: 
1390: ### Level 8 â€” First session technician
1391: - Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
1392: - Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
1393: - Rules: RUL-8 progressive profiling: no registration wall before the world is visible.
1394: 
1395: ---
1396: 
1397: ## TIER B â€” Content complete (levels 9â€“20)
1398: 
1399: ### Level 9 â€” Home base established
1400: - Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
1401: - Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).
1402: 
1403: ### Level 10 â€” Home base specialist
1404: - Covers: 9.4 role classes (specialist disciplines), 9.5 Technician â†’ Specialist path.
1405: - Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.
1406: 
1407: ### Level 11 â€” Home base network
1408: - Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
1409: - Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.
1410: 
1411: ### Level 12 â€” NRPG Headquarters / professional district
1412: - Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
1413: - Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).
1414: 
1415: ### Level 13 â€” Disaster Recovery centre
1416: - Covers: 9.3D consumer and demand layer, 9.5 Referral path.
1417: - Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).
1418: 
1419: ### Level 14 â€” Synthex Media / knowledge district
1420: - Covers: 9.3E, 11 community and moderation.
1421: - Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).
1422: 
1423: ### Level 15 â€” Equipment and supplier bay
1424: - Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
1425: - Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).
1426: 
1427: ### Level 16 â€” Events and Demo Day hall
1428: - Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
1429: - Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).
1430: 
1431: ### Level 17 â€” Claim sites loss set
1432: - Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
1433: - Acceptance: ACC-17 12 loss scenarios Ã— 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
1434: - Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.
1435: 
1436: ### Level 18 â€” Owner pathway
1437: - Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
1438: - Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.
1439: 
1440: ### Level 19 â€” Admin and estimator pathways
1441: - Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
1442: - Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.
1443: 
1444: ### Level 20 â€” Interlocking claim
1445: - Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
1446: - Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).
1447: 
1448: ---
1449: 
1450: ## TIER C â€” Polish (levels 21â€“22)
1451: 
1452: ### Level 21 â€” Art direction pass
1453: - Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
1454: - Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
1455: - Gate: MAT must pass on every mesh; the reviewer grades the frames.
1456: 
1457: ### Level 22 â€” Performance and presets
1458: - Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
1459: - Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.
1460: 
1461: ---
1462: 
1463: ## TIER D â€” Integration, blocked on founder rulings (levels 23â€“24)
1464: 
1465: ### Level 23 â€” Identity and resume
1466: - Blocked: identity model ruling (decision 3). Do not start.
1467: - Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.
1468: 
1469: ### Level 24 â€” Learning and community records
1470: - Blocked: depends on level 23 and the professional-evidence rules.
1471: - Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.
1472: 
1473: ---
1474: 
1475: ## Coverage table (Spec 03 requirements, where covered)
1476: 
1477: | Spec 03 section | Covered by | Status |
1478: |---|---|---|
1479: | 9.1 A consequence model | L2, L3 | covered |
1480: | 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
1481: | 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
1482: | 9.2 canonical 3D world | all | covered by brief architecture |
1483: | 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
1484: | 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
1485: | 9.4 role stacking | L23 | blocked on identity |
1486: | 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
1487: | 9.6 interlocking claims | L20 | covered |
1488: | 9.6A first session | L1, L8, L18 | covered |
1489: | 9.7 business fairness | L18 | covered |
1490: | 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
1491: | 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
1492: | 9.10 difficulty and replay | L17 | covered |
1493: | 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
1494: | 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
1495: | 9.13 business digital twin | L7 | covered |
1496: | 9.14 hub-and-instance | L1, L2, L11 | covered |
1497: | 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
1498: | 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
1499: | 10.1â€“10.4 economy and scoring | L4, L15, L16, L18 | covered |
1500: | 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |
1501: 
1502: GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.
1503: 
1504: ## Founder ratification required
1505: - Ratify or amend this manifest (decision 6 in the brief).
1506: - Assign or defer each GAP row.
1507: - Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
1508: # GOVERNANCE STATUS â€” checked from the desktop
1509: 
1510: Checked: 9 October, by the Codex review run and a direct check.
1511: 
1512: - Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
1513: - Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
1514: - A broader search of the home folder timed out and was not repeated.
1515: - Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.
1516: 
1517: Rule for this build:
1518: - No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
1519: - Until then the build may do only the local, reversible steps in PLAN.md Phase 0.
1520: 
1521: Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.
1522: 
1523: exec
1524: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"'; Get-ChildItem Env:USE_OMX_EXPLORE_CMD,Env:USERPROFILE -ErrorAction SilentlyContinue" in C:\Users\Disaster Recovery 4\restoration-world-r0
1525:  succeeded in 233ms:
1526: receipts\round1-codex.md
1527: receipts\round0-codex.md
1528: docs\PLAN.md
1529: docs\LEVEL_MANIFEST.md
1530: docs\GOVERNANCE.md
1531: docs\BRIEF.md
1532: 
1533: Name                           Value                                                                                   
1534: ----                           -----                                                                                   
1535: USE_OMX_EXPLORE_CMD            1                                                                                       
1536: USERPROFILE                    C:\Users\Disaster Recovery 4                                                            
1537: 
1538: 
1539: 
1540: exec
1541: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$docs = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$doc in $docs) { Write-Output "FILE: $doc"; $line = 0; Get-Content -Encoding UTF8 -LiteralPath $doc | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
1542:  succeeded in 298ms:
1543: FILE: docs/BRIEF.md
1544:    1: # RESTORATION WORLD — BRIEF v1.1 (Godot 4.7 client, staged build)
1545:    2: 
1546:    3: ## AUTHORITY
1547:    4: - Authorised: every step the PLAN allows, done by the agent on this machine (winget, npm, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
1548:    5: - Governance BEFORE any protected action: enforcer, self-improvement-charter and standing-loop must be located and their paths written to docs/GOVERNANCE.md. Until then, only PLAN Phase 0 runs. A denied gated action is terminal.
1549:    6: - Routing: subscription lanes only. No paid API keys. No spend.
1550:    7: - Source order: Founder Master Intent v1.2 (Google Drive) > Linear "Project $3B Spec 03" > Spec 06 > Linear UNI-2774 > this brief and its manifest. A conflict stops the affected unit and is written to DECISION_REGISTER.md.
1551:    8: - Founder rulings are NOT made by this brief. The five open decisions and the manifest are founder-owned. Any work depending on an unruled decision stays blocked.
1552:    9: 
1553:   10: ## ROUND 0 / ROUND 1 — CROSS-VENDOR REVIEW GATE
1554:   11: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
1555:   12: - Run: `codex exec` with stdin closed, reviewing as an adversarial senior game-engineering reviewer. Output to receipts/roundN-codex.md.
1556:   13: - Blocking findings halt the build. Up to three rounds. Still blocking after three: stop and report.
1557:   14: - The review does not certify the build. It gates the next phase only.
1558:   15: 
1559:   16: ## FOUNDER RULINGS OPEN (blocking)
1560:   17: 1. Engine ceiling: Godot 4.7 (recommended) vs Unreal with a 16 GB card.
1561:   18: 2. Build-order jump on fictional data: recommended yes, playable slice only.
1562:   19: 3. Identity model for proofs 1 and 10: recommended one local fictional identity. Level 23 stays blocked.
1563:   20: 4. Technician-first order: recommended yes.
1564:   21: 5. Module count: 21-module NRPG onboarding (Spec 03 9.5) vs 24 build levels (manifest). Recommended: treat as two different things; confirm.
1565:   22: 6. Ratify LEVEL_MANIFEST.md and assign or defer each GAP row.
1566:   23: 
1567:   24: ## ARCHITECTURE RULE
1568:   25: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
1569:   26: - The service reproduces the scenario.ts reducer semantics (command, expectedRevision, replay). Parity is tested end to end: one command list gives identical state in the reducer and the service, including revision-conflict and replay cases.
1570:   27: - Mission Control's World tab reads the same state.
1571:   28: - JSON schema defined once in a shared package; GDScript types generated from it.
1572:   29: 
1573:   30: ## PLAYTEST HARNESS (before any level)
1574:   31: - DebugConsole autoload, compiled out of player builds. Verified by a release-export scan: the exported client must contain no debug commands or symbols, or the build fails.
1575:   32: - Privileged controls (state, equipment, goto injection) target an isolated test service only. Normal commands still pass server-side permission and revision checks. Negative tests cover both.
1576:   33: - Scripted runs end with a terminal completion record stating actions run and assertions run. The runner rejects any run whose counts do not match the file, and any missing required checkpoint. A run that ends early cannot pass.
1577:   34: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark with warm-up, fixed duration, identical settings and frame-time percentiles (1% lows as well as average).
1578:   35: - Material audit checks textures semantically: correct roughness channel, normal orientation, scale and tiling, not just presence.
1579:   36: 
1580:   37: ## LEVELS
1581:   38: - Levels, tests and coverage are defined only in docs/LEVEL_MANIFEST.md. Do not reorder. Do not invent levels.
1582:   39: - Tier D (23–24) blocked on founder rulings 3 and 5.
1583:   40: - A level is DONE only when every manifest rule for it passes, with receipts bound to commit SHA. Receipts are invalidated by any change to client code, service code, schema, scenario data, assets or settings.
1584:   41: - Continuation: after a DONE, select the next level whose prerequisites are DONE and not blocked. Never cross a blocked dependency. Mark blocked levels as BLOCKED with the reason.
1585:   42: 
1586:   43: ## QUALITY BAR
1587:   44: - The reviewer grades the frames for each level against: physical sun and sky with soft shadows and haze; PBR surfaces with real roughness and normal maps; one shared environment (volumetric fog, reflections, glow, AO, AgX); recognisable restoration equipment and Unite-Group branding; staffed activity and sound; owner wide camera and technician first-person camera; one HUD theme from the Experience Platform tokens.
1588:   45: - Language: Australian and New Zealand addresses, AUD, local time. Never "certified" or "ready for certification" against a person. Use learned / remembered / simulated / demonstrated / verified only with the evidence rule in manifest and Spec 03 9.12.
1589:   46: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values.
1590:   47: - Simulated scores never create professional status. Technical review of hazard content is required before any content level is DONE; the reviewer records who checked which source and version.
1591:   48: 
1592:   49: ## ASSETS
1593:   50: - Textures and skies: Poly Haven (CC0), licence recorded per file.
1594:   51: - Buildings and rooms: modular kit modelled in Blender.
1595:   52: - Equipment and props: Higgsfield generate_3d only within the confirmed plan balance with no overage (money rule); otherwise stop. TRELLIS.2-4B or Hunyuan3D 2.1 on a Hugging Face Space second. Each asset's provider terms and output licence recorded. Free is not a licence.
1596:   53: - Clean and reduce in Blender headless; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
1597:   54: 
1598:   55: ## RECEIPTS AND REPORTING
1599:   56: - receipts/<level>/ holds the run recording, checkpoint PNGs, completion record, test results, material and performance reports, and the cross-vendor review. Each receipt names the commit SHA it certifies.
1600:   57: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
1601:   58: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md; post on Linear UNI-2774 if the Linear tool is connected.
1602:   59: 
1603:   60: ## STOP CONDITIONS
1604:   61: 1. Money: any purchase, cloud GPU, credits beyond plan balance, paid asset or plugin.
1605:   62: 2. Credentials: any sign-in the agent does not already hold.
1606:   63: 3. Identity: level 23 waits for ruling 3.
1607:   64: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
1608:   65: 5. Founder intent: a conflict or a rule Spec 03 does not state goes to DECISION_REGISTER.md. The affected unit stops; independent units continue.
1609:   66: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue only on levels that do not depend on it.
1610:   67: 7. Governance not located (see GOVERNANCE.md): no protected action.
1611: FILE: docs/PLAN.md
1612:    1: # PLAN v1.1 — Round 1 execution plan (for review)
1613:    2: 
1614:    3: Scope: Restoration World as a Godot 4.7 desktop client, fictional data and test identity only, built to LEVEL_MANIFEST.md (draft, pending founder ratification).
1615:    4: 
1616:    5: Status gates (in order; a later phase may not start until the earlier one is closed):
1617:    6: 
1618:    7: Phase 0 — Local preparation (allowed now; local and reversible)
1619:    8: - Create docs/ files (this plan, brief, manifest, governance status).
1620:    9: - Record governance status in docs/GOVERNANCE.md. Locate enforcer, self-improvement-charter, standing-loop; or founder confirms replacements.
1621:   10: - Install nothing. No spending. No network writes.
1622:   11: 
1623:   12: Phase 1 — Authority closure (blocks everything after it)
1624:   13: - Founder ratifies LEVEL_MANIFEST.md (decision 6) and assigns or defers every GAP row.
1625:   14: - Founder rules the five open decisions: engine ceiling (Godot vs Unreal), build-order jump, identity model, technician-first order, module count (21 vs 24).
1626:   15: - Any decision not ruled stays blocked. Dependent levels stay blocked.
1627:   16: 
1628:   17: Phase 2 — Repository and toolchain (after Phase 1 and governance closed)
1629:   18: - Repo CleanExpo/Restoration-World exists (created 9 October, private). Protect main: PR required, review workflow required, no force push, no auto-merge.
1630:   19: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs by search). Install @gltf-transform/cli via npm. Add gdUnit4.
1631:   20: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon version, CLI versions. No "latest" defaults.
1632:   21: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
1633:   22: 
1634:   23: Phase 3 — Design and contracts
1635:   24: - Five design documents under docs/, each citing the Spec 03 section it implements.
1636:   25: - Reconcile with scenario.ts (codex/uni-2774-world-playtest) command, revision and replay model. Parity test: the same command list yields the same state in the reducer and in the new service.
1637:   26: - Shared JSON schema; generated GDScript types.
1638:   27: 
1639:   28: Phase 4 — Harness before any level
1640:   29: - DebugConsole compiled out of player builds. Release-export verification: export a client, scan for debug symbols and commands, fail if found. Negative tests for privileged controls.
1641:   30: - Fixture injection targets an isolated test service only. Normal commands still pass server-side permission and revision checks.
1642:   31: - Run files must end with a terminal completion record listing actions run and assertions run. The runner rejects a run where the count does not match the file. Required checkpoints must exist.
1643:   32: - Filming uses Movie Maker for the record only. Performance uses a separate live benchmark: warm-up, fixed duration, identical settings, frame-time percentiles.
1644:   33: 
1645:   34: Phase 5 — Levels
1646:   35: - Levels in LEVEL_MANIFEST.md order. Level 23 and 24 stay blocked until founder identity ruling.
1647:   36: - A level is DONE only per the manifest rules. Receipts are bound to commit SHA and invalidated when the client code, service code, schema, scenario data, assets or settings change.
1648:   37: - Draft PR per tier. Never marked ready. Never auto-merged.
1649:   38: 
1650:   39: Phase 6 — Assets
1651:   40: - Textures and skies: Poly Haven (CC0), recorded with licence per file.
1652:   41: - Image-to-3D: Higgsfield generate_3d only if the plan balance covers it and the call is confirmed free of overage. Otherwise stop (money rule). Hugging Face Spaces second; record each provider's terms and output licence per asset. "Free" is not a redistribution licence.
1653:   42: - Clean and reduce meshes in Blender headless; glTF optimisation via gltf-transform.
1654:   43: 
1655:   44: Stop conditions
1656:   45: - Money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds.
1657:   46: - Staging sign-off does NOT authorise release to Paying Clients. That is a separate founder action.
1658:   47: 
1659:   48: Known gaps this plan does not resolve (and must not be silently closed):
1660:   49: - Founder decisions 1–6 (see brief).
1661:   50: - Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
1662:   51: - Governance skill locations.
1663:   52: - CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
1664: FILE: docs/LEVEL_MANIFEST.md
1665:    1: # LEVEL MANIFEST — Restoration World (DRAFT v0.1, pending founder ratification)
1666:    2: 
1667:    3: Status: DRAFT. Built from the Game build plan in the Restoration World brief and checked against Spec 03 sections 9.1–9.15, 9A and 10–11. Not yet ratified by the founder. Until ratified, every level is "draft" and no level may be marked DONE. Ratifying this file is founder decision 6.
1668:    4: 
1669:    5: Rules for every level:
1670:    6: - DONE requires all of: acceptance run passes on film with a completion record; material, performance and rules tests pass; cross-vendor review of code and frames returns no blocking finding; receipts bound to commit SHA (see BRIEF Step 7).
1671:    7: - A level's acceptance run fails if it ends before its final assertion (expected action count and assertion count must match).
1672:    8: - Every Spec 03 requirement a level claims must appear in its "Covers" line with a test ID. Requirements no level covers are listed in the coverage table at the end and are blocked, not silently dropped.
1673:    9: - Fictional data and test identity only, until founder ruling on identity (level 23).
1674:   10: 
1675:   11: ## Test IDs
1676:   12: - ACC-n: scripted acceptance assertion for level n.
1677:   13: - RUL-n: rules test in the world service (headless, deterministic).
1678:   14: - MAT: material audit (base colour, normal, roughness maps on every mesh).
1679:   15: - PRF: performance (live wall-clock benchmark, warm-up, frame-time percentiles, not Movie Maker footage).
1680:   16: - FIL: film checkpoints (PNG frames read by the reviewer).
1681:   17: 
1682:   18: ---
1683:   19: 
1684:   20: ## TIER A — Vertical slice (levels 1–8)
1685:   21: 
1686:   22: ### Level 1 — Home base starter
1687:   23: - Pathway: business owner (Business Owner Path step: business / warehouse created). Covers: 9.3A, 9.6A (business owner first session), 9.2 one world state.
1688:   24: - Acceptance: ACC-1 owner spawns in a home base with office, dispatch, equipment bay, vehicle area, drying storage. ACC-1b the owner camera shows high wide shot tilting to the building. ACC-1c the HUD shows the six-item top nav and four-stat header.
1689:   25: - Rules: RUL-1 home base state is created from the service, not hard-coded in the client.
1690:   26: - Film: FIL-1 three checkpoints (wide, office, equipment bay).
1691:   27: 
1692:   28: ### Level 2 — Claim site: residential water loss
1693:   29: - Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
1694:   30: - Acceptance: ACC-2 technician enters the instanced claim site from home base; ACC-2b a wet room is shown with moisture zones; ACC-2c the first decision card has four options with stated drying-time, cost, client-satisfaction and reputation effects; ACC-2d choosing an option changes world state and the consequence is visible.
1695:   31: - Rules: RUL-2 decision effects are computed by the service; the client shows them, does not compute them.
1696:   32: 
1697:   33: ### Level 3 — Equipment placement
1698:   34: - Covers: 9.1C drying, 9.9 consequence (wrong equipment → slower drying / higher cost), 9A equipment recognition.
1699:   35: - Acceptance: ACC-3 the player places a dehumidifier and an air mover; ACC-3b a wrong placement produces a slower drying curve and a cost consequence; ACC-3c the correct placement is shown as a consequence, not a right/wrong screen.
1700:   36: - Rules: RUL-3 drying progress is a function of placement and state, deterministic under replay.
1701:   37: 
1702:   38: ### Level 4 — Documentation and evidence
1703:   39: - Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
1704:   40: - Acceptance: ACC-4 the player records moisture readings and photos into the claim file; ACC-4b missing documentation lowers claim quality and creates admin rework; ACC-4c the UI labels the score "simulation" and shows no professional status.
1705:   41: - Rules: RUL-4 claim quality is explainable (each deduction traced to a rule).
1706:   42: 
1707:   43: ### Level 5 — CARSI Campus, one room
1708:   44: - Covers: 9.3B CARSI Campus, 9.6A learning from the scenario that exposed the gap, 10.3 learning weighting.
1709:   45: - Acceptance: ACC-5 a microlearning prompt is reachable from the claim without leaving context; ACC-5b completing it records LEARNED, not DEMONSTRATED; ACC-5c attendance alone earns less than demonstrated learning (RUL-5).
1710:   46: - Rules: RUL-5 evidence ladder transitions are enforced: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED; no skipping.
1711:   47: 
1712:   48: ### Level 6 — Regional map, Queensland
1713:   49: - Covers: 9.3I regional map, 9.3 navigation grammar (WORLD → REGION).
1714:   50: - Acceptance: ACC-6 the map zooms from Australia to Queensland; ACC-6b a claim cluster shows as a live operational marker; ACC-6c no decorative-only geography (every region shows operational data or is labelled as reference).
1715:   51: - Rules: RUL-6 map markers come from service state.
1716:   52: 
1717:   53: ### Level 7 — Mission Control twin
1718:   54: - Covers: 9.13 business digital twin (distinguishes verified, self-declared, simulated, inferred), 9.2 "ONE WORLD STATE → MANY RENDERERS".
1719:   55: - Acceptance: ACC-7 the owner view shows staff, equipment and capability with a provenance label on every value; ACC-7b the simulated values are visibly marked "simulation"; ACC-7c the twin reads the same state as the Mission Control World tab (parity test).
1720:   56: - Rules: RUL-7 provenance is required on every twin value; a value without provenance fails.
1721:   57: 
1722:   58: ### Level 8 — First session technician
1723:   59: - Covers: 9.6A first-session (new technician), 9.8 low friction, 9.4 role classes.
1724:   60: - Acceptance: ACC-8 within one session: identity confirmed, role identified, one realistic scenario, one meaningful decision, a visible consequence, a targeted learning prompt, visible progression, and a stated next step. The run must complete all eight steps; a missing step fails.
1725:   61: - Rules: RUL-8 progressive profiling: no registration wall before the world is visible.
1726:   62: 
1727:   63: ---
1728:   64: 
1729:   65: ## TIER B — Content complete (levels 9–20)
1730:   66: 
1731:   67: ### Level 9 — Home base established
1732:   68: - Covers: 9.3A evolution from capability and claims; 9.3A "do not make visual upgrades merely cosmetic".
1733:   69: - Acceptance: ACC-9 a capability milestone unlocks a real facility (e.g. decontamination area); ACC-9b a purely cosmetic change is refused by the rules (RUL-9).
1734:   70: 
1735:   71: ### Level 10 — Home base specialist
1736:   72: - Covers: 9.4 role classes (specialist disciplines), 9.5 Technician → Specialist path.
1737:   73: - Acceptance: ACC-10 a specialist division (for example water or mould) unlocks only after the matching evidence rung is reached.
1738:   74: 
1739:   75: ### Level 11 — Home base network
1740:   76: - Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
1741:   77: - Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.
1742:   78: 
1743:   79: ### Level 12 — NRPG Headquarters / professional district
1744:   80: - Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
1745:   81: - Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).
1746:   82: 
1747:   83: ### Level 13 — Disaster Recovery centre
1748:   84: - Covers: 9.3D consumer and demand layer, 9.5 Referral path.
1749:   85: - Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).
1750:   86: 
1751:   87: ### Level 14 — Synthex Media / knowledge district
1752:   88: - Covers: 9.3E, 11 community and moderation.
1753:   89: - Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).
1754:   90: 
1755:   91: ### Level 15 — Equipment and supplier bay
1756:   92: - Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
1757:   93: - Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).
1758:   94: 
1759:   95: ### Level 16 — Events and Demo Day hall
1760:   96: - Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
1761:   97: - Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).
1762:   98: 
1763:   99: ### Level 17 — Claim sites loss set
1764:  100: - Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
1765:  101: - Acceptance: ACC-17 12 loss scenarios × 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
1766:  102: - Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.
1767:  103: 
1768:  104: ### Level 18 — Owner pathway
1769:  105: - Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
1770:  106: - Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.
1771:  107: 
1772:  108: ### Level 19 — Admin and estimator pathways
1773:  109: - Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
1774:  110: - Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.
1775:  111: 
1776:  112: ### Level 20 — Interlocking claim
1777:  113: - Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
1778:  114: - Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).
1779:  115: 
1780:  116: ---
1781:  117: 
1782:  118: ## TIER C — Polish (levels 21–22)
1783:  119: 
1784:  120: ### Level 21 — Art direction pass
1785:  121: - Covers: 9.2 visual language (stylised-realistic industrial), quality bar from the brief Step 5.
1786:  122: - Acceptance: ACC-21 all eight quality-bar points pass on the reviewer's frames; ACC-21b no placeholder cubes in a filmed run.
1787:  123: - Gate: MAT must pass on every mesh; the reviewer grades the frames.
1788:  124: 
1789:  125: ### Level 22 — Performance and presets
1790:  126: - Covers: 9.2 "efficient enough for ordinary desktop/mobile hardware".
1791:  127: - Acceptance: PRF-22 live wall-clock benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported; warm-up and duration recorded; Movie Maker footage is not used as the performance proof.
1792:  128: 
1793:  129: ---
1794:  130: 
1795:  131: ## TIER D — Integration, blocked on founder rulings (levels 23–24)
1796:  132: 
1797:  133: ### Level 23 — Identity and resume
1798:  134: - Blocked: identity model ruling (decision 3). Do not start.
1799:  135: - Covers: 9.4 role stacking, 9.8 one identity, cross-device resume.
1800:  136: 
1801:  137: ### Level 24 — Learning and community records
1802:  138: - Blocked: depends on level 23 and the professional-evidence rules.
1803:  139: - Covers: 9.12 professional evidence, 11 community, moderation and defamation controls.
1804:  140: 
1805:  141: ---
1806:  142: 
1807:  143: ## Coverage table (Spec 03 requirements, where covered)
1808:  144: 
1809:  145: | Spec 03 section | Covered by | Status |
1810:  146: |---|---|---|
1811:  147: | 9.1 A consequence model | L2, L3 | covered |
1812:  148: | 9.1 B business development (staff, roster, training, succession) | L7 partial; full roster and succession not yet assigned | GAP: needs a level or a documented deferral |
1813:  149: | 9.1 C real restoration simulation | L2, L3, L4 | covered for water and drying; mould, fire, bio, asbestos, electrical, WHS not yet assigned | GAP |
1814:  150: | 9.2 canonical 3D world | all | covered by brief architecture |
1815:  151: | 9.3 navigation and districts | L1, L5, L6, L11, L12, L13, L14, L15, L16 | covered |
1816:  152: | 9.4 role classes (incl. temporary, placement, external provider, trainer, creator) | L8, L10, L18, L19 | GAP: temporary worker, work placement, external provider, trainer/mentor, creator not assigned |
1817:  153: | 9.4 role stacking | L23 | blocked on identity |
1818:  154: | 9.5 player pathways | L8, L18, L19, L12 | GAP: temporary, placement, external provider, returning professional, referral partner (partly via L12/L13) not assigned |
1819:  155: | 9.6 interlocking claims | L20 | covered |
1820:  156: | 9.6A first session | L1, L8, L18 | covered |
1821:  157: | 9.7 business fairness | L18 | covered |
1822:  158: | 9.8 low friction, no dark patterns | no explicit test | GAP: add RUL test for no streak penalty, no timers, no purchase-to-progress |
1823:  159: | 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
1824:  160: | 9.10 difficulty and replay | L17 | covered |
1825:  161: | 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
1826:  162: | 9.12 simulation vs professional evidence | L4, L5, L12 | covered |
1827:  163: | 9.13 business digital twin | L7 | covered |
1828:  164: | 9.14 hub-and-instance | L1, L2, L11 | covered |
1829:  165: | 9.15 scenario authoring | L17 | covered; review and publish governance not tested (GAP) |
1830:  166: | 9A spatial / XR | none | DEFERRED: explicitly out of this build; no XR claims |
1831:  167: | 10.1–10.4 economy and scoring | L4, L15, L16, L18 | covered |
1832:  168: | 11 events, Demo Days, community | L14, L16, L24 | partly covered; community moderation blocked to L24 |
1833:  169: 
1834:  170: GAP rows are blocked. They must be assigned a level or formally deferred by the founder before the manifest can be ratified. No GAP may be closed by a generic "tests pass" claim.
1835:  171: 
1836:  172: ## Founder ratification required
1837:  173: - Ratify or amend this manifest (decision 6 in the brief).
1838:  174: - Assign or defer each GAP row.
1839:  175: - Confirm the 24-level count versus the 21-module NRPG onboarding (decision 5).
1840: FILE: docs/GOVERNANCE.md
1841:    1: # GOVERNANCE STATUS — checked from the desktop
1842:    2: 
1843:    3: Checked: 9 October, by the Codex review run and a direct check.
1844:    4: 
1845:    5: - Found: autonomy-ladder and proof-discipline under the Windows user's .claude\skills folder.
1846:    6: - Not found at the expected path: enforcer, self-improvement-charter, standing-loop.
1847:    7: - A broader search of the home folder timed out and was not repeated.
1848:    8: - Related files exist under other names (for example enforcement-loop). These are NOT assumed equal to the required skills.
1849:    9: 
1850:   10: Rule for this build:
1851:   11: - No protected action (repo creation beyond the one approved, push, PR, deploy, purchase, credential use) runs until all five named skills are located and their paths are written here.
1852:   12: - Until then the build may do only the local, reversible steps in PLAN.md Phase 0.
1853:   13: 
1854:   14: Founder action needed: confirm the canonical location of enforcer, self-improvement-charter and standing-loop, or confirm that enforcement-loop replaces them.
1855: 
1856: exec
1857: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content -Encoding UTF8 receipts/round0-codex.md; Get-Content -Encoding UTF8 receipts/round1-codex.md; Get-Command omx -ErrorAction SilentlyContinue | Select-Object Source; $skillRoots = @('"'.codex/skills','.agents/skills', (Join-Path "'$env:USERPROFILE '"'.codex/skills'), (Join-Path "'$env:USERPROFILE '"'.agents/skills')); foreach ("'$skillRoot in $skillRoots) { if (Test-Path -LiteralPath $skillRoot) { rg --files --hidden -g SKILL.md $skillRoot | rg '"'code-review|analyze|enforcer|standing-loop|self-improvement-charter|autonomy-ladder|proof-discipline' } }" in C:\Users\Disaster Recovery 4\restoration-world-r0
1858: 
1859: C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md
1860: C:\Users\Disaster Recovery 4\.agents\skills\03-scope-boundary-enforcer\scope-boundary-enforcer\SKILL.md
1861: C:\Users\Disaster Recovery 4\.agents\skills\39-content-gap-analyzer\content-gap-analyzer\SKILL.md
1862: C:\Users\Disaster Recovery 4\.agents\skills\67-no-placeholder-enforcer\no-placeholder-enforcer\SKILL.md
1863: C:\Users\Disaster Recovery 4\.agents\skills\30-test-coverage-enforcer\test-coverage-enforcer\SKILL.md
1864: C:\Users\Disaster Recovery 4\.agents\skills\64-responsive-design-enforcer\responsive-design-enforcer\SKILL.md
1865: Source                                                  
1866: ------                                                  
1867: C:\Users\Disaster Recovery 4\AppData\Roaming\npm\omx.ps1
1868: 
1869: 
1870: 
1871: codex
1872: The revisions add clearer safeguards for truncated runs, receipts, and asset spending. Several earlier blockers are now explicitly gated but remain unresolved: founder authority, governance locations, and coverage gaps. I’m checking whether the acceptance rules and phase order can actually enforce those gates.
1873: exec
1874: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -Encoding UTF8 receipts/round0-codex.md -Tail 100; Get-Content -Encoding UTF8 'C:/Users/Disaster Recovery 4/AGENTS.md'; Get-Content -Encoding UTF8 'C:/Users/Disaster Recovery 4/.codex/skills/code-review/SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
1875:  succeeded in 247ms:
1876: exec
1877: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'rg --files --hidden "$env:USERPROFILE/.claude" -g '"'*enforcer*' -g '*charter*' -g '*standing-loop*' -g '*03*' -g '*MANIFEST*' -g '"'!node_modules'"' -g '"'!cache'"' -g '"'!projects'"' -g '"'!file-history'"' 2>"'$null | Select-Object -First 25' in C:\Users\Disaster Recovery 4\restoration-world-r0
1878:  succeeded in 284ms:
1879: C:\Users\Disaster Recovery 4/.claude\settings.json.bak-dedupe-20260829-203515
1880: C:\Users\Disaster Recovery 4/.claude\hooks\Stop\03_quality_gate.py
1881: C:\Users\Disaster Recovery 4/.claude\settings.json.bak.20260829-203424
1882: C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\score.py.bak-h0103
1883: C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\probes.py.bak-h0103
1884: C:\Users\Disaster Recovery 4/.claude\skills\enforcement-loop\install\03_quality_gate.py
1885: C:\Users\Disaster Recovery 4/.claude\skills\engineering-requirements\harness\fixture\supabase\migrations\003_rls_fix.sql
1886: 
1887: mcp: codex_apps/linear.get_issue (completed)
1888: mcp: codex_apps/linear.search (completed)
1889: mcp: codex_apps/linear.search (completed)
1890: mcp: codex_apps/google_drive.search (completed)
1891: mcp: codex_apps/linear.get_document started
1892: mcp: codex_apps/linear.get_document started
1893: mcp: codex_apps/linear.get_document (completed)
1894: mcp: codex_apps/linear.get_document (completed)
1895: web search: 
1896: web search: site.godotengine.org/releases 4.7 stable ...
1897: codex
1898: I retrieved Spec 03, Spec 06, and Founder Master Intent v1.2. Spec 03 requires safeguards that the plan does not put into its acceptance gate, including role permissions, scoring fairness, accessible alternatives, and simulation/evidence separation. I also found concrete false-Done paths: a recording can end before its final assertion, and editor tests do not prove that debug overrides are absent from the exported client.
1899: web search: 
1900: web search: https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html
1901: codex
1902: **Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**
1903: 
1904: I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1905: 
1906: Blocking findings:
1907: 
1908: 1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
1909: 
1910: 2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.
1911: 
1912: 3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
1913: 
1914: 4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1915: 
1916: 5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1917: 
1918: 6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
1919: 
1920: 7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.
1921: 
1922: 8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1923: 
1924: 9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.
1925: 
1926: 10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
1927: 
1928: Non-blocking findings:
1929: 
1930: - **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1931: - **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
1932: - **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
1933: - **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1934: - **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
1935: - **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.
1936: 
1937: Read-only review; no implementation, builds, spending or publishing performed.
1938: tokens used
1939: 85,456
1940: **Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**
1941: 
1942: I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1943: 
1944: Blocking findings:
1945: 
1946: 1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
1947: 
1948: 2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.
1949: 
1950: 3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
1951: 
1952: 4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1953: 
1954: 5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1955: 
1956: 6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
1957: 
1958: 7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.
1959: 
1960: 8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1961: 
1962: 9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.
1963: 
1964: 10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
1965: 
1966: Non-blocking findings:
1967: 
1968: - **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1969: - **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
1970: - **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
1971: - **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1972: - **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
1973: - **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.
1974: 
1975: Read-only review; no implementation, builds, spending or publishing performed.
1976: # Global Session Rules
1977: 
1978: ## Token Economy
1979: - Prefer targeted file reads (offset/limit) over full-file reads.
1980: - Do not re-read files you just wrote or edited — the tool confirms success.
1981: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
1982: - Batch related edits into a single Edit call when they are in the same file region.
1983: 
1984: ## Communication
1985: - Lead with the action, not the explanation.
1986: - When reporting completion, state what changed and what was verified. Skip narration.
1987: - Use todo lists for multi-step tasks. Mark items complete as you go.
1988: 
1989: ## Context Preservation
1990: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
1991: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
1992: - When context pressure is high: proactively suggest compaction after saving state.
1993: 
1994: ## Verification
1995: - Always run the project's type-check command after code changes.
1996: - Run relevant tests before claiming completion.
1997: - Read source files before making claims about code you haven't seen.
1998: ---
1999: name: code-review
2000: description: Run a comprehensive code review
2001: ---
2002: 
2003: # Code Review Skill
2004: 
2005: Conduct a thorough code review for quality, security, and maintainability with severity-rated feedback.
2006: 
2007: ## When to Use
2008: 
2009: This skill activates when:
2010: - User requests "review this code", "code review"
2011: - Before merging a pull request
2012: - After implementing a major feature
2013: - User wants quality assessment
2014: 
2015: ## What It Does
2016: 
2017: ## GPT-5.4 Guidance Alignment
2018: 
2019: - Default to concise, evidence-dense progress and completion reporting unless the user or risk level requires more detail.
2020: - Treat newer user task updates as local overrides for the active workflow branch while preserving earlier non-conflicting constraints.
2021: - If correctness depends on additional inspection, retrieval, execution, or verification, keep using the relevant tools until the review is grounded.
2022: - Continue through clear, low-risk, reversible next steps automatically; ask only when the next step is materially branching, destructive, or preference-dependent.
2023: 
2024: Delegates to the `code-reviewer` agent (THOROUGH tier) for deep analysis:
2025: 
2026: 1. **Identify Changes**
2027:    - Run `git diff` to find changed files
2028:    - Determine scope of review (specific files or entire PR)
2029: 
2030: 2. **Review Categories**
2031:    - **Security** - Hardcoded secrets, injection risks, XSS, CSRF
2032:    - **Code Quality** - Function size, complexity, nesting depth
2033:    - **Performance** - Algorithm efficiency, N+1 queries, caching
2034:    - **Best Practices** - Naming, documentation, error handling
2035:    - **Maintainability** - Duplication, coupling, testability
2036: 
2037: 3. **Severity Rating**
2038:    - **CRITICAL** - Security vulnerability (must fix before merge)
2039:    - **HIGH** - Bug or major code smell (should fix before merge)
2040:    - **MEDIUM** - Minor issue (fix when possible)
2041:    - **LOW** - Style/suggestion (consider fixing)
2042: 
2043: 4. **Specific Recommendations**
2044:    - File:line locations for each issue
2045:    - Concrete fix suggestions
2046:    - Code examples where applicable
2047: 
2048: ## Agent Delegation
2049: 
2050: ```
2051: delegate(
2052:   role="code-reviewer",
2053:   tier="THOROUGH",
2054:   prompt="CODE REVIEW TASK
2055: 
2056: Review code changes for quality, security, and maintainability.
2057: 
2058: Scope: [git diff or specific files]
2059: 
2060: Review Checklist:
2061: - Security vulnerabilities (OWASP Top 10)
2062: - Code quality (complexity, duplication)
2063: - Performance issues (N+1, inefficient algorithms)
2064: - Best practices (naming, documentation, error handling)
2065: - Maintainability (coupling, testability)
2066: 
2067: Output: Code review report with:
2068: - Files reviewed count
2069: - Issues by severity (CRITICAL, HIGH, MEDIUM, LOW)
2070: - Specific file:line locations
2071: - Fix recommendations
2072: - Approval recommendation (APPROVE / REQUEST CHANGES / COMMENT)"
2073: )
2074: ```
2075: 
2076: ## External Model Consultation (Preferred)
2077: 
2078: The code-reviewer agent SHOULD consult Codex for cross-validation.
2079: 
2080: ### Protocol
2081: 1. **Form your OWN review FIRST** - Complete the review independently
2082: 2. **Consult for validation** - Cross-check findings with Codex
2083: 3. **Critically evaluate** - Never blindly adopt external findings
2084: 4. **Graceful fallback** - Never block if tools unavailable
2085: 
2086: ### When to Consult
2087: - Security-sensitive code changes
2088: - Complex architectural patterns
2089: - Unfamiliar codebases or languages
2090: - High-stakes production code
2091: 
2092: ### When to Skip
2093: - Simple refactoring
2094: - Well-understood patterns
2095: - Time-critical reviews
2096: - Small, isolated changes
2097: 
2098: ### Tool Usage
2099: Before first MCP tool use, call `ToolSearch("mcp")` to discover deferred MCP tools.
2100: Use `mcp__x__ask_codex` with `agent_role: "code-reviewer"`.
2101: If ToolSearch finds no MCP tools, fall back to the `code-reviewer` agent.
2102: 
2103: **Note:** Codex calls can take up to 1 hour. Consider the review timeline before consulting.
2104: 
2105: ## Output Format
2106: 
2107: ```
2108: CODE REVIEW REPORT
2109: ==================
2110: 
2111: Files Reviewed: 8
2112: Total Issues: 15
2113: 
2114: CRITICAL (0)
2115: -----------
2116: (none)
2117: 
2118: HIGH (3)
2119: --------
2120: 1. src/api/auth.ts:42
2121:    Issue: User input not sanitized before SQL query
2122:    Risk: SQL injection vulnerability
2123:    Fix: Use parameterized queries or ORM
2124: 
2125: 2. src/components/UserProfile.tsx:89
2126:    Issue: Password displayed in plain text in logs
2127:    Risk: Credential exposure
2128:    Fix: Remove password from log statements
2129: 
2130: 3. src/utils/validation.ts:15
2131:    Issue: Email regex allows invalid formats
2132:    Risk: Accepts malformed emails
2133:    Fix: Use proven email validation library
2134: 
2135: MEDIUM (7)
2136: ----------
2137: ...
2138: 
2139: LOW (5)
2140: -------
2141: ...
2142: 
2143: RECOMMENDATION: REQUEST CHANGES
2144: 
2145: Critical security issues must be addressed before merge.
2146: ```
2147: 
2148: ## Review Checklist
2149: 
2150: The code-reviewer agent checks:
2151: 
2152: ### Security
2153: - [ ] No hardcoded secrets (API keys, passwords, tokens)
2154: - [ ] All user inputs sanitized
2155: - [ ] SQL/NoSQL injection prevention
2156: - [ ] XSS prevention (escaped outputs)
2157: - [ ] CSRF protection on state-changing operations
2158: - [ ] Authentication/authorization properly enforced
2159: 
2160: ### Code Quality
2161: - [ ] Functions < 50 lines (guideline)
2162: - [ ] Cyclomatic complexity < 10
2163: - [ ] No deeply nested code (> 4 levels)
2164: - [ ] No duplicate logic (DRY principle)
2165: - [ ] Clear, descriptive naming
2166: 
2167: ### Performance
2168: - [ ] No N+1 query patterns
2169: - [ ] Appropriate caching where applicable
2170: - [ ] Efficient algorithms (avoid O(n²) when O(n) possible)
2171: - [ ] No unnecessary re-renders (React/Vue)
2172: 
2173: ### Best Practices
2174: - [ ] Error handling present and appropriate
2175: - [ ] Logging at appropriate levels
2176: - [ ] Documentation for public APIs
2177: - [ ] Tests for critical paths
2178: - [ ] No commented-out code
2179: 
2180: ## Approval Criteria
2181: 
2182: **APPROVE** - No CRITICAL or HIGH issues, minor improvements only
2183: **REQUEST CHANGES** - CRITICAL or HIGH issues present
2184: **COMMENT** - Only LOW/MEDIUM issues, no blocking concerns
2185: 
2186: 
2187: ## Scenario Examples
2188: 
2189: **Good:** The user says `continue` after the workflow already has a clear next step. Continue the current branch of work instead of restarting or re-asking the same question.
2190: 
2191: **Good:** The user changes only the output shape or downstream delivery step (for example `make a PR`). Preserve earlier non-conflicting workflow constraints and apply the update locally.
2192: 
2193: **Bad:** The user says `continue`, and the workflow restarts discovery or stops before the missing verification/evidence is gathered.
2194: 
2195: ## Use with Other Skills
2196: 
2197: **With Team:**
2198: ```
2199: /team "review recent auth changes and report findings"
2200: ```
2201: Includes coordinated review execution across specialized agents.
2202: 
2203: **With Ralph:**
2204: ```
2205: /ralph code-review then fix all issues
2206: ```
2207: Review code, get feedback, fix until approved.
2208: 
2209: **With Ultrawork:**
2210: ```
2211: /ultrawork review all files in src/
2212: ```
2213: Parallel code review across multiple files.
2214: 
2215: ## Best Practices
2216: 
2217: - **Review early** - Catch issues before they compound
2218: - **Review often** - Small, frequent reviews better than huge ones
2219: - **Address CRITICAL/HIGH first** - Fix security and bugs immediately
2220: - **Consider context** - Some "issues" may be intentional trade-offs
2221: - **Learn from reviews** - Use feedback to improve coding practices
2222: 
2223: codex
2224: I’m using the code-review skill’s severity and evidence checks for this document review. One concrete issue is already clear: the plan places asset creation after all levels, even though every level requires production materials and a visual review to reach DONE.
2225: mcp: codex_apps/linear.get_document started
2226: mcp: codex_apps/linear.get_document started
2227: mcp: codex_apps/google_drive.search started
2228: mcp: codex_apps/linear.get_document (completed)
2229: mcp: codex_apps/linear.get_document (completed)
2230: mcp: codex_apps/google_drive.search (completed)
2231: exec
2232: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'omx explore --prompt "Read-only lookup: locate SKILL.md files named exactly enforcer, self-improvement-charter, standing-loop, autonomy-ladder, proof-discipline under C:/Users/Disaster Recovery 4/.claude/skills and C:/Users/Disaster Recovery 4/.codex/skills. Report exact existing paths only; do not infer substitutes."' in C:\Users\Disaster Recovery 4\restoration-world-r0
2233:  exited 1 in 869ms:
2234: Error: [explore] cargo was not found. Install a Rust toolchain, use a compatible packaged omx-explore prebuilt, or set OMX_EXPLORE_BIN to a prebuilt harness binary.
2235: 
2236: exec
2237: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$governanceRoots = @((Join-Path $env:USERPROFILE '"'.claude/skills'), (Join-Path "'$env:USERPROFILE '"'.codex/skills')); foreach ("'$governanceRoot in $governanceRoots) { if (Test-Path -LiteralPath $governanceRoot) { rg --files --hidden -g SKILL.md $governanceRoot | rg '"'[\\\\/](enforcer|self-improvement-charter|standing-loop|autonomy-ladder|proof-discipline|enforcement-loop)[\\\\/]' } }; "'$manifestLine = 0; Get-Content -Encoding UTF8 docs/LEVEL_MANIFEST.md | ForEach-Object { $manifestLine++; if ($manifestLine -ge 75 -and $manifestLine -le 115) { '"'{0,4}: {1}' -f "'$manifestLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
2238:  succeeded in 383ms:
2239: C:\Users\Disaster Recovery 4\.claude\skills\autonomy-ladder\SKILL.md
2240: C:\Users\Disaster Recovery 4\.claude\skills\proof-discipline\SKILL.md
2241:   75: ### Level 11 — Home base network
2242:   76: - Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
2243:   77: - Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.
2244:   78: 
2245:   79: ### Level 12 — NRPG Headquarters / professional district
2246:   80: - Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
2247:   81: - Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).
2248:   82: 
2249:   83: ### Level 13 — Disaster Recovery centre
2250:   84: - Covers: 9.3D consumer and demand layer, 9.5 Referral path.
2251:   85: - Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).
2252:   86: 
2253:   87: ### Level 14 — Synthex Media / knowledge district
2254:   88: - Covers: 9.3E, 11 community and moderation.
2255:   89: - Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).
2256:   90: 
2257:   91: ### Level 15 — Equipment and supplier bay
2258:   92: - Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
2259:   93: - Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).
2260:   94: 
2261:   95: ### Level 16 — Events and Demo Day hall
2262:   96: - Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
2263:   97: - Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).
2264:   98: 
2265:   99: ### Level 17 — Claim sites loss set
2266:  100: - Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
2267:  101: - Acceptance: ACC-17 12 loss scenarios × 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
2268:  102: - Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.
2269:  103: 
2270:  104: ### Level 18 — Owner pathway
2271:  105: - Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
2272:  106: - Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.
2273:  107: 
2274:  108: ### Level 19 — Admin and estimator pathways
2275:  109: - Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
2276:  110: - Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.
2277:  111: 
2278:  112: ### Level 20 — Interlocking claim
2279:  113: - Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
2280:  114: - Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).
2281:  115: 
2282: 
2283: codex
2284: I checked Spec 03, Spec 06, and Founder Master Intent v1.2 directly. Some rows marked “covered” still lack tests for the stated requirement, especially action-scoped permissions, the owner’s first session, and evidence promotion. The receipt rule also names a single SHA without identifying both the client and service versions.
2285: codex
2286: **Verdict: BLOCKED.** The revisions improve fail-closed behaviour, but recording an unresolved prerequisite does not close it.
2287: 
2288: I reviewed all four documents and checked [Founder Master Intent v1.2](https://drive.google.com/file/d/1ereB8PeL_Sw_Uf1FYuvtbetM9WfX4fQe/view), [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5).
2289: 
2290: | Round 0 finding | Now fixed? |
2291: |---|---|
2292: | Authority contradictions | **Partial.** Invented founder ruling removed; decisions remain open and closure rules conflict. |
2293: | Governance skills not located | **No.** Missing resources explicitly acknowledged. |
2294: | No authoritative level manifest | **Partial.** Manifest exists, but remains draft and unratified. |
2295: | Spec 03 coverage gaps | **Partial.** Several tests added; explicit GAPs and overstated coverage remain. |
2296: | Truncated acceptance run can pass | **Fixed in specification.** Terminal record, counts and checkpoints are mandatory. |
2297: | Debug exclusion unproven | **Fixed in specification, not demonstrated.** Export scanning and negative tests now required. |
2298: | Receipts not bound to code | **Partial.** Invalidation added; complete tested-system identity missing. |
2299: | Evidence wording undefined | **No.** Ordered labels still lack admission criteria. |
2300: | Asset cost boundary unclear | **Partial.** Balance/overage checks added; cloud-GPU prohibition remains ambiguous. |
2301: | Continuation crossing blocked dependencies | **Partial.** Prohibition added; prerequisite graph absent. |
2302: 
2303: **Remaining blocking findings**
2304: 
2305: 1. **Authority closure has incompatible interpretations.** [PLAN:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:12>) blocks everything after Phase 1, while [BRIEF:65](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:65>) permits independent units to continue. An identity deferral could therefore block the entire slice or only Tier D. Define global prerequisites versus accepted, dependency-scoped deferrals. The source hierarchy also needs the Founder Master’s explicit exception that more restrictive governance, security and legal boundaries prevail. **Founder decisions required for the staged authority envelope.**
2306: 
2307: 2. **Governance is neither located nor operationally admitted.** [GOVERNANCE:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:5>) supplies no exact paths and acknowledges three missing skills; my bounded search found only the two reported skills. The founder-confirmed replacement option conflicts with the literal “all five named skills” gate. Record canonical resources or approved substitutions and require their applicable admission/gate receipts—not merely file locations. The plan also lacks references proving Spec 06’s governance/SPM and discovery/reuse prerequisites are satisfied. **Founder input required if canonical resources cannot be recovered or replacements are proposed.**
2308: 
2309: 3. **The acceptance oracle remains incomplete and unauthoritative.** [LEVEL_MANIFEST:3](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:3>) expressly prohibits DONE before ratification. Its requirement-to-test mapping rule is not implemented: “Covers” lines list sections without explicit assertion mappings, and levels 23–24 have no acceptance assertions. Complete the mapping and record versioned ratification after GAP disposition. **Founder ratification required; technical acceptance definitions still need engineering work.**
2310: 
2311: 4. **Coverage declarations still permit incomplete scope to appear covered.** The [coverage table](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:143>) acknowledges unresolved business development, disciplines, roles/pathways, dark patterns, unsafe shortcuts, accessibility and authoring governance. Further omissions are hidden by “covered”:
2312:    - Action-scoped permissions and role-specific information access lack explicit acceptance tests.
2313:    - Owner first-session tests omit inviting a person, baseline capability and a resource/training decision.
2314:    - [Level 16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:95>) claims four-stage event weighting but tests only attendance versus practical demonstration.
2315:    - [Level 17](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:99>) tests scenario counts/schema/farming, not the claimed difficulty and replay variations.
2316: 
2317:    Map each requirement to assertions or mark it GAP. **Founder approval required for deferrals, including the currently unilateral 9A deferral.**
2318: 
2319: 5. **Professional evidence can advance without defined proof.** [LEVEL_MANIFEST:46](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:46>) defines sequence, not admissible evidence, assessor authority, verification, expiry or revocation. “No skipping” does not prevent simulator activity from progressing sequentially into DEMONSTRATED/VERIFIED. Define those transitions and negative tests preventing simulation from granting professional status. **Founder/domain-policy decisions required where authoritative policy is absent.**
2320: 
2321: 6. **Receipt identity does not identify both repositories.** The service lives in Unite-Group; the client lives in Restoration-World. [BRIEF:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:56>) requires a singular unspecified SHA. Require client and service repository/commit identities, schema/scenario/asset/settings digests, acceptance-script identity and exported-build identity. Define how invalidation changes DONE to stale and requires revalidation. **No founder decision required.**
2322: 
2323: 7. **Continuation cannot enforce undeclared dependencies.** [BRIEF:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:41>) requires prerequisites to be DONE, but the manifest supplies almost no prerequisite relationships. After a blocked claim-site level, advancing to equipment placement currently requires inference. Declare prerequisites and decision gates for every level, propagate BLOCKED, and reconcile skipping with “do not reorder.” **Founder input only for scope/dependency choices affected by deferrals.**
2324: 
2325: 8. **Hosted asset generation still conflicts with the money stop.** [BRIEF:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:52>) allows hosted generation, while [BRIEF:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:61>) stops on “any … cloud GPU.” Explicitly distinguish permitted included/free provider inference from prohibited rented or chargeable compute. Require input/source provenance alongside output licensing. **Founder clarification required for that permission boundary.**
2326: 
2327: 9. **Phase ordering creates an asset/acceptance deadlock.** [PLAN:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:5>) makes phases strictly sequential, but assets begin in Phase 6 after all Phase 5 levels. Every level already requires material and visual acceptance. Move foundational assets before levels and include subsequent asset work within each level. **No founder decision required.**
2328: 
2329: **Non-blocking findings**
2330: 
2331: - [Performance acceptance](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:127>) reports the 1% metric without a stall threshold, and one desktop cannot substantiate ordinary desktop/mobile coverage.
2332: - Add an exported-client smoke test that attempts debug controls; static scanning alone is weaker evidence.
2333: - Align MAT’s map-presence definition with the brief’s semantic material audit.
2334: - Repair stale “BRIEF Step 5/7” references, the undefined “eight quality-bar points,” malformed coverage-table row, and unnamed five design documents.
2335: - Define receipt retention/storage.
2336: 
2337: The production-release boundary is now explicit, and staging sign-off no longer implies release permission. This was a read-only review; no harness or exported build was exercised.
2338: tokens used
2339: 81,919
2340: **Verdict: BLOCKED.** The revisions improve fail-closed behaviour, but recording an unresolved prerequisite does not close it.
2341: 
2342: I reviewed all four documents and checked [Founder Master Intent v1.2](https://drive.google.com/file/d/1ereB8PeL_Sw_Uf1FYuvtbetM9WfX4fQe/view), [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5).
2343: 
2344: | Round 0 finding | Now fixed? |
2345: |---|---|
2346: | Authority contradictions | **Partial.** Invented founder ruling removed; decisions remain open and closure rules conflict. |
2347: | Governance skills not located | **No.** Missing resources explicitly acknowledged. |
2348: | No authoritative level manifest | **Partial.** Manifest exists, but remains draft and unratified. |
2349: | Spec 03 coverage gaps | **Partial.** Several tests added; explicit GAPs and overstated coverage remain. |
2350: | Truncated acceptance run can pass | **Fixed in specification.** Terminal record, counts and checkpoints are mandatory. |
2351: | Debug exclusion unproven | **Fixed in specification, not demonstrated.** Export scanning and negative tests now required. |
2352: | Receipts not bound to code | **Partial.** Invalidation added; complete tested-system identity missing. |
2353: | Evidence wording undefined | **No.** Ordered labels still lack admission criteria. |
2354: | Asset cost boundary unclear | **Partial.** Balance/overage checks added; cloud-GPU prohibition remains ambiguous. |
2355: | Continuation crossing blocked dependencies | **Partial.** Prohibition added; prerequisite graph absent. |
2356: 
2357: **Remaining blocking findings**
2358: 
2359: 1. **Authority closure has incompatible interpretations.** [PLAN:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:12>) blocks everything after Phase 1, while [BRIEF:65](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:65>) permits independent units to continue. An identity deferral could therefore block the entire slice or only Tier D. Define global prerequisites versus accepted, dependency-scoped deferrals. The source hierarchy also needs the Founder Master’s explicit exception that more restrictive governance, security and legal boundaries prevail. **Founder decisions required for the staged authority envelope.**
2360: 
2361: 2. **Governance is neither located nor operationally admitted.** [GOVERNANCE:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:5>) supplies no exact paths and acknowledges three missing skills; my bounded search found only the two reported skills. The founder-confirmed replacement option conflicts with the literal “all five named skills” gate. Record canonical resources or approved substitutions and require their applicable admission/gate receipts—not merely file locations. The plan also lacks references proving Spec 06’s governance/SPM and discovery/reuse prerequisites are satisfied. **Founder input required if canonical resources cannot be recovered or replacements are proposed.**
2362: 
2363: 3. **The acceptance oracle remains incomplete and unauthoritative.** [LEVEL_MANIFEST:3](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:3>) expressly prohibits DONE before ratification. Its requirement-to-test mapping rule is not implemented: “Covers” lines list sections without explicit assertion mappings, and levels 23–24 have no acceptance assertions. Complete the mapping and record versioned ratification after GAP disposition. **Founder ratification required; technical acceptance definitions still need engineering work.**
2364: 
2365: 4. **Coverage declarations still permit incomplete scope to appear covered.** The [coverage table](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:143>) acknowledges unresolved business development, disciplines, roles/pathways, dark patterns, unsafe shortcuts, accessibility and authoring governance. Further omissions are hidden by “covered”:
2366:    - Action-scoped permissions and role-specific information access lack explicit acceptance tests.
2367:    - Owner first-session tests omit inviting a person, baseline capability and a resource/training decision.
2368:    - [Level 16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:95>) claims four-stage event weighting but tests only attendance versus practical demonstration.
2369:    - [Level 17](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:99>) tests scenario counts/schema/farming, not the claimed difficulty and replay variations.
2370: 
2371:    Map each requirement to assertions or mark it GAP. **Founder approval required for deferrals, including the currently unilateral 9A deferral.**
2372: 
2373: 5. **Professional evidence can advance without defined proof.** [LEVEL_MANIFEST:46](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:46>) defines sequence, not admissible evidence, assessor authority, verification, expiry or revocation. “No skipping” does not prevent simulator activity from progressing sequentially into DEMONSTRATED/VERIFIED. Define those transitions and negative tests preventing simulation from granting professional status. **Founder/domain-policy decisions required where authoritative policy is absent.**
2374: 
2375: 6. **Receipt identity does not identify both repositories.** The service lives in Unite-Group; the client lives in Restoration-World. [BRIEF:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:56>) requires a singular unspecified SHA. Require client and service repository/commit identities, schema/scenario/asset/settings digests, acceptance-script identity and exported-build identity. Define how invalidation changes DONE to stale and requires revalidation. **No founder decision required.**
2376: 
2377: 7. **Continuation cannot enforce undeclared dependencies.** [BRIEF:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:41>) requires prerequisites to be DONE, but the manifest supplies almost no prerequisite relationships. After a blocked claim-site level, advancing to equipment placement currently requires inference. Declare prerequisites and decision gates for every level, propagate BLOCKED, and reconcile skipping with “do not reorder.” **Founder input only for scope/dependency choices affected by deferrals.**
2378: 
2379: 8. **Hosted asset generation still conflicts with the money stop.** [BRIEF:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:52>) allows hosted generation, while [BRIEF:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:61>) stops on “any … cloud GPU.” Explicitly distinguish permitted included/free provider inference from prohibited rented or chargeable compute. Require input/source provenance alongside output licensing. **Founder clarification required for that permission boundary.**
2380: 
2381: 9. **Phase ordering creates an asset/acceptance deadlock.** [PLAN:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:5>) makes phases strictly sequential, but assets begin in Phase 6 after all Phase 5 levels. Every level already requires material and visual acceptance. Move foundational assets before levels and include subsequent asset work within each level. **No founder decision required.**
2382: 
2383: **Non-blocking findings**
2384: 
2385: - [Performance acceptance](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:127>) reports the 1% metric without a stall threshold, and one desktop cannot substantiate ordinary desktop/mobile coverage.
2386: - Add an exported-client smoke test that attempts debug controls; static scanning alone is weaker evidence.
2387: - Align MAT’s map-presence definition with the brief’s semantic material audit.
2388: - Repair stale “BRIEF Step 5/7” references, the undefined “eight quality-bar points,” malformed coverage-table row, and unnamed five design documents.
2389: - Define receipt retention/storage.
2390: 
2391: The production-release boundary is now explicit, and staging sign-off no longer implies release permission. This was a read-only review; no harness or exported build was exercised.
receipts/round0-codex.md
   1: Reading additional input from stdin...
   2: OpenAI Codex v0.160.1
   3: --------
   4: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
   5: model: gpt-6.1-sol
   6: provider: openai
   7: approval: never
   8: sandbox: danger-full-access
   9: reasoning effort: high
  10: reasoning summaries: none
  11: session id: 01a11fd0-0112-7b11-b742-68138884deab
  12: --------
  13: user
  14: Review docs/BRIEF.md and docs/PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings.
  15: codex
  16: I’ll read the brief, plan, and Spec 03, then check for contradictions and gaps that could permit a false Done or a prohibited action.
  17: exec
  18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g BRIEF.md -g PLAN.md -g '*03*' -g '*spec*' -g SKILL.md . .codex .agents 2>"'$null' in C:\Users\Disaster Recovery 4\restoration-world-r0
  19:  exited 1 in 281ms:
  20: 
  21: .\docs\PLAN.md
  22: .\docs\BRIEF.md
  23: Path                                             
  24: ----                                             
  25: C:\Users\Disaster Recovery 4\restoration-world-r0
  26: 
  27: 
  28: 
  29: exec
  30: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$paths = @('"'AGENTS.md','docs/AGENTS.md','docs/BRIEF.md','docs/PLAN.md'); foreach ("'$p in $paths) { if (Test-Path -LiteralPath $p) { Write-Output "FILE: $p"; $line = 0; Get-Content -LiteralPath $p | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } } }; rg --files --hidden -g '"'"'!node_modules'"' -g '"'!.git'"' -g '"'!.next'"' -g '"'!dist'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' -g '"'!yarn.lock'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  31: exec
  32: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$root = Split-Path -Parent (Get-Location); foreach ($p in @((Join-Path $root '"'AGENTS.md'), (Join-Path "'$env:USERPROFILE '"'AGENTS.md'))) { if (Test-Path -LiteralPath "'$p) { Write-Output "FILE: $p"; Get-Content -LiteralPath $p } }; Write-Output "OMX explore setting: $env:USE_OMX_EXPLORE_CMD"; rg --files --hidden -g SKILL.md .codex .agents "$env:USERPROFILE/.codex/skills" "$env:USERPROFILE/.agents/skills" 2>$null | Select-String '"'code-review|security-review' | Select-Object -First 4" in C:\Users\Disaster Recovery 4\restoration-world-r0
  33:  succeeded in 341ms:
  34: FILE: docs/BRIEF.md
  35:    1: # RESTORATION WORLD â€” HANDS-OFF BUILD TO DONE (Godot 4.7 client)
  36:    2: 
  37:    3: ## AUTHORITY
  38:    4: - You are authorised to do every step below yourself on this machine: install software with winget and npm, create and push branches, open draft PRs, run the game, film it, read the frames, and loop. Do not ask the founder to run commands, edit files or click anything. The founder's only input is this block.
  39:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend.
  40:    6: - Authority sources, in order: Founder Master Intent v1.2 (Google Drive, "LLM Mission Control" folder) > Linear document "Project $3B Spec 03 â€” Restoration World 3D/Game/XR" > Spec 06 (harness) > Linear UNI-2774 > this block. If they conflict, stop that unit and write the conflict to DECISION_REGISTER.md.
  41:    7: - Founder ruling recorded here: the game client is built now, ahead of the Master's build order, on fictional data and a test identity only. No real identity, payments, CARSI credit or production release.
  42:    8: 
  43:    9: ## ROUND 0 â€” CROSS-VENDOR REVIEW GATE (mandatory, before any build)
  44:   10: - Write this whole block and your proposed execution plan to docs/BRIEF.md and docs/PLAN.md in the repo you will create in step 1 (or in a temp folder until then).
  45:   11: - Run an independent review with Codex CLI (installed on this machine): `codex exec` with the instruction "Review BRIEF.md and PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings." Save the output to receipts/round0-codex.md.
  46:   12: - If any blocking finding: fix the plan, re-run, up to three rounds. Still blocking after three: STOP and report. Do not proceed on your own assessment.
  47:   13: 
  48:   14: ## STEP 1 â€” REPOSITORY AND TOOLCHAIN
  49:   15: - Create the GitHub repo CleanExpo/Restoration-World (private). Clone to D:\RestorationWorld (no spaces in the path; the home folder has a space that breaks tools). Protect main: require PR, require the review workflow, no force push. Never enable auto-merge.
  50:   16: - Install with winget (no accounts): Godot 4.7 stable (standard build), Blender, FFmpeg. Resolve exact package IDs with `winget search`. Install `@gltf-transform/cli` with npm. Download the Godot 4.7 export templates (.tpz) from the GitHub release and place them under %APPDATA%\Godot\export_templates\4.7.stable\. Add the gdUnit4 addon.
  51:   17: - Verify hardware: `nvidia-smi`; create the Godot project with the Forward+ renderer; if Vulkan fails on the GTX 1050, use Direct3D 12. Record the result in receipts/hardware.md.
  52:   18: 
  53:   19: ## STEP 2 â€” THE FIVE DESIGN DOCUMENTS (from Spec 03; reconcile, do not reinvent)
  54:   20: - RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md under docs/. Each cites the Spec 03 section it implements. Reconcile with the existing deterministic world reducer at apps/web/src/lib/restoration-world/scenario.ts on branch codex/uni-2774-world-playtest in CleanExpo/Unite-Group: that reducer's command/revision/replay model is the contract; port its semantics, do not fork its meaning.
  55:   21: - Architecture rule: ONE WORLD STATE, MANY RENDERERS. World state and all rules live in a headless, deterministic, event-sourced service (TypeScript, in Unite-Group apps/web behind an API route, fictional data, test identity). The Godot client renders, captures input and sends commands; it never owns a rule. Mission Control's World tab reads the same state. Define the JSON schema once in a shared package and generate the GDScript types from it.
  56:   22: 
  57:   23: ## STEP 3 â€” THE AGENT PLAYTEST HARNESS (build this before any level)
  58:   24: - A DebugConsole autoload, compiled out of player builds, reachable from user args after `--`: `--level=<id>`, `--state=<json file>`, `--weather=<id>`, `--give=<equipment>`, `--goto=<decision id>`, `--photo=<dir>`, `--script=<run file>`.
  59:   25: - Scripted runs: a run file lists actions (walk to, inspect, choose A/B/C/D, place equipment, wait N game-hours) and expected world-state assertions. Runner exits non-zero on any failed assertion.
  60:   26: - Filming: run every acceptance script with `godot --path . --write-movie receipts/<level>/run.avi --fixed-fps 30 --quit-after N -- --script=...`; also write PNG checkpoints. Convert with FFmpeg. Read the frames yourself before claiming anything visual.
  61:   27: - Unit tests: gdUnit4 headless for client logic; the service's own test suite for rules. Material audit script: fails any mesh lacking base colour, normal and roughness maps. Performance script: fails any level under 60 fps average at 1080p medium on this machine.
  62:   28: 
  63:   29: ## STEP 4 â€” LEVELS, IN ORDER, ONE AT A TIME (never stop at the end of one; select the next)
  64:   30: Tier A (vertical slice): 1 Home base starter Â· 2 Claim site residential water loss Â· 3 Equipment placement Â· 4 Documentation and evidence Â· 5 CARSI Campus one room Â· 6 Regional map Queensland Â· 7 Mission Control twin Â· 8 First session technician.
  65:   31: Tier B (content complete): 9 Home base established Â· 10 Home base specialist Â· 11 Home base network Â· 12 NRPG Headquarters Â· 13 Disaster Recovery centre Â· 14 Synthex Media Â· 15 Equipment and supplier bay Â· 16 Events and Demo Day hall Â· 17 Claim sites loss set (12 scenarios Ã— 3 tiers, data-driven from the room kit) Â· 18 Owner pathway Â· 19 Admin and estimator pathways Â· 20 Interlocking claim.
  66:   32: Tier C (polish): 21 Art direction pass Â· 22 Performance and presets.
  67:   33: Tier D (integration, blocked on founder rulings): 23 Identity and resume Â· 24 Learning and community records.
  68:   34: Done test per level and the full manifest: docs/LEVEL_MANIFEST.md, copied from the founder's plan. A level is DONE only when: its scripted acceptance run passes on film; the material, performance and rules tests pass; a Codex cross-vendor review of the level's code and frames returns no blocking finding; and the commit message carries the receipt paths.
  69:   35: 
  70:   36: ## STEP 5 â€” QUALITY BAR (graded by the cross-vendor reviewer on the frames, every level)
  71:   37: 1. Physical sun and sky, soft shadows, distance haze, baked bounce light; no flat ambient.
  72:   38: 2. Every surface physically based with real roughness and normal maps; no grey placeholders, no visible tiling at walking distance.
  73:   39: 3. One shared environment: volumetric fog, screen-space reflections, glow, ambient occlusion, AgX grading; no level overrides it.
  74:   40: 4. Recognisable restoration equipment, trucks and signage with Unite-Group branding; no placeholder cubes in a filmed run.
  75:   41: 5. Staffed activity: figures at work, vehicles moving, machines running with sound.
  76:   42: 6. Owner camera: high wide shot that tilts and zooms to a building; technician camera: first person with hands and tools.
  77:   43: 7. One HUD theme from the Experience Platform tokens: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities), four-stat header, Current Mission, Training Prompt, Staff Development and Next Opportunity panels, decision card with four options and their stated effects (drying time, cost, client satisfaction, reputation).
  78:   44: Overrides: Australian and New Zealand addresses, AUD, local time. Never the words "certified" or "ready for certification" against a person; use learned / simulated / demonstrated / verified. NRPG is the National Restoration Professionals Group. Reputation, business credits, capability and industry contribution are four separate values, all labelled simulation.
  79:   45: 
  80:   46: ## STEP 6 â€” ASSETS (free or already paid for; nothing generated locally)
  81:   47: - Textures and skies: Poly Haven (CC0). Buildings and rooms: a modular kit you model in Blender and reuse for every level. Equipment, vehicles, props: image-to-3D via the Higgsfield generate_3d tool within the current plan balance first; TRELLIS.2-4B or Hunyuan3D 2.1 on a free Hugging Face Space second. Clean and reduce every generated mesh in Blender headless; optimise glTF with gltf-transform. Characters: first-person hands and tools, small yard figures, HUD portraits; no rigged hero characters in this run. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  82:   48: 
  83:   49: ## STEP 7 â€” RECEIPTS AND REPORTING
  84:   50: - Per level: receipts/<level>/ holds run.avi, checkpoint PNGs, test results, material and performance reports, and the Codex review. Commit per verified level. Open one draft PR per tier with the receipts linked; never mark ready.
  85:   51: - After each level, post a comment on Linear UNI-2774 (Linear tool if available; otherwise append to docs/RECEIPTS.md) stating what passed, what failed, and the next level. Keep docs/HANDOFF.md current so a fresh session resumes without this block.
  86:   52: 
  87:   53: ## STOP CONDITIONS (halt and report; do not guess)
  88:   54: 1. Money: any purchase, cloud GPU, credits beyond the plan balance, paid asset or plugin.
  89:   55: 2. Credentials: any sign-in you do not already hold.
  90:   56: 3. Identity: level 23 waits for the founder's ruling.
  91:   57: 4. Production: nothing published, promoted or sent to players.
  92:   58: 5. Founder intent: a rule Spec 03 does not state, or a conflict between sources, goes to DECISION_REGISTER.md and you move to the next level.
  93:   59: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue on a level that does not depend on it.
  94:   60: 
  95:   61: ## CONTINUATION
  96:   62: - You do not stop at the end of a level. After every DONE, re-read docs/LEVEL_MANIFEST.md, select the next level, and continue. You stop only on a stop condition above or when every level not blocked on a founder ruling reads DONE.
  97: FILE: docs/PLAN.md
  98:    1: # PLAN â€” Round 0 execution plan (for review)
  99:    2: 
 100:    3: Scope: build Restoration World as a Godot 4.7 desktop client on fictional data and a test identity, per docs/BRIEF.md.
 101:    4: 
 102:    5: Order of work:
 103:    6: 1. Repo CleanExpo/Restoration-World (private, created). Clone to D:\RestorationWorld. Branch protection on main: PR required, review workflow required, no force push, no auto-merge.
 104:    7: 2. Toolchain via winget and npm. Hardware check and Forward+ / Direct3D 12 fallback recorded in receipts/hardware.md.
 105:    8: 3. Five design documents under docs/, each citing Spec 03, reconciled with the scenario.ts reducer on codex/uni-2774-world-playtest.
 106:    9: 4. Shared world-state service and JSON schema (headless, deterministic, event-sourced), then the Godot client as a renderer only.
 107:   10: 5. Playtest harness (DebugConsole, scripted runs, filming, material and performance audits) before any level.
 108:   11: 6. Levels 1 to 24 in the order in BRIEF.md. Each level DONE only with on-film acceptance, passing tests and a clean cross-vendor review. One draft PR per tier, never marked ready.
 109:   12: 
 110:   13: Known gaps this plan does not resolve:
 111:   14: - Founder rulings pending: engine visual ceiling (Godot vs 16 GB Unreal), build-order jump, identity model, technician-first order, the 21 vs 24 module count, approval of the five design documents.
 112:   15: - Level 23 is blocked on identity. Level 24 depends on learning records.
 113:   16: - Release to Paying Clients is out of scope until founder playtest sign-off on staging.
 114:   17: - The CI status of CleanExpo/Unite-Group main is unverified (2 October run red; 5 October commit may have cleared it).
 115: receipts\round0-codex.md
 116: docs\PLAN.md
 117: docs\BRIEF.md
 118: 
 119:  exited 1 in 339ms:
 120: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 121: # Global Session Rules
 122: 
 123: ## Token Economy
 124: - Prefer targeted file reads (offset/limit) over full-file reads.
 125: - Do not re-read files you just wrote or edited â€” the tool confirms success.
 126: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
 127: - Batch related edits into a single Edit call when they are in the same file region.
 128: 
 129: ## Communication
 130: - Lead with the action, not the explanation.
 131: - When reporting completion, state what changed and what was verified. Skip narration.
 132: - Use todo lists for multi-step tasks. Mark items complete as you go.
 133: 
 134: ## Context Preservation
 135: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
 136: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
 137: - When context pressure is high: proactively suggest compaction after saving state.
 138: 
 139: ## Verification
 140: - Always run the project's type-check command after code changes.
 141: - Run relevant tests before claiming completion.
 142: - Read source files before making claims about code you haven't seen.
 143: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 144: # Global Session Rules
 145: 
 146: ## Token Economy
 147: - Prefer targeted file reads (offset/limit) over full-file reads.
 148: - Do not re-read files you just wrote or edited â€” the tool confirms success.
 149: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
 150: - Batch related edits into a single Edit call when they are in the same file region.
 151: 
 152: ## Communication
 153: - Lead with the action, not the explanation.
 154: - When reporting completion, state what changed and what was verified. Skip narration.
 155: - Use todo lists for multi-step tasks. Mark items complete as you go.
 156: 
 157: ## Context Preservation
 158: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
 159: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
 160: - When context pressure is high: proactively suggest compaction after saving state.
 161: 
 162: ## Verification
 163: - Always run the project's type-check command after code changes.
 164: - Run relevant tests before claiming completion.
 165: - Read source files before making claims about code you haven't seen.
 166: OMX explore setting: 1
 167: 
 168: C:\Users\Disaster Recovery 4/.codex/skills\security-review\SKILL.md
 169: C:\Users\Disaster Recovery 4/.codex/skills\code-review\SKILL.md
 170: 
 171: 
 172: 
 173: exec
 174: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'receipts/round0-codex.md' -Encoding UTF8; omx explore --prompt \"Read-only lookup: locate authoritative Project 3B Spec 03 Restoration World 3D/Game/XR, Spec 06 harness, Founder Master Intent v1.2, LEVEL_MANIFEST.md, and governance skill paths enforcer, self-improvement-charter, autonomy-ladder, proof-discipline, standing-loop. Search workspace and targeted local ~/.claude/skills and nearby project directories. Return only matching paths and whether sources are absent; do not read credentials, execute scripts, mutate files, or perform network calls.\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 175:  exited 1 in 860ms:
 176: Reading additional input from stdin...
 177: OpenAI Codex v0.160.1
 178: --------
 179: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
 180: model: gpt-6.1-sol
 181: provider: openai
 182: approval: never
 183: sandbox: danger-full-access
 184: reasoning effort: high
 185: reasoning summaries: none
 186: session id: 01a11fd0-0112-7b11-b742-68138884deab
 187: --------
 188: user
 189: Review docs/BRIEF.md and docs/PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings.
 190: codex
 191: I’ll read the brief, plan, and Spec 03, then check for contradictions and gaps that could permit a false Done or a prohibited action.
 192: exec
 193: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g BRIEF.md -g PLAN.md -g '*03*' -g '*spec*' -g SKILL.md . .codex .agents 2>"'$null' in C:\Users\Disaster Recovery 4\restoration-world-r0
 194:  exited 1 in 281ms:
 195: 
 196: .\docs\PLAN.md
 197: .\docs\BRIEF.md
 198: Path                                             
 199: ----                                             
 200: C:\Users\Disaster Recovery 4\restoration-world-r0
 201: 
 202: 
 203: 
 204: exec
 205: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$paths = @('"'AGENTS.md','docs/AGENTS.md','docs/BRIEF.md','docs/PLAN.md'); foreach ("'$p in $paths) { if (Test-Path -LiteralPath $p) { Write-Output "FILE: $p"; $line = 0; Get-Content -LiteralPath $p | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } } }; rg --files --hidden -g '"'"'!node_modules'"' -g '"'!.git'"' -g '"'!.next'"' -g '"'!dist'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' -g '"'!yarn.lock'"'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 206: exec
 207: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$root = Split-Path -Parent (Get-Location); foreach ($p in @((Join-Path $root '"'AGENTS.md'), (Join-Path "'$env:USERPROFILE '"'AGENTS.md'))) { if (Test-Path -LiteralPath "'$p) { Write-Output "FILE: $p"; Get-Content -LiteralPath $p } }; Write-Output "OMX explore setting: $env:USE_OMX_EXPLORE_CMD"; rg --files --hidden -g SKILL.md .codex .agents "$env:USERPROFILE/.codex/skills" "$env:USERPROFILE/.agents/skills" 2>$null | Select-String '"'code-review|security-review' | Select-Object -First 4" in C:\Users\Disaster Recovery 4\restoration-world-r0
 208:  succeeded in 341ms:
 209: FILE: docs/BRIEF.md
 210:    1: # RESTORATION WORLD â€” HANDS-OFF BUILD TO DONE (Godot 4.7 client)
 211:    2: 
 212:    3: ## AUTHORITY
 213:    4: - You are authorised to do every step below yourself on this machine: install software with winget and npm, create and push branches, open draft PRs, run the game, film it, read the frames, and loop. Do not ask the founder to run commands, edit files or click anything. The founder's only input is this block.
 214:    5: - Load governance first: ~/.claude/skills/enforcer (gate receipt before any push/publish), self-improvement-charter (a denied gated action is terminal), autonomy-ladder, proof-discipline, standing-loop. PR_OPEN is never DONE. Routing law: subscription lanes only; no paid API keys; no spend.
 215:    6: - Authority sources, in order: Founder Master Intent v1.2 (Google Drive, "LLM Mission Control" folder) > Linear document "Project $3B Spec 03 â€” Restoration World 3D/Game/XR" > Spec 06 (harness) > Linear UNI-2774 > this block. If they conflict, stop that unit and write the conflict to DECISION_REGISTER.md.
 216:    7: - Founder ruling recorded here: the game client is built now, ahead of the Master's build order, on fictional data and a test identity only. No real identity, payments, CARSI credit or production release.
 217:    8: 
 218:    9: ## ROUND 0 â€” CROSS-VENDOR REVIEW GATE (mandatory, before any build)
 219:   10: - Write this whole block and your proposed execution plan to docs/BRIEF.md and docs/PLAN.md in the repo you will create in step 1 (or in a temp folder until then).
 220:   11: - Run an independent review with Codex CLI (installed on this machine): `codex exec` with the instruction "Review BRIEF.md and PLAN.md as an adversarial senior game-engineering reviewer. List blocking findings (would cause a false Done, a protected action, a spend, a credential, unsafe or unlawful content, or a contradiction with Spec 03) and non-blocking findings." Save the output to receipts/round0-codex.md.
 221:   12: - If any blocking finding: fix the plan, re-run, up to three rounds. Still blocking after three: STOP and report. Do not proceed on your own assessment.
 222:   13: 
 223:   14: ## STEP 1 â€” REPOSITORY AND TOOLCHAIN
 224:   15: - Create the GitHub repo CleanExpo/Restoration-World (private). Clone to D:\RestorationWorld (no spaces in the path; the home folder has a space that breaks tools). Protect main: require PR, require the review workflow, no force push. Never enable auto-merge.
 225:   16: - Install with winget (no accounts): Godot 4.7 stable (standard build), Blender, FFmpeg. Resolve exact package IDs with `winget search`. Install `@gltf-transform/cli` with npm. Download the Godot 4.7 export templates (.tpz) from the GitHub release and place them under %APPDATA%\Godot\export_templates\4.7.stable\. Add the gdUnit4 addon.
 226:   17: - Verify hardware: `nvidia-smi`; create the Godot project with the Forward+ renderer; if Vulkan fails on the GTX 1050, use Direct3D 12. Record the result in receipts/hardware.md.
 227:   18: 
 228:   19: ## STEP 2 â€” THE FIVE DESIGN DOCUMENTS (from Spec 03; reconcile, do not reinvent)
 229:   20: - RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md under docs/. Each cites the Spec 03 section it implements. Reconcile with the existing deterministic world reducer at apps/web/src/lib/restoration-world/scenario.ts on branch codex/uni-2774-world-playtest in CleanExpo/Unite-Group: that reducer's command/revision/replay model is the contract; port its semantics, do not fork its meaning.
 230:   21: - Architecture rule: ONE WORLD STATE, MANY RENDERERS. World state and all rules live in a headless, deterministic, event-sourced service (TypeScript, in Unite-Group apps/web behind an API route, fictional data, test identity). The Godot client renders, captures input and sends commands; it never owns a rule. Mission Control's World tab reads the same state. Define the JSON schema once in a shared package and generate the GDScript types from it.
 231:   22: 
 232:   23: ## STEP 3 â€” THE AGENT PLAYTEST HARNESS (build this before any level)
 233:   24: - A DebugConsole autoload, compiled out of player builds, reachable from user args after `--`: `--level=<id>`, `--state=<json file>`, `--weather=<id>`, `--give=<equipment>`, `--goto=<decision id>`, `--photo=<dir>`, `--script=<run file>`.
 234:   25: - Scripted runs: a run file lists actions (walk to, inspect, choose A/B/C/D, place equipment, wait N game-hours) and expected world-state assertions. Runner exits non-zero on any failed assertion.
 235:   26: - Filming: run every acceptance script with `godot --path . --write-movie receipts/<level>/run.avi --fixed-fps 30 --quit-after N -- --script=...`; also write PNG checkpoints. Convert with FFmpeg. Read the frames yourself before claiming anything visual.
 236:   27: - Unit tests: gdUnit4 headless for client logic; the service's own test suite for rules. Material audit script: fails any mesh lacking base colour, normal and roughness maps. Performance script: fails any level under 60 fps average at 1080p medium on this machine.
 237:   28: 
 238:   29: ## STEP 4 â€” LEVELS, IN ORDER, ONE AT A TIME (never stop at the end of one; select the next)
 239:   30: Tier A (vertical slice): 1 Home base starter Â· 2 Claim site residential water loss Â· 3 Equipment placement Â· 4 Documentation and evidence Â· 5 CARSI Campus one room Â· 6 Regional map Queensland Â· 7 Mission Control twin Â· 8 First session technician.
 240:   31: Tier B (content complete): 9 Home base established Â· 10 Home base specialist Â· 11 Home base network Â· 12 NRPG Headquarters Â· 13 Disaster Recovery centre Â· 14 Synthex Media Â· 15 Equipment and supplier bay Â· 16 Events and Demo Day hall Â· 17 Claim sites loss set (12 scenarios Ã— 3 tiers, data-driven from the room kit) Â· 18 Owner pathway Â· 19 Admin and estimator pathways Â· 20 Interlocking claim.
 241:   32: Tier C (polish): 21 Art direction pass Â· 22 Performance and presets.
 242:   33: Tier D (integration, blocked on founder rulings): 23 Identity and resume Â· 24 Learning and community records.
 243:   34: Done test per level and the full manifest: docs/LEVEL_MANIFEST.md, copied from the founder's plan. A level is DONE only when: its scripted acceptance run passes on film; the material, performance and rules tests pass; a Codex cross-vendor review of the level's code and frames returns no blocking finding; and the commit message carries the receipt paths.
 244:   35: 
 245:   36: ## STEP 5 â€” QUALITY BAR (graded by the cross-vendor reviewer on the frames, every level)
 246:   37: 1. Physical sun and sky, soft shadows, distance haze, baked bounce light; no flat ambient.
 247:   38: 2. Every surface physically based with real roughness and normal maps; no grey placeholders, no visible tiling at walking distance.
 248:   39: 3. One shared environment: volumetric fog, screen-space reflections, glow, ambient occlusion, AgX grading; no level overrides it.
 249:   40: 4. Recognisable restoration equipment, trucks and signage with Unite-Group branding; no placeholder cubes in a filmed run.
 250:   41: 5. Staffed activity: figures at work, vehicles moving, machines running with sound.
 251:   42: 6. Owner camera: high wide shot that tilts and zooms to a building; technician camera: first person with hands and tools.
 252:   43: 7. One HUD theme from the Experience Platform tokens: six-item top nav (Home Base, Missions, Training, Business, Community, Opportunities), four-stat header, Current Mission, Training Prompt, Staff Development and Next Opportunity panels, decision card with four options and their stated effects (drying time, cost, client satisfaction, reputation).
 253:   44: Overrides: Australian and New Zealand addresses, AUD, local time. Never the words "certified" or "ready for certification" against a person; use learned / simulated / demonstrated / verified. NRPG is the National Restoration Professionals Group. Reputation, business credits, capability and industry contribution are four separate values, all labelled simulation.
 254:   45: 
 255:   46: ## STEP 6 â€” ASSETS (free or already paid for; nothing generated locally)
 256:   47: - Textures and skies: Poly Haven (CC0). Buildings and rooms: a modular kit you model in Blender and reuse for every level. Equipment, vehicles, props: image-to-3D via the Higgsfield generate_3d tool within the current plan balance first; TRELLIS.2-4B or Hunyuan3D 2.1 on a free Hugging Face Space second. Clean and reduce every generated mesh in Blender headless; optimise glTF with gltf-transform. Characters: first-person hands and tools, small yard figures, HUD portraits; no rigged hero characters in this run. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 257:   48: 
 258:   49: ## STEP 7 â€” RECEIPTS AND REPORTING
 259:   50: - Per level: receipts/<level>/ holds run.avi, checkpoint PNGs, test results, material and performance reports, and the Codex review. Commit per verified level. Open one draft PR per tier with the receipts linked; never mark ready.
 260:   51: - After each level, post a comment on Linear UNI-2774 (Linear tool if available; otherwise append to docs/RECEIPTS.md) stating what passed, what failed, and the next level. Keep docs/HANDOFF.md current so a fresh session resumes without this block.
 261:   52: 
 262:   53: ## STOP CONDITIONS (halt and report; do not guess)
 263:   54: 1. Money: any purchase, cloud GPU, credits beyond the plan balance, paid asset or plugin.
 264:   55: 2. Credentials: any sign-in you do not already hold.
 265:   56: 3. Identity: level 23 waits for the founder's ruling.
 266:   57: 4. Production: nothing published, promoted or sent to players.
 267:   58: 5. Founder intent: a rule Spec 03 does not state, or a conflict between sources, goes to DECISION_REGISTER.md and you move to the next level.
 268:   59: 6. A blocking review finding not cleared in three rounds: stop that level, file it, continue on a level that does not depend on it.
 269:   60: 
 270:   61: ## CONTINUATION
 271:   62: - You do not stop at the end of a level. After every DONE, re-read docs/LEVEL_MANIFEST.md, select the next level, and continue. You stop only on a stop condition above or when every level not blocked on a founder ruling reads DONE.
 272: FILE: docs/PLAN.md
 273:    1: # PLAN â€” Round 0 execution plan (for review)
 274:    2: 
 275:    3: Scope: build Restoration World as a Godot 4.7 desktop client on fictional data and a test identity, per docs/BRIEF.md.
 276:    4: 
 277:    5: Order of work:
 278:    6: 1. Repo CleanExpo/Restoration-World (private, created). Clone to D:\RestorationWorld. Branch protection on main: PR required, review workflow required, no force push, no auto-merge.
 279:    7: 2. Toolchain via winget and npm. Hardware check and Forward+ / Direct3D 12 fallback recorded in receipts/hardware.md.
 280:    8: 3. Five design documents under docs/, each citing Spec 03, reconciled with the scenario.ts reducer on codex/uni-2774-world-playtest.
 281:    9: 4. Shared world-state service and JSON schema (headless, deterministic, event-sourced), then the Godot client as a renderer only.
 282:   10: 5. Playtest harness (DebugConsole, scripted runs, filming, material and performance audits) before any level.
 283:   11: 6. Levels 1 to 24 in the order in BRIEF.md. Each level DONE only with on-film acceptance, passing tests and a clean cross-vendor review. One draft PR per tier, never marked ready.
 284:   12: 
 285:   13: Known gaps this plan does not resolve:
 286:   14: - Founder rulings pending: engine visual ceiling (Godot vs 16 GB Unreal), build-order jump, identity model, technician-first order, the 21 vs 24 module count, approval of the five design documents.
 287:   15: - Level 23 is blocked on identity. Level 24 depends on learning records.
 288:   16: - Release to Paying Clients is out of scope until founder playtest sign-off on staging.
 289:   17: - The CI status of CleanExpo/Unite-Group main is unverified (2 October run red; 5 October commit may have cleared it).
 290: receipts\round0-codex.md
 291: docs\PLAN.md
 292: docs\BRIEF.md
 293: 
 294:  exited 1 in 339ms:
 295: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 296: # Global Session Rules
 297: 
 298: ## Token Economy
 299: - Prefer targeted file reads (offset/limit) over full-file reads.
 300: - Do not re-read files you just wrote or edited â€” the tool confirms success.
 301: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
 302: - Batch related edits into a single Edit call when they are in the same file region.
 303: 
 304: ## Communication
 305: - Lead with the action, not the explanation.
 306: - When reporting completion, state what changed and what was verified. Skip narration.
 307: - Use todo lists for multi-step tasks. Mark items complete as you go.
 308: 
 309: ## Context Preservation
 310: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
 311: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
 312: - When context pressure is high: proactively suggest compaction after saving state.
 313: 
 314: ## Verification
 315: - Always run the project's type-check command after code changes.
 316: - Run relevant tests before claiming completion.
 317: - Read source files before making claims about code you haven't seen.
 318: FILE: C:\Users\Disaster Recovery 4\AGENTS.md
 319: # Global Session Rules
 320: 
 321: ## Token Economy
 322: - Prefer targeted file reads (offset/limit) over full-file reads.
 323: - Do not re-read files you just wrote or edited â€” the tool confirms success.
 324: - Use Grep and Glob before Read. Find the right file first, then read only what you need.
 325: - Batch related edits into a single Edit call when they are in the same file region.
 326: 
 327: ## Communication
 328: - Lead with the action, not the explanation.
 329: - When reporting completion, state what changed and what was verified. Skip narration.
 330: - Use todo lists for multi-step tasks. Mark items complete as you go.
 331: 
 332: ## Context Preservation
 333: - Before compaction: ensure active task state is in `.Codex/PROGRESS.md`.
 334: - After compaction: read `.Codex/PROGRESS.md` and `git log --oneline -5` to restore state.
 335: - When context pressure is high: proactively suggest compaction after saving state.
 336: 
 337: ## Verification
 338: - Always run the project's type-check command after code changes.
 339: - Run relevant tests before claiming completion.
 340: - Read source files before making claims about code you haven't seen.
 341: OMX explore setting: 1
 342: 
 343: C:\Users\Disaster Recovery 4/.codex/skills\security-review\SKILL.md
 344: C:\Users\Disaster Recovery 4/.codex/skills\code-review\SKILL.md
 345: 
 346: 
 347: 
 348: exec
 349: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'receipts/round0-codex.md' -Encoding UTF8; omx explore --prompt \"Read-only lookup: locate authoritative Project 3B Spec 03 Restoration World 3D/Game/XR, Spec 06 harness, Founder Master Intent v1.2, LEVEL_MANIFEST.md, and governance skill paths enforcer, self-improvement-charter, autonomy-ladder, proof-discipline, standing-loop. Search workspace and targeted local ~/.claude/skills and nearby project directories. Return only matching paths and whether sources are absent; do not read credentials, execute scripts, mutate files, or perform network calls.\"" in C:\Users\Disaster Recovery 4\restoration-world-r0
 350: Error: [explore] cargo was not found. Install a Rust toolchain, use a compatible packaged omx-explore prebuilt, or set OMX_EXPLORE_BIN to a prebuilt harness binary.
 351: 
 352: exec
 353: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$skillRoot = Join-Path $env:USERPROFILE '"'.claude/skills'; foreach ("'$s in @('"'enforcer','self-improvement-charter','autonomy-ladder','proof-discipline','standing-loop')) { "'$p = Join-Path $skillRoot "$s/SKILL.md"; if (Test-Path -LiteralPath $p) { Write-Output "FOUND: $p" } else { Write-Output "ABSENT: $p" } }; Get-ChildItem -LiteralPath (Split-Path -Parent (Get-Location)) -Directory -Name | Select-Object -First 35; if (Test-Path -LiteralPath '"'D:/RestorationWorld') { rg --files --hidden 'D:/RestorationWorld' -g '"'!node_modules'"' -g '"'!.git'"' -g '*SPEC*' -g '*Spec*' -g '*MANIFEST*' -g '*INTENT*' -g '*Intent*' }; git status --short" in C:\Users\Disaster Recovery 4\restoration-world-r0
 354:  exited 1 in 288ms:
 355: ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\enforcer\SKILL.md
 356: ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\self-improvement-charter\SKILL.md
 357: FOUND: C:\Users\Disaster Recovery 4\.claude\skills\autonomy-ladder\SKILL.md
 358: FOUND: C:\Users\Disaster Recovery 4\.claude\skills\proof-discipline\SKILL.md
 359: ABSENT: C:\Users\Disaster Recovery 4\.claude\skills\standing-loop\SKILL.md
 360: %USERPROFILE%
 361: .adal
 362: .agent-browser
 363: .agents
 364: .antigravity
 365: .app-store
 366: .augment
 367: .aws
 368: .azure
 369: .bb9
 370: .beads
 371: .bun
 372: .cache
 373: .cagent
 374: .cerebrex
 375: .claude
 376: .claude-desktop
 377: .claude-flow
 378: .claude-mock
 379: .claude-profiles
 380: .claude-server-commander
 381: .claude-server-commander-logs
 382: .cli-proxy-api
 383: .cline
 384: .codebuddy
 385: .codeium
 386: .codex
 387: .commandcode
 388: .composio
 389: .config
 390: .continue
 391: .convex
 392: .copilot
 393: .cua-driver
 394: .cursor
 395: fatal: not a git repository (or any of the parent directories): .git
 396: 
 397: codex
 398: The plan leaves several founder rulings unresolved while scheduling the full build, and its Done gate depends on a missing level manifest. I’m checking the referenced authority sources before judging Spec 03 compliance.
 399: mcp: codex_apps/linear.search started
 400: mcp: codex_apps/google_drive.search started
 401: mcp: codex_apps/linear.get_issue started
 402: mcp: codex_apps/linear.search started
 403: exec
 404: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'rg --files --hidden "$env:USERPROFILE/.claude" -g '"'*enforcer*' -g '*charter*' -g '*standing-loop*' -g '*03*' -g '*MANIFEST*' -g '"'!node_modules'"' -g '"'!cache'"' -g '"'!projects'"' -g '"'!file-history'"' 2>"'$null | Select-Object -First 25' in C:\Users\Disaster Recovery 4\restoration-world-r0
 405:  succeeded in 284ms:
 406: C:\Users\Disaster Recovery 4/.claude\settings.json.bak-dedupe-20260829-203515
 407: C:\Users\Disaster Recovery 4/.claude\hooks\Stop\03_quality_gate.py
 408: C:\Users\Disaster Recovery 4/.claude\settings.json.bak.20260829-203424
 409: C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\score.py.bak-h0103
 410: C:\Users\Disaster Recovery 4/.claude\scripts\estate_audit\probes.py.bak-h0103
 411: C:\Users\Disaster Recovery 4/.claude\skills\enforcement-loop\install\03_quality_gate.py
 412: C:\Users\Disaster Recovery 4/.claude\skills\engineering-requirements\harness\fixture\supabase\migrations\003_rls_fix.sql
 413: 
 414: mcp: codex_apps/linear.get_issue (completed)
 415: mcp: codex_apps/linear.search (completed)
 416: mcp: codex_apps/linear.search (completed)
 417: mcp: codex_apps/google_drive.search (completed)
 418: mcp: codex_apps/linear.get_document started
 419: mcp: codex_apps/linear.get_document started
 420: mcp: codex_apps/linear.get_document (completed)
 421: mcp: codex_apps/linear.get_document (completed)
 422: web search: 
 423: web search: site.godotengine.org/releases 4.7 stable ...
 424: codex
 425: I retrieved Spec 03, Spec 06, and Founder Master Intent v1.2. Spec 03 requires safeguards that the plan does not put into its acceptance gate, including role permissions, scoring fairness, accessible alternatives, and simulation/evidence separation. I also found concrete false-Done paths: a recording can end before its final assertion, and editor tests do not prove that debug overrides are absent from the exported client.
 426: web search: 
 427: web search: https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html
 428: codex
 429: **Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**
 430: 
 431: I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
 432: 
 433: Blocking findings:
 434: 
 435: 1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
 436: 
 437: 2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.
 438: 
 439: 3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
 440: 
 441: 4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
 442: 
 443: 5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
 444: 
 445: 6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
 446: 
 447: 7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.
 448: 
 449: 8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
 450: 
 451: 9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.
 452: 
 453: 10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
 454: 
 455: Non-blocking findings:
 456: 
 457: - **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
 458: - **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
 459: - **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
 460: - **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
 461: - **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
 462: - **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.
 463: 
 464: Read-only review; no implementation, builds, spending or publishing performed.
 465: tokens used
 466: 85,456
 467: **Verdict: BLOCKED. Revise the plan and repeat Round 0 before building.**
 468: 
 469: I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
 470: 
 471: Blocking findings:
 472: 
 473: 1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
 474: 
 475: 2. **Mandatory governance is not operationally established.** [BRIEF:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:5>) requires governance before execution, but [PLAN:6](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:6>) starts with repository and permission operations. The prescribed `enforcer`, `self-improvement-charter` and `standing-loop` skill paths were absent. Require verified canonical governance locations, the admitted mission envelope, and applicable gate receipts before protected operations. Spec 06 §§21, 23 prohibit silently bypassing these prerequisites.
 476: 
 477: 3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
 478: 
 479: 4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
 480: 
 481: 5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
 482: 
 483: 6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
 484: 
 485: 7. **Receipts are not bound to the implementation they certify.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) and [BRIEF:50](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:50>) require receipt paths without binding them to client/service commits, schema, scenarios, assets or settings. Old green receipts could certify changed code. Require immutable version identifiers and invalidate affected evidence after changes, as required by Spec 06 §24. Include end-to-end reducer parity, replay and revision-conflict evidence.
 486: 
 487: 8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
 488: 
 489: 9. **Asset acquisition has an unresolved cost/permission boundary.** [BRIEF:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:47>) permits hosted generation, while [BRIEF:54](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:54>) stops on cloud GPU use. Clarify whether provider-managed free inference is permitted. Before generation, verify existing authentication, included balance and no chargeable overage. Record input/output licence and source provenance; “free” does not establish redistribution rights.
 490: 
 491: 10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
 492: 
 493: Non-blocking findings:
 494: 
 495: - **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
 496: - **Average FPS hides stalls.** Record frame-time percentiles and loading/shader stalls alongside the mandated average.
 497: - **Pin the toolchain precisely.** Record engine patch, matching templates, addon and CLI versions; avoid depending on package-manager defaults.
 498: - **Plan receipt storage.** Define retention and an existing authorized storage route. Godot’s AVI writer has a 4 GB limit. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
 499: - **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
 500: - **Make material auditing semantic.** Texture presence does not prove correct roughness channels, normal orientation, scale, readability or lack of tiling.
 501: 
 502: Read-only review; no implementation, builds, spending or publishing performed.
receipts/round2-codex.md
   1: Reading additional input from stdin...
   2: OpenAI Codex v0.160.1
   3: --------
   4: workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
   5: model: gpt-6.1-sol
   6: provider: openai
   7: approval: never
   8: sandbox: danger-full-access
   9: reasoning effort: high
  10: reasoning summaries: none
  11: session id: 01a11ff9-90df-71c3-86af-8cb3abe57633
  12: --------
  13: user
  14: Review docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md and docs/GOVERNANCE.md as an adversarial senior game-engineering reviewer. This is round 2. Decisions recorded 9 October are in BRIEF.md under FOUNDER DECISIONS RECORDED. Check: whether each round 1 blocker is now fixed; whether the recorded decisions are consistent across the four files; whether levels L1-L24 each declare prerequisites and tests; whether Spec 03 sections are covered or listed as deferred; whether governance can block protected actions. List remaining BLOCKING findings with file and line, and separate them into those that need founder decisions versus engineering fixes. Then list non-blocking findings. End with a single verdict line: BLOCKED or CLEARED FOR PHASE 1.
  15: codex
  16: I’ll compare the round 1 blockers and recorded founder decisions against all four documents, then check level prerequisites, test coverage, Spec 03 coverage, and protected-action enforcement.
  17: exec
  18: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Location; rg --files --hidden -g AGENTS.md -g SKILL.md -g '*ROUND*' -g '*review*' -g '*SPEC*' -g '*Spec*' -g '"'!node_modules'"' -g '"'!.git'"' docs .codex .agents" in C:\Users\Disaster Recovery 4\restoration-world-r0
  19:  exited 1 in 253ms:
  20: 
  21: rg: .codex: The system cannot find the file specified. (os error 2)
  22: rg: .agents: The system cannot find the file specified. (os error 2)
  23: Path                                             
  24: ----                                             
  25: C:\Users\Disaster Recovery 4\restoration-world-r0
  26: 
  27: 
  28: 
  29: exec
  30: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g AGENTS.md -g '"'!node_modules'"' -g '"'!.git'"'; rg --files docs; Get-Item docs/BRIEF.md,docs/PLAN.md,docs/LEVEL_MANIFEST.md,docs/GOVERNANCE.md | Select-Object Name,Length; rg -n 'round|block|Spec 03|FOUNDER|RECORDED' docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md" in C:\Users\Disaster Recovery 4\restoration-world-r0
  31: exec
  32: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg --files --hidden -g SKILL.md 'C:\\Users\\Disaster Recovery 4\\.codex\\skills' 'C:\\Users\\Disaster Recovery 4\\.agents\\skills' | Select-String 'code-review'" in C:\Users\Disaster Recovery 4\restoration-world-r0
  33:  succeeded in 287ms:
  34: 
  35: C:\Users\Disaster Recovery 4\.codex\skills\code-review\SKILL.md
  36: 
  37: 
  38: 
  39:  succeeded in 335ms:
  40: docs\PLAN.md
  41: docs\LEVEL_MANIFEST.md
  42: docs\GOVERNANCE.md
  43: docs\BRIEF.md
  44: 
  45: docs/GOVERNANCE.md:12:- Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
  46: docs/LEVEL_MANIFEST.md:6:- Onboarding count recorded as 24, as the founder stated. Spec 03 says 21. Spec 03 needs correcting or the Founder Master needs checking. Until then the 24 is the founder's stated count, not verified.
  47: docs/LEVEL_MANIFEST.md:8:- Local test identity only. Levels 23 and 24 stay blocked on the real identity decision.
  48: docs/LEVEL_MANIFEST.md:11:- DONE only when every test below passes on film with a completion record, material, performance and rules tests pass, the cross-vendor review returns no blocking finding, and receipts name both repositories and exact commits (see BRIEF).
  49: docs/LEVEL_MANIFEST.md:13:- Every Spec 03 requirement a level claims must be named with an exact test. Requirements no level covers are listed as GAP and are blocked, not silently dropped.
  50: docs/LEVEL_MANIFEST.md:14:- Prerequisites are declared for every level. A blocked prerequisite marks the level BLOCKED.
  51: docs/LEVEL_MANIFEST.md:213:- Confirm the 24-onboarding-module count, or correct Spec 03 to 21.
  52: docs/PLAN.md:1:# PLAN v1.2 — Restoration World (for round 2 review)
  53: docs/PLAN.md:12:- Founder rules on the onboarding count (24 stated; Spec 03 says 21).
  54: docs/PLAN.md:13:- Enforcer adopted and fingerprinted (protected actions stay blocked until then).
  55: docs/PLAN.md:22:- Five design documents under docs/, each citing the Spec 03 section it implements.
  56: docs/PLAN.md:33:- Tier A (owner-first slice) L1–L8, then Tier B L9–L20, Tier C L21–L22, Tier D L23–L24 blocked.
  57: docs/PLAN.md:34:- Prerequisites enforced: a blocked prerequisite marks dependents BLOCKED.
  58: docs/PLAN.md:42:Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
  59: docs/PLAN.md:46:Known gaps: assessor names; onboarding count; Spec 03 coverage deferrals not yet signed; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
  60: docs/BRIEF.md:8:  3. Linear "Project $3B Spec 03".
  61: docs/BRIEF.md:13:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
  62: docs/BRIEF.md:15:## FOUNDER DECISIONS RECORDED (9 October)
  63: docs/BRIEF.md:18:3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
  64: docs/BRIEF.md:20:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred pending founder sign-off.
  65: docs/BRIEF.md:24:9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
  66: docs/BRIEF.md:27:12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
  67: docs/BRIEF.md:30:## OPEN (blocking)
  68: docs/BRIEF.md:38:- Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
  69: docs/BRIEF.md:39:- Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
  70: docs/BRIEF.md:57:- Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
  71: docs/BRIEF.md:59:- Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
  72: docs/BRIEF.md:84:6. A blocking review finding not cleared in three rounds.
  73: Name              Length
  74: ----              ------
  75: BRIEF.md            7403
  76: PLAN.md             3080
  77: LEVEL_MANIFEST.md  11557
  78: GOVERNANCE.md       1439
  79: 
  80: 
  81: 
  82: exec
  83: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'; rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"' -g '"'!.omx/logs/**'"' -g '"'!package-lock.json'"' -g '"'!pnpm-lock.yaml'"' | Select-Object -First 100" in C:\Users\Disaster Recovery 4\restoration-world-r0
  84: exec
  85: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$files = @('"'docs/BRIEF.md','docs/PLAN.md','docs/LEVEL_MANIFEST.md','docs/GOVERNANCE.md'); foreach ("'$file in $files) { Write-Output $file; $line = 0; Get-Content $file | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
  86:  succeeded in 323ms:
  87: ---
  88: name: code-review
  89: description: Run a comprehensive code review
  90: ---
  91: 
  92: # Code Review Skill
  93: 
  94: Conduct a thorough code review for quality, security, and maintainability with severity-rated feedback.
  95: 
  96: ## When to Use
  97: 
  98: This skill activates when:
  99: - User requests "review this code", "code review"
 100: - Before merging a pull request
 101: - After implementing a major feature
 102: - User wants quality assessment
 103: 
 104: ## What It Does
 105: 
 106: ## GPT-5.4 Guidance Alignment
 107: 
 108: - Default to concise, evidence-dense progress and completion reporting unless the user or risk level requires more detail.
 109: - Treat newer user task updates as local overrides for the active workflow branch while preserving earlier non-conflicting constraints.
 110: - If correctness depends on additional inspection, retrieval, execution, or verification, keep using the relevant tools until the review is grounded.
 111: - Continue through clear, low-risk, reversible next steps automatically; ask only when the next step is materially branching, destructive, or preference-dependent.
 112: 
 113: Delegates to the `code-reviewer` agent (THOROUGH tier) for deep analysis:
 114: 
 115: 1. **Identify Changes**
 116:    - Run `git diff` to find changed files
 117:    - Determine scope of review (specific files or entire PR)
 118: 
 119: 2. **Review Categories**
 120:    - **Security** - Hardcoded secrets, injection risks, XSS, CSRF
 121:    - **Code Quality** - Function size, complexity, nesting depth
 122:    - **Performance** - Algorithm efficiency, N+1 queries, caching
 123:    - **Best Practices** - Naming, documentation, error handling
 124:    - **Maintainability** - Duplication, coupling, testability
 125: 
 126: 3. **Severity Rating**
 127:    - **CRITICAL** - Security vulnerability (must fix before merge)
 128:    - **HIGH** - Bug or major code smell (should fix before merge)
 129:    - **MEDIUM** - Minor issue (fix when possible)
 130:    - **LOW** - Style/suggestion (consider fixing)
 131: 
 132: 4. **Specific Recommendations**
 133:    - File:line locations for each issue
 134:    - Concrete fix suggestions
 135:    - Code examples where applicable
 136: 
 137: ## Agent Delegation
 138: 
 139: ```
 140: delegate(
 141:   role="code-reviewer",
 142:   tier="THOROUGH",
 143:   prompt="CODE REVIEW TASK
 144: 
 145: Review code changes for quality, security, and maintainability.
 146: 
 147: Scope: [git diff or specific files]
 148: 
 149: Review Checklist:
 150: - Security vulnerabilities (OWASP Top 10)
 151: - Code quality (complexity, duplication)
 152: - Performance issues (N+1, inefficient algorithms)
 153: - Best practices (naming, documentation, error handling)
 154: - Maintainability (coupling, testability)
 155: 
 156: Output: Code review report with:
 157: - Files reviewed count
 158: - Issues by severity (CRITICAL, HIGH, MEDIUM, LOW)
 159: - Specific file:line locations
 160: - Fix recommendations
 161: - Approval recommendation (APPROVE / REQUEST CHANGES / COMMENT)"
 162: )
 163: ```
 164: 
 165: ## External Model Consultation (Preferred)
 166: 
 167: The code-reviewer agent SHOULD consult Codex for cross-validation.
 168: 
 169: ### Protocol
 170: 1. **Form your OWN review FIRST** - Complete the review independently
 171: 2. **Consult for validation** - Cross-check findings with Codex
 172: 3. **Critically evaluate** - Never blindly adopt external findings
 173: 4. **Graceful fallback** - Never block if tools unavailable
 174: 
 175: ### When to Consult
 176: - Security-sensitive code changes
 177: - Complex architectural patterns
 178: - Unfamiliar codebases or languages
 179: - High-stakes production code
 180: 
 181: ### When to Skip
 182: - Simple refactoring
 183: - Well-understood patterns
 184: - Time-critical reviews
 185: - Small, isolated changes
 186: 
 187: ### Tool Usage
 188: Before first MCP tool use, call `ToolSearch("mcp")` to discover deferred MCP tools.
 189: Use `mcp__x__ask_codex` with `agent_role: "code-reviewer"`.
 190: If ToolSearch finds no MCP tools, fall back to the `code-reviewer` agent.
 191: 
 192: **Note:** Codex calls can take up to 1 hour. Consider the review timeline before consulting.
 193: 
 194: ## Output Format
 195: 
 196: ```
 197: CODE REVIEW REPORT
 198: ==================
 199: 
 200: Files Reviewed: 8
 201: Total Issues: 15
 202: 
 203: CRITICAL (0)
 204: -----------
 205: (none)
 206: 
 207: HIGH (3)
 208: --------
 209: 1. src/api/auth.ts:42
 210:    Issue: User input not sanitized before SQL query
 211:    Risk: SQL injection vulnerability
 212:    Fix: Use parameterized queries or ORM
 213: 
 214: 2. src/components/UserProfile.tsx:89
 215:    Issue: Password displayed in plain text in logs
 216:    Risk: Credential exposure
 217:    Fix: Remove password from log statements
 218: 
 219: 3. src/utils/validation.ts:15
 220:    Issue: Email regex allows invalid formats
 221:    Risk: Accepts malformed emails
 222:    Fix: Use proven email validation library
 223: 
 224: MEDIUM (7)
 225: ----------
 226: ...
 227: 
 228: LOW (5)
 229: -------
 230: ...
 231: 
 232: RECOMMENDATION: REQUEST CHANGES
 233: 
 234: Critical security issues must be addressed before merge.
 235: ```
 236: 
 237: ## Review Checklist
 238: 
 239: The code-reviewer agent checks:
 240: 
 241: ### Security
 242: - [ ] No hardcoded secrets (API keys, passwords, tokens)
 243: - [ ] All user inputs sanitized
 244: - [ ] SQL/NoSQL injection prevention
 245: - [ ] XSS prevention (escaped outputs)
 246: - [ ] CSRF protection on state-changing operations
 247: - [ ] Authentication/authorization properly enforced
 248: 
 249: ### Code Quality
 250: - [ ] Functions < 50 lines (guideline)
 251: - [ ] Cyclomatic complexity < 10
 252: - [ ] No deeply nested code (> 4 levels)
 253: - [ ] No duplicate logic (DRY principle)
 254: - [ ] Clear, descriptive naming
 255: 
 256: ### Performance
 257: - [ ] No N+1 query patterns
 258: - [ ] Appropriate caching where applicable
 259: - [ ] Efficient algorithms (avoid O(nÂ²) when O(n) possible)
 260: - [ ] No unnecessary re-renders (React/Vue)
 261: 
 262: ### Best Practices
 263: - [ ] Error handling present and appropriate
 264: - [ ] Logging at appropriate levels
 265: - [ ] Documentation for public APIs
 266: - [ ] Tests for critical paths
 267: - [ ] No commented-out code
 268: 
 269: ## Approval Criteria
 270: 
 271: **APPROVE** - No CRITICAL or HIGH issues, minor improvements only
 272: **REQUEST CHANGES** - CRITICAL or HIGH issues present
 273: **COMMENT** - Only LOW/MEDIUM issues, no blocking concerns
 274: 
 275: 
 276: ## Scenario Examples
 277: 
 278: **Good:** The user says `continue` after the workflow already has a clear next step. Continue the current branch of work instead of restarting or re-asking the same question.
 279: 
 280: **Good:** The user changes only the output shape or downstream delivery step (for example `make a PR`). Preserve earlier non-conflicting workflow constraints and apply the update locally.
 281: 
 282: **Bad:** The user says `continue`, and the workflow restarts discovery or stops before the missing verification/evidence is gathered.
 283: 
 284: ## Use with Other Skills
 285: 
 286: **With Team:**
 287: ```
 288: /team "review recent auth changes and report findings"
 289: ```
 290: Includes coordinated review execution across specialized agents.
 291: 
 292: **With Ralph:**
 293: ```
 294: /ralph code-review then fix all issues
 295: ```
 296: Review code, get feedback, fix until approved.
 297: 
 298: **With Ultrawork:**
 299: ```
 300: /ultrawork review all files in src/
 301: ```
 302: Parallel code review across multiple files.
 303: 
 304: ## Best Practices
 305: 
 306: - **Review early** - Catch issues before they compound
 307: - **Review often** - Small, frequent reviews better than huge ones
 308: - **Address CRITICAL/HIGH first** - Fix security and bugs immediately
 309: - **Consider context** - Some "issues" may be intentional trade-offs
 310: - **Learn from reviews** - Use feedback to improve coding practices
 311: receipts\round2-codex.md
 312: receipts\round1-codex.md
 313: receipts\round0-codex.md
 314: docs\BRIEF.md
 315: docs\PLAN.md
 316: docs\LEVEL_MANIFEST.md
 317: docs\GOVERNANCE.md
 318: 
 319:  succeeded in 327ms:
 320: docs/BRIEF.md
 321:    1: # RESTORATION WORLD â€” BRIEF v1.2 (Godot 4.7 client, staged build)
 322:    2: 
 323:    3: ## AUTHORITY
 324:    4: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
 325:    5: - Source order, highest first:
 326:    6:   1. Legal, safety and security rules (any source).
 327:    7:   2. Founder Master Intent v1.2 (Google Drive).
 328:    8:   3. Linear "Project $3B Spec 03".
 329:    9:   4. Spec 06.
 330:   10:   5. Linear UNI-2774.
 331:   11:   6. This brief and LEVEL_MANIFEST.md.
 332:   12: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
 333:   13: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
 334:   14: 
 335:   15: ## FOUNDER DECISIONS RECORDED (9 October)
 336:   16: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
 337:   17: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
 338:   18: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
 339:   19: 4. Level manifest: levels 1â€“22 structure approved; exact checks written before each level is built.
 340:   20: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred pending founder sign-off.
 341:   21: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
 342:   22: 7. Engine: Godot 4.7.
 343:   23: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
 344:   24: 9. Identity: one local test identity. Real identity model not decided; levels 23â€“24 blocked.
 345:   25: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
 346:   26: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
 347:   27: 12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
 348:   28: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
 349:   29: 
 350:   30: ## OPEN (blocking)
 351:   31: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
 352:   32: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
 353:   33: - Founder ratification of LEVEL_MANIFEST.md v0.2 and the listed deferrals.
 354:   34: - Onboarding count (decision 12).
 355:   35: 
 356:   36: ## ROUND 0 / ROUND 1 / ROUND 2 â€” CROSS-VENDOR REVIEW GATE
 357:   37: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
 358:   38: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
 359:   39: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
 360:   40: - The review gates the next phase only. It does not certify the build.
 361:   41: 
 362:   42: ## ARCHITECTURE RULE
 363:   43: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
 364:   44: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
 365:   45: - Mission Control's World tab reads the same state.
 366:   46: - JSON schema defined once; GDScript types generated from it.
 367:   47: 
 368:   48: ## PLAYTEST HARNESS
 369:   49: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
 370:   50: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
 371:   51: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
 372:   52: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
 373:   53: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
 374:   54: 
 375:   55: ## LEVELS
 376:   56: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
 377:   57: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
 378:   58: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
 379:   59: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
 380:   60: 
 381:   61: ## EVIDENCE AND LANGUAGE
 382:   62: - Ladder: LEARNED â†’ REMEMBERED â†’ SIMULATED â†’ DEMONSTRATED â†’ VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
 383:   63: - Never "certified" or "ready for certification" against a person.
 384:   64: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
 385:   65: - Australian and New Zealand addresses, AUD and local time.
 386:   66: 
 387:   67: ## ASSETS
 388:   68: - Textures and skies: Poly Haven (CC0), licence recorded per file.
 389:   69: - Buildings and rooms: modular kit modelled in Blender.
 390:   70: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
 391:   71: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
 392:   72: 
 393:   73: ## RECEIPTS AND REPORTING
 394:   74: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
 395:   75: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
 396:   76: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
 397:   77: 
 398:   78: ## STOP CONDITIONS
 399:   79: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
 400:   80: 2. Credentials: any sign-in the agent doesn't already hold.
 401:   81: 3. Identity: levels 23â€“24 wait for the identity ruling.
 402:   82: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
 403:   83: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
 404:   84: 6. A blocking review finding not cleared in three rounds.
 405:   85: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
 406: docs/PLAN.md
 407:    1: # PLAN v1.2 â€” Restoration World (for round 2 review)
 408:    2: 
 409:    3: Phase 0 â€” Local preparation (allowed now; local and reversible)
 410:    4: - docs/ files: BRIEF v1.2, LEVEL_MANIFEST v0.2, GOVERNANCE v1.1, this plan.
 411:    5: - Write canonical governance copies to docs/governance/ and record fingerprints.
 412:    6: - Read the enforcer-v1 brief from Pi-Dev-Ops; propose adaptations for founder approval.
 413:    7: - Install nothing. No spending. No network writes.
 414:    8: 
 415:    9: Phase 1 â€” Authority closure (global gate)
 416:   10: - Founder ratifies LEVEL_MANIFEST v0.2 and the deferrals.
 417:   11: - Founder names assessors for DEMONSTRATED and VERIFIED sign-off.
 418:   12: - Founder rules on the onboarding count (24 stated; Spec 03 says 21).
 419:   13: - Enforcer adopted and fingerprinted (protected actions stay blocked until then).
 420:   14: 
 421:   15: Phase 2 â€” Repository and toolchain (after Phase 1)
 422:   16: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
 423:   17: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget (exact IDs found by search). Install @gltf-transform/cli via npm. Add gdUnit4.
 424:   18: - Pin versions in receipts/toolchain.md: engine patch, template SHA, addon, CLI versions.
 425:   19: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
 426:   20: 
 427:   21: Phase 3 â€” Design and contracts
 428:   22: - Five design documents under docs/, each citing the Spec 03 section it implements.
 429:   23: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
 430:   24: - Shared JSON schema; generated GDScript types.
 431:   25: 
 432:   26: Phase 4 â€” Harness before any level
 433:   27: - DebugConsole, export scan and exported-client smoke test; negative tests for privileged controls.
 434:   28: - Isolated test service for fixtures; server-side checks for normal commands.
 435:   29: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
 436:   30: - Separate live performance benchmark with stall threshold.
 437:   31: 
 438:   32: Phase 5 â€” Levels, in manifest order, with prerequisites
 439:   33: - Tier A (owner-first slice) L1â€“L8, then Tier B L9â€“L20, Tier C L21â€“L22, Tier D L23â€“L24 blocked.
 440:   34: - Prerequisites enforced: a blocked prerequisite marks dependents BLOCKED.
 441:   35: - Exact checks written and shown to the founder before each level is built.
 442:   36: 
 443:   37: Phase 6 â€” Assets (foundation before levels, not after)
 444:   38: - Foundational assets (modular room kit, shared environment, HUD theme, core equipment) built before L1.
 445:   39: - Each level then carries its own asset additions and its own material and performance checks.
 446:   40: - Poly Haven textures (CC0), included free inference only, Blender cleanup, gltf-transform.
 447:   41: 
 448:   42: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
 449:   43: 
 450:   44: Release to Paying Clients is excluded from this plan. It needs a separate founder action after staging playtest.
 451:   45: 
 452:   46: Known gaps: assessor names; onboarding count; Spec 03 coverage deferrals not yet signed; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
 453: docs/LEVEL_MANIFEST.md
 454:    1: # LEVEL MANIFEST v0.2 â€” Restoration World (DRAFT, owner-first, pending founder ratification)
 455:    2: 
 456:    3: Status: DRAFT. Supersedes v0.1. Built from founder decisions recorded on 9 October:
 457:    4: - Owner first; the technician claim is kept only as level 2 (the loop proof). The rest of the technician pathway belongs to CARSI.
 458:    5: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
 459:    6: - Onboarding count recorded as 24, as the founder stated. Spec 03 says 21. Spec 03 needs correcting or the Founder Master needs checking. Until then the 24 is the founder's stated count, not verified.
 460:    7: - Build ahead of the Founder Master's order, playable slice only, on fictional data.
 461:    8: - Local test identity only. Levels 23 and 24 stay blocked on the real identity decision.
 462:    9: 
 463:   10: Rules for every level:
 464:   11: - DONE only when every test below passes on film with a completion record, material, performance and rules tests pass, the cross-vendor review returns no blocking finding, and receipts name both repositories and exact commits (see BRIEF).
 465:   12: - A level's acceptance run fails if it ends before its final assertion.
 466:   13: - Every Spec 03 requirement a level claims must be named with an exact test. Requirements no level covers are listed as GAP and are blocked, not silently dropped.
 467:   14: - Prerequisites are declared for every level. A blocked prerequisite marks the level BLOCKED.
 468:   15: 
 469:   16: Test IDs: ACC-n acceptance assertion; RUL-n rules test in the world service; MAT material audit (semantic, not presence-only); PRF live performance benchmark; FIL film checkpoints read by the reviewer.
 470:   17: 
 471:   18: ---
 472:   19: 
 473:   20: ## TIER A â€” Owner-first vertical slice (levels 1â€“8)
 474:   21: 
 475:   22: ### L1 â€” Business profile and home base
 476:   23: - Pathway: Business Owner Path, start.
 477:   24: - Prerequisites: none.
 478:   25: - ACC-1a owner creates a fictional business profile with an Australian address, AUD and local time.
 479:   26: - ACC-1b the home base shows office, dispatch, equipment bay, vehicle area and drying storage.
 480:   27: - ACC-1c owner camera: high wide shot tilting to the building.
 481:   28: - ACC-1d HUD: six-item top nav and four-stat header present.
 482:   29: - RUL-1 the home base state comes from the service, not the client.
 483:   30: - Covers: 9.3A, 9.5 Business Owner Path (start), 9.6A.
 484:   31: 
 485:   32: ### L2 â€” Technician claim: the loop proof
 486:   33: - Pathway: New Technician path, one claim only. Full technician pathway is CARSI's.
 487:   34: - Prerequisites: L1.
 488:   35: - ACC-2a a technician assigned to the owner's business enters the water-loss claim site from the home base.
 489:   36: - ACC-2b wet room shows moisture zones; drying progress visible.
 490:   37: - ACC-2c decision card: four options, each with stated drying time, cost, client satisfaction and reputation effects.
 491:   38: - ACC-2d choosing an option changes state and the consequence is visible on film.
 492:   39: - RUL-2 effects are computed by the service; the client only displays them.
 493:   40: - Covers: 9.1A consequence, 9.9, 9.2.
 494:   41: 
 495:   42: ### L3 â€” Workforce setup and invite staff
 496:   43: - Pathway: Business Owner Path (workforce setup, invite staff).
 497:   44: - Prerequisites: L1.
 498:   45: - ACC-3a owner adds three fictional people with roles (owner, senior technician, administrator).
 499:   46: - ACC-3b one person holds two roles; the record is shared; no duplicate identity created.
 500:   47: - ACC-3c each role sees only its permitted actions (action-scoped permissions).
 501:   48: - RUL-3a a role change does not reset earned progression.
 502:   49: - RUL-3b a denied action returns the reason and writes an audit entry.
 503:   50: - Covers: 9.4 role stacking, 9.5 workforce setup, 9.8 one identity.
 504:   51: 
 505:   52: ### L4 â€” Baseline capability and first resource decision
 506:   53: - Pathway: Business Owner Path (baseline capability); owner first-session.
 507:   54: - Prerequisites: L3.
 508:   55: - ACC-4a business-readiness view shows baseline capability with provenance labels (verified, self-declared, simulated, inferred).
 509:   56: - ACC-4b owner makes one resource or training decision and sees the consequence.
 510:   57: - ACC-4c non-game mode: the same baseline and decision are available as a text and dashboard view, with identical outcomes (RUL-4 parity).
 511:   58: - Covers: 9.6A, 9.11 non-game mode, 9.13.
 512:   59: 
 513:   60: ### L5 â€” Claim management
 514:   61: - Pathway: Business Owner Path (claim management).
 515:   62: - Prerequisites: L2, L3.
 516:   63: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
 517:   64: - ACC-5b a quality outcome changes business growth; raw headcount changes nothing (RUL-5).
 518:   65: - ACC-5c the claim progresses with no two roles online at once (asynchronous).
 519:   66: - Covers: 9.6, 9.7, 10.4.
 520:   67: 
 521:   68: ### L6 â€” Regional map, Queensland
 522:   69: - Prerequisites: L1.
 523:   70: - ACC-6a map zooms Australia â†’ Queensland.
 524:   71: - ACC-6b a claim cluster appears as an operational marker from service state.
 525:   72: - ACC-6c no decorative-only geography.
 526:   73: - Covers: 9.3 navigation grammar, 9.3I.
 527:   74: 
 528:   75: ### L7 â€” Mission Control twin
 529:   76: - Prerequisites: L3, L4.
 530:   77: - ACC-7a owner view shows staff, equipment and capability; every value carries a provenance label.
 531:   78: - ACC-7b simulated values are labelled "simulation".
 532:   79: - ACC-7c Mission Control World tab reads the same state (parity test).
 533:   80: - RUL-7 a value without provenance fails.
 534:   81: - Covers: 9.13, 9.2 one world state.
 535:   82: 
 536:   83: ### L8 â€” Business coaching: first session
 537:   84: - Pathway: Business Owner first session, coaching entry point.
 538:   85: - Prerequisites: L1â€“L5.
 539:   86: - ACC-8 within one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven steps must complete; a missing step fails.
 540:   87: - RUL-8a no registration wall before the world is visible (progressive profiling).
 541:   88: - RUL-8b no engagement traps: no streak loss, no timers, no purchase-to-progress (9.8 dark-pattern list).
 542:   89: - Covers: 9.6A, 9.8.
 543:   90: 
 544:   91: ---
 545:   92: 
 546:   93: ## TIER B â€” Staff pathways, coaching depth, onboarding and content (levels 9â€“20)
 547:   94: 
 548:   95: ### L9 â€” Team development plan
 549:   96: - Pathway: Business Owner (team development); trainer and mentor role.
 550:   97: - Prerequisites: L3, L4.
 551:   98: - ACC-9 owner assigns training and mentoring; workload and fatigue shown; a mentor's activity raises a mentee's capability more than attendance alone (RUL-9).
 552:   99: - Covers: 9.1B, 9.4 trainer/mentor, 10.3.
 553:  100: 
 554:  101: ### L10 â€” Management and operations path
 555:  102: - Pathway: Management/Operations path (induction â†’ resource allocation â†’ supervision â†’ QA).
 556:  103: - Prerequisites: L3, L5.
 557:  104: - ACC-10 manager allocates resources, supervises a claim and runs a quality check; each action permitted by role only.
 558:  105: - Covers: 9.4 management, 9.5 Management/Operations.
 559:  106: 
 560:  107: ### L11 â€” Administration path
 561:  108: - Pathway: Administration path (intake â†’ scheduling â†’ authorisations â†’ document control).
 562:  109: - Prerequisites: L3, L5.
 563:  110: - ACC-11 admin completes intake, customer communication and document control; poor documentation lowers claim quality (RUL-11).
 564:  111: - Covers: 9.4 administration, 9.5 Administration.
 565:  112: 
 566:  113: ### L12 â€” Estimator path
 567:  114: - Pathway: Estimator path (scope â†’ documentation â†’ estimating â†’ complex claims).
 568:  115: - Prerequisites: L3, L5.
 569:  116: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence for the claim.
 570:  117: - Covers: 9.4 estimator, 9.5 Estimator.
 571:  118: 
 572:  119: ### L13 â€” Temporary and surge worker path
 573:  120: - Pathway: Temporary/surge worker (short onboarding â†’ WHS basics â†’ simple authorised tasks â†’ supervised field work).
 574:  121: - Prerequisites: L2, L3.
 575:  122: - ACC-13 worker completes short onboarding and one simple authorised task; a task outside authority is refused (RUL-13 permission test).
 576:  123: - Covers: 9.4 temporary field assistant, 9.8 short role-bounded pathways.
 577:  124: 
 578:  125: ### L14 â€” Business growth and branches
 579:  126: - Prerequisites: L5, L9.
 580:  127: - ACC-14 capacity and branch expansion change only from earned capability and quality, not spending (RUL-14).
 581:  128: - Covers: 9.1B, 9.3A growth, 10.1.
 582:  129: 
 583:  130: ### L15 â€” Equipment and supplier bay
 584:  131: - Prerequisites: L1.
 585:  132: - ACC-15 supplier demo available; buying supplier items changes no earned values (RUL-15).
 586:  133: - Covers: 9.3F, 10.1.
 587:  134: 
 588:  135: ### L16 â€” Events and Demo Day hall
 589:  136: - Prerequisites: L8.
 590:  137: - ACC-16 attendance earns the lightest value; practical demonstration earns more; later application earns most (RUL-16, four-stage weighting).
 591:  138: - Covers: 11, 10.3.
 592:  139: 
 593:  140: ### L17 â€” Claim loss set (12 scenarios Ã— 3 tiers)
 594:  141: - Prerequisites: L2, L5.
 595:  142: - ACC-17a 36 scenarios load from data files validated against the authoring schema.
 596:  143: - ACC-17b a mastered scenario yields no repeat major points (farming test).
 597:  144: - ACC-17c difficulty and replay variation: beginner, reduced guidance and independent modes each change the scenario as specified.
 598:  145: - Covers: 9.10, 9.15 (validation only; publishing governance is deferred).
 599:  146: 
 600:  147: ### L18 â€” NRPG onboarding, modules 1â€“12
 601:  148: - Pathway: NRPG/Business onboarding.
 602:  149: - Prerequisites: L1, L3.
 603:  150: - ACC-18 modules 1â€“12 completed in order; each module records a learning state (learned, not demonstrated).
 604:  151: - Covers: 9.5 onboarding, 9.12 evidence ladder.
 605:  152: 
 606:  153: ### L19 â€” NRPG onboarding, modules 13â€“24
 607:  154: - Prerequisites: L18.
 608:  155: - ACC-19 modules 13â€“24 completed; NRPG eligibility shown only after all 24 and the evidence rules (see L24 for verification).
 609:  156: - Covers: 9.5 NRPG eligibility, 9.12.
 610:  157: 
 611:  158: ### L20 â€” Interlocking claim across roles
 612:  159: - Prerequisites: L10, L11, L12, L13.
 613:  160: - ACC-20a one claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
 614:  161: - ACC-20b a technician error creates a documentation consequence for the administrator (RUL-20).
 615:  162: - ACC-20c asynchronous: the claim progresses with no two roles online together.
 616:  163: - Covers: 9.6.
 617:  164: 
 618:  165: ---
 619:  166: 
 620:  167: ## TIER C â€” Polish (levels 21â€“22)
 621:  168: 
 622:  169: ### L21 â€” Art direction pass
 623:  170: - Prerequisites: all of L1â€“L20 that are DONE.
 624:  171: - ACC-21 all eight quality-bar points pass on the reviewer's frames.
 625:  172: - ACC-21b no placeholder cubes in a filmed run.
 626:  173: - MAT semantic audit on every mesh.
 627:  174: - Covers: 9.2 visual language.
 628:  175: 
 629:  176: ### L22 â€” Performance and presets
 630:  177: - Prerequisites: L21.
 631:  178: - PRF-22 live benchmark at 1080p medium on this desktop: average at or above 60 fps AND 1% low frame time reported with warm-up and fixed duration. Movie Maker footage is not proof.
 632:  179: - Stall threshold stated before measuring.
 633:  180: - Covers: 9.2 efficiency.
 634:  181: 
 635:  182: ---
 636:  183: 
 637:  184: ## TIER D â€” Blocked on founder rulings (levels 23â€“24)
 638:  185: 
 639:  186: ### L23 â€” Identity and resume
 640:  187: - BLOCKED: real identity model not decided. Local test identity only until ruled.
 641:  188: - Covers: 9.4 role stacking (full), 9.8 cross-device resume.
 642:  189: 
 643:  190: ### L24 â€” Learning and community records
 644:  191: - BLOCKED: depends on L23 and the professional evidence rules approved on 9 October (see BRIEF evidence rules).
 645:  192: - Covers: 9.12 evidence (verification), 11 community and moderation.
 646:  193: 
 647:  194: ---
 648:  195: 
 649:  196: ## Deferred (founder-approved deferral, not built in this build)
 650:  197: - External training provider pathway (9.5) â€” deferred.
 651:  198: - Creator and event participant roles (9.4) â€” deferred.
 652:  199: - Scenario publishing and review governance (9.15) â€” deferred beyond validation.
 653:  200: - Referral and plumbing partner pathway (9.5) â€” deferred.
 654:  201: - Experienced / returning professional pathway (9.5) â€” deferred.
 655:  202: - XR and spatial (9A) â€” deferred.
 656:  203: - Technician pathway beyond L2 â€” owned by CARSI.
 657:  204: 
 658:  205: Deferrals need the founder's explicit sign-off before they count. Until then each is a GAP.
 659:  206: 
 660:  207: ## Coverage summary
 661:  208: - Covered by named tests: 9.3, 9.4 (except creator and external), 9.5 (owner, management, admin, estimator, temporary, onboarding), 9.6, 9.6A, 9.7, 9.8, 9.9, 9.10, 9.11 (non-game mode at L4), 9.12 (partly; verification at L24), 9.13, 9.14, 10.1â€“10.4, 11 (partly; community at L24).
 662:  209: - GAP until ratified: 9.4 external provider and creator; 9.5 external provider, returning professional, referral partner; 9.15 publishing governance; 9A XR.
 663:  210: 
 664:  211: ## Founder ratification required
 665:  212: - Ratify this structure and the deferrals above.
 666:  213: - Confirm the 24-onboarding-module count, or correct Spec 03 to 21.
 667:  214: - Confirm L2 is the only technician level in this build.
 668: docs/GOVERNANCE.md
 669:    1: # GOVERNANCE v1.1 â€” status and design (9 October)
 670:    2: 
 671:    3: Design (decided):
 672:    4: - Canonical copies live in this repo under docs/governance/, each with a SHA-256 fingerprint recorded here.
 673:    5: - Desktop copies are mirrors. Every run compares fingerprints. A mismatch stops the run.
 674:    6: - Only the founder approves a rule change. The agent may propose a change; it may not apply one.
 675:    7: - Every protected action needs a receipt naming the exact rule fingerprints it passed under.
 676:    8: 
 677:    9: Status of each gate:
 678:   10: - Self-improvement charter: ADOPTED with the sandbox swapped for a local folder on the desktop. Canonical copy to be written to docs/governance/charter.md.
 679:   11: - Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
 680:   12: - Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
 681:   13: - Desktop status (checked): autonomy-ladder and proof-discipline found under .claude\skills. Named skills enforcer, self-improvement-charter and standing-loop not found at expected paths; enforcement-loop not at its expected path.
 682:   14: 
 683:   15: Gate for this repo right now: no protected action runs until the enforcer is adopted and fingerprinted. Local, reversible steps only until then.
 684: 
 685: codex
 686: I’m using the code-review skill for an independent adversarial check. The revised documents address several round 1 issues, but the manifest still has incomplete blocked levels and coverage claims that need checking against their tests.
 687: exec
 688: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$files = @('"'receipts/round1-codex.md','receipts/round0-codex.md','receipts/round2-codex.md'); foreach ("'$file in $files) { Write-Output $file; $line = 0; Get-Content -Encoding UTF8 $file | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 689: exec
 690: "C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "git status --short; git log -3 --oneline; rg --files --hidden -g '"'!node_modules'"' -g '"'!.git'"'; Get-ChildItem -Force | Select-Object Name,Mode; Test-Path docs/governance" in C:\Users\Disaster Recovery 4\restoration-world-r0
 691:  succeeded in 329ms:
 692: fatal: not a git repository (or any of the parent directories): .git
 693: fatal: not a git repository (or any of the parent directories): .git
 694: receipts\round2-codex.md
 695: receipts\round1-codex.md
 696: receipts\round0-codex.md
 697: docs\PLAN.md
 698: docs\LEVEL_MANIFEST.md
 699: docs\GOVERNANCE.md
 700: docs\BRIEF.md
 701: 
 702: Name     Mode  
 703: ----     ----  
 704: docs     d-----
 705: receipts d-----
 706: False
 707: 
 708: 
 709: 

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -Encoding UTF8 receipts/round1-codex.md -Tail 180; rg -n 'Spec 03|9\\.1C|9\\.14|10\\.2|unsafe|shortcut|quality|BLOCKING|Blocking|Founder|founder|authority|terminal' receipts/round1-codex.md | Select-Object -Last 60" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 276ms:
```
Parallel code review across multiple files.

## Best Practices

- **Review early** - Catch issues before they compound
- **Review often** - Small, frequent reviews better than huge ones
- **Address CRITICAL/HIGH first** - Fix security and bugs immediately
- **Consider context** - Some "issues" may be intentional trade-offs
- **Learn from reviews** - Use feedback to improve coding practices

codex
I’m using the code-review skill’s severity and evidence checks for this document review. One concrete issue is already clear: the plan places asset creation after all levels, even though every level requires production materials and a visual review to reach DONE.
mcp: codex_apps/linear.get_document started
mcp: codex_apps/linear.get_document started
mcp: codex_apps/google_drive.search started
mcp: codex_apps/linear.get_document (completed)
mcp: codex_apps/linear.get_document (completed)
mcp: codex_apps/google_drive.search (completed)
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'omx explore --prompt "Read-only lookup: locate SKILL.md files named exactly enforcer, self-improvement-charter, standing-loop, autonomy-ladder, proof-discipline under C:/Users/Disaster Recovery 4/.claude/skills and C:/Users/Disaster Recovery 4/.codex/skills. Report exact existing paths only; do not infer substitutes."' in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 869ms:
Error: [explore] cargo was not found. Install a Rust toolchain, use a compatible packaged omx-explore prebuilt, or set OMX_EXPLORE_BIN to a prebuilt harness binary.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$governanceRoots = @((Join-Path $env:USERPROFILE '"'.claude/skills'), (Join-Path "'$env:USERPROFILE '"'.codex/skills')); foreach ("'$governanceRoot in $governanceRoots) { if (Test-Path -LiteralPath $governanceRoot) { rg --files --hidden -g SKILL.md $governanceRoot | rg '"'[\\\\/](enforcer|self-improvement-charter|standing-loop|autonomy-ladder|proof-discipline|enforcement-loop)[\\\\/]' } }; "'$manifestLine = 0; Get-Content -Encoding UTF8 docs/LEVEL_MANIFEST.md | ForEach-Object { $manifestLine++; if ($manifestLine -ge 75 -and $manifestLine -le 115) { '"'{0,4}: {1}' -f "'$manifestLine, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 383ms:
C:\Users\Disaster Recovery 4\.claude\skills\autonomy-ladder\SKILL.md
C:\Users\Disaster Recovery 4\.claude\skills\proof-discipline\SKILL.md
  75: ### Level 11 — Home base network
  76: - Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
  77: - Acceptance: ACC-11 the home base shows a link to the network district; ACC-11b the network view shows capacity from service state.
  78: 
  79: ### Level 12 — NRPG Headquarters / professional district
  80: - Covers: 9.3C, 9.12 professional evidence, 9.5 "does not convert a plumber into a member".
  81: - Acceptance: ACC-12 membership readiness is shown; ACC-12b a non-restoration trade account is shown the referral path only and cannot reach member status (RUL-12).
  82: 
  83: ### Level 13 — Disaster Recovery centre
  84: - Covers: 9.3D consumer and demand layer, 9.5 Referral path.
  85: - Acceptance: ACC-13 incoming incidents appear with routing; ACC-13b a referral keeps customer consent recorded (RUL-13).
  86: 
  87: ### Level 14 — Synthex Media / knowledge district
  88: - Covers: 9.3E, 11 community and moderation.
  89: - Acceptance: ACC-14 content items show an approval state; ACC-14b an unapproved item cannot publish (RUL-14).
  90: 
  91: ### Level 15 — Equipment and supplier bay
  92: - Covers: 9.3F commercial presence; 10.1 "commercial presence must never purchase competence or earned reputation".
  93: - Acceptance: ACC-15 a supplier demo is available; ACC-15b a paid supplier item grants no Reputation or capability (RUL-15: an assertion that purchase does not change earned values).
  94: 
  95: ### Level 16 — Events and Demo Day hall
  96: - Covers: 11 events, 10.3 Demo Day weighting (attendance < completed learning < practical demonstration < later application).
  97: - Acceptance: ACC-16 attendance grants the lightest value; ACC-16b practical demonstration grants more (RUL-16).
  98: 
  99: ### Level 17 — Claim sites loss set
 100: - Covers: 9.10 scenario difficulty and replay, 9.15 scenario authoring (data-driven).
 101: - Acceptance: ACC-17 12 loss scenarios × 3 tiers load from data files, not code; ACC-17b each scenario validates against the authoring schema; ACC-17c a mastered scenario does not yield repeat major points (RUL-17, farming test).
 102: - Rules: RUL-17 scenario data validation; no scenario is hard-coded in the client.
 103: 
 104: ### Level 18 — Owner pathway
 105: - Covers: 9.5 Business Owner Path, 9.6A owner first session, 9.7 business fairness.
 106: - Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.
 107: 
 108: ### Level 19 — Admin and estimator pathways
 109: - Covers: 9.4 "admin and estimating are first-class game paths", 9.5 Administration and Estimator Paths.
 110: - Acceptance: ACC-19 an admin completes claim intake and document control; ACC-19b an estimator completes scope and estimate; neither path requires the technician game.
 111: 
 112: ### Level 20 — Interlocking claim
 113: - Covers: 9.6 interlocking claim play, asynchronous participation, consequences crossing roles.
 114: - Acceptance: ACC-20 one claim passes through intake, triage, inspection, field execution, document control and QA by different roles; ACC-20b an error by the technician creates a documentation consequence for the admin (RUL-20); ACC-20c the claim progresses with no two roles online at once (asynchronous test).
 115: 

codex
I checked Spec 03, Spec 06, and Founder Master Intent v1.2 directly. Some rows marked “covered” still lack tests for the stated requirement, especially action-scoped permissions, the owner’s first session, and evidence promotion. The receipt rule also names a single SHA without identifying both the client and service versions.
codex
**Verdict: BLOCKED.** The revisions improve fail-closed behaviour, but recording an unresolved prerequisite does not close it.

I reviewed all four documents and checked [Founder Master Intent v1.2](https://drive.google.com/file/d/1ereB8PeL_Sw_Uf1FYuvtbetM9WfX4fQe/view), [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5).

| Round 0 finding | Now fixed? |
|---|---|
| Authority contradictions | **Partial.** Invented founder ruling removed; decisions remain open and closure rules conflict. |
| Governance skills not located | **No.** Missing resources explicitly acknowledged. |
| No authoritative level manifest | **Partial.** Manifest exists, but remains draft and unratified. |
| Spec 03 coverage gaps | **Partial.** Several tests added; explicit GAPs and overstated coverage remain. |
| Truncated acceptance run can pass | **Fixed in specification.** Terminal record, counts and checkpoints are mandatory. |
| Debug exclusion unproven | **Fixed in specification, not demonstrated.** Export scanning and negative tests now required. |
| Receipts not bound to code | **Partial.** Invalidation added; complete tested-system identity missing. |
| Evidence wording undefined | **No.** Ordered labels still lack admission criteria. |
| Asset cost boundary unclear | **Partial.** Balance/overage checks added; cloud-GPU prohibition remains ambiguous. |
| Continuation crossing blocked dependencies | **Partial.** Prohibition added; prerequisite graph absent. |

**Remaining blocking findings**

1. **Authority closure has incompatible interpretations.** [PLAN:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:12>) blocks everything after Phase 1, while [BRIEF:65](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:65>) permits independent units to continue. An identity deferral could therefore block the entire slice or only Tier D. Define global prerequisites versus accepted, dependency-scoped deferrals. The source hierarchy also needs the Founder Master’s explicit exception that more restrictive governance, security and legal boundaries prevail. **Founder decisions required for the staged authority envelope.**

2. **Governance is neither located nor operationally admitted.** [GOVERNANCE:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:5>) supplies no exact paths and acknowledges three missing skills; my bounded search found only the two reported skills. The founder-confirmed replacement option conflicts with the literal “all five named skills” gate. Record canonical resources or approved substitutions and require their applicable admission/gate receipts—not merely file locations. The plan also lacks references proving Spec 06’s governance/SPM and discovery/reuse prerequisites are satisfied. **Founder input required if canonical resources cannot be recovered or replacements are proposed.**

3. **The acceptance oracle remains incomplete and unauthoritative.** [LEVEL_MANIFEST:3](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:3>) expressly prohibits DONE before ratification. Its requirement-to-test mapping rule is not implemented: “Covers” lines list sections without explicit assertion mappings, and levels 23–24 have no acceptance assertions. Complete the mapping and record versioned ratification after GAP disposition. **Founder ratification required; technical acceptance definitions still need engineering work.**

4. **Coverage declarations still permit incomplete scope to appear covered.** The [coverage table](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:143>) acknowledges unresolved business development, disciplines, roles/pathways, dark patterns, unsafe shortcuts, accessibility and authoring governance. Further omissions are hidden by “covered”:
   - Action-scoped permissions and role-specific information access lack explicit acceptance tests.
   - Owner first-session tests omit inviting a person, baseline capability and a resource/training decision.
   - [Level 16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:95>) claims four-stage event weighting but tests only attendance versus practical demonstration.
   - [Level 17](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:99>) tests scenario counts/schema/farming, not the claimed difficulty and replay variations.

   Map each requirement to assertions or mark it GAP. **Founder approval required for deferrals, including the currently unilateral 9A deferral.**

5. **Professional evidence can advance without defined proof.** [LEVEL_MANIFEST:46](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:46>) defines sequence, not admissible evidence, assessor authority, verification, expiry or revocation. “No skipping” does not prevent simulator activity from progressing sequentially into DEMONSTRATED/VERIFIED. Define those transitions and negative tests preventing simulation from granting professional status. **Founder/domain-policy decisions required where authoritative policy is absent.**

6. **Receipt identity does not identify both repositories.** The service lives in Unite-Group; the client lives in Restoration-World. [BRIEF:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:56>) requires a singular unspecified SHA. Require client and service repository/commit identities, schema/scenario/asset/settings digests, acceptance-script identity and exported-build identity. Define how invalidation changes DONE to stale and requires revalidation. **No founder decision required.**

7. **Continuation cannot enforce undeclared dependencies.** [BRIEF:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:41>) requires prerequisites to be DONE, but the manifest supplies almost no prerequisite relationships. After a blocked claim-site level, advancing to equipment placement currently requires inference. Declare prerequisites and decision gates for every level, propagate BLOCKED, and reconcile skipping with “do not reorder.” **Founder input only for scope/dependency choices affected by deferrals.**

8. **Hosted asset generation still conflicts with the money stop.** [BRIEF:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:52>) allows hosted generation, while [BRIEF:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:61>) stops on “any … cloud GPU.” Explicitly distinguish permitted included/free provider inference from prohibited rented or chargeable compute. Require input/source provenance alongside output licensing. **Founder clarification required for that permission boundary.**

9. **Phase ordering creates an asset/acceptance deadlock.** [PLAN:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:5>) makes phases strictly sequential, but assets begin in Phase 6 after all Phase 5 levels. Every level already requires material and visual acceptance. Move foundational assets before levels and include subsequent asset work within each level. **No founder decision required.**

**Non-blocking findings**

- [Performance acceptance](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:127>) reports the 1% metric without a stall threshold, and one desktop cannot substantiate ordinary desktop/mobile coverage.
- Add an exported-client smoke test that attempts debug controls; static scanning alone is weaker evidence.
- Align MAT’s map-presence definition with the brief’s semantic material audit.
- Repair stale “BRIEF Step 5/7” references, the undefined “eight quality-bar points,” malformed coverage-table row, and unnamed five design documents.
- Define receipt retention/storage.

The production-release boundary is now explicit, and staging sign-off no longer implies release permission. This was a read-only review; no harness or exported build was exercised.
tokens used
81,919
**Verdict: BLOCKED.** The revisions improve fail-closed behaviour, but recording an unresolved prerequisite does not close it.

I reviewed all four documents and checked [Founder Master Intent v1.2](https://drive.google.com/file/d/1ereB8PeL_Sw_Uf1FYuvtbetM9WfX4fQe/view), [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5).

| Round 0 finding | Now fixed? |
|---|---|
| Authority contradictions | **Partial.** Invented founder ruling removed; decisions remain open and closure rules conflict. |
| Governance skills not located | **No.** Missing resources explicitly acknowledged. |
| No authoritative level manifest | **Partial.** Manifest exists, but remains draft and unratified. |
| Spec 03 coverage gaps | **Partial.** Several tests added; explicit GAPs and overstated coverage remain. |
| Truncated acceptance run can pass | **Fixed in specification.** Terminal record, counts and checkpoints are mandatory. |
| Debug exclusion unproven | **Fixed in specification, not demonstrated.** Export scanning and negative tests now required. |
| Receipts not bound to code | **Partial.** Invalidation added; complete tested-system identity missing. |
| Evidence wording undefined | **No.** Ordered labels still lack admission criteria. |
| Asset cost boundary unclear | **Partial.** Balance/overage checks added; cloud-GPU prohibition remains ambiguous. |
| Continuation crossing blocked dependencies | **Partial.** Prohibition added; prerequisite graph absent. |

**Remaining blocking findings**

1. **Authority closure has incompatible interpretations.** [PLAN:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:12>) blocks everything after Phase 1, while [BRIEF:65](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:65>) permits independent units to continue. An identity deferral could therefore block the entire slice or only Tier D. Define global prerequisites versus accepted, dependency-scoped deferrals. The source hierarchy also needs the Founder Master’s explicit exception that more restrictive governance, security and legal boundaries prevail. **Founder decisions required for the staged authority envelope.**

2. **Governance is neither located nor operationally admitted.** [GOVERNANCE:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:5>) supplies no exact paths and acknowledges three missing skills; my bounded search found only the two reported skills. The founder-confirmed replacement option conflicts with the literal “all five named skills” gate. Record canonical resources or approved substitutions and require their applicable admission/gate receipts—not merely file locations. The plan also lacks references proving Spec 06’s governance/SPM and discovery/reuse prerequisites are satisfied. **Founder input required if canonical resources cannot be recovered or replacements are proposed.**

3. **The acceptance oracle remains incomplete and unauthoritative.** [LEVEL_MANIFEST:3](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:3>) expressly prohibits DONE before ratification. Its requirement-to-test mapping rule is not implemented: “Covers” lines list sections without explicit assertion mappings, and levels 23–24 have no acceptance assertions. Complete the mapping and record versioned ratification after GAP disposition. **Founder ratification required; technical acceptance definitions still need engineering work.**

4. **Coverage declarations still permit incomplete scope to appear covered.** The [coverage table](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:143>) acknowledges unresolved business development, disciplines, roles/pathways, dark patterns, unsafe shortcuts, accessibility and authoring governance. Further omissions are hidden by “covered”:
   - Action-scoped permissions and role-specific information access lack explicit acceptance tests.
   - Owner first-session tests omit inviting a person, baseline capability and a resource/training decision.
   - [Level 16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:95>) claims four-stage event weighting but tests only attendance versus practical demonstration.
   - [Level 17](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:99>) tests scenario counts/schema/farming, not the claimed difficulty and replay variations.

   Map each requirement to assertions or mark it GAP. **Founder approval required for deferrals, including the currently unilateral 9A deferral.**

5. **Professional evidence can advance without defined proof.** [LEVEL_MANIFEST:46](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:46>) defines sequence, not admissible evidence, assessor authority, verification, expiry or revocation. “No skipping” does not prevent simulator activity from progressing sequentially into DEMONSTRATED/VERIFIED. Define those transitions and negative tests preventing simulation from granting professional status. **Founder/domain-policy decisions required where authoritative policy is absent.**

6. **Receipt identity does not identify both repositories.** The service lives in Unite-Group; the client lives in Restoration-World. [BRIEF:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:56>) requires a singular unspecified SHA. Require client and service repository/commit identities, schema/scenario/asset/settings digests, acceptance-script identity and exported-build identity. Define how invalidation changes DONE to stale and requires revalidation. **No founder decision required.**

7. **Continuation cannot enforce undeclared dependencies.** [BRIEF:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:41>) requires prerequisites to be DONE, but the manifest supplies almost no prerequisite relationships. After a blocked claim-site level, advancing to equipment placement currently requires inference. Declare prerequisites and decision gates for every level, propagate BLOCKED, and reconcile skipping with “do not reorder.” **Founder input only for scope/dependency choices affected by deferrals.**

8. **Hosted asset generation still conflicts with the money stop.** [BRIEF:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:52>) allows hosted generation, while [BRIEF:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:61>) stops on “any … cloud GPU.” Explicitly distinguish permitted included/free provider inference from prohibited rented or chargeable compute. Require input/source provenance alongside output licensing. **Founder clarification required for that permission boundary.**

9. **Phase ordering creates an asset/acceptance deadlock.** [PLAN:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:5>) makes phases strictly sequential, but assets begin in Phase 6 after all Phase 5 levels. Every level already requires material and visual acceptance. Move foundational assets before levels and include subsequent asset work within each level. **No founder decision required.**

**Non-blocking findings**

- [Performance acceptance](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:127>) reports the 1% metric without a stall threshold, and one desktop cannot substantiate ordinary desktop/mobile coverage.
- Add an exported-client smoke test that attempts debug controls; static scanning alone is weaker evidence.
- Align MAT’s map-presence definition with the brief’s semantic material audit.
- Repair stale “BRIEF Step 5/7” references, the undefined “eight quality-bar points,” malformed coverage-table row, and unnamed five design documents.
- Define receipt retention/storage.

The production-release boundary is now explicit, and staging sign-off no longer implies release permission. This was a read-only review; no harness or exported build was exercised.
1880:C:\Users\Disaster Recovery 4/.claude\hooks\Stop\03_quality_gate.py
1884:C:\Users\Disaster Recovery 4/.claude\skills\enforcement-loop\install\03_quality_gate.py
1898:I retrieved Spec 03, Spec 06, and Founder Master Intent v1.2. Spec 03 requires safeguards that the plan does not put into its acceptance gate, including role permissions, scoring fairness, accessible alternatives, and simulation/evidence separation. I also found concrete false-Done paths: a recording can end before its final assertion, and editor tests do not prove that debug overrides are absent from the exported client.
1904:I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1906:Blocking findings:
1908:1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
1912:3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
1914:4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1916:5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1918:6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
1922:8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1926:10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
1930:- **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1934:- **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
1942:I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1944:Blocking findings:
1946:1. **Unresolved authority contradictions.** [PLAN:14](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:14>) calls the build-order jump pending, while [BRIEF:7](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:7>) records it as ruled. Engine choice, pathway order and design approval also remain unresolved, yet implementation proceeds. Reconcile each decision and explicitly block dependent work.
1950:3. **The acceptance oracle is missing.** [BRIEF:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:34>) depends on a founder-sourced `LEVEL_MANIFEST.md`; it is absent, and the plan does not gate implementation on obtaining it. Level names and generic green tests cannot prove completion. Require the authoritative, versioned manifest and requirement-to-assertion mapping first.
1952:4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1954:5. **A truncated acceptance run can pass.** [BRIEF:25](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:25>) rejects failed assertions, while `--quit-after N` can terminate before remaining assertions execute. Require a terminal completion record, expected action/assertion counts, required checkpoints, and rejection of incomplete runs. Godot documents this flag as a frame-count exit, not an acceptance-completion check. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1956:6. **Debug exclusion and service authority are unproven.** [BRIEF:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>) exposes state/equipment overrides and promises their exclusion from player builds, but no release-export verification is required. Require a local exported-client smoke test and negative tests for privileged controls. Fixture injection must target an isolated test service; normal commands must still pass server-side permissions and revision validation.
1960:8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1964:10. **Continuation can cross blocked dependencies.** [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) schedules levels 1–24 despite Tier D being blocked. [BRIEF:58](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:58>) allows moving onward after an authority conflict without requiring dependency checks. Require explicit prerequisite relationships and blocked/deferred states. Keep production release excluded; staging sign-off in [PLAN:16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:16>) must not automatically authorize it.
1968:- **Performance methodology needs detail.** Specify a separate live, wall-clock benchmark, warm-up, duration and identical visual settings. Movie Maker renders offline and can apply higher-quality overrides; its footage cannot prove runtime FPS. The brief already requests a separate performance script, so this is clarification rather than an explicit contradiction. [Official documentation](https://docs.godotengine.org/en/4.7/tutorials/animation/creating_movies.html).
1972:- **Separate the two counts.** Spec 03’s 21-module NRPG onboarding and the brief’s 24 build levels describe different things. Their counts alone are not a contradiction.
2005:Conduct a thorough code review for quality, security, and maintainability with severity-rated feedback.
2013:- User wants quality assessment
2056:Review code changes for quality, security, and maintainability.
2062:- Code quality (complexity, duplication)
2242:  76: - Covers: 9.3C NRPG network layer, 9.14 hub-and-instance.
2272: 106: - Acceptance: ACC-18 the owner completes the path from business profile to business growth; ACC-18b a two-person business with high quality outscores a larger business with poor quality on the same claim (RUL-18, fairness test); ACC-18c raw headcount earns no points.
2284:I checked Spec 03, Spec 06, and Founder Master Intent v1.2 directly. Some rows marked “covered” still lack tests for the stated requirement, especially action-scoped permissions, the owner’s first session, and evidence promotion. The receipt rule also names a single SHA without identifying both the client and service versions.
2288:I reviewed all four documents and checked [Founder Master Intent v1.2](https://drive.google.com/file/d/1ereB8PeL_Sw_Uf1FYuvtbetM9WfX4fQe/view), [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5).
2292:| Authority contradictions | **Partial.** Invented founder ruling removed; decisions remain open and closure rules conflict. |
2295:| Spec 03 coverage gaps | **Partial.** Several tests added; explicit GAPs and overstated coverage remain. |
2305:1. **Authority closure has incompatible interpretations.** [PLAN:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:12>) blocks everything after Phase 1, while [BRIEF:65](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:65>) permits independent units to continue. An identity deferral could therefore block the entire slice or only Tier D. Define global prerequisites versus accepted, dependency-scoped deferrals. The source hierarchy also needs the Founder Master’s explicit exception that more restrictive governance, security and legal boundaries prevail. **Founder decisions required for the staged authority envelope.**
2307:2. **Governance is neither located nor operationally admitted.** [GOVERNANCE:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:5>) supplies no exact paths and acknowledges three missing skills; my bounded search found only the two reported skills. The founder-confirmed replacement option conflicts with the literal “all five named skills” gate. Record canonical resources or approved substitutions and require their applicable admission/gate receipts—not merely file locations. The plan also lacks references proving Spec 06’s governance/SPM and discovery/reuse prerequisites are satisfied. **Founder input required if canonical resources cannot be recovered or replacements are proposed.**
2309:3. **The acceptance oracle remains incomplete and unauthoritative.** [LEVEL_MANIFEST:3](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:3>) expressly prohibits DONE before ratification. Its requirement-to-test mapping rule is not implemented: “Covers” lines list sections without explicit assertion mappings, and levels 23–24 have no acceptance assertions. Complete the mapping and record versioned ratification after GAP disposition. **Founder ratification required; technical acceptance definitions still need engineering work.**
2311:4. **Coverage declarations still permit incomplete scope to appear covered.** The [coverage table](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:143>) acknowledges unresolved business development, disciplines, roles/pathways, dark patterns, unsafe shortcuts, accessibility and authoring governance. Further omissions are hidden by “covered”:
2317:   Map each requirement to assertions or mark it GAP. **Founder approval required for deferrals, including the currently unilateral 9A deferral.**
2319:5. **Professional evidence can advance without defined proof.** [LEVEL_MANIFEST:46](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:46>) defines sequence, not admissible evidence, assessor authority, verification, expiry or revocation. “No skipping” does not prevent simulator activity from progressing sequentially into DEMONSTRATED/VERIFIED. Define those transitions and negative tests preventing simulation from granting professional status. **Founder/domain-policy decisions required where authoritative policy is absent.**
2321:6. **Receipt identity does not identify both repositories.** The service lives in Unite-Group; the client lives in Restoration-World. [BRIEF:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:56>) requires a singular unspecified SHA. Require client and service repository/commit identities, schema/scenario/asset/settings digests, acceptance-script identity and exported-build identity. Define how invalidation changes DONE to stale and requires revalidation. **No founder decision required.**
2323:7. **Continuation cannot enforce undeclared dependencies.** [BRIEF:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:41>) requires prerequisites to be DONE, but the manifest supplies almost no prerequisite relationships. After a blocked claim-site level, advancing to equipment placement currently requires inference. Declare prerequisites and decision gates for every level, propagate BLOCKED, and reconcile skipping with “do not reorder.” **Founder input only for scope/dependency choices affected by deferrals.**
2325:8. **Hosted asset generation still conflicts with the money stop.** [BRIEF:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:52>) allows hosted generation, while [BRIEF:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:61>) stops on “any … cloud GPU.” Explicitly distinguish permitted included/free provider inference from prohibited rented or chargeable compute. Require input/source provenance alongside output licensing. **Founder clarification required for that permission boundary.**
2327:9. **Phase ordering creates an asset/acceptance deadlock.** [PLAN:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:5>) makes phases strictly sequential, but assets begin in Phase 6 after all Phase 5 levels. Every level already requires material and visual acceptance. Move foundational assets before levels and include subsequent asset work within each level. **No founder decision required.**
2334:- Repair stale “BRIEF Step 5/7” references, the undefined “eight quality-bar points,” malformed coverage-table row, and unnamed five design documents.
2342:I reviewed all four documents and checked [Founder Master Intent v1.2](https://drive.google.com/file/d/1ereB8PeL_Sw_Uf1FYuvtbetM9WfX4fQe/view), [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5).
2346:| Authority contradictions | **Partial.** Invented founder ruling removed; decisions remain open and closure rules conflict. |
2349:| Spec 03 coverage gaps | **Partial.** Several tests added; explicit GAPs and overstated coverage remain. |
2359:1. **Authority closure has incompatible interpretations.** [PLAN:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:12>) blocks everything after Phase 1, while [BRIEF:65](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:65>) permits independent units to continue. An identity deferral could therefore block the entire slice or only Tier D. Define global prerequisites versus accepted, dependency-scoped deferrals. The source hierarchy also needs the Founder Master’s explicit exception that more restrictive governance, security and legal boundaries prevail. **Founder decisions required for the staged authority envelope.**
2361:2. **Governance is neither located nor operationally admitted.** [GOVERNANCE:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:5>) supplies no exact paths and acknowledges three missing skills; my bounded search found only the two reported skills. The founder-confirmed replacement option conflicts with the literal “all five named skills” gate. Record canonical resources or approved substitutions and require their applicable admission/gate receipts—not merely file locations. The plan also lacks references proving Spec 06’s governance/SPM and discovery/reuse prerequisites are satisfied. **Founder input required if canonical resources cannot be recovered or replacements are proposed.**
2363:3. **The acceptance oracle remains incomplete and unauthoritative.** [LEVEL_MANIFEST:3](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:3>) expressly prohibits DONE before ratification. Its requirement-to-test mapping rule is not implemented: “Covers” lines list sections without explicit assertion mappings, and levels 23–24 have no acceptance assertions. Complete the mapping and record versioned ratification after GAP disposition. **Founder ratification required; technical acceptance definitions still need engineering work.**
2365:4. **Coverage declarations still permit incomplete scope to appear covered.** The [coverage table](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:143>) acknowledges unresolved business development, disciplines, roles/pathways, dark patterns, unsafe shortcuts, accessibility and authoring governance. Further omissions are hidden by “covered”:
2371:   Map each requirement to assertions or mark it GAP. **Founder approval required for deferrals, including the currently unilateral 9A deferral.**
2373:5. **Professional evidence can advance without defined proof.** [LEVEL_MANIFEST:46](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:46>) defines sequence, not admissible evidence, assessor authority, verification, expiry or revocation. “No skipping” does not prevent simulator activity from progressing sequentially into DEMONSTRATED/VERIFIED. Define those transitions and negative tests preventing simulation from granting professional status. **Founder/domain-policy decisions required where authoritative policy is absent.**
2375:6. **Receipt identity does not identify both repositories.** The service lives in Unite-Group; the client lives in Restoration-World. [BRIEF:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:56>) requires a singular unspecified SHA. Require client and service repository/commit identities, schema/scenario/asset/settings digests, acceptance-script identity and exported-build identity. Define how invalidation changes DONE to stale and requires revalidation. **No founder decision required.**
2377:7. **Continuation cannot enforce undeclared dependencies.** [BRIEF:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:41>) requires prerequisites to be DONE, but the manifest supplies almost no prerequisite relationships. After a blocked claim-site level, advancing to equipment placement currently requires inference. Declare prerequisites and decision gates for every level, propagate BLOCKED, and reconcile skipping with “do not reorder.” **Founder input only for scope/dependency choices affected by deferrals.**
2379:8. **Hosted asset generation still conflicts with the money stop.** [BRIEF:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:52>) allows hosted generation, while [BRIEF:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:61>) stops on “any … cloud GPU.” Explicitly distinguish permitted included/free provider inference from prohibited rented or chargeable compute. Require input/source provenance alongside output licensing. **Founder clarification required for that permission boundary.**
2381:9. **Phase ordering creates an asset/acceptance deadlock.** [PLAN:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:5>) makes phases strictly sequential, but assets begin in Phase 6 after all Phase 5 levels. Every level already requires material and visual acceptance. Move foundational assets before levels and include subsequent asset work within each level. **No founder decision required.**
2388:- Repair stale “BRIEF Step 5/7” references, the undefined “eight quality-bar points,” malformed coverage-table row, and unnamed five design documents.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "rg -n 'mcp:.*get_document|document_id|a8ced|9\\.1C|9\\.11|9\\.9' receipts/round1-codex.md | Select-Object -First 25; Get-Content -Encoding UTF8 receipts/round1-codex.md | Select-Object -Skip 2338 -First 62" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 254ms:
150:- Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
181:- Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
186:- Covers: 9.1C drying, 9.9 consequence (wrong equipment â†’ slower drying / higher cost), 9A equipment recognition.
191:- Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
311:| 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
313:| 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
481:  50: - Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
513:  29: - Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
518:  34: - Covers: 9.1C drying, 9.9 consequence (wrong equipment → slower drying / higher cost), 9A equipment recognition.
523:  39: - Covers: 9.1C documentation, 9.12 simulation vs professional evidence, 10.4 claim quality (documentation weight).
643: 159: | 9.9 consequence and trade-offs | L2, L3, L20 | covered; unsafe-shortcut boundary not tested (GAP) |
645: 161: | 9.11 accessibility and non-game mode | none | GAP: no equivalent dashboard/text pathway assigned |
1096:mcp: codex_apps/linear.get_document started
1097:mcp: codex_apps/linear.get_document started
1098:mcp: codex_apps/linear.get_document (completed)
1099:mcp: codex_apps/linear.get_document (completed)
1109:I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1119:4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1127:8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1147:I checked the documents against [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5), and Founder Master Intent v1.2.
1157:4. **“Content complete” lacks required Spec 03 coverage.** [BRIEF:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>) and [PLAN:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:11>) contain no acceptance coverage for several required roles, asynchronous interlocking claims, action-scoped permissions, business-size fairness, anti-farming, or equivalent accessible/non-game pathways. These are requirements in Spec 03 §§9.4–9.11 and §10. Map them to tests or explicitly document approved deferrals; otherwise the current Done gate can certify incomplete scope.
1165:8. **Safety and professional-evidence safeguards are insufficient.** [BRIEF:43](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:43>) grades choices through drying time, cost, satisfaction and reputation; [BRIEF:44](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:44>) substitutes words including “demonstrated” and “verified” without defining their evidence requirements. Require technical review, jurisdiction/source versions, hazard boundaries, and tests preventing simulated scores from creating professional status. Spec 03 §§9.9, 9.12 and 9.15 require these controls; wording alone does not establish them.
1330:- Manifest GAP rows (9.1B, 9.1C partial, 9.4 roles, 9.5 pathways, 9.8, 9.9 boundary, 9.11, 9.15 publish governance).
1361:- Pathway: technician (New Technician Path: supervised claims, water fundamentals). Covers: 9.1C water, 9.2 claim site, 9.14 instanced claim site.
1366:- Covers: 9.1C drying, 9.9 consequence (wrong equipment â†’ slower drying / higher cost), 9A equipment recognition.
81,919
**Verdict: BLOCKED.** The revisions improve fail-closed behaviour, but recording an unresolved prerequisite does not close it.

I reviewed all four documents and checked [Founder Master Intent v1.2](https://drive.google.com/file/d/1ereB8PeL_Sw_Uf1FYuvtbetM9WfX4fQe/view), [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba), and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5).

| Round 0 finding | Now fixed? |
|---|---|
| Authority contradictions | **Partial.** Invented founder ruling removed; decisions remain open and closure rules conflict. |
| Governance skills not located | **No.** Missing resources explicitly acknowledged. |
| No authoritative level manifest | **Partial.** Manifest exists, but remains draft and unratified. |
| Spec 03 coverage gaps | **Partial.** Several tests added; explicit GAPs and overstated coverage remain. |
| Truncated acceptance run can pass | **Fixed in specification.** Terminal record, counts and checkpoints are mandatory. |
| Debug exclusion unproven | **Fixed in specification, not demonstrated.** Export scanning and negative tests now required. |
| Receipts not bound to code | **Partial.** Invalidation added; complete tested-system identity missing. |
| Evidence wording undefined | **No.** Ordered labels still lack admission criteria. |
| Asset cost boundary unclear | **Partial.** Balance/overage checks added; cloud-GPU prohibition remains ambiguous. |
| Continuation crossing blocked dependencies | **Partial.** Prohibition added; prerequisite graph absent. |

**Remaining blocking findings**

1. **Authority closure has incompatible interpretations.** [PLAN:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:12>) blocks everything after Phase 1, while [BRIEF:65](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:65>) permits independent units to continue. An identity deferral could therefore block the entire slice or only Tier D. Define global prerequisites versus accepted, dependency-scoped deferrals. The source hierarchy also needs the Founder Master’s explicit exception that more restrictive governance, security and legal boundaries prevail. **Founder decisions required for the staged authority envelope.**

2. **Governance is neither located nor operationally admitted.** [GOVERNANCE:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:5>) supplies no exact paths and acknowledges three missing skills; my bounded search found only the two reported skills. The founder-confirmed replacement option conflicts with the literal “all five named skills” gate. Record canonical resources or approved substitutions and require their applicable admission/gate receipts—not merely file locations. The plan also lacks references proving Spec 06’s governance/SPM and discovery/reuse prerequisites are satisfied. **Founder input required if canonical resources cannot be recovered or replacements are proposed.**

3. **The acceptance oracle remains incomplete and unauthoritative.** [LEVEL_MANIFEST:3](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:3>) expressly prohibits DONE before ratification. Its requirement-to-test mapping rule is not implemented: “Covers” lines list sections without explicit assertion mappings, and levels 23–24 have no acceptance assertions. Complete the mapping and record versioned ratification after GAP disposition. **Founder ratification required; technical acceptance definitions still need engineering work.**

4. **Coverage declarations still permit incomplete scope to appear covered.** The [coverage table](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:143>) acknowledges unresolved business development, disciplines, roles/pathways, dark patterns, unsafe shortcuts, accessibility and authoring governance. Further omissions are hidden by “covered”:
   - Action-scoped permissions and role-specific information access lack explicit acceptance tests.
   - Owner first-session tests omit inviting a person, baseline capability and a resource/training decision.
   - [Level 16](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:95>) claims four-stage event weighting but tests only attendance versus practical demonstration.
   - [Level 17](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:99>) tests scenario counts/schema/farming, not the claimed difficulty and replay variations.

   Map each requirement to assertions or mark it GAP. **Founder approval required for deferrals, including the currently unilateral 9A deferral.**

5. **Professional evidence can advance without defined proof.** [LEVEL_MANIFEST:46](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:46>) defines sequence, not admissible evidence, assessor authority, verification, expiry or revocation. “No skipping” does not prevent simulator activity from progressing sequentially into DEMONSTRATED/VERIFIED. Define those transitions and negative tests preventing simulation from granting professional status. **Founder/domain-policy decisions required where authoritative policy is absent.**

6. **Receipt identity does not identify both repositories.** The service lives in Unite-Group; the client lives in Restoration-World. [BRIEF:56](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:56>) requires a singular unspecified SHA. Require client and service repository/commit identities, schema/scenario/asset/settings digests, acceptance-script identity and exported-build identity. Define how invalidation changes DONE to stale and requires revalidation. **No founder decision required.**

7. **Continuation cannot enforce undeclared dependencies.** [BRIEF:41](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:41>) requires prerequisites to be DONE, but the manifest supplies almost no prerequisite relationships. After a blocked claim-site level, advancing to equipment placement currently requires inference. Declare prerequisites and decision gates for every level, propagate BLOCKED, and reconcile skipping with “do not reorder.” **Founder input only for scope/dependency choices affected by deferrals.**

8. **Hosted asset generation still conflicts with the money stop.** [BRIEF:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:52>) allows hosted generation, while [BRIEF:61](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:61>) stops on “any … cloud GPU.” Explicitly distinguish permitted included/free provider inference from prohibited rented or chargeable compute. Require input/source provenance alongside output licensing. **Founder clarification required for that permission boundary.**

9. **Phase ordering creates an asset/acceptance deadlock.** [PLAN:5](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:5>) makes phases strictly sequential, but assets begin in Phase 6 after all Phase 5 levels. Every level already requires material and visual acceptance. Move foundational assets before levels and include subsequent asset work within each level. **No founder decision required.**

**Non-blocking findings**

- [Performance acceptance](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:127>) reports the 1% metric without a stall threshold, and one desktop cannot substantiate ordinary desktop/mobile coverage.
- Add an exported-client smoke test that attempts debug controls; static scanning alone is weaker evidence.
- Align MAT’s map-presence definition with the brief’s semantic material audit.
- Repair stale “BRIEF Step 5/7” references, the undefined “eight quality-bar points,” malformed coverage-table row, and unnamed five design documents.
- Define receipt retention/storage.

The production-release boundary is now explicit, and staging sign-off no longer implies release permission. This was a read-only review; no harness or exported build was exercised.

mcp: codex_apps/linear.get_document started
mcp: codex_apps/linear.get_document started
mcp: codex_apps/linear.get_document (completed)
mcp: codex_apps/linear.get_document (completed)
codex
Receipt identity, asset-cost boundaries, incomplete-run rejection, and exported-client debug checks are now specified clearly. Remaining issues include L23–L24 having no acceptance tests, L19 omitting its verification dependency, and L21 allowing unfinished levels to fall out of its prerequisite set. I’m checking Spec 03 directly to distinguish coverage gaps from pending deferrals.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command '$manifestText = Get-Content -Raw -Encoding UTF8 docs/LEVEL_MANIFEST.md; $levels = [regex]::Matches($manifestText, '"'(?ms)"'^### L(?<id>'"\\d+)\\b(?<body>.*?)(?="'^### L|''^## |'"\\z)'); "'$levels | ForEach-Object { [pscustomobject]@{ Level = '"'L' + "'$_.Groups['"'id'].Value; PrerequisitesField = "'$_.Groups['"'body'].Value -match '(?m)"'^- Prerequisites:'"'; NamedTest = "'$_.Groups['"'body'].Value -match '\\b(ACC|RUL|PRF)-\\d+'; Blocked = "'$_.Groups['"'body'].Value -match '(?m)"'^- BLOCKED:'"' } } | Format-Table -AutoSize; rg -n '9\\.1C|9\\.14|10\\.2|placement|career|shortcut|unsafe|eight|assessor|expir|revok|four-stage|completed learning|Prerequisites|ADOPTED|PROVISIONAL|fingerprint' docs" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 261ms:

Level PrerequisitesField NamedTest Blocked
----- ------------------ --------- -------
L1                  True      True   False
L2                  True      True   False
L3                  True      True   False
L4                  True      True   False
L5                  True      True   False
L6                  True      True   False
L7                  True      True   False
L8                  True      True   False
L9                  True      True   False
L10                 True      True   False
L11                 True      True   False
L12                 True      True   False
L13                 True      True   False
L14                 True      True   False
L15                 True      True   False
L16                 True      True   False
L17                 True      True   False
L18                 True      True   False
L19                 True      True   False
L20                 True      True   False
L21                 True      True   False
L22                 True      True   False
L23                False     False    True
L24                False     False    True


docs\PLAN.md:5:- Write canonical governance copies to docs/governance/ and record fingerprints.
docs\PLAN.md:11:- Founder names assessors for DEMONSTRATED and VERIFIED sign-off.
docs\PLAN.md:13:- Enforcer adopted and fingerprinted (protected actions stay blocked until then).
docs\PLAN.md:34:- Prerequisites enforced: a blocked prerequisite marks dependents BLOCKED.
docs\PLAN.md:46:Known gaps: assessor names; onboarding count; Spec 03 coverage deferrals not yet signed; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
docs\LEVEL_MANIFEST.md:14:- Prerequisites are declared for every level. A blocked prerequisite marks the level BLOCKED.
docs\LEVEL_MANIFEST.md:24:- Prerequisites: none.
docs\LEVEL_MANIFEST.md:34:- Prerequisites: L1.
docs\LEVEL_MANIFEST.md:44:- Prerequisites: L1.
docs\LEVEL_MANIFEST.md:54:- Prerequisites: L3.
docs\LEVEL_MANIFEST.md:62:- Prerequisites: L2, L3.
docs\LEVEL_MANIFEST.md:69:- Prerequisites: L1.
docs\LEVEL_MANIFEST.md:76:- Prerequisites: L3, L4.
docs\LEVEL_MANIFEST.md:85:- Prerequisites: L1–L5.
docs\LEVEL_MANIFEST.md:97:- Prerequisites: L3, L4.
docs\LEVEL_MANIFEST.md:103:- Prerequisites: L3, L5.
docs\LEVEL_MANIFEST.md:109:- Prerequisites: L3, L5.
docs\LEVEL_MANIFEST.md:115:- Prerequisites: L3, L5.
docs\LEVEL_MANIFEST.md:121:- Prerequisites: L2, L3.
docs\LEVEL_MANIFEST.md:126:- Prerequisites: L5, L9.
docs\LEVEL_MANIFEST.md:131:- Prerequisites: L1.
docs\LEVEL_MANIFEST.md:136:- Prerequisites: L8.
docs\LEVEL_MANIFEST.md:137:- ACC-16 attendance earns the lightest value; practical demonstration earns more; later application earns most (RUL-16, four-stage weighting).
docs\LEVEL_MANIFEST.md:141:- Prerequisites: L2, L5.
docs\LEVEL_MANIFEST.md:149:- Prerequisites: L1, L3.
docs\LEVEL_MANIFEST.md:154:- Prerequisites: L18.
docs\LEVEL_MANIFEST.md:159:- Prerequisites: L10, L11, L12, L13.
docs\LEVEL_MANIFEST.md:170:- Prerequisites: all of L1–L20 that are DONE.
docs\LEVEL_MANIFEST.md:171:- ACC-21 all eight quality-bar points pass on the reviewer's frames.
docs\LEVEL_MANIFEST.md:177:- Prerequisites: L21.
docs\LEVEL_MANIFEST.md:208:- Covered by named tests: 9.3, 9.4 (except creator and external), 9.5 (owner, management, admin, estimator, temporary, onboarding), 9.6, 9.6A, 9.7, 9.8, 9.9, 9.10, 9.11 (non-game mode at L4), 9.12 (partly; verification at L24), 9.13, 9.14, 10.1–10.4, 11 (partly; community at L24).
docs\GOVERNANCE.md:4:- Canonical copies live in this repo under docs/governance/, each with a SHA-256 fingerprint recorded here.
docs\GOVERNANCE.md:5:- Desktop copies are mirrors. Every run compares fingerprints. A mismatch stops the run.
docs\GOVERNANCE.md:7:- Every protected action needs a receipt naming the exact rule fingerprints it passed under.
docs\GOVERNANCE.md:10:- Self-improvement charter: ADOPTED with the sandbox swapped for a local folder on the desktop. Canonical copy to be written to docs/governance/charter.md.
docs\GOVERNANCE.md:11:- Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
docs\GOVERNANCE.md:12:- Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
docs\GOVERNANCE.md:15:Gate for this repo right now: no protected action runs until the enforcer is adopted and fingerprinted. Local, reversible steps only until then.
docs\BRIEF.md:17:2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
docs\BRIEF.md:18:3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
docs\BRIEF.md:20:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred pending founder sign-off.
docs\BRIEF.md:21:6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.

codex
Compared all four files with the round 1 receipt and the current [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba) and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5). This was a read-only review; “fixed” below means fixed in the document contract, not demonstrated by a build.

**Round 1 blocker closure**

| Round 1 blocker | Round 2 status |
|---|---|
| Authority closure conflicts | **Partial:** split blocking and source precedence are recorded; phase gates still contradict scoped blocking. |
| Governance missing/not admitted | **Open:** replacements remain provisional; canonical files, fingerprints and enforcement proof are absent. |
| Incomplete, unauthoritative acceptance oracle | **Partial:** L1–L22 structure approved; manifest ratification and complete test contracts remain outstanding. |
| Overstated Spec 03 coverage | **Open:** omissions and unsupported “covered” claims remain. |
| Professional-evidence admission undefined | **Partial:** admission policy recorded; signatories, lifecycle details and negative tests remain missing. |
| Receipts identify only one repository | **Fixed:** both repositories, commits, relevant digests, script/build identities and invalidation are required. |
| Undeclared/bypassable prerequisites | **Partial:** most relationships added; decision dependencies and bypasses remain. |
| Hosted-generation money conflict | **Fixed:** included free inference permitted; metered/rented compute prohibited; provenance required. |
| Assets scheduled after acceptance | **Fixed:** foundational assets explicitly precede L1, with additions inside each level. |

Incomplete-run rejection remains specified. Exported-client debug smoke testing and semantic material auditing also address the previous advisory findings.

**BLOCKING — founder decisions**

1. **Versioned manifest and deferral ratification remains outstanding.** [BRIEF.md:33](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:33>), [PLAN.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:10>), [LEVEL_MANIFEST.md:205](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:205>). Approval of L1–L22’s structure does not close the explicitly pending v0.2 ratification. Referral/partner and returning-professional deferrals also extend beyond decision 5’s enumerated pending deferrals. Ratify the corrected version and explicitly dispose of every GAP.

2. **Governance replacements are not fully approved.** [BRIEF.md:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:18>), [GOVERNANCE.md:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:11>). The enforcer adaptation and standing-loop replacement remain provisional. Founder approval must identify the exact adopted versions; charter adoption is already recorded and should not be reopened.

3. **The onboarding source conflict remains unresolved.** [BRIEF.md:27](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:27>), [LEVEL_MANIFEST.md:153](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:153>). The recorded count is 24, while Spec 03 still requires 21. Reconcile the authoritative sources before affected onboarding acceptance. This is a scoped dependency, not grounds to reopen independent levels.

4. **Professional-evidence signatories remain unnamed.** [BRIEF.md:21](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:21>), [BRIEF.md:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>). Identify the authorised practical assessors/signatories before evidence-dependent functionality can complete. The simulation-versus-professional-evidence policy itself is already decided.

5. **Real identity remains unresolved for Tier D.** [BRIEF.md:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>), [LEVEL_MANIFEST.md:187](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:187>). L23–L24 correctly remain blocked. This scoped ruling need not prevent Phase 1 clearance once the global and engineering blockers are resolved.

**BLOCKING — engineering fixes**

1. **The plan still globalises scoped decisions.** [PLAN.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:9>) places assessor names and onboarding count inside a global gate, with Phase 2 dependent on its closure. That conflicts with the split model in [BRIEF.md:13](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:13>). Separate global admission from explicitly declared level decision dependencies. The founder has already decided the blocking model.

2. **The prerequisite graph can bypass unfinished work.** [LEVEL_MANIFEST.md:154](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:154>) gives L19 only L18 as a prerequisite, although its eligibility assertion requires evidence verification at L24. [LEVEL_MANIFEST.md:170](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:170>) requires only earlier levels “that are DONE,” excluding blocked/unbuilt levels from L21’s dependency set. Declare L19’s count/evidence gates and a fixed, ratified prerequisite set for L21.

3. **L23–L24 still lack test contracts.** [LEVEL_MANIFEST.md:186](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:186>), [LEVEL_MANIFEST.md:190](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:190>). They describe dependencies in blocker prose but provide no named acceptance assertions or structured prerequisite entries. L1–L22 have prerequisite entries and test IDs; the requested L1–L24 completeness check therefore fails. Add positive and negative identity/resume, evidence and community/moderation tests while retaining unresolved decisions as prerequisites.

4. **The coverage summary is not a defensible Spec 03 crosswalk.** [LEVEL_MANIFEST.md:208](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:208>) claims 9.14 and 10.2 without corresponding named level tests. Other requirements are neither adequately tested nor listed as deferred/GAP: restoration disciplines under 9.1C, remaining business-development requirements under 9.1B, districts 9.3B–E, and work-placement/career-entry roles and pathways. Replace section-wide claims with requirement → level → assertion mappings and explicit dispositions for omissions.

5. **Several “covered” requirements still have insufficient assertions.** Relevant locations include [LEVEL_MANIFEST.md:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:47>), [LEVEL_MANIFEST.md:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:57>), [LEVEL_MANIFEST.md:64](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:64>), [LEVEL_MANIFEST.md:88](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:88>), and [LEVEL_MANIFEST.md:137](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:137>).

   - Permitted actions do not establish protection against forbidden information access.
   - L4’s baseline/dashboard parity does not establish equivalent essential pathways across Spec 03’s accessibility/non-game modes.
   - Zero reward for headcount does not establish normalised business fairness.
   - Three prohibited engagement mechanisms do not cover the complete dark-pattern list.
   - L16 still omits **completed learning** from the required four-stage event weighting.

   Add assertions or accurately mark partial coverage and remaining GAPs.

6. **The recorded safety requirement has disappeared from acceptance.** [BRIEF.md:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:20>) assigns unsafe-shortcut limits to Tier B, but the manifest contains no corresponding test or GAP. Its 9.9 coverage claim at [LEVEL_MANIFEST.md:40](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:40>) does not test that unsafe/unlawful choices teach consequences and boundaries. Restore the safety assertions and technical content-review gate before hazard content can be DONE.

7. **Professional-evidence policy still lacks an acceptance oracle.** [BRIEF.md:21](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:21>), [LEVEL_MANIFEST.md:191](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:191>). Add tests rejecting simulation-only promotion, unauthorised sign-off and expired/revoked evidence. Define expiry/review metadata and how revocation changes eligibility. Referring to approved rules does not test their enforcement.

8. **Recorded tier placement is inconsistent.** [BRIEF.md:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:20>) assigns non-game dashboard and engagement-trap work to Tier B; [LEVEL_MANIFEST.md:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:57>) and [LEVEL_MANIFEST.md:88](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:88>) place them in Tier A. Align the documents with the recorded decision.

9. **Art acceptance references a missing checklist.** [LEVEL_MANIFEST.md:171](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:171>) requires “all eight quality-bar points,” but those points are absent from all four current files. Restore a versioned checklist so reviewers can reproduce the acceptance decision.

10. **Governance states a prohibition but does not establish enforceable blocking.** [GOVERNANCE.md:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:4>), [GOVERNANCE.md:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:15>). The referenced canonical directory is absent and no fingerprints are recorded. The reopening condition mentions only the enforcer, leaving the charter and standing loop outside that condition. Define the complete protected-action set, interception/admission path, founder approval evidence, and negative tests for missing/stale rules, mirror mismatch and denied actions. A fingerprint identifies rules; it does not prove an action was prevented. The plan also still lacks the discovery/reuse and SPM admission references identified in round 1.

**Non-blocking findings**

- [PLAN.md:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:37>): asset timing is corrected, but “Phase 6” numbering remains misleading.
- [LEVEL_MANIFEST.md:144](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:144>): difficulty/replay changes remain “as specified.” Supply concrete variations through the required pre-build exact-check gate.
- [LEVEL_MANIFEST.md:178](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:178>): reporting a 1% low is not an acceptance bound; one desktop proves only that configuration.
- [LEVEL_MANIFEST.md:196](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:196>): “founder-approved deferral” contradicts the pending-sign-off statement below it.
- [LEVEL_MANIFEST.md:213](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:213>): “correct Spec 03 to 21” is erroneous wording because it already says 21.
- [PLAN.md:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:22>): name the five design documents. Receipt retention/storage also remains unspecified.

BLOCKED
tokens used
82,557
Compared all four files with the round 1 receipt and the current [Spec 03](https://linear.app/unite-group/document/project-dollar3b-spec-03-restoration-world-3dgamexr-a8cedbc96bba) and [Spec 06](https://linear.app/unite-group/document/project-dollar3b-spec-06-harness-ai-architecture-and-delivery-3048b33785e5). This was a read-only review; “fixed” below means fixed in the document contract, not demonstrated by a build.

**Round 1 blocker closure**

| Round 1 blocker | Round 2 status |
|---|---|
| Authority closure conflicts | **Partial:** split blocking and source precedence are recorded; phase gates still contradict scoped blocking. |
| Governance missing/not admitted | **Open:** replacements remain provisional; canonical files, fingerprints and enforcement proof are absent. |
| Incomplete, unauthoritative acceptance oracle | **Partial:** L1–L22 structure approved; manifest ratification and complete test contracts remain outstanding. |
| Overstated Spec 03 coverage | **Open:** omissions and unsupported “covered” claims remain. |
| Professional-evidence admission undefined | **Partial:** admission policy recorded; signatories, lifecycle details and negative tests remain missing. |
| Receipts identify only one repository | **Fixed:** both repositories, commits, relevant digests, script/build identities and invalidation are required. |
| Undeclared/bypassable prerequisites | **Partial:** most relationships added; decision dependencies and bypasses remain. |
| Hosted-generation money conflict | **Fixed:** included free inference permitted; metered/rented compute prohibited; provenance required. |
| Assets scheduled after acceptance | **Fixed:** foundational assets explicitly precede L1, with additions inside each level. |

Incomplete-run rejection remains specified. Exported-client debug smoke testing and semantic material auditing also address the previous advisory findings.

**BLOCKING — founder decisions**

1. **Versioned manifest and deferral ratification remains outstanding.** [BRIEF.md:33](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:33>), [PLAN.md:10](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:10>), [LEVEL_MANIFEST.md:205](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:205>). Approval of L1–L22’s structure does not close the explicitly pending v0.2 ratification. Referral/partner and returning-professional deferrals also extend beyond decision 5’s enumerated pending deferrals. Ratify the corrected version and explicitly dispose of every GAP.

2. **Governance replacements are not fully approved.** [BRIEF.md:18](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:18>), [GOVERNANCE.md:11](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:11>). The enforcer adaptation and standing-loop replacement remain provisional. Founder approval must identify the exact adopted versions; charter adoption is already recorded and should not be reopened.

3. **The onboarding source conflict remains unresolved.** [BRIEF.md:27](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:27>), [LEVEL_MANIFEST.md:153](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:153>). The recorded count is 24, while Spec 03 still requires 21. Reconcile the authoritative sources before affected onboarding acceptance. This is a scoped dependency, not grounds to reopen independent levels.

4. **Professional-evidence signatories remain unnamed.** [BRIEF.md:21](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:21>), [BRIEF.md:31](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:31>). Identify the authorised practical assessors/signatories before evidence-dependent functionality can complete. The simulation-versus-professional-evidence policy itself is already decided.

5. **Real identity remains unresolved for Tier D.** [BRIEF.md:24](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:24>), [LEVEL_MANIFEST.md:187](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:187>). L23–L24 correctly remain blocked. This scoped ruling need not prevent Phase 1 clearance once the global and engineering blockers are resolved.

**BLOCKING — engineering fixes**

1. **The plan still globalises scoped decisions.** [PLAN.md:9](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:9>) places assessor names and onboarding count inside a global gate, with Phase 2 dependent on its closure. That conflicts with the split model in [BRIEF.md:13](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:13>). Separate global admission from explicitly declared level decision dependencies. The founder has already decided the blocking model.

2. **The prerequisite graph can bypass unfinished work.** [LEVEL_MANIFEST.md:154](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:154>) gives L19 only L18 as a prerequisite, although its eligibility assertion requires evidence verification at L24. [LEVEL_MANIFEST.md:170](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:170>) requires only earlier levels “that are DONE,” excluding blocked/unbuilt levels from L21’s dependency set. Declare L19’s count/evidence gates and a fixed, ratified prerequisite set for L21.

3. **L23–L24 still lack test contracts.** [LEVEL_MANIFEST.md:186](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:186>), [LEVEL_MANIFEST.md:190](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:190>). They describe dependencies in blocker prose but provide no named acceptance assertions or structured prerequisite entries. L1–L22 have prerequisite entries and test IDs; the requested L1–L24 completeness check therefore fails. Add positive and negative identity/resume, evidence and community/moderation tests while retaining unresolved decisions as prerequisites.

4. **The coverage summary is not a defensible Spec 03 crosswalk.** [LEVEL_MANIFEST.md:208](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:208>) claims 9.14 and 10.2 without corresponding named level tests. Other requirements are neither adequately tested nor listed as deferred/GAP: restoration disciplines under 9.1C, remaining business-development requirements under 9.1B, districts 9.3B–E, and work-placement/career-entry roles and pathways. Replace section-wide claims with requirement → level → assertion mappings and explicit dispositions for omissions.

5. **Several “covered” requirements still have insufficient assertions.** Relevant locations include [LEVEL_MANIFEST.md:47](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:47>), [LEVEL_MANIFEST.md:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:57>), [LEVEL_MANIFEST.md:64](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:64>), [LEVEL_MANIFEST.md:88](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:88>), and [LEVEL_MANIFEST.md:137](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:137>).

   - Permitted actions do not establish protection against forbidden information access.
   - L4’s baseline/dashboard parity does not establish equivalent essential pathways across Spec 03’s accessibility/non-game modes.
   - Zero reward for headcount does not establish normalised business fairness.
   - Three prohibited engagement mechanisms do not cover the complete dark-pattern list.
   - L16 still omits **completed learning** from the required four-stage event weighting.

   Add assertions or accurately mark partial coverage and remaining GAPs.

6. **The recorded safety requirement has disappeared from acceptance.** [BRIEF.md:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:20>) assigns unsafe-shortcut limits to Tier B, but the manifest contains no corresponding test or GAP. Its 9.9 coverage claim at [LEVEL_MANIFEST.md:40](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:40>) does not test that unsafe/unlawful choices teach consequences and boundaries. Restore the safety assertions and technical content-review gate before hazard content can be DONE.

7. **Professional-evidence policy still lacks an acceptance oracle.** [BRIEF.md:21](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:21>), [LEVEL_MANIFEST.md:191](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:191>). Add tests rejecting simulation-only promotion, unauthorised sign-off and expired/revoked evidence. Define expiry/review metadata and how revocation changes eligibility. Referring to approved rules does not test their enforcement.

8. **Recorded tier placement is inconsistent.** [BRIEF.md:20](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/BRIEF.md:20>) assigns non-game dashboard and engagement-trap work to Tier B; [LEVEL_MANIFEST.md:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:57>) and [LEVEL_MANIFEST.md:88](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:88>) place them in Tier A. Align the documents with the recorded decision.

9. **Art acceptance references a missing checklist.** [LEVEL_MANIFEST.md:171](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:171>) requires “all eight quality-bar points,” but those points are absent from all four current files. Restore a versioned checklist so reviewers can reproduce the acceptance decision.

10. **Governance states a prohibition but does not establish enforceable blocking.** [GOVERNANCE.md:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:4>), [GOVERNANCE.md:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/GOVERNANCE.md:15>). The referenced canonical directory is absent and no fingerprints are recorded. The reopening condition mentions only the enforcer, leaving the charter and standing loop outside that condition. Define the complete protected-action set, interception/admission path, founder approval evidence, and negative tests for missing/stale rules, mirror mismatch and denied actions. A fingerprint identifies rules; it does not prove an action was prevented. The plan also still lacks the discovery/reuse and SPM admission references identified in round 1.

**Non-blocking findings**

- [PLAN.md:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:37>): asset timing is corrected, but “Phase 6” numbering remains misleading.
- [LEVEL_MANIFEST.md:144](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:144>): difficulty/replay changes remain “as specified.” Supply concrete variations through the required pre-build exact-check gate.
- [LEVEL_MANIFEST.md:178](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:178>): reporting a 1% low is not an acceptance bound; one desktop proves only that configuration.
- [LEVEL_MANIFEST.md:196](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:196>): “founder-approved deferral” contradicts the pending-sign-off statement below it.
- [LEVEL_MANIFEST.md:213](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/LEVEL_MANIFEST.md:213>): “correct Spec 03 to 21” is erroneous wording because it already says 21.
- [PLAN.md:22](<C:/Users/Disaster Recovery 4/restoration-world-r0/docs/PLAN.md:22>): name the five design documents. Receipt retention/storage also remains unspecified.

BLOCKED
