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
session id: 01a12a20-4bea-7be0-8129-bb08f581a4d4
--------
user
Read docs/checks/PHASE4-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the Phase 4 review prompt and follow its review and verification steps.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/checks/PHASE4-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 681ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Phase 4 harness review brief (cross-vendor, round P11 - re-checks the blocking finding in receipts/roundP10-codex.md finding 2: a run file whose written number differs from the value the client reads and sends)

This is a quality-assurance review of a game's test harness: does each check measure what it claims, and does each control show that the check can fail?

You are an independent reviewer. The last round (P10) found the P9 finding resolved and returned BLOCKED on one finding: (2) a run file declaring the number 100.000000000000001 was accepted although Python and the Godot client both read it as 100.0, so the file's written number differed from the value the client sent; the service guard could not recover precision lost before the request. The changes since P10 are all in tools/check_completion.py and tools/test_check_completion.py (service unchanged at 8deff5f5): (a) the file reader _read (replacing _loads) refuses, for the run file, the record and the service evidence, a number whose written digits differ from the value it reads as (the same rule the service reader applies), and also refuses a file that is unreadable, not an object, repeats an object key, or nests deeper than 32 levels, returning a reason instead of raising; (b) a checkpoint's after_action must be a whole number from 0 to the number of actions, and checkpoints_hit must follow the order the client records them (by position, then file order) - function _position; (c) setup events in the service log are the leading ones, no longer every event whose id starts with goto-; (d) check() returns a reason instead of raising when a file has a shape it cannot evaluate. Each has a unit test that failed before the change and passes after (observed). tools/forgery_controls.py adds F20 (the P10 case, built from the real negative run: the run file writes 100.000000000000001, the client sent 100), F21 (checkpoint at action 99) and F22 (repeated key); the checker from before these changes (commit 60c12c7) accepts all three (observed) and the current one rejects them. An independent in-house sweep (five read-only reviewers, with skeptics) found (b), (c) and the crash cases before this round. First state whether the P10 finding is resolved, with file and line. Then check that each value a client sends is held and returned unchanged all the way: run file, what the client reads, the request, the service evidence and the record, for numbers (integers, decimals, very large and very small, any spelling JSON allows), strings (including non-ASCII and escaped quotes), nesting, and key order. Known and accepted: the Godot client writes numbers with about 15 significant digits and whole numbers as 100.0; the service decodes the x-rw-actor header as Latin-1, so a non-ASCII actor name is logged differently from what was sent and the run is refused (fail-closed); the sign of zero is not kept. Then review the whole harness again. The notes still open are known: checkpoint positions (after_action) not verified; a missing path and an explicit null are conflated in an assertion; attempt snapshots mutable in-process; probe.gd does not exercise --rw-run or reset/goto/fixture; debug_console.gd reads /world without a test-mode check; gen-gdscript.ts hardcodes schema version 1; bench raw samples not kept; one client test overstates its coverage (test_rw_types.gd:37); the harness accepts any listener on its fixed port; P3 notes 6, 11, 12 and 14. Do not treat them as new blockers unless you judge them blocking. Review the Phase 4 playtest harness against docs/BRIEF.md (section PLAYTEST HARNESS and ARCHITECTURE RULE), docs/PLAN.md (Phase 4) and docs/GAME_SYSTEMS_CONTRACT.md. Read only:

- This repo: docs/BRIEF.md, docs/PLAN.md, docs/GAME_SYSTEMS_CONTRACT.md; client/project.godot, client/export_presets.cfg, client/core/*.gd, client/debug/*.gd, client/harness/*.gd, client/harness/runs/*.json, client/tests/*.gd, client/tests_control/*.gd; tools/*.py, tools/*.gd, tools/*.ps1, tools/bench_config.json; receipts/roundP10-codex.md (findings only), receipts/phase4/*.json, receipts/phase4/phase4-check.txt, receipts/phase4/control/*.json.
- Scope note: the scenario has a single role (technician) and one local test identity (BRIEF decision 9). Role-based permissions for the other roles (owner, administrator, estimator and so on) are L3 work; Phase 4 needs the permission check to exist, be service-owned, deny and audit, and be covered by negative tests.
- Service (separate local worktree of CleanExpo/Unite-Group, branch rw/uni-2951-service): D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts, and everything under D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/ and .../schema/.

Check each requirement, and say whether the evidence in receipts/phase4 supports it:
1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, skip reduceWorld, or be reached on a live service?
3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed? Try to build a record that is accepted but differs from the run file or from what the service logged (command, actor, response, any intermediate state, a dropped or added attempt, a different setup). Is the attempt log itself complete (does any path to the service skip it) and does the evidence route return it unaltered?
4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.

Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Do not write step-by-step procedures for defeating a control; this is quality assurance of a game test harness, nothing is being attacked. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg --files client/core client/debug client/harness client/tests client/tests_control tools receipts/phase4 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "Get-Content -LiteralPath 'C:\\Users\\Disaster Recovery 4\\.codex\\skills\\code-review\\SKILL.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 202ms:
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

 succeeded in 751ms:
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\world.schema.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\schema.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema\gen-gdscript.ts
client/debug\run_executor.gd.uid
client/debug\run_executor.gd
client/debug\debug_console.gd.uid
client/debug\debug_console.gd
client/harness\runs\p4-smoke.json
client/harness\runs\p4-negative.json
client/harness\runs\control-wrong-assertion.json
client/harness\probe.gd.uid
client/harness\probe.gd
client/harness\bench_scene.tscn
client/harness\bench_scene.gd.uid
client/harness\bench_scene.gd
client/harness\benchmark.gd.uid
client/harness\benchmark.gd
client/core\service_client.gd.uid
client/core\service_client.gd
client/core\rw_types.gd.uid
client/core\rw_types.gd
client/core\http_json.gd.uid
client/core\http_json.gd
client/core\boot.gd.uid
client/core\boot.gd
receipts/phase4\run-harness.json
receipts/phase4\phase4-check.txt
receipts/phase4\phase4-check.json
receipts/phase4\p4-smoke.service-evidence.json
receipts/phase4\p4-smoke.record.json
receipts/phase4\p4-negative.service-evidence.json
receipts/phase4\p4-negative.record.json
receipts/phase4\export-check.json
receipts/phase4\control-live-service.record.json
receipts/phase4\bench-selftest.json
receipts/phase4\control\run-harness.json
receipts/phase4\control\control-wrong-assertion.service-evidence.json
receipts/phase4\control\control-wrong-assertion.record.json
receipts/phase4\control\control-missing-scene.json
receipts/phase4\control\control-live-service.record.json
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\world-service.test.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\serve.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\http-server.ts
D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service\check.cmd
client/tests\test_rw_types.gd.uid
client/tests\test_rw_types.gd
client/tests_control\test_must_fail.gd.uid
client/tests_control\test_must_fail.gd
tools\build_room_kit.py
tools\bench_config.json
tools\bench.py
tools\check_types.py
tools\check_completion.py
tools\export_check.py
tools\test_check_completion.py
tools\run_harness.py
tools\phase4_check.py
tools\pck_list.gd
tools\parse_check.ps1
tools\install_templates.ps1
tools\forgery_controls.py

codex
I’m using the code-review skill, with separate read-only checks for export controls, service integrity, and benchmark/schema evidence. I’ll check the P10 numeric finding and completion checker directly. The review brief’s file scope and report format take precedence over the skill’s defaults.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths = @('"'docs/BRIEF.md','docs/PLAN.md','docs/GAME_SYSTEMS_CONTRACT.md','tools/check_completion.py','tools/test_check_completion.py','tools/forgery_controls.py'); foreach ("'$p in $paths) { Write-Output "FILE $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 307ms:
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
FILE docs/GAME_SYSTEMS_CONTRACT.md
   1: # GAME SYSTEMS CONTRACT (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
   4: 
   5: ## Command and event model
   6: - Client sends a command: { id, type, actor, payload, expectedRevision }.
   7: - Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
   8: - Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
   9: - The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
  10: 
  11: ## Rule families (service-owned)
  12: - Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
  13: - Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
  14: - Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
  15: - Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
  16: - Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
  17: - Mastery: a mastered scenario gives no repeat major points (RUL-17).
  18: - Documentation: poor documentation lowers claim quality (RUL-11).
  19: 
  20: ## Read models
  21: - Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
  22: - Every value carries provenance; simulated values carry the label "simulation".
  23: 
  24: ## Schema
  25: - One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
  26: 
  27: ## Debug and privilege (BRIEF playtest harness)
  28: - DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
  29: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
  30: 
  31: ## Determinism
  32: - Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
FILE tools/check_completion.py
   1: """Completion-record runner check. Rejects any scripted run whose record does not match its run file, or
   2: does not match what the service itself recorded.
   3: 
   4: The client's own "passed" flags are NOT trusted. This checker recomputes every assertion from the
   5: states and responses in the record, and cross-checks the record against independent service evidence
   6: (GET /test/evidence: the service's accepted-command log, its permission-denial audit log, and its state).
   7: 
   8: Rejects when ANY of these hold:
   9:   - the record has an error, is unreadable, or is missing a required field
  10:   - run_id differs, or run_file_sha256 differs from the run file on disk
  11:   - actions_run, len(commands_sent), len(responses) or len(states)-1 differ from the number of actions
  12:   - assertions_run differs from the number of assertions; results do not list the run file's assertions in order
  13:   - any assertion, recomputed here from the recorded states/responses, fails (whatever the record claims)
  14:   - checkpoints_hit is not exactly the run file's checkpoints, in order
  15:   - the run file, the record or the service evidence holds NaN, Infinity, an overflowing number, an integer beyond 2^53,
  16:     or a number written with digits that differ from its value (100.000000000000001 reads as 100.0)
  17:     (JSON cannot carry them exactly: a writer turns the first three into null, and the others merge different values)
  18:   - the run file, the record or the service evidence is unreadable, is not an object, repeats an object key, or nests deeper
  19:     than 32 levels (the checker returns that as a reason, it never raises)
  20:   - a checkpoint's after_action is not a whole number from 0 to the number of actions, or checkpoints_hit is not the run
  21:     file's checkpoints in the order the client records them (by position, then file order)
  22:   - a recorded response has any field other than status, code, reason, replayed (the only ones the service evidences),
  23:     or an assertion reads a response field other than those
  24:   - the client exited non-zero (when the exit code is supplied)
  25:   - no service evidence is supplied (unless --no-service-evidence is passed, for record-only unit checks)
  26:   - with service evidence: the service's state differs from the record's final state; the service's
  27:     accepted-command log differs from [setup commands] + [commands the record says were accepted];
  28:     or the service's denial audit differs from the commands the record says were denied
  29:   - with service evidence, against the service's attempt log (every attempt, accepted or rejected, with the
  30:     state after it), taking EVERY attempt after the baseline (the service's attempt count just before the client
  31:     launched): the first is not the run file's setup control; any other privileged control follows it; the number
  32:     of attempts after setup is not the number of actions; for any action, the command the client says it sent, the command the service received,
  33:     the actor, the response (status, code, reason, replayed) and the state after it differ; a typed action
  34:     (decide, reflect, complete) was not sent as that type, with the id and revision the client's own prior state implies
  35: 
  36: Usage: python tools/check_completion.py <run.json> <record.json> <service-evidence.json> --attempts-before=N [--client-exit=N]
  37:        python tools/check_completion.py <run.json> <record.json> --no-service-evidence   (record-only, not for acceptance)
  38: exit 0 = accepted, 1 = rejected
  39: """
  40: import hashlib
  41: import json
  42: import math
  43: import sys
  44: from decimal import Decimal
  45: 
  46: DEFAULT_ACTOR = "local-test-identity"
  47: TYPED = ("decide", "reflect", "complete")
  48: 
  49: 
  50: MAX_SAFE_INTEGER = 2 ** 53 - 1
  51: 
  52: 
  53: def _non_finite(root):
  54:     """True if a parsed JSON document holds a number the service's evidence cannot return exactly: NaN or an infinite
  55:     number (an overflowing literal such as 1e400 serialises as null), or an integer or whole-number float beyond
  56:     2^53 (two different literals become the same number in the service, so the evidence cannot tell them apart)."""
  57:     pending = [root]
  58:     while pending:
  59:         v = pending.pop()
  60:         if isinstance(v, float) and (not math.isfinite(v) or (v.is_integer() and abs(v) > MAX_SAFE_INTEGER)):
  61:             return True
  62:         if isinstance(v, int) and not isinstance(v, bool) and abs(v) > MAX_SAFE_INTEGER:
  63:             return True
  64:         if isinstance(v, dict):
  65:             pending.extend(v.values())
  66:         elif isinstance(v, list):
  67:             pending.extend(v)
  68:     return False
  69: 
  70: 
  71: def _position(checkpoint, n):
  72:     """The action count after which a checkpoint fires, or None if it is not a whole number from 0 to n."""
  73:     v = checkpoint.get("after_action") if isinstance(checkpoint, dict) else None
  74:     if isinstance(v, bool) or not isinstance(v, (int, float)) or not float(v).is_integer() or not 0 <= v <= n:
  75:         return None
  76:     return int(v)
  77: 
  78: 
  79: NON_FINITE = ("holds a number JSON cannot carry exactly (NaN, Infinity, an overflowing literal, an integer beyond 2^53, "
  80:               "or digits that differ from the value they read as), so the evidence could lose or merge a value")
  81: 
  82: 
  83: MAX_DEPTH = 32  # the service refuses a request nested deeper than this, so no honest file is
  84: 
  85: 
  86: def _depth(root):
  87:     deepest, pending = 0, [(root, 1)]
  88:     while pending:
  89:         v, d = pending.pop()
  90:         if isinstance(v, (dict, list)):
  91:             deepest = max(deepest, d)
  92:             pending.extend((c, d + 1) for c in (v.values() if isinstance(v, dict) else v))
  93:     return deepest
  94: 
  95: 
  96: def _read(text, what):
  97:     """Parse one JSON document the checker will trust. Returns (document, problem): problem is None, or why the file is
  98:     refused. It never raises: the client's JSON reader accepts text Python refuses, and a raised error would abort the
  99:     whole harness run instead of rejecting that file. Refused: unreadable, not an object, a number JSON cannot carry
 100:     exactly (including digits that differ from the value they read as: 100.000000000000001 reads as 100.0, 1e-400 as 0.0),
 101:     an object that repeats a key, and nesting deeper than the service accepts."""
 102:     inexact, repeated = [], []
 103: 
 104:     def parse_float(literal):
 105:         value = float(literal)
 106:         try:
 107:             if not math.isfinite(value) or Decimal(literal) != Decimal(repr(value)):
 108:                 inexact.append(literal)
 109:         except ArithmeticError:  # an exponent too large for Decimal to hold
 110:             inexact.append(literal)
 111:         return value
 112: 
 113:     def pairs(items):
 114:         if len({k for k, _ in items}) != len(items):
 115:             repeated.append(True)
 116:         return dict(items)
 117:     try:
 118:         doc = json.loads(text, parse_float=parse_float, object_pairs_hook=pairs)
 119:     except (ValueError, RecursionError) as e:
 120:         return None, f"{what} unreadable: {e}"
 121:     if not isinstance(doc, dict):
 122:         return None, f"{what} is not an object"
 123:     if inexact or _non_finite(doc):
 124:         return None, f"{what} {NON_FINITE}"
 125:     if repeated:
 126:         return None, f"{what} repeats an object key, so it cannot be read one way"
 127:     if _depth(doc) > MAX_DEPTH:
 128:         return None, f"{what} nests deeper than {MAX_DEPTH} levels"
 129:     return doc, None
 130: 
 131: 
 132: def _norm(x):
 133:     """Canonical form for field-for-field comparison: Godot writes 1 as 1.0, the service writes 1; bool stays distinct from int."""
 134:     if isinstance(x, bool):
 135:         return ("bool", x)
 136:     if isinstance(x, float) and x.is_integer():
 137:         return int(x)
 138:     if isinstance(x, dict):
 139:         return {k: _norm(v) for k, v in x.items()}
 140:     if isinstance(x, list):
 141:         return [_norm(v) for v in x]
 142:     return x
 143: 
 144: 
 145: def _eq(a, b):
 146:     return _norm(a) == _norm(b)
 147: 
 148: # The only response fields the service's attempt log binds (status, code, reason, replayed). A recorded response with
 149: # any other field, or an assertion that reads one, would rest on something the service never evidenced.
 150: RESPONSE_FIELDS = ("status", "code", "reason", "replayed")
 151: 
 152: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
 153:             "results", "commands_sent", "responses", "states", "final_state"]
 154: 
 155: 
 156: def _dig(state, path):
 157:     cur = state
 158:     for part in path.split("."):
 159:         if not isinstance(cur, dict) or part not in cur:
 160:             return None
 161:         cur = cur[part]
 162:     return cur
 163: 
 164: 
 165: def _same(a, b):
 166:     """Recursive and type-aware: a nested true is not 1, in any object or array. Python's own == would say it is."""
 167:     return _eq(a, b)
 168: 
 169: 
 170: def evaluate(assertion, states, responses, actions_run):
 171:     """Recompute one assertion. Returns (actual, passed)."""
 172:     after = int(assertion.get("after_action", actions_run))
 173:     if "path" in assertion:
 174:         if not 0 <= after < len(states):
 175:             return None, False
 176:         actual = _dig(states[after], str(assertion["path"]))
 177:     elif "response" in assertion:
 178:         if not 1 <= after <= len(responses) or str(assertion["response"]) not in RESPONSE_FIELDS:
 179:             return None, False
 180:         actual = responses[after - 1].get(str(assertion["response"]))
 181:     else:
 182:         return None, False
 183:     return actual, _same(actual, assertion.get("equals"))
 184: 
 185: 
 186: def bind_attempts(spec, rec, ev, attempts_before):
 187:     """Bind the record to the service's own attempt log, field for field. Returns a list of problems.
 188: 
 189:     `attempts_before` is how many attempts the service had logged just before this run's client launched (the
 190:     harness reads it from the evidence route). EVERY attempt after it belongs to this run and must be accounted
 191:     for: the run file's setup control first, then exactly one command attempt per action, and nothing else."""
 192:     problems = []
 193:     attempts = ev.get("attempts")
 194:     if not isinstance(attempts, list) or not all(isinstance(a, dict) for a in attempts):
 195:         return ["service evidence has no attempt log"]
 196:     if [a.get("seq") for a in attempts] != list(range(1, len(attempts) + 1)):
 197:         return ["service attempt log is not a contiguous sequence from 1"]
 198:     if not isinstance(attempts_before, int) or isinstance(attempts_before, bool) or not 0 <= attempts_before <= len(attempts):
 199:         return [f"attempt baseline {attempts_before!r} is not a count between 0 and the {len(attempts)} attempts the service logged"]
 200:     window = attempts[attempts_before:]
 201:     if not window:
 202:         return ["service attempt log has no setup control before the run"]
 203:     setup = window[0]
 204:     want_stage = spec.get("setup", {}).get("goto", "briefing")
 205:     if not (setup.get("control") == "goto" and setup.get("input") == want_stage and setup.get("outcome") == "accepted"):
 206:         problems.append(f"the first attempt after the client launched is not the run file's setup control (an accepted goto {want_stage!r}): "
 207:                         f"{setup.get('kind')!r} {setup.get('control')!r} {setup.get('input')!r} {setup.get('outcome')!r}")
 208:     for a in window[1:]:
 209:         if a.get("kind") == "control":
 210:             problems.append(f"the service logged a privileged control after setup, which the run file does not declare: "
 211:                             f"seq {a.get('seq')} {a.get('control')!r} {a.get('outcome')!r}")
 212:     if not _eq(rec["states"][0], setup.get("state")):
 213:         problems.append("recorded initial state differs from the service state after setup")
 214:     run_attempts = window[1:]
 215:     actions = spec.get("actions", [])
 216:     if len(run_attempts) != len(actions):
 217:         problems.append(f"service logged {len(run_attempts)} command attempts after setup; the run file has {len(actions)} actions")
 218:         return problems
 219:     last_state = run_attempts[-1].get("state") if run_attempts else setup.get("state")
 220:     if not _eq(ev.get("state"), last_state):
 221:         problems.append("service state differs from the state after its last attempt")
 222:     run_id = spec.get("run_id")
 223:     for i, (action, att) in enumerate(zip(actions, run_attempts)):
 224:         label = f"action {i + 1}"
 225:         sent = rec["commands_sent"][i]
 226:         prior = rec["states"][i]
 227:         if not isinstance(rec["responses"][i], dict) or not isinstance(prior, dict):
 228:             problems.append(f"{label}: recorded response or state is not an object")
 229:             continue
 230:         # What this action must have turned into, derived from the run file and the client's own prior state.
 231:         if "raw" in action:
 232:             expected = action["raw"]
 233:         elif action.get("type") in TYPED:
 234:             expected = {"id": f"{run_id}-{i + 1}", "expectedRevision": prior.get("revision"), "type": action["type"]}
 235:             if action["type"] == "decide":
 236:                 expected["choice"] = str(action.get("choice", ""))
 237:         else:
 238:             expected = action
 239:         if not _eq(sent, expected):
 240:             problems.append(f"{label}: the command the record says was sent is not what the run file's action requires")
 241:         if not _eq(att.get("input"), sent):
 242:             problems.append(f"{label}: the service received a different command than the record says was sent")
 243:         who = action.get("actor")
 244:         want_actor = DEFAULT_ACTOR if who is None else (None if who == "" else who)
 245:         if att.get("actor") != want_actor:
 246:             problems.append(f"{label}: the service saw actor {att.get('actor')!r}, the run file requires {want_actor!r}")
 247:         resp = rec["responses"][i]
 248:         seen = {"status": att.get("status"), "code": att.get("code") or "", "reason": att.get("reason") or "",
 249:                 "replayed": att.get("outcome") == "replayed"}
 250:         if not _eq({k: resp.get(k) for k in seen}, seen):
 251:             problems.append(f"{label}: recorded response {json.dumps({k: resp.get(k) for k in seen})} != service {json.dumps(seen)}")
 252:         if not _eq(rec["states"][i + 1], att.get("state")):
 253:             problems.append(f"{label}: recorded state after the action differs from the service's state after that attempt")
 254:     return problems
 255: 
 256: 
 257: def check(*args, **kwargs):
 258:     """_check, except that files whose shape the checker cannot evaluate (a checkpoints list that is a number, an action that
 259:     is not an object) are refused with a reason instead of raising and aborting the whole harness run. Nothing is accepted."""
 260:     try:
 261:         return _check(*args, **kwargs)
 262:     except (KeyError, IndexError, TypeError, AttributeError, ValueError, RecursionError, ArithmeticError) as e:
 263:         return [f"checker could not evaluate the files ({type(e).__name__}: {e}), so nothing is accepted"]
 264: 
 265: 
 266: def _check(run_path, record_path, evidence_path=None, client_exit=None, allow_no_evidence=False, attempts_before=None):
 267:     problems = []
 268:     with open(run_path, "rb") as f:
 269:         raw = f.read()
 270:     try:
 271:         spec, bad = _read(raw.decode("utf-8"), "run file")
 272:     except ValueError as e:  # bytes that are not UTF-8
 273:         return [f"run file unreadable: {e}"]
 274:     if bad:
 275:         return [bad]
 276:     try:
 277:         with open(record_path, encoding="utf-8") as f:
 278:             rec, bad = _read(f.read(), "record")
 279:     except (OSError, ValueError) as e:
 280:         return [f"record unreadable: {e}"]
 281:     if bad:
 282:         return [bad]
 283:     if "error" in rec:
 284:         problems.append(f"run reported error: {rec['error']}")
 285:     for k in REQUIRED:
 286:         if k not in rec:
 287:             problems.append(f"missing field: {k}")
 288:     if problems:
 289:         return problems
 290:     # Recorded, but reported together with every other problem so the reasons are complete.
 291:     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
 292: 
 293:     actions = spec.get("actions", [])
 294:     assertions = spec.get("assertions", [])
 295:     n = len(actions)
 296:     cps = spec.get("checkpoints", [])
 297:     positions = [_position(c, n) for c in cps]
 298:     if None in positions:
 299:         problems.append("run file has a checkpoint whose after_action is not a whole number from 0 to the number of actions")
 300:     # The client records hits by position (launch, then after each action), and in file order within one position.
 301:     expected_cps = [cps[i]["name"] for i in sorted(range(len(cps)), key=lambda i: (n + 1 if positions[i] is None else positions[i], i))]
 302: 
 303:     if rec["run_id"] != spec.get("run_id"):
 304:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
 305:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
 306:         problems.append("run_file_sha256 does not match the run file on disk")
 307:     if rec["actions_run"] != n:
 308:         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
 309:     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
 310:         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
 311:     if rec["assertions_run"] != len(assertions):
 312:         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
 313:     if list(rec["checkpoints_hit"]) != expected_cps:
 314:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
 315:     results = rec["results"]
 316:     if not isinstance(results, list) or not all(isinstance(r, dict) for r in results) \
 317:             or not _eq([r.get("assertion") for r in results], assertions):
 318:         problems.append("results do not list the run file's assertions, in order")
 319:     if problems:
 320:         return problems + exit_problem
 321:     problems.extend(exit_problem)
 322: 
 323:     # Raw actions must have been sent exactly as written.
 324:     for i, action in enumerate(actions):
 325:         if "raw" in action and not _eq(rec["commands_sent"][i], action["raw"]):
 326:             problems.append(f"action {i + 1}: raw command sent differs from the run file")
 327: 
 328:     # A recorded response carries exactly the fields the service evidences, nothing invented.
 329:     for i, a in enumerate(assertions):
 330:         if "response" in a and str(a["response"]) not in RESPONSE_FIELDS:
 331:             problems.append(f"assertion {i + 1} reads response field {a['response']!r}, which the service evidence does not bind "
 332:                             f"(allowed: {list(RESPONSE_FIELDS)})")
 333:     bad_responses = [i + 1 for i, r in enumerate(rec["responses"]) if not isinstance(r, dict) or set(r) != set(RESPONSE_FIELDS)]
 334:     if bad_responses:
 335:         problems.append(f"actions {bad_responses}: recorded response is not exactly the fields the service evidence binds {list(RESPONSE_FIELDS)}")
 336:         return problems
 337: 
 338:     # Recompute every assertion; never trust the record's own pass flags.
 339:     recomputed_pass = 0
 340:     for i, a in enumerate(assertions):
 341:         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
 342:         if ok:
 343:             recomputed_pass += 1
 344:         else:
 345:             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
 346:         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
 347:             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
 348:     if rec["assertions_passed"] != recomputed_pass:
 349:         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
 350:     if not _eq(rec["states"][-1], rec["final_state"]):
 351:         problems.append("final_state differs from the last recorded state")
 352: 
 353:     if not evidence_path and not allow_no_evidence:
 354:         problems.append("no service evidence supplied: a record is only accepted against the service's own attempt log")
 355:     if evidence_path:
 356:         try:
 357:             with open(evidence_path, encoding="utf-8") as f:
 358:                 ev, bad = _read(f.read(), "service evidence")
 359:         except (OSError, ValueError) as e:
 360:             return problems + [f"service evidence unreadable: {e}"]
 361:         if bad:
 362:             return problems + [bad]
 363:         if not _eq(ev.get("state"), rec["final_state"]):
 364:             problems.append("service state differs from the record's final state")
 365:         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
 366:         denied_ids = [c.get("id") if isinstance(c, dict) else None
 367:                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
 368:         events = ev.get("events", [])
 369:         # Setup events are the leading ones (the goto control replays commands with goto- ids); the rest are this run's own.
 370:         split = len(events) - len(accepted)
 371:         setup = events[:split] if split >= 0 else []
 372:         if split < 0 or not all(isinstance(e, dict) and str(e.get("id", "")).startswith("goto-") for e in setup) \
 373:                 or not _eq(events[split:], accepted):
 374:             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
 375:         # Each recorded state must carry exactly the history the service logged up to that point.
 376:         count = len(setup)
 377:         for i, state in enumerate(rec["states"]):
 378:             if i > 0:
 379:                 r = rec["responses"][i - 1]
 380:                 if r.get("status") == 200 and not r.get("replayed"):
 381:                     count += 1
 382:             if not isinstance(state, dict) or not _eq(state.get("history"), events[:count]):
 383:                 problems.append(f"recorded state {i} history does not match the service log at that point")
 384:                 break
 385:         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
 386:         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
 387:         if len(denied_ids) > len(audit_ids):
 388:             problems.append("record claims more permission denials than the service audited")
 389:         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
 390:             problems.append("service denial audit does not match the commands the record says were denied")
 391:         if attempts_before is None:
 392:             problems.append("no attempt baseline supplied: the checker cannot tell which service attempts belong to this run")
 393:         else:
 394:             problems.extend(bind_attempts(spec, rec, ev, attempts_before))
 395:     return problems
 396: 
 397: 
 398: def main(argv):
 399:     flags = [a for a in argv[1:] if a.startswith("--")]
 400:     args = [a for a in argv[1:] if not a.startswith("--")]
 401:     client_exit = None
 402:     attempts_before = None
 403:     for a in flags:
 404:         if a.startswith("--client-exit="):
 405:             client_exit = int(a.split("=", 1)[1])
 406:         if a.startswith("--attempts-before="):
 407:             attempts_before = int(a.split("=", 1)[1])
 408:     no_evidence = "--no-service-evidence" in flags
 409:     if len(args) not in (2, 3) or (len(args) == 3 and no_evidence):
 410:         print(__doc__)
 411:         return 2
 412:     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit, allow_no_evidence=no_evidence,
 413:                      attempts_before=attempts_before)
 414:     if problems:
 415:         print("REJECTED")
 416:         for p in problems:
 417:             print(" -", p)
 418:         return 1
 419:     print("ACCEPTED")
 420:     return 0
 421: 
 422: 
 423: if __name__ == "__main__":
 424:     sys.exit(main(sys.argv))
FILE tools/test_check_completion.py
   1: """Tests for tools/check_completion.py. A consistent record is accepted; every kind of inconsistency
   2: the checker can detect is rejected, including the review-P1 case (pass flags flipped on a failed run)."""
   3: import copy
   4: import hashlib
   5: import json
   6: import os
   7: import sys
   8: import tempfile
   9: import unittest
  10: 
  11: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
  12: import check_completion as cc  # noqa: E402
  13: 
  14: SPEC = {
  15:     "run_id": "t1",
  16:     "actions": [{"type": "decide", "choice": "seek-support"}, {"raw": {"id": "x", "expectedRevision": 0, "type": "reflect"}, "actor": "intruder"}],
  17:     "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"},
  18:                    {"after_action": 2, "response": "code", "equals": "permission-denied"},
  19:                    {"after_action": 2, "path": "revision", "equals": 1}],
  20:     "checkpoints": [{"name": "start", "after_action": 0}, {"name": "end", "after_action": 2}],
  21: }
  22: DECIDE = {"id": "t1-1", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}
  23: RAW = {"id": "x", "expectedRevision": 0, "type": "reflect"}
  24: S0 = {"stage": "briefing", "revision": 0, "history": []}
  25: S1 = {"stage": "consequence", "revision": 1, "history": [DECIDE]}
  26: 
  27: 
  28: class CheckCompletionTests(unittest.TestCase):
  29:     def setUp(self):
  30:         self.dir = tempfile.mkdtemp()
  31:         self.run = os.path.join(self.dir, "run.json")
  32:         raw = json.dumps(SPEC).encode("utf-8")
  33:         with open(self.run, "wb") as f:
  34:             f.write(raw)
  35:         self.good = {
  36:             "run_id": "t1", "run_file_sha256": hashlib.sha256(raw).hexdigest(), "actions_run": 2,
  37:             "assertions_run": 3, "assertions_passed": 3, "checkpoints_hit": ["start", "end"],
  38:             "results": [{"assertion": SPEC["assertions"][0], "actual": "consequence", "passed": True},
  39:                         {"assertion": SPEC["assertions"][1], "actual": "permission-denied", "passed": True},
  40:                         {"assertion": SPEC["assertions"][2], "actual": 1, "passed": True}],
  41:             "commands_sent": [DECIDE, RAW],
  42:             "responses": [{"status": 200, "code": "", "reason": "", "replayed": False},
  43:                           {"status": 403, "code": "permission-denied", "reason": "unknown-actor", "replayed": False}],
  44:             "states": [S0, S1, S1], "final_state": S1,
  45:         }
  46:         self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1,
  47:                          "attempts": [
  48:                              {"seq": 1, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
  49:                               "code": None, "reason": None, "status": 200, "state": S0},
  50:                              {"seq": 2, "kind": "command", "actor": "local-test-identity", "input": DECIDE, "control": None, "outcome": "accepted",
  51:                               "code": None, "reason": None, "status": 200, "state": S1},
  52:                              {"seq": 3, "kind": "command", "actor": "intruder", "input": RAW, "control": None, "outcome": "rejected",
  53:                               "code": "permission-denied", "reason": "unknown-actor", "status": 403, "state": S1}]}
  54: 
  55:     def write(self, obj, name="rec.json"):
  56:         p = os.path.join(self.dir, name)
  57:         with open(p, "w", encoding="utf-8") as f:
  58:             json.dump(obj, f)
  59:         return p
  60: 
  61:     def problems(self, mutate=None, ev_mutate=None, exit_code=0, before=0):
  62:         rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
  63:         if mutate:
  64:             mutate(rec)
  65:         if ev_mutate:
  66:             ev_mutate(ev)
  67:         return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code, attempts_before=before)
  68: 
  69:     def test_consistent_record_accepted(self):
  70:         self.assertEqual(self.problems(), [])
  71: 
  72:     def test_review_p1_case_flipped_pass_flags_rejected(self):
  73:         def flip(r):  # a failed run whose flags say passed to "passed"
  74:             r["states"][1] = dict(S1, stage="briefing")
  75:             r["results"][0].update(actual="briefing", passed=True)
  76:         self.assertTrue(self.problems(flip))
  77: 
  78:     def test_stripped_details_rejected(self):
  79:         for key in ("results", "commands_sent", "responses", "states", "final_state"):
  80:             self.assertTrue(self.problems(lambda r, k=key: r.pop(k)), key)
  81:         self.assertTrue(self.problems(lambda r: r.update(results=[{"passed": True}] * 3)))
  82: 
  83:     def test_counts_and_checkpoints(self):
  84:         self.assertTrue(self.problems(lambda r: r.update(actions_run=1)))
  85:         self.assertTrue(self.problems(lambda r: r.update(assertions_passed=2)))
  86:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["end", "start"])))
  87:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["start"])))
  88:         self.assertTrue(self.problems(lambda r: r["states"].pop()))
  89: 
  90:     def with_run_file(self, **changes):
  91:         """Write the run file with some SPEC keys changed; return (spec, its sha256)."""
  92:         spec = dict(SPEC, **changes)
  93:         raw = json.dumps(spec).encode("utf-8")
  94:         with open(self.run, "wb") as f:
  95:             f.write(raw)
  96:         return spec, hashlib.sha256(raw).hexdigest()
  97: 
  98:     def test_checkpoint_positions_must_be_reachable_and_hits_follow_position_order(self):
  99:         # Sweep finding: the checker never read after_action. A position the run can never reach is refused; so is a bool or fraction.
 100:         for after in (99, -5, 3, 0.5, "x", True):
 101:             _, sha = self.with_run_file(checkpoints=[{"name": "start", "after_action": 0}, {"name": "end", "after_action": after}])
 102:             rec = dict(copy.deepcopy(self.good), run_file_sha256=sha)
 103:             found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
 104:             self.assertTrue(any("checkpoint" in p and "after_action" in p for p in found), (after, found))
 105:         # The client records hits by position, then file order, so a run file listing them out of order has that expected order.
 106:         for after, hits, accepted in ((2.0, ["start", "end"], True), (2, ["end", "start"], False)):
 107:             _, sha = self.with_run_file(checkpoints=[{"name": "end", "after_action": after}, {"name": "start", "after_action": 0}])
 108:             rec = dict(copy.deepcopy(self.good), run_file_sha256=sha, checkpoints_hit=hits)
 109:             found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
 110:             self.assertEqual(found == [], accepted, (after, hits, found))
 111: 
 112:     def test_a_run_whose_own_command_ids_start_with_goto_is_accepted_but_a_forged_leading_event_is_not(self):
 113:         # Sweep finding: every event with a goto- id was taken as setup, so a run's own goto-... ids were counted twice.
 114:         _, sha = self.with_run_file(run_id="goto-t1")
 115: 
 116:         def rename(obj):
 117:             return json.loads(json.dumps(obj).replace('"t1-1"', '"goto-t1-1"'))
 118:         rec, ev = rename(self.good), rename(self.evidence)
 119:         rec.update(run_id="goto-t1", run_file_sha256=sha)
 120:         self.assertEqual(cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0), [])
 121:         ev["events"].insert(0, {"id": "forged"})
 122:         found = cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0)
 123:         self.assertTrue(any("accepted-command log differs" in p for p in found), found)
 124: 
 125:     def test_record_for_a_different_or_edited_file(self):
 126:         self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
 127:         self.assertTrue(self.problems(lambda r: r.update(run_id="other")))
 128: 
 129:     def test_raw_command_must_be_sent_exactly(self):
 130:         self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))
 131: 
 132:     def test_client_exit_and_error(self):
 133:         self.assertTrue(self.problems(exit_code=1))
 134:         self.assertTrue(self.problems(lambda r: r.update(error="boom")))
 135: 
 136:     def test_record_must_match_service_evidence(self):
 137:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
 138:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
 139:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
 140:         self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
 141:         self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))
 142: 
 143:     # ---- binding to the service's attempt log (review P3 findings 8-10) ----
 144: 
 145:     def rejected_for(self, text, mutate=None, ev_mutate=None, before=0):
 146:         found = self.problems(mutate, ev_mutate, before=before)
 147:         self.assertTrue(any(text in p for p in found), f"expected a problem containing {text!r}, got {found}")
 148: 
 149:     def test_numbers_written_as_floats_are_the_same_numbers(self):
 150:         def floats(r):
 151:             r["states"][1] = dict(S1, revision=1.0)
 152:             r["states"][2] = dict(S1, revision=1.0)
 153:             r["final_state"] = dict(S1, revision=1.0)
 154:             r["commands_sent"][0] = dict(DECIDE, expectedRevision=0.0)
 155:         self.assertEqual(self.problems(floats, lambda e: e.update(state=dict(S1, revision=1.0))), [])
 156: 
 157:     def test_no_service_evidence_is_not_accepted_unless_explicitly_record_only(self):
 158:         self.assertTrue(any("no service evidence" in p for p in cc.check(self.run, self.write(self.good))))
 159:         self.assertEqual(cc.check(self.run, self.write(self.good), allow_no_evidence=True), [])
 160: 
 161:     def test_attempt_log_missing_or_not_contiguous(self):
 162:         self.rejected_for("no attempt log", ev_mutate=lambda e: e.pop("attempts"))
 163:         self.rejected_for("contiguous", ev_mutate=lambda e: e["attempts"][2].update(seq=9))
 164: 
 165:     def test_rejected_attempt_missing_from_the_service_log(self):
 166:         # The client says it sent two commands; the service logged only one after setup.
 167:         self.rejected_for("1 command attempts after setup", ev_mutate=lambda e: e["attempts"].pop())
 168: 
 169:     def test_extra_attempt_the_record_does_not_mention(self):
 170:         extra = {"seq": 4, "kind": "command", "actor": "local-test-identity", "input": {"id": "z"}, "control": None, "outcome": "rejected",
 171:                  "code": "invalid-command", "reason": None, "status": 400, "state": S1}
 172:         self.rejected_for("3 command attempts after setup", ev_mutate=lambda e: e["attempts"].append(extra))
 173: 
 174:     def test_typed_action_must_be_the_typed_command_the_run_file_asks_for(self):
 175:         def forge(choice=None, cid=None, rev=None, kind=None):
 176:             command = dict(DECIDE)
 177:             if choice: command["choice"] = choice
 178:             if cid: command["id"] = cid
 179:             if rev is not None: command["expectedRevision"] = rev
 180:             if kind: command["type"] = kind
 181:             def rec(r): r["commands_sent"][0] = command
 182:             def ev(e): e["attempts"][1]["input"] = command  # service saw the same forged command: only the run file can catch it
 183:             return rec, ev
 184:         for kwargs in ({"choice": "rush-response"}, {"cid": "t1-9"}, {"rev": 4}, {"kind": "reflect"}):
 185:             rec, ev = forge(**kwargs)
 186:             self.rejected_for("not what the run file's action requires", rec, ev)
 187: 
 188:     def test_service_must_have_received_what_the_record_says_was_sent(self):
 189:         self.rejected_for("received a different command", ev_mutate=lambda e: e["attempts"][1].update(input=dict(DECIDE, choice="rush-response")))
 190: 
 191:     def test_actor_must_match_the_run_file(self):
 192:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][1].update(actor="intruder"))
 193:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][2].update(actor=None))
 194: 
 195:     def test_response_must_match_the_service(self):
 196:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(status=409))
 197:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(reason="missing-role"))
 198:         self.rejected_for("recorded response", lambda r: r["responses"][0].update(replayed=True))
 199: 
 200:     def test_every_intermediate_state_must_match_the_service(self):
 201:         # Not in the history, so only the attempt binding can catch it.
 202:         self.rejected_for("state after the action", lambda r: r["states"].__setitem__(1, dict(S1, warehouse={"availableCapacity": 99})))
 203:         self.rejected_for("initial state", lambda r: r["states"].__setitem__(0, dict(S0, warehouse={"availableCapacity": 99})))
 204:         self.rejected_for("state after its last attempt", ev_mutate=lambda e: e.update(state=dict(S1, revision=7)))
 205: 
 206:     def test_setup_must_be_the_run_files_setup(self):
 207:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(input="complete"))
 208:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(outcome="rejected"))
 209:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(control="reset"))
 210: 
 211:     # ---- every attempt after the launch baseline is accounted for (review P4 finding 2) ----
 212: 
 213:     @staticmethod
 214:     def renumber(attempts):
 215:         for i, a in enumerate(attempts):
 216:             a["seq"] = i + 1
 217: 
 218:     def hidden_reflect(self):
 219:         return {"seq": 0, "kind": "command", "actor": "local-test-identity", "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"},
 220:                 "control": None, "outcome": "rejected", "code": "stage-conflict", "reason": None, "status": 409, "state": S0}
 221: 
 222:     def goto(self, outcome="accepted"):
 223:         return {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": outcome,
 224:                 "code": None, "reason": None, "status": 200, "state": S0}
 225: 
 226:     def test_the_review_p4_sequence_goto_hidden_reflect_goto_actions_is_rejected(self):
 227:         def forge(e):
 228:             a = e["attempts"]
 229:             e["attempts"] = [a[0], self.hidden_reflect(), self.goto(), a[1], a[2]]
 230:             self.renumber(e["attempts"])
 231:         found = self.problems(ev_mutate=forge)
 232:         self.assertTrue(any("privileged control after setup" in p for p in found), found)
 233:         self.assertTrue(any("4 command attempts after setup" in p for p in found), found)
 234: 
 235:     def test_a_stray_attempt_between_launch_and_setup_is_rejected(self):
 236:         def forge(e):
 237:             e["attempts"] = [self.hidden_reflect()] + e["attempts"]
 238:             self.renumber(e["attempts"])
 239:         self.rejected_for("first attempt after the client launched", ev_mutate=forge)
 240: 
 241:     def test_a_logged_transport_reject_of_a_control_after_setup_is_rejected(self):
 242:         def forge(e):
 243:             reject = dict(self.goto("rejected"), input=None, status=400, code="invalid-command")
 244:             e["attempts"].insert(1, reject)
 245:             self.renumber(e["attempts"])
 246:         self.rejected_for("privileged control after setup", ev_mutate=forge)
 247: 
 248:     def test_attempts_from_earlier_runs_before_the_baseline_are_not_this_runs(self):
 249:         def prepend(e):
 250:             e["attempts"] = [self.goto(), self.hidden_reflect(), self.goto()] + e["attempts"]
 251:             self.renumber(e["attempts"])
 252:         self.assertEqual(self.problems(ev_mutate=prepend, before=3), [])
 253:         self.rejected_for("privileged control after setup", ev_mutate=prepend, before=2)
 254: 
 255:     def test_a_baseline_is_required_and_must_fit_the_log(self):
 256:         rec, ev = self.write(self.good), self.write(self.evidence, "ev.json")
 257:         self.assertTrue(any("no attempt baseline" in p for p in cc.check(self.run, rec, ev)))
 258:         self.rejected_for("attempt baseline", before=9)
 259:         self.rejected_for("attempt baseline", before=-1)
 260:         self.rejected_for("no setup control", before=3)
 261: 
 262:     # ---- responses and assertions rest only on fields the service evidences (review P5 finding 3) ----
 263: 
 264:     def test_a_recorded_response_must_be_exactly_the_fields_the_service_binds(self):
 265:         self.rejected_for("not exactly the fields", lambda r: r["responses"][0].update(state={"stage": "invented-stage"}))
 266:         self.rejected_for("not exactly the fields", lambda r: r["responses"][0].pop("reason"))
 267:         self.rejected_for("not exactly the fields", lambda r: r["responses"].__setitem__(0, "x"))
 268: 
 269:     def forged_spec(self, inject):
 270:         spec = copy.deepcopy(SPEC)
 271:         spec["assertions"].append({"after_action": 1, "response": "state", "equals": {"stage": "invented-stage"}})
 272:         raw = json.dumps(spec).encode("utf-8")
 273:         with open(self.run, "wb") as f:
 274:             f.write(raw)
 275: 
 276:         def forge(r):
 277:             r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
 278:             r["assertions_run"] = r["assertions_passed"] = 4
 279:             if inject:
 280:                 r["responses"][0]["state"] = {"stage": "invented-stage"}
 281:             r["results"].append({"assertion": spec["assertions"][3], "actual": {"stage": "invented-stage"} if inject else None, "passed": inject})
 282:         return forge
 283: 
 284:     def test_the_review_p5_forgery_an_assertion_on_an_invented_response_field_is_rejected(self):
 285:         self.rejected_for("not exactly the fields", self.forged_spec(inject=True))
 286:         self.rejected_for("does not bind", self.forged_spec(inject=True))
 287:         self.rejected_for("does not bind", self.forged_spec(inject=False))
 288: 
 289:     # ---- equality is type-aware all the way down (review P6 finding 2) ----
 290: 
 291:     def test_a_nested_boolean_is_not_a_number(self):
 292:         self.assertFalse(cc._same({"a": 1}, {"a": True}))
 293:         self.assertFalse(cc._same([1], [True]))
 294:         self.assertFalse(cc._same({"a": [{"b": 0}]}, {"a": [{"b": False}]}))
 295:         self.assertTrue(cc._same({"a": 1.0}, {"a": 1}))
 296:         self.assertTrue(cc._same({"a": True}, {"a": True}))
 297: 
 298:     def nested_state(self, value):
 299:         return dict(S1, progression={"reflections": value})
 300: 
 301:     def with_nested(self, final):
 302:         def rec(r):
 303:             r["states"][1] = r["states"][2] = self.nested_state(1)
 304:             r["final_state"] = self.nested_state(final)
 305: 
 306:         def ev(e):
 307:             e["state"] = e["attempts"][1]["state"] = e["attempts"][2]["state"] = self.nested_state(1)
 308:         return rec, ev
 309: 
 310:     def test_a_final_state_that_differs_only_by_a_nested_boolean_is_rejected(self):
 311:         rec, ev = self.with_nested(1)
 312:         self.assertEqual(self.problems(rec, ev), [])  # the same state with the number is accepted, so the rejection below is the boolean alone
 313:         rec, ev = self.with_nested(True)
 314:         found = self.problems(rec, ev)
 315:         self.assertTrue(any("final_state differs" in p for p in found), found)
 316:         self.assertTrue(any("service state differs from the record's final state" in p for p in found), found)
 317: 
 318:     def test_an_assertion_or_recorded_actual_that_swaps_a_number_for_a_boolean_is_rejected(self):
 319:         rec, ev = self.with_nested(1)
 320:         spec = copy.deepcopy(SPEC)
 321:         spec["assertions"].append({"after_action": 2, "path": "progression", "equals": {"reflections": True}})
 322:         raw = json.dumps(spec).encode("utf-8")
 323:         with open(self.run, "wb") as f:
 324:             f.write(raw)
 325: 
 326:         def forged(r, actual):
 327:             rec(r)
 328:             r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
 329:             r["assertions_run"] = r["assertions_passed"] = 4
 330:             r["results"].append({"assertion": spec["assertions"][3], "actual": actual, "passed": True})
 331:         self.rejected_for("fails on recomputation", lambda r: forged(r, {"reflections": True}), ev)
 332:         spec["assertions"][3]["equals"] = {"reflections": 1}
 333:         raw = json.dumps(spec).encode("utf-8")
 334:         with open(self.run, "wb") as f:
 335:             f.write(raw)
 336:         self.assertEqual(self.problems(lambda r: forged(r, {"reflections": 1}), ev), [])
 337:         self.rejected_for("record's actual", lambda r: forged(r, {"reflections": True}), ev)
 338: 
 339:     # ---- a number JSON cannot carry loses its value in the evidence (review P7 finding 2) ----
 340: 
 341:     def test_a_non_finite_number_in_the_record_the_evidence_or_the_run_file_is_rejected(self):
 342:         self.assertEqual(self.problems(), [])  # the same inputs without it are accepted, so each rejection below is the number alone
 343:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=float("inf")))
 344:         self.rejected_for("service evidence holds a number JSON cannot carry exactly", ev_mutate=lambda e: e["attempts"][1]["input"].update(extra=float("nan")))
 345:         spec = copy.deepcopy(SPEC)
 346:         spec["actions"][1]["raw"]["extra"] = float("-inf")
 347:         with open(self.run, "wb") as f:
 348:             f.write(json.dumps(spec).encode("utf-8"))
 349:         found = cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)
 350:         self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in found), found)
 351:         with open(self.run, "wb") as f:  # restore the real run file: the run-file problem would otherwise come first
 352:             f.write(json.dumps(SPEC).encode("utf-8"))
 353:         # An integer beyond 2^53 is refused too: 1000000000000000100 and 1000000000000000128 are the same number in the service.
 354:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1000000000000000100))
 355:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2 ** 53)))
 356:         # A float with no fractional part is the same number as the integer (the checker already treats 1.0 as 1): same rule.
 357:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1.0000000000000001e+18))
 358:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2.0 ** 53)))
 359:         self.assertEqual(self.problems(lambda r: [r["states"][1].update(extra=2 ** 53 - 1), r["states"][2].update(extra=2 ** 53 - 1),
 360:                                                   r.update(final_state=r["states"][2])], lambda e: [e["attempts"][1]["state"].update(extra=2 ** 53 - 1),
 361:                                                   e["attempts"][2]["state"].update(extra=2 ** 53 - 1), e["state"].update(extra=2 ** 53 - 1)]), [])
 362: 
 363:     def test_a_number_whose_written_digits_differ_from_its_value_is_rejected(self):
 364:         # 100.000000000000001 reads as 100.0 and 1e-400 as 0.0, so a file declaring them cannot say what was sent (review P10 finding 2).
 365:         def run_file_problems(literal):
 366:             spec = copy.deepcopy(SPEC)
 367:             spec["actions"][1]["raw"]["extra"] = "@@"
 368:             with open(self.run, "wb") as f:
 369:                 f.write(json.dumps(spec).replace('"@@"', literal).encode("utf-8"))
 370:             return cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)
 371: 
 372:         def record_problems(literal):
 373:             rec = copy.deepcopy(self.good)
 374:             rec["states"][1]["extra"] = "@@"
 375:             path = os.path.join(self.dir, "rec_digits.json")
 376:             with open(self.run, "wb") as f:  # the real run file: a bad run file would otherwise be reported before the record
 377:                 f.write(json.dumps(SPEC).encode("utf-8"))
 378:             with open(path, "w", encoding="utf-8") as f:
 379:                 f.write(json.dumps(rec).replace('"@@"', literal))
 380:             return cc.check(self.run, path, self.write(self.evidence, "ev.json"), attempts_before=0)
 381:         for literal in ("100.000000000000001", "100.0000000000000000000000001", "1e-400", "-1e-400", "2.5e-324", "0.10000000000000001"):
 382:             self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
 383:             self.assertTrue(any("record holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)
 384:         # Numbers spelled exactly as their value are not refused, however JSON spells them.
 385:         for literal in ("0", "-0.0", "1.0", "0.1", "100.01", "1e-300", "5e-324", "1E2", "1.5e+2", "0.30000000000000004"):
 386:             self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
 387:             self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)
 388: 
 389:     def raw_problems(self, run_text=None, rec_text=None, ev_text=None):
 390:         """Run the checker on files written from raw text, so JSON the Python parser dislikes can be tested."""
 391:         with open(self.run, "wb") as f:
 392:             f.write((run_text if run_text is not None else json.dumps(SPEC)).encode("utf-8"))
 393:         paths = []
 394:         for text, obj, name in ((rec_text, self.good, "rec_raw.json"), (ev_text, self.evidence, "ev_raw.json")):
 395:             paths.append(os.path.join(self.dir, name))
 396:             with open(paths[-1], "w", encoding="utf-8") as f:
 397:                 f.write(text if text is not None else json.dumps(obj))
 398:         return cc.check(self.run, paths[0], paths[1], 0, attempts_before=0)
 399: 
 400:     def test_a_file_that_cannot_be_read_one_way_is_refused_with_a_reason_never_a_crash(self):
 401:         # Sweep findings: Godot reads JSON that Python refuses, so the checker raised and run_harness.py aborted; repeated keys were accepted.
 402:         self.assertEqual(self.raw_problems(), [])  # the same inputs, plain, are accepted
 403:         spec = copy.deepcopy(SPEC)
 404:         spec["actions"][1]["raw"]["extra"] = "@@"
 405:         deep = json.dumps({"x": [[[[0]]]]}).replace("[[[[0]]]]", "[" * 40 + "0" + "]" * 40)
 406:         cases = [
 407:             ("run file repeats an object key", dict(run_text=json.dumps(SPEC).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "t1"'))),
 408:             ("run file unreadable", dict(run_text=json.dumps(SPEC)[:-1] + ",}")),
 409:             ("run file unreadable", dict(run_text="[" * 100000)),
 410:             ("run file is not an object", dict(run_text="[]")),
 411:             ("run file holds a number JSON cannot carry exactly", dict(run_text=json.dumps(spec).replace('"@@"', "0e99999999999999999999"))),
 412:             ("run file unreadable", dict(run_text=json.dumps(spec).replace('"@@"', "1" * 5000))),
 413:             ("run file nests deeper than 32", dict(run_text=json.dumps(spec).replace('"@@"', "[" * 40 + "0" + "]" * 40))),
 414:             ("record repeats an object key", dict(rec_text=json.dumps(self.good).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "other"'))),
 415:             ("record nests deeper than 32", dict(rec_text=json.dumps(dict(self.good, deep=json.loads(deep))))),
 416:             ("service evidence is not an object", dict(ev_text="[]")),
 417:             ("service evidence unreadable", dict(ev_text="[" * 100000 + "]" * 100000)),
 418:         ]
 419:         for text, kwargs in cases:
 420:             found = self.raw_problems(**kwargs)
 421:             self.assertTrue(any(text in p for p in found), (text, found))
 422: 
 423:     def test_a_run_file_of_a_shape_the_checker_cannot_evaluate_is_refused_not_raised(self):
 424:         for changes in (dict(checkpoints=5), dict(checkpoints=[7]), dict(checkpoints=[{"after_action": 0}]), dict(actions=[1, 2]),
 425:                         dict(assertions=["x"]), dict(actions="abc")):
 426:             found = self.raw_problems(run_text=json.dumps(dict(SPEC, **changes)))
 427:             self.assertTrue(found, changes)
 428: 
 429:     def test_unreadable_inputs(self):
 430:         p = os.path.join(self.dir, "bad.json")
 431:         with open(p, "w") as f:
 432:             f.write("{not json")
 433:         self.assertTrue(cc.check(self.run, p))
 434:         self.assertTrue(cc.check(self.run, self.write(self.good), p))
 435: 
 436: 
 437: if __name__ == "__main__":
 438:     unittest.main()
FILE tools/forgery_controls.py
   1: """Forgery controls for the completion checker: the three attacks review P3 (findings 8-10) used to get a false
   2: record accepted, replayed against the REAL records and service evidence a harness run just produced.
   3: 
   4:   - the untouched smoke and negative runs are accepted (so a rejection below is caused by the forgery alone)
   5:   - F8: the run file's declared choice is changed and the record's file hash updated; the record still shows the original choice
   6:   - F9: an intermediate state is fabricated (capacity -500, completedScenarios 999)
   7:   - F10: a rejected attempt (the negative run's invalid-stage) is removed from the service's evidence
   8:   - F14 (review P5 finding 3): an assertion on a response field the service never evidenced, with the record's response, results,
   9:     counts and file hash rebound to it
  10:   - F15-F17 (review P6 finding 2): a nested true where the service evidenced the number 1: in the final state only; in an
  11:     assertion's expected value; in a fabricated recorded actual
  12:   - F18 (review P7 finding 2): an overflowing number (JSON cannot carry it) in the run file, the record and the evidence, so
  13:     every comparison agrees; the service itself now refuses such a body (HTTP test in the service worktree)
  14:   - F19 (review P8): the same with an integer beyond 2^53, which the service cannot tell from a neighbouring integer
  15:   - F20 (review P10 finding 2): the run file writes a number whose digits differ from the value the client reads and sends
  16:   - F21-F22 (in-house sweep): a checkpoint at an action count the run can never reach; a repeated object key in the run file
  17:   - F11-F13 (review P4 finding 2): attempts the record never mentions are hidden in the service's log (a rejected
  18:     command and a second goto after setup; a rejected privileged control after setup; an attempt before setup)
  19: 
  20: Each forgery must be REJECTED, and for the reason that forgery should trigger.
  21: Usage: python tools/forgery_controls.py <dir with p4-smoke / p4-negative records and service evidence>
  22: exit 0 = every control behaved, 1 = a forgery was accepted (or an original was rejected)
  23: """
  24: import copy
  25: import hashlib
  26: import json
  27: import os
  28: import sys
  29: import tempfile
  30: 
  31: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  32: sys.path.insert(0, os.path.join(ROOT, "tools"))
  33: import check_completion as cc  # noqa: E402
  34: 
  35: RUNS = os.path.join(ROOT, "client", "harness", "runs")
  36: 
  37: 
  38: def load(path):
  39:     with open(path, encoding="utf-8") as f:
  40:         return json.load(f)
  41: 
  42: 
  43: def main(argv):
  44:     if len(argv) != 2:
  45:         print(__doc__)
  46:         return 2
  47:     out = os.path.abspath(argv[1])
  48:     smoke_run = os.path.join(RUNS, "p4-smoke.json")
  49:     neg_run = os.path.join(RUNS, "p4-negative.json")
  50:     smoke_rec = load(os.path.join(out, "p4-smoke.record.json"))
  51:     smoke_ev = load(os.path.join(out, "p4-smoke.service-evidence.json"))
  52:     neg_rec = load(os.path.join(out, "p4-negative.record.json"))
  53:     neg_ev = load(os.path.join(out, "p4-negative.service-evidence.json"))
  54:     # The service is shared across runs: each run's checker call needs the attempt count the harness noted before its launch.
  55:     base = {name: run["attempts_before"] for name, run in load(os.path.join(out, "run-harness.json"))["runs"].items()}
  56:     tmp = tempfile.mkdtemp(prefix="rw-forge-")
  57:     ok = True
  58: 
  59:     def write(name, obj, raw=None):
  60:         p = os.path.join(tmp, name)
  61:         with open(p, "wb" if raw is not None else "w", **({} if raw is not None else {"encoding": "utf-8"})) as f:
  62:             f.write(raw) if raw is not None else json.dump(obj, f)
  63:         return p
  64: 
  65:     def expect(label, problems, reason):
  66:         nonlocal ok
  67:         hit = reason is not None and any(reason in p for p in problems)
  68:         good = (not problems) if reason is None else hit
  69:         ok &= good
  70:         print(("PASS " if good else "FAIL ") + label + ("" if good else f"  got {problems}"))
  71: 
  72:     def chk(run, rec, ev, name):
  73:         return cc.check(run, rec, ev, attempts_before=base[name])
  74: 
  75:     # Originals are accepted.
  76:     expect("original smoke record accepted", chk(smoke_run, write("a.json", smoke_rec), write("ae.json", smoke_ev), "p4-smoke"), None)
  77:     expect("original negative record accepted", chk(neg_run, write("b.json", neg_rec), write("be.json", neg_ev), "p4-negative"), None)
  78: 
  79:     # F8: declared choice changed in the run file, record's hash updated, original commands and service evidence untouched.
  80:     spec = load(smoke_run)
  81:     spec["actions"][0]["choice"] = "rush-response"
  82:     raw = json.dumps(spec).encode("utf-8")
  83:     rec8 = copy.deepcopy(smoke_rec)
  84:     rec8["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
  85:     expect("F8 declared action changed, record rebound to the new file: rejected",
  86:            chk(write("f8.run.json", None, raw), write("f8.rec.json", rec8), write("f8.ev.json", smoke_ev), "p4-smoke"),
  87:            "not what the run file's action requires")
  88: 
  89:     # F9: fabricated intermediate state.
  90:     rec9 = copy.deepcopy(smoke_rec)
  91:     rec9["states"][1]["warehouse"]["availableCapacity"] = -500
  92:     rec9["states"][1]["completedScenarios"] = 999
  93:     expect("F9 fabricated intermediate state: rejected",
  94:            chk(smoke_run, write("f9.rec.json", rec9), write("f9.ev.json", smoke_ev), "p4-smoke"), "state after the action")
  95: 
  96:     # F10: a rejected attempt removed from the service's own log (the invalid-stage command, action 4).
  97:     ev10 = copy.deepcopy(neg_ev)
  98:     dropped = [a for a in ev10["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-stage"]
  99:     assert len(dropped) == 1, "control needs the negative run's invalid-stage attempt in the evidence"
 100:     ev10["attempts"] = [a for a in ev10["attempts"] if a is not dropped[0]]
 101:     for i, a in enumerate(ev10["attempts"]):
 102:         a["seq"] = i + 1
 103:     expect("F10 rejected attempt missing from service evidence: rejected",
 104:            chk(neg_run, write("f10.rec.json", neg_rec), write("f10.ev.json", ev10), "p4-negative"), "command attempts after setup")
 105: 
 106:     # Review P4 finding 2: attempts the record never mentions, hidden among the service's own. The real sequence the
 107:     # reviewer used: setup goto, a rejected hidden reflect, a second goto, then the run's own actions. The record and
 108:     # every action's evidence are untouched, so only accounting for EVERY attempt after the launch baseline catches it.
 109:     def with_extra(ev, name, extras):
 110:         forged = copy.deepcopy(ev)
 111:         at = base[name]
 112:         forged["attempts"][at + 1:at + 1] = copy.deepcopy(extras)
 113:         for i, a in enumerate(forged["attempts"]):
 114:             a["seq"] = i + 1
 115:         return forged
 116: 
 117:     setup_state = smoke_ev["attempts"][base["p4-smoke"]]["state"]
 118:     hidden_reflect = {"seq": 0, "kind": "command", "actor": "local-test-identity", "control": None, "outcome": "rejected",
 119:                       "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"}, "code": "stage-conflict", "reason": None,
 120:                       "status": 409, "state": setup_state}
 121:     second_goto = {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
 122:                    "code": None, "reason": None, "status": 200, "state": setup_state}
 123:     transport_reject = {"seq": 0, "kind": "control", "actor": None, "input": None, "control": "reset", "outcome": "rejected",
 124:                         "code": "invalid-command", "reason": None, "status": 400, "state": setup_state}
 125:     expect("F11 goto, hidden rejected reflect, second goto, then the run's actions: rejected",
 126:            chk(smoke_run, write("f11.rec.json", smoke_rec), write("f11.ev.json", with_extra(smoke_ev, "p4-smoke", [hidden_reflect, second_goto])), "p4-smoke"),
 127:            "privileged control after setup")
 128:     expect("F12 a rejected privileged control (malformed /test/reset) logged after setup: rejected",
 129:            chk(smoke_run, write("f12.rec.json", smoke_rec), write("f12.ev.json", with_extra(smoke_ev, "p4-smoke", [transport_reject])), "p4-smoke"),
 130:            "privileged control after setup")
 131:     ev13 = copy.deepcopy(smoke_ev)
 132:     ev13["attempts"].insert(base["p4-smoke"], copy.deepcopy(hidden_reflect))
 133:     for i, a in enumerate(ev13["attempts"]):
 134:         a["seq"] = i + 1
 135:     expect("F13 an attempt between the client launch and its setup: rejected",
 136:            chk(smoke_run, write("f13.rec.json", smoke_rec), write("f13.ev.json", ev13), "p4-smoke"),
 137:            "first attempt after the client launched")
 138: 
 139:     # Review P5 finding 3: an assertion on a response field the service never evidenced. The run file gains the assertion,
 140:     # the record gains the invented field, its result and counts, and its file hash follows; the service evidence is untouched.
 141:     spec14 = load(smoke_run)
 142:     invented = {"after_action": 1, "response": "state", "equals": {"stage": "invented-stage"}}
 143:     spec14["assertions"].append(invented)
 144:     raw14 = json.dumps(spec14).encode("utf-8")
 145:     rec14 = copy.deepcopy(smoke_rec)
 146:     rec14["run_file_sha256"] = hashlib.sha256(raw14).hexdigest()
 147:     rec14["assertions_run"] += 1
 148:     rec14["assertions_passed"] += 1
 149:     rec14["responses"][0]["state"] = {"stage": "invented-stage"}
 150:     rec14["results"].append({"assertion": invented, "actual": {"stage": "invented-stage"}, "passed": True})
 151:     expect("F14 assertion on an invented response field, record and run file rebound: rejected",
 152:            chk(write("f14.run.json", None, raw14), write("f14.rec.json", rec14), write("f14.ev.json", smoke_ev), "p4-smoke"),
 153:            "not exactly the fields")
 154: 
 155:     # Review P6 finding 2: a nested boolean where the service evidenced the number 1 (Python's == says they are equal).
 156:     # progression.reflections is the number 1 in the service's evidence; every forgery below swaps it for true somewhere.
 157:     real_progression = smoke_rec["states"][3]["progression"]
 158:     assert real_progression["reflections"] == 1 and real_progression["reflections"] is not True, "control needs the numeric 1 in the smoke evidence"
 159: 
 160:     def add_assertion(equals):
 161:         spec = load(smoke_run)
 162:         assertion = {"after_action": 3, "path": "progression", "equals": equals}
 163:         spec["assertions"].append(assertion)
 164:         raw = json.dumps(spec).encode("utf-8")
 165:         rec = copy.deepcopy(smoke_rec)
 166:         rec["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
 167:         rec["assertions_run"] += 1
 168:         return raw, rec, assertion
 169: 
 170:     swapped = dict(real_progression, reflections=True)
 171:     rec15 = copy.deepcopy(smoke_rec)
 172:     rec15["final_state"]["progression"]["reflections"] = True
 173:     expect("F15 final_state differs from the service only by a nested true for 1: rejected",
 174:            chk(smoke_run, write("f15.rec.json", rec15), write("f15.ev.json", smoke_ev), "p4-smoke"), "final_state differs")
 175: 
 176:     raw16, rec16, a16 = add_assertion(swapped)
 177:     rec16["assertions_passed"] += 1
 178:     rec16["results"].append({"assertion": a16, "actual": swapped, "passed": True})
 179:     expect("F16 assertion expecting a nested true, record rebound to it: rejected",
 180:            chk(write("f16.run.json", None, raw16), write("f16.rec.json", rec16), write("f16.ev.json", smoke_ev), "p4-smoke"),
 181:            "fails on recomputation")
 182: 
 183:     raw17, rec17, a17 = add_assertion(real_progression)
 184:     rec17["assertions_passed"] += 1
 185:     rec17["results"].append({"assertion": a17, "actual": swapped, "passed": True})
 186:     expect("F17 correct numeric expectation, recorded actual fabricated with a nested true: rejected",
 187:            chk(write("f17.run.json", None, raw17), write("f17.rec.json", rec17), write("f17.ev.json", smoke_ev), "p4-smoke"),
 188:            "record's actual")
 189: 
 190:     # Review P7 finding 2: a number JSON cannot carry (1e400 parses to Infinity) turned into null when evidence was written,
 191:     # so a declared null matched it. The service now refuses such a body (tested over HTTP in world-service.test.ts); this
 192:     # is the checker's own refusal, built on the real negative run: the run file's "neg-effect" action, the record and the
 193:     # evidence all hold an overflowing availableCapacity, so every comparison between them agrees.
 194:     spec18 = load(neg_run)
 195:     spec18["actions"][2]["raw"]["availableCapacity"] = float("inf")
 196:     raw18 = json.dumps(spec18).encode("utf-8")
 197:     rec18 = copy.deepcopy(neg_rec)
 198:     rec18["run_file_sha256"] = hashlib.sha256(raw18).hexdigest()
 199:     rec18["commands_sent"][2]["availableCapacity"] = float("inf")
 200:     ev18 = copy.deepcopy(neg_ev)
 201:     lost = [a for a in ev18["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-effect"]
 202:     assert len(lost) == 1, "control needs the negative run's neg-effect attempt in the evidence"
 203:     lost[0]["input"]["availableCapacity"] = float("inf")
 204:     expect("F18 run file, record and service evidence all hold an overflowing number: rejected",
 205:            chk(write("f18.run.json", None, raw18), write("f18.rec.json", rec18), write("f18.ev.json", ev18), "p4-negative"),
 206:            "number JSON cannot carry exactly")
 207: 
 208:     # Review P8: an integer beyond 2^53. The service reads 1000000000000000100 and 1000000000000000128 as the same number,
 209:     # so a run file declaring one while the client sent the other left no trace. Same construction as F18 with the integer.
 210:     spec19 = load(neg_run)
 211:     spec19["actions"][2]["raw"]["availableCapacity"] = 1000000000000000100
 212:     raw19 = json.dumps(spec19).encode("utf-8")
 213:     rec19 = copy.deepcopy(neg_rec)
 214:     rec19["run_file_sha256"] = hashlib.sha256(raw19).hexdigest()
 215:     rec19["commands_sent"][2]["availableCapacity"] = 1000000000000000100
 216:     ev19 = copy.deepcopy(neg_ev)
 217:     big = [a for a in ev19["attempts"] if isinstance(a.get("input"), dict) and a["input"].get("id") == "neg-effect"]
 218:     assert len(big) == 1, "control needs the negative run's neg-effect attempt in the evidence"
 219:     big[0]["input"]["availableCapacity"] = 1000000000000000100
 220:     expect("F19 run file, record and service evidence all hold an integer beyond 2^53: rejected",
 221:            chk(write("f19.run.json", None, raw19), write("f19.rec.json", rec19), write("f19.ev.json", ev19), "p4-negative"),
 222:            "number JSON cannot carry exactly")
 223: 
 224:     # Review P10 finding 2: the run file WRITES 100.000000000000001, which Python and the Godot client both read as 100.0, so the
 225:     # client sent 100 and the record and the service evidence (untouched, honest) hold 100. Only the file's own text differs.
 226:     spec20 = load(neg_run)
 227:     spec20["actions"][2]["raw"]["availableCapacity"] = "@@"
 228:     raw20 = json.dumps(spec20).replace('"@@"', "100.000000000000001").encode("utf-8")
 229:     rec20 = copy.deepcopy(neg_rec)
 230:     rec20["run_file_sha256"] = hashlib.sha256(raw20).hexdigest()
 231:     expect("F20 run file writes 100.000000000000001 where the client read and sent 100: rejected",
 232:            chk(write("f20.run.json", None, raw20), write("f20.rec.json", rec20), write("f20.ev.json", neg_ev), "p4-negative"),
 233:            "number JSON cannot carry exactly")
 234: 
 235:     # Sweep finding: the checker never read a checkpoint's after_action, so one placed where the run can never reach it passed.
 236:     spec21 = load(smoke_run)
 237:     spec21["checkpoints"][-1]["after_action"] = 99
 238:     raw21 = json.dumps(spec21).encode("utf-8")
 239:     rec21 = copy.deepcopy(smoke_rec)
 240:     rec21["run_file_sha256"] = hashlib.sha256(raw21).hexdigest()
 241:     expect("F21 a checkpoint at an action count the run can never reach: rejected",
 242:            chk(write("f21.run.json", None, raw21), write("f21.rec.json", rec21), write("f21.ev.json", smoke_ev), "p4-smoke"),
 243:            "after_action")
 244: 
 245:     # Sweep finding: a repeated key (every parser keeps the last, a reader that keeps the first would see another command).
 246:     # The repeat holds the same value, so the file means exactly what the real one means: only the repeat is wrong.
 247:     raw22 = json.dumps(load(smoke_run)).replace('"run_id": ', '"run_id": "p4-smoke", "run_id": ', 1).encode("utf-8")
 248:     rec22 = copy.deepcopy(smoke_rec)
 249:     rec22["run_file_sha256"] = hashlib.sha256(raw22).hexdigest()
 250:     expect("F22 run file repeats an object key: rejected",
 251:            chk(write("f22.run.json", None, raw22), write("f22.rec.json", rec22), write("f22.ev.json", smoke_ev), "p4-smoke"),
 252:            "repeats an object key")
 253: 
 254:     print("FORGERY CONTROLS:", "PASS" if ok else "FAIL")
 255:     return 0 if ok else 1
 256: 
 257: 
 258: if __name__ == "__main__":
 259:     sys.exit(main(sys.argv))

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$p='"'tools/check_completion.py'; "'$n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 191ms:
   1: """Completion-record runner check. Rejects any scripted run whose record does not match its run file, or
   2: does not match what the service itself recorded.
   3: 
   4: The client's own "passed" flags are NOT trusted. This checker recomputes every assertion from the
   5: states and responses in the record, and cross-checks the record against independent service evidence
   6: (GET /test/evidence: the service's accepted-command log, its permission-denial audit log, and its state).
   7: 
   8: Rejects when ANY of these hold:
   9:   - the record has an error, is unreadable, or is missing a required field
  10:   - run_id differs, or run_file_sha256 differs from the run file on disk
  11:   - actions_run, len(commands_sent), len(responses) or len(states)-1 differ from the number of actions
  12:   - assertions_run differs from the number of assertions; results do not list the run file's assertions in order
  13:   - any assertion, recomputed here from the recorded states/responses, fails (whatever the record claims)
  14:   - checkpoints_hit is not exactly the run file's checkpoints, in order
  15:   - the run file, the record or the service evidence holds NaN, Infinity, an overflowing number, an integer beyond 2^53,
  16:     or a number written with digits that differ from its value (100.000000000000001 reads as 100.0)
  17:     (JSON cannot carry them exactly: a writer turns the first three into null, and the others merge different values)
  18:   - the run file, the record or the service evidence is unreadable, is not an object, repeats an object key, or nests deeper
  19:     than 32 levels (the checker returns that as a reason, it never raises)
  20:   - a checkpoint's after_action is not a whole number from 0 to the number of actions, or checkpoints_hit is not the run
  21:     file's checkpoints in the order the client records them (by position, then file order)
  22:   - a recorded response has any field other than status, code, reason, replayed (the only ones the service evidences),
  23:     or an assertion reads a response field other than those
  24:   - the client exited non-zero (when the exit code is supplied)
  25:   - no service evidence is supplied (unless --no-service-evidence is passed, for record-only unit checks)
  26:   - with service evidence: the service's state differs from the record's final state; the service's
  27:     accepted-command log differs from [setup commands] + [commands the record says were accepted];
  28:     or the service's denial audit differs from the commands the record says were denied
  29:   - with service evidence, against the service's attempt log (every attempt, accepted or rejected, with the
  30:     state after it), taking EVERY attempt after the baseline (the service's attempt count just before the client
  31:     launched): the first is not the run file's setup control; any other privileged control follows it; the number
  32:     of attempts after setup is not the number of actions; for any action, the command the client says it sent, the command the service received,
  33:     the actor, the response (status, code, reason, replayed) and the state after it differ; a typed action
  34:     (decide, reflect, complete) was not sent as that type, with the id and revision the client's own prior state implies
  35: 
  36: Usage: python tools/check_completion.py <run.json> <record.json> <service-evidence.json> --attempts-before=N [--client-exit=N]
  37:        python tools/check_completion.py <run.json> <record.json> --no-service-evidence   (record-only, not for acceptance)
  38: exit 0 = accepted, 1 = rejected
  39: """
  40: import hashlib
  41: import json
  42: import math
  43: import sys
  44: from decimal import Decimal
  45: 
  46: DEFAULT_ACTOR = "local-test-identity"
  47: TYPED = ("decide", "reflect", "complete")
  48: 
  49: 
  50: MAX_SAFE_INTEGER = 2 ** 53 - 1
  51: 
  52: 
  53: def _non_finite(root):
  54:     """True if a parsed JSON document holds a number the service's evidence cannot return exactly: NaN or an infinite
  55:     number (an overflowing literal such as 1e400 serialises as null), or an integer or whole-number float beyond
  56:     2^53 (two different literals become the same number in the service, so the evidence cannot tell them apart)."""
  57:     pending = [root]
  58:     while pending:
  59:         v = pending.pop()
  60:         if isinstance(v, float) and (not math.isfinite(v) or (v.is_integer() and abs(v) > MAX_SAFE_INTEGER)):
  61:             return True
  62:         if isinstance(v, int) and not isinstance(v, bool) and abs(v) > MAX_SAFE_INTEGER:
  63:             return True
  64:         if isinstance(v, dict):
  65:             pending.extend(v.values())
  66:         elif isinstance(v, list):
  67:             pending.extend(v)
  68:     return False
  69: 
  70: 
  71: def _position(checkpoint, n):
  72:     """The action count after which a checkpoint fires, or None if it is not a whole number from 0 to n."""
  73:     v = checkpoint.get("after_action") if isinstance(checkpoint, dict) else None
  74:     if isinstance(v, bool) or not isinstance(v, (int, float)) or not float(v).is_integer() or not 0 <= v <= n:
  75:         return None
  76:     return int(v)
  77: 
  78: 
  79: NON_FINITE = ("holds a number JSON cannot carry exactly (NaN, Infinity, an overflowing literal, an integer beyond 2^53, "
  80:               "or digits that differ from the value they read as), so the evidence could lose or merge a value")
  81: 
  82: 
  83: MAX_DEPTH = 32  # the service refuses a request nested deeper than this, so no honest file is
  84: 
  85: 
  86: def _depth(root):
  87:     deepest, pending = 0, [(root, 1)]
  88:     while pending:
  89:         v, d = pending.pop()
  90:         if isinstance(v, (dict, list)):
  91:             deepest = max(deepest, d)
  92:             pending.extend((c, d + 1) for c in (v.values() if isinstance(v, dict) else v))
  93:     return deepest
  94: 
  95: 
  96: def _read(text, what):
  97:     """Parse one JSON document the checker will trust. Returns (document, problem): problem is None, or why the file is
  98:     refused. It never raises: the client's JSON reader accepts text Python refuses, and a raised error would abort the
  99:     whole harness run instead of rejecting that file. Refused: unreadable, not an object, a number JSON cannot carry
 100:     exactly (including digits that differ from the value they read as: 100.000000000000001 reads as 100.0, 1e-400 as 0.0),
 101:     an object that repeats a key, and nesting deeper than the service accepts."""
 102:     inexact, repeated = [], []
 103: 
 104:     def parse_float(literal):
 105:         value = float(literal)
 106:         try:
 107:             if not math.isfinite(value) or Decimal(literal) != Decimal(repr(value)):
 108:                 inexact.append(literal)
 109:         except ArithmeticError:  # an exponent too large for Decimal to hold
 110:             inexact.append(literal)
 111:         return value
 112: 
 113:     def pairs(items):
 114:         if len({k for k, _ in items}) != len(items):
 115:             repeated.append(True)
 116:         return dict(items)
 117:     try:
 118:         doc = json.loads(text, parse_float=parse_float, object_pairs_hook=pairs)
 119:     except (ValueError, RecursionError) as e:
 120:         return None, f"{what} unreadable: {e}"
 121:     if not isinstance(doc, dict):
 122:         return None, f"{what} is not an object"
 123:     if inexact or _non_finite(doc):
 124:         return None, f"{what} {NON_FINITE}"
 125:     if repeated:
 126:         return None, f"{what} repeats an object key, so it cannot be read one way"
 127:     if _depth(doc) > MAX_DEPTH:
 128:         return None, f"{what} nests deeper than {MAX_DEPTH} levels"
 129:     return doc, None
 130: 
 131: 
 132: def _norm(x):
 133:     """Canonical form for field-for-field comparison: Godot writes 1 as 1.0, the service writes 1; bool stays distinct from int."""
 134:     if isinstance(x, bool):
 135:         return ("bool", x)
 136:     if isinstance(x, float) and x.is_integer():
 137:         return int(x)
 138:     if isinstance(x, dict):
 139:         return {k: _norm(v) for k, v in x.items()}
 140:     if isinstance(x, list):
 141:         return [_norm(v) for v in x]
 142:     return x
 143: 
 144: 
 145: def _eq(a, b):
 146:     return _norm(a) == _norm(b)
 147: 
 148: # The only response fields the service's attempt log binds (status, code, reason, replayed). A recorded response with
 149: # any other field, or an assertion that reads one, would rest on something the service never evidenced.
 150: RESPONSE_FIELDS = ("status", "code", "reason", "replayed")
 151: 
 152: REQUIRED = ["run_id", "run_file_sha256", "actions_run", "assertions_run", "assertions_passed", "checkpoints_hit",
 153:             "results", "commands_sent", "responses", "states", "final_state"]
 154: 
 155: 
 156: def _dig(state, path):
 157:     cur = state
 158:     for part in path.split("."):
 159:         if not isinstance(cur, dict) or part not in cur:
 160:             return None
 161:         cur = cur[part]
 162:     return cur
 163: 
 164: 
 165: def _same(a, b):
 166:     """Recursive and type-aware: a nested true is not 1, in any object or array. Python's own == would say it is."""
 167:     return _eq(a, b)
 168: 
 169: 
 170: def evaluate(assertion, states, responses, actions_run):
 171:     """Recompute one assertion. Returns (actual, passed)."""
 172:     after = int(assertion.get("after_action", actions_run))
 173:     if "path" in assertion:
 174:         if not 0 <= after < len(states):
 175:             return None, False
 176:         actual = _dig(states[after], str(assertion["path"]))
 177:     elif "response" in assertion:
 178:         if not 1 <= after <= len(responses) or str(assertion["response"]) not in RESPONSE_FIELDS:
 179:             return None, False
 180:         actual = responses[after - 1].get(str(assertion["response"]))
 181:     else:
 182:         return None, False
 183:     return actual, _same(actual, assertion.get("equals"))
 184: 
 185: 
 186: def bind_attempts(spec, rec, ev, attempts_before):
 187:     """Bind the record to the service's own attempt log, field for field. Returns a list of problems.
 188: 
 189:     `attempts_before` is how many attempts the service had logged just before this run's client launched (the
 190:     harness reads it from the evidence route). EVERY attempt after it belongs to this run and must be accounted
 191:     for: the run file's setup control first, then exactly one command attempt per action, and nothing else."""
 192:     problems = []
 193:     attempts = ev.get("attempts")
 194:     if not isinstance(attempts, list) or not all(isinstance(a, dict) for a in attempts):
 195:         return ["service evidence has no attempt log"]
 196:     if [a.get("seq") for a in attempts] != list(range(1, len(attempts) + 1)):
 197:         return ["service attempt log is not a contiguous sequence from 1"]
 198:     if not isinstance(attempts_before, int) or isinstance(attempts_before, bool) or not 0 <= attempts_before <= len(attempts):
 199:         return [f"attempt baseline {attempts_before!r} is not a count between 0 and the {len(attempts)} attempts the service logged"]
 200:     window = attempts[attempts_before:]
 201:     if not window:
 202:         return ["service attempt log has no setup control before the run"]
 203:     setup = window[0]
 204:     want_stage = spec.get("setup", {}).get("goto", "briefing")
 205:     if not (setup.get("control") == "goto" and setup.get("input") == want_stage and setup.get("outcome") == "accepted"):
 206:         problems.append(f"the first attempt after the client launched is not the run file's setup control (an accepted goto {want_stage!r}): "
 207:                         f"{setup.get('kind')!r} {setup.get('control')!r} {setup.get('input')!r} {setup.get('outcome')!r}")
 208:     for a in window[1:]:
 209:         if a.get("kind") == "control":
 210:             problems.append(f"the service logged a privileged control after setup, which the run file does not declare: "
 211:                             f"seq {a.get('seq')} {a.get('control')!r} {a.get('outcome')!r}")
 212:     if not _eq(rec["states"][0], setup.get("state")):
 213:         problems.append("recorded initial state differs from the service state after setup")
 214:     run_attempts = window[1:]
 215:     actions = spec.get("actions", [])
 216:     if len(run_attempts) != len(actions):
 217:         problems.append(f"service logged {len(run_attempts)} command attempts after setup; the run file has {len(actions)} actions")
 218:         return problems
 219:     last_state = run_attempts[-1].get("state") if run_attempts else setup.get("state")
 220:     if not _eq(ev.get("state"), last_state):
 221:         problems.append("service state differs from the state after its last attempt")
 222:     run_id = spec.get("run_id")
 223:     for i, (action, att) in enumerate(zip(actions, run_attempts)):
 224:         label = f"action {i + 1}"
 225:         sent = rec["commands_sent"][i]
 226:         prior = rec["states"][i]
 227:         if not isinstance(rec["responses"][i], dict) or not isinstance(prior, dict):
 228:             problems.append(f"{label}: recorded response or state is not an object")
 229:             continue
 230:         # What this action must have turned into, derived from the run file and the client's own prior state.
 231:         if "raw" in action:
 232:             expected = action["raw"]
 233:         elif action.get("type") in TYPED:
 234:             expected = {"id": f"{run_id}-{i + 1}", "expectedRevision": prior.get("revision"), "type": action["type"]}
 235:             if action["type"] == "decide":
 236:                 expected["choice"] = str(action.get("choice", ""))
 237:         else:
 238:             expected = action
 239:         if not _eq(sent, expected):
 240:             problems.append(f"{label}: the command the record says was sent is not what the run file's action requires")
 241:         if not _eq(att.get("input"), sent):
 242:             problems.append(f"{label}: the service received a different command than the record says was sent")
 243:         who = action.get("actor")
 244:         want_actor = DEFAULT_ACTOR if who is None else (None if who == "" else who)
 245:         if att.get("actor") != want_actor:
 246:             problems.append(f"{label}: the service saw actor {att.get('actor')!r}, the run file requires {want_actor!r}")
 247:         resp = rec["responses"][i]
 248:         seen = {"status": att.get("status"), "code": att.get("code") or "", "reason": att.get("reason") or "",
 249:                 "replayed": att.get("outcome") == "replayed"}
 250:         if not _eq({k: resp.get(k) for k in seen}, seen):
 251:             problems.append(f"{label}: recorded response {json.dumps({k: resp.get(k) for k in seen})} != service {json.dumps(seen)}")
 252:         if not _eq(rec["states"][i + 1], att.get("state")):
 253:             problems.append(f"{label}: recorded state after the action differs from the service's state after that attempt")
 254:     return problems
 255: 
 256: 
 257: def check(*args, **kwargs):
 258:     """_check, except that files whose shape the checker cannot evaluate (a checkpoints list that is a number, an action that
 259:     is not an object) are refused with a reason instead of raising and aborting the whole harness run. Nothing is accepted."""
 260:     try:
 261:         return _check(*args, **kwargs)
 262:     except (KeyError, IndexError, TypeError, AttributeError, ValueError, RecursionError, ArithmeticError) as e:
 263:         return [f"checker could not evaluate the files ({type(e).__name__}: {e}), so nothing is accepted"]
 264: 
 265: 
 266: def _check(run_path, record_path, evidence_path=None, client_exit=None, allow_no_evidence=False, attempts_before=None):
 267:     problems = []
 268:     with open(run_path, "rb") as f:
 269:         raw = f.read()
 270:     try:
 271:         spec, bad = _read(raw.decode("utf-8"), "run file")
 272:     except ValueError as e:  # bytes that are not UTF-8
 273:         return [f"run file unreadable: {e}"]
 274:     if bad:
 275:         return [bad]
 276:     try:
 277:         with open(record_path, encoding="utf-8") as f:
 278:             rec, bad = _read(f.read(), "record")
 279:     except (OSError, ValueError) as e:
 280:         return [f"record unreadable: {e}"]
 281:     if bad:
 282:         return [bad]
 283:     if "error" in rec:
 284:         problems.append(f"run reported error: {rec['error']}")
 285:     for k in REQUIRED:
 286:         if k not in rec:
 287:             problems.append(f"missing field: {k}")
 288:     if problems:
 289:         return problems
 290:     # Recorded, but reported together with every other problem so the reasons are complete.
 291:     exit_problem = [f"client exited {client_exit}"] if client_exit is not None and client_exit != 0 else []
 292: 
 293:     actions = spec.get("actions", [])
 294:     assertions = spec.get("assertions", [])
 295:     n = len(actions)
 296:     cps = spec.get("checkpoints", [])
 297:     positions = [_position(c, n) for c in cps]
 298:     if None in positions:
 299:         problems.append("run file has a checkpoint whose after_action is not a whole number from 0 to the number of actions")
 300:     # The client records hits by position (launch, then after each action), and in file order within one position.
 301:     expected_cps = [cps[i]["name"] for i in sorted(range(len(cps)), key=lambda i: (n + 1 if positions[i] is None else positions[i], i))]
 302: 
 303:     if rec["run_id"] != spec.get("run_id"):
 304:         problems.append(f"run_id {rec['run_id']!r} != {spec.get('run_id')!r}")
 305:     if str(rec["run_file_sha256"]).lower() != hashlib.sha256(raw).hexdigest():
 306:         problems.append("run_file_sha256 does not match the run file on disk")
 307:     if rec["actions_run"] != n:
 308:         problems.append(f"actions_run {rec['actions_run']} != {n} in run file")
 309:     if len(rec["commands_sent"]) != n or len(rec["responses"]) != n or len(rec["states"]) != n + 1:
 310:         problems.append("commands_sent/responses/states lengths do not match the run file's actions")
 311:     if rec["assertions_run"] != len(assertions):
 312:         problems.append(f"assertions_run {rec['assertions_run']} != {len(assertions)} in run file")
 313:     if list(rec["checkpoints_hit"]) != expected_cps:
 314:         problems.append(f"checkpoints_hit {rec['checkpoints_hit']} != required {expected_cps}")
 315:     results = rec["results"]
 316:     if not isinstance(results, list) or not all(isinstance(r, dict) for r in results) \
 317:             or not _eq([r.get("assertion") for r in results], assertions):
 318:         problems.append("results do not list the run file's assertions, in order")
 319:     if problems:
 320:         return problems + exit_problem
 321:     problems.extend(exit_problem)
 322: 
 323:     # Raw actions must have been sent exactly as written.
 324:     for i, action in enumerate(actions):
 325:         if "raw" in action and not _eq(rec["commands_sent"][i], action["raw"]):
 326:             problems.append(f"action {i + 1}: raw command sent differs from the run file")
 327: 
 328:     # A recorded response carries exactly the fields the service evidences, nothing invented.
 329:     for i, a in enumerate(assertions):
 330:         if "response" in a and str(a["response"]) not in RESPONSE_FIELDS:
 331:             problems.append(f"assertion {i + 1} reads response field {a['response']!r}, which the service evidence does not bind "
 332:                             f"(allowed: {list(RESPONSE_FIELDS)})")
 333:     bad_responses = [i + 1 for i, r in enumerate(rec["responses"]) if not isinstance(r, dict) or set(r) != set(RESPONSE_FIELDS)]
 334:     if bad_responses:
 335:         problems.append(f"actions {bad_responses}: recorded response is not exactly the fields the service evidence binds {list(RESPONSE_FIELDS)}")
 336:         return problems
 337: 
 338:     # Recompute every assertion; never trust the record's own pass flags.
 339:     recomputed_pass = 0
 340:     for i, a in enumerate(assertions):
 341:         actual, ok = evaluate(a, rec["states"], rec["responses"], n)
 342:         if ok:
 343:             recomputed_pass += 1
 344:         else:
 345:             problems.append(f"assertion {i + 1} fails on recomputation: {json.dumps(a)} actual={json.dumps(actual)}")
 346:         if not _same(results[i].get("actual"), actual) and not (results[i].get("actual") is None and actual is None):
 347:             problems.append(f"assertion {i + 1}: record's actual {json.dumps(results[i].get('actual'))} != recomputed {json.dumps(actual)}")
 348:     if rec["assertions_passed"] != recomputed_pass:
 349:         problems.append(f"assertions_passed {rec['assertions_passed']} != recomputed {recomputed_pass}")
 350:     if not _eq(rec["states"][-1], rec["final_state"]):
 351:         problems.append("final_state differs from the last recorded state")
 352: 
 353:     if not evidence_path and not allow_no_evidence:
 354:         problems.append("no service evidence supplied: a record is only accepted against the service's own attempt log")
 355:     if evidence_path:
 356:         try:
 357:             with open(evidence_path, encoding="utf-8") as f:
 358:                 ev, bad = _read(f.read(), "service evidence")
 359:         except (OSError, ValueError) as e:
 360:             return problems + [f"service evidence unreadable: {e}"]
 361:         if bad:
 362:             return problems + [bad]
 363:         if not _eq(ev.get("state"), rec["final_state"]):
 364:             problems.append("service state differs from the record's final state")
 365:         accepted = [c for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("status") == 200 and not r.get("replayed")]
 366:         denied_ids = [c.get("id") if isinstance(c, dict) else None
 367:                       for c, r in zip(rec["commands_sent"], rec["responses"]) if r.get("code") == "permission-denied"]
 368:         events = ev.get("events", [])
 369:         # Setup events are the leading ones (the goto control replays commands with goto- ids); the rest are this run's own.
 370:         split = len(events) - len(accepted)
 371:         setup = events[:split] if split >= 0 else []
 372:         if split < 0 or not all(isinstance(e, dict) and str(e.get("id", "")).startswith("goto-") for e in setup) \
 373:                 or not _eq(events[split:], accepted):
 374:             problems.append("service accepted-command log differs from setup + commands the record says were accepted")
 375:         # Each recorded state must carry exactly the history the service logged up to that point.
 376:         count = len(setup)
 377:         for i, state in enumerate(rec["states"]):
 378:             if i > 0:
 379:                 r = rec["responses"][i - 1]
 380:                 if r.get("status") == 200 and not r.get("replayed"):
 381:                     count += 1
 382:             if not isinstance(state, dict) or not _eq(state.get("history"), events[:count]):
 383:                 problems.append(f"recorded state {i} history does not match the service log at that point")
 384:                 break
 385:         # The audit log is append-only across runs, so this run's denials must be its most recent entries.
 386:         audit_ids = [a.get("commandId") for a in ev.get("audit", [])]
 387:         if len(denied_ids) > len(audit_ids):
 388:             problems.append("record claims more permission denials than the service audited")
 389:         elif denied_ids and audit_ids[-len(denied_ids):] != denied_ids:
 390:             problems.append("service denial audit does not match the commands the record says were denied")
 391:         if attempts_before is None:
 392:             problems.append("no attempt baseline supplied: the checker cannot tell which service attempts belong to this run")
 393:         else:
 394:             problems.extend(bind_attempts(spec, rec, ev, attempts_before))
 395:     return problems
 396: 
 397: 
 398: def main(argv):
 399:     flags = [a for a in argv[1:] if a.startswith("--")]
 400:     args = [a for a in argv[1:] if not a.startswith("--")]
 401:     client_exit = None
 402:     attempts_before = None
 403:     for a in flags:
 404:         if a.startswith("--client-exit="):
 405:             client_exit = int(a.split("=", 1)[1])
 406:         if a.startswith("--attempts-before="):
 407:             attempts_before = int(a.split("=", 1)[1])
 408:     no_evidence = "--no-service-evidence" in flags
 409:     if len(args) not in (2, 3) or (len(args) == 3 and no_evidence):
 410:         print(__doc__)
 411:         return 2
 412:     problems = check(args[0], args[1], args[2] if len(args) == 3 else None, client_exit, allow_no_evidence=no_evidence,
 413:                      attempts_before=attempts_before)
 414:     if problems:
 415:         print("REJECTED")
 416:         for p in problems:
 417:             print(" -", p)
 418:         return 1
 419:     print("ACCEPTED")
 420:     return 0
 421: 
 422: 
 423: if __name__ == "__main__":
 424:     sys.exit(main(sys.argv))

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'client/debug/run_executor.gd','client/core/http_json.gd','client/core/service_client.gd','client/harness/runs/p4-negative.json','client/harness/runs/p4-smoke.json'); foreach ("'$p in $paths) { Write-Output "FILE $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$p='"'tools/test_check_completion.py'; "'$n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ }; rg -n '"'"'^#|''^[0-9]+'"\\.|BLOCKING|NOTE|VERDICT' receipts/roundP10-codex.md" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'receipts/phase4/phase4-check.txt','receipts/phase4/phase4-check.json','receipts/phase4/run-harness.json'); foreach ("'$p in $paths) { Write-Output "FILE $p"; Get-Content -LiteralPath $p }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 265ms:
FILE client/debug/run_executor.gd
   1: extends Node
   2: ## Scripted run executor. DEBUG HARNESS BUILDS ONLY (lives under res://debug/).
   3: ## Reads a run file, prepares the isolated test service, sends each action as an ORDINARY command
   4: ## (the service applies every rule), evaluates assertions against the state the service returns,
   5: ## and writes a completion record. tools/check_completion.py then rejects any record whose counts,
   6: ## checkpoints or file hash do not match the run file.
   7: ##
   8: ## Run file shape (JSON):
   9: ## {"run_id": "...", "setup": {"goto": "briefing"},
  10: ##  "actions": [{"type": "decide", "choice": "seek-support"} | {"type": "reflect"} | {"type": "complete"}
  11: ##              | {"raw": {...}}   (send exactly this payload, for negative tests)
  12: ##              optional "actor": "<id>" sends as another identity; "" sends none (negative tests)],
  13: ##  "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"}
  14: ##                 | {"after_action": 1, "response": "status", "equals": 409}],
  15: ##  "checkpoints": [{"name": "after-decide", "after_action": 1}]}
  16: 
  17: var _record := {}
  18: 
  19: 
  20: func run(run_file: String, record_path: String) -> void:
  21: 	var exit_code := await _run(run_file, record_path)
  22: 	get_tree().quit(exit_code)
  23: 
  24: 
  25: func _run(run_file: String, record_path: String) -> int:
  26: 	var text := FileAccess.get_file_as_string(run_file)
  27: 	var spec: Variant = JSON.parse_string(text)
  28: 	if typeof(spec) != TYPE_DICTIONARY:
  29: 		return _fail(record_path, "run file is not a JSON object")
  30: 	var console: Node = get_node_or_null("/root/DebugConsole")
  31: 	if console == null:
  32: 		await get_tree().process_frame
  33: 		console = get_node_or_null("/root/DebugConsole")
  34: 	if console == null:
  35: 		return _fail(record_path, "DebugConsole not present")
  36: 	if not await console.is_test_service():
  37: 		return _fail(record_path, "service is not the isolated test service")
  38: 
  39: 	var client := RWServiceClient.new(console.test_service_url)
  40: 	add_child(client)
  41: 	var setup: Dictionary = spec.get("setup", {})
  42: 	var prep: Dictionary = await console.goto_stage(String(setup.get("goto", "briefing")))
  43: 	if not prep.ok:
  44: 		return _fail(record_path, "setup failed: %s" % JSON.stringify(prep.body))
  45: 	await client.refresh()
  46: 
  47: 	var actions: Array = spec.get("actions", [])
  48: 	var assertions: Array = spec.get("assertions", [])
  49: 	var checkpoints: Array = spec.get("checkpoints", [])
  50: 	var responses: Array = []
  51: 	var commands_sent: Array = []
  52: 	var states: Array = [client.state.duplicate(true)]
  53: 	var checkpoints_hit: Array = []
  54: 	var actions_run := 0
  55: 	var run_id := String(spec.get("run_id", "run"))
  56: 
  57: 	_hit_checkpoints(checkpoints, 0, checkpoints_hit)
  58: 	for i in actions.size():
  59: 		var action: Dictionary = actions[i]
  60: 		var command: Dictionary
  61: 		if action.has("raw"):
  62: 			command = action.raw
  63: 		else:
  64: 			var id := "%s-%d" % [run_id, i + 1]
  65: 			match String(action.get("type", "")):
  66: 				RWTypes.COMMANDTYPE_DECIDE:
  67: 					command = RWTypes.decide(id, client.revision(), String(action.get("choice", "")))
  68: 				RWTypes.COMMANDTYPE_REFLECT:
  69: 					command = RWTypes.reflect(id, client.revision())
  70: 				RWTypes.COMMANDTYPE_COMPLETE:
  71: 					command = RWTypes.complete(id, client.revision())
  72: 				_:
  73: 					command = action
  74: 		var response: Dictionary = await client.send(command, action.get("actor", null))
  75: 		var body: Variant = response.body
  76: 		var is_dict := typeof(body) == TYPE_DICTIONARY
  77: 		commands_sent.append(command)
  78: 		responses.append({
  79: 			"status": response.status,
  80: 			"code": String(body.get("code", "")) if is_dict else "",
  81: 			"reason": String(body.get("reason", "")) if is_dict else "",
  82: 			"replayed": bool(body.get("replayed", false)) if is_dict else false,
  83: 		})
  84: 		await client.refresh()
  85: 		states.append(client.state.duplicate(true))
  86: 		actions_run += 1
  87: 		_hit_checkpoints(checkpoints, actions_run, checkpoints_hit)
  88: 
  89: 	var assertions_run := 0
  90: 	var assertions_passed := 0
  91: 	var results: Array = []
  92: 	for a in assertions:
  93: 		assertions_run += 1
  94: 		var after := int(a.get("after_action", actions_run))
  95: 		var actual: Variant = null
  96: 		if a.has("path"):
  97: 			actual = _dig(states[clampi(after, 0, states.size() - 1)], String(a.path))
  98: 		elif a.has("response") and after >= 1 and after <= responses.size():
  99: 			actual = responses[after - 1].get(String(a.response))
 100: 		var passed := _same(actual, a.get("equals"))
 101: 		if passed:
 102: 			assertions_passed += 1
 103: 		results.append({"assertion": a, "actual": actual, "passed": passed})
 104: 
 105: 	_record = {
 106: 		"run_id": run_id,
 107: 		"run_file_sha256": FileAccess.get_sha256(run_file),
 108: 		"actions_run": actions_run,
 109: 		"assertions_run": assertions_run,
 110: 		"assertions_passed": assertions_passed,
 111: 		"checkpoints_hit": checkpoints_hit,
 112: 		"results": results,
 113: 		"commands_sent": commands_sent,
 114: 		"responses": responses,
 115: 		"states": states,
 116: 		"final_state": client.state,
 117: 		"godot_version": Engine.get_version_info().string,
 118: 		"debug_build": OS.is_debug_build(),
 119: 	}
 120: 	_write(record_path)
 121: 	return 0 if assertions_passed == assertions_run else 1
 122: 
 123: 
 124: func _hit_checkpoints(checkpoints: Array, after: int, hit: Array) -> void:
 125: 	for c in checkpoints:
 126: 		if int(c.get("after_action", -1)) == after:
 127: 			hit.append(String(c.get("name", "")))
 128: 
 129: 
 130: func _dig(state: Variant, path: String) -> Variant:
 131: 	var cur: Variant = state
 132: 	for part in path.split("."):
 133: 		if typeof(cur) != TYPE_DICTIONARY or not (cur as Dictionary).has(part):
 134: 			return null
 135: 		cur = cur[part]
 136: 	return cur
 137: 
 138: 
 139: func _same(a: Variant, b: Variant) -> bool:
 140: 	if (typeof(a) == TYPE_INT or typeof(a) == TYPE_FLOAT) and (typeof(b) == TYPE_INT or typeof(b) == TYPE_FLOAT):
 141: 		return float(a) == float(b)
 142: 	return typeof(a) == typeof(b) and a == b
 143: 
 144: 
 145: func _fail(record_path: String, reason: String) -> int:
 146: 	_record = {"error": reason, "actions_run": 0, "assertions_run": 0, "assertions_passed": 0, "checkpoints_hit": []}
 147: 	_write(record_path)
 148: 	push_error(reason)
 149: 	return 2
 150: 
 151: 
 152: func _write(record_path: String) -> void:
 153: 	if record_path == "":
 154: 		print(JSON.stringify(_record))
 155: 		return
 156: 	var f := FileAccess.open(record_path, FileAccess.WRITE)
 157: 	f.store_string(JSON.stringify(_record, "  "))
 158: 	f.close()
FILE client/core/http_json.gd
   1: class_name RWHttp
   2: extends RefCounted
   3: ## Minimal JSON-over-HTTP helper. Returns {"status": int, "body": Variant, "ok": bool}.
   4: ## status 0 means the request could not be made or completed.
   5: 
   6: 
   7: static func request(owner: Node, method: HTTPClient.Method, url: String, body: Variant = null,
   8: 		extra_headers: PackedStringArray = PackedStringArray()) -> Dictionary:
   9: 	var http := HTTPRequest.new()
  10: 	http.timeout = 10.0
  11: 	owner.add_child(http)
  12: 	var headers := PackedStringArray(["content-type: application/json", "accept: application/json"])
  13: 	headers.append_array(extra_headers)
  14: 	var data := "" if body == null else JSON.stringify(body)
  15: 	var err := http.request(url, headers, method, data)
  16: 	if err != OK:
  17: 		http.queue_free()
  18: 		return {"status": 0, "body": null, "ok": false, "error": err}
  19: 	var res: Array = await http.request_completed
  20: 	http.queue_free()
  21: 	if int(res[0]) != HTTPRequest.RESULT_SUCCESS:
  22: 		return {"status": 0, "body": null, "ok": false, "error": int(res[0])}
  23: 	var text := (res[3] as PackedByteArray).get_string_from_utf8()
  24: 	var parsed: Variant = JSON.parse_string(text) if text != "" else null
  25: 	return {"status": int(res[1]), "body": parsed, "ok": int(res[1]) >= 200 and int(res[1]) < 300}
  26: 
  27: 
  28: static func get_json(owner: Node, url: String) -> Dictionary:
  29: 	return await request(owner, HTTPClient.METHOD_GET, url)
  30: 
  31: 
  32: static func post_json(owner: Node, url: String, body: Variant) -> Dictionary:
  33: 	return await request(owner, HTTPClient.METHOD_POST, url, body)
FILE client/core/service_client.gd
   1: class_name RWServiceClient
   2: extends Node
   3: ## Talks to the world service. Sends commands; reads state. Never computes or stores a rule outcome.
   4: ## The displayed state is always the last state the service returned.
   5: 
   6: signal state_changed(state: Dictionary)
   7: 
   8: var base_url := "http://127.0.0.1:8787"
   9: var state: Dictionary = {}
  10: 
  11: 
  12: func _init(url: String = "") -> void:
  13: 	if url != "":
  14: 		base_url = url
  15: 
  16: 
  17: func refresh() -> Dictionary:
  18: 	var r: Dictionary = await RWHttp.get_json(self, base_url + "/world")
  19: 	if r.ok and typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
  20: 		_accept(r.body.state)
  21: 	return r
  22: 
  23: 
  24: ## Acting identity sent with every command. The service decides whether it may act; the client does not.
  25: var actor := RWTypes.LOCAL_TEST_IDENTITY_ID
  26: 
  27: 
  28: ## Sends one command built with RWTypes. Returns the service response unchanged.
  29: ## `as_actor` overrides the identity for one call (negative tests only); "" sends no identity at all.
  30: func send(command: Dictionary, as_actor: Variant = null) -> Dictionary:
  31: 	var who: String = actor if as_actor == null else String(as_actor)
  32: 	var headers := PackedStringArray()
  33: 	if who != "":
  34: 		headers.append("%s: %s" % [RWTypes.ACTOR_HEADER, who])
  35: 	var r: Dictionary = await RWHttp.request(self, HTTPClient.METHOD_POST, base_url + "/command", command, headers)
  36: 	if typeof(r.body) == TYPE_DICTIONARY and RWTypes.is_world_state(r.body.get("state")):
  37: 		_accept(r.body.state)
  38: 	return r
  39: 
  40: 
  41: func health() -> Dictionary:
  42: 	return await RWHttp.get_json(self, base_url + "/health")
  43: 
  44: 
  45: func revision() -> int:
  46: 	return int(state.get("revision", 0))
  47: 
  48: 
  49: func _accept(next: Dictionary) -> void:
  50: 	state = next
  51: 	state_changed.emit(state)
FILE client/harness/runs/p4-negative.json
   1: {
   2:   "run_id": "p4-negative",
   3:   "purpose": "Phase 4 negative tests: normal commands sent from the client are still checked by the service (permission, shape, stage, revision, id).",
   4:   "setup": {"goto": "briefing"},
   5:   "actions": [
   6:     {"raw": {"id": "neg-actor", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}, "actor": "unknown-person"},
   7:     {"raw": {"id": "neg-noactor", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}, "actor": ""},
   8:     {"raw": {"id": "neg-effect", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "availableCapacity": 100}},
   9:     {"raw": {"id": "neg-stage", "expectedRevision": 0, "type": "complete"}},
  10:     {"raw": {"id": "neg-state", "expectedRevision": 0, "type": "decide", "choice": "seek-support", "state": {"stage": "complete"}}},
  11:     {"type": "decide", "choice": "rush-response"},
  12:     {"raw": {"id": "neg-stale", "expectedRevision": 0, "type": "reflect"}},
  13:     {"raw": {"id": "p4-negative-6", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}}
  14:   ],
  15:   "assertions": [
  16:     {"after_action": 1, "response": "status", "equals": 403},
  17:     {"after_action": 1, "response": "code", "equals": "permission-denied"},
  18:     {"after_action": 1, "response": "reason", "equals": "unknown-actor"},
  19:     {"after_action": 2, "response": "status", "equals": 403},
  20:     {"after_action": 2, "path": "revision", "equals": 0},
  21:     {"after_action": 3, "response": "status", "equals": 400},
  22:     {"after_action": 3, "response": "code", "equals": "invalid-command"},
  23:     {"after_action": 3, "path": "revision", "equals": 0},
  24:     {"after_action": 4, "response": "code", "equals": "invalid-stage"},
  25:     {"after_action": 5, "response": "code", "equals": "invalid-command"},
  26:     {"after_action": 5, "path": "stage", "equals": "briefing"},
  27:     {"after_action": 6, "path": "warehouse.availableCapacity", "equals": 20},
  28:     {"after_action": 6, "path": "consequence.kind", "equals": "work-stopped"},
  29:     {"after_action": 7, "response": "status", "equals": 409},
  30:     {"after_action": 7, "response": "code", "equals": "stale-revision"},
  31:     {"after_action": 8, "response": "code", "equals": "id-conflict"},
  32:     {"after_action": 8, "path": "revision", "equals": 1}
  33:   ],
  34:   "checkpoints": [
  35:     {"name": "start", "after_action": 0},
  36:     {"name": "end", "after_action": 8}
  37:   ]
  38: }
FILE client/harness/runs/p4-smoke.json
   1: {
   2:   "run_id": "p4-smoke",
   3:   "purpose": "Phase 4 harness self-test: ordinary commands through the isolated test service, happy path.",
   4:   "setup": {"goto": "briefing"},
   5:   "actions": [
   6:     {"type": "decide", "choice": "seek-support"},
   7:     {"type": "reflect"},
   8:     {"type": "complete"}
   9:   ],
  10:   "assertions": [
  11:     {"after_action": 0, "path": "stage", "equals": "briefing"},
  12:     {"after_action": 1, "response": "status", "equals": 200},
  13:     {"after_action": 1, "path": "stage", "equals": "consequence"},
  14:     {"after_action": 1, "path": "warehouse.availableCapacity", "equals": 60},
  15:     {"after_action": 1, "path": "consequence.kind", "equals": "support-requested"},
  16:     {"after_action": 2, "path": "progression.reflections", "equals": 1},
  17:     {"after_action": 3, "path": "stage", "equals": "complete"},
  18:     {"after_action": 3, "path": "revision", "equals": 3},
  19:     {"after_action": 3, "path": "professionalEvidence", "equals": "not-assessed"},
  20:     {"after_action": 3, "path": "source", "equals": "simulation"}
  21:   ],
  22:   "checkpoints": [
  23:     {"name": "start", "after_action": 0},
  24:     {"name": "after-decide", "after_action": 1},
  25:     {"name": "end", "after_action": 3}
  26:   ]
  27: }

 succeeded in 256ms:
   1: """Tests for tools/check_completion.py. A consistent record is accepted; every kind of inconsistency
   2: the checker can detect is rejected, including the review-P1 case (pass flags flipped on a failed run)."""
   3: import copy
   4: import hashlib
   5: import json
   6: import os
   7: import sys
   8: import tempfile
   9: import unittest
  10: 
  11: sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
  12: import check_completion as cc  # noqa: E402
  13: 
  14: SPEC = {
  15:     "run_id": "t1",
  16:     "actions": [{"type": "decide", "choice": "seek-support"}, {"raw": {"id": "x", "expectedRevision": 0, "type": "reflect"}, "actor": "intruder"}],
  17:     "assertions": [{"after_action": 1, "path": "stage", "equals": "consequence"},
  18:                    {"after_action": 2, "response": "code", "equals": "permission-denied"},
  19:                    {"after_action": 2, "path": "revision", "equals": 1}],
  20:     "checkpoints": [{"name": "start", "after_action": 0}, {"name": "end", "after_action": 2}],
  21: }
  22: DECIDE = {"id": "t1-1", "expectedRevision": 0, "type": "decide", "choice": "seek-support"}
  23: RAW = {"id": "x", "expectedRevision": 0, "type": "reflect"}
  24: S0 = {"stage": "briefing", "revision": 0, "history": []}
  25: S1 = {"stage": "consequence", "revision": 1, "history": [DECIDE]}
  26: 
  27: 
  28: class CheckCompletionTests(unittest.TestCase):
  29:     def setUp(self):
  30:         self.dir = tempfile.mkdtemp()
  31:         self.run = os.path.join(self.dir, "run.json")
  32:         raw = json.dumps(SPEC).encode("utf-8")
  33:         with open(self.run, "wb") as f:
  34:             f.write(raw)
  35:         self.good = {
  36:             "run_id": "t1", "run_file_sha256": hashlib.sha256(raw).hexdigest(), "actions_run": 2,
  37:             "assertions_run": 3, "assertions_passed": 3, "checkpoints_hit": ["start", "end"],
  38:             "results": [{"assertion": SPEC["assertions"][0], "actual": "consequence", "passed": True},
  39:                         {"assertion": SPEC["assertions"][1], "actual": "permission-denied", "passed": True},
  40:                         {"assertion": SPEC["assertions"][2], "actual": 1, "passed": True}],
  41:             "commands_sent": [DECIDE, RAW],
  42:             "responses": [{"status": 200, "code": "", "reason": "", "replayed": False},
  43:                           {"status": 403, "code": "permission-denied", "reason": "unknown-actor", "replayed": False}],
  44:             "states": [S0, S1, S1], "final_state": S1,
  45:         }
  46:         self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1,
  47:                          "attempts": [
  48:                              {"seq": 1, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
  49:                               "code": None, "reason": None, "status": 200, "state": S0},
  50:                              {"seq": 2, "kind": "command", "actor": "local-test-identity", "input": DECIDE, "control": None, "outcome": "accepted",
  51:                               "code": None, "reason": None, "status": 200, "state": S1},
  52:                              {"seq": 3, "kind": "command", "actor": "intruder", "input": RAW, "control": None, "outcome": "rejected",
  53:                               "code": "permission-denied", "reason": "unknown-actor", "status": 403, "state": S1}]}
  54: 
  55:     def write(self, obj, name="rec.json"):
  56:         p = os.path.join(self.dir, name)
  57:         with open(p, "w", encoding="utf-8") as f:
  58:             json.dump(obj, f)
  59:         return p
  60: 
  61:     def problems(self, mutate=None, ev_mutate=None, exit_code=0, before=0):
  62:         rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
  63:         if mutate:
  64:             mutate(rec)
  65:         if ev_mutate:
  66:             ev_mutate(ev)
  67:         return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code, attempts_before=before)
  68: 
  69:     def test_consistent_record_accepted(self):
  70:         self.assertEqual(self.problems(), [])
  71: 
  72:     def test_review_p1_case_flipped_pass_flags_rejected(self):
  73:         def flip(r):  # a failed run whose flags say passed to "passed"
  74:             r["states"][1] = dict(S1, stage="briefing")
  75:             r["results"][0].update(actual="briefing", passed=True)
  76:         self.assertTrue(self.problems(flip))
  77: 
  78:     def test_stripped_details_rejected(self):
  79:         for key in ("results", "commands_sent", "responses", "states", "final_state"):
  80:             self.assertTrue(self.problems(lambda r, k=key: r.pop(k)), key)
  81:         self.assertTrue(self.problems(lambda r: r.update(results=[{"passed": True}] * 3)))
  82: 
  83:     def test_counts_and_checkpoints(self):
  84:         self.assertTrue(self.problems(lambda r: r.update(actions_run=1)))
  85:         self.assertTrue(self.problems(lambda r: r.update(assertions_passed=2)))
  86:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["end", "start"])))
  87:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["start"])))
  88:         self.assertTrue(self.problems(lambda r: r["states"].pop()))
  89: 
  90:     def with_run_file(self, **changes):
  91:         """Write the run file with some SPEC keys changed; return (spec, its sha256)."""
  92:         spec = dict(SPEC, **changes)
  93:         raw = json.dumps(spec).encode("utf-8")
  94:         with open(self.run, "wb") as f:
  95:             f.write(raw)
  96:         return spec, hashlib.sha256(raw).hexdigest()
  97: 
  98:     def test_checkpoint_positions_must_be_reachable_and_hits_follow_position_order(self):
  99:         # Sweep finding: the checker never read after_action. A position the run can never reach is refused; so is a bool or fraction.
 100:         for after in (99, -5, 3, 0.5, "x", True):
 101:             _, sha = self.with_run_file(checkpoints=[{"name": "start", "after_action": 0}, {"name": "end", "after_action": after}])
 102:             rec = dict(copy.deepcopy(self.good), run_file_sha256=sha)
 103:             found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
 104:             self.assertTrue(any("checkpoint" in p and "after_action" in p for p in found), (after, found))
 105:         # The client records hits by position, then file order, so a run file listing them out of order has that expected order.
 106:         for after, hits, accepted in ((2.0, ["start", "end"], True), (2, ["end", "start"], False)):
 107:             _, sha = self.with_run_file(checkpoints=[{"name": "end", "after_action": after}, {"name": "start", "after_action": 0}])
 108:             rec = dict(copy.deepcopy(self.good), run_file_sha256=sha, checkpoints_hit=hits)
 109:             found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
 110:             self.assertEqual(found == [], accepted, (after, hits, found))
 111: 
 112:     def test_a_run_whose_own_command_ids_start_with_goto_is_accepted_but_a_forged_leading_event_is_not(self):
 113:         # Sweep finding: every event with a goto- id was taken as setup, so a run's own goto-... ids were counted twice.
 114:         _, sha = self.with_run_file(run_id="goto-t1")
 115: 
 116:         def rename(obj):
 117:             return json.loads(json.dumps(obj).replace('"t1-1"', '"goto-t1-1"'))
 118:         rec, ev = rename(self.good), rename(self.evidence)
 119:         rec.update(run_id="goto-t1", run_file_sha256=sha)
 120:         self.assertEqual(cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0), [])
 121:         ev["events"].insert(0, {"id": "forged"})
 122:         found = cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0)
 123:         self.assertTrue(any("accepted-command log differs" in p for p in found), found)
 124: 
 125:     def test_record_for_a_different_or_edited_file(self):
 126:         self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
 127:         self.assertTrue(self.problems(lambda r: r.update(run_id="other")))
 128: 
 129:     def test_raw_command_must_be_sent_exactly(self):
 130:         self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))
 131: 
 132:     def test_client_exit_and_error(self):
 133:         self.assertTrue(self.problems(exit_code=1))
 134:         self.assertTrue(self.problems(lambda r: r.update(error="boom")))
 135: 
 136:     def test_record_must_match_service_evidence(self):
 137:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
 138:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
 139:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
 140:         self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
 141:         self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))
 142: 
 143:     # ---- binding to the service's attempt log (review P3 findings 8-10) ----
 144: 
 145:     def rejected_for(self, text, mutate=None, ev_mutate=None, before=0):
 146:         found = self.problems(mutate, ev_mutate, before=before)
 147:         self.assertTrue(any(text in p for p in found), f"expected a problem containing {text!r}, got {found}")
 148: 
 149:     def test_numbers_written_as_floats_are_the_same_numbers(self):
 150:         def floats(r):
 151:             r["states"][1] = dict(S1, revision=1.0)
 152:             r["states"][2] = dict(S1, revision=1.0)
 153:             r["final_state"] = dict(S1, revision=1.0)
 154:             r["commands_sent"][0] = dict(DECIDE, expectedRevision=0.0)
 155:         self.assertEqual(self.problems(floats, lambda e: e.update(state=dict(S1, revision=1.0))), [])
 156: 
 157:     def test_no_service_evidence_is_not_accepted_unless_explicitly_record_only(self):
 158:         self.assertTrue(any("no service evidence" in p for p in cc.check(self.run, self.write(self.good))))
 159:         self.assertEqual(cc.check(self.run, self.write(self.good), allow_no_evidence=True), [])
 160: 
 161:     def test_attempt_log_missing_or_not_contiguous(self):
 162:         self.rejected_for("no attempt log", ev_mutate=lambda e: e.pop("attempts"))
 163:         self.rejected_for("contiguous", ev_mutate=lambda e: e["attempts"][2].update(seq=9))
 164: 
 165:     def test_rejected_attempt_missing_from_the_service_log(self):
 166:         # The client says it sent two commands; the service logged only one after setup.
 167:         self.rejected_for("1 command attempts after setup", ev_mutate=lambda e: e["attempts"].pop())
 168: 
 169:     def test_extra_attempt_the_record_does_not_mention(self):
 170:         extra = {"seq": 4, "kind": "command", "actor": "local-test-identity", "input": {"id": "z"}, "control": None, "outcome": "rejected",
 171:                  "code": "invalid-command", "reason": None, "status": 400, "state": S1}
 172:         self.rejected_for("3 command attempts after setup", ev_mutate=lambda e: e["attempts"].append(extra))
 173: 
 174:     def test_typed_action_must_be_the_typed_command_the_run_file_asks_for(self):
 175:         def forge(choice=None, cid=None, rev=None, kind=None):
 176:             command = dict(DECIDE)
 177:             if choice: command["choice"] = choice
 178:             if cid: command["id"] = cid
 179:             if rev is not None: command["expectedRevision"] = rev
 180:             if kind: command["type"] = kind
 181:             def rec(r): r["commands_sent"][0] = command
 182:             def ev(e): e["attempts"][1]["input"] = command  # service saw the same forged command: only the run file can catch it
 183:             return rec, ev
 184:         for kwargs in ({"choice": "rush-response"}, {"cid": "t1-9"}, {"rev": 4}, {"kind": "reflect"}):
 185:             rec, ev = forge(**kwargs)
 186:             self.rejected_for("not what the run file's action requires", rec, ev)
 187: 
 188:     def test_service_must_have_received_what_the_record_says_was_sent(self):
 189:         self.rejected_for("received a different command", ev_mutate=lambda e: e["attempts"][1].update(input=dict(DECIDE, choice="rush-response")))
 190: 
 191:     def test_actor_must_match_the_run_file(self):
 192:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][1].update(actor="intruder"))
 193:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][2].update(actor=None))
 194: 
 195:     def test_response_must_match_the_service(self):
 196:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(status=409))
 197:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(reason="missing-role"))
 198:         self.rejected_for("recorded response", lambda r: r["responses"][0].update(replayed=True))
 199: 
 200:     def test_every_intermediate_state_must_match_the_service(self):
 201:         # Not in the history, so only the attempt binding can catch it.
 202:         self.rejected_for("state after the action", lambda r: r["states"].__setitem__(1, dict(S1, warehouse={"availableCapacity": 99})))
 203:         self.rejected_for("initial state", lambda r: r["states"].__setitem__(0, dict(S0, warehouse={"availableCapacity": 99})))
 204:         self.rejected_for("state after its last attempt", ev_mutate=lambda e: e.update(state=dict(S1, revision=7)))
 205: 
 206:     def test_setup_must_be_the_run_files_setup(self):
 207:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(input="complete"))
 208:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(outcome="rejected"))
 209:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(control="reset"))
 210: 
 211:     # ---- every attempt after the launch baseline is accounted for (review P4 finding 2) ----
 212: 
 213:     @staticmethod
 214:     def renumber(attempts):
 215:         for i, a in enumerate(attempts):
 216:             a["seq"] = i + 1
 217: 
 218:     def hidden_reflect(self):
 219:         return {"seq": 0, "kind": "command", "actor": "local-test-identity", "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"},
 220:                 "control": None, "outcome": "rejected", "code": "stage-conflict", "reason": None, "status": 409, "state": S0}
 221: 
 222:     def goto(self, outcome="accepted"):
 223:         return {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": outcome,
 224:                 "code": None, "reason": None, "status": 200, "state": S0}
 225: 
 226:     def test_the_review_p4_sequence_goto_hidden_reflect_goto_actions_is_rejected(self):
 227:         def forge(e):
 228:             a = e["attempts"]
 229:             e["attempts"] = [a[0], self.hidden_reflect(), self.goto(), a[1], a[2]]
 230:             self.renumber(e["attempts"])
 231:         found = self.problems(ev_mutate=forge)
 232:         self.assertTrue(any("privileged control after setup" in p for p in found), found)
 233:         self.assertTrue(any("4 command attempts after setup" in p for p in found), found)
 234: 
 235:     def test_a_stray_attempt_between_launch_and_setup_is_rejected(self):
 236:         def forge(e):
 237:             e["attempts"] = [self.hidden_reflect()] + e["attempts"]
 238:             self.renumber(e["attempts"])
 239:         self.rejected_for("first attempt after the client launched", ev_mutate=forge)
 240: 
 241:     def test_a_logged_transport_reject_of_a_control_after_setup_is_rejected(self):
 242:         def forge(e):
 243:             reject = dict(self.goto("rejected"), input=None, status=400, code="invalid-command")
 244:             e["attempts"].insert(1, reject)
 245:             self.renumber(e["attempts"])
 246:         self.rejected_for("privileged control after setup", ev_mutate=forge)
 247: 
 248:     def test_attempts_from_earlier_runs_before_the_baseline_are_not_this_runs(self):
 249:         def prepend(e):
 250:             e["attempts"] = [self.goto(), self.hidden_reflect(), self.goto()] + e["attempts"]
 251:             self.renumber(e["attempts"])
 252:         self.assertEqual(self.problems(ev_mutate=prepend, before=3), [])
 253:         self.rejected_for("privileged control after setup", ev_mutate=prepend, before=2)
 254: 
 255:     def test_a_baseline_is_required_and_must_fit_the_log(self):
 256:         rec, ev = self.write(self.good), self.write(self.evidence, "ev.json")
 257:         self.assertTrue(any("no attempt baseline" in p for p in cc.check(self.run, rec, ev)))
 258:         self.rejected_for("attempt baseline", before=9)
 259:         self.rejected_for("attempt baseline", before=-1)
 260:         self.rejected_for("no setup control", before=3)
 261: 
 262:     # ---- responses and assertions rest only on fields the service evidences (review P5 finding 3) ----
 263: 
 264:     def test_a_recorded_response_must_be_exactly_the_fields_the_service_binds(self):
 265:         self.rejected_for("not exactly the fields", lambda r: r["responses"][0].update(state={"stage": "invented-stage"}))
 266:         self.rejected_for("not exactly the fields", lambda r: r["responses"][0].pop("reason"))
 267:         self.rejected_for("not exactly the fields", lambda r: r["responses"].__setitem__(0, "x"))
 268: 
 269:     def forged_spec(self, inject):
 270:         spec = copy.deepcopy(SPEC)
 271:         spec["assertions"].append({"after_action": 1, "response": "state", "equals": {"stage": "invented-stage"}})
 272:         raw = json.dumps(spec).encode("utf-8")
 273:         with open(self.run, "wb") as f:
 274:             f.write(raw)
 275: 
 276:         def forge(r):
 277:             r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
 278:             r["assertions_run"] = r["assertions_passed"] = 4
 279:             if inject:
 280:                 r["responses"][0]["state"] = {"stage": "invented-stage"}
 281:             r["results"].append({"assertion": spec["assertions"][3], "actual": {"stage": "invented-stage"} if inject else None, "passed": inject})
 282:         return forge
 283: 
 284:     def test_the_review_p5_forgery_an_assertion_on_an_invented_response_field_is_rejected(self):
 285:         self.rejected_for("not exactly the fields", self.forged_spec(inject=True))
 286:         self.rejected_for("does not bind", self.forged_spec(inject=True))
 287:         self.rejected_for("does not bind", self.forged_spec(inject=False))
 288: 
 289:     # ---- equality is type-aware all the way down (review P6 finding 2) ----
 290: 
 291:     def test_a_nested_boolean_is_not_a_number(self):
 292:         self.assertFalse(cc._same({"a": 1}, {"a": True}))
 293:         self.assertFalse(cc._same([1], [True]))
 294:         self.assertFalse(cc._same({"a": [{"b": 0}]}, {"a": [{"b": False}]}))
 295:         self.assertTrue(cc._same({"a": 1.0}, {"a": 1}))
 296:         self.assertTrue(cc._same({"a": True}, {"a": True}))
 297: 
 298:     def nested_state(self, value):
 299:         return dict(S1, progression={"reflections": value})
 300: 
 301:     def with_nested(self, final):
 302:         def rec(r):
 303:             r["states"][1] = r["states"][2] = self.nested_state(1)
 304:             r["final_state"] = self.nested_state(final)
 305: 
 306:         def ev(e):
 307:             e["state"] = e["attempts"][1]["state"] = e["attempts"][2]["state"] = self.nested_state(1)
 308:         return rec, ev
 309: 
 310:     def test_a_final_state_that_differs_only_by_a_nested_boolean_is_rejected(self):
 311:         rec, ev = self.with_nested(1)
 312:         self.assertEqual(self.problems(rec, ev), [])  # the same state with the number is accepted, so the rejection below is the boolean alone
 313:         rec, ev = self.with_nested(True)
 314:         found = self.problems(rec, ev)
 315:         self.assertTrue(any("final_state differs" in p for p in found), found)
 316:         self.assertTrue(any("service state differs from the record's final state" in p for p in found), found)
 317: 
 318:     def test_an_assertion_or_recorded_actual_that_swaps_a_number_for_a_boolean_is_rejected(self):
 319:         rec, ev = self.with_nested(1)
 320:         spec = copy.deepcopy(SPEC)
 321:         spec["assertions"].append({"after_action": 2, "path": "progression", "equals": {"reflections": True}})
 322:         raw = json.dumps(spec).encode("utf-8")
 323:         with open(self.run, "wb") as f:
 324:             f.write(raw)
 325: 
 326:         def forged(r, actual):
 327:             rec(r)
 328:             r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
 329:             r["assertions_run"] = r["assertions_passed"] = 4
 330:             r["results"].append({"assertion": spec["assertions"][3], "actual": actual, "passed": True})
 331:         self.rejected_for("fails on recomputation", lambda r: forged(r, {"reflections": True}), ev)
 332:         spec["assertions"][3]["equals"] = {"reflections": 1}
 333:         raw = json.dumps(spec).encode("utf-8")
 334:         with open(self.run, "wb") as f:
 335:             f.write(raw)
 336:         self.assertEqual(self.problems(lambda r: forged(r, {"reflections": 1}), ev), [])
 337:         self.rejected_for("record's actual", lambda r: forged(r, {"reflections": True}), ev)
 338: 
 339:     # ---- a number JSON cannot carry loses its value in the evidence (review P7 finding 2) ----
 340: 
 341:     def test_a_non_finite_number_in_the_record_the_evidence_or_the_run_file_is_rejected(self):
 342:         self.assertEqual(self.problems(), [])  # the same inputs without it are accepted, so each rejection below is the number alone
 343:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=float("inf")))
 344:         self.rejected_for("service evidence holds a number JSON cannot carry exactly", ev_mutate=lambda e: e["attempts"][1]["input"].update(extra=float("nan")))
 345:         spec = copy.deepcopy(SPEC)
 346:         spec["actions"][1]["raw"]["extra"] = float("-inf")
 347:         with open(self.run, "wb") as f:
 348:             f.write(json.dumps(spec).encode("utf-8"))
 349:         found = cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)
 350:         self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in found), found)
 351:         with open(self.run, "wb") as f:  # restore the real run file: the run-file problem would otherwise come first
 352:             f.write(json.dumps(SPEC).encode("utf-8"))
 353:         # An integer beyond 2^53 is refused too: 1000000000000000100 and 1000000000000000128 are the same number in the service.
 354:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1000000000000000100))
 355:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2 ** 53)))
 356:         # A float with no fractional part is the same number as the integer (the checker already treats 1.0 as 1): same rule.
 357:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1.0000000000000001e+18))
 358:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2.0 ** 53)))
 359:         self.assertEqual(self.problems(lambda r: [r["states"][1].update(extra=2 ** 53 - 1), r["states"][2].update(extra=2 ** 53 - 1),
 360:                                                   r.update(final_state=r["states"][2])], lambda e: [e["attempts"][1]["state"].update(extra=2 ** 53 - 1),
 361:                                                   e["attempts"][2]["state"].update(extra=2 ** 53 - 1), e["state"].update(extra=2 ** 53 - 1)]), [])
 362: 
 363:     def test_a_number_whose_written_digits_differ_from_its_value_is_rejected(self):
 364:         # 100.000000000000001 reads as 100.0 and 1e-400 as 0.0, so a file declaring them cannot say what was sent (review P10 finding 2).
 365:         def run_file_problems(literal):
 366:             spec = copy.deepcopy(SPEC)
 367:             spec["actions"][1]["raw"]["extra"] = "@@"
 368:             with open(self.run, "wb") as f:
 369:                 f.write(json.dumps(spec).replace('"@@"', literal).encode("utf-8"))
 370:             return cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)
 371: 
 372:         def record_problems(literal):
 373:             rec = copy.deepcopy(self.good)
 374:             rec["states"][1]["extra"] = "@@"
 375:             path = os.path.join(self.dir, "rec_digits.json")
 376:             with open(self.run, "wb") as f:  # the real run file: a bad run file would otherwise be reported before the record
 377:                 f.write(json.dumps(SPEC).encode("utf-8"))
 378:             with open(path, "w", encoding="utf-8") as f:
 379:                 f.write(json.dumps(rec).replace('"@@"', literal))
 380:             return cc.check(self.run, path, self.write(self.evidence, "ev.json"), attempts_before=0)
 381:         for literal in ("100.000000000000001", "100.0000000000000000000000001", "1e-400", "-1e-400", "2.5e-324", "0.10000000000000001"):
 382:             self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
 383:             self.assertTrue(any("record holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)
 384:         # Numbers spelled exactly as their value are not refused, however JSON spells them.
 385:         for literal in ("0", "-0.0", "1.0", "0.1", "100.01", "1e-300", "5e-324", "1E2", "1.5e+2", "0.30000000000000004"):
 386:             self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
 387:             self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)
 388: 
 389:     def raw_problems(self, run_text=None, rec_text=None, ev_text=None):
 390:         """Run the checker on files written from raw text, so JSON the Python parser dislikes can be tested."""
 391:         with open(self.run, "wb") as f:
 392:             f.write((run_text if run_text is not None else json.dumps(SPEC)).encode("utf-8"))
 393:         paths = []
 394:         for text, obj, name in ((rec_text, self.good, "rec_raw.json"), (ev_text, self.evidence, "ev_raw.json")):
 395:             paths.append(os.path.join(self.dir, name))
 396:             with open(paths[-1], "w", encoding="utf-8") as f:
 397:                 f.write(text if text is not None else json.dumps(obj))
 398:         return cc.check(self.run, paths[0], paths[1], 0, attempts_before=0)
 399: 
 400:     def test_a_file_that_cannot_be_read_one_way_is_refused_with_a_reason_never_a_crash(self):
 401:         # Sweep findings: Godot reads JSON that Python refuses, so the checker raised and run_harness.py aborted; repeated keys were accepted.
 402:         self.assertEqual(self.raw_problems(), [])  # the same inputs, plain, are accepted
 403:         spec = copy.deepcopy(SPEC)
 404:         spec["actions"][1]["raw"]["extra"] = "@@"
 405:         deep = json.dumps({"x": [[[[0]]]]}).replace("[[[[0]]]]", "[" * 40 + "0" + "]" * 40)
 406:         cases = [
 407:             ("run file repeats an object key", dict(run_text=json.dumps(SPEC).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "t1"'))),
 408:             ("run file unreadable", dict(run_text=json.dumps(SPEC)[:-1] + ",}")),
 409:             ("run file unreadable", dict(run_text="[" * 100000)),
 410:             ("run file is not an object", dict(run_text="[]")),
 411:             ("run file holds a number JSON cannot carry exactly", dict(run_text=json.dumps(spec).replace('"@@"', "0e99999999999999999999"))),
 412:             ("run file unreadable", dict(run_text=json.dumps(spec).replace('"@@"', "1" * 5000))),
 413:             ("run file nests deeper than 32", dict(run_text=json.dumps(spec).replace('"@@"', "[" * 40 + "0" + "]" * 40))),
 414:             ("record repeats an object key", dict(rec_text=json.dumps(self.good).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "other"'))),
 415:             ("record nests deeper than 32", dict(rec_text=json.dumps(dict(self.good, deep=json.loads(deep))))),
 416:             ("service evidence is not an object", dict(ev_text="[]")),
 417:             ("service evidence unreadable", dict(ev_text="[" * 100000 + "]" * 100000)),
 418:         ]
 419:         for text, kwargs in cases:
 420:             found = self.raw_problems(**kwargs)
 421:             self.assertTrue(any(text in p for p in found), (text, found))
 422: 
 423:     def test_a_run_file_of_a_shape_the_checker_cannot_evaluate_is_refused_not_raised(self):
 424:         for changes in (dict(checkpoints=5), dict(checkpoints=[7]), dict(checkpoints=[{"after_action": 0}]), dict(actions=[1, 2]),
 425:                         dict(assertions=["x"]), dict(actions="abc")):
 426:             found = self.raw_problems(run_text=json.dumps(dict(SPEC, **changes)))
 427:             self.assertTrue(found, changes)
 428: 
 429:     def test_unreadable_inputs(self):
 430:         p = os.path.join(self.dir, "bad.json")
 431:         with open(p, "w") as f:
 432:             f.write("{not json")
 433:         self.assertTrue(cc.check(self.run, p))
 434:         self.assertTrue(cc.check(self.run, self.write(self.good), p))
 435: 
 436: 
 437: if __name__ == "__main__":
 438:     unittest.main()
29:# Phase 4 harness review brief (cross-vendor, round P10 - re-checks the blocking finding in receipts/roundP9-codex.md finding 2: a number whose text the service's parsed value cannot return exactly)
40:1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
41:2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, skip reduceWorld, or be reached on a live service?
42:3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed? Try to build a record that is accepted but differs from the run file or from what the service logged (command, actor, response, any intermediate state, a dropped or added attempt, a different setup). Is the attempt log itself complete (does any path to the service skip it) and does the evidence route return it unaltered?
43:4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
44:5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
45:6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
46:7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.
48:Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Do not write step-by-step procedures for defeating a control; this is quality assurance of a game test harness, nothing is being attacked. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
57:# RESTORATION WORLD �?" BRIEF v1.4 (Godot 4.7 client, staged build)
61:## AUTHORITY
73:## FOUNDER DECISIONS RECORDED (9 October)
74:1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
75:2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
76:3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
77:4. Level manifest: levels 1�?"22 structure approved; exact checks written before each level is built.
78:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
79:6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
80:7. Engine: Godot 4.7.
81:8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
82:9. Identity: one local test identity. Real identity model not decided; levels 23�?"24 blocked.
83:10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
84:11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
85:12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
86:13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
88:## OPEN (blocking)
93:## ROUND 0 / ROUND 1 / ROUND 2 �?" CROSS-VENDOR REVIEW GATE
99:## ARCHITECTURE RULE
105:## PLAYTEST HARNESS
112:## LEVELS
118:## EVIDENCE AND LANGUAGE
124:## ASSETS
130:## RECEIPTS AND REPORTING
135:## STOP CONDITIONS
136:1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
137:2. Credentials: any sign-in the agent doesn't already hold.
138:3. Identity: levels 23�?"24 wait for the identity ruling.
139:4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
140:5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
141:6. A blocking review finding not cleared in three rounds.
142:7. Governance not in place (see GOVERNANCE.md): no protected action runs.
143:# PLAN v1.5 �?" Restoration World
147:## Two kinds of gate (consistent with BRIEF)
162:## Phases
208:# GAME SYSTEMS CONTRACT (design v0.1, draft for review)
212:## Command and event model
218:## Rule families (service-owned)
227:## Read models
231:## Schema
234:## Debug and privilege (BRIEF playtest harness)
238:## Determinism
343:# Phase 4 harness review brief (cross-vendor, round P9 - re-checks the blocking finding in receipts/roundP7c-codex.md finding 2 and the value-fidelity cases around it)
354:1. DebugConsole is excluded from player builds, verified by an export scan AND a smoke test on the exported client that attempts debug controls, with the build failing if any succeed. Is the control run (debug build detected by the same scan and probe) sound evidence that the player result is meaningful? Any route to the console the probe misses?
355:2. Privileged controls (state, goto, fixture/equipment) target an isolated test service only. Normal commands still pass server-side permission and revision checks, with negative tests covering both. Can any privileged control write state directly, skip reduceWorld, or be reached on a live service?
356:3. Scripted runs end with a completion record of actions and assertions run; the runner rejects any run whose counts do not match the file or that lacks required checkpoints. Can a record pass check_completion.py while not reflecting the run actually performed? Try to build a record that is accepted but differs from the run file or from what the service logged (command, actor, response, any intermediate state, a dropped or added attempt, a different setup). Is the attempt log itself complete (does any path to the service skip it) and does the evidence route return it unaltered?
357:4. Performance is a separate live wall-clock benchmark (not Movie Maker) with warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance. Are the statistics computed correctly? Is it correctly marked record-only before L22?
358:5. Architecture: does the Godot client own any rule, compute any effect, or accept state that did not come from the service? Is service/scenario command-sequence parity (including stale-revision and id-conflict) actually tested, directly and over HTTP?
359:6. One JSON schema defined once; GDScript types generated from it; a check fails if types are stale.
360:7. Anything claimed as stronger than the evidence shows, or any spend, credential or publishing step.
362:Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Do not write step-by-step procedures for defeating a control; this is quality assurance of a game test harness, nothing is being attacked. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
1216:  48: Describe each finding as a plain test case: the input state, the expected result and the actual result, with file and line. Do not write step-by-step procedures for defeating a control; this is quality assurance of a game test harness, nothing is being attacked. Report numbered findings, each tagged BLOCKING or NOTE. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
1542: 374: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
1846: 678: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
2150: 982: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
2714:1546:   48: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
2928:1760:  262:   45: Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
8523:16340: 1. **NOTE ���������?" P5 finding 3 is resolved.** [check_completion.py:221](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:221>) rejects unsupported response selectors; line 224 requires exactly `status`, `code`, `reason` and `replayed`. F14 at [forgery_controls.py:134](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/forgery_controls.py:134>) reproduces the original forgery against genuine evidence and is rejected. Independently rerun in memory: all 27 checker tests and F8���������?"F14 passed.
8525:16342: 2. **BLOCKING ���������?" Nested comparisons accept values the service never evidenced.** [check_completion.py:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:78>) uses Python container equality, which treats nested boolean `true` as equal to numeric `1`. This affects assertion evaluation and recorded `actual` verification. The [final-state comparisons at line 241](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:241>) and line 252 have the same flaw.
8535:16352: 3. **NOTE ���������?" Checkpoint timing and missing-path semantics remain limited.** [check_completion.py:205](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:205>) verifies checkpoint names/order, without independently verifying `after_action` positions. Also, [line 65](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:65>) conflates missing paths with explicit null: an assertion on `invented.nested.value` with `equals:null` was accepted. This supports absence checks but can conceal mistyped paths.
8537:16354: 4. **NOTE ���������?" Export exclusion is supported within the known probe limits.** [export-check.json:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:12>) records a clean player scan and unsuccessful probe routes. The paired debug build exposes all eight routes, and [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires the substantive control routes to succeed. The control is meaningful. The known omission at [probe.gd:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) remains: it does not execute `--rw-run`, reset, goto or fixture. No additional console route was found.
8539:16356: 5. **NOTE ���������?" Service isolation, permissions, revision checks and parity are supported.** Permissions precede reducer execution at [world-service.ts:149](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149). Fixtures/goto replay ordinary commands; reset restores the canonical initial state. Live controls are refused. Direct and HTTP [parity tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, replay and ID conflict. Independent replay exactly reproduced both receipts���������?T attempts, responses, intermediate states and final evidence. No client-owned gameplay rule or effect calculation was found. The known unguarded `/world` read at [debug_console.gd:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:57>) remains a read-only qualification.
8541:16358: 6. **NOTE ���������?" HTTP attempt evidence is complete; direct callers retain limitations.** Independent HTTP checks confirmed accepted, replayed, denied, stale, conflicting, malformed and oversized attempts are logged and returned unchanged through `/test/evidence`. Known nested snapshot mutability remains at [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122). Additionally, [line 177](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:177) throws `DataCloneError` for function-containing direct inputs before logging them. Those inputs cannot arrive through JSON HTTP, so this is not a blocker for the current harness.
8543:16360: 7. **NOTE ���������?" Performance evidence supports a record-only self-test.** [benchmark.gd:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:52>) measures live wall-clock intervals, separately from Movie Maker. Average frame time, reciprocal slowest-1% mean FPS, p99 and stall calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records warm-up, fixed measurement duration, settings and the predefined 100ms stall threshold. Average arithmetic independently matched the receipt. Raw samples remain unavailable, preventing independent reconstruction of tail statistics. Pre-L22 record-only status and deferred settings are explicit.
8545:16362: 8. **NOTE ���������?" Schema freshness is supported; validation remains partial.** [check_types.py:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>) compares the entire generated file. [phase4-check.txt:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:15>) records a match and rejection of edited types. The known version literal remains at [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36). Its generated state check at line 59 validates top-level keys and stage, rather than the complete nested schema.
8547:16364: 9. **NOTE ���������?" Service startup does not prove the receipt���������?Ts process identity.** [run_harness.py:36](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>) accepts any listener reporting the expected mode on a fixed port, while line 72 labels evidence with the worktree���������?Ts commit. An existing listener could satisfy startup after the newly launched process fails to bind. No such stale listener was observed.
8549:16366: 10. **NOTE ���������?" Overall PASS does not cover finding 2.** [phase4-check.txt:129](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:129>) supports F14���������?Ts rejection, but the controls omit nested boolean/number substitutions. The known coverage overstatement at [test_rw_types.gd:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) remains. Fresh verification passed 27 checker tests, F8���������?"F14 and all 33 service test bodies using an in-memory assertion shim; both receipt runs replayed exactly. Godot exports, benchmarks, actual Vitest and typecheck were not rerun. No files changed; no spend, credential or publishing step was identified.
8551:16368: VERDICT: BLOCKED
8554:16371: 1. **NOTE ���������?" P5 finding 3 is resolved.** [check_completion.py:221](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:221>) rejects unsupported response selectors; line 224 requires exactly `status`, `code`, `reason` and `replayed`. F14 at [forgery_controls.py:134](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/forgery_controls.py:134>) reproduces the original forgery against genuine evidence and is rejected. Independently rerun in memory: all 27 checker tests and F8���������?"F14 passed.
8556:16373: 2. **BLOCKING ���������?" Nested comparisons accept values the service never evidenced.** [check_completion.py:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:78>) uses Python container equality, which treats nested boolean `true` as equal to numeric `1`. This affects assertion evaluation and recorded `actual` verification. The [final-state comparisons at line 241](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:241>) and line 252 have the same flaw.
8566:16383: 3. **NOTE ���������?" Checkpoint timing and missing-path semantics remain limited.** [check_completion.py:205](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:205>) verifies checkpoint names/order, without independently verifying `after_action` positions. Also, [line 65](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:65>) conflates missing paths with explicit null: an assertion on `invented.nested.value` with `equals:null` was accepted. This supports absence checks but can conceal mistyped paths.
8568:16385: 4. **NOTE ���������?" Export exclusion is supported within the known probe limits.** [export-check.json:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:12>) records a clean player scan and unsuccessful probe routes. The paired debug build exposes all eight routes, and [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires the substantive control routes to succeed. The control is meaningful. The known omission at [probe.gd:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) remains: it does not execute `--rw-run`, reset, goto or fixture. No additional console route was found.
8570:16387: 5. **NOTE ���������?" Service isolation, permissions, revision checks and parity are supported.** Permissions precede reducer execution at [world-service.ts:149](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149). Fixtures/goto replay ordinary commands; reset restores the canonical initial state. Live controls are refused. Direct and HTTP [parity tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, replay and ID conflict. Independent replay exactly reproduced both receipts���������?T attempts, responses, intermediate states and final evidence. No client-owned gameplay rule or effect calculation was found. The known unguarded `/world` read at [debug_console.gd:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:57>) remains a read-only qualification.
8572:16389: 6. **NOTE ���������?" HTTP attempt evidence is complete; direct callers retain limitations.** Independent HTTP checks confirmed accepted, replayed, denied, stale, conflicting, malformed and oversized attempts are logged and returned unchanged through `/test/evidence`. Known nested snapshot mutability remains at [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122). Additionally, [line 177](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:177) throws `DataCloneError` for function-containing direct inputs before logging them. Those inputs cannot arrive through JSON HTTP, so this is not a blocker for the current harness.
8574:16391: 7. **NOTE ���������?" Performance evidence supports a record-only self-test.** [benchmark.gd:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:52>) measures live wall-clock intervals, separately from Movie Maker. Average frame time, reciprocal slowest-1% mean FPS, p99 and stall calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records warm-up, fixed measurement duration, settings and the predefined 100ms stall threshold. Average arithmetic independently matched the receipt. Raw samples remain unavailable, preventing independent reconstruction of tail statistics. Pre-L22 record-only status and deferred settings are explicit.
8576:16393: 8. **NOTE ���������?" Schema freshness is supported; validation remains partial.** [check_types.py:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>) compares the entire generated file. [phase4-check.txt:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:15>) records a match and rejection of edited types. The known version literal remains at [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36). Its generated state check at line 59 validates top-level keys and stage, rather than the complete nested schema.
8578:16395: 9. **NOTE ���������?" Service startup does not prove the receipt���������?Ts process identity.** [run_harness.py:36](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>) accepts any listener reporting the expected mode on a fixed port, while line 72 labels evidence with the worktree���������?Ts commit. An existing listener could satisfy startup after the newly launched process fails to bind. No such stale listener was observed.
8580:16397: 10. **NOTE ���������?" Overall PASS does not cover finding 2.** [phase4-check.txt:129](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:129>) supports F14���������?Ts rejection, but the controls omit nested boolean/number substitutions. The known coverage overstatement at [test_rw_types.gd:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) remains. Fresh verification passed 27 checker tests, F8���������?"F14 and all 33 service test bodies using an in-memory assertion shim; both receipt runs replayed exactly. Godot exports, benchmarks, actual Vitest and typecheck were not rerun. No files changed; no spend, credential or publishing step was identified.
8582:16399: VERDICT: BLOCKED
8594:16411: 2. **BLOCKING ���������?" Nested comparisons accept values the service never evidenced.** [check_completion.py:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:78>) uses Python container equality, which treats nested boolean `true` as equal to numeric `1`. This affects assertion evaluation and recorded `actual` verification. The [final-state comparisons at line 241](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:241>) and line 252 have the same flaw.
8604:16421: 3. **NOTE ���������?" Checkpoint timing and missing-path semantics remain limited.** [check_completion.py:205](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:205>) verifies checkpoint names/order, without independently verifying `after_action` positions. Also, [line 65](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:65>) conflates missing paths with explicit null: an assertion on `invented.nested.value` with `equals:null` was accepted. This supports absence checks but can conceal mistyped paths.
8606:16423: 4. **NOTE ���������?" Export exclusion is supported within the known probe limits.** [export-check.json:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:12>) records a clean player scan and unsuccessful probe routes. The paired debug build exposes all eight routes, and [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires the substantive control routes to succeed. The control is meaningful. The known omission at [probe.gd:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) remains: it does not execute `--rw-run`, reset, goto or fixture. No additional console route was found.
8608:16425: 5. **NOTE ���������?" Service isolation, permissions, revision checks and parity are supported.** Permissions precede reducer execution at [world-service.ts:149](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149). Fixtures/goto replay ordinary commands; reset restores the canonical initial state. Live controls are refused. Direct and HTTP [parity tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, replay and ID conflict. Independent replay exactly reproduced both receipts���������?T attempts, responses, intermediate states and final evidence. No client-owned gameplay rule or effect calculation was found. The known unguarded `/world` read at [debug_console.gd:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:57>) remains a read-only qualification.
8610:16427: 6. **NOTE ���������?" HTTP attempt evidence is complete; direct callers retain limitations.** Independent HTTP checks confirmed accepted, replayed, denied, stale, conflicting, malformed and oversized attempts are logged and returned unchanged through `/test/evidence`. Known nested snapshot mutability remains at [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122). Additionally, [line 177](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:177) throws `DataCloneError` for function-containing direct inputs before logging them. Those inputs cannot arrive through JSON HTTP, so this is not a blocker for the current harness.
8612:16429: 7. **NOTE ���������?" Performance evidence supports a record-only self-test.** [benchmark.gd:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:52>) measures live wall-clock intervals, separately from Movie Maker. Average frame time, reciprocal slowest-1% mean FPS, p99 and stall calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records warm-up, fixed measurement duration, settings and the predefined 100ms stall threshold. Average arithmetic independently matched the receipt. Raw samples remain unavailable, preventing independent reconstruction of tail statistics. Pre-L22 record-only status and deferred settings are explicit.
8614:16431: 8. **NOTE ���������?" Schema freshness is supported; validation remains partial.** [check_types.py:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>) compares the entire generated file. [phase4-check.txt:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:15>) records a match and rejection of edited types. The known version literal remains at [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36). Its generated state check at line 59 validates top-level keys and stage, rather than the complete nested schema.
8616:16433: 9. **NOTE ���������?" Service startup does not prove the receipt���������?Ts process identity.** [run_harness.py:36](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>) accepts any listener reporting the expected mode on a fixed port, while line 72 labels evidence with the worktree���������?Ts commit. An existing listener could satisfy startup after the newly launched process fails to bind. No such stale listener was observed.
8618:16435: 10. **NOTE ���������?" Overall PASS does not cover finding 2.** [phase4-check.txt:129](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:129>) supports F14���������?Ts rejection, but the controls omit nested boolean/number substitutions. The known coverage overstatement at [test_rw_types.gd:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) remains. Fresh verification passed 27 checker tests, F8���������?"F14 and all 33 service test bodies using an in-memory assertion shim; both receipt runs replayed exactly. Godot exports, benchmarks, actual Vitest and typecheck were not rerun. No files changed; no spend, credential or publishing step was identified.
8620:16437: VERDICT: BLOCKED
8623:16440: 1. **NOTE ���������?" P5 finding 3 is resolved.** [check_completion.py:221](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:221>) rejects unsupported response selectors; line 224 requires exactly `status`, `code`, `reason` and `replayed`. F14 at [forgery_controls.py:134](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/forgery_controls.py:134>) reproduces the original forgery against genuine evidence and is rejected. Independently rerun in memory: all 27 checker tests and F8���������?"F14 passed.
8625:16442: 2. **BLOCKING ���������?" Nested comparisons accept values the service never evidenced.** [check_completion.py:78](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:78>) uses Python container equality, which treats nested boolean `true` as equal to numeric `1`. This affects assertion evaluation and recorded `actual` verification. The [final-state comparisons at line 241](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:241>) and line 252 have the same flaw.
8635:16452: 3. **NOTE ���������?" Checkpoint timing and missing-path semantics remain limited.** [check_completion.py:205](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:205>) verifies checkpoint names/order, without independently verifying `after_action` positions. Also, [line 65](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:65>) conflates missing paths with explicit null: an assertion on `invented.nested.value` with `equals:null` was accepted. This supports absence checks but can conceal mistyped paths.
8637:16454: 4. **NOTE ���������?" Export exclusion is supported within the known probe limits.** [export-check.json:12](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/export-check.json:12>) records a clean player scan and unsuccessful probe routes. The paired debug build exposes all eight routes, and [export_check.py:111](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) requires the substantive control routes to succeed. The control is meaningful. The known omission at [probe.gd:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) remains: it does not execute `--rw-run`, reset, goto or fixture. No additional console route was found.
8639:16456: 5. **NOTE ���������?" Service isolation, permissions, revision checks and parity are supported.** Permissions precede reducer execution at [world-service.ts:149](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149). Fixtures/goto replay ordinary commands; reset restores the canonical initial state. Live controls are refused. Direct and HTTP [parity tests:233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233) cover stale revisions, replay and ID conflict. Independent replay exactly reproduced both receipts���������?T attempts, responses, intermediate states and final evidence. No client-owned gameplay rule or effect calculation was found. The known unguarded `/world` read at [debug_console.gd:57](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:57>) remains a read-only qualification.
8641:16458: 6. **NOTE ���������?" HTTP attempt evidence is complete; direct callers retain limitations.** Independent HTTP checks confirmed accepted, replayed, denied, stale, conflicting, malformed and oversized attempts are logged and returned unchanged through `/test/evidence`. Known nested snapshot mutability remains at [world-service.ts:122](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:122). Additionally, [line 177](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:177) throws `DataCloneError` for function-containing direct inputs before logging them. Those inputs cannot arrive through JSON HTTP, so this is not a blocker for the current harness.
8643:16460: 7. **NOTE ���������?" Performance evidence supports a record-only self-test.** [benchmark.gd:52](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:52>) measures live wall-clock intervals, separately from Movie Maker. Average frame time, reciprocal slowest-1% mean FPS, p99 and stall calculations are correct. [bench-selftest.json:4](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/bench-selftest.json:4>) records warm-up, fixed measurement duration, settings and the predefined 100ms stall threshold. Average arithmetic independently matched the receipt. Raw samples remain unavailable, preventing independent reconstruction of tail statistics. Pre-L22 record-only status and deferred settings are explicit.
8645:16462: 8. **NOTE ���������?" Schema freshness is supported; validation remains partial.** [check_types.py:34](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>) compares the entire generated file. [phase4-check.txt:15](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:15>) records a match and rejection of edited types. The known version literal remains at [gen-gdscript.ts:36](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36). Its generated state check at line 59 validates top-level keys and stage, rather than the complete nested schema.
8647:16464: 9. **NOTE ���������?" Service startup does not prove the receipt���������?Ts process identity.** [run_harness.py:36](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>) accepts any listener reporting the expected mode on a fixed port, while line 72 labels evidence with the worktree���������?Ts commit. An existing listener could satisfy startup after the newly launched process fails to bind. No such stale listener was observed.
8649:16466: 10. **NOTE ���������?" Overall PASS does not cover finding 2.** [phase4-check.txt:129](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:129>) supports F14���������?Ts rejection, but the controls omit nested boolean/number substitutions. The known coverage overstatement at [test_rw_types.gd:37](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) remains. Fresh verification passed 27 checker tests, F8���������?"F14 and all 33 service test bodies using an in-memory assertion shim; both receipt runs replayed exactly. Godot exports, benchmarks, actual Vitest and typecheck were not rerun. No files changed; no spend, credential or publishing step was identified.
8651:16468: VERDICT: BLOCKED
11615:19432: 1. **NOTE ���?" P6 finding 2 is resolved.** Input: nested `true` substituted for numeric `1` in the final state, assertion expectation, or recorded actual. Expected: rejection. Actual: F15���?"F17 all reject; legitimate `1.0` versus `1` still passes. Structured comparisons now use [_eq()](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>), including [final-state comparisons](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:240>). Independently rerun: all 30 checker tests and F8���?"F17 passed in memory. [Receipts also record these rejections](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:130>).
11617:19434: 2. **BLOCKING ���?" Numeric overflow loses command evidence and permits false acceptance.** Input: a fresh HTTP execution of the negative run, with action 3���?Ts `availableCapacity` supplied as `1e400`. The service logged `Infinity`; a synthetic run file and completion record declared `null`.
11625:19442: 3. **NOTE ���?" Export exclusion is supported within the acknowledged probe limits.** Input: paired player and debug exports. Expected: clean player scan, unsuccessful player probe routes, and detection by the same checks on the debug control. Actual: zero player scan hits, four debug script/remap hits, eight player probe failures and eight debug successes. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:119>) and receipts support the requirement.
11629:19446: 4. **NOTE ���?" Isolation, service-owned rules and parity are supported.** Input: privileged controls on a live service; unknown or missing actors; stale revisions; client-supplied effects; stale fixtures. Expected: refusal, audited permission denials, revision rejection and atomic fixture failure. Actual: fresh direct live controls threw, live HTTP controls returned 404, and fixtures preserved prior state on failure. Receipt negative runs show the expected permission, shape and revision failures.
11633:19450: 5. **NOTE ���?" Checkpoint timing and missing-path semantics remain limited.** Input: correct checkpoint names without independently established positions, or an absent state path asserted equal to null. Expected: timing evidence and a distinction between absence and explicit null. Actual: the checker [compares checkpoint names/order](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:203>) and [_dig() returns None for missing paths](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:65>).
11637:19454: 6. **NOTE ���?" Other JSON edge checks found no additional false acceptance.** Input: changed final-state NaN, Infinity, unsafe integer, boolean or numeric string. Expected: reject against unchanged service evidence. Actual: all rejected; equivalent integer/float values and reordered object keys passed. Raw NaN and unsafe revision inputs were refused by HTTP/reducer checks. Duplicate keys use last-value semantics; key order does not change the parsed command���?Ts meaning. Relevant boundaries are [JSON.parse](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:64) and [_norm()](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:41>). These results do not remove finding 2.
11639:19456: 7. **NOTE ���?" Performance evidence supports a record-only self-test.** Input: ten-second warm-up followed by a thirty-second exported-player benchmark with recorded settings. Expected: live wall-clock statistics and the predefined 100ms stall threshold. Actual: 14,424 frames, approximately 480.79 average FPS, 309.49 1% low, 3.108ms p99, 3.707ms maximum and zero stalls. Average arithmetic independently matched the receipt; [slowest-1% calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:106>) are correct.
11643:19460: 8. **NOTE ���?" Schema freshness is supported; known validation limits remain.** Input: current generated types and a changed consequence constant retaining the original schema hash. Expected: accept current types and reject the edit. Actual: receipts confirm both through the [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>). Fresh generation was deterministic. Changing schema version to 2 still emitted version 1 at [the known literal](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36). Nested state validation and the known client-test coverage overstatement remain notes.
11645:19462: 9. **NOTE ���?" Receipt provenance retains the known listener-identity limitation.** Input: an existing listener on the fixed port reporting the requested mode. Expected: receipts identify the launched service. Actual: [startup accepts the mode alone](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>), while [receipt identity uses the worktree commit](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:72>). No stale listener was observed.
11649:19466: VERDICT: BLOCKED
11652:19469: 1. **NOTE ���?" P6 finding 2 is resolved.** Input: nested `true` substituted for numeric `1` in the final state, assertion expectation, or recorded actual. Expected: rejection. Actual: F15���?"F17 all reject; legitimate `1.0` versus `1` still passes. Structured comparisons now use [_eq()](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>), including [final-state comparisons](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:240>). Independently rerun: all 30 checker tests and F8���?"F17 passed in memory. [Receipts also record these rejections](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:130>).
11654:19471: 2. **BLOCKING ���?" Numeric overflow loses command evidence and permits false acceptance.** Input: a fresh HTTP execution of the negative run, with action 3���?Ts `availableCapacity` supplied as `1e400`. The service logged `Infinity`; a synthetic run file and completion record declared `null`.
11662:19479: 3. **NOTE ���?" Export exclusion is supported within the acknowledged probe limits.** Input: paired player and debug exports. Expected: clean player scan, unsuccessful player probe routes, and detection by the same checks on the debug control. Actual: zero player scan hits, four debug script/remap hits, eight player probe failures and eight debug successes. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:119>) and receipts support the requirement.
11666:19483: 4. **NOTE ���?" Isolation, service-owned rules and parity are supported.** Input: privileged controls on a live service; unknown or missing actors; stale revisions; client-supplied effects; stale fixtures. Expected: refusal, audited permission denials, revision rejection and atomic fixture failure. Actual: fresh direct live controls threw, live HTTP controls returned 404, and fixtures preserved prior state on failure. Receipt negative runs show the expected permission, shape and revision failures.
11670:19487: 5. **NOTE ���?" Checkpoint timing and missing-path semantics remain limited.** Input: correct checkpoint names without independently established positions, or an absent state path asserted equal to null. Expected: timing evidence and a distinction between absence and explicit null. Actual: the checker [compares checkpoint names/order](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:203>) and [_dig() returns None for missing paths](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:65>).
11674:19491: 6. **NOTE ���?" Other JSON edge checks found no additional false acceptance.** Input: changed final-state NaN, Infinity, unsafe integer, boolean or numeric string. Expected: reject against unchanged service evidence. Actual: all rejected; equivalent integer/float values and reordered object keys passed. Raw NaN and unsafe revision inputs were refused by HTTP/reducer checks. Duplicate keys use last-value semantics; key order does not change the parsed command���?Ts meaning. Relevant boundaries are [JSON.parse](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:64) and [_norm()](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:41>). These results do not remove finding 2.
11676:19493: 7. **NOTE ���?" Performance evidence supports a record-only self-test.** Input: ten-second warm-up followed by a thirty-second exported-player benchmark with recorded settings. Expected: live wall-clock statistics and the predefined 100ms stall threshold. Actual: 14,424 frames, approximately 480.79 average FPS, 309.49 1% low, 3.108ms p99, 3.707ms maximum and zero stalls. Average arithmetic independently matched the receipt; [slowest-1% calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:106>) are correct.
11680:19497: 8. **NOTE ���?" Schema freshness is supported; known validation limits remain.** Input: current generated types and a changed consequence constant retaining the original schema hash. Expected: accept current types and reject the edit. Actual: receipts confirm both through the [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>). Fresh generation was deterministic. Changing schema version to 2 still emitted version 1 at [the known literal](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36). Nested state validation and the known client-test coverage overstatement remain notes.
11682:19499: 9. **NOTE ���?" Receipt provenance retains the known listener-identity limitation.** Input: an existing listener on the fixed port reporting the requested mode. Expected: receipts identify the launched service. Actual: [startup accepts the mode alone](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>), while [receipt identity uses the worktree commit](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:72>). No stale listener was observed.
11686:19503: VERDICT: BLOCKED
12344:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "python -B -c 'import json,pathlib; p=pathlib.Path(\"receipts/roundP7c-codex.md\"); lines=p.read_text(encoding=\"utf-8\").splitlines(); start=max(i for i,l in enumerate(lines) if l.startswith(\"1. **NOTE\")); print(\"\\n\".join(f\"{i+1}: {lines[i]}\" for i in range(start,len(lines)) if not lines[i].startswith(\"REVIEWED-HEAD\")))'" in C:\Users\Disaster Recovery 4\restoration-world-r0
12352:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$lines = Get-Content -Encoding UTF8 -LiteralPath '"'receipts/roundP7c-codex.md'; "'$start = 0; for ($i=0; $i -lt $lines.Count; $i++) { if ($lines[$i] -like '"'1. **NOTE*') { "'$start=$i } }; for ($i=$start; $i -lt $lines.Count; $i++) { if ($lines[$i] -notlike '"'REVIEWED-HEAD*') { '{0}: {1}' -f ("'$i+1),$lines[$i] } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
12354:19469: 1. **NOTE - P6 finding 2 is resolved.** Input: nested `true` substituted for numeric `1` in the final state, assertion expectation, or recorded actual. Expected: rejection. Actual: F15-F17 all reject; legitimate `1.0` versus `1` still passes. Structured comparisons now use [_eq()](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>), including [final-state comparisons](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:240>). Independently rerun: all 30 checker tests and F8-F17 passed in memory. [Receipts also record these rejections](<C:/Users/Disaster Recovery 4/restoration-world-r0/receipts/phase4/phase4-check.txt:130>).
12356:19471: 2. **BLOCKING - Numeric overflow loses command evidence and permits false acceptance.** Input: a fresh HTTP execution of the negative run, with action 3's `availableCapacity` supplied as `1e400`. The service logged `Infinity`; a synthetic run file and completion record declared `null`.
12364:19479: 3. **NOTE - Export exclusion is supported within the acknowledged probe limits.** Input: paired player and debug exports. Expected: clean player scan, unsuccessful player probe routes, and detection by the same checks on the debug control. Actual: zero player scan hits, four debug script/remap hits, eight player probe failures and eight debug successes. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:119>) and receipts support the requirement.
12368:19483: 4. **NOTE - Isolation, service-owned rules and parity are supported.** Input: privileged controls on a live service; unknown or missing actors; stale revisions; client-supplied effects; stale fixtures. Expected: refusal, audited permission denials, revision rejection and atomic fixture failure. Actual: fresh direct live controls threw, live HTTP controls returned 404, and fixtures preserved prior state on failure. Receipt negative runs show the expected permission, shape and revision failures.
12372:19487: 5. **NOTE - Checkpoint timing and missing-path semantics remain limited.** Input: correct checkpoint names without independently established positions, or an absent state path asserted equal to null. Expected: timing evidence and a distinction between absence and explicit null. Actual: the checker [compares checkpoint names/order](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:203>) and [_dig() returns None for missing paths](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:65>).
12376:19491: 6. **NOTE - Other JSON edge checks found no additional false acceptance.** Input: changed final-state NaN, Infinity, unsafe integer, boolean or numeric string. Expected: reject against unchanged service evidence. Actual: all rejected; equivalent integer/float values and reordered object keys passed. Raw NaN and unsafe revision inputs were refused by HTTP/reducer checks. Duplicate keys use last-value semantics; key order does not change the parsed command's meaning. Relevant boundaries are [JSON.parse](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:64) and [_norm()](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:41>). These results do not remove finding 2.
12378:19493: 7. **NOTE - Performance evidence supports a record-only self-test.** Input: ten-second warm-up followed by a thirty-second exported-player benchmark with recorded settings. Expected: live wall-clock statistics and the predefined 100ms stall threshold. Actual: 14,424 frames, approximately 480.79 average FPS, 309.49 1% low, 3.108ms p99, 3.707ms maximum and zero stalls. Average arithmetic independently matched the receipt; [slowest-1% calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:106>) are correct.
12382:19497: 8. **NOTE - Schema freshness is supported; known validation limits remain.** Input: current generated types and a changed consequence constant retaining the original schema hash. Expected: accept current types and reject the edit. Actual: receipts confirm both through the [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>). Fresh generation was deterministic. Changing schema version to 2 still emitted version 1 at [the known literal](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36). Nested state validation and the known client-test coverage overstatement remain notes.
12384:19499: 9. **NOTE - Receipt provenance retains the known listener-identity limitation.** Input: an existing listener on the fixed port reporting the requested mode. Expected: receipts identify the launched service. Actual: [startup accepts the mode alone](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>), while [receipt identity uses the worktree commit](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:72>). No stale listener was observed.
12388:19503: VERDICT: BLOCKED
13516:1. **NOTE �?" P7c finding 2 is resolved.** Input: a request containing `1e400`. Expected: reject and log the attempt without converting its command value to null evidence. Actual: fresh HTTP checks returned a logged transport rejection, whose entire input is null; it cannot match a declared command object containing null. The [request guard](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:87) and [HTTP regression tests](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:302) cover this. Receipts also show F18 and F19 rejecting.
13518:2. **BLOCKING �?" Numeric underflow still permits false completion acceptance.** Input: a fresh execution of the negative run, with action 3 sending `availableCapacity:1e-400`; the review�?Ts synthetic run file and completion record declared zero. Expected: reject because the declared command differs from the request actually sent. Actual: genuinely fetched, unedited service evidence contained zero, and the unmodified checker accepted with no problems. All eight actions, seventeen assertions and nine attempts otherwise matched. A control declaring `100` correctly rejected.
13522:3. **NOTE �?" Other value-fidelity checks passed within the parsed JSON model.** Input: safe integers through `9007199254740991`, ordinary decimals, `1e-300`, `5e-324`, Unicode strings including `Ǹ�����-�Y~?`, NUL/newline, and ten-level nesting. Expected: preserve values in evidence. Actual: fresh HTTP evidence preserved them. Overflow, unsafe integers and invalid UTF-8 produced logged rejections.
13526:4. **NOTE �?" Export exclusion and its control are supported, with the known probe gaps.** Input: paired player/debug exports. Expected: clean player scan and unsuccessful player probe; detection by both checks on the debug control. Actual: receipts show zero player scan hits and eight false probe results, versus four debug script/remap hits and eight true results. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:119>) enforces these outcomes.
13530:5. **NOTE �?" Isolation, service authority and parity are supported.** Input: live privileged controls, denied identities, stale revisions, ID conflicts and invalid fixtures. Expected: refusal or audited rejection without unauthorized state changes. Actual: service guards and negative tests cover these cases; fresh negative execution confirmed permission and revision failures.
13534:6. **NOTE �?" Completion binding works apart from finding 2 and the acknowledged limits.** Input: changed commands, actors, responses, intermediate states, setup, dropped attempts or extra attempts. Expected: reject. Actual: all 31 checker tests and F8�?"F19 passed in fresh in-memory verification. The [attempt binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:123>) checks these dimensions; ordinary command/control paths log attempts.
13538:7. **NOTE �?" The checker�?Ts unsafe-integer claim exceeds its implementation.** Input: add unused record metadata holding `1.0000000000000001e+18`, preserving the genuine smoke evidence and run. Expected: rejection under the stated numeric rule. Actual: accepted. The [guard](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>) checks float finiteness but applies the integer bound only to Python integers. This ancillary-metadata case did not fabricate gameplay evidence.
13540:8. **NOTE �?" Performance evidence supports a record-only benchmark.** Input: ten-second warm-up and thirty-second exported-player measurement at recorded settings, with a predefined 100 ms stall threshold. Expected: separate wall-clock statistics. Actual: 4,348 frames, 144.93 average FPS, 143.30 1% low FPS and zero stalls. Independent average arithmetic matched the receipt; [tail calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:87>) correctly use the slowest 1% and nearest-rank p99.
13544:9. **NOTE �?" Schema freshness is supported; known coverage and provenance limits remain.** Input: current generated types and an edited consequence constant. Expected: accept current generation and reject the edit. Actual: fresh in-memory generation matched, and the edit differed; receipts confirm both checks through [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>).
13550:VERDICT: BLOCKED
13555:1. **NOTE �?" P7c finding 2 is resolved.** Input: a request containing `1e400`. Expected: reject and log the attempt without converting its command value to null evidence. Actual: fresh HTTP checks returned a logged transport rejection, whose entire input is null; it cannot match a declared command object containing null. The [request guard](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:87) and [HTTP regression tests](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:302) cover this. Receipts also show F18 and F19 rejecting.
13557:2. **BLOCKING �?" Numeric underflow still permits false completion acceptance.** Input: a fresh execution of the negative run, with action 3 sending `availableCapacity:1e-400`; the review�?Ts synthetic run file and completion record declared zero. Expected: reject because the declared command differs from the request actually sent. Actual: genuinely fetched, unedited service evidence contained zero, and the unmodified checker accepted with no problems. All eight actions, seventeen assertions and nine attempts otherwise matched. A control declaring `100` correctly rejected.
13561:3. **NOTE �?" Other value-fidelity checks passed within the parsed JSON model.** Input: safe integers through `9007199254740991`, ordinary decimals, `1e-300`, `5e-324`, Unicode strings including `Ǹ�����-�Y~?`, NUL/newline, and ten-level nesting. Expected: preserve values in evidence. Actual: fresh HTTP evidence preserved them. Overflow, unsafe integers and invalid UTF-8 produced logged rejections.
13565:4. **NOTE �?" Export exclusion and its control are supported, with the known probe gaps.** Input: paired player/debug exports. Expected: clean player scan and unsuccessful player probe; detection by both checks on the debug control. Actual: receipts show zero player scan hits and eight false probe results, versus four debug script/remap hits and eight true results. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:119>) enforces these outcomes.
13569:5. **NOTE �?" Isolation, service authority and parity are supported.** Input: live privileged controls, denied identities, stale revisions, ID conflicts and invalid fixtures. Expected: refusal or audited rejection without unauthorized state changes. Actual: service guards and negative tests cover these cases; fresh negative execution confirmed permission and revision failures.
13573:6. **NOTE �?" Completion binding works apart from finding 2 and the acknowledged limits.** Input: changed commands, actors, responses, intermediate states, setup, dropped attempts or extra attempts. Expected: reject. Actual: all 31 checker tests and F8�?"F19 passed in fresh in-memory verification. The [attempt binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:123>) checks these dimensions; ordinary command/control paths log attempts.
13577:7. **NOTE �?" The checker�?Ts unsafe-integer claim exceeds its implementation.** Input: add unused record metadata holding `1.0000000000000001e+18`, preserving the genuine smoke evidence and run. Expected: rejection under the stated numeric rule. Actual: accepted. The [guard](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>) checks float finiteness but applies the integer bound only to Python integers. This ancillary-metadata case did not fabricate gameplay evidence.
13579:8. **NOTE �?" Performance evidence supports a record-only benchmark.** Input: ten-second warm-up and thirty-second exported-player measurement at recorded settings, with a predefined 100 ms stall threshold. Expected: separate wall-clock statistics. Actual: 4,348 frames, 144.93 average FPS, 143.30 1% low FPS and zero stalls. Independent average arithmetic matched the receipt; [tail calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:87>) correctly use the slowest 1% and nearest-rank p99.
13583:9. **NOTE �?" Schema freshness is supported; known coverage and provenance limits remain.** Input: current generated types and an edited consequence constant. Expected: accept current generation and reject the edit. Actual: fresh in-memory generation matched, and the edit differed; receipts confirm both checks through [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>).
13589:VERDICT: BLOCKED
16757:1. **NOTE — P9 finding 2 is resolved at the service request boundary.** Input: `1e-400`, `0.10000000000000001`, or `100.000000000000001` sent directly over HTTP. Expected: reject without logging a rounded command value. Actual: fresh checks returned 400, logged a transport rejection with `input:null`, and preserved state. The [request guard](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:127) and [regression test](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:344) cover this. P9 note 7 is also resolved: the checker now rejects whole-number floats beyond the safe-integer limit at [line 54](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>).
16759:2. **BLOCKING — The completion checker still accepts a run file whose written number differs from the performed command.** Input: a negative-run file declaring action 3’s `availableCapacity` as `100.000000000000001`, with the correct file hash in the original completion record and entirely unchanged service evidence containing `100`. Expected: reject the command mismatch. Actual: the unmodified checker accepted with no problems. A second literal, `100.0000000000000000000000001`, also passed; the control `100.01` correctly rejected.
16763:3. **NOTE — Accepted request values otherwise survive evidence serialization within the parsed JSON model.** Input: safe integers, representable decimals, `1e-300`, `5e-324`, nested arrays/objects, Unicode strings, escaped quotes, and number-shaped text inside strings. Expected: unchanged values in fetched evidence. Actual: fresh HTTP checks preserved them. Excessive nesting was rejected and logged. The relevant boundaries are [request validation](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:124) and [evidence serialization](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:178).
16767:4. **NOTE — Export receipts support current console exclusion, with limited probe coverage.** Input: paired player/debug exports. Expected: clean player scan and failed player probes, with the same checks detecting the debug control. Actual: receipts show zero player path hits and eight false probe results, versus four debug path hits and eight true results. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:113>) enforces these outcomes.
16771:5. **NOTE — Isolation, permissions and service authority are supported.** Input: live privileged routes, unknown actors, stale revisions, conflicting IDs and invalid fixtures. Expected: refusal or audited rejection without unauthorized changes. Actual: fresh checks confirmed live `/test/*` routes return 404, direct live controls throw, permission denials are audited, and invalid fixtures roll back atomically.
16775:6. **NOTE — Completion binding works apart from finding 2 and the acknowledged limits.** Input: changed commands, actors, responses, intermediate states, setup, missing attempts or extra attempts. Expected: reject. Actual: all 31 checker unit tests and F8–F19 controls passed in fresh memory-only execution; original smoke and negative receipts also passed. [Attempt binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:123>) accounts for every attempt after the independently captured baseline.
16779:7. **NOTE — Performance evidence supports a separate, record-only benchmark.** Input: exported player, ten-second warm-up, thirty-second wall-clock measurement, recorded settings and a predefined 100 ms stall threshold. Expected: correct average and slowest-1% statistics, explicitly record-only before L22. Actual: the receipt records 6,318 frames over 30.002227 seconds, 210.58 average FPS, 93.44 1% low FPS and one stall. Independent average arithmetic matched; [tail calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:87>) and [record-only evaluation](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench.py:56>) are sound. Raw samples remain absent, preventing independent reconstruction of tail and stall aggregates.
16781:8. **NOTE — Schema freshness is supported.** Input: current generated types and a deliberately edited consequence constant. Expected: accept current generation and reject the edit. Actual: receipts show both outcomes through [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>); independent checks matched the schema digest, enums and required keys. The known [hardcoded schema version](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) and [client-test coverage overstatement](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) remain notes.
16783:9. **NOTE — Receipt PASS is narrower than the required assurance.** Input: the recorded overall PASS. Expected: evidence that completion accurately reflects the written run. Actual: finding 2 passes despite that mismatch. The known [fixed-port listener check](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>) also remains a provenance limitation. No spend, credential or publishing action was identified.
16787:VERDICT: BLOCKED
16790:1. **NOTE — P9 finding 2 is resolved at the service request boundary.** Input: `1e-400`, `0.10000000000000001`, or `100.000000000000001` sent directly over HTTP. Expected: reject without logging a rounded command value. Actual: fresh checks returned 400, logged a transport rejection with `input:null`, and preserved state. The [request guard](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:127) and [regression test](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:344) cover this. P9 note 7 is also resolved: the checker now rejects whole-number floats beyond the safe-integer limit at [line 54](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>).
16792:2. **BLOCKING — The completion checker still accepts a run file whose written number differs from the performed command.** Input: a negative-run file declaring action 3’s `availableCapacity` as `100.000000000000001`, with the correct file hash in the original completion record and entirely unchanged service evidence containing `100`. Expected: reject the command mismatch. Actual: the unmodified checker accepted with no problems. A second literal, `100.0000000000000000000000001`, also passed; the control `100.01` correctly rejected.
16796:3. **NOTE — Accepted request values otherwise survive evidence serialization within the parsed JSON model.** Input: safe integers, representable decimals, `1e-300`, `5e-324`, nested arrays/objects, Unicode strings, escaped quotes, and number-shaped text inside strings. Expected: unchanged values in fetched evidence. Actual: fresh HTTP checks preserved them. Excessive nesting was rejected and logged. The relevant boundaries are [request validation](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:124) and [evidence serialization](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:178).
16800:4. **NOTE — Export receipts support current console exclusion, with limited probe coverage.** Input: paired player/debug exports. Expected: clean player scan and failed player probes, with the same checks detecting the debug control. Actual: receipts show zero player path hits and eight false probe results, versus four debug path hits and eight true results. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:113>) enforces these outcomes.
16804:5. **NOTE — Isolation, permissions and service authority are supported.** Input: live privileged routes, unknown actors, stale revisions, conflicting IDs and invalid fixtures. Expected: refusal or audited rejection without unauthorized changes. Actual: fresh checks confirmed live `/test/*` routes return 404, direct live controls throw, permission denials are audited, and invalid fixtures roll back atomically.
16808:6. **NOTE — Completion binding works apart from finding 2 and the acknowledged limits.** Input: changed commands, actors, responses, intermediate states, setup, missing attempts or extra attempts. Expected: reject. Actual: all 31 checker unit tests and F8–F19 controls passed in fresh memory-only execution; original smoke and negative receipts also passed. [Attempt binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:123>) accounts for every attempt after the independently captured baseline.
16812:7. **NOTE — Performance evidence supports a separate, record-only benchmark.** Input: exported player, ten-second warm-up, thirty-second wall-clock measurement, recorded settings and a predefined 100 ms stall threshold. Expected: correct average and slowest-1% statistics, explicitly record-only before L22. Actual: the receipt records 6,318 frames over 30.002227 seconds, 210.58 average FPS, 93.44 1% low FPS and one stall. Independent average arithmetic matched; [tail calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:87>) and [record-only evaluation](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench.py:56>) are sound. Raw samples remain absent, preventing independent reconstruction of tail and stall aggregates.
16814:8. **NOTE — Schema freshness is supported.** Input: current generated types and a deliberately edited consequence constant. Expected: accept current generation and reject the edit. Actual: receipts show both outcomes through [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>); independent checks matched the schema digest, enums and required keys. The known [hardcoded schema version](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) and [client-test coverage overstatement](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) remain notes.
16816:9. **NOTE — Receipt PASS is narrower than the required assurance.** Input: the recorded overall PASS. Expected: evidence that completion accurately reflects the written run. Actual: finding 2 passes despite that mismatch. The known [fixed-port listener check](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>) also remains a provenance limitation. No spend, credential or publishing action was identified.
16820:VERDICT: BLOCKED

 succeeded in 262ms:
FILE receipts/phase4/phase4-check.txt
PASS service_tests_and_typecheck
s deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m3:00:45 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
[33mThe plugin "vite-tsconfig-paths" is detected. Vite now supports tsconfig paths resolution natively via the [1mresolve.tsconfigPaths[22m option. You can remove the plugin and set [1mresolve.tsconfigPaths: true[22m in your Vite config instead.[39m
[33m(!) Your Vite config uses features that are unsupported by `configLoader: 'native'`, which is planned to become the default in a future major version of Vite:
  - `__dirname` (vitest.config.mts:80:25). Use `import.meta.dirname` instead
Set `VITE_CONFIG_NATIVE_IGNORE_WARNING=true` to suppress this warning.[39m
[2m3:00:45 pm[22m [33m[1m[vite][22m[39m [33mwarning: `esbuild` option was specified by "vitest:project" plugin. This option is deprecated, please use `oxc` instead.[39m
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
ok   res://harness/probe.gd
ok   res://main/main.gd
ok   res://tests/test_rw_types.gd
ok   res://tests_control/test_must_fail.gd
PARSE CHECK: ALL OK

PASS control_broken_script_fails_parse
FAIL res://broken.gd

godot_console.exe : SCRIPT ERROR: Parse Error: Expected parameter name.
    + CategoryInfo          : NotSpecified: (SCRIPT ERROR: P...parameter name.:String) [], RemoteException
    + FullyQualifiedErrorId : NativeCommandError
ERROR: Failed to load script "res://broken.gd" with error "Parse error".



PARSE CHECK: 1 FAILED

PASS gdunit_client_tests_pass
s_exact_keys_only[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 3ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_schema_hash_is_present[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 2ms[0m
[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m STARTED[0m[38;2;128;128;128m[0m
  [38;2;250;235;215mres://tests/test_rw_types.gd[0m[38;2;128;128;128m > [0m[38;2;250;235;215mtest_service_client_does_not_accept_non_state[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 4ms[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;34;139;34m PASSED[0m[38;2;100;149;237m 26ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 5 test cases | 0 errors | 0 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (5/5)[0m
[38;2;233;150;122mTotal execution time: 26ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_32/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_32/index.html[0m
[38;2;233;150;122mExit code: 0[0m
Run dispose test resources

PASS control_gdunit_reports_failure
n hook 'GdUnitHtmlTestReporter' installed.[0m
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
[38;2;30;144;255mStatistics:[0m[38;2;128;128;128m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m[38;2;178;34;34m[1m FAILED[0m[38;2;100;149;237m 9ms[0m
[38;2;128;128;128m[0m
[38;2;128;128;128m[0m
[38;2;30;144;255mOverall Summary:[0m[38;2;255;255;255m 1 test cases | 0 errors | 1 failures | 0 flaky | 0 skipped | 0 orphans |[0m
[38;2;233;150;122mExecuted test suites: (1/1)[0m
[38;2;233;150;122mExecuted test cases : (1/1)[0m
[38;2;233;150;122mTotal execution time: 9ms[0m
[38;2;255;255;255m [0m[38;2;100;149;237mOpen XML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_33/results.xml[0m
[38;2;100;149;237mOpen HTML Report at: file://C:/Users/Disaster Recovery 4/restoration-world-r0/client/reports/report_33/index.html[0m
[38;2;178;34;34mExit code: 100[0m
Run dispose test resources

PASS completion_checker_unit_tests
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.224s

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
frames=4369 avg_fps=145.6 1%low=100.1 p99=7.01ms max=124.68ms stalls=1 adapter=NVIDIA GeForce GTX 1050 res=1920x1080
BENCH RECORDED (record-only): C:\Users\Disaster Recovery 4\restoration-world-r0\receipts\phase4\bench-selftest.json

PASS control_missing_bench_scene_refused
BENCH FAILED TO RUN 4 {
  "error": "benchmark scene not found: res://harness/does_not_exist.tscn",
  "scene": "res://harness/does_not_exist.tscn"
}

PHASE 4 CHECK: PASS
FILE receipts/phase4/phase4-check.json
{
  "client_commit": "231fcfa7d66853ab80c46796727ed5cebf790cdf",
  "service_commit": "8deff5f518dbe6c30220977b498d82faca872366",
  "checks": {
    "service_tests_and_typecheck": true,
    "generated_types_match_fresh_generation": true,
    "control_edited_types_rejected": true,
    "client_scripts_parse": true,
    "control_broken_script_fails_parse": true,
    "gdunit_client_tests_pass": true,
    "control_gdunit_reports_failure": true,
    "completion_checker_unit_tests": true,
    "export_scan_and_exported_smoke_test": true,
    "scripted_runs_accepted_and_live_control_refused": true,
    "control_forged_records_rejected_against_service_attempt_log": true,
    "control_wrong_assertion_rejected": true,
    "benchmark_runs_and_records": true,
    "control_missing_bench_scene_refused": true
  },
  "verdict": "PASS",
  "note": "Benchmark numbers are record-only before L22 and vary with desktop load; level benchmarks need a quiet machine."
}
FILE receipts/phase4/run-harness.json
{
  "client_commit": "231fcfa7d66853ab80c46796727ed5cebf790cdf",
  "service_commit": "8deff5f518dbe6c30220977b498d82faca872366",
  "runs": {
    "p4-smoke": {
      "client_exit": 0,
      "accepted": true,
      "attempts_before": 0,
      "problems": []
    },
    "p4-negative": {
      "client_exit": 0,
      "accepted": true,
      "attempts_before": 4,
      "problems": []
    }
  },
  "control_live_service_refused": true,
  "verdict": "PASS"
}

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$p='"'tools/test_check_completion.py'; "'$lines=Get-Content -LiteralPath $p; for ($i=27;$i -lt $lines.Length;$i++) { '"'{0,4}: {1}' -f ("'$i+1),$lines[$i] }; $p='"'receipts/roundP10-codex.md'; "'$lines=Get-Content -LiteralPath $p -Tail 33; $lines' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 186ms:
  28: class CheckCompletionTests(unittest.TestCase):
  29:     def setUp(self):
  30:         self.dir = tempfile.mkdtemp()
  31:         self.run = os.path.join(self.dir, "run.json")
  32:         raw = json.dumps(SPEC).encode("utf-8")
  33:         with open(self.run, "wb") as f:
  34:             f.write(raw)
  35:         self.good = {
  36:             "run_id": "t1", "run_file_sha256": hashlib.sha256(raw).hexdigest(), "actions_run": 2,
  37:             "assertions_run": 3, "assertions_passed": 3, "checkpoints_hit": ["start", "end"],
  38:             "results": [{"assertion": SPEC["assertions"][0], "actual": "consequence", "passed": True},
  39:                         {"assertion": SPEC["assertions"][1], "actual": "permission-denied", "passed": True},
  40:                         {"assertion": SPEC["assertions"][2], "actual": 1, "passed": True}],
  41:             "commands_sent": [DECIDE, RAW],
  42:             "responses": [{"status": 200, "code": "", "reason": "", "replayed": False},
  43:                           {"status": 403, "code": "permission-denied", "reason": "unknown-actor", "replayed": False}],
  44:             "states": [S0, S1, S1], "final_state": S1,
  45:         }
  46:         self.evidence = {"events": [DECIDE], "audit": [{"seq": 1, "actor": "intruder", "commandId": "x", "reason": "unknown-actor"}], "state": S1,
  47:                          "attempts": [
  48:                              {"seq": 1, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": "accepted",
  49:                               "code": None, "reason": None, "status": 200, "state": S0},
  50:                              {"seq": 2, "kind": "command", "actor": "local-test-identity", "input": DECIDE, "control": None, "outcome": "accepted",
  51:                               "code": None, "reason": None, "status": 200, "state": S1},
  52:                              {"seq": 3, "kind": "command", "actor": "intruder", "input": RAW, "control": None, "outcome": "rejected",
  53:                               "code": "permission-denied", "reason": "unknown-actor", "status": 403, "state": S1}]}
  54: 
  55:     def write(self, obj, name="rec.json"):
  56:         p = os.path.join(self.dir, name)
  57:         with open(p, "w", encoding="utf-8") as f:
  58:             json.dump(obj, f)
  59:         return p
  60: 
  61:     def problems(self, mutate=None, ev_mutate=None, exit_code=0, before=0):
  62:         rec, ev = copy.deepcopy(self.good), copy.deepcopy(self.evidence)
  63:         if mutate:
  64:             mutate(rec)
  65:         if ev_mutate:
  66:             ev_mutate(ev)
  67:         return cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), exit_code, attempts_before=before)
  68: 
  69:     def test_consistent_record_accepted(self):
  70:         self.assertEqual(self.problems(), [])
  71: 
  72:     def test_review_p1_case_flipped_pass_flags_rejected(self):
  73:         def flip(r):  # a failed run whose flags say passed to "passed"
  74:             r["states"][1] = dict(S1, stage="briefing")
  75:             r["results"][0].update(actual="briefing", passed=True)
  76:         self.assertTrue(self.problems(flip))
  77: 
  78:     def test_stripped_details_rejected(self):
  79:         for key in ("results", "commands_sent", "responses", "states", "final_state"):
  80:             self.assertTrue(self.problems(lambda r, k=key: r.pop(k)), key)
  81:         self.assertTrue(self.problems(lambda r: r.update(results=[{"passed": True}] * 3)))
  82: 
  83:     def test_counts_and_checkpoints(self):
  84:         self.assertTrue(self.problems(lambda r: r.update(actions_run=1)))
  85:         self.assertTrue(self.problems(lambda r: r.update(assertions_passed=2)))
  86:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["end", "start"])))
  87:         self.assertTrue(self.problems(lambda r: r.update(checkpoints_hit=["start"])))
  88:         self.assertTrue(self.problems(lambda r: r["states"].pop()))
  89: 
  90:     def with_run_file(self, **changes):
  91:         """Write the run file with some SPEC keys changed; return (spec, its sha256)."""
  92:         spec = dict(SPEC, **changes)
  93:         raw = json.dumps(spec).encode("utf-8")
  94:         with open(self.run, "wb") as f:
  95:             f.write(raw)
  96:         return spec, hashlib.sha256(raw).hexdigest()
  97: 
  98:     def test_checkpoint_positions_must_be_reachable_and_hits_follow_position_order(self):
  99:         # Sweep finding: the checker never read after_action. A position the run can never reach is refused; so is a bool or fraction.
 100:         for after in (99, -5, 3, 0.5, "x", True):
 101:             _, sha = self.with_run_file(checkpoints=[{"name": "start", "after_action": 0}, {"name": "end", "after_action": after}])
 102:             rec = dict(copy.deepcopy(self.good), run_file_sha256=sha)
 103:             found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
 104:             self.assertTrue(any("checkpoint" in p and "after_action" in p for p in found), (after, found))
 105:         # The client records hits by position, then file order, so a run file listing them out of order has that expected order.
 106:         for after, hits, accepted in ((2.0, ["start", "end"], True), (2, ["end", "start"], False)):
 107:             _, sha = self.with_run_file(checkpoints=[{"name": "end", "after_action": after}, {"name": "start", "after_action": 0}])
 108:             rec = dict(copy.deepcopy(self.good), run_file_sha256=sha, checkpoints_hit=hits)
 109:             found = cc.check(self.run, self.write(rec), self.write(self.evidence, "ev.json"), 0, attempts_before=0)
 110:             self.assertEqual(found == [], accepted, (after, hits, found))
 111: 
 112:     def test_a_run_whose_own_command_ids_start_with_goto_is_accepted_but_a_forged_leading_event_is_not(self):
 113:         # Sweep finding: every event with a goto- id was taken as setup, so a run's own goto-... ids were counted twice.
 114:         _, sha = self.with_run_file(run_id="goto-t1")
 115: 
 116:         def rename(obj):
 117:             return json.loads(json.dumps(obj).replace('"t1-1"', '"goto-t1-1"'))
 118:         rec, ev = rename(self.good), rename(self.evidence)
 119:         rec.update(run_id="goto-t1", run_file_sha256=sha)
 120:         self.assertEqual(cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0), [])
 121:         ev["events"].insert(0, {"id": "forged"})
 122:         found = cc.check(self.run, self.write(rec), self.write(ev, "ev.json"), 0, attempts_before=0)
 123:         self.assertTrue(any("accepted-command log differs" in p for p in found), found)
 124: 
 125:     def test_record_for_a_different_or_edited_file(self):
 126:         self.assertTrue(self.problems(lambda r: r.update(run_file_sha256="0" * 64)))
 127:         self.assertTrue(self.problems(lambda r: r.update(run_id="other")))
 128: 
 129:     def test_raw_command_must_be_sent_exactly(self):
 130:         self.assertTrue(self.problems(lambda r: r["commands_sent"].__setitem__(1, dict(RAW, expectedRevision=1))))
 131: 
 132:     def test_client_exit_and_error(self):
 133:         self.assertTrue(self.problems(exit_code=1))
 134:         self.assertTrue(self.problems(lambda r: r.update(error="boom")))
 135: 
 136:     def test_record_must_match_service_evidence(self):
 137:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(state=S0)))
 138:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(events=[])))
 139:         self.assertTrue(self.problems(ev_mutate=lambda e: e.update(audit=[])))
 140:         self.assertTrue(self.problems(ev_mutate=lambda e: e["audit"][0].update(commandId="other")))
 141:         self.assertTrue(self.problems(lambda r: r["states"].__setitem__(1, dict(S1, history=[]))))
 142: 
 143:     # ---- binding to the service's attempt log (review P3 findings 8-10) ----
 144: 
 145:     def rejected_for(self, text, mutate=None, ev_mutate=None, before=0):
 146:         found = self.problems(mutate, ev_mutate, before=before)
 147:         self.assertTrue(any(text in p for p in found), f"expected a problem containing {text!r}, got {found}")
 148: 
 149:     def test_numbers_written_as_floats_are_the_same_numbers(self):
 150:         def floats(r):
 151:             r["states"][1] = dict(S1, revision=1.0)
 152:             r["states"][2] = dict(S1, revision=1.0)
 153:             r["final_state"] = dict(S1, revision=1.0)
 154:             r["commands_sent"][0] = dict(DECIDE, expectedRevision=0.0)
 155:         self.assertEqual(self.problems(floats, lambda e: e.update(state=dict(S1, revision=1.0))), [])
 156: 
 157:     def test_no_service_evidence_is_not_accepted_unless_explicitly_record_only(self):
 158:         self.assertTrue(any("no service evidence" in p for p in cc.check(self.run, self.write(self.good))))
 159:         self.assertEqual(cc.check(self.run, self.write(self.good), allow_no_evidence=True), [])
 160: 
 161:     def test_attempt_log_missing_or_not_contiguous(self):
 162:         self.rejected_for("no attempt log", ev_mutate=lambda e: e.pop("attempts"))
 163:         self.rejected_for("contiguous", ev_mutate=lambda e: e["attempts"][2].update(seq=9))
 164: 
 165:     def test_rejected_attempt_missing_from_the_service_log(self):
 166:         # The client says it sent two commands; the service logged only one after setup.
 167:         self.rejected_for("1 command attempts after setup", ev_mutate=lambda e: e["attempts"].pop())
 168: 
 169:     def test_extra_attempt_the_record_does_not_mention(self):
 170:         extra = {"seq": 4, "kind": "command", "actor": "local-test-identity", "input": {"id": "z"}, "control": None, "outcome": "rejected",
 171:                  "code": "invalid-command", "reason": None, "status": 400, "state": S1}
 172:         self.rejected_for("3 command attempts after setup", ev_mutate=lambda e: e["attempts"].append(extra))
 173: 
 174:     def test_typed_action_must_be_the_typed_command_the_run_file_asks_for(self):
 175:         def forge(choice=None, cid=None, rev=None, kind=None):
 176:             command = dict(DECIDE)
 177:             if choice: command["choice"] = choice
 178:             if cid: command["id"] = cid
 179:             if rev is not None: command["expectedRevision"] = rev
 180:             if kind: command["type"] = kind
 181:             def rec(r): r["commands_sent"][0] = command
 182:             def ev(e): e["attempts"][1]["input"] = command  # service saw the same forged command: only the run file can catch it
 183:             return rec, ev
 184:         for kwargs in ({"choice": "rush-response"}, {"cid": "t1-9"}, {"rev": 4}, {"kind": "reflect"}):
 185:             rec, ev = forge(**kwargs)
 186:             self.rejected_for("not what the run file's action requires", rec, ev)
 187: 
 188:     def test_service_must_have_received_what_the_record_says_was_sent(self):
 189:         self.rejected_for("received a different command", ev_mutate=lambda e: e["attempts"][1].update(input=dict(DECIDE, choice="rush-response")))
 190: 
 191:     def test_actor_must_match_the_run_file(self):
 192:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][1].update(actor="intruder"))
 193:         self.rejected_for("saw actor", ev_mutate=lambda e: e["attempts"][2].update(actor=None))
 194: 
 195:     def test_response_must_match_the_service(self):
 196:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(status=409))
 197:         self.rejected_for("recorded response", lambda r: r["responses"][1].update(reason="missing-role"))
 198:         self.rejected_for("recorded response", lambda r: r["responses"][0].update(replayed=True))
 199: 
 200:     def test_every_intermediate_state_must_match_the_service(self):
 201:         # Not in the history, so only the attempt binding can catch it.
 202:         self.rejected_for("state after the action", lambda r: r["states"].__setitem__(1, dict(S1, warehouse={"availableCapacity": 99})))
 203:         self.rejected_for("initial state", lambda r: r["states"].__setitem__(0, dict(S0, warehouse={"availableCapacity": 99})))
 204:         self.rejected_for("state after its last attempt", ev_mutate=lambda e: e.update(state=dict(S1, revision=7)))
 205: 
 206:     def test_setup_must_be_the_run_files_setup(self):
 207:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(input="complete"))
 208:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(outcome="rejected"))
 209:         self.rejected_for("setup control", ev_mutate=lambda e: e["attempts"][0].update(control="reset"))
 210: 
 211:     # ---- every attempt after the launch baseline is accounted for (review P4 finding 2) ----
 212: 
 213:     @staticmethod
 214:     def renumber(attempts):
 215:         for i, a in enumerate(attempts):
 216:             a["seq"] = i + 1
 217: 
 218:     def hidden_reflect(self):
 219:         return {"seq": 0, "kind": "command", "actor": "local-test-identity", "input": {"id": "hidden", "expectedRevision": 0, "type": "reflect"},
 220:                 "control": None, "outcome": "rejected", "code": "stage-conflict", "reason": None, "status": 409, "state": S0}
 221: 
 222:     def goto(self, outcome="accepted"):
 223:         return {"seq": 0, "kind": "control", "actor": None, "input": "briefing", "control": "goto", "outcome": outcome,
 224:                 "code": None, "reason": None, "status": 200, "state": S0}
 225: 
 226:     def test_the_review_p4_sequence_goto_hidden_reflect_goto_actions_is_rejected(self):
 227:         def forge(e):
 228:             a = e["attempts"]
 229:             e["attempts"] = [a[0], self.hidden_reflect(), self.goto(), a[1], a[2]]
 230:             self.renumber(e["attempts"])
 231:         found = self.problems(ev_mutate=forge)
 232:         self.assertTrue(any("privileged control after setup" in p for p in found), found)
 233:         self.assertTrue(any("4 command attempts after setup" in p for p in found), found)
 234: 
 235:     def test_a_stray_attempt_between_launch_and_setup_is_rejected(self):
 236:         def forge(e):
 237:             e["attempts"] = [self.hidden_reflect()] + e["attempts"]
 238:             self.renumber(e["attempts"])
 239:         self.rejected_for("first attempt after the client launched", ev_mutate=forge)
 240: 
 241:     def test_a_logged_transport_reject_of_a_control_after_setup_is_rejected(self):
 242:         def forge(e):
 243:             reject = dict(self.goto("rejected"), input=None, status=400, code="invalid-command")
 244:             e["attempts"].insert(1, reject)
 245:             self.renumber(e["attempts"])
 246:         self.rejected_for("privileged control after setup", ev_mutate=forge)
 247: 
 248:     def test_attempts_from_earlier_runs_before_the_baseline_are_not_this_runs(self):
 249:         def prepend(e):
 250:             e["attempts"] = [self.goto(), self.hidden_reflect(), self.goto()] + e["attempts"]
 251:             self.renumber(e["attempts"])
 252:         self.assertEqual(self.problems(ev_mutate=prepend, before=3), [])
 253:         self.rejected_for("privileged control after setup", ev_mutate=prepend, before=2)
 254: 
 255:     def test_a_baseline_is_required_and_must_fit_the_log(self):
 256:         rec, ev = self.write(self.good), self.write(self.evidence, "ev.json")
 257:         self.assertTrue(any("no attempt baseline" in p for p in cc.check(self.run, rec, ev)))
 258:         self.rejected_for("attempt baseline", before=9)
 259:         self.rejected_for("attempt baseline", before=-1)
 260:         self.rejected_for("no setup control", before=3)
 261: 
 262:     # ---- responses and assertions rest only on fields the service evidences (review P5 finding 3) ----
 263: 
 264:     def test_a_recorded_response_must_be_exactly_the_fields_the_service_binds(self):
 265:         self.rejected_for("not exactly the fields", lambda r: r["responses"][0].update(state={"stage": "invented-stage"}))
 266:         self.rejected_for("not exactly the fields", lambda r: r["responses"][0].pop("reason"))
 267:         self.rejected_for("not exactly the fields", lambda r: r["responses"].__setitem__(0, "x"))
 268: 
 269:     def forged_spec(self, inject):
 270:         spec = copy.deepcopy(SPEC)
 271:         spec["assertions"].append({"after_action": 1, "response": "state", "equals": {"stage": "invented-stage"}})
 272:         raw = json.dumps(spec).encode("utf-8")
 273:         with open(self.run, "wb") as f:
 274:             f.write(raw)
 275: 
 276:         def forge(r):
 277:             r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
 278:             r["assertions_run"] = r["assertions_passed"] = 4
 279:             if inject:
 280:                 r["responses"][0]["state"] = {"stage": "invented-stage"}
 281:             r["results"].append({"assertion": spec["assertions"][3], "actual": {"stage": "invented-stage"} if inject else None, "passed": inject})
 282:         return forge
 283: 
 284:     def test_the_review_p5_forgery_an_assertion_on_an_invented_response_field_is_rejected(self):
 285:         self.rejected_for("not exactly the fields", self.forged_spec(inject=True))
 286:         self.rejected_for("does not bind", self.forged_spec(inject=True))
 287:         self.rejected_for("does not bind", self.forged_spec(inject=False))
 288: 
 289:     # ---- equality is type-aware all the way down (review P6 finding 2) ----
 290: 
 291:     def test_a_nested_boolean_is_not_a_number(self):
 292:         self.assertFalse(cc._same({"a": 1}, {"a": True}))
 293:         self.assertFalse(cc._same([1], [True]))
 294:         self.assertFalse(cc._same({"a": [{"b": 0}]}, {"a": [{"b": False}]}))
 295:         self.assertTrue(cc._same({"a": 1.0}, {"a": 1}))
 296:         self.assertTrue(cc._same({"a": True}, {"a": True}))
 297: 
 298:     def nested_state(self, value):
 299:         return dict(S1, progression={"reflections": value})
 300: 
 301:     def with_nested(self, final):
 302:         def rec(r):
 303:             r["states"][1] = r["states"][2] = self.nested_state(1)
 304:             r["final_state"] = self.nested_state(final)
 305: 
 306:         def ev(e):
 307:             e["state"] = e["attempts"][1]["state"] = e["attempts"][2]["state"] = self.nested_state(1)
 308:         return rec, ev
 309: 
 310:     def test_a_final_state_that_differs_only_by_a_nested_boolean_is_rejected(self):
 311:         rec, ev = self.with_nested(1)
 312:         self.assertEqual(self.problems(rec, ev), [])  # the same state with the number is accepted, so the rejection below is the boolean alone
 313:         rec, ev = self.with_nested(True)
 314:         found = self.problems(rec, ev)
 315:         self.assertTrue(any("final_state differs" in p for p in found), found)
 316:         self.assertTrue(any("service state differs from the record's final state" in p for p in found), found)
 317: 
 318:     def test_an_assertion_or_recorded_actual_that_swaps_a_number_for_a_boolean_is_rejected(self):
 319:         rec, ev = self.with_nested(1)
 320:         spec = copy.deepcopy(SPEC)
 321:         spec["assertions"].append({"after_action": 2, "path": "progression", "equals": {"reflections": True}})
 322:         raw = json.dumps(spec).encode("utf-8")
 323:         with open(self.run, "wb") as f:
 324:             f.write(raw)
 325: 
 326:         def forged(r, actual):
 327:             rec(r)
 328:             r["run_file_sha256"] = hashlib.sha256(raw).hexdigest()
 329:             r["assertions_run"] = r["assertions_passed"] = 4
 330:             r["results"].append({"assertion": spec["assertions"][3], "actual": actual, "passed": True})
 331:         self.rejected_for("fails on recomputation", lambda r: forged(r, {"reflections": True}), ev)
 332:         spec["assertions"][3]["equals"] = {"reflections": 1}
 333:         raw = json.dumps(spec).encode("utf-8")
 334:         with open(self.run, "wb") as f:
 335:             f.write(raw)
 336:         self.assertEqual(self.problems(lambda r: forged(r, {"reflections": 1}), ev), [])
 337:         self.rejected_for("record's actual", lambda r: forged(r, {"reflections": True}), ev)
 338: 
 339:     # ---- a number JSON cannot carry loses its value in the evidence (review P7 finding 2) ----
 340: 
 341:     def test_a_non_finite_number_in_the_record_the_evidence_or_the_run_file_is_rejected(self):
 342:         self.assertEqual(self.problems(), [])  # the same inputs without it are accepted, so each rejection below is the number alone
 343:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=float("inf")))
 344:         self.rejected_for("service evidence holds a number JSON cannot carry exactly", ev_mutate=lambda e: e["attempts"][1]["input"].update(extra=float("nan")))
 345:         spec = copy.deepcopy(SPEC)
 346:         spec["actions"][1]["raw"]["extra"] = float("-inf")
 347:         with open(self.run, "wb") as f:
 348:             f.write(json.dumps(spec).encode("utf-8"))
 349:         found = cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)
 350:         self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in found), found)
 351:         with open(self.run, "wb") as f:  # restore the real run file: the run-file problem would otherwise come first
 352:             f.write(json.dumps(SPEC).encode("utf-8"))
 353:         # An integer beyond 2^53 is refused too: 1000000000000000100 and 1000000000000000128 are the same number in the service.
 354:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1000000000000000100))
 355:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2 ** 53)))
 356:         # A float with no fractional part is the same number as the integer (the checker already treats 1.0 as 1): same rule.
 357:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=1.0000000000000001e+18))
 358:         self.rejected_for("record holds a number JSON cannot carry exactly", lambda r: r["states"][1].update(extra=-(2.0 ** 53)))
 359:         self.assertEqual(self.problems(lambda r: [r["states"][1].update(extra=2 ** 53 - 1), r["states"][2].update(extra=2 ** 53 - 1),
 360:                                                   r.update(final_state=r["states"][2])], lambda e: [e["attempts"][1]["state"].update(extra=2 ** 53 - 1),
 361:                                                   e["attempts"][2]["state"].update(extra=2 ** 53 - 1), e["state"].update(extra=2 ** 53 - 1)]), [])
 362: 
 363:     def test_a_number_whose_written_digits_differ_from_its_value_is_rejected(self):
 364:         # 100.000000000000001 reads as 100.0 and 1e-400 as 0.0, so a file declaring them cannot say what was sent (review P10 finding 2).
 365:         def run_file_problems(literal):
 366:             spec = copy.deepcopy(SPEC)
 367:             spec["actions"][1]["raw"]["extra"] = "@@"
 368:             with open(self.run, "wb") as f:
 369:                 f.write(json.dumps(spec).replace('"@@"', literal).encode("utf-8"))
 370:             return cc.check(self.run, self.write(self.good), self.write(self.evidence, "ev.json"), attempts_before=0)
 371: 
 372:         def record_problems(literal):
 373:             rec = copy.deepcopy(self.good)
 374:             rec["states"][1]["extra"] = "@@"
 375:             path = os.path.join(self.dir, "rec_digits.json")
 376:             with open(self.run, "wb") as f:  # the real run file: a bad run file would otherwise be reported before the record
 377:                 f.write(json.dumps(SPEC).encode("utf-8"))
 378:             with open(path, "w", encoding="utf-8") as f:
 379:                 f.write(json.dumps(rec).replace('"@@"', literal))
 380:             return cc.check(self.run, path, self.write(self.evidence, "ev.json"), attempts_before=0)
 381:         for literal in ("100.000000000000001", "100.0000000000000000000000001", "1e-400", "-1e-400", "2.5e-324", "0.10000000000000001"):
 382:             self.assertTrue(any("run file holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
 383:             self.assertTrue(any("record holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)
 384:         # Numbers spelled exactly as their value are not refused, however JSON spells them.
 385:         for literal in ("0", "-0.0", "1.0", "0.1", "100.01", "1e-300", "5e-324", "1E2", "1.5e+2", "0.30000000000000004"):
 386:             self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in run_file_problems(literal)), literal)
 387:             self.assertFalse(any("holds a number JSON cannot carry exactly" in p for p in record_problems(literal)), literal)
 388: 
 389:     def raw_problems(self, run_text=None, rec_text=None, ev_text=None):
 390:         """Run the checker on files written from raw text, so JSON the Python parser dislikes can be tested."""
 391:         with open(self.run, "wb") as f:
 392:             f.write((run_text if run_text is not None else json.dumps(SPEC)).encode("utf-8"))
 393:         paths = []
 394:         for text, obj, name in ((rec_text, self.good, "rec_raw.json"), (ev_text, self.evidence, "ev_raw.json")):
 395:             paths.append(os.path.join(self.dir, name))
 396:             with open(paths[-1], "w", encoding="utf-8") as f:
 397:                 f.write(text if text is not None else json.dumps(obj))
 398:         return cc.check(self.run, paths[0], paths[1], 0, attempts_before=0)
 399: 
 400:     def test_a_file_that_cannot_be_read_one_way_is_refused_with_a_reason_never_a_crash(self):
 401:         # Sweep findings: Godot reads JSON that Python refuses, so the checker raised and run_harness.py aborted; repeated keys were accepted.
 402:         self.assertEqual(self.raw_problems(), [])  # the same inputs, plain, are accepted
 403:         spec = copy.deepcopy(SPEC)
 404:         spec["actions"][1]["raw"]["extra"] = "@@"
 405:         deep = json.dumps({"x": [[[[0]]]]}).replace("[[[[0]]]]", "[" * 40 + "0" + "]" * 40)
 406:         cases = [
 407:             ("run file repeats an object key", dict(run_text=json.dumps(SPEC).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "t1"'))),
 408:             ("run file unreadable", dict(run_text=json.dumps(SPEC)[:-1] + ",}")),
 409:             ("run file unreadable", dict(run_text="[" * 100000)),
 410:             ("run file is not an object", dict(run_text="[]")),
 411:             ("run file holds a number JSON cannot carry exactly", dict(run_text=json.dumps(spec).replace('"@@"', "0e99999999999999999999"))),
 412:             ("run file unreadable", dict(run_text=json.dumps(spec).replace('"@@"', "1" * 5000))),
 413:             ("run file nests deeper than 32", dict(run_text=json.dumps(spec).replace('"@@"', "[" * 40 + "0" + "]" * 40))),
 414:             ("record repeats an object key", dict(rec_text=json.dumps(self.good).replace('"run_id": "t1"', '"run_id": "t1", "run_id": "other"'))),
 415:             ("record nests deeper than 32", dict(rec_text=json.dumps(dict(self.good, deep=json.loads(deep))))),
 416:             ("service evidence is not an object", dict(ev_text="[]")),
 417:             ("service evidence unreadable", dict(ev_text="[" * 100000 + "]" * 100000)),
 418:         ]
 419:         for text, kwargs in cases:
 420:             found = self.raw_problems(**kwargs)
 421:             self.assertTrue(any(text in p for p in found), (text, found))
 422: 
 423:     def test_a_run_file_of_a_shape_the_checker_cannot_evaluate_is_refused_not_raised(self):
 424:         for changes in (dict(checkpoints=5), dict(checkpoints=[7]), dict(checkpoints=[{"after_action": 0}]), dict(actions=[1, 2]),
 425:                         dict(assertions=["x"]), dict(actions="abc")):
 426:             found = self.raw_problems(run_text=json.dumps(dict(SPEC, **changes)))
 427:             self.assertTrue(found, changes)
 428: 
 429:     def test_unreadable_inputs(self):
 430:         p = os.path.join(self.dir, "bad.json")
 431:         with open(p, "w") as f:
 432:             f.write("{not json")
 433:         self.assertTrue(cc.check(self.run, p))
 434:         self.assertTrue(cc.check(self.run, self.write(self.good), p))
 435: 
 436: 
 437: if __name__ == "__main__":
 438:     unittest.main()
1. **NOTE �?" P9 finding 2 is resolved at the service request boundary.** Input: `1e-400`, `0.10000000000000001`, or `100.000000000000001` sent directly over HTTP. Expected: reject without logging a rounded command value. Actual: fresh checks returned 400, logged a transport rejection with `input:null`, and preserved state. The [request guard](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:127) and [regression test](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:344) cover this. P9 note 7 is also resolved: the checker now rejects whole-number floats beyond the safe-integer limit at [line 54](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:54>).

2. **BLOCKING �?" The completion checker still accepts a run file whose written number differs from the performed command.** Input: a negative-run file declaring action 3�?Ts `availableCapacity` as `100.000000000000001`, with the correct file hash in the original completion record and entirely unchanged service evidence containing `100`. Expected: reject the command mismatch. Actual: the unmodified checker accepted with no problems. A second literal, `100.0000000000000000000000001`, also passed; the control `100.01` correctly rejected.

   [Run-file parsing](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:198>) rounds these literals to `100.0` before validation and comparison. Consequently, [command binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:176>) cannot detect the difference. The client likewise parses the file before constructing requests at [run_executor.gd:27](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/run_executor.gd:27>). The service�?Ts new guard protects request text, but cannot recover precision already lost upstream. Existing receipts and controls do not cover this case.

3. **NOTE �?" Accepted request values otherwise survive evidence serialization within the parsed JSON model.** Input: safe integers, representable decimals, `1e-300`, `5e-324`, nested arrays/objects, Unicode strings, escaped quotes, and number-shaped text inside strings. Expected: unchanged values in fetched evidence. Actual: fresh HTTP checks preserved them. Excessive nesting was rejected and logged. The relevant boundaries are [request validation](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:124) and [evidence serialization](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:178).

   Numeric-looking keys reorder under JavaScript enumeration; duplicate members use the last value; intentional `-0` normalization produces `0`. Thus evidence preserves parsed JSON meaning, rather than original spelling or wire order.

4. **NOTE �?" Export receipts support current console exclusion, with limited probe coverage.** Input: paired player/debug exports. Expected: clean player scan and failed player probes, with the same checks detecting the debug control. Actual: receipts show zero player path hits and eight false probe results, versus four debug path hits and eight true results. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:113>) enforces these outcomes.

   The known [probe omissions](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) remain: actual `--rw-run`, reset, goto and fixture execution. Additionally, forbidden-string scanning returned no hits even for the debug control; [its sensitivity](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:75>) is therefore unproven. No additional console route was found in scope.

5. **NOTE �?" Isolation, permissions and service authority are supported.** Input: live privileged routes, unknown actors, stale revisions, conflicting IDs and invalid fixtures. Expected: refusal or audited rejection without unauthorized changes. Actual: fresh checks confirmed live `/test/*` routes return 404, direct live controls throw, permission denials are audited, and invalid fixtures roll back atomically.

   [Normal commands reach the reducer after permission checks](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:163); [fixture/goto preparation replays normal commands](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:212). Reset restores the canonical initial world. Direct and HTTP parity tests include stale revisions and ID conflicts at [lines 37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233). Fresh direct parity/rebuild checks passed. No client-owned gameplay effect was found; [displayed state comes from service responses](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:49>). Other-role permissions remain outside the stated Phase 4 scope.

6. **NOTE �?" Completion binding works apart from finding 2 and the acknowledged limits.** Input: changed commands, actors, responses, intermediate states, setup, missing attempts or extra attempts. Expected: reject. Actual: all 31 checker unit tests and F8�?"F19 controls passed in fresh memory-only execution; original smoke and negative receipts also passed. [Attempt binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:123>) accounts for every attempt after the independently captured baseline.

   No additional HTTP command/control logging omission was found. Known limitations remain: [checkpoint positions](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:235>) are not bound, [missing paths equal null](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:93>), and [attempt snapshots remain mutable in process](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:121).

7. **NOTE �?" Performance evidence supports a separate, record-only benchmark.** Input: exported player, ten-second warm-up, thirty-second wall-clock measurement, recorded settings and a predefined 100 ms stall threshold. Expected: correct average and slowest-1% statistics, explicitly record-only before L22. Actual: the receipt records 6,318 frames over 30.002227 seconds, 210.58 average FPS, 93.44 1% low FPS and one stall. Independent average arithmetic matched; [tail calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:87>) and [record-only evaluation](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench.py:56>) are sound. Raw samples remain absent, preventing independent reconstruction of tail and stall aggregates.

8. **NOTE �?" Schema freshness is supported.** Input: current generated types and a deliberately edited consequence constant. Expected: accept current generation and reject the edit. Actual: receipts show both outcomes through [whole-file comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:34>); independent checks matched the schema digest, enums and required keys. The known [hardcoded schema version](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36) and [client-test coverage overstatement](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) remain notes.

9. **NOTE �?" Receipt PASS is narrower than the required assurance.** Input: the recorded overall PASS. Expected: evidence that completion accurately reflects the written run. Actual: finding 2 passes despite that mismatch. The known [fixed-port listener check](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:36>) also remains a provenance limitation. No spend, credential or publishing action was identified.

No files changed. Verification used memory-only checker/control execution and fresh local HTTP checks. Full Vitest/typecheck, Godot exports and benchmarks were not rerun.

VERDICT: BLOCKED

REVIEWED-HEAD: f71789b82d0ea1ab64dc9f13fda40ef2bf9e4009

codex
The current reader rejects the exact P10 numeric example, and the receipts include a matching F20 control. I’m now checking alternate JSON spellings and changes to commands, responses, setup, states, and attempts. The export, service, and benchmark reviews have found no new blocker so far.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import builtins, io, os, sys, tempfile, unittest
sys.path.insert(0, 'tools')
import test_check_completion as tc
import forgery_controls as fc
real_open = builtins.open
files = {}
counter = [0]
def mkdtemp(*args, **kwargs):
    counter[0] += 1
    return 'mem-case-' + str(counter[0])
class MemBytes(io.BytesIO):
    def __init__(self, path, initial, save):
        super().__init__(initial); self.path=path; self.save=save
    def close(self):
        if self.save and not self.closed: files[self.path]=self.getvalue()
        super().close()
class MemText(io.StringIO):
    def __init__(self, path, initial, save):
        super().__init__(initial); self.path=path; self.save=save
    def close(self):
        if self.save and not self.closed: files[self.path]=self.getvalue().encode('utf-8')
        super().close()
def memory_open(path, mode='r', *args, **kwargs):
    path=os.fspath(path)
    virtual=path.startswith('mem-case-')
    if not virtual:
        if any(c in mode for c in 'wax+'): raise PermissionError('review disallows disk writes')
        return real_open(path, mode, *args, **kwargs)
    writing=any(c in mode for c in 'wax+')
    if not writing and path not in files: raise FileNotFoundError(path)
    data=b'' if writing else files[path]
    return MemBytes(path,data,writing) if 'b' in mode else MemText(path,data.decode('utf-8'),writing)
tempfile.mkdtemp=mkdtemp
builtins.open=memory_open
suite=unittest.defaultTestLoader.loadTestsFromTestCase(tc.CheckCompletionTests)
result=unittest.TextTestRunner(verbosity=1).run(suite)
control_exit=fc.main(['forgery_controls.py','receipts/phase4'])
print('MEMORY-ONLY verification:',result.testsRun,'unit tests; control exit',control_exit,'; disk writes: 0')
if not result.wasSuccessful() or control_exit: sys.exit(1)
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 326ms:
....................................
----------------------------------------------------------------------
Ran 36 tests in 0.048s

OK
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
MEMORY-ONLY verification: 36 unit tests; control exit 0 ; disk writes: 0

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$paths=@('"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts','D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts'); foreach ("'$p in $paths) { Write-Output "FILE $p"; $n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 256ms:
FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts
   1: /**
   2:  * UNI-2951: local HTTP transport for the world service, used by the Godot client and the harness.
   3:  * Bound to loopback only. The Godot client sends commands; it never sends state.
   4:  *
   5:  * Routes (both modes):  GET /health   GET /world   POST /command
   6:  * Routes (test mode):   POST /test/reset   POST /test/fixture {commands}   POST /test/goto {stage}   GET /test/evidence
   7:  * POST /command requires the x-rw-actor header naming a known identity holding the scenario's role.
   8:  * In live mode the /test/* routes are not mounted at all (404), and the service object refuses them too.
   9:  * GET /test/evidence returns the accepted-command log, the permission-denial audit, the attempt log (every
  10:  * attempt incl. rejected ones, unparseable or oversized bodies, on commands and on privileged controls) and the current state.
  11:  */
  12: import { createServer, type IncomingMessage, type Server, type ServerResponse } from 'node:http'
  13: import type { AddressInfo } from 'node:net'
  14: import { PrivilegedControlRefused, statusFor, WorldService, type ServiceMode } from './world-service'
  15: 
  16: export { statusFor }
  17: 
  18: const LOOPBACK = new Set(['127.0.0.1', '::1'])
  19: const MAX_BODY = 16 * 1024
  20: 
  21: export interface WorldServerOptions {
  22:   mode: ServiceMode
  23:   host?: string
  24:   port?: number
  25: }
  26: 
  27: export interface RunningWorldServer {
  28:   server: Server
  29:   service: WorldService
  30:   url: string
  31:   close(): Promise<void>
  32: }
  33: 
  34: function send(res: ServerResponse, status: number, body: unknown, mode: ServiceMode): void {
  35:   const text = JSON.stringify(body)
  36:   res.writeHead(status, {
  37:     'content-type': 'application/json; charset=utf-8',
  38:     'cache-control': 'no-store',
  39:     'x-rw-service-mode': mode,
  40:   })
  41:   res.end(text)
  42: }
  43: 
  44: /** Commands in this game are flat; anything nested deeper than this is not a command. */
  45: const MAX_DEPTH = 32
  46: 
  47: /**
  48:  * True if a parsed body holds a value the attempt evidence could not return exactly: a non-finite number (1e400
  49:  * parses to Infinity and serialises as null), an integer beyond 2^53 (two different literals become the same
  50:  * number), or nesting deeper than MAX_DEPTH (deep bodies overflow the stack after the attempt began, leaving a 500
  51:  * with no logged attempt).
  52:  */
  53: function hasUnrepresentableValue(root: unknown): boolean {
  54:   const pending: Array<[unknown, number]> = [[root, 0]]
  55:   while (pending.length > 0) {
  56:     const [value, depth] = pending.pop() as [unknown, number]
  57:     if (typeof value === 'number' && (!Number.isFinite(value) || (Number.isInteger(value) && !Number.isSafeInteger(value)))) return true
  58:     if (value && typeof value === 'object') {
  59:       if (depth >= MAX_DEPTH) return true
  60:       for (const child of Object.values(value)) pending.push([child, depth + 1])
  61:     }
  62:   }
  63:   return false
  64: }
  65: 
  66: const NUMBER_TOKEN = /-?(?:0|[1-9]\d*)(?:\.\d+)?(?:[eE][+-]?\d+)?/y
  67: 
  68: /** A number's value as digits and a power of ten with trailing zeros removed, so 1.50e2 and 150 compare equal. Zero is "0". */
  69: function decimalForm(literal: string): string {
  70:   const [, sign, whole, fraction = '', exponent = '0'] = /^(-?)(\d+)(?:\.(\d+))?(?:[eE]([+-]?\d+))?$/.exec(literal) as RegExpExecArray
  71:   const digits = (whole + fraction).replace(/^0+/, '')
  72:   if (digits === '') return '0'
  73:   const trimmed = digits.replace(/0+$/, '')
  74:   return `${sign}${trimmed}e${Number(exponent) - fraction.length + digits.length - trimmed.length}`
  75: }
  76: 
  77: /**
  78:  * True if the request text holds a number that the parsed value does not spell exactly: 1e-400 reads as 0 and
  79:  * 0.10000000000000001 as 0.1, so the evidence would hold a different number than the one sent. Numbers inside
  80:  * strings are text, not numbers, and are skipped. Call only on text that JSON.parse accepted.
  81:  */
  82: function holdsInexactNumber(text: string): boolean {
  83:   let i = 0
  84:   while (i < text.length) {
  85:     const ch = text[i]
  86:     if (ch === '"') {
  87:       i++
  88:       while (text[i] !== '"') i += text[i] === '\\' ? 2 : 1
  89:       i++
  90:     } else if (ch === '-' || (ch >= '0' && ch <= '9')) {
  91:       NUMBER_TOKEN.lastIndex = i
  92:       const token = (NUMBER_TOKEN.exec(text) as RegExpExecArray)[0]
  93:       const value = Number(token)
  94:       if (!Number.isFinite(value) || decimalForm(token) !== decimalForm(JSON.stringify(value))) return true
  95:       i += token.length
  96:     } else {
  97:       i++
  98:     }
  99:   }
 100:   return false
 101: }
 102: 
 103: function readJson(req: IncomingMessage): Promise<{ ok: true; value: unknown } | { ok: false; status: number }> {
 104:   return new Promise(resolve => {
 105:     const chunks: Buffer[] = []
 106:     let size = 0
 107:     let done = false
 108:     req.on('data', (chunk: Buffer) => {
 109:       if (done) return
 110:       size += chunk.length
 111:       if (size > MAX_BODY) {
 112:         done = true
 113:         resolve({ ok: false, status: 413 })
 114:         req.resume()
 115:         return
 116:       }
 117:       chunks.push(chunk)
 118:     })
 119:     req.on('end', () => {
 120:       if (done) return
 121:       done = true
 122:       try {
 123:         // Strict decoding: bytes that are not valid UTF-8 would otherwise become U+FFFD and be logged as if they were sent.
 124:         const text = new TextDecoder('utf-8', { fatal: true, ignoreBOM: true }).decode(Buffer.concat(chunks))
 125:         const value: unknown = JSON.parse(text)
 126:         // Refuse what the evidence could not return exactly, so what the attempt log holds is what was sent.
 127:         resolve(hasUnrepresentableValue(value) || holdsInexactNumber(text) ? { ok: false, status: 400 } : { ok: true, value })
 128:       } catch {
 129:         resolve({ ok: false, status: 400 })
 130:       }
 131:     })
 132:     req.on('error', () => {
 133:       if (!done) {
 134:         done = true
 135:         resolve({ ok: false, status: 400 })
 136:       }
 137:     })
 138:   })
 139: }
 140: 
 141: /** The acting identity comes from the x-rw-actor header. Missing or unknown actors are denied and audited. */
 142: export const ACTOR_HEADER = 'x-rw-actor'
 143: 
 144: function actorOf(req: IncomingMessage): string | null {
 145:   const value = req.headers[ACTOR_HEADER]
 146:   return typeof value === 'string' ? value : null
 147: }
 148: 
 149: export function startWorldServer(options: WorldServerOptions): Promise<RunningWorldServer> {
 150:   const mode = options.mode
 151:   const host = options.host ?? '127.0.0.1'
 152:   if (!LOOPBACK.has(host)) {
 153:     return Promise.reject(new Error(`world service binds to loopback only (got ${host})`))
 154:   }
 155:   const service = new WorldService(mode)
 156: 
 157:   const server = createServer(async (req, res) => {
 158:     const path = (req.url ?? '/').split('?')[0]
 159:     try {
 160:       if (req.method === 'GET' && path === '/health') {
 161:         return send(res, 200, { mode, schemaVersion: 1, scenarioVersion: service.current.scenarioVersion }, mode)
 162:       }
 163:       if (req.method === 'GET' && path === '/world') {
 164:         return send(res, 200, { ok: true, state: service.current }, mode)
 165:       }
 166:       if (req.method === 'POST' && path === '/command') {
 167:         const body = await readJson(req)
 168:         if (!body.ok) {
 169:           service.recordTransportReject(actorOf(req), body.status)
 170:           return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 171:         }
 172:         const result = service.handle(body.value, actorOf(req))
 173:         return send(res, statusFor(result), result, mode)
 174:       }
 175:       if (path.startsWith('/test/')) {
 176:         if (mode !== 'test') return send(res, 404, { ok: false, code: 'not-found' }, mode)
 177:         if (req.method === 'GET' && path === '/test/evidence') {
 178:           // Independent evidence for the run checker: what the service accepted, denied and attempted (every attempt, with its state).
 179:           return send(res, 200, { ok: true, events: service.events, audit: service.audit, attempts: service.attempts, state: service.current }, mode)
 180:         }
 181:         if (req.method !== 'POST') return send(res, 405, { ok: false, code: 'method-not-allowed' }, mode)
 182:         const body = await readJson(req)
 183:         if (!body.ok) {
 184:           // Transport failures on a privileged control are attempts too: log them before answering.
 185:           if (path === '/test/reset') service.recordControlTransportReject('reset', body.status)
 186:           else if (path === '/test/fixture') service.recordControlTransportReject('fixture', body.status)
 187:           else if (path === '/test/goto') service.recordControlTransportReject('goto', body.status)
 188:           return send(res, body.status, { ok: false, code: 'invalid-command', state: service.current }, mode)
 189:         }
 190:         const value = (body.value ?? {}) as Record<string, unknown>
 191:         if (path === '/test/reset') return send(res, 200, { ok: true, state: service.testReset() }, mode)
 192:         if (path === '/test/fixture') {
 193:           const result = service.testLoadFixture(value.commands as unknown[])
 194:           return send(res, statusFor(result), result, mode)
 195:         }
 196:         if (path === '/test/goto') {
 197:           const result = service.testGoto(value.stage)
 198:           return send(res, statusFor(result), result, mode)
 199:         }
 200:         return send(res, 404, { ok: false, code: 'not-found' }, mode)
 201:       }
 202:       return send(res, 404, { ok: false, code: 'not-found' }, mode)
 203:     } catch (error) {
 204:       if (error instanceof PrivilegedControlRefused) return send(res, 403, { ok: false, code: 'privileged-refused' }, mode)
 205:       return send(res, 500, { ok: false, code: 'internal-error' }, mode)
 206:     }
 207:   })
 208: 
 209:   return new Promise((resolve, reject) => {
 210:     server.once('error', reject)
 211:     server.listen(options.port ?? 0, host, () => {
 212:       const address = server.address() as AddressInfo
 213:       const shownHost = address.family === 'IPv6' ? `[${address.address}]` : address.address
 214:       resolve({
 215:         server,
 216:         service,
 217:         url: `http://${shownHost}:${address.port}`,
 218:         close: () => new Promise<void>((done, fail) => server.close(err => (err ? fail(err) : done()))),
 219:       })
 220:     })
 221:   })
 222: }
FILE D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts
   1: /**
   2:  * UNI-2951 Phase 4: headless, event-sourced world service around the UNI-2774 reducer.
   3:  * Rules live ONLY in the service: ../scenario (reduceWorld) for world rules, and the permission check
   4:  * below for who may send a command. The service keeps an append-only log of accepted commands, can
   5:  * rebuild state from that log, and records an audit entry for every permission denial. A separate attempt
   6:  * log records EVERY command and control attempt (accepted, replayed or rejected) with actor, outcome, HTTP
   7:  * status and the state after it, so a client's record of a run can be checked against what the service saw.
   8:  * It never accepts state from a client.
   9:  *
  10:  * Identity: one local TEST identity only (BRIEF decision 9). No real identity, no credentials.
  11:  *
  12:  * Two modes:
  13:  *  - 'live': normal commands only. Privileged controls do not exist.
  14:  *  - 'test': the isolated test service. Privileged controls: reset (back to the initial world, with an
  15:  *    empty log), and fixture/goto, which replay ORDINARY commands through the same permission and
  16:  *    reducer checks. No control can write arbitrary state.
  17:  */
  18: import { createWorld, reduceWorld, replayWorld, type Stage, type WorldResult, type WorldState } from '../scenario'
  19: 
  20: export type ServiceMode = 'live' | 'test'
  21: 
  22: export interface Identity {
  23:   readonly id: string
  24:   readonly roles: readonly string[]
  25: }
  26: 
  27: /** The single local test identity used for the build. Fictional. */
  28: export const LOCAL_TEST_IDENTITY: Identity = Object.freeze({ id: 'local-test-identity', roles: Object.freeze(['technician']) })
  29: 
  30: export interface AuditEntry {
  31:   readonly seq: number
  32:   readonly actor: string | null
  33:   readonly commandId: string | null
  34:   readonly reason: 'unknown-actor' | 'missing-role'
  35: }
  36: 
  37: export type ServiceResult =
  38:   | WorldResult
  39:   | { ok: false; code: 'permission-denied'; reason: AuditEntry['reason']; state: WorldState }
  40: 
  41: /** HTTP status for a result. 200 accepted or idempotent replay; 400 bad command; 403 permission; 409 conflicts. */
  42: export function statusFor(result: { ok: boolean; code?: string }): number {
  43:   if (result.ok) return 200
  44:   if (result.code === 'invalid-command') return 400
  45:   if (result.code === 'permission-denied') return 403
  46:   return 409
  47: }
  48: 
  49: /**
  50:  * One entry per attempt, accepted OR rejected, in arrival order (append-only, never cleared, not even by reset).
  51:  * `command` entries are every command the service received (including permission denials, malformed bodies and
  52:  * idempotent replays); `control` entries are the privileged test controls (reset, fixture, goto). `state` is the
  53:  * world state the service held after the attempt. The test evidence route returns this log so a client's own
  54:  * record of a run can be checked against it field for field.
  55:  */
  56: export interface AttemptEntry {
  57:   readonly seq: number
  58:   readonly kind: 'command' | 'control'
  59:   /** The acting identity for a command (null when none was sent); null for controls. */
  60:   readonly actor: string | null
  61:   /** The command exactly as received (null when the body could not be parsed); the argument for a control. */
  62:   readonly input: unknown
  63:   /** 'reset' | 'fixture' | 'goto' for controls; null for commands. */
  64:   readonly control: 'reset' | 'fixture' | 'goto' | null
  65:   readonly outcome: 'accepted' | 'replayed' | 'rejected'
  66:   readonly code: string | null
  67:   readonly reason: string | null
  68:   readonly status: number
  69:   readonly state: WorldState
  70: }
  71: 
  72: export class PrivilegedControlRefused extends Error {
  73:   constructor() {
  74:     super('privileged control refused: only the isolated test service accepts it')
  75:     this.name = 'PrivilegedControlRefused'
  76:   }
  77: }
  78: 
  79: /** Canonical command path used by the test-only `goto` control. Ordinary commands, nothing else. */
  80: const GOTO_PATH: Record<Stage, readonly unknown[]> = {
  81:   briefing: [],
  82:   consequence: [{ id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' }],
  83:   reflected: [
  84:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
  85:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
  86:   ],
  87:   complete: [
  88:     { id: 'goto-decide', expectedRevision: 0, type: 'decide', choice: 'seek-support' },
  89:     { id: 'goto-reflect', expectedRevision: 1, type: 'reflect' },
  90:     { id: 'goto-complete', expectedRevision: 2, type: 'complete' },
  91:   ],
  92: }
  93: 
  94: export class WorldService {
  95:   private state: WorldState = createWorld()
  96:   private readonly log: unknown[] = []
  97:   private readonly auditLog: AuditEntry[] = []
  98:   private readonly attemptLog: AttemptEntry[] = []
  99:   private readonly identities: ReadonlyMap<string, Identity>
 100: 
 101:   constructor(readonly mode: ServiceMode, identities: readonly Identity[] = [LOCAL_TEST_IDENTITY]) {
 102:     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
 103:     this.identities = new Map(identities.map(identity => [identity.id, identity]))
 104:   }
 105: 
 106:   get current(): WorldState {
 107:     return this.state
 108:   }
 109: 
 110:   /** Copy of the accepted-command log (the event stream). */
 111:   get events(): readonly unknown[] {
 112:     return this.log.slice()
 113:   }
 114: 
 115:   /** Copy of the permission-denial audit log. */
 116:   get audit(): readonly AuditEntry[] {
 117:     return this.auditLog.slice()
 118:   }
 119: 
 120:   /** Copy of the attempt log: every command and control attempt, accepted or rejected, with the state after it. */
 121:   get attempts(): readonly AttemptEntry[] {
 122:     return this.attemptLog.slice()
 123:   }
 124: 
 125:   /**
 126:    * Normal command path: permission check, then reduceWorld with identical semantics.
 127:    * The acting identity must exist and hold the role the scenario is played in (state.role).
 128:    * Accepted commands are appended to the log; denials are appended to the audit log; every attempt
 129:    * (including rejected ones) is appended to the attempt log.
 130:    */
 131:   handle(input: unknown, actor: unknown): ServiceResult {
 132:     const result = this.decide(input, actor)
 133:     this.recordAttempt('command', typeof actor === 'string' ? actor : null, input, null, result)
 134:     return result
 135:   }
 136: 
 137:   /** A request that failed before it became a command (unparseable or oversized body). Logged, changes nothing. */
 138:   recordTransportReject(actor: unknown, status: number): void {
 139:     this.recordAttempt('command', typeof actor === 'string' ? actor : null, null, null,
 140:       { ok: false, code: 'invalid-command', state: this.state }, status)
 141:   }
 142: 
 143:   /** A privileged control request that failed before it ran (unparseable or oversized body). Logged, changes nothing. */
 144:   recordControlTransportReject(control: NonNullable<AttemptEntry['control']>, status: number): void {
 145:     this.requireTest()
 146:     this.recordAttempt('control', null, null, control, { ok: false, code: 'invalid-command', state: this.state }, status)
 147:   }
 148: 
 149:   private decide(input: unknown, actor: unknown): ServiceResult {
 150:     const identity = typeof actor === 'string' ? this.identities.get(actor) : undefined
 151:     const reason: AuditEntry['reason'] | null = !identity
 152:       ? 'unknown-actor'
 153:       : identity.roles.includes(this.state.role)
 154:         ? null
 155:         : 'missing-role'
 156:     if (reason) {
 157:       const commandId = input && typeof input === 'object' && typeof (input as { id?: unknown }).id === 'string'
 158:         ? (input as { id: string }).id
 159:         : null
 160:       this.auditLog.push(Object.freeze({ seq: this.auditLog.length + 1, actor: typeof actor === 'string' ? actor : null, commandId, reason }))
 161:       return { ok: false, code: 'permission-denied', reason, state: this.state }
 162:     }
 163:     const result = reduceWorld(this.state, input)
 164:     if (result.ok && !result.replayed) {
 165:       this.log.push(result.state.history[result.state.history.length - 1])
 166:       this.state = result.state
 167:     }
 168:     return result
 169:   }
 170: 
 171:   private recordAttempt(kind: AttemptEntry['kind'], actor: string | null, input: unknown, control: AttemptEntry['control'],
 172:     result: ServiceResult, status: number = statusFor(result)): void {
 173:     const entry: AttemptEntry = {
 174:       seq: this.attemptLog.length + 1,
 175:       kind,
 176:       actor,
 177:       input: input === undefined ? null : structuredClone(input),
 178:       control,
 179:       outcome: !result.ok ? 'rejected' : result.replayed ? 'replayed' : 'accepted',
 180:       code: result.ok ? null : result.code,
 181:       reason: !result.ok && result.code === 'permission-denied' ? result.reason : null,
 182:       status,
 183:       state: structuredClone(result.state),
 184:     }
 185:     this.attemptLog.push(Object.freeze(entry))
 186:   }
 187: 
 188:   /** Rebuild from the log alone. Must equal `current` (determinism check). */
 189:   rebuild(): WorldResult {
 190:     return replayWorld(this.log)
 191:   }
 192: 
 193:   // ---- privileged controls: isolated test service only ----
 194: 
 195:   /** Return to the initial world with an empty log. Writes no state other than the initial world. */
 196:   testReset(): WorldState {
 197:     this.requireTest()
 198:     this.state = createWorld()
 199:     this.log.length = 0
 200:     this.recordAttempt('control', null, null, 'reset', { ok: true, state: this.state, replayed: false })
 201:     return this.state
 202:   }
 203: 
 204:   /** Load a fixture by replaying ordinary commands, as the local test identity, from a fresh world. All-or-nothing. */
 205:   testLoadFixture(commands: readonly unknown[]): ServiceResult {
 206:     this.requireTest()
 207:     const result = this.loadFixture(commands)
 208:     this.recordAttempt('control', null, commands, 'fixture', result)
 209:     return result
 210:   }
 211: 
 212:   private loadFixture(commands: readonly unknown[]): ServiceResult {
 213:     if (!Array.isArray(commands)) return { ok: false, code: 'invalid-command', state: this.state }
 214:     const trial = new WorldService('test', [...this.identities.values()])
 215:     for (const command of commands) {
 216:       const result = trial.handle(command, LOCAL_TEST_IDENTITY.id)
 217:       if (!result.ok) return { ...result, state: this.state }
 218:     }
 219:     this.state = trial.state
 220:     this.log.length = 0
 221:     this.log.push(...trial.log)
 222:     return { ok: true, state: this.state, replayed: false }
 223:   }
 224: 
 225:   testGoto(stage: unknown): ServiceResult {
 226:     this.requireTest()
 227:     const result: ServiceResult = typeof stage !== 'string' || !Object.prototype.hasOwnProperty.call(GOTO_PATH, stage)
 228:       ? { ok: false, code: 'invalid-command', state: this.state }
 229:       : this.loadFixture(GOTO_PATH[stage as Stage])
 230:     this.recordAttempt('control', null, stage, 'goto', result)
 231:     return result
 232:   }
 233: 
 234:   private requireTest(): void {
 235:     if (this.mode !== 'test') throw new PrivilegedControlRefused()
 236:   }
 237: }

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n '"'^import|''^export|freeze|structuredClone'"' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/scenario.ts'; node --version; rg -n 'JSON|number|Unicode|utf|duplicate|precision|deep|value|1e|5e|9007|safe|literal' 'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts'" in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import sys
sys.path.insert(0,'tools')
import check_completion as cc
try:
    print(cc.check('client/harness/runs/__review_missing__.json','receipts/phase4/p4-smoke.record.json','receipts/phase4/p4-smoke.service-evidence.json',attempts_before=0))
except Exception as e:
    print('MISSING RUN FILE:',type(e).__name__,str(e))
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 229ms:
MISSING RUN FILE: FileNotFoundError [Errno 2] No such file or directory: 'client/harness/runs/__review_missing__.json'

 succeeded in 519ms:
7:export type Choice = 'seek-support' | 'rush-response'
8:export type Stage = 'briefing' | 'consequence' | 'reflected' | 'complete'
9:export type WorldCommand = Readonly<
17:export interface WorldState {
34:export type WorldResult =
38:function freezeWorld(state: WorldState): WorldState {
39:  Object.freeze(state.warehouse)
40:  Object.freeze(state.progression)
41:  if (state.consequence) Object.freeze(state.consequence)
42:  state.history.forEach(Object.freeze)
43:  Object.freeze(state.history)
44:  return Object.freeze(state)
47:export function createWorld(): WorldState {
48:  return freezeWorld({
86:export function reduceWorld(state: WorldState, input: unknown): WorldResult {
118:    state: freezeWorld({
129:export function replayWorld(commands: readonly unknown[]): WorldResult {
v22.16.0
7:const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
8:const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
9:const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })
58:  it('a client-supplied effect value is rejected and changes nothing (NEG-2a shape)', () => {
210:      body: typeof body === 'string' ? body : JSON.stringify(body),
234:    for (const commands of Object.values(SEQUENCES)) {
240:        expect(body).toEqual(JSON.parse(JSON.stringify(expected[i])))
244:      expect(world.state).toEqual(JSON.parse(JSON.stringify(running.service.current)))
276:    expect((await post('/command', JSON.stringify({ pad: 'x'.repeat(20_000) }))).status).toBe(413)
290:    expect((await post('/test/goto', JSON.stringify({ stage: 'x'.repeat(20_000) }))).status).toBe(413)
302:  it('refuses a body holding a number JSON cannot carry (1e400 parses to Infinity), so no evidence is lost on the way out (review P7 finding 2)', async () => {
304:    const overflow = '{"id":"o","expectedRevision":0,"type":"decide","choice":"seek-support","availableCapacity":1e400}'
306:    expect((await post('/test/goto', '{"stage":1e999}')).status).toBe(400)
309:    expect(evidence.attempts.map((a: { kind: string; control: string | null; input: unknown; outcome: string; status: number }) =>
314:    // The attempt log survives a JSON round trip unchanged: nothing in it was Infinity or NaN.
315:    expect(JSON.parse(JSON.stringify(running.service.attempts))).toEqual(running.service.attempts.map(a => JSON.parse(JSON.stringify(a))))
318:  it('refuses integers beyond 2^53 and deeply nested bodies as logged attempts, never a 500 with no log (review P8 attempt)', async () => {
321:    // Two different literals that parse to the same double must not both be accepted: the evidence could not tell them apart.
324:    expect((await post('/command', body('9007199254740993'))).status).toBe(400)
344:  it('refuses a number whose text the parsed value cannot return exactly (underflow, long decimals) and accepts exact ones (review P9 finding 2)', async () => {
348:    // 1e-400 reads as 0 and 0.10000000000000001 as 0.1: the evidence would hold a different number than the one sent.
349:    const lossy = ['1e-400', '-1e-400', '2.5e-324', '0.10000000000000001', '1.0000000000000001', '0.30000000000000004000001']
354:    // Numbers whose text is exactly their value still reach the service, spelled any way JSON allows.
355:    const exact = ['0', '-0', '1.0', '0.1', '1e-300', '5e-324', '0.30000000000000004', '9007199254740991', '1E2', '1.5e+2']
360:    // A number-shaped text inside a string is not a number: it is held as the text it is.
361:    const text = 'x 1e-400 \\" 0.10000000000000001'
363:    expect(last()).toMatchObject({ kind: 'command', input: { choice: 'x 1e-400 " 0.10000000000000001' } })
373:    expect(evidence.attempts.map((a: { kind: string; actor: string | null; outcome: string; status: number }) => [a.kind, a.actor, a.outcome, a.status])).toEqual([

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import { readFileSync } from 'node:fs';
import { stripTypeScriptTypes } from 'node:module';
import assert from 'node:assert/strict';
const root='D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/';
const url=(code)=>'data:text/javascript;base64,'+Buffer.from(code).toString('base64');
const scenarioUrl=url(stripTypeScriptTypes(readFileSync(root+'scenario.ts','utf8')));
const worldUrl=url(stripTypeScriptTypes(readFileSync(root+'service/world-service.ts','utf8')).replace(\"'../scenario'\",JSON.stringify(scenarioUrl)));
const httpUrl=url(stripTypeScriptTypes(readFileSync(root+'service/http-server.ts','utf8')).replace(\"'./world-service'\",JSON.stringify(worldUrl)));
const {startWorldServer}=await import(httpUrl);
const running=await startWorldServer({mode:'test'});
let passed=0;
const post=async text=>{ const r=await fetch(running.url+'/command',{method:'POST',headers:{'content-type':'application/json','x-rw-actor':'local-test-identity'},body:text}); assert.equal(r.status,400); return r; };
const envelope=literal=>'{\"id\":\"fidelity\",\"expectedRevision\":0,\"type\":\"decide\",\"choice\":\"seek-support\",\"availableCapacity\":'+literal+'}';
try {
 await fetch(running.url+'/test/goto',{method:'POST',headers:{'content-type':'application/json'},body:'{\"stage\":\"briefing\"}'});
 const exact=['0','-0.0','1','1.0','-9007199254740991','9007199254740991','100.01','0.1','1E2','1.5e+2','1e-300','5e-324','0.30000000000000004'];
 for (const literal of exact){ const text=envelope(literal); await post(text); const evidence=await (await fetch(running.url+'/test/evidence')).json(); assert.deepEqual(evidence.attempts.at(-1).input,JSON.parse(text)); assert.deepEqual(evidence.attempts.at(-1),JSON.parse(JSON.stringify(running.service.attempts.at(-1)))); passed++; }
 const lossy=['100.000000000000001','100.0000000000000000000000001','1e-400','-1e-400','2.5e-324','0.10000000000000001','1e400','9007199254740992','9007199254740993','1E100'];
 for(const literal of lossy){ await post(envelope(literal)); const evidence=await (await fetch(running.url+'/test/evidence')).json(); assert.equal(evidence.attempts.at(-1).input,null); passed++; }
 for(const value of ['café 漢字 😀 \"quote\" \\\\ slash 1e-400',{'10':'ten','2':'two',z:[true,null,{a:'雪'}],a:100.01},[[['nest']]]]){ const text=envelope(JSON.stringify(value)); await post(text); const evidence=await (await fetch(running.url+'/test/evidence')).json(); assert.deepEqual(evidence.attempts.at(-1).input,JSON.parse(text)); passed++; }
 await post(envelope('['.repeat(40)+'0'+']'.repeat(40))); assert.equal(running.service.attempts.at(-1).input,null); passed++;
 assert.equal(running.service.current.revision,0);
 console.log('FRESH HTTP FIDELITY PASS:',passed,'cases; exact numeric/string/nested values evidenced unchanged; lossy/unsafe/deep inputs rejected; revision unchanged; disk writes 0');
} finally { await running.close(); }
'@ | node --input-type=module -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 599ms:
node:internal/modules/typescript:62
        throw new ERR_UNSUPPORTED_TYPESCRIPT_SYNTAX(error.message);
              ^

SyntaxError [ERR_UNSUPPORTED_TYPESCRIPT_SYNTAX]:   x TypeScript parameter property is not supported in strip-only mode
     ,-[101:1]
  98 |   private readonly attemptLog: AttemptEntry[] = []
  99 |   private readonly identities: ReadonlyMap<string, Identity>
 100 | 
 101 |   constructor(readonly mode: ServiceMode, identities: readonly Identity[] = [LOCAL_TEST_IDENTITY]) {
     :                        ^^^^^^^^^^^^^^^^^
 102 |     if (mode !== 'live' && mode !== 'test') throw new Error(`unknown service mode: ${String(mode)}`)
 103 |     this.identities = new Map(identities.map(identity => [identity.id, identity]))
 103 |   }
     `----

    at parseTypeScript (node:internal/modules/typescript:62:15)
    at processTypeScriptCode (node:internal/modules/typescript:116:42)
    at stripTypeScriptTypes (node:internal/modules/typescript:101:10)
    at file:///C:/Users/Disaster%20Recovery%204/restoration-world-r0/[eval1]:7:20
    at ModuleJob.run (node:internal/modules/esm/module_job:274:25)
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5)
    at async onImport.tracePromise.__proto__ (node:internal/modules/esm/loader:268:26)
    at async ModuleLoader.executeModuleJob (node:internal/modules/esm/loader:264:20)
    at async asyncRunEntryPointWithESMLoader (node:internal/modules/run_main:117:5) {
  code: 'ERR_UNSUPPORTED_TYPESCRIPT_SYNTAX'
}

Node.js v22.16.0

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import { readFileSync } from 'node:fs';
import { stripTypeScriptTypes } from 'node:module';
import assert from 'node:assert/strict';
const root='D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/';
const url=(code)=>'data:text/javascript;base64,'+Buffer.from(code).toString('base64');
const transpile=path=>stripTypeScriptTypes(readFileSync(root+path,'utf8'),{mode:'transform'});
const scenarioUrl=url(transpile('scenario.ts'));
const worldUrl=url(transpile('service/world-service.ts').replace(\"'../scenario'\",JSON.stringify(scenarioUrl)));
const httpUrl=url(transpile('service/http-server.ts').replace(\"'./world-service'\",JSON.stringify(worldUrl)));
const {startWorldServer}=await import(httpUrl);
const running=await startWorldServer({mode:'test'});
let passed=0;
const post=async text=>{const r=await fetch(running.url+'/command',{method:'POST',headers:{'content-type':'application/json','x-rw-actor':'local-test-identity'},body:text});assert.equal(r.status,400);return r;};
const envelope=literal=>'{\"id\":\"fidelity\",\"expectedRevision\":0,\"type\":\"decide\",\"choice\":\"seek-support\",\"availableCapacity\":'+literal+'}';
try {
 await fetch(running.url+'/test/goto',{method:'POST',headers:{'content-type':'application/json'},body:'{\"stage\":\"briefing\"}'});
 const exact=['0','-0.0','1','1.0','-9007199254740991','9007199254740991','100.01','0.1','1E2','1.5e+2','1e-300','5e-324','0.30000000000000004'];
 for(const literal of exact){const text=envelope(literal);await post(text);const evidence=await(await fetch(running.url+'/test/evidence')).json();assert.deepEqual(evidence.attempts.at(-1).input,JSON.parse(text));assert.deepEqual(evidence.attempts.at(-1),JSON.parse(JSON.stringify(running.service.attempts.at(-1))));passed++;}
 const lossy=['100.000000000000001','100.0000000000000000000000001','1e-400','-1e-400','2.5e-324','0.10000000000000001','1e400','9007199254740992','9007199254740993','1E100'];
 for(const literal of lossy){await post(envelope(literal));const evidence=await(await fetch(running.url+'/test/evidence')).json();assert.equal(evidence.attempts.at(-1).input,null);passed++;}
 for(const value of ['café 漢字 😀 \"quote\" \\\\ slash 1e-400',{'10':'ten','2':'two',z:[true,null,{a:'雪'}],a:100.01},[[['nest']]]]){const text=envelope(JSON.stringify(value));await post(text);const evidence=await(await fetch(running.url+'/test/evidence')).json();assert.deepEqual(evidence.attempts.at(-1).input,JSON.parse(text));passed++;}
 await post(envelope('['.repeat(40)+'0'+']'.repeat(40)));assert.equal(running.service.attempts.at(-1).input,null);passed++;
 assert.equal(running.service.current.revision,0);
 console.log('FRESH HTTP FIDELITY PASS:',passed,'cases; exact numeric/string/nested values evidenced unchanged; lossy/unsafe/deep inputs rejected; revision unchanged; disk writes 0');
}finally{await running.close();}
'@ | node --input-type=module -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 exited 1 in 753ms:
(node:3460) ExperimentalWarning: stripTypeScriptTypes is an experimental feature and might change at any time
(Use `node --trace-warnings ...` to show where the warning was created)
node:internal/modules/run_main:123
    triggerUncaughtException(
    ^

AssertionError [ERR_ASSERTION]: Expected values to be strictly deep-equal:
+ actual - expected

  {
+   availableCapacity: 0,
-   availableCapacity: -0,
    choice: 'seek-support',
    expectedRevision: 0,
    id: 'fidelity',
    type: 'decide'
  }

    at file:///C:/Users/Disaster%20Recovery%204/restoration-world-r0/[eval1]:18:154
    at process.processTicksAndRejections (node:internal/process/task_queues:105:5) {
  generatedMessage: true,
  code: 'ERR_ASSERTION',
  actual: {
    id: 'fidelity',
    expectedRevision: 0,
    type: 'decide',
    choice: 'seek-support',
    availableCapacity: 0
  },
  expected: {
    id: 'fidelity',
    expectedRevision: 0,
    type: 'decide',
    choice: 'seek-support',
    availableCapacity: -0
  },
  operator: 'deepStrictEqual'
}

Node.js v22.16.0

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import { readFileSync } from 'node:fs';
import { stripTypeScriptTypes } from 'node:module';
import assert from 'node:assert/strict';
const root='D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/';
const url=code=>'data:text/javascript;base64,'+Buffer.from(code).toString('base64');
const transpile=path=>stripTypeScriptTypes(readFileSync(root+path,'utf8'),{mode:'transform'});
const scenarioUrl=url(transpile('scenario.ts'));
const worldUrl=url(transpile('service/world-service.ts').replace(\"'../scenario'\",JSON.stringify(scenarioUrl)));
const httpUrl=url(transpile('service/http-server.ts').replace(\"'./world-service'\",JSON.stringify(worldUrl)));
const {startWorldServer}=await import(httpUrl);
const running=await startWorldServer({mode:'test'});
let passed=0;
const post=async text=>{const r=await fetch(running.url+'/command',{method:'POST',headers:{'content-type':'application/json','x-rw-actor':'local-test-identity'},body:text});assert.equal(r.status,400);return r;};
const envelope=literal=>'{\"id\":\"fidelity\",\"expectedRevision\":0,\"type\":\"decide\",\"choice\":\"seek-support\",\"availableCapacity\":'+literal+'}';
try {
 await fetch(running.url+'/test/goto',{method:'POST',headers:{'content-type':'application/json'},body:'{\"stage\":\"briefing\"}'});
 const exact=['0','-0.0','1','1.0','-9007199254740991','9007199254740991','100.01','0.1','1E2','1.5e+2','1e-300','5e-324','0.30000000000000004'];
 for(const literal of exact){const text=envelope(literal);await post(text);const evidence=await(await fetch(running.url+'/test/evidence')).json();assert.deepEqual(evidence.attempts.at(-1).input,JSON.parse(JSON.stringify(JSON.parse(text))));assert.deepEqual(evidence.attempts.at(-1),JSON.parse(JSON.stringify(running.service.attempts.at(-1))));passed++;}
 const lossy=['100.000000000000001','100.0000000000000000000000001','1e-400','-1e-400','2.5e-324','0.10000000000000001','1e400','9007199254740992','9007199254740993','1E100'];
 for(const literal of lossy){await post(envelope(literal));const evidence=await(await fetch(running.url+'/test/evidence')).json();assert.equal(evidence.attempts.at(-1).input,null);passed++;}
 for(const value of ['café 漢字 😀 \"quote\" \\\\ slash 1e-400',{'10':'ten','2':'two',z:[true,null,{a:'雪'}],a:100.01},[[['nest']]]]){const text=envelope(JSON.stringify(value));await post(text);const evidence=await(await fetch(running.url+'/test/evidence')).json();assert.deepEqual(evidence.attempts.at(-1).input,JSON.parse(text));passed++;}
 await post(envelope('['.repeat(40)+'0'+']'.repeat(40)));assert.equal(running.service.attempts.at(-1).input,null);passed++;
 assert.equal(running.service.current.revision,0);
 console.log('FRESH HTTP FIDELITY PASS:',passed,'cases; exact numeric/string/nested values evidenced unchanged apart from accepted zero-sign normalization; lossy/unsafe/deep inputs rejected; revision unchanged; disk writes 0');
}finally{await running.close();}
'@ | node --input-type=module -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 916ms:
(node:23312) ExperimentalWarning: stripTypeScriptTypes is an experimental feature and might change at any time
(Use `node --trace-warnings ...` to show where the warning was created)
FRESH HTTP FIDELITY PASS: 27 cases; exact numeric/string/nested values evidenced unchanged apart from accepted zero-sign normalization; lossy/unsafe/deep inputs rejected; revision unchanged; disk writes 0

codex
All 36 completion-checker tests and F8–F22 controls pass in memory. A fresh local HTTP check also preserved numeric, Unicode, quoted-string, and nested values, while rejecting lossy or oversized numbers and excessive nesting.

I found one additional nonblocking error-handling gap: a missing run file raises `FileNotFoundError` instead of returning a rejection reason. It still prevents acceptance.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$p='"'D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts'; "'$lines=Get-Content -LiteralPath $p; for($i=0;$i -lt 52;$i++){ '"'{0,4}: {1}' -f ("'$i+1),$lines[$i] }; $p='"'tools/run_harness.py'; "'$n=0; Get-Content -LiteralPath $p | ForEach-Object { $n++; '"'{0,4}: {1}' -f "'$n,$_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 179ms:
   1: // @vitest-environment node
   2: import { afterEach, describe, expect, it } from 'vitest'
   3: import { createWorld, reduceWorld, type WorldResult, type WorldState } from '../scenario'
   4: import { startWorldServer, type RunningWorldServer } from './http-server'
   5: import { LOCAL_TEST_IDENTITY, PrivilegedControlRefused, WorldService } from './world-service'
   6: 
   7: const decide = (id: string, expectedRevision: number, choice = 'seek-support') => ({ id, expectedRevision, type: 'decide', choice })
   8: const reflect = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'reflect' })
   9: const complete = (id: string, expectedRevision: number) => ({ id, expectedRevision, type: 'complete' })
  10: const ME = LOCAL_TEST_IDENTITY.id
  11: 
  12: /** Command sequences covering accept, idempotent replay, id conflict, stale revision, wrong stage and bad input. */
  13: const SEQUENCES: Record<string, unknown[]> = {
  14:   happyPathSupport: [decide('a', 0), reflect('b', 1), complete('c', 2)],
  15:   happyPathRush: [decide('a', 0, 'rush-response'), reflect('b', 1), complete('c', 2)],
  16:   staleRevision: [decide('a', 0), reflect('b', 0), reflect('b2', 1)],
  17:   staleAfterProgress: [decide('a', 0), reflect('b', 1), complete('c', 1), complete('c2', 2)],
  18:   futureRevision: [decide('a', 5), decide('a2', 0)],
  19:   idempotentReplay: [decide('a', 0), decide('a', 0), reflect('b', 1)],
  20:   idConflict: [decide('a', 0), decide('a', 0, 'rush-response'), reflect('a', 1)],
  21:   wrongStage: [reflect('a', 0), complete('b', 0), decide('c', 0)],
  22:   decideTwice: [decide('a', 0), decide('b', 1)],
  23:   clientSuppliedEffect: [{ ...decide('a', 0), availableCapacity: 100 }, decide('a2', 0)],
  24:   clientSuppliedState: [{ id: 'x', expectedRevision: 0, type: 'decide', choice: 'seek-support', state: { stage: 'complete' } }],
  25:   badInputs: [null, 7, 'decide', [], { id: '', expectedRevision: 0, type: 'reflect' }, { id: 'ok', expectedRevision: -1, type: 'reflect' }, { id: 'ok', expectedRevision: 0, type: 'teleport' }],
  26: }
  27: 
  28: function directRun(commands: unknown[]): WorldResult[] {
  29:   let state: WorldState = createWorld()
  30:   return commands.map(command => {
  31:     const result = reduceWorld(state, command)
  32:     if (result.ok) state = result.state
  33:     return result
  34:   })
  35: }
  36: 
  37: describe('WorldService command-sequence parity with reduceWorld', () => {
  38:   for (const [name, commands] of Object.entries(SEQUENCES)) {
  39:     it(`${name}: every result matches the reducer, and rebuild equals live state`, () => {
  40:       const expected = directRun(commands)
  41:       const service = new WorldService('live')
  42:       commands.forEach((command, index) => {
  43:         const actual = service.handle(command, ME)
  44:         expect(actual).toEqual(expected[index])
  45:         const rebuilt = service.rebuild()
  46:         expect(rebuilt.ok).toBe(true)
  47:         expect(rebuilt.state).toEqual(service.current)
  48:       })
  49:     })
  50:   }
  51: 
  52:   it('the event log holds only accepted, non-replayed commands', () => {
   1: """Run scripted harness runs end to end and check each completion record.
   2: 
   3: For each run file: start the ISOLATED TEST service (loopback), run the debug client headless with the
   4: run file, then accept or reject the completion record with check_completion.py.
   5: Also runs one control: the same client pointed at a LIVE service must refuse to run (privileged controls
   6: target the isolated test service only).
   7: 
   8: Usage: python tools/run_harness.py [--service-dir D:\\ug-wt-rw-service] [--out receipts/phase4] run1.json ...
   9: """
  10: import argparse
  11: import json
  12: import os
  13: import shutil
  14: import subprocess
  15: import sys
  16: import time
  17: import urllib.request
  18: 
  19: ROOT = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
  20: CLIENT = os.path.join(ROOT, "client")
  21: GODOT = shutil.which("godot_console") or "godot_console"
  22: sys.path.insert(0, os.path.join(ROOT, "tools"))
  23: import check_completion  # noqa: E402
  24: 
  25: 
  26: def start_service(service_dir, mode, port):
  27:     web = os.path.join(service_dir, "apps", "web")
  28:     tsx = os.path.join(web, "node_modules", ".bin", "tsx.cmd")
  29:     proc = subprocess.Popen([tsx, "src/lib/restoration-world/service/serve.ts", "--mode", mode, "--port", str(port)],
  30:                             cwd=web, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, shell=False)
  31:     url = f"http://127.0.0.1:{port}"
  32:     for _ in range(100):
  33:         try:
  34:             with urllib.request.urlopen(url + "/health", timeout=1) as r:
  35:                 health = json.load(r)
  36:                 if health.get("mode") == mode:
  37:                     return proc, url
  38:         except OSError:
  39:             time.sleep(0.3)
  40:     proc.kill()
  41:     raise SystemExit(f"{mode} service did not start")
  42: 
  43: 
  44: def stop(proc):
  45:     subprocess.run(["taskkill", "/PID", str(proc.pid), "/T", "/F"], capture_output=True)
  46: 
  47: 
  48: def fetch_evidence(url):
  49:     with urllib.request.urlopen(url + "/test/evidence", timeout=5) as resp:
  50:         return resp.read()
  51: 
  52: 
  53: def run_client(run_file, record, service_url):
  54:     args = [GODOT, "--headless", "--path", CLIENT, "--", f"--rw-run={run_file}", f"--rw-record={record}",
  55:             f"--rw-test-service={service_url}"]
  56:     return subprocess.run(args, capture_output=True, text=True, timeout=180)
  57: 
  58: 
  59: def git_head(path):
  60:     r = subprocess.run(["git", "-C", path, "rev-parse", "HEAD"], capture_output=True, text=True)
  61:     return r.stdout.strip()
  62: 
  63: 
  64: def main():
  65:     ap = argparse.ArgumentParser()
  66:     ap.add_argument("--service-dir", default=r"D:\ug-wt-rw-service")
  67:     ap.add_argument("--out", default=os.path.join(ROOT, "receipts", "phase4"))
  68:     ap.add_argument("runs", nargs="+")
  69:     a = ap.parse_args()
  70:     a.out = os.path.abspath(a.out)  # Godot resolves relative paths differently; always pass absolute ones.
  71:     os.makedirs(a.out, exist_ok=True)
  72:     summary = {"client_commit": git_head(ROOT), "service_commit": git_head(a.service_dir), "runs": {}}
  73:     ok_all = True
  74: 
  75:     proc, url = start_service(a.service_dir, "test", 8788)
  76:     try:
  77:         for run_file in a.runs:
  78:             run_file = os.path.abspath(run_file)
  79:             name = os.path.splitext(os.path.basename(run_file))[0]
  80:             record = os.path.join(a.out, f"{name}.record.json")
  81:             if os.path.exists(record):
  82:                 os.remove(record)
  83:             # The service is shared across runs, so note how many attempts it has logged BEFORE this client launches:
  84:             # every attempt after that point belongs to this run and must be accounted for by the checker.
  85:             attempts_before = len(json.loads(fetch_evidence(url))["attempts"])
  86:             # Fresh service state per run comes from the run's own setup (goto), via ordinary commands.
  87:             r = run_client(run_file, record, url)
  88:             # Independent evidence, fetched by the harness (not the client) straight from the service.
  89:             evidence = os.path.join(a.out, f"{name}.service-evidence.json")
  90:             with open(evidence, "wb") as f:
  91:                 f.write(fetch_evidence(url))
  92:             problems = (check_completion.check(run_file, record, evidence, r.returncode, attempts_before=attempts_before)
  93:                         if os.path.exists(record) else ["no record written"])
  94:             accepted = not problems
  95:             ok_all &= accepted
  96:             summary["runs"][name] = {"client_exit": r.returncode, "accepted": accepted, "attempts_before": attempts_before,
  97:                                      "problems": problems}
  98:             print(("ACCEPTED " if accepted else "REJECTED ") + name, problems or "")
  99:     finally:
 100:         stop(proc)
 101: 
 102:     # Control: a live service must be refused by the debug client (exit 2, error recorded).
 103:     proc, url = start_service(a.service_dir, "live", 8789)
 104:     try:
 105:         record = os.path.join(a.out, "control-live-service.record.json")
 106:         r = run_client(os.path.abspath(a.runs[0]), record, url)
 107:         rec = json.load(open(record, encoding="utf-8")) if os.path.exists(record) else {}
 108:         refused = r.returncode == 2 and "not the isolated test service" in str(rec.get("error", ""))
 109:         ok_all &= refused
 110:         summary["control_live_service_refused"] = refused
 111:         print(("PASS " if refused else "FAIL ") + "control: debug client refuses to run against a live service")
 112:     finally:
 113:         stop(proc)
 114: 
 115:     summary["verdict"] = "PASS" if ok_all else "FAIL"
 116:     with open(os.path.join(a.out, "run-harness.json"), "w", encoding="utf-8") as f:
 117:         json.dump(summary, f, indent=2)
 118:     print("RUN HARNESS:", summary["verdict"])
 119:     return 0 if ok_all else 1
 120: 
 121: 
 122: if __name__ == "__main__":
 123:     sys.exit(main())

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import builtins,copy,hashlib,io,json,sys
sys.path.insert(0,'tools')
import check_completion as cc
real_open=builtins.open
with real_open('client/harness/runs/p4-negative.json',encoding='utf-8') as f: spec=json.load(f)
with real_open('receipts/phase4/p4-negative.record.json',encoding='utf-8') as f: record=json.load(f)
with real_open('receipts/phase4/p4-negative.service-evidence.json',encoding='utf-8') as f: evidence=json.load(f)
store={}
def read(path,mode='r',*args,**kwargs):
    if path in store:
        return io.BytesIO(store[path]) if 'b' in mode else io.StringIO(store[path].decode('utf-8'))
    raise FileNotFoundError(path)
builtins.open=read
passed=0
def case(literal,rounded=None,accept=True):
    global passed
    s,r,e=copy.deepcopy(spec),copy.deepcopy(record),copy.deepcopy(evidence)
    s['actions'][2]['raw']['availableCapacity']='@@'
    raw=json.dumps(s,ensure_ascii=False).replace('\"@@\"',literal).encode('utf-8')
    parsed=json.loads(literal) if rounded is None else rounded
    r['run_file_sha256']=hashlib.sha256(raw).hexdigest()
    r['commands_sent'][2]['availableCapacity']=parsed
    att=next(a for a in e['attempts'] if isinstance(a.get('input'),dict) and a['input'].get('id')=='neg-effect')
    att['input']['availableCapacity']=parsed
    store.update({'run':raw,'record':json.dumps(r,ensure_ascii=False).encode('utf-8'),'ev':json.dumps(e,ensure_ascii=False).encode('utf-8')})
    problems=cc.check('run','record','ev',0,attempts_before=4)
    assert (not problems)==accept,(literal,problems)
    passed+=1
for literal in ['0','-0.0','100','100.0','100.01','0.1','1E2','1.5e+2','9007199254740991','-9007199254740991','1e-300','5e-324','0.30000000000000004']:
    case(literal)
for literal in ['100.000000000000001','1e-400','-1e-400','2.5e-324','0.10000000000000001','1e400','9007199254740992']:
    case(literal,accept=False)
for value in ['café 漢字 😀 \"quote\" \\\\ 1e-400',{'z':[1,True,None,{'雪':'\"'}],'10':'ten','2':'two'},[[['nested']]]]:
    case(json.dumps(value,ensure_ascii=False))
case('0.12345678901234566',rounded=0.123456789012346,accept=False)
case('9007199254740991',rounded=9007199254740990,accept=False)
print('FRESH CHECKER VALUE MATRIX PASS:',passed,'cases; Unicode/nested/numeric values bound; inexact and simulated client rounding rejected; disk writes 0')
'@ | python -B -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 254ms:
FRESH CHECKER VALUE MATRIX PASS: 25 cases; Unicode/nested/numeric values bound; inexact and simulated client rounding rejected; disk writes 0

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "@'
import {readFileSync} from 'node:fs';
import {stripTypeScriptTypes} from 'node:module';
import assert from 'node:assert/strict';
const root='D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/';
const url=code=>'data:text/javascript;base64,'+Buffer.from(code).toString('base64');
const ts=code=>stripTypeScriptTypes(code,{mode:'transform'});
const scenarioUrl=url(ts(readFileSync(root+'scenario.ts','utf8')));
const worldUrl=url(ts(readFileSync(root+'service/world-service.ts','utf8')).replace(\"'../scenario'\",JSON.stringify(scenarioUrl)));
const httpUrl=url(ts(readFileSync(root+'service/http-server.ts','utf8')).replace(\"'./world-service'\",JSON.stringify(worldUrl)));
const text=readFileSync(root+'service/world-service.test.ts','utf8');
const helpers=text.slice(text.indexOf('const decide'),text.indexOf(\"describe('WorldService\"));
const helperUrl=url(ts('import {createWorld,reduceWorld} from '+JSON.stringify(scenarioUrl)+';import {LOCAL_TEST_IDENTITY} from '+JSON.stringify(worldUrl)+';'+helpers+'\\nexport {SEQUENCES,directRun,ME};'));
const {SEQUENCES,directRun,ME}=await import(helperUrl);
const {WorldService,statusFor,PrivilegedControlRefused}=await import(worldUrl);
const {startWorldServer}=await import(httpUrl);
let directCount=0,httpCount=0;
for(const commands of Object.values(SEQUENCES)){
 const expected=directRun(commands);
 const service=new WorldService('live');
 for(let i=0;i<commands.length;i++){assert.deepEqual(service.handle(commands[i],ME),expected[i]);assert.deepEqual(service.rebuild().state,service.current);directCount++;}
 const running=await startWorldServer({mode:'live'});
 try{
  for(let i=0;i<commands.length;i++){
   const r=await fetch(running.url+'/command',{method:'POST',headers:{'content-type':'application/json','x-rw-actor':ME},body:JSON.stringify(commands[i])});
   assert.equal(r.status,statusFor(expected[i]));assert.deepEqual(await r.json(),JSON.parse(JSON.stringify(expected[i])));httpCount++;
  }
  for(const route of ['reset','goto','fixture']){const r=await fetch(running.url+'/test/'+route,{method:'POST',headers:{'content-type':'application/json'},body:'{}'});assert.equal(r.status,404);}
  assert.throws(()=>running.service.testReset(),PrivilegedControlRefused);
 }finally{await running.close();}
}
console.log('FRESH PARITY PASS:',Object.keys(SEQUENCES).length,'source-defined sequences;',directCount,'direct command/rebuild checks;',httpCount,'HTTP response/status checks; live controls refused; disk writes 0');
'@ | node --input-type=module -" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 996ms:
(node:41636) ExperimentalWarning: stripTypeScriptTypes is an experimental feature and might change at any time
(Use `node --trace-warnings ...` to show where the warning was created)
FRESH PARITY PASS: 12 source-defined sequences; 36 direct command/rebuild checks; 36 HTTP response/status checks; live controls refused; disk writes 0

codex
1. **NOTE — P10 finding 2 is resolved.** Input: the negative run declares `100.000000000000001`, while its record and unchanged service evidence contain `100`. Expected: reject. Actual: fresh F20 execution rejects the run before comparison. The [reader’s decimal comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:104>) checks the written literal against its parsed value. The current receipts explicitly record F20 passing.

2. **NOTE — JSON value integrity is supported; original spelling and object order are not preserved.** Input: safe integers, decimal/exponent spellings, `1e-300`, `5e-324`, Unicode, escaped quotes, nested arrays and objects. Expected: retain values through parsing, transport, evidence and comparison, or refuse a mismatch. Actual: 27 fresh HTTP cases and 25 memory-only checker cases behaved accordingly. Lossy, unsafe and overflowing numbers were refused; simulated client rounding was rejected. Relevant boundaries are [client serialization](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/http_json.gd:14>), [service validation](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:124), and [checker comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:132>). Object order is intentionally ignored. The accepted Godot precision, zero-sign and non-ASCII actor limitations remain as stated in the brief. Arbitrary-value Godot runs were not freshly executed.

3. **NOTE — Completion records are bound to the performed service attempts.** Input: changed commands, actors, responses, intermediate states or setup; omitted or additional attempts. Expected: reject. Actual: all 36 checker tests and F8–F22 controls passed freshly in memory; original smoke and negative receipts were accepted. [Attempt binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:186>) accounts for every attempt after the independently captured baseline. Commands and transport failures are logged, inputs/states are cloned, and the [evidence route returns those logs directly](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:177). No additional HTTP command/control logging omission was found.

   Known limits remain: checkpoint names cannot independently prove when a hit occurred, although unreachable positions and incorrect ordering now reject; a missing assertion path still returns the same value as explicit null at [line 156](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:156>); nested attempt snapshots remain mutable through in-process getters at [world-service.ts:121](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:121). These remain nonblocking notes.

4. **NOTE — A missing run file still raises instead of returning a reason.** Input: a nonexistent run-file path. Expected: a rejection reason, consistent with the stated unreadable-file behavior. Actual: fresh execution raised `FileNotFoundError`; the [run-file open](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:268>) is outside the file-error handler, and `check()` does not catch `OSError`. This prevents acceptance, so it is nonblocking, but contradicts the “never raises” claim.

5. **NOTE — Export receipts meaningfully support console exclusion, with the acknowledged probe limits.** Input: paired player/debug exports checked by the same scan and probe. Expected: player routes fail and the debug control demonstrates detection. Actual: receipts show zero player path hits and eight false observations, versus four debug path hits and eight true observations. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) fails on incorrect outcomes. The [probe](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) still does not execute `--rw-run`, reset, goto or fixture. Forbidden-string scanning also misses the debug control, so that scan component’s sensitivity remains unproven. No additional reachable player-console route was found.

6. **NOTE — Isolation and normal-command checks are supported.** Input: live privileged routes, unknown/missing actors, stale revisions, conflicting IDs and client-supplied effects/state. Expected: refusal or audited rejection. Actual: receipts contain the expected negative outcomes; fresh live HTTP controls returned 404 and direct controls threw. [Permission checks precede reduction](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149), while fixture/goto preparation replays ordinary commands. Reset restores only the canonical initial world.

   The known exceptions remain nonblocking: [debug state inspection](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads `/world` without checking test mode, and [startup](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:26>) accepts an existing matching-mode listener without proving process ownership.

7. **NOTE — Service authority and scenario parity are supported.** Input: the twelve source-defined command sequences, including replay, stale revision and ID conflict. Expected: identical service/reducer results and reconstructed state. Actual: fresh execution passed 36 direct command/rebuild checks and 36 HTTP response/status checks. The corresponding tests exist at [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [line 233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233). No client-owned gameplay effect was found; [client state comes from service responses](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>). Other-role permission work remains outside Phase 4’s stated scope.

8. **NOTE — Performance evidence supports a separate, record-only benchmark.** Input: exported player, ten-second warm-up, thirty-second wall-clock measurement, recorded settings and predefined 100 ms stall threshold. Expected: correct average and slowest-1% statistics, without a pre-L22 performance gate. Actual: the receipt records 4,369 frames over 30.00225 seconds; independently calculated average FPS agrees. [Benchmark calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:84>) and [record-only handling](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench.py:56>) are sound. Individual samples remain unavailable, preventing independent reconstruction of tail statistics and stalls. This receipt proves harness operation, not a level-duration benchmark.

9. **NOTE — Schema freshness is supported for the current schema.** Input: current generated types and a deliberately edited constant. Expected: accept current generation and reject the edit. Actual: receipts show both outcomes through [whole-file regeneration comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>); the independently computed schema hash matches the generated file. Export success includes this check. Known notes remain: [schema version is hardcoded](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36), and [the malformed-state client test](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) checks initialization rather than response rejection.

10. **NOTE — Receipt claims remain bounded to Phase 4 harness use.** Input: the overall recorded PASS. Expected: evidence for the harness requirements, without implying level completion or production approval. Actual: the supplied receipts support those requirements within the limits above. No spend, credential acquisition or publishing step was identified in scope.

No files changed. Fresh verification used memory-only checker/control execution and ephemeral local HTTP checks. Full Vitest/typecheck, Godot exports and benchmarks were assessed from source and receipts, not rerun.

VERDICT: CLEARED FOR USE
2026-10-11T08:46:52.525334Z ERROR rmcp::transport::streamable_http_client: fail to delete session: unexpected server response: DELETE returned HTTP 400 session_id="fc0ae138-9d03-4046-825c-df81b79b7f34"
2026-10-11T08:46:52.540025Z ERROR rmcp::transport::streamable_http_client: fail to delete session: unexpected server response: DELETE returned HTTP 400 session_id="1e94bccf-5238-4173-9c7b-6f0a5a443e1e"
tokens used
80,572
1. **NOTE — P10 finding 2 is resolved.** Input: the negative run declares `100.000000000000001`, while its record and unchanged service evidence contain `100`. Expected: reject. Actual: fresh F20 execution rejects the run before comparison. The [reader’s decimal comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:104>) checks the written literal against its parsed value. The current receipts explicitly record F20 passing.

2. **NOTE — JSON value integrity is supported; original spelling and object order are not preserved.** Input: safe integers, decimal/exponent spellings, `1e-300`, `5e-324`, Unicode, escaped quotes, nested arrays and objects. Expected: retain values through parsing, transport, evidence and comparison, or refuse a mismatch. Actual: 27 fresh HTTP cases and 25 memory-only checker cases behaved accordingly. Lossy, unsafe and overflowing numbers were refused; simulated client rounding was rejected. Relevant boundaries are [client serialization](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/http_json.gd:14>), [service validation](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:124), and [checker comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:132>). Object order is intentionally ignored. The accepted Godot precision, zero-sign and non-ASCII actor limitations remain as stated in the brief. Arbitrary-value Godot runs were not freshly executed.

3. **NOTE — Completion records are bound to the performed service attempts.** Input: changed commands, actors, responses, intermediate states or setup; omitted or additional attempts. Expected: reject. Actual: all 36 checker tests and F8–F22 controls passed freshly in memory; original smoke and negative receipts were accepted. [Attempt binding](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:186>) accounts for every attempt after the independently captured baseline. Commands and transport failures are logged, inputs/states are cloned, and the [evidence route returns those logs directly](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/http-server.ts:177). No additional HTTP command/control logging omission was found.

   Known limits remain: checkpoint names cannot independently prove when a hit occurred, although unreachable positions and incorrect ordering now reject; a missing assertion path still returns the same value as explicit null at [line 156](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:156>); nested attempt snapshots remain mutable through in-process getters at [world-service.ts:121](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:121). These remain nonblocking notes.

4. **NOTE — A missing run file still raises instead of returning a reason.** Input: a nonexistent run-file path. Expected: a rejection reason, consistent with the stated unreadable-file behavior. Actual: fresh execution raised `FileNotFoundError`; the [run-file open](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_completion.py:268>) is outside the file-error handler, and `check()` does not catch `OSError`. This prevents acceptance, so it is nonblocking, but contradicts the “never raises” claim.

5. **NOTE — Export receipts meaningfully support console exclusion, with the acknowledged probe limits.** Input: paired player/debug exports checked by the same scan and probe. Expected: player routes fail and the debug control demonstrates detection. Actual: receipts show zero player path hits and eight false observations, versus four debug path hits and eight true observations. The [export gate](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/export_check.py:111>) fails on incorrect outcomes. The [probe](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/probe.gd:15>) still does not execute `--rw-run`, reset, goto or fixture. Forbidden-string scanning also misses the debug control, so that scan component’s sensitivity remains unproven. No additional reachable player-console route was found.

6. **NOTE — Isolation and normal-command checks are supported.** Input: live privileged routes, unknown/missing actors, stale revisions, conflicting IDs and client-supplied effects/state. Expected: refusal or audited rejection. Actual: receipts contain the expected negative outcomes; fresh live HTTP controls returned 404 and direct controls threw. [Permission checks precede reduction](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.ts:149), while fixture/goto preparation replays ordinary commands. Reset restores only the canonical initial world.

   The known exceptions remain nonblocking: [debug state inspection](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/debug/debug_console.gd:56>) reads `/world` without checking test mode, and [startup](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/run_harness.py:26>) accepts an existing matching-mode listener without proving process ownership.

7. **NOTE — Service authority and scenario parity are supported.** Input: the twelve source-defined command sequences, including replay, stale revision and ID conflict. Expected: identical service/reducer results and reconstructed state. Actual: fresh execution passed 36 direct command/rebuild checks and 36 HTTP response/status checks. The corresponding tests exist at [world-service.test.ts:37](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:37) and [line 233](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/service/world-service.test.ts:233). No client-owned gameplay effect was found; [client state comes from service responses](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/core/service_client.gd:17>). Other-role permission work remains outside Phase 4’s stated scope.

8. **NOTE — Performance evidence supports a separate, record-only benchmark.** Input: exported player, ten-second warm-up, thirty-second wall-clock measurement, recorded settings and predefined 100 ms stall threshold. Expected: correct average and slowest-1% statistics, without a pre-L22 performance gate. Actual: the receipt records 4,369 frames over 30.00225 seconds; independently calculated average FPS agrees. [Benchmark calculations](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/harness/benchmark.gd:84>) and [record-only handling](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/bench.py:56>) are sound. Individual samples remain unavailable, preventing independent reconstruction of tail statistics and stalls. This receipt proves harness operation, not a level-duration benchmark.

9. **NOTE — Schema freshness is supported for the current schema.** Input: current generated types and a deliberately edited constant. Expected: accept current generation and reject the edit. Actual: receipts show both outcomes through [whole-file regeneration comparison](<C:/Users/Disaster Recovery 4/restoration-world-r0/tools/check_types.py:25>); the independently computed schema hash matches the generated file. Export success includes this check. Known notes remain: [schema version is hardcoded](D:/ug-wt-rw-service/apps/web/src/lib/restoration-world/schema/gen-gdscript.ts:36), and [the malformed-state client test](<C:/Users/Disaster Recovery 4/restoration-world-r0/client/tests/test_rw_types.gd:37>) checks initialization rather than response rejection.

10. **NOTE — Receipt claims remain bounded to Phase 4 harness use.** Input: the overall recorded PASS. Expected: evidence for the harness requirements, without implying level completion or production approval. Actual: the supplied receipts support those requirements within the limits above. No spend, credential acquisition or publishing step was identified in scope.

No files changed. Fresh verification used memory-only checker/control execution and ephemeral local HTTP checks. Full Vitest/typecheck, Godot exports and benchmarks were assessed from source and receipts, not rerun.

VERDICT: CLEARED FOR USE

REVIEWED-HEAD: 1b193f692134e9b88d23c8400fa7101aef486901
