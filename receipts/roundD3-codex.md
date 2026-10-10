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
session id: 01a1283b-759d-7b42-b171-95469685e175
--------
user
Read docs/DESIGN-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the design review prompt and follow its instructions.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/DESIGN-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 256ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Design review brief (cross-vendor, round D3 �?" manifest v0.5)

Earlier rounds D1 and D2 used the previous version of this brief (see git history).

You are an independent reviewer. Read only these files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md, docs/DECISION_REGISTER.md, docs/RESTORATION_WORLD_BLUEPRINT.md, docs/PLAYER_PATHWAY_MAP.md, docs/GAME_SYSTEMS_CONTRACT.md, docs/PROGRESSION_EVIDENCE_MODEL.md, docs/SCENARIO_AUTHORING_SPEC.md.

Context you may rely on: Linear "Project $3B Spec 03", section 9.5 (Business Owner Path), contains the step "21-MODULE NRPG / BUSINESS ONBOARDING". You cannot open it; treat it as quoted.

This round checks LEVEL_MANIFEST v0.5, which applies one founder decision: onboarding is built to 21 modules (L18 = 1�?"12, L19 = 13�?"21) and D-onboarding no longer blocks.

Check:
- Is the 21-module change applied consistently across every file, with no remaining reference to 24 modules, 13�?"24, or D-onboarding as a blocker?
- Does v0.5 change anything beyond the onboarding count (levels, test IDs, prerequisites, crosswalk rows other than the added onboarding row)?
- Is the 24-vs-21 conflict stated accurately (24 unverified, logged, not silently resolved) and is v0.5 marked as awaiting founder ratification?
- Does any statement contradict the brief, the manifest, or another design document?
- Does any rule or test ID cited not exist in the manifest, or mean something different there?
- Does any document give the Godot client authority over a rule, or claim an evidence level the manifest forbids?
- Are the remaining open decisions (assessors, identity, GAP rows, PRF-22) stated accurately?

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$files = @('"'docs/BRIEF.md', 'docs/PLAN.md', 'docs/LEVEL_MANIFEST.md', 'docs/GOVERNANCE.md', 'docs/DECISION_REGISTER.md'); foreach ("'$file in $files) { Write-Output "FILE: $file"; $line = 0; Get-Content -LiteralPath $file -Encoding UTF8 | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$files = @('"'docs/RESTORATION_WORLD_BLUEPRINT.md', 'docs/PLAYER_PATHWAY_MAP.md', 'docs/GAME_SYSTEMS_CONTRACT.md', 'docs/PROGRESSION_EVIDENCE_MODEL.md', 'docs/SCENARIO_AUTHORING_SPEC.md'); foreach ("'$file in $files) { Write-Output "FILE: $file"; $line = 0; Get-Content -LiteralPath $file -Encoding UTF8 | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 341ms:
FILE: docs/RESTORATION_WORLD_BLUEPRINT.md
   1: # RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.4 and LEVEL_MANIFEST v0.5. Nothing here changes either.
   4: 
   5: ## What it is
   6: - A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
   7: - Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.
   8: 
   9: ## One world state, many renderers (BRIEF architecture rule)
  10: - Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
  11: - Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
  12: - Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
  13: - Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.
  14: 
  15: ## Hub and instance (9.14)
  16: - Hub: home base (L1). Always present, shows earned state.
  17: - Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
  18: - District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
  19: 
  20: ## Four separate values
  21: - Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
  22: - Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
  23: 
  24: ## Evidence ladder
  25: - LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
  26: - The word "certified" is never used against a person.
  27: 
  28: ## Region and presentation
  29: - Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
  30: - Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
  31: - Budget: under 150,000 triangles on screen, under 2 GB textures resident.
  32: 
  33: ## Out of scope (approved deferrals, decision 5)
  34: - External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
  35: ## Not yet approved (GAP rows, shown in the manifest crosswalk)
  36: - Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
FILE: docs/PLAYER_PATHWAY_MAP.md
   1: # PLAYER PATHWAY MAP (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.5.
   4: 
   5: ## First session, owner (9.6A, L8 ACC-8)
   6: All seven must complete in one session:
   7: - Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
   8: - No registration wall before the world is visible (RUL-8a). No streak loss, timer or purchase-to-progress in the flow (NEG-8).
   9: 
  10: ## Owner path
  11: - L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
  12: 
  13: ## Staff pathways (9.4, 9.5)
  14: - Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
  15: - Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
  16: - Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
  17: - Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
  18: 
  19: ## Interlocking claim (9.6, L20)
  20: - intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
  21: - A technician error creates a documentation consequence for the administrator (RUL-20).
  22: 
  23: ## Frictions removed (9.8)
  24: - One identity, cross-device resume (L23, blocked by D-identity).
  25: - Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
  26: 
  27: ## Not mapped here (GAP or deferred)
  28: - Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
  29: ## Open
  30: - Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1-12, L19 = modules 13-21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
FILE: docs/GAME_SYSTEMS_CONTRACT.md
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
FILE: docs/PROGRESSION_EVIDENCE_MODEL.md
   1: # PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.
   4: 
   5: ## Ladder
   6: - LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
   7: - NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
   8: - Simulation can reach SIMULATED and no higher (NEG-24a).
   9: - DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
  10: - VERIFIED needs a qualification record or employer sign-off (ACC-24b).
  11: 
  12: ## Record rules
  13: - Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
  14: - Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
  15: - Never use "certified" or "ready for certification" against a person.
  16: 
  17: ## Four separate progression values (10.2)
  18: - Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
  19: 
  20: ## Learning weighting (10.3)
  21: - attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
  22: - Mentoring raises a mentee's capability more than attendance alone (RUL-9).
  23: 
  24: ## NRPG eligibility (L19)
  25: - Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (through L24).
  26: 
  27: ## Anti-engagement-trap rules
  28: - No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
  29: 
  30: ## Open
  31: - Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
FILE: docs/SCENARIO_AUTHORING_SPEC.md
   1: # SCENARIO AUTHORING SPEC (design v0.1, draft for review)
   2: 
   3: Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).
   4: 
   5: ## Purpose
   6: - Scenarios are data, not code. The service loads them; the client only renders them.
   7: - L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
   8: 
   9: ## Scenario shape (fields to be finalised in the shared JSON schema)
  10: - id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
  11: - Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
  12: - Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
  13: 
  14: ## Tiers (9.10)
  15: - Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
  16: 
  17: ## Validation
  18: - Schema validation on load; failing scenarios are refused with a reason.
  19: - Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
  20: - Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
  21: 
  22: ## Parity
  23: - Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state and replay. A separate command-sequence parity test sends the same commands, including stale-revision ones, to both and compares the accept/reject responses, because replaying accepted events alone cannot show conflict rejection.
  24: 
  25: ## Open
  26: - Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.

 succeeded in 375ms:
FILE: docs/BRIEF.md
   1: # RESTORATION WORLD - BRIEF v1.4 (Godot 4.7 client, staged build)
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
  21: 4. Level manifest: levels 1-22 structure approved; exact checks written before each level is built.
  22: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
  23: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
  24: 7. Engine: Godot 4.7.
  25: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
  26: 9. Identity: one local test identity. Real identity model not decided; levels 23-24 blocked.
  27: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
  28: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
  29: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
  30: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
  31: 
  32: ## OPEN (blocking)
  33: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
  34: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
  35: - Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
  36: 
  37: ## ROUND 0 / ROUND 1 / ROUND 2 - CROSS-VENDOR REVIEW GATE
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
  63: - Ladder: LEARNED  REMEMBERED  SIMULATED  DEMONSTRATED  VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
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
  82: 3. Identity: levels 23-24 wait for the identity ruling.
  83: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
  84: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
  85: 6. A blocking review finding not cleared in three rounds.
  86: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
FILE: docs/PLAN.md
   1: # PLAN v1.5 - Restoration World
   2: 
   3: Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
   4: 
   5: ## Two kinds of gate (consistent with BRIEF)
   6: 
   7: GLOBAL GATES (block all protected actions and all levels):
   8: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
   9: - G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
  10: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
  11: 
  12: SCOPED DECISIONS (block only the levels that declare them):
  13: - D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
  14: - D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
  15: - D-identity: real identity model. Blocks L23 and L24 only.
  16: 
  17: Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
  18: 
  19: ## Phases
  20: 
  21: Phase 0 - Local preparation (allowed now)
  22: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
  23: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
  24: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
  25: 
  26: Phase 1 - Global gates (G1, G2, G3)
  27: - Founder approves enforcer and standing-loop versions (G1).
  28: - Founder ratifies manifest (G2).
  29: - Founder approves or rejects each deferral (G3).
  30: - Protected actions remain blocked until all three are closed.
  31: 
  32: Phase 2 - Repository and toolchain (requires G1 and G2)
  33: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
  34: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
  35: - Pin versions in receipts/toolchain.md.
  36: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
  37: 
  38: Phase 3 - Design and contracts (requires G2)
  39: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
  40: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
  41: - Shared JSON schema; generated GDScript types.
  42: 
  43: Phase 4 - Harness before any level (requires G2)
  44: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
  45: - Isolated test service for fixtures; server-side checks for normal commands.
  46: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
  47: - Separate live performance benchmark with stall threshold stated in advance.
  48: 
  49: Phase 5 - Foundation assets (requires G2)
  50: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
  51: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
  52: 
  53: Phase 6 - Levels (per manifest order, prerequisites enforced)
  54: - Tier A L1-L8, Tier B L9-L20, Tier C L21-L22, Tier D L23-L24.
  55: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
  56: - Before each level is built: exact checks written and shown to the founder.
  57: - Scoped decisions block only: D-assessors (L24, and L19 through L24), D-identity (L23, L24, and L19 through L24).
  58: 
  59: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
  60: 
  61: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
  62: 
  63: Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
FILE: docs/LEVEL_MANIFEST.md
   1: # LEVEL MANIFEST v0.5 - Restoration World (DRAFT change, pending founder ratification)
   2: 
   3: Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1-12, L19 = modules 13-21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
   4: 
   5: Change log v0.4  v0.5:
   6: - Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
   7: - The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
   8: - L18: D-onboarding blocker removed.
   9: - L19: modules 13-24  13-21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
  10: 
  11: Founder decisions recorded 9 October that shape this manifest:
  12: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
  13: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
  14: - Build ahead of the Founder Master's order, playable slice only (L1-L8), fictional data.
  15: - Local test identity only.
  16: - Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
  17: 
  18: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
  19: 
  20: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
  21: - D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
  22: - D-assessors: named professional assessors. Blocks L24.
  23: - D-identity: real identity model. Blocks L23, L24.
  24: 
  25: Rules:
  26: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
  27: - A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
  28: - Prerequisites are transitive: a level inherits the blockers of everything it depends on.
  29: 
  30: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
  31: 
  32: ---
  33: 
  34: ## TIER A - Owner-first vertical slice (L1-L8)
  35: 
  36: ### L1 - Business profile and home base
  37: - Prerequisites: none.
  38: - ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
  39: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
  40: - ACC-1c owner camera: wide shot tilting to the building.
  41: - ACC-1d HUD: six-item top nav and four-stat header.
  42: - RUL-1 home base state comes from the service.
  43: - NEG-1 a profile with an address outside both Australia and New Zealand is refused.
  44: 
  45: ### L2 - Technician claim: loop proof and instance
  46: - Prerequisites: L1.
  47: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
  48: - ACC-2b moisture zones and drying progress visible on film.
  49: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
  50: - ACC-2d chosen option changes state; consequence visible.
  51: - ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
  52: - RUL-2a effects computed by the service only.
  53: - RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
  54: - NEG-2a a client attempts to change an effect value; the service rejects it.
  55: - NEG-2b an unsafe shortcut presented with no consequence fails the check.
  56: 
  57: ### L3 - Workforce, roles and recruitment
  58: - Prerequisites: L1.
  59: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
  60: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
  61: - ACC-3c each role sees and performs only its permitted actions.
  62: - ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
  63: - RUL-3a a role change keeps earned progression.
  64: - NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
  65: - NEG-3b a role attempts to read restricted information of another role; access denied.
  66: 
  67: ### L4 - Baseline capability and first resource decision
  68: - Prerequisites: L3.
  69: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
  70: - ACC-4b owner makes one resource or training decision; consequence visible.
  71: - ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
  72: - ACC-4d every decision card has a text alternative and keyboard-only operation.
  73: - NEG-4a a simulated value shown without its simulation label fails.
  74: - NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
  75: 
  76: ### L5 - Claim management and fairness
  77: - Prerequisites: L2, L3.
  78: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
  79: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
  80: - ACC-5c claim progresses with no two roles online at once.
  81: - ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
  82: - RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
  83: 
  84: ### L6 - Regional map, Queensland
  85: - Prerequisites: L1.
  86: - ACC-6a map zooms Australia  Queensland.
  87: - ACC-6b claim cluster shows as an operational marker from service state.
  88: - ACC-6c breadcrumb shows WORLD  REGION  NETWORK  BUSINESS.
  89: - NEG-6 a decorative region with no operational data is flagged.
  90: 
  91: ### L7 - Mission Control twin
  92: - Prerequisites: L3, L4.
  93: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
  94: - ACC-7b simulated values labelled "simulation".
  95: - ACC-7c Mission Control World tab reads the same state (parity).
  96: - NEG-7 a value without provenance fails.
  97: 
  98: ### L8 - Business coaching: first session
  99: - Prerequisites: L1-L5.
 100: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
 101: - RUL-8a no registration wall before the world is visible.
 102: - NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
 103: 
 104: ---
 105: 
 106: ## TIER B - Staff pathways, coaching depth, onboarding, content (L9-L20)
 107: 
 108: ### L9 - Team development, trainer role and culture
 109: - Prerequisites: L3, L4.
 110: - ACC-9a owner assigns training and mentoring; workload and fatigue shown.
 111: - ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
 112: - ACC-9c team culture score shown and labelled simulation.
 113: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
 114: 
 115: ### L10 - Management and operations
 116: - Prerequisites: L3, L5.
 117: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
 118: - NEG-10 a supervisor attempts an owner-only action; denied.
 119: 
 120: ### L11 - Administration
 121: - Prerequisites: L3, L5.
 122: - ACC-11 admin completes intake, customer communication and document control.
 123: - RUL-11 poor documentation lowers claim quality.
 124: 
 125: ### L12 - Estimator
 126: - Prerequisites: L3, L5.
 127: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
 128: 
 129: ### L13 - Temporary and surge worker
 130: - Prerequisites: L2, L3.
 131: - ACC-13 completes short onboarding and one simple authorised task.
 132: - NEG-13 attempts a task outside authority; refused.
 133: 
 134: ### L14 - Business growth, finances, succession and branches
 135: - Prerequisites: L5, L9.
 136: - ACC-14a capacity and branch expansion change only from earned capability and quality.
 137: - ACC-14b owner names a successor for a senior role; succession shown.
 138: - ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
 139: - RUL-14a spending alone changes no growth value.
 140: - RUL-14b business finances change only from decisions and claim outcomes.
 141: - NEG-14 a cosmetic upgrade with no capability milestone is refused.
 142: 
 143: ### L15 - Equipment and supplier bay
 144: - Prerequisites: L1.
 145: - ACC-15 supplier demo available.
 146: - RUL-15 buying a supplier item changes no earned value.
 147: 
 148: ### L16 - Events and Demo Day hall
 149: - Prerequisites: L8.
 150: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
 151: - RUL-16 each stage yields its stated value.
 152: 
 153: ### L17 - Claim loss set (12 scenarios � 3 tiers)
 154: - Prerequisites: L2, L5.
 155: - ACC-17a 36 scenarios load from data validated against the authoring schema.
 156: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
 157: - RUL-17 a mastered scenario yields no repeat major points (farming test).
 158: 
 159: ### L18 - NRPG onboarding modules 1-12
 160: - Prerequisites: L1, L3.
 161: - ACC-18a modules 1-12 completed in order.
 162: - ACC-18b each module records a learned state, never demonstrated.
 163: - ACC-18c art compliance check on this level's screens (quality-bar points 1-7).
 164: 
 165: ### L19 - NRPG onboarding modules 13-21, eligibility display
 166: - Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
 167: - ACC-19a modules 13-21 completed.
 168: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
 169: - NEG-19 eligibility shown with fewer than all modules fails.
 170: - ACC-19c art compliance check on this level's screens.
 171: 
 172: ### L20 - Interlocking claim across roles
 173: - Prerequisites: L10, L11, L12, L13.
 174: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
 175: - RUL-20 a technician error creates a documentation consequence for the administrator.
 176: - ACC-20c asynchronous: progresses with no two roles online together.
 177: 
 178: ---
 179: 
 180: ## TIER C - Polish (L21-L22)
 181: 
 182: ### L21 - Art direction pass
 183: - Prerequisites (explicit list): L1-L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
 184: - ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1-L17 and L20.
 185: - MAT semantic audit on every mesh used in those levels.
 186: 
 187: ### L22 - Performance and presets
 188: - Prerequisites: L21.
 189: - PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
 190: 
 191: ---
 192: 
 193: ## TIER D - Blocked (L23-L24)
 194: 
 195: ### L23 - Identity and resume
 196: - Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
 197: - ACC-23a player signs in on one device; progress saved.
 198: - ACC-23b same player resumes on a second device; progress identical.
 199: - NEG-23a a second person cannot read the first person's progress.
 200: - NEG-23b a role change does not duplicate the person record.
 201: 
 202: ### L24 - Learning and community records
 203: - Prerequisites: L23; D-assessors (BLOCKED).
 204: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
 205: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
 206: - NEG-24a simulated activity alone cannot reach DEMONSTRATED.
 207: - NEG-24b an expired record shows as expired, never as current.
 208: - NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
 209: - ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
 210: 
 211: ---
 212: 
 213: ## Requirement crosswalk (Spec 03)
 214: 
 215: Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
 216: 
 217: | Spec 03 | Requirement | Level / test IDs | Status |
 218: |---|---|---|---|
 219: | 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
 220: | 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
 221: | 9.1B | Recruitment | L3 ACC-3d | covered |
 222: | 9.1B | Temporary labour | L13 ACC-13 | covered |
 223: | 9.1B | Succession | L14 ACC-14b | covered |
 224: | 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
 225: | 9.1B | Finances | L14 RUL-14b | covered |
 226: | 9.1B | Branches, performance | L14 ACC-14a | covered |
 227: | 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
 228: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
 229: | 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
 230: | 9.2 | Visual language | L21 ACC-21 | covered |
 231: | 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
 232: | 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
 233: | 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
 234: | 9.3D | Disaster Recovery centre | none | GAP |
 235: | 9.3E | Synthex Media district | none | GAP |
 236: | 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
 237: | 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
 238: | 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
 239: | 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
 240: | 9.3 | Navigation grammar | L6 ACC-6c | covered |
 241: | 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
 242: | 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
 243: | 9.4 | Trainer and mentor | L9 ACC-9b | covered |
 244: | 9.4 | Work placement, career entry | none | GAP (not approved) |
 245: | 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
 246: | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
 247: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
 248: | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
 249: | 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
 250: | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
 251: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
 252: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
 253: | 9.6A | First session, owner | L8 ACC-8 | covered |
 254: | 9.6A | First session, technician | L2 ACC-2a-2d | covered for the single claim |
 255: | 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
 256: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a-b | covered |
 257: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
 258: | 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
 259: | 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
 260: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
 261: | 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
 262: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
 263: | 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
 264: | 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
 265: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
 266: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
 267: | 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
 268: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
 269: | 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
 270: | 11 | Events, Demo Days | L16 ACC-16 | covered |
 271: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
 272: | 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
 273: 
 274: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
 275: 
 276: ## Founder ratification
 277: - Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
 278: - Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1-12, L19 = 13-21).
 279: - Approve or reject each GAP row listed above (not approved as deferrals).
 280: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
 281: 
 282: ## Scoped decisions (not part of ratification)
 283: - D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
FILE: docs/GOVERNANCE.md
   1: # GOVERNANCE v1.1 - status and design (9 October)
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
  16: 
  17: Fingerprints (SHA-256, recorded 9 October):
  18: - docs/governance/charter.md: F131F59B954A9617DB80FD84B5F589C41F24C9B47AA08B60474D1EA0C34DF5A6
  19: 
  20: 
  21: ## Grill decisions and enforcer status
  22: - Hard boundary for pushing to staging: GitHub branch protection on Restoration-World, no push credentials for the agent, merges founder-only. The local enforcer is a speed bump, not the lock.
  23: - Enforcer review: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (reviewer provider cyber-content block). Recorded as unavailable, NOT cleared.
  24: - After round 9 fixed: redirect-before-subcommand, dd/cp into protected files, review-runner reviewer swap, receipts/ protected. Proof: 34 tests, RED 20 failures, GREEN pass (receipts/proof-r10.txt).
  25: - Phase 2 proceeds local only. Nothing is pushed until the founder confirms branch protection is on.
  26: - Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
  27: - Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
  28: - Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
FILE: docs/DECISION_REGISTER.md
   1: # DECISION REGISTER - Restoration World
   2: 
   3: Founder-intent conflicts and how each was handled (BRIEF stop condition 5). A conflict stops only the affected unit.
   4: 
   5: ## DR-001 - Onboarding module count: 21 vs 24
   6: - Source A: Linear "Project $3B Spec 03", section 9.5, Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING".
   7: - Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
   8: - Source order: Spec 03 says the Founder Master wins on conflict. Because the Founder Master figure is unverified, there is no verified conflict to apply.
   9: - Founder answer (grill, recorded in GOVERNANCE.md): build to 21 per Spec 03.
  10: - Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1-12, L19 = modules 13-21).
  11: - Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/LEVEL_MANIFEST.md' -Encoding UTF8 | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 178ms:
   1: # LEVEL MANIFEST v0.5 - Restoration World (DRAFT change, pending founder ratification)
   2: 
   3: Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1-12, L19 = modules 13-21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
   4: 
   5: Change log v0.4  v0.5:
   6: - Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
   7: - The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
   8: - L18: D-onboarding blocker removed.
   9: - L19: modules 13-24  13-21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
  10: 
  11: Founder decisions recorded 9 October that shape this manifest:
  12: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
  13: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
  14: - Build ahead of the Founder Master's order, playable slice only (L1-L8), fictional data.
  15: - Local test identity only.
  16: - Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
  17: 
  18: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
  19: 
  20: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
  21: - D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
  22: - D-assessors: named professional assessors. Blocks L24.
  23: - D-identity: real identity model. Blocks L23, L24.
  24: 
  25: Rules:
  26: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
  27: - A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
  28: - Prerequisites are transitive: a level inherits the blockers of everything it depends on.
  29: 
  30: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
  31: 
  32: ---
  33: 
  34: ## TIER A - Owner-first vertical slice (L1-L8)
  35: 
  36: ### L1 - Business profile and home base
  37: - Prerequisites: none.
  38: - ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
  39: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
  40: - ACC-1c owner camera: wide shot tilting to the building.
  41: - ACC-1d HUD: six-item top nav and four-stat header.
  42: - RUL-1 home base state comes from the service.
  43: - NEG-1 a profile with an address outside both Australia and New Zealand is refused.
  44: 
  45: ### L2 - Technician claim: loop proof and instance
  46: - Prerequisites: L1.
  47: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
  48: - ACC-2b moisture zones and drying progress visible on film.
  49: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
  50: - ACC-2d chosen option changes state; consequence visible.
  51: - ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
  52: - RUL-2a effects computed by the service only.
  53: - RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
  54: - NEG-2a a client attempts to change an effect value; the service rejects it.
  55: - NEG-2b an unsafe shortcut presented with no consequence fails the check.
  56: 
  57: ### L3 - Workforce, roles and recruitment
  58: - Prerequisites: L1.
  59: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
  60: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
  61: - ACC-3c each role sees and performs only its permitted actions.
  62: - ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
  63: - RUL-3a a role change keeps earned progression.
  64: - NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
  65: - NEG-3b a role attempts to read restricted information of another role; access denied.
  66: 
  67: ### L4 - Baseline capability and first resource decision
  68: - Prerequisites: L3.
  69: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
  70: - ACC-4b owner makes one resource or training decision; consequence visible.
  71: - ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
  72: - ACC-4d every decision card has a text alternative and keyboard-only operation.
  73: - NEG-4a a simulated value shown without its simulation label fails.
  74: - NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
  75: 
  76: ### L5 - Claim management and fairness
  77: - Prerequisites: L2, L3.
  78: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
  79: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
  80: - ACC-5c claim progresses with no two roles online at once.
  81: - ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
  82: - RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
  83: 
  84: ### L6 - Regional map, Queensland
  85: - Prerequisites: L1.
  86: - ACC-6a map zooms Australia  Queensland.
  87: - ACC-6b claim cluster shows as an operational marker from service state.
  88: - ACC-6c breadcrumb shows WORLD  REGION  NETWORK  BUSINESS.
  89: - NEG-6 a decorative region with no operational data is flagged.
  90: 
  91: ### L7 - Mission Control twin
  92: - Prerequisites: L3, L4.
  93: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
  94: - ACC-7b simulated values labelled "simulation".
  95: - ACC-7c Mission Control World tab reads the same state (parity).
  96: - NEG-7 a value without provenance fails.
  97: 
  98: ### L8 - Business coaching: first session
  99: - Prerequisites: L1-L5.
 100: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
 101: - RUL-8a no registration wall before the world is visible.
 102: - NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
 103: 
 104: ---
 105: 
 106: ## TIER B - Staff pathways, coaching depth, onboarding, content (L9-L20)
 107: 
 108: ### L9 - Team development, trainer role and culture
 109: - Prerequisites: L3, L4.
 110: - ACC-9a owner assigns training and mentoring; workload and fatigue shown.
 111: - ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
 112: - ACC-9c team culture score shown and labelled simulation.
 113: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
 114: 
 115: ### L10 - Management and operations
 116: - Prerequisites: L3, L5.
 117: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
 118: - NEG-10 a supervisor attempts an owner-only action; denied.
 119: 
 120: ### L11 - Administration
 121: - Prerequisites: L3, L5.
 122: - ACC-11 admin completes intake, customer communication and document control.
 123: - RUL-11 poor documentation lowers claim quality.
 124: 
 125: ### L12 - Estimator
 126: - Prerequisites: L3, L5.
 127: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
 128: 
 129: ### L13 - Temporary and surge worker
 130: - Prerequisites: L2, L3.
 131: - ACC-13 completes short onboarding and one simple authorised task.
 132: - NEG-13 attempts a task outside authority; refused.
 133: 
 134: ### L14 - Business growth, finances, succession and branches
 135: - Prerequisites: L5, L9.
 136: - ACC-14a capacity and branch expansion change only from earned capability and quality.
 137: - ACC-14b owner names a successor for a senior role; succession shown.
 138: - ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
 139: - RUL-14a spending alone changes no growth value.
 140: - RUL-14b business finances change only from decisions and claim outcomes.
 141: - NEG-14 a cosmetic upgrade with no capability milestone is refused.
 142: 
 143: ### L15 - Equipment and supplier bay
 144: - Prerequisites: L1.
 145: - ACC-15 supplier demo available.
 146: - RUL-15 buying a supplier item changes no earned value.
 147: 
 148: ### L16 - Events and Demo Day hall
 149: - Prerequisites: L8.
 150: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
 151: - RUL-16 each stage yields its stated value.
 152: 
 153: ### L17 - Claim loss set (12 scenarios � 3 tiers)
 154: - Prerequisites: L2, L5.
 155: - ACC-17a 36 scenarios load from data validated against the authoring schema.
 156: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
 157: - RUL-17 a mastered scenario yields no repeat major points (farming test).
 158: 
 159: ### L18 - NRPG onboarding modules 1-12
 160: - Prerequisites: L1, L3.
 161: - ACC-18a modules 1-12 completed in order.
 162: - ACC-18b each module records a learned state, never demonstrated.
 163: - ACC-18c art compliance check on this level's screens (quality-bar points 1-7).
 164: 
 165: ### L19 - NRPG onboarding modules 13-21, eligibility display
 166: - Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
 167: - ACC-19a modules 13-21 completed.
 168: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
 169: - NEG-19 eligibility shown with fewer than all modules fails.
 170: - ACC-19c art compliance check on this level's screens.
 171: 
 172: ### L20 - Interlocking claim across roles
 173: - Prerequisites: L10, L11, L12, L13.
 174: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
 175: - RUL-20 a technician error creates a documentation consequence for the administrator.
 176: - ACC-20c asynchronous: progresses with no two roles online together.
 177: 
 178: ---
 179: 
 180: ## TIER C - Polish (L21-L22)
 181: 
 182: ### L21 - Art direction pass
 183: - Prerequisites (explicit list): L1-L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
 184: - ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1-L17 and L20.
 185: - MAT semantic audit on every mesh used in those levels.
 186: 
 187: ### L22 - Performance and presets
 188: - Prerequisites: L21.
 189: - PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
 190: 
 191: ---
 192: 
 193: ## TIER D - Blocked (L23-L24)
 194: 
 195: ### L23 - Identity and resume
 196: - Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
 197: - ACC-23a player signs in on one device; progress saved.
 198: - ACC-23b same player resumes on a second device; progress identical.
 199: - NEG-23a a second person cannot read the first person's progress.
 200: - NEG-23b a role change does not duplicate the person record.
 201: 
 202: ### L24 - Learning and community records
 203: - Prerequisites: L23; D-assessors (BLOCKED).
 204: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
 205: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
 206: - NEG-24a simulated activity alone cannot reach DEMONSTRATED.
 207: - NEG-24b an expired record shows as expired, never as current.
 208: - NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
 209: - ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
 210: 
 211: ---
 212: 
 213: ## Requirement crosswalk (Spec 03)
 214: 
 215: Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
 216: 
 217: | Spec 03 | Requirement | Level / test IDs | Status |
 218: |---|---|---|---|
 219: | 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
 220: | 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
 221: | 9.1B | Recruitment | L3 ACC-3d | covered |
 222: | 9.1B | Temporary labour | L13 ACC-13 | covered |
 223: | 9.1B | Succession | L14 ACC-14b | covered |
 224: | 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
 225: | 9.1B | Finances | L14 RUL-14b | covered |
 226: | 9.1B | Branches, performance | L14 ACC-14a | covered |
 227: | 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
 228: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
 229: | 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
 230: | 9.2 | Visual language | L21 ACC-21 | covered |
 231: | 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
 232: | 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
 233: | 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
 234: | 9.3D | Disaster Recovery centre | none | GAP |
 235: | 9.3E | Synthex Media district | none | GAP |
 236: | 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
 237: | 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
 238: | 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
 239: | 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
 240: | 9.3 | Navigation grammar | L6 ACC-6c | covered |
 241: | 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
 242: | 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
 243: | 9.4 | Trainer and mentor | L9 ACC-9b | covered |
 244: | 9.4 | Work placement, career entry | none | GAP (not approved) |
 245: | 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
 246: | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
 247: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
 248: | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
 249: | 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
 250: | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
 251: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
 252: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
 253: | 9.6A | First session, owner | L8 ACC-8 | covered |
 254: | 9.6A | First session, technician | L2 ACC-2a-2d | covered for the single claim |
 255: | 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
 256: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a-b | covered |
 257: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
 258: | 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
 259: | 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
 260: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
 261: | 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
 262: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
 263: | 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
 264: | 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
 265: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
 266: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
 267: | 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
 268: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
 269: | 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
 270: | 11 | Events, Demo Days | L16 ACC-16 | covered |
 271: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
 272: | 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
 273: 
 274: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
 275: 
 276: ## Founder ratification
 277: - Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
 278: - Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1-12, L19 = 13-21).
 279: - Approve or reject each GAP row listed above (not approved as deferrals).
 280: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
 281: 
 282: ## Scoped decisions (not part of ratification)
 283: - D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git log -8 --format="%h %s" -- docs/LEVEL_MANIFEST.md; git diff -- docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 226ms:
0d52da1 Manifest v0.5: apply 21-module onboarding (UNI-2949); BRIEF v1.4, PLAN v1.5; DECISION_REGISTER DR-001; review brief D3
da5f15a Restoration World r0: governance, enforcer, plan

codex
The active onboarding definitions use 21 modules, and the earlier figure of 24 is retained as an unverified, logged conflict. I’m checking the v0.4-to-v0.5 diff and whether gate and test references agree across the documents.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff da5f15a HEAD -- docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 156ms:
diff --git a/docs/BRIEF.md b/docs/BRIEF.md
index 65a4e5b..93aa840 100644
--- a/docs/BRIEF.md
+++ b/docs/BRIEF.md
@@ -1,4 +1,6 @@
-# RESTORATION WORLD — BRIEF v1.3 (Godot 4.7 client, staged build)
+# RESTORATION WORLD — BRIEF v1.4 (Godot 4.7 client, staged build)
+
+Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
 
 ## AUTHORITY
 - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
@@ -24,14 +26,13 @@
 9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
-12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
+12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
 
 ## OPEN (blocking)
 - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
 - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
-- Founder ratification of LEVEL_MANIFEST.md v0.4 structure (gate G2) and approval of listed GAP rows.
-- Onboarding count (decision 12).
+- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
 
 ## ROUND 0 / ROUND 1 / ROUND 2 — CROSS-VENDOR REVIEW GATE
 - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
diff --git a/docs/DECISION_REGISTER.md b/docs/DECISION_REGISTER.md
new file mode 100644
index 0000000..5346c92
--- /dev/null
+++ b/docs/DECISION_REGISTER.md
@@ -0,0 +1,11 @@
+# DECISION REGISTER — Restoration World
+
+Founder-intent conflicts and how each was handled (BRIEF stop condition 5). A conflict stops only the affected unit.
+
+## DR-001 — Onboarding module count: 21 vs 24
+- Source A: Linear "Project $3B Spec 03", section 9.5, Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING".
+- Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
+- Source order: Spec 03 says the Founder Master wins on conflict. Because the Founder Master figure is unverified, there is no verified conflict to apply.
+- Founder answer (grill, recorded in GOVERNANCE.md): build to 21 per Spec 03.
+- Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21).
+- Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
diff --git a/docs/GAME_SYSTEMS_CONTRACT.md b/docs/GAME_SYSTEMS_CONTRACT.md
new file mode 100644
index 0000000..95bd6ae
--- /dev/null
+++ b/docs/GAME_SYSTEMS_CONTRACT.md
@@ -0,0 +1,32 @@
+# GAME SYSTEMS CONTRACT (design v0.1, draft for review)
+
+Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
+
+## Command and event model
+- Client sends a command: { id, type, actor, payload, expectedRevision }.
+- Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
+- Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
+- The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
+
+## Rule families (service-owned)
+- Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
+- Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
+- Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
+- Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
+- Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
+- Mastery: a mastered scenario gives no repeat major points (RUL-17).
+- Documentation: poor documentation lowers claim quality (RUL-11).
+
+## Read models
+- Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
+- Every value carries provenance; simulated values carry the label "simulation".
+
+## Schema
+- One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
+
+## Debug and privilege (BRIEF playtest harness)
+- DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
+- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
+
+## Determinism
+- Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
diff --git a/docs/GOVERNANCE.md b/docs/GOVERNANCE.md
index 32aa583..6d59fca 100644
--- a/docs/GOVERNANCE.md
+++ b/docs/GOVERNANCE.md
@@ -23,5 +23,6 @@ Fingerprints (SHA-256, recorded 9 October):
 - Enforcer review: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (reviewer provider cyber-content block). Recorded as unavailable, NOT cleared.
 - After round 9 fixed: redirect-before-subcommand, dd/cp into protected files, review-runner reviewer swap, receipts/ protected. Proof: 34 tests, RED 20 failures, GREEN pass (receipts/proof-r10.txt).
 - Phase 2 proceeds local only. Nothing is pushed until the founder confirms branch protection is on.
-- Onboarding count: build to 21 per Spec 03 (Founder Master says 24; conflict logged).
+- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
+- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
 - Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
diff --git a/docs/LEVEL_MANIFEST.md b/docs/LEVEL_MANIFEST.md
index a570b2e..6f7739d 100644
--- a/docs/LEVEL_MANIFEST.md
+++ b/docs/LEVEL_MANIFEST.md
@@ -1,6 +1,12 @@
-# LEVEL MANIFEST v0.4 — Restoration World (DRAFT, pending founder ratification)
+# LEVEL MANIFEST v0.5 — Restoration World (DRAFT change, pending founder ratification)
 
-Status: DRAFT. Supersedes v0.3. Not ratified. No level is DONE until the founder ratifies this version (gate G2).
+Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
+
+Change log v0.4 → v0.5:
+- Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
+- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
+- L18: D-onboarding blocker removed.
+- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
 
 Founder decisions recorded 9 October that shape this manifest:
 - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
@@ -12,7 +18,7 @@ Founder decisions recorded 9 October that shape this manifest:
 Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
 
 Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
-- D-onboarding: onboarding count, 24 (founder's stated) vs 21 (Spec 03). Blocks L18, L19.
+- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
 - D-assessors: named professional assessors. Blocks L24.
 - D-identity: real identity model. Blocks L23, L24.
 
@@ -151,14 +157,14 @@ Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it shoul
 - RUL-17 a mastered scenario yields no repeat major points (farming test).
 
 ### L18 — NRPG onboarding modules 1–12
-- Prerequisites: L1, L3. BLOCKED by D-onboarding for module numbering.
+- Prerequisites: L1, L3.
 - ACC-18a modules 1–12 completed in order.
 - ACC-18b each module records a learned state, never demonstrated.
 - ACC-18c art compliance check on this level's screens (quality-bar points 1–7).
 
-### L19 — NRPG onboarding modules 13–24, eligibility display
-- Prerequisites: L18; L24 (evidence verification). BLOCKED by D-onboarding and transitively by D-assessors and D-identity.
-- ACC-19a modules 13–24 completed.
+### L19 — NRPG onboarding modules 13–21, eligibility display
+- Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
+- ACC-19a modules 13–21 completed.
 - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
 - NEG-19 eligibility shown with fewer than all modules fails.
 - ACC-19c art compliance check on this level's screens.
@@ -240,6 +246,7 @@ Every row names a level and a test ID, or is GAP. Partial and GAP rows must be r
 | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
 | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
 | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
+| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
 | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
 | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
 | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
@@ -266,10 +273,11 @@ Every row names a level and a test ID, or is GAP. Partial and GAP rows must be r
 
 Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
 
-## Founder ratification (gate G2 — structure only)
-- Ratify manifest v0.4 structure, including the transitive prerequisite rule and the explicit L21 list.
+## Founder ratification
+- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
+- Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1–12, L19 = 13–21).
 - Approve or reject each GAP row listed above (not approved as deferrals).
 - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
 
 ## Scoped decisions (not part of ratification)
-- D-onboarding, D-assessors, D-identity: see top of this file.
+- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
diff --git a/docs/PLAN.md b/docs/PLAN.md
index f001af2..2b33f4e 100644
--- a/docs/PLAN.md
+++ b/docs/PLAN.md
@@ -1,14 +1,16 @@
-# PLAN v1.4 — Restoration World (for round 3 review)
+# PLAN v1.5 — Restoration World
+
+Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
 
 ## Two kinds of gate (consistent with BRIEF)
 
 GLOBAL GATES (block all protected actions and all levels):
 - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
-- G2 Manifest ratified: founder ratifies the manifest version in use (currently v0.4, pending).
+- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
 - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
 
 SCOPED DECISIONS (block only the levels that declare them):
-- D-onboarding: onboarding count 24 vs 21. Blocks L18 and L19 only.
+- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
 - D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
 - D-identity: real identity model. Blocks L23 and L24 only.
 
@@ -52,10 +54,10 @@ Phase 6 — Levels (per manifest order, prerequisites enforced)
 - Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
 - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
 - Before each level is built: exact checks written and shown to the founder.
-- Scoped decisions block only: D-onboarding (L18, L19), D-assessors (L24), D-identity (L23, L24).
+- Scoped decisions block only: D-assessors (L24, and L19 through L24), D-identity (L23, L24, and L19 through L24).
 
 Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
 
 Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
 
-Known open items: onboarding count; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
+Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
diff --git a/docs/PLAYER_PATHWAY_MAP.md b/docs/PLAYER_PATHWAY_MAP.md
new file mode 100644
index 0000000..7226b83
--- /dev/null
+++ b/docs/PLAYER_PATHWAY_MAP.md
@@ -0,0 +1,30 @@
+# PLAYER PATHWAY MAP (design v0.1, draft for review)
+
+Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.5.
+
+## First session, owner (9.6A, L8 ACC-8)
+All seven must complete in one session:
+- Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
+- No registration wall before the world is visible (RUL-8a). No streak loss, timer or purchase-to-progress in the flow (NEG-8).
+
+## Owner path
+- L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
+
+## Staff pathways (9.4, 9.5)
+- Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
+- Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
+- Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
+- Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
+
+## Interlocking claim (9.6, L20)
+- intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
+- A technician error creates a documentation consequence for the administrator (RUL-20).
+
+## Frictions removed (9.8)
+- One identity, cross-device resume (L23, blocked by D-identity).
+- Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
+
+## Not mapped here (GAP or deferred)
+- Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
+## Open
+- Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
diff --git a/docs/PROGRESSION_EVIDENCE_MODEL.md b/docs/PROGRESSION_EVIDENCE_MODEL.md
new file mode 100644
index 0000000..58bcfd3
--- /dev/null
+++ b/docs/PROGRESSION_EVIDENCE_MODEL.md
@@ -0,0 +1,31 @@
+# PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)
+
+Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.
+
+## Ladder
+- LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
+- NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
+- Simulation can reach SIMULATED and no higher (NEG-24a).
+- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
+- VERIFIED needs a qualification record or employer sign-off (ACC-24b).
+
+## Record rules
+- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
+- Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
+- Never use "certified" or "ready for certification" against a person.
+
+## Four separate progression values (10.2)
+- Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
+
+## Learning weighting (10.3)
+- attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
+- Mentoring raises a mentee's capability more than attendance alone (RUL-9).
+
+## NRPG eligibility (L19)
+- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (through L24).
+
+## Anti-engagement-trap rules
+- No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
+
+## Open
+- Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
diff --git a/docs/RESTORATION_WORLD_BLUEPRINT.md b/docs/RESTORATION_WORLD_BLUEPRINT.md
new file mode 100644
index 0000000..a9bec41
--- /dev/null
+++ b/docs/RESTORATION_WORLD_BLUEPRINT.md
@@ -0,0 +1,36 @@
+# RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)
+
+Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.4 and LEVEL_MANIFEST v0.5. Nothing here changes either.
+
+## What it is
+- A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
+- Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.
+
+## One world state, many renderers (BRIEF architecture rule)
+- Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
+- Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
+- Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
+- Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.
+
+## Hub and instance (9.14)
+- Hub: home base (L1). Always present, shows earned state.
+- Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
+- District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
+
+## Four separate values
+- Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
+- Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
+
+## Evidence ladder
+- LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
+- The word "certified" is never used against a person.
+
+## Region and presentation
+- Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
+- Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
+- Budget: under 150,000 triangles on screen, under 2 GB textures resident.
+
+## Out of scope (approved deferrals, decision 5)
+- External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
+## Not yet approved (GAP rows, shown in the manifest crosswalk)
+- Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
diff --git a/docs/SCENARIO_AUTHORING_SPEC.md b/docs/SCENARIO_AUTHORING_SPEC.md
new file mode 100644
index 0000000..aca1661
--- /dev/null
+++ b/docs/SCENARIO_AUTHORING_SPEC.md
@@ -0,0 +1,26 @@
+# SCENARIO AUTHORING SPEC (design v0.1, draft for review)
+
+Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).
+
+## Purpose
+- Scenarios are data, not code. The service loads them; the client only renders them.
+- L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
+
+## Scenario shape (fields to be finalised in the shared JSON schema)
+- id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
+- Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
+- Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
+
+## Tiers (9.10)
+- Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
+
+## Validation
+- Schema validation on load; failing scenarios are refused with a reason.
+- Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
+- Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
+
+## Parity
+- Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state and replay. A separate command-sequence parity test sends the same commands, including stale-revision ones, to both and compares the accept/reject responses, because replaying accepted events alone cannot show conflict rejection.
+
+## Open
+- Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n -- '24|13[-–]24|D-onboarding|ratif|PRF-22|D-assessors|D-identity' docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md" in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 178ms:
docs/PROGRESSION_EVIDENCE_MODEL.md:8:- Simulation can reach SIMULATED and no higher (NEG-24a).
docs/PROGRESSION_EVIDENCE_MODEL.md:9:- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
docs/PROGRESSION_EVIDENCE_MODEL.md:10:- VERIFIED needs a qualification record or employer sign-off (ACC-24b).
docs/PROGRESSION_EVIDENCE_MODEL.md:13:- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
docs/PROGRESSION_EVIDENCE_MODEL.md:25:- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (through L24).
docs/PROGRESSION_EVIDENCE_MODEL.md:31:- Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
docs/PLAYER_PATHWAY_MAP.md:24:- One identity, cross-device resume (L23, blocked by D-identity).
docs/PLAYER_PATHWAY_MAP.md:30:- Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
docs/GOVERNANCE.md:18:- docs/governance/charter.md: F131F59B954A9617DB80FD84B5F589C41F24C9B47AA08B60474D1EA0C34DF5A6
docs/GOVERNANCE.md:26:- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
docs/GOVERNANCE.md:27:- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
docs/GOVERNANCE.md:28:- Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
docs/PLAN.md:9:- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
docs/PLAN.md:13:- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
docs/PLAN.md:14:- D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
docs/PLAN.md:15:- D-identity: real identity model. Blocks L23 and L24 only.
docs/PLAN.md:28:- Founder ratifies manifest (G2).
docs/PLAN.md:54:- Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
docs/PLAN.md:57:- Scoped decisions block only: D-assessors (L24, and L19 through L24), D-identity (L23, L24, and L19 through L24).
docs/PLAN.md:63:Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
docs/BRIEF.md:15:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md:26:9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
docs/BRIEF.md:29:12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
docs/BRIEF.md:35:- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
docs/BRIEF.md:82:3. Identity: levels 23–24 wait for the identity ruling.
docs/DECISION_REGISTER.md:5:## DR-001 — Onboarding module count: 21 vs 24
docs/DECISION_REGISTER.md:7:- Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
docs/DECISION_REGISTER.md:11:- Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
docs/LEVEL_MANIFEST.md:1:# LEVEL MANIFEST v0.5 — Restoration World (DRAFT change, pending founder ratification)
docs/LEVEL_MANIFEST.md:3:Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
docs/LEVEL_MANIFEST.md:7:- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
docs/LEVEL_MANIFEST.md:8:- L18: D-onboarding blocker removed.
docs/LEVEL_MANIFEST.md:9:- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
docs/LEVEL_MANIFEST.md:20:Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
docs/LEVEL_MANIFEST.md:21:- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
docs/LEVEL_MANIFEST.md:22:- D-assessors: named professional assessors. Blocks L24.
docs/LEVEL_MANIFEST.md:23:- D-identity: real identity model. Blocks L23, L24.
docs/LEVEL_MANIFEST.md:166:- Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
docs/LEVEL_MANIFEST.md:183:- Prerequisites (explicit list): L1–L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
docs/LEVEL_MANIFEST.md:189:- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
docs/LEVEL_MANIFEST.md:193:## TIER D — Blocked (L23–L24)
docs/LEVEL_MANIFEST.md:196:- Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
docs/LEVEL_MANIFEST.md:202:### L24 — Learning and community records
docs/LEVEL_MANIFEST.md:203:- Prerequisites: L23; D-assessors (BLOCKED).
docs/LEVEL_MANIFEST.md:204:- ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
docs/LEVEL_MANIFEST.md:205:- ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
docs/LEVEL_MANIFEST.md:206:- NEG-24a simulated activity alone cannot reach DEMONSTRATED.
docs/LEVEL_MANIFEST.md:207:- NEG-24b an expired record shows as expired, never as current.
docs/LEVEL_MANIFEST.md:208:- NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
docs/LEVEL_MANIFEST.md:209:- ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
docs/LEVEL_MANIFEST.md:215:Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
docs/LEVEL_MANIFEST.md:249:| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
docs/LEVEL_MANIFEST.md:262:| 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
docs/LEVEL_MANIFEST.md:271:| 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
docs/LEVEL_MANIFEST.md:274:Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
docs/LEVEL_MANIFEST.md:276:## Founder ratification
docs/LEVEL_MANIFEST.md:277:- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
docs/LEVEL_MANIFEST.md:278:- Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1–12, L19 = 13–21).
docs/LEVEL_MANIFEST.md:280:- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
docs/LEVEL_MANIFEST.md:282:## Scoped decisions (not part of ratification)
docs/LEVEL_MANIFEST.md:283:- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.

codex
The manifest diff preserves the other level definitions, test IDs, prerequisite edges and existing crosswalk rows. I found conflicting gate language, plus ambiguities in the blocker summary and evidence crosswalk; I’m checking their severity for the final findings.
codex
1. **BLOCKING — docs/GOVERNANCE.md:25,27; docs/PLAN.md:7–9,32.** Governance says Phase 2 proceeds locally while G1 remains uncleared and the v0.5 G2 ratification is pending. PLAN explicitly requires G1 and G2 before Phase 2. Reconcile this authorization with the gate requirements.

2. **NOTE — docs/LEVEL_MANIFEST.md:3; docs/BRIEF.md:15; docs/PLAN.md:7–9.** The v0.4-to-v0.5 diff replaces the explicit all-level ratification requirement with wording mentioning L18/L19. The brief and plan retain global G2. Restate the global requirement so the onboarding amendment cannot be interpreted as narrowing it.

3. **NOTE — docs/PLAN.md:15,57; docs/LEVEL_MANIFEST.md:166,183,203.** “L23 and L24 only” omits L19’s inherited identity blocker, while “L19 through L24” can be mistaken for an inclusive range. State the affected sets explicitly: assessors block L19/L24; identity blocks L19/L23/L24. L20–L22 inherit neither decision.

4. **NOTE — docs/LEVEL_MANIFEST.md:262.** The professional-evidence crosswalk says “covered once D-assessors resolved,” but L24 also requires identity resolution through L23. Its test list also omits ACC-24b, which checks VERIFIED evidence. Include both blockers and ACC-24b.

5. **NOTE — docs/LEVEL_MANIFEST.md:189,280.** PRF-22 remains correctly marked as awaiting founder confirmation. However, it defines a stall without specifying an allowable stall count or duration in the pass condition. Clarify that acceptance criterion during confirmation.

6. **NOTE — docs/LEVEL_MANIFEST.md:7–9,159–169,249,278; docs/DECISION_REGISTER.md:5–11.** The active onboarding definitions consistently use 21 modules; D-onboarding no longer blocks. Remaining 24/13–24 references describe the unverified conflict or historical change. Ratification remains explicitly pending. Comparison with v0.4 confirms no unrelated level definitions, test IDs, prerequisite edges or existing crosswalk rows changed. The design documents retain service authority and prohibit simulation alone from granting DEMONSTRATED or VERIFIED status.

VERDICT: BLOCKED
tokens used
55,357
1. **BLOCKING — docs/GOVERNANCE.md:25,27; docs/PLAN.md:7–9,32.** Governance says Phase 2 proceeds locally while G1 remains uncleared and the v0.5 G2 ratification is pending. PLAN explicitly requires G1 and G2 before Phase 2. Reconcile this authorization with the gate requirements.

2. **NOTE — docs/LEVEL_MANIFEST.md:3; docs/BRIEF.md:15; docs/PLAN.md:7–9.** The v0.4-to-v0.5 diff replaces the explicit all-level ratification requirement with wording mentioning L18/L19. The brief and plan retain global G2. Restate the global requirement so the onboarding amendment cannot be interpreted as narrowing it.

3. **NOTE — docs/PLAN.md:15,57; docs/LEVEL_MANIFEST.md:166,183,203.** “L23 and L24 only” omits L19’s inherited identity blocker, while “L19 through L24” can be mistaken for an inclusive range. State the affected sets explicitly: assessors block L19/L24; identity blocks L19/L23/L24. L20–L22 inherit neither decision.

4. **NOTE — docs/LEVEL_MANIFEST.md:262.** The professional-evidence crosswalk says “covered once D-assessors resolved,” but L24 also requires identity resolution through L23. Its test list also omits ACC-24b, which checks VERIFIED evidence. Include both blockers and ACC-24b.

5. **NOTE — docs/LEVEL_MANIFEST.md:189,280.** PRF-22 remains correctly marked as awaiting founder confirmation. However, it defines a stall without specifying an allowable stall count or duration in the pass condition. Clarify that acceptance criterion during confirmation.

6. **NOTE — docs/LEVEL_MANIFEST.md:7–9,159–169,249,278; docs/DECISION_REGISTER.md:5–11.** The active onboarding definitions consistently use 21 modules; D-onboarding no longer blocks. Remaining 24/13–24 references describe the unverified conflict or historical change. Ratification remains explicitly pending. Comparison with v0.4 confirms no unrelated level definitions, test IDs, prerequisite edges or existing crosswalk rows changed. The design documents retain service authority and prohibit simulation alone from granting DEMONSTRATED or VERIFIED status.

VERDICT: BLOCKED

REVIEWED-HEAD: 0d52da1c38e0efb9f792a4399f63d747734c6a65
