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
session id: 01a1283d-db61-7993-a956-f36a82ebd011
--------
user
Read docs/DESIGN-REVIEW-PROMPT.md and follow it exactly.
codex
I’ll read the design review prompt and follow its required scope and output format.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command 'Get-Content -LiteralPath docs/DESIGN-REVIEW-PROMPT.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 315ms:
C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
command because it was defined in a different language mode. To invoke this command without importing its contents, 
omit the '.' operator.
At line:1 char:1
+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
 
# Design review brief (cross-vendor, manifest v0.5; round D4 re-checks the D3 findings in receipts/roundD3-codex.md)

Earlier rounds D1 and D2 used the previous version of this brief (see git history).

You are an independent reviewer. Read only these files: receipts/roundD3-codex.md (previous round's findings only), docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md, docs/DECISION_REGISTER.md, docs/RESTORATION_WORLD_BLUEPRINT.md, docs/PLAYER_PATHWAY_MAP.md, docs/GAME_SYSTEMS_CONTRACT.md, docs/PROGRESSION_EVIDENCE_MODEL.md, docs/SCENARIO_AUTHORING_SPEC.md.

Context you may rely on: Linear "Project $3B Spec 03", section 9.5 (Business Owner Path), contains the step "21-MODULE NRPG / BUSINESS ONBOARDING". You cannot open it; treat it as quoted.

This round checks LEVEL_MANIFEST v0.5, which applies one founder decision: onboarding is built to 21 modules (L18 = 1�?"12, L19 = 13�?"21) and D-onboarding no longer blocks.

Check:
- Is each finding in receipts/roundD3-codex.md resolved, or explicitly queued as stated in the manifest change log? In particular the BLOCKING finding on Phase 2 versus gates G1/G2.
- Is the 21-module change applied consistently across every file, with no remaining reference to 24 modules, 13�?"24, or D-onboarding as a blocker?
- Does v0.5 change anything beyond the onboarding count (levels, test IDs, prerequisites, crosswalk rows other than the added onboarding row)?
- Is the 24-vs-21 conflict stated accurately (24 unverified, logged, not silently resolved) and is v0.5 marked as awaiting founder ratification?
- Does any statement contradict the brief, the manifest, or another design document?
- Does any rule or test ID cited not exist in the manifest, or mean something different there?
- Does any document give the Godot client authority over a rule, or claim an evidence level the manifest forbids?
- Are the remaining open decisions (assessors, identity, GAP rows, PRF-22) stated accurately?

Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg -n "''^" receipts/roundD3-codex.md docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 158ms:
docs/PROGRESSION_EVIDENCE_MODEL.md:1:# PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)
docs/PROGRESSION_EVIDENCE_MODEL.md:2:
docs/PROGRESSION_EVIDENCE_MODEL.md:3:Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.
docs/PROGRESSION_EVIDENCE_MODEL.md:4:
docs/PROGRESSION_EVIDENCE_MODEL.md:5:## Ladder
docs/PROGRESSION_EVIDENCE_MODEL.md:6:- LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
docs/PROGRESSION_EVIDENCE_MODEL.md:7:- NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
docs/PROGRESSION_EVIDENCE_MODEL.md:8:- Simulation can reach SIMULATED and no higher (NEG-24a).
docs/PROGRESSION_EVIDENCE_MODEL.md:9:- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
docs/PROGRESSION_EVIDENCE_MODEL.md:10:- VERIFIED needs a qualification record or employer sign-off (ACC-24b).
docs/PROGRESSION_EVIDENCE_MODEL.md:11:
docs/PROGRESSION_EVIDENCE_MODEL.md:12:## Record rules
docs/PROGRESSION_EVIDENCE_MODEL.md:13:- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
docs/PROGRESSION_EVIDENCE_MODEL.md:14:- Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
docs/PROGRESSION_EVIDENCE_MODEL.md:15:- Never use "certified" or "ready for certification" against a person.
docs/PROGRESSION_EVIDENCE_MODEL.md:16:
docs/PROGRESSION_EVIDENCE_MODEL.md:17:## Four separate progression values (10.2)
docs/PROGRESSION_EVIDENCE_MODEL.md:18:- Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
docs/PROGRESSION_EVIDENCE_MODEL.md:19:
docs/PROGRESSION_EVIDENCE_MODEL.md:20:## Learning weighting (10.3)
docs/PROGRESSION_EVIDENCE_MODEL.md:21:- attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
docs/PROGRESSION_EVIDENCE_MODEL.md:22:- Mentoring raises a mentee's capability more than attendance alone (RUL-9).
docs/PROGRESSION_EVIDENCE_MODEL.md:23:
docs/PROGRESSION_EVIDENCE_MODEL.md:24:## NRPG eligibility (L19)
docs/PROGRESSION_EVIDENCE_MODEL.md:25:- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (via the L24 prerequisite).
docs/PROGRESSION_EVIDENCE_MODEL.md:26:
docs/PROGRESSION_EVIDENCE_MODEL.md:27:## Anti-engagement-trap rules
docs/PROGRESSION_EVIDENCE_MODEL.md:28:- No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
docs/PROGRESSION_EVIDENCE_MODEL.md:29:
docs/PROGRESSION_EVIDENCE_MODEL.md:30:## Open
docs/PROGRESSION_EVIDENCE_MODEL.md:31:- Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
docs/SCENARIO_AUTHORING_SPEC.md:1:# SCENARIO AUTHORING SPEC (design v0.1, draft for review)
docs/SCENARIO_AUTHORING_SPEC.md:2:
docs/SCENARIO_AUTHORING_SPEC.md:3:Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).
docs/SCENARIO_AUTHORING_SPEC.md:4:
docs/SCENARIO_AUTHORING_SPEC.md:5:## Purpose
docs/SCENARIO_AUTHORING_SPEC.md:6:- Scenarios are data, not code. The service loads them; the client only renders them.
docs/SCENARIO_AUTHORING_SPEC.md:7:- L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
docs/SCENARIO_AUTHORING_SPEC.md:8:
docs/SCENARIO_AUTHORING_SPEC.md:9:## Scenario shape (fields to be finalised in the shared JSON schema)
docs/SCENARIO_AUTHORING_SPEC.md:10:- id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
docs/SCENARIO_AUTHORING_SPEC.md:11:- Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
docs/SCENARIO_AUTHORING_SPEC.md:12:- Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
docs/SCENARIO_AUTHORING_SPEC.md:13:
docs/SCENARIO_AUTHORING_SPEC.md:14:## Tiers (9.10)
docs/SCENARIO_AUTHORING_SPEC.md:15:- Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
docs/SCENARIO_AUTHORING_SPEC.md:16:
docs/SCENARIO_AUTHORING_SPEC.md:17:## Validation
docs/SCENARIO_AUTHORING_SPEC.md:18:- Schema validation on load; failing scenarios are refused with a reason.
docs/SCENARIO_AUTHORING_SPEC.md:19:- Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
docs/SCENARIO_AUTHORING_SPEC.md:20:- Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
docs/SCENARIO_AUTHORING_SPEC.md:21:
docs/SCENARIO_AUTHORING_SPEC.md:22:## Parity
docs/SCENARIO_AUTHORING_SPEC.md:23:- Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state and replay. A separate command-sequence parity test sends the same commands, including stale-revision ones, to both and compares the accept/reject responses, because replaying accepted events alone cannot show conflict rejection.
docs/SCENARIO_AUTHORING_SPEC.md:24:
docs/SCENARIO_AUTHORING_SPEC.md:25:## Open
docs/SCENARIO_AUTHORING_SPEC.md:26:- Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.
docs/GAME_SYSTEMS_CONTRACT.md:1:# GAME SYSTEMS CONTRACT (design v0.1, draft for review)
docs/GAME_SYSTEMS_CONTRACT.md:2:
docs/GAME_SYSTEMS_CONTRACT.md:3:Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
docs/GAME_SYSTEMS_CONTRACT.md:4:
docs/GAME_SYSTEMS_CONTRACT.md:5:## Command and event model
docs/GAME_SYSTEMS_CONTRACT.md:6:- Client sends a command: { id, type, actor, payload, expectedRevision }.
docs/GAME_SYSTEMS_CONTRACT.md:7:- Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
docs/GAME_SYSTEMS_CONTRACT.md:8:- Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
docs/GAME_SYSTEMS_CONTRACT.md:9:- The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
docs/GAME_SYSTEMS_CONTRACT.md:10:
docs/GAME_SYSTEMS_CONTRACT.md:11:## Rule families (service-owned)
docs/GAME_SYSTEMS_CONTRACT.md:12:- Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
docs/GAME_SYSTEMS_CONTRACT.md:13:- Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
docs/GAME_SYSTEMS_CONTRACT.md:14:- Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
docs/GAME_SYSTEMS_CONTRACT.md:15:- Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
docs/GAME_SYSTEMS_CONTRACT.md:16:- Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
docs/GAME_SYSTEMS_CONTRACT.md:17:- Mastery: a mastered scenario gives no repeat major points (RUL-17).
docs/GAME_SYSTEMS_CONTRACT.md:18:- Documentation: poor documentation lowers claim quality (RUL-11).
docs/GAME_SYSTEMS_CONTRACT.md:19:
docs/GAME_SYSTEMS_CONTRACT.md:20:## Read models
docs/GAME_SYSTEMS_CONTRACT.md:21:- Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
docs/GAME_SYSTEMS_CONTRACT.md:22:- Every value carries provenance; simulated values carry the label "simulation".
docs/GAME_SYSTEMS_CONTRACT.md:23:
docs/GAME_SYSTEMS_CONTRACT.md:24:## Schema
docs/GAME_SYSTEMS_CONTRACT.md:25:- One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
docs/GAME_SYSTEMS_CONTRACT.md:26:
docs/GAME_SYSTEMS_CONTRACT.md:27:## Debug and privilege (BRIEF playtest harness)
docs/GAME_SYSTEMS_CONTRACT.md:28:- DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
docs/GAME_SYSTEMS_CONTRACT.md:29:- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
docs/GAME_SYSTEMS_CONTRACT.md:30:
docs/GAME_SYSTEMS_CONTRACT.md:31:## Determinism
docs/GAME_SYSTEMS_CONTRACT.md:32:- Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
docs/PLAYER_PATHWAY_MAP.md:1:# PLAYER PATHWAY MAP (design v0.1, draft for review)
docs/PLAYER_PATHWAY_MAP.md:2:
docs/PLAYER_PATHWAY_MAP.md:3:Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.5.
docs/PLAYER_PATHWAY_MAP.md:4:
docs/PLAYER_PATHWAY_MAP.md:5:## First session, owner (9.6A, L8 ACC-8)
docs/PLAYER_PATHWAY_MAP.md:6:All seven must complete in one session:
docs/PLAYER_PATHWAY_MAP.md:7:- Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
docs/PLAYER_PATHWAY_MAP.md:8:- No registration wall before the world is visible (RUL-8a). No streak loss, timer or purchase-to-progress in the flow (NEG-8).
docs/PLAYER_PATHWAY_MAP.md:9:
docs/PLAYER_PATHWAY_MAP.md:10:## Owner path
docs/PLAYER_PATHWAY_MAP.md:11:- L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
docs/PLAYER_PATHWAY_MAP.md:12:
docs/PLAYER_PATHWAY_MAP.md:13:## Staff pathways (9.4, 9.5)
docs/PLAYER_PATHWAY_MAP.md:14:- Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
docs/PLAYER_PATHWAY_MAP.md:15:- Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
docs/PLAYER_PATHWAY_MAP.md:16:- Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
docs/PLAYER_PATHWAY_MAP.md:17:- Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
docs/PLAYER_PATHWAY_MAP.md:18:
docs/PLAYER_PATHWAY_MAP.md:19:## Interlocking claim (9.6, L20)
docs/PLAYER_PATHWAY_MAP.md:20:- intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
docs/PLAYER_PATHWAY_MAP.md:21:- A technician error creates a documentation consequence for the administrator (RUL-20).
docs/PLAYER_PATHWAY_MAP.md:22:
docs/PLAYER_PATHWAY_MAP.md:23:## Frictions removed (9.8)
docs/PLAYER_PATHWAY_MAP.md:24:- One identity, cross-device resume (L23, blocked by D-identity).
docs/PLAYER_PATHWAY_MAP.md:25:- Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
docs/PLAYER_PATHWAY_MAP.md:26:
docs/PLAYER_PATHWAY_MAP.md:27:## Not mapped here (GAP or deferred)
docs/PLAYER_PATHWAY_MAP.md:28:- Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
docs/PLAYER_PATHWAY_MAP.md:29:## Open
docs/PLAYER_PATHWAY_MAP.md:30:- Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
docs/GOVERNANCE.md:1:# GOVERNANCE v1.1 — status and design (9 October)
docs/GOVERNANCE.md:2:
docs/GOVERNANCE.md:3:Design (decided):
docs/GOVERNANCE.md:4:- Canonical copies live in this repo under docs/governance/, each with a SHA-256 fingerprint recorded here.
docs/GOVERNANCE.md:5:- Desktop copies are mirrors. Every run compares fingerprints. A mismatch stops the run.
docs/GOVERNANCE.md:6:- Only the founder approves a rule change. The agent may propose a change; it may not apply one.
docs/GOVERNANCE.md:7:- Every protected action needs a receipt naming the exact rule fingerprints it passed under.
docs/GOVERNANCE.md:8:
docs/GOVERNANCE.md:9:Status of each gate:
docs/GOVERNANCE.md:10:- Self-improvement charter: ADOPTED with the sandbox swapped for a local folder on the desktop. Canonical copy to be written to docs/governance/charter.md.
docs/GOVERNANCE.md:11:- Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
docs/GOVERNANCE.md:12:- Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
docs/GOVERNANCE.md:13:- Desktop status (checked): autonomy-ladder and proof-discipline found under .claude\skills. Named skills enforcer, self-improvement-charter and standing-loop not found at expected paths; enforcement-loop not at its expected path.
docs/GOVERNANCE.md:14:
docs/GOVERNANCE.md:15:Gate for this repo right now: no protected action runs until the enforcer is adopted and fingerprinted. Local, reversible steps only until then.
docs/GOVERNANCE.md:16:
docs/GOVERNANCE.md:17:Fingerprints (SHA-256, recorded 9 October):
docs/GOVERNANCE.md:18:- docs/governance/charter.md: F131F59B954A9617DB80FD84B5F589C41F24C9B47AA08B60474D1EA0C34DF5A6
docs/GOVERNANCE.md:19:
docs/GOVERNANCE.md:20:
docs/GOVERNANCE.md:21:## Grill decisions and enforcer status
docs/GOVERNANCE.md:22:- Hard boundary for pushing to staging: GitHub branch protection on Restoration-World, no push credentials for the agent, merges founder-only. The local enforcer is a speed bump, not the lock.
docs/GOVERNANCE.md:23:- Enforcer review: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (reviewer provider cyber-content block). Recorded as unavailable, NOT cleared.
docs/GOVERNANCE.md:24:- After round 9 fixed: redirect-before-subcommand, dd/cp into protected files, review-runner reviewer swap, receipts/ protected. Proof: 34 tests, RED 20 failures, GREEN pass (receipts/proof-r10.txt).
docs/GOVERNANCE.md:25:- Phase 2 proceeds local only. Nothing is pushed until the founder confirms branch protection is on. This is the recorded exception to PLAN Phase 2's G1/G2 requirement; it covers local Phase 2 steps only (see PLAN.md Phase 2).
docs/GOVERNANCE.md:26:- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
docs/GOVERNANCE.md:27:- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
docs/GOVERNANCE.md:28:- Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
docs/DECISION_REGISTER.md:1:# DECISION REGISTER — Restoration World
docs/DECISION_REGISTER.md:2:
docs/DECISION_REGISTER.md:3:Founder-intent conflicts and how each was handled (BRIEF stop condition 5). A conflict stops only the affected unit.
docs/DECISION_REGISTER.md:4:
docs/DECISION_REGISTER.md:5:## DR-001 — Onboarding module count: 21 vs 24
docs/DECISION_REGISTER.md:6:- Source A: Linear "Project $3B Spec 03", section 9.5, Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING".
docs/DECISION_REGISTER.md:7:- Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
docs/DECISION_REGISTER.md:8:- Source order: Spec 03 says the Founder Master wins on conflict. Because the Founder Master figure is unverified, there is no verified conflict to apply.
docs/DECISION_REGISTER.md:9:- Founder answer (grill, recorded in GOVERNANCE.md): build to 21 per Spec 03.
docs/DECISION_REGISTER.md:10:- Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21).
docs/DECISION_REGISTER.md:11:- Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
docs/BRIEF.md:1:# RESTORATION WORLD — BRIEF v1.4 (Godot 4.7 client, staged build)
docs/BRIEF.md:2:
docs/BRIEF.md:3:Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
docs/BRIEF.md:4:
docs/BRIEF.md:5:## AUTHORITY
docs/BRIEF.md:6:- Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
docs/BRIEF.md:7:- Source order, highest first:
docs/BRIEF.md:8:  1. Legal, safety and security rules (any source).
docs/BRIEF.md:9:  2. Founder Master Intent v1.2 (Google Drive).
docs/BRIEF.md:10:  3. Linear "Project $3B Spec 03".
docs/BRIEF.md:11:  4. Spec 06.
docs/BRIEF.md:12:  5. Linear UNI-2774.
docs/BRIEF.md:13:  6. This brief and LEVEL_MANIFEST.md.
docs/BRIEF.md:14:- A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
docs/BRIEF.md:15:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md:16:
docs/BRIEF.md:17:## FOUNDER DECISIONS RECORDED (9 October)
docs/BRIEF.md:18:1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
docs/BRIEF.md:19:2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
docs/BRIEF.md:20:3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
docs/BRIEF.md:21:4. Level manifest: levels 1–22 structure approved; exact checks written before each level is built.
docs/BRIEF.md:22:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
docs/BRIEF.md:23:6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
docs/BRIEF.md:24:7. Engine: Godot 4.7.
docs/BRIEF.md:25:8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
docs/BRIEF.md:26:9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
docs/BRIEF.md:27:10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
docs/BRIEF.md:28:11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
docs/BRIEF.md:29:12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
docs/BRIEF.md:30:13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
docs/BRIEF.md:31:
docs/BRIEF.md:32:## OPEN (blocking)
docs/BRIEF.md:33:- Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
docs/BRIEF.md:34:- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
docs/BRIEF.md:35:- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
docs/BRIEF.md:36:
docs/BRIEF.md:37:## ROUND 0 / ROUND 1 / ROUND 2 — CROSS-VENDOR REVIEW GATE
docs/BRIEF.md:38:- Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
docs/BRIEF.md:39:- Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
docs/BRIEF.md:40:- Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
docs/BRIEF.md:41:- The review gates the next phase only. It does not certify the build.
docs/BRIEF.md:42:
docs/BRIEF.md:43:## ARCHITECTURE RULE
docs/BRIEF.md:44:- ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
docs/BRIEF.md:45:- The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
docs/BRIEF.md:46:- Mission Control's World tab reads the same state.
docs/BRIEF.md:47:- JSON schema defined once; GDScript types generated from it.
docs/BRIEF.md:48:
docs/BRIEF.md:49:## PLAYTEST HARNESS
docs/BRIEF.md:50:- DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
docs/BRIEF.md:51:- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
docs/BRIEF.md:52:- Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
docs/BRIEF.md:53:- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
docs/BRIEF.md:54:- Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
docs/BRIEF.md:55:
docs/BRIEF.md:56:## LEVELS
docs/BRIEF.md:57:- Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
docs/BRIEF.md:58:- Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
docs/BRIEF.md:59:- A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
docs/BRIEF.md:60:- Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
docs/BRIEF.md:61:
docs/BRIEF.md:62:## EVIDENCE AND LANGUAGE
docs/BRIEF.md:63:- Ladder: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
docs/BRIEF.md:64:- Never "certified" or "ready for certification" against a person.
docs/BRIEF.md:65:- Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
docs/BRIEF.md:66:- Australian and New Zealand addresses, AUD and local time.
docs/BRIEF.md:67:
docs/BRIEF.md:68:## ASSETS
docs/BRIEF.md:69:- Textures and skies: Poly Haven (CC0), licence recorded per file.
docs/BRIEF.md:70:- Buildings and rooms: modular kit modelled in Blender.
docs/BRIEF.md:71:- Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
docs/BRIEF.md:72:- Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
docs/BRIEF.md:73:
docs/BRIEF.md:74:## RECEIPTS AND REPORTING
docs/BRIEF.md:75:- receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
docs/BRIEF.md:76:- One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
docs/BRIEF.md:77:- After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
docs/BRIEF.md:78:
docs/BRIEF.md:79:## STOP CONDITIONS
docs/BRIEF.md:80:1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
docs/BRIEF.md:81:2. Credentials: any sign-in the agent doesn't already hold.
docs/BRIEF.md:82:3. Identity: levels 23–24 wait for the identity ruling.
docs/BRIEF.md:83:4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
docs/BRIEF.md:84:5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
docs/BRIEF.md:85:6. A blocking review finding not cleared in three rounds.
docs/BRIEF.md:86:7. Governance not in place (see GOVERNANCE.md): no protected action runs.
docs/LEVEL_MANIFEST.md:1:# LEVEL MANIFEST v0.5 — Restoration World (DRAFT change, pending founder ratification)
docs/LEVEL_MANIFEST.md:2:
docs/LEVEL_MANIFEST.md:3:Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification. Gate G2 stays a global gate: no level (L1–L24) is DONE until the founder has ratified the manifest version in use, which is now v0.5.
docs/LEVEL_MANIFEST.md:4:
docs/LEVEL_MANIFEST.md:5:Change log v0.4 → v0.5:
docs/LEVEL_MANIFEST.md:6:- Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
docs/LEVEL_MANIFEST.md:7:- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
docs/LEVEL_MANIFEST.md:8:- L18: D-onboarding blocker removed.
docs/LEVEL_MANIFEST.md:9:- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
docs/LEVEL_MANIFEST.md:10:- Wording only (review D3 note 3): the D-assessors and D-identity lines now name L19 explicitly. L19 was already blocked through its L24 prerequisite; no prerequisite edge changed.
docs/LEVEL_MANIFEST.md:11:- Not applied, queued for the next manifest version (review D3 notes 4 and 5): crosswalk row 9.12 should name D-identity as well as D-assessors and add ACC-24b; PRF-22 needs an allowed stall count stated when the founder confirms it.
docs/LEVEL_MANIFEST.md:12:
docs/LEVEL_MANIFEST.md:13:Founder decisions recorded 9 October that shape this manifest:
docs/LEVEL_MANIFEST.md:14:- Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
docs/LEVEL_MANIFEST.md:15:- This game covers Business Coaching, the Staff pathways and NRPG onboarding.
docs/LEVEL_MANIFEST.md:16:- Build ahead of the Founder Master's order, playable slice only (L1–L8), fictional data.
docs/LEVEL_MANIFEST.md:17:- Local test identity only.
docs/LEVEL_MANIFEST.md:18:- Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
docs/LEVEL_MANIFEST.md:19:
docs/LEVEL_MANIFEST.md:20:Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
docs/LEVEL_MANIFEST.md:21:
docs/LEVEL_MANIFEST.md:22:Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
docs/LEVEL_MANIFEST.md:23:- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
docs/LEVEL_MANIFEST.md:24:- D-assessors: named professional assessors. Blocks L24 directly and L19 through its L24 prerequisite.
docs/LEVEL_MANIFEST.md:25:- D-identity: real identity model. Blocks L23, L24 directly and L19 through its L24 prerequisite.
docs/LEVEL_MANIFEST.md:26:
docs/LEVEL_MANIFEST.md:27:Rules:
docs/LEVEL_MANIFEST.md:28:- DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
docs/LEVEL_MANIFEST.md:29:- A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
docs/LEVEL_MANIFEST.md:30:- Prerequisites are transitive: a level inherits the blockers of everything it depends on.
docs/LEVEL_MANIFEST.md:31:
docs/LEVEL_MANIFEST.md:32:Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
docs/LEVEL_MANIFEST.md:33:
docs/LEVEL_MANIFEST.md:34:---
docs/LEVEL_MANIFEST.md:35:
docs/LEVEL_MANIFEST.md:36:## TIER A — Owner-first vertical slice (L1–L8)
docs/LEVEL_MANIFEST.md:37:
docs/LEVEL_MANIFEST.md:38:### L1 — Business profile and home base
docs/LEVEL_MANIFEST.md:39:- Prerequisites: none.
docs/LEVEL_MANIFEST.md:40:- ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
docs/LEVEL_MANIFEST.md:41:- ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
docs/LEVEL_MANIFEST.md:42:- ACC-1c owner camera: wide shot tilting to the building.
docs/LEVEL_MANIFEST.md:43:- ACC-1d HUD: six-item top nav and four-stat header.
docs/LEVEL_MANIFEST.md:44:- RUL-1 home base state comes from the service.
docs/LEVEL_MANIFEST.md:45:- NEG-1 a profile with an address outside both Australia and New Zealand is refused.
docs/LEVEL_MANIFEST.md:46:
docs/LEVEL_MANIFEST.md:47:### L2 — Technician claim: loop proof and instance
docs/LEVEL_MANIFEST.md:48:- Prerequisites: L1.
docs/LEVEL_MANIFEST.md:49:- ACC-2a technician assigned to the business enters the water-loss claim site from home base.
docs/LEVEL_MANIFEST.md:50:- ACC-2b moisture zones and drying progress visible on film.
docs/LEVEL_MANIFEST.md:51:- ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
docs/LEVEL_MANIFEST.md:52:- ACC-2d chosen option changes state; consequence visible.
docs/LEVEL_MANIFEST.md:53:- ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
docs/LEVEL_MANIFEST.md:54:- RUL-2a effects computed by the service only.
docs/LEVEL_MANIFEST.md:55:- RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
docs/LEVEL_MANIFEST.md:56:- NEG-2a a client attempts to change an effect value; the service rejects it.
docs/LEVEL_MANIFEST.md:57:- NEG-2b an unsafe shortcut presented with no consequence fails the check.
docs/LEVEL_MANIFEST.md:58:
docs/LEVEL_MANIFEST.md:59:### L3 — Workforce, roles and recruitment
docs/LEVEL_MANIFEST.md:60:- Prerequisites: L1.
docs/LEVEL_MANIFEST.md:61:- ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
docs/LEVEL_MANIFEST.md:62:- ACC-3b one person holds two roles; one shared record; no duplicate identity.
docs/LEVEL_MANIFEST.md:63:- ACC-3c each role sees and performs only its permitted actions.
docs/LEVEL_MANIFEST.md:64:- ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
docs/LEVEL_MANIFEST.md:65:- RUL-3a a role change keeps earned progression.
docs/LEVEL_MANIFEST.md:66:- NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
docs/LEVEL_MANIFEST.md:67:- NEG-3b a role attempts to read restricted information of another role; access denied.
docs/LEVEL_MANIFEST.md:68:
docs/LEVEL_MANIFEST.md:69:### L4 — Baseline capability and first resource decision
docs/LEVEL_MANIFEST.md:70:- Prerequisites: L3.
docs/LEVEL_MANIFEST.md:71:- ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
docs/LEVEL_MANIFEST.md:72:- ACC-4b owner makes one resource or training decision; consequence visible.
docs/LEVEL_MANIFEST.md:73:- ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
docs/LEVEL_MANIFEST.md:74:- ACC-4d every decision card has a text alternative and keyboard-only operation.
docs/LEVEL_MANIFEST.md:75:- NEG-4a a simulated value shown without its simulation label fails.
docs/LEVEL_MANIFEST.md:76:- NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
docs/LEVEL_MANIFEST.md:77:
docs/LEVEL_MANIFEST.md:78:### L5 — Claim management and fairness
docs/LEVEL_MANIFEST.md:79:- Prerequisites: L2, L3.
docs/LEVEL_MANIFEST.md:80:- ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
docs/LEVEL_MANIFEST.md:81:- ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
docs/LEVEL_MANIFEST.md:82:- ACC-5c claim progresses with no two roles online at once.
docs/LEVEL_MANIFEST.md:83:- ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
docs/LEVEL_MANIFEST.md:84:- RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
docs/LEVEL_MANIFEST.md:85:
docs/LEVEL_MANIFEST.md:86:### L6 — Regional map, Queensland
docs/LEVEL_MANIFEST.md:87:- Prerequisites: L1.
docs/LEVEL_MANIFEST.md:88:- ACC-6a map zooms Australia → Queensland.
docs/LEVEL_MANIFEST.md:89:- ACC-6b claim cluster shows as an operational marker from service state.
docs/LEVEL_MANIFEST.md:90:- ACC-6c breadcrumb shows WORLD → REGION → NETWORK → BUSINESS.
docs/LEVEL_MANIFEST.md:91:- NEG-6 a decorative region with no operational data is flagged.
docs/LEVEL_MANIFEST.md:92:
docs/LEVEL_MANIFEST.md:93:### L7 — Mission Control twin
docs/LEVEL_MANIFEST.md:94:- Prerequisites: L3, L4.
docs/LEVEL_MANIFEST.md:95:- ACC-7a owner view shows staff, equipment and capability with provenance on every value.
docs/LEVEL_MANIFEST.md:96:- ACC-7b simulated values labelled "simulation".
docs/LEVEL_MANIFEST.md:97:- ACC-7c Mission Control World tab reads the same state (parity).
docs/LEVEL_MANIFEST.md:98:- NEG-7 a value without provenance fails.
docs/LEVEL_MANIFEST.md:99:
docs/LEVEL_MANIFEST.md:100:### L8 — Business coaching: first session
docs/LEVEL_MANIFEST.md:101:- Prerequisites: L1–L5.
docs/LEVEL_MANIFEST.md:102:- ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
docs/LEVEL_MANIFEST.md:103:- RUL-8a no registration wall before the world is visible.
docs/LEVEL_MANIFEST.md:104:- NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
docs/LEVEL_MANIFEST.md:105:
docs/LEVEL_MANIFEST.md:106:---
docs/LEVEL_MANIFEST.md:107:
docs/LEVEL_MANIFEST.md:108:## TIER B — Staff pathways, coaching depth, onboarding, content (L9–L20)
docs/LEVEL_MANIFEST.md:109:
docs/LEVEL_MANIFEST.md:110:### L9 — Team development, trainer role and culture
docs/LEVEL_MANIFEST.md:111:- Prerequisites: L3, L4.
docs/LEVEL_MANIFEST.md:112:- ACC-9a owner assigns training and mentoring; workload and fatigue shown.
docs/LEVEL_MANIFEST.md:113:- ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
docs/LEVEL_MANIFEST.md:114:- ACC-9c team culture score shown and labelled simulation.
docs/LEVEL_MANIFEST.md:115:- RUL-9 mentoring raises a mentee's capability more than attendance alone.
docs/LEVEL_MANIFEST.md:116:
docs/LEVEL_MANIFEST.md:117:### L10 — Management and operations
docs/LEVEL_MANIFEST.md:118:- Prerequisites: L3, L5.
docs/LEVEL_MANIFEST.md:119:- ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
docs/LEVEL_MANIFEST.md:120:- NEG-10 a supervisor attempts an owner-only action; denied.
docs/LEVEL_MANIFEST.md:121:
docs/LEVEL_MANIFEST.md:122:### L11 — Administration
docs/LEVEL_MANIFEST.md:123:- Prerequisites: L3, L5.
docs/LEVEL_MANIFEST.md:124:- ACC-11 admin completes intake, customer communication and document control.
docs/LEVEL_MANIFEST.md:125:- RUL-11 poor documentation lowers claim quality.
docs/LEVEL_MANIFEST.md:126:
docs/LEVEL_MANIFEST.md:127:### L12 — Estimator
docs/LEVEL_MANIFEST.md:128:- Prerequisites: L3, L5.
docs/LEVEL_MANIFEST.md:129:- ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
docs/LEVEL_MANIFEST.md:130:
docs/LEVEL_MANIFEST.md:131:### L13 — Temporary and surge worker
docs/LEVEL_MANIFEST.md:132:- Prerequisites: L2, L3.
docs/LEVEL_MANIFEST.md:133:- ACC-13 completes short onboarding and one simple authorised task.
docs/LEVEL_MANIFEST.md:134:- NEG-13 attempts a task outside authority; refused.
docs/LEVEL_MANIFEST.md:135:
docs/LEVEL_MANIFEST.md:136:### L14 — Business growth, finances, succession and branches
docs/LEVEL_MANIFEST.md:137:- Prerequisites: L5, L9.
docs/LEVEL_MANIFEST.md:138:- ACC-14a capacity and branch expansion change only from earned capability and quality.
docs/LEVEL_MANIFEST.md:139:- ACC-14b owner names a successor for a senior role; succession shown.
docs/LEVEL_MANIFEST.md:140:- ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
docs/LEVEL_MANIFEST.md:141:- RUL-14a spending alone changes no growth value.
docs/LEVEL_MANIFEST.md:142:- RUL-14b business finances change only from decisions and claim outcomes.
docs/LEVEL_MANIFEST.md:143:- NEG-14 a cosmetic upgrade with no capability milestone is refused.
docs/LEVEL_MANIFEST.md:144:
docs/LEVEL_MANIFEST.md:145:### L15 — Equipment and supplier bay
docs/LEVEL_MANIFEST.md:146:- Prerequisites: L1.
docs/LEVEL_MANIFEST.md:147:- ACC-15 supplier demo available.
docs/LEVEL_MANIFEST.md:148:- RUL-15 buying a supplier item changes no earned value.
docs/LEVEL_MANIFEST.md:149:
docs/LEVEL_MANIFEST.md:150:### L16 — Events and Demo Day hall
docs/LEVEL_MANIFEST.md:151:- Prerequisites: L8.
docs/LEVEL_MANIFEST.md:152:- ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
docs/LEVEL_MANIFEST.md:153:- RUL-16 each stage yields its stated value.
docs/LEVEL_MANIFEST.md:154:
docs/LEVEL_MANIFEST.md:155:### L17 — Claim loss set (12 scenarios × 3 tiers)
docs/LEVEL_MANIFEST.md:156:- Prerequisites: L2, L5.
docs/LEVEL_MANIFEST.md:157:- ACC-17a 36 scenarios load from data validated against the authoring schema.
docs/LEVEL_MANIFEST.md:158:- ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
docs/LEVEL_MANIFEST.md:159:- RUL-17 a mastered scenario yields no repeat major points (farming test).
docs/LEVEL_MANIFEST.md:160:
docs/LEVEL_MANIFEST.md:161:### L18 — NRPG onboarding modules 1–12
docs/LEVEL_MANIFEST.md:162:- Prerequisites: L1, L3.
docs/LEVEL_MANIFEST.md:163:- ACC-18a modules 1–12 completed in order.
docs/LEVEL_MANIFEST.md:164:- ACC-18b each module records a learned state, never demonstrated.
docs/LEVEL_MANIFEST.md:165:- ACC-18c art compliance check on this level's screens (quality-bar points 1–7).
docs/LEVEL_MANIFEST.md:166:
docs/LEVEL_MANIFEST.md:167:### L19 — NRPG onboarding modules 13–21, eligibility display
docs/LEVEL_MANIFEST.md:168:- Prerequisites: L18; L24 (evidence verification). BLOCKED by D-assessors and D-identity via its L24 prerequisite.
docs/LEVEL_MANIFEST.md:169:- ACC-19a modules 13–21 completed.
docs/LEVEL_MANIFEST.md:170:- ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
docs/LEVEL_MANIFEST.md:171:- NEG-19 eligibility shown with fewer than all modules fails.
docs/LEVEL_MANIFEST.md:172:- ACC-19c art compliance check on this level's screens.
docs/LEVEL_MANIFEST.md:173:
docs/LEVEL_MANIFEST.md:174:### L20 — Interlocking claim across roles
docs/LEVEL_MANIFEST.md:175:- Prerequisites: L10, L11, L12, L13.
docs/LEVEL_MANIFEST.md:176:- ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
docs/LEVEL_MANIFEST.md:177:- RUL-20 a technician error creates a documentation consequence for the administrator.
docs/LEVEL_MANIFEST.md:178:- ACC-20c asynchronous: progresses with no two roles online together.
docs/LEVEL_MANIFEST.md:179:
docs/LEVEL_MANIFEST.md:180:---
docs/LEVEL_MANIFEST.md:181:
docs/LEVEL_MANIFEST.md:182:## TIER C — Polish (L21–L22)
docs/LEVEL_MANIFEST.md:183:
docs/LEVEL_MANIFEST.md:184:### L21 — Art direction pass
docs/LEVEL_MANIFEST.md:185:- Prerequisites (explicit list): L1–L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
docs/LEVEL_MANIFEST.md:186:- ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1–L17 and L20.
docs/LEVEL_MANIFEST.md:187:- MAT semantic audit on every mesh used in those levels.
docs/LEVEL_MANIFEST.md:188:
docs/LEVEL_MANIFEST.md:189:### L22 — Performance and presets
docs/LEVEL_MANIFEST.md:190:- Prerequisites: L21.
docs/LEVEL_MANIFEST.md:191:- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
docs/LEVEL_MANIFEST.md:192:
docs/LEVEL_MANIFEST.md:193:---
docs/LEVEL_MANIFEST.md:194:
docs/LEVEL_MANIFEST.md:195:## TIER D — Blocked (L23–L24)
docs/LEVEL_MANIFEST.md:196:
docs/LEVEL_MANIFEST.md:197:### L23 — Identity and resume
docs/LEVEL_MANIFEST.md:198:- Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
docs/LEVEL_MANIFEST.md:199:- ACC-23a player signs in on one device; progress saved.
docs/LEVEL_MANIFEST.md:200:- ACC-23b same player resumes on a second device; progress identical.
docs/LEVEL_MANIFEST.md:201:- NEG-23a a second person cannot read the first person's progress.
docs/LEVEL_MANIFEST.md:202:- NEG-23b a role change does not duplicate the person record.
docs/LEVEL_MANIFEST.md:203:
docs/LEVEL_MANIFEST.md:204:### L24 — Learning and community records
docs/LEVEL_MANIFEST.md:205:- Prerequisites: L23; D-assessors (BLOCKED).
docs/LEVEL_MANIFEST.md:206:- ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
docs/LEVEL_MANIFEST.md:207:- ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
docs/LEVEL_MANIFEST.md:208:- NEG-24a simulated activity alone cannot reach DEMONSTRATED.
docs/LEVEL_MANIFEST.md:209:- NEG-24b an expired record shows as expired, never as current.
docs/LEVEL_MANIFEST.md:210:- NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
docs/LEVEL_MANIFEST.md:211:- ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
docs/LEVEL_MANIFEST.md:212:
docs/LEVEL_MANIFEST.md:213:---
docs/LEVEL_MANIFEST.md:214:
docs/LEVEL_MANIFEST.md:215:## Requirement crosswalk (Spec 03)
docs/LEVEL_MANIFEST.md:216:
docs/LEVEL_MANIFEST.md:217:Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
docs/LEVEL_MANIFEST.md:218:
docs/LEVEL_MANIFEST.md:219:| Spec 03 | Requirement | Level / test IDs | Status |
docs/LEVEL_MANIFEST.md:220:|---|---|---|---|
docs/LEVEL_MANIFEST.md:221:| 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
docs/LEVEL_MANIFEST.md:222:| 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
docs/LEVEL_MANIFEST.md:223:| 9.1B | Recruitment | L3 ACC-3d | covered |
docs/LEVEL_MANIFEST.md:224:| 9.1B | Temporary labour | L13 ACC-13 | covered |
docs/LEVEL_MANIFEST.md:225:| 9.1B | Succession | L14 ACC-14b | covered |
docs/LEVEL_MANIFEST.md:226:| 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
docs/LEVEL_MANIFEST.md:227:| 9.1B | Finances | L14 RUL-14b | covered |
docs/LEVEL_MANIFEST.md:228:| 9.1B | Branches, performance | L14 ACC-14a | covered |
docs/LEVEL_MANIFEST.md:229:| 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
docs/LEVEL_MANIFEST.md:230:| 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
docs/LEVEL_MANIFEST.md:231:| 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
docs/LEVEL_MANIFEST.md:232:| 9.2 | Visual language | L21 ACC-21 | covered |
docs/LEVEL_MANIFEST.md:233:| 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
docs/LEVEL_MANIFEST.md:234:| 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
docs/LEVEL_MANIFEST.md:235:| 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
docs/LEVEL_MANIFEST.md:236:| 9.3D | Disaster Recovery centre | none | GAP |
docs/LEVEL_MANIFEST.md:237:| 9.3E | Synthex Media district | none | GAP |
docs/LEVEL_MANIFEST.md:238:| 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
docs/LEVEL_MANIFEST.md:239:| 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
docs/LEVEL_MANIFEST.md:240:| 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
docs/LEVEL_MANIFEST.md:241:| 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
docs/LEVEL_MANIFEST.md:242:| 9.3 | Navigation grammar | L6 ACC-6c | covered |
docs/LEVEL_MANIFEST.md:243:| 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
docs/LEVEL_MANIFEST.md:244:| 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
docs/LEVEL_MANIFEST.md:245:| 9.4 | Trainer and mentor | L9 ACC-9b | covered |
docs/LEVEL_MANIFEST.md:246:| 9.4 | Work placement, career entry | none | GAP (not approved) |
docs/LEVEL_MANIFEST.md:247:| 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
docs/LEVEL_MANIFEST.md:248:| 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
docs/LEVEL_MANIFEST.md:249:| 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
docs/LEVEL_MANIFEST.md:250:| 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
docs/LEVEL_MANIFEST.md:251:| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
docs/LEVEL_MANIFEST.md:252:| 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
docs/LEVEL_MANIFEST.md:253:| 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
docs/LEVEL_MANIFEST.md:254:| 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
docs/LEVEL_MANIFEST.md:255:| 9.6A | First session, owner | L8 ACC-8 | covered |
docs/LEVEL_MANIFEST.md:256:| 9.6A | First session, technician | L2 ACC-2a–2d | covered for the single claim |
docs/LEVEL_MANIFEST.md:257:| 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
docs/LEVEL_MANIFEST.md:258:| 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a–b | covered |
docs/LEVEL_MANIFEST.md:259:| 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
docs/LEVEL_MANIFEST.md:260:| 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
docs/LEVEL_MANIFEST.md:261:| 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
docs/LEVEL_MANIFEST.md:262:| 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
docs/LEVEL_MANIFEST.md:263:| 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
docs/LEVEL_MANIFEST.md:264:| 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
docs/LEVEL_MANIFEST.md:265:| 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
docs/LEVEL_MANIFEST.md:266:| 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
docs/LEVEL_MANIFEST.md:267:| 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
docs/LEVEL_MANIFEST.md:268:| 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
docs/LEVEL_MANIFEST.md:269:| 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
docs/LEVEL_MANIFEST.md:270:| 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
docs/LEVEL_MANIFEST.md:271:| 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
docs/LEVEL_MANIFEST.md:272:| 11 | Events, Demo Days | L16 ACC-16 | covered |
docs/LEVEL_MANIFEST.md:273:| 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
docs/LEVEL_MANIFEST.md:274:| 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
docs/LEVEL_MANIFEST.md:275:
docs/LEVEL_MANIFEST.md:276:Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
docs/LEVEL_MANIFEST.md:277:
docs/LEVEL_MANIFEST.md:278:## Founder ratification
docs/LEVEL_MANIFEST.md:279:- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
docs/LEVEL_MANIFEST.md:280:- Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1–12, L19 = 13–21).
docs/LEVEL_MANIFEST.md:281:- Approve or reject each GAP row listed above (not approved as deferrals).
docs/LEVEL_MANIFEST.md:282:- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
docs/LEVEL_MANIFEST.md:283:
docs/LEVEL_MANIFEST.md:284:## Scoped decisions (not part of ratification)
docs/LEVEL_MANIFEST.md:285:- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
docs/RESTORATION_WORLD_BLUEPRINT.md:1:# RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)
docs/RESTORATION_WORLD_BLUEPRINT.md:2:
docs/RESTORATION_WORLD_BLUEPRINT.md:3:Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.4 and LEVEL_MANIFEST v0.5. Nothing here changes either.
docs/RESTORATION_WORLD_BLUEPRINT.md:4:
docs/RESTORATION_WORLD_BLUEPRINT.md:5:## What it is
docs/RESTORATION_WORLD_BLUEPRINT.md:6:- A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
docs/RESTORATION_WORLD_BLUEPRINT.md:7:- Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.
docs/RESTORATION_WORLD_BLUEPRINT.md:8:
docs/RESTORATION_WORLD_BLUEPRINT.md:9:## One world state, many renderers (BRIEF architecture rule)
docs/RESTORATION_WORLD_BLUEPRINT.md:10:- Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
docs/RESTORATION_WORLD_BLUEPRINT.md:11:- Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
docs/RESTORATION_WORLD_BLUEPRINT.md:12:- Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
docs/RESTORATION_WORLD_BLUEPRINT.md:13:- Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.
docs/RESTORATION_WORLD_BLUEPRINT.md:14:
docs/RESTORATION_WORLD_BLUEPRINT.md:15:## Hub and instance (9.14)
docs/RESTORATION_WORLD_BLUEPRINT.md:16:- Hub: home base (L1). Always present, shows earned state.
docs/RESTORATION_WORLD_BLUEPRINT.md:17:- Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
docs/RESTORATION_WORLD_BLUEPRINT.md:18:- District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
docs/RESTORATION_WORLD_BLUEPRINT.md:19:
docs/RESTORATION_WORLD_BLUEPRINT.md:20:## Four separate values
docs/RESTORATION_WORLD_BLUEPRINT.md:21:- Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
docs/RESTORATION_WORLD_BLUEPRINT.md:22:- Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
docs/RESTORATION_WORLD_BLUEPRINT.md:23:
docs/RESTORATION_WORLD_BLUEPRINT.md:24:## Evidence ladder
docs/RESTORATION_WORLD_BLUEPRINT.md:25:- LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
docs/RESTORATION_WORLD_BLUEPRINT.md:26:- The word "certified" is never used against a person.
docs/RESTORATION_WORLD_BLUEPRINT.md:27:
docs/RESTORATION_WORLD_BLUEPRINT.md:28:## Region and presentation
docs/RESTORATION_WORLD_BLUEPRINT.md:29:- Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
docs/RESTORATION_WORLD_BLUEPRINT.md:30:- Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
docs/RESTORATION_WORLD_BLUEPRINT.md:31:- Budget: under 150,000 triangles on screen, under 2 GB textures resident.
docs/RESTORATION_WORLD_BLUEPRINT.md:32:
docs/RESTORATION_WORLD_BLUEPRINT.md:33:## Out of scope (approved deferrals, decision 5)
docs/RESTORATION_WORLD_BLUEPRINT.md:34:- External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
docs/RESTORATION_WORLD_BLUEPRINT.md:35:## Not yet approved (GAP rows, shown in the manifest crosswalk)
docs/RESTORATION_WORLD_BLUEPRINT.md:36:- Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
docs/PLAN.md:1:# PLAN v1.5 — Restoration World
docs/PLAN.md:2:
docs/PLAN.md:3:Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
docs/PLAN.md:4:
docs/PLAN.md:5:## Two kinds of gate (consistent with BRIEF)
docs/PLAN.md:6:
docs/PLAN.md:7:GLOBAL GATES (block all protected actions and all levels):
docs/PLAN.md:8:- G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
docs/PLAN.md:9:- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
docs/PLAN.md:10:- G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
docs/PLAN.md:11:
docs/PLAN.md:12:SCOPED DECISIONS (block only the levels that declare them):
docs/PLAN.md:13:- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
docs/PLAN.md:14:- D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
docs/PLAN.md:15:- D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
docs/PLAN.md:16:- No other level (including L20, L21, L22) inherits either decision.
docs/PLAN.md:17:
docs/PLAN.md:18:Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
docs/PLAN.md:19:
docs/PLAN.md:20:## Phases
docs/PLAN.md:21:
docs/PLAN.md:22:Phase 0 — Local preparation (allowed now)
docs/PLAN.md:23:- Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
docs/PLAN.md:24:- Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
docs/PLAN.md:25:- Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
docs/PLAN.md:26:
docs/PLAN.md:27:Phase 1 — Global gates (G1, G2, G3)
docs/PLAN.md:28:- Founder approves enforcer and standing-loop versions (G1).
docs/PLAN.md:29:- Founder ratifies manifest (G2).
docs/PLAN.md:30:- Founder approves or rejects each deferral (G3).
docs/PLAN.md:31:- Protected actions remain blocked until all three are closed.
docs/PLAN.md:32:
docs/PLAN.md:33:Phase 2 — Repository and toolchain (requires G1 and G2)
docs/PLAN.md:34:- Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close — toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
docs/PLAN.md:35:- Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
docs/PLAN.md:36:- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
docs/PLAN.md:37:- Pin versions in receipts/toolchain.md.
docs/PLAN.md:38:- Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
docs/PLAN.md:39:
docs/PLAN.md:40:Phase 3 — Design and contracts (requires G2)
docs/PLAN.md:41:- Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
docs/PLAN.md:42:- Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
docs/PLAN.md:43:- Shared JSON schema; generated GDScript types.
docs/PLAN.md:44:
docs/PLAN.md:45:Phase 4 — Harness before any level (requires G2)
docs/PLAN.md:46:- DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
docs/PLAN.md:47:- Isolated test service for fixtures; server-side checks for normal commands.
docs/PLAN.md:48:- Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
docs/PLAN.md:49:- Separate live performance benchmark with stall threshold stated in advance.
docs/PLAN.md:50:
docs/PLAN.md:51:Phase 5 — Foundation assets (requires G2)
docs/PLAN.md:52:- Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
docs/PLAN.md:53:- Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
docs/PLAN.md:54:
docs/PLAN.md:55:Phase 6 — Levels (per manifest order, prerequisites enforced)
docs/PLAN.md:56:- Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
docs/PLAN.md:57:- Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
docs/PLAN.md:58:- Before each level is built: exact checks written and shown to the founder.
docs/PLAN.md:59:- Scoped decisions block only these levels: D-assessors → L19 and L24; D-identity → L19, L23 and L24.
docs/PLAN.md:60:
docs/PLAN.md:61:Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
docs/PLAN.md:62:
docs/PLAN.md:63:Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
docs/PLAN.md:64:
docs/PLAN.md:65:Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
receipts/roundD3-codex.md:1:Reading additional input from stdin...
receipts/roundD3-codex.md:2:OpenAI Codex v0.162.1
receipts/roundD3-codex.md:3:--------
receipts/roundD3-codex.md:4:workdir: C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:5:model: gpt-6.1-sol
receipts/roundD3-codex.md:6:provider: openai
receipts/roundD3-codex.md:7:approval: never
receipts/roundD3-codex.md:8:sandbox: read-only
receipts/roundD3-codex.md:9:reasoning effort: high
receipts/roundD3-codex.md:10:reasoning summaries: none
receipts/roundD3-codex.md:11:session id: 01a1283b-759d-7b42-b171-95469685e175
receipts/roundD3-codex.md:12:--------
receipts/roundD3-codex.md:13:user
receipts/roundD3-codex.md:14:Read docs/DESIGN-REVIEW-PROMPT.md and follow it exactly.
receipts/roundD3-codex.md:15:codex
receipts/roundD3-codex.md:16:I’ll read the design review prompt and follow its instructions.
receipts/roundD3-codex.md:17:exec
receipts/roundD3-codex.md:18:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -Command "Get-Content -LiteralPath 'docs/DESIGN-REVIEW-PROMPT.md'" in C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:19: succeeded in 256ms:
receipts/roundD3-codex.md:20:C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1 : Cannot dot-source this 
receipts/roundD3-codex.md:21:command because it was defined in a different language mode. To invoke this command without importing its contents, 
receipts/roundD3-codex.md:22:omit the '.' operator.
receipts/roundD3-codex.md:23:At line:1 char:1
receipts/roundD3-codex.md:24:+ . 'C:\Users\Disaster Recovery 4\Documents\WindowsPowerShell\Microsoft ...
receipts/roundD3-codex.md:25:+ ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
receipts/roundD3-codex.md:26:    + CategoryInfo          : InvalidOperation: (:) [Microsoft.PowerShell_profile.ps1], NotSupportedException
receipts/roundD3-codex.md:27:    + FullyQualifiedErrorId : DotSourceNotSupported,Microsoft.PowerShell_profile.ps1
receipts/roundD3-codex.md:28: 
receipts/roundD3-codex.md:29:# Design review brief (cross-vendor, round D3 �?" manifest v0.5)
receipts/roundD3-codex.md:30:
receipts/roundD3-codex.md:31:Earlier rounds D1 and D2 used the previous version of this brief (see git history).
receipts/roundD3-codex.md:32:
receipts/roundD3-codex.md:33:You are an independent reviewer. Read only these files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md, docs/DECISION_REGISTER.md, docs/RESTORATION_WORLD_BLUEPRINT.md, docs/PLAYER_PATHWAY_MAP.md, docs/GAME_SYSTEMS_CONTRACT.md, docs/PROGRESSION_EVIDENCE_MODEL.md, docs/SCENARIO_AUTHORING_SPEC.md.
receipts/roundD3-codex.md:34:
receipts/roundD3-codex.md:35:Context you may rely on: Linear "Project $3B Spec 03", section 9.5 (Business Owner Path), contains the step "21-MODULE NRPG / BUSINESS ONBOARDING". You cannot open it; treat it as quoted.
receipts/roundD3-codex.md:36:
receipts/roundD3-codex.md:37:This round checks LEVEL_MANIFEST v0.5, which applies one founder decision: onboarding is built to 21 modules (L18 = 1�?"12, L19 = 13�?"21) and D-onboarding no longer blocks.
receipts/roundD3-codex.md:38:
receipts/roundD3-codex.md:39:Check:
receipts/roundD3-codex.md:40:- Is the 21-module change applied consistently across every file, with no remaining reference to 24 modules, 13�?"24, or D-onboarding as a blocker?
receipts/roundD3-codex.md:41:- Does v0.5 change anything beyond the onboarding count (levels, test IDs, prerequisites, crosswalk rows other than the added onboarding row)?
receipts/roundD3-codex.md:42:- Is the 24-vs-21 conflict stated accurately (24 unverified, logged, not silently resolved) and is v0.5 marked as awaiting founder ratification?
receipts/roundD3-codex.md:43:- Does any statement contradict the brief, the manifest, or another design document?
receipts/roundD3-codex.md:44:- Does any rule or test ID cited not exist in the manifest, or mean something different there?
receipts/roundD3-codex.md:45:- Does any document give the Godot client authority over a rule, or claim an evidence level the manifest forbids?
receipts/roundD3-codex.md:46:- Are the remaining open decisions (assessors, identity, GAP rows, PRF-22) stated accurately?
receipts/roundD3-codex.md:47:
receipts/roundD3-codex.md:48:Report numbered findings, each tagged BLOCKING or NOTE, with file and line. Finish with exactly one line: `VERDICT: CLEARED FOR USE` or `VERDICT: BLOCKED`.
receipts/roundD3-codex.md:49:
receipts/roundD3-codex.md:50:exec
receipts/roundD3-codex.md:51:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$files = @('"'docs/BRIEF.md', 'docs/PLAN.md', 'docs/LEVEL_MANIFEST.md', 'docs/GOVERNANCE.md', 'docs/DECISION_REGISTER.md'); foreach ("'$file in $files) { Write-Output "FILE: $file"; $line = 0; Get-Content -LiteralPath $file -Encoding UTF8 | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:52:exec
receipts/roundD3-codex.md:53:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$files = @('"'docs/RESTORATION_WORLD_BLUEPRINT.md', 'docs/PLAYER_PATHWAY_MAP.md', 'docs/GAME_SYSTEMS_CONTRACT.md', 'docs/PROGRESSION_EVIDENCE_MODEL.md', 'docs/SCENARIO_AUTHORING_SPEC.md'); foreach ("'$file in $files) { Write-Output "FILE: $file"; $line = 0; Get-Content -LiteralPath $file -Encoding UTF8 | ForEach-Object { $line++; '"'{0,4}: {1}' -f "'$line, $_ } }' in C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:54: succeeded in 341ms:
receipts/roundD3-codex.md:55:FILE: docs/RESTORATION_WORLD_BLUEPRINT.md
receipts/roundD3-codex.md:56:   1: # RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)
receipts/roundD3-codex.md:57:   2: 
receipts/roundD3-codex.md:58:   3: Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.4 and LEVEL_MANIFEST v0.5. Nothing here changes either.
receipts/roundD3-codex.md:59:   4: 
receipts/roundD3-codex.md:60:   5: ## What it is
receipts/roundD3-codex.md:61:   6: - A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
receipts/roundD3-codex.md:62:   7: - Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.
receipts/roundD3-codex.md:63:   8: 
receipts/roundD3-codex.md:64:   9: ## One world state, many renderers (BRIEF architecture rule)
receipts/roundD3-codex.md:65:  10: - Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
receipts/roundD3-codex.md:66:  11: - Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
receipts/roundD3-codex.md:67:  12: - Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
receipts/roundD3-codex.md:68:  13: - Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.
receipts/roundD3-codex.md:69:  14: 
receipts/roundD3-codex.md:70:  15: ## Hub and instance (9.14)
receipts/roundD3-codex.md:71:  16: - Hub: home base (L1). Always present, shows earned state.
receipts/roundD3-codex.md:72:  17: - Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
receipts/roundD3-codex.md:73:  18: - District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
receipts/roundD3-codex.md:74:  19: 
receipts/roundD3-codex.md:75:  20: ## Four separate values
receipts/roundD3-codex.md:76:  21: - Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
receipts/roundD3-codex.md:77:  22: - Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
receipts/roundD3-codex.md:78:  23: 
receipts/roundD3-codex.md:79:  24: ## Evidence ladder
receipts/roundD3-codex.md:80:  25: - LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
receipts/roundD3-codex.md:81:  26: - The word "certified" is never used against a person.
receipts/roundD3-codex.md:82:  27: 
receipts/roundD3-codex.md:83:  28: ## Region and presentation
receipts/roundD3-codex.md:84:  29: - Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
receipts/roundD3-codex.md:85:  30: - Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
receipts/roundD3-codex.md:86:  31: - Budget: under 150,000 triangles on screen, under 2 GB textures resident.
receipts/roundD3-codex.md:87:  32: 
receipts/roundD3-codex.md:88:  33: ## Out of scope (approved deferrals, decision 5)
receipts/roundD3-codex.md:89:  34: - External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
receipts/roundD3-codex.md:90:  35: ## Not yet approved (GAP rows, shown in the manifest crosswalk)
receipts/roundD3-codex.md:91:  36: - Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
receipts/roundD3-codex.md:92:FILE: docs/PLAYER_PATHWAY_MAP.md
receipts/roundD3-codex.md:93:   1: # PLAYER PATHWAY MAP (design v0.1, draft for review)
receipts/roundD3-codex.md:94:   2: 
receipts/roundD3-codex.md:95:   3: Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:96:   4: 
receipts/roundD3-codex.md:97:   5: ## First session, owner (9.6A, L8 ACC-8)
receipts/roundD3-codex.md:98:   6: All seven must complete in one session:
receipts/roundD3-codex.md:99:   7: - Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
receipts/roundD3-codex.md:100:   8: - No registration wall before the world is visible (RUL-8a). No streak loss, timer or purchase-to-progress in the flow (NEG-8).
receipts/roundD3-codex.md:101:   9: 
receipts/roundD3-codex.md:102:  10: ## Owner path
receipts/roundD3-codex.md:103:  11: - L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
receipts/roundD3-codex.md:104:  12: 
receipts/roundD3-codex.md:105:  13: ## Staff pathways (9.4, 9.5)
receipts/roundD3-codex.md:106:  14: - Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
receipts/roundD3-codex.md:107:  15: - Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
receipts/roundD3-codex.md:108:  16: - Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
receipts/roundD3-codex.md:109:  17: - Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
receipts/roundD3-codex.md:110:  18: 
receipts/roundD3-codex.md:111:  19: ## Interlocking claim (9.6, L20)
receipts/roundD3-codex.md:112:  20: - intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
receipts/roundD3-codex.md:113:  21: - A technician error creates a documentation consequence for the administrator (RUL-20).
receipts/roundD3-codex.md:114:  22: 
receipts/roundD3-codex.md:115:  23: ## Frictions removed (9.8)
receipts/roundD3-codex.md:116:  24: - One identity, cross-device resume (L23, blocked by D-identity).
receipts/roundD3-codex.md:117:  25: - Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
receipts/roundD3-codex.md:118:  26: 
receipts/roundD3-codex.md:119:  27: ## Not mapped here (GAP or deferred)
receipts/roundD3-codex.md:120:  28: - Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
receipts/roundD3-codex.md:121:  29: ## Open
receipts/roundD3-codex.md:122:  30: - Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1-12, L19 = modules 13-21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
receipts/roundD3-codex.md:123:FILE: docs/GAME_SYSTEMS_CONTRACT.md
receipts/roundD3-codex.md:124:   1: # GAME SYSTEMS CONTRACT (design v0.1, draft for review)
receipts/roundD3-codex.md:125:   2: 
receipts/roundD3-codex.md:126:   3: Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
receipts/roundD3-codex.md:127:   4: 
receipts/roundD3-codex.md:128:   5: ## Command and event model
receipts/roundD3-codex.md:129:   6: - Client sends a command: { id, type, actor, payload, expectedRevision }.
receipts/roundD3-codex.md:130:   7: - Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
receipts/roundD3-codex.md:131:   8: - Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
receipts/roundD3-codex.md:132:   9: - The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
receipts/roundD3-codex.md:133:  10: 
receipts/roundD3-codex.md:134:  11: ## Rule families (service-owned)
receipts/roundD3-codex.md:135:  12: - Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
receipts/roundD3-codex.md:136:  13: - Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
receipts/roundD3-codex.md:137:  14: - Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
receipts/roundD3-codex.md:138:  15: - Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
receipts/roundD3-codex.md:139:  16: - Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
receipts/roundD3-codex.md:140:  17: - Mastery: a mastered scenario gives no repeat major points (RUL-17).
receipts/roundD3-codex.md:141:  18: - Documentation: poor documentation lowers claim quality (RUL-11).
receipts/roundD3-codex.md:142:  19: 
receipts/roundD3-codex.md:143:  20: ## Read models
receipts/roundD3-codex.md:144:  21: - Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
receipts/roundD3-codex.md:145:  22: - Every value carries provenance; simulated values carry the label "simulation".
receipts/roundD3-codex.md:146:  23: 
receipts/roundD3-codex.md:147:  24: ## Schema
receipts/roundD3-codex.md:148:  25: - One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
receipts/roundD3-codex.md:149:  26: 
receipts/roundD3-codex.md:150:  27: ## Debug and privilege (BRIEF playtest harness)
receipts/roundD3-codex.md:151:  28: - DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
receipts/roundD3-codex.md:152:  29: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
receipts/roundD3-codex.md:153:  30: 
receipts/roundD3-codex.md:154:  31: ## Determinism
receipts/roundD3-codex.md:155:  32: - Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
receipts/roundD3-codex.md:156:FILE: docs/PROGRESSION_EVIDENCE_MODEL.md
receipts/roundD3-codex.md:157:   1: # PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)
receipts/roundD3-codex.md:158:   2: 
receipts/roundD3-codex.md:159:   3: Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.
receipts/roundD3-codex.md:160:   4: 
receipts/roundD3-codex.md:161:   5: ## Ladder
receipts/roundD3-codex.md:162:   6: - LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
receipts/roundD3-codex.md:163:   7: - NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
receipts/roundD3-codex.md:164:   8: - Simulation can reach SIMULATED and no higher (NEG-24a).
receipts/roundD3-codex.md:165:   9: - DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
receipts/roundD3-codex.md:166:  10: - VERIFIED needs a qualification record or employer sign-off (ACC-24b).
receipts/roundD3-codex.md:167:  11: 
receipts/roundD3-codex.md:168:  12: ## Record rules
receipts/roundD3-codex.md:169:  13: - Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
receipts/roundD3-codex.md:170:  14: - Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
receipts/roundD3-codex.md:171:  15: - Never use "certified" or "ready for certification" against a person.
receipts/roundD3-codex.md:172:  16: 
receipts/roundD3-codex.md:173:  17: ## Four separate progression values (10.2)
receipts/roundD3-codex.md:174:  18: - Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
receipts/roundD3-codex.md:175:  19: 
receipts/roundD3-codex.md:176:  20: ## Learning weighting (10.3)
receipts/roundD3-codex.md:177:  21: - attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
receipts/roundD3-codex.md:178:  22: - Mentoring raises a mentee's capability more than attendance alone (RUL-9).
receipts/roundD3-codex.md:179:  23: 
receipts/roundD3-codex.md:180:  24: ## NRPG eligibility (L19)
receipts/roundD3-codex.md:181:  25: - Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (through L24).
receipts/roundD3-codex.md:182:  26: 
receipts/roundD3-codex.md:183:  27: ## Anti-engagement-trap rules
receipts/roundD3-codex.md:184:  28: - No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
receipts/roundD3-codex.md:185:  29: 
receipts/roundD3-codex.md:186:  30: ## Open
receipts/roundD3-codex.md:187:  31: - Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
receipts/roundD3-codex.md:188:FILE: docs/SCENARIO_AUTHORING_SPEC.md
receipts/roundD3-codex.md:189:   1: # SCENARIO AUTHORING SPEC (design v0.1, draft for review)
receipts/roundD3-codex.md:190:   2: 
receipts/roundD3-codex.md:191:   3: Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).
receipts/roundD3-codex.md:192:   4: 
receipts/roundD3-codex.md:193:   5: ## Purpose
receipts/roundD3-codex.md:194:   6: - Scenarios are data, not code. The service loads them; the client only renders them.
receipts/roundD3-codex.md:195:   7: - L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
receipts/roundD3-codex.md:196:   8: 
receipts/roundD3-codex.md:197:   9: ## Scenario shape (fields to be finalised in the shared JSON schema)
receipts/roundD3-codex.md:198:  10: - id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
receipts/roundD3-codex.md:199:  11: - Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
receipts/roundD3-codex.md:200:  12: - Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
receipts/roundD3-codex.md:201:  13: 
receipts/roundD3-codex.md:202:  14: ## Tiers (9.10)
receipts/roundD3-codex.md:203:  15: - Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
receipts/roundD3-codex.md:204:  16: 
receipts/roundD3-codex.md:205:  17: ## Validation
receipts/roundD3-codex.md:206:  18: - Schema validation on load; failing scenarios are refused with a reason.
receipts/roundD3-codex.md:207:  19: - Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
receipts/roundD3-codex.md:208:  20: - Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
receipts/roundD3-codex.md:209:  21: 
receipts/roundD3-codex.md:210:  22: ## Parity
receipts/roundD3-codex.md:211:  23: - Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state and replay. A separate command-sequence parity test sends the same commands, including stale-revision ones, to both and compares the accept/reject responses, because replaying accepted events alone cannot show conflict rejection.
receipts/roundD3-codex.md:212:  24: 
receipts/roundD3-codex.md:213:  25: ## Open
receipts/roundD3-codex.md:214:  26: - Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.
receipts/roundD3-codex.md:215:
receipts/roundD3-codex.md:216: succeeded in 375ms:
receipts/roundD3-codex.md:217:FILE: docs/BRIEF.md
receipts/roundD3-codex.md:218:   1: # RESTORATION WORLD - BRIEF v1.4 (Godot 4.7 client, staged build)
receipts/roundD3-codex.md:219:   2: 
receipts/roundD3-codex.md:220:   3: Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
receipts/roundD3-codex.md:221:   4: 
receipts/roundD3-codex.md:222:   5: ## AUTHORITY
receipts/roundD3-codex.md:223:   6: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
receipts/roundD3-codex.md:224:   7: - Source order, highest first:
receipts/roundD3-codex.md:225:   8:   1. Legal, safety and security rules (any source).
receipts/roundD3-codex.md:226:   9:   2. Founder Master Intent v1.2 (Google Drive).
receipts/roundD3-codex.md:227:  10:   3. Linear "Project $3B Spec 03".
receipts/roundD3-codex.md:228:  11:   4. Spec 06.
receipts/roundD3-codex.md:229:  12:   5. Linear UNI-2774.
receipts/roundD3-codex.md:230:  13:   6. This brief and LEVEL_MANIFEST.md.
receipts/roundD3-codex.md:231:  14: - A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
receipts/roundD3-codex.md:232:  15: - Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
receipts/roundD3-codex.md:233:  16: 
receipts/roundD3-codex.md:234:  17: ## FOUNDER DECISIONS RECORDED (9 October)
receipts/roundD3-codex.md:235:  18: 1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
receipts/roundD3-codex.md:236:  19: 2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
receipts/roundD3-codex.md:237:  20: 3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
receipts/roundD3-codex.md:238:  21: 4. Level manifest: levels 1-22 structure approved; exact checks written before each level is built.
receipts/roundD3-codex.md:239:  22: 5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
receipts/roundD3-codex.md:240:  23: 6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
receipts/roundD3-codex.md:241:  24: 7. Engine: Godot 4.7.
receipts/roundD3-codex.md:242:  25: 8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
receipts/roundD3-codex.md:243:  26: 9. Identity: one local test identity. Real identity model not decided; levels 23-24 blocked.
receipts/roundD3-codex.md:244:  27: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
receipts/roundD3-codex.md:245:  28: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
receipts/roundD3-codex.md:246:  29: 12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:247:  30: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
receipts/roundD3-codex.md:248:  31: 
receipts/roundD3-codex.md:249:  32: ## OPEN (blocking)
receipts/roundD3-codex.md:250:  33: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
receipts/roundD3-codex.md:251:  34: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
receipts/roundD3-codex.md:252:  35: - Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
receipts/roundD3-codex.md:253:  36: 
receipts/roundD3-codex.md:254:  37: ## ROUND 0 / ROUND 1 / ROUND 2 - CROSS-VENDOR REVIEW GATE
receipts/roundD3-codex.md:255:  38: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
receipts/roundD3-codex.md:256:  39: - Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
receipts/roundD3-codex.md:257:  40: - Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
receipts/roundD3-codex.md:258:  41: - The review gates the next phase only. It does not certify the build.
receipts/roundD3-codex.md:259:  42: 
receipts/roundD3-codex.md:260:  43: ## ARCHITECTURE RULE
receipts/roundD3-codex.md:261:  44: - ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
receipts/roundD3-codex.md:262:  45: - The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
receipts/roundD3-codex.md:263:  46: - Mission Control's World tab reads the same state.
receipts/roundD3-codex.md:264:  47: - JSON schema defined once; GDScript types generated from it.
receipts/roundD3-codex.md:265:  48: 
receipts/roundD3-codex.md:266:  49: ## PLAYTEST HARNESS
receipts/roundD3-codex.md:267:  50: - DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
receipts/roundD3-codex.md:268:  51: - Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
receipts/roundD3-codex.md:269:  52: - Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
receipts/roundD3-codex.md:270:  53: - Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
receipts/roundD3-codex.md:271:  54: - Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
receipts/roundD3-codex.md:272:  55: 
receipts/roundD3-codex.md:273:  56: ## LEVELS
receipts/roundD3-codex.md:274:  57: - Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
receipts/roundD3-codex.md:275:  58: - Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
receipts/roundD3-codex.md:276:  59: - A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
receipts/roundD3-codex.md:277:  60: - Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
receipts/roundD3-codex.md:278:  61: 
receipts/roundD3-codex.md:279:  62: ## EVIDENCE AND LANGUAGE
receipts/roundD3-codex.md:280:  63: - Ladder: LEARNED  REMEMBERED  SIMULATED  DEMONSTRATED  VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
receipts/roundD3-codex.md:281:  64: - Never "certified" or "ready for certification" against a person.
receipts/roundD3-codex.md:282:  65: - Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
receipts/roundD3-codex.md:283:  66: - Australian and New Zealand addresses, AUD and local time.
receipts/roundD3-codex.md:284:  67: 
receipts/roundD3-codex.md:285:  68: ## ASSETS
receipts/roundD3-codex.md:286:  69: - Textures and skies: Poly Haven (CC0), licence recorded per file.
receipts/roundD3-codex.md:287:  70: - Buildings and rooms: modular kit modelled in Blender.
receipts/roundD3-codex.md:288:  71: - Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
receipts/roundD3-codex.md:289:  72: - Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
receipts/roundD3-codex.md:290:  73: 
receipts/roundD3-codex.md:291:  74: ## RECEIPTS AND REPORTING
receipts/roundD3-codex.md:292:  75: - receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
receipts/roundD3-codex.md:293:  76: - One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
receipts/roundD3-codex.md:294:  77: - After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
receipts/roundD3-codex.md:295:  78: 
receipts/roundD3-codex.md:296:  79: ## STOP CONDITIONS
receipts/roundD3-codex.md:297:  80: 1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
receipts/roundD3-codex.md:298:  81: 2. Credentials: any sign-in the agent doesn't already hold.
receipts/roundD3-codex.md:299:  82: 3. Identity: levels 23-24 wait for the identity ruling.
receipts/roundD3-codex.md:300:  83: 4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
receipts/roundD3-codex.md:301:  84: 5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
receipts/roundD3-codex.md:302:  85: 6. A blocking review finding not cleared in three rounds.
receipts/roundD3-codex.md:303:  86: 7. Governance not in place (see GOVERNANCE.md): no protected action runs.
receipts/roundD3-codex.md:304:FILE: docs/PLAN.md
receipts/roundD3-codex.md:305:   1: # PLAN v1.5 - Restoration World
receipts/roundD3-codex.md:306:   2: 
receipts/roundD3-codex.md:307:   3: Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
receipts/roundD3-codex.md:308:   4: 
receipts/roundD3-codex.md:309:   5: ## Two kinds of gate (consistent with BRIEF)
receipts/roundD3-codex.md:310:   6: 
receipts/roundD3-codex.md:311:   7: GLOBAL GATES (block all protected actions and all levels):
receipts/roundD3-codex.md:312:   8: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
receipts/roundD3-codex.md:313:   9: - G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
receipts/roundD3-codex.md:314:  10: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
receipts/roundD3-codex.md:315:  11: 
receipts/roundD3-codex.md:316:  12: SCOPED DECISIONS (block only the levels that declare them):
receipts/roundD3-codex.md:317:  13: - D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
receipts/roundD3-codex.md:318:  14: - D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
receipts/roundD3-codex.md:319:  15: - D-identity: real identity model. Blocks L23 and L24 only.
receipts/roundD3-codex.md:320:  16: 
receipts/roundD3-codex.md:321:  17: Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
receipts/roundD3-codex.md:322:  18: 
receipts/roundD3-codex.md:323:  19: ## Phases
receipts/roundD3-codex.md:324:  20: 
receipts/roundD3-codex.md:325:  21: Phase 0 - Local preparation (allowed now)
receipts/roundD3-codex.md:326:  22: - Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
receipts/roundD3-codex.md:327:  23: - Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
receipts/roundD3-codex.md:328:  24: - Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
receipts/roundD3-codex.md:329:  25: 
receipts/roundD3-codex.md:330:  26: Phase 1 - Global gates (G1, G2, G3)
receipts/roundD3-codex.md:331:  27: - Founder approves enforcer and standing-loop versions (G1).
receipts/roundD3-codex.md:332:  28: - Founder ratifies manifest (G2).
receipts/roundD3-codex.md:333:  29: - Founder approves or rejects each deferral (G3).
receipts/roundD3-codex.md:334:  30: - Protected actions remain blocked until all three are closed.
receipts/roundD3-codex.md:335:  31: 
receipts/roundD3-codex.md:336:  32: Phase 2 - Repository and toolchain (requires G1 and G2)
receipts/roundD3-codex.md:337:  33: - Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
receipts/roundD3-codex.md:338:  34: - Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
receipts/roundD3-codex.md:339:  35: - Pin versions in receipts/toolchain.md.
receipts/roundD3-codex.md:340:  36: - Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
receipts/roundD3-codex.md:341:  37: 
receipts/roundD3-codex.md:342:  38: Phase 3 - Design and contracts (requires G2)
receipts/roundD3-codex.md:343:  39: - Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
receipts/roundD3-codex.md:344:  40: - Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
receipts/roundD3-codex.md:345:  41: - Shared JSON schema; generated GDScript types.
receipts/roundD3-codex.md:346:  42: 
receipts/roundD3-codex.md:347:  43: Phase 4 - Harness before any level (requires G2)
receipts/roundD3-codex.md:348:  44: - DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
receipts/roundD3-codex.md:349:  45: - Isolated test service for fixtures; server-side checks for normal commands.
receipts/roundD3-codex.md:350:  46: - Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
receipts/roundD3-codex.md:351:  47: - Separate live performance benchmark with stall threshold stated in advance.
receipts/roundD3-codex.md:352:  48: 
receipts/roundD3-codex.md:353:  49: Phase 5 - Foundation assets (requires G2)
receipts/roundD3-codex.md:354:  50: - Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
receipts/roundD3-codex.md:355:  51: - Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
receipts/roundD3-codex.md:356:  52: 
receipts/roundD3-codex.md:357:  53: Phase 6 - Levels (per manifest order, prerequisites enforced)
receipts/roundD3-codex.md:358:  54: - Tier A L1-L8, Tier B L9-L20, Tier C L21-L22, Tier D L23-L24.
receipts/roundD3-codex.md:359:  55: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
receipts/roundD3-codex.md:360:  56: - Before each level is built: exact checks written and shown to the founder.
receipts/roundD3-codex.md:361:  57: - Scoped decisions block only: D-assessors (L24, and L19 through L24), D-identity (L23, L24, and L19 through L24).
receipts/roundD3-codex.md:362:  58: 
receipts/roundD3-codex.md:363:  59: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
receipts/roundD3-codex.md:364:  60: 
receipts/roundD3-codex.md:365:  61: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
receipts/roundD3-codex.md:366:  62: 
receipts/roundD3-codex.md:367:  63: Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
receipts/roundD3-codex.md:368:FILE: docs/LEVEL_MANIFEST.md
receipts/roundD3-codex.md:369:   1: # LEVEL MANIFEST v0.5 - Restoration World (DRAFT change, pending founder ratification)
receipts/roundD3-codex.md:370:   2: 
receipts/roundD3-codex.md:371:   3: Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1-12, L19 = modules 13-21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
receipts/roundD3-codex.md:372:   4: 
receipts/roundD3-codex.md:373:   5: Change log v0.4  v0.5:
receipts/roundD3-codex.md:374:   6: - Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
receipts/roundD3-codex.md:375:   7: - The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
receipts/roundD3-codex.md:376:   8: - L18: D-onboarding blocker removed.
receipts/roundD3-codex.md:377:   9: - L19: modules 13-24  13-21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
receipts/roundD3-codex.md:378:  10: 
receipts/roundD3-codex.md:379:  11: Founder decisions recorded 9 October that shape this manifest:
receipts/roundD3-codex.md:380:  12: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
receipts/roundD3-codex.md:381:  13: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
receipts/roundD3-codex.md:382:  14: - Build ahead of the Founder Master's order, playable slice only (L1-L8), fictional data.
receipts/roundD3-codex.md:383:  15: - Local test identity only.
receipts/roundD3-codex.md:384:  16: - Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
receipts/roundD3-codex.md:385:  17: 
receipts/roundD3-codex.md:386:  18: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
receipts/roundD3-codex.md:387:  19: 
receipts/roundD3-codex.md:388:  20: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
receipts/roundD3-codex.md:389:  21: - D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
receipts/roundD3-codex.md:390:  22: - D-assessors: named professional assessors. Blocks L24.
receipts/roundD3-codex.md:391:  23: - D-identity: real identity model. Blocks L23, L24.
receipts/roundD3-codex.md:392:  24: 
receipts/roundD3-codex.md:393:  25: Rules:
receipts/roundD3-codex.md:394:  26: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
receipts/roundD3-codex.md:395:  27: - A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
receipts/roundD3-codex.md:396:  28: - Prerequisites are transitive: a level inherits the blockers of everything it depends on.
receipts/roundD3-codex.md:397:  29: 
receipts/roundD3-codex.md:398:  30: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
receipts/roundD3-codex.md:399:  31: 
receipts/roundD3-codex.md:400:  32: ---
receipts/roundD3-codex.md:401:  33: 
receipts/roundD3-codex.md:402:  34: ## TIER A - Owner-first vertical slice (L1-L8)
receipts/roundD3-codex.md:403:  35: 
receipts/roundD3-codex.md:404:  36: ### L1 - Business profile and home base
receipts/roundD3-codex.md:405:  37: - Prerequisites: none.
receipts/roundD3-codex.md:406:  38: - ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
receipts/roundD3-codex.md:407:  39: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
receipts/roundD3-codex.md:408:  40: - ACC-1c owner camera: wide shot tilting to the building.
receipts/roundD3-codex.md:409:  41: - ACC-1d HUD: six-item top nav and four-stat header.
receipts/roundD3-codex.md:410:  42: - RUL-1 home base state comes from the service.
receipts/roundD3-codex.md:411:  43: - NEG-1 a profile with an address outside both Australia and New Zealand is refused.
receipts/roundD3-codex.md:412:  44: 
receipts/roundD3-codex.md:413:  45: ### L2 - Technician claim: loop proof and instance
receipts/roundD3-codex.md:414:  46: - Prerequisites: L1.
receipts/roundD3-codex.md:415:  47: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
receipts/roundD3-codex.md:416:  48: - ACC-2b moisture zones and drying progress visible on film.
receipts/roundD3-codex.md:417:  49: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
receipts/roundD3-codex.md:418:  50: - ACC-2d chosen option changes state; consequence visible.
receipts/roundD3-codex.md:419:  51: - ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
receipts/roundD3-codex.md:420:  52: - RUL-2a effects computed by the service only.
receipts/roundD3-codex.md:421:  53: - RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
receipts/roundD3-codex.md:422:  54: - NEG-2a a client attempts to change an effect value; the service rejects it.
receipts/roundD3-codex.md:423:  55: - NEG-2b an unsafe shortcut presented with no consequence fails the check.
receipts/roundD3-codex.md:424:  56: 
receipts/roundD3-codex.md:425:  57: ### L3 - Workforce, roles and recruitment
receipts/roundD3-codex.md:426:  58: - Prerequisites: L1.
receipts/roundD3-codex.md:427:  59: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
receipts/roundD3-codex.md:428:  60: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
receipts/roundD3-codex.md:429:  61: - ACC-3c each role sees and performs only its permitted actions.
receipts/roundD3-codex.md:430:  62: - ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
receipts/roundD3-codex.md:431:  63: - RUL-3a a role change keeps earned progression.
receipts/roundD3-codex.md:432:  64: - NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
receipts/roundD3-codex.md:433:  65: - NEG-3b a role attempts to read restricted information of another role; access denied.
receipts/roundD3-codex.md:434:  66: 
receipts/roundD3-codex.md:435:  67: ### L4 - Baseline capability and first resource decision
receipts/roundD3-codex.md:436:  68: - Prerequisites: L3.
receipts/roundD3-codex.md:437:  69: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
receipts/roundD3-codex.md:438:  70: - ACC-4b owner makes one resource or training decision; consequence visible.
receipts/roundD3-codex.md:439:  71: - ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
receipts/roundD3-codex.md:440:  72: - ACC-4d every decision card has a text alternative and keyboard-only operation.
receipts/roundD3-codex.md:441:  73: - NEG-4a a simulated value shown without its simulation label fails.
receipts/roundD3-codex.md:442:  74: - NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
receipts/roundD3-codex.md:443:  75: 
receipts/roundD3-codex.md:444:  76: ### L5 - Claim management and fairness
receipts/roundD3-codex.md:445:  77: - Prerequisites: L2, L3.
receipts/roundD3-codex.md:446:  78: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
receipts/roundD3-codex.md:447:  79: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
receipts/roundD3-codex.md:448:  80: - ACC-5c claim progresses with no two roles online at once.
receipts/roundD3-codex.md:449:  81: - ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
receipts/roundD3-codex.md:450:  82: - RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
receipts/roundD3-codex.md:451:  83: 
receipts/roundD3-codex.md:452:  84: ### L6 - Regional map, Queensland
receipts/roundD3-codex.md:453:  85: - Prerequisites: L1.
receipts/roundD3-codex.md:454:  86: - ACC-6a map zooms Australia  Queensland.
receipts/roundD3-codex.md:455:  87: - ACC-6b claim cluster shows as an operational marker from service state.
receipts/roundD3-codex.md:456:  88: - ACC-6c breadcrumb shows WORLD  REGION  NETWORK  BUSINESS.
receipts/roundD3-codex.md:457:  89: - NEG-6 a decorative region with no operational data is flagged.
receipts/roundD3-codex.md:458:  90: 
receipts/roundD3-codex.md:459:  91: ### L7 - Mission Control twin
receipts/roundD3-codex.md:460:  92: - Prerequisites: L3, L4.
receipts/roundD3-codex.md:461:  93: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
receipts/roundD3-codex.md:462:  94: - ACC-7b simulated values labelled "simulation".
receipts/roundD3-codex.md:463:  95: - ACC-7c Mission Control World tab reads the same state (parity).
receipts/roundD3-codex.md:464:  96: - NEG-7 a value without provenance fails.
receipts/roundD3-codex.md:465:  97: 
receipts/roundD3-codex.md:466:  98: ### L8 - Business coaching: first session
receipts/roundD3-codex.md:467:  99: - Prerequisites: L1-L5.
receipts/roundD3-codex.md:468: 100: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
receipts/roundD3-codex.md:469: 101: - RUL-8a no registration wall before the world is visible.
receipts/roundD3-codex.md:470: 102: - NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
receipts/roundD3-codex.md:471: 103: 
receipts/roundD3-codex.md:472: 104: ---
receipts/roundD3-codex.md:473: 105: 
receipts/roundD3-codex.md:474: 106: ## TIER B - Staff pathways, coaching depth, onboarding, content (L9-L20)
receipts/roundD3-codex.md:475: 107: 
receipts/roundD3-codex.md:476: 108: ### L9 - Team development, trainer role and culture
receipts/roundD3-codex.md:477: 109: - Prerequisites: L3, L4.
receipts/roundD3-codex.md:478: 110: - ACC-9a owner assigns training and mentoring; workload and fatigue shown.
receipts/roundD3-codex.md:479: 111: - ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
receipts/roundD3-codex.md:480: 112: - ACC-9c team culture score shown and labelled simulation.
receipts/roundD3-codex.md:481: 113: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
receipts/roundD3-codex.md:482: 114: 
receipts/roundD3-codex.md:483: 115: ### L10 - Management and operations
receipts/roundD3-codex.md:484: 116: - Prerequisites: L3, L5.
receipts/roundD3-codex.md:485: 117: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
receipts/roundD3-codex.md:486: 118: - NEG-10 a supervisor attempts an owner-only action; denied.
receipts/roundD3-codex.md:487: 119: 
receipts/roundD3-codex.md:488: 120: ### L11 - Administration
receipts/roundD3-codex.md:489: 121: - Prerequisites: L3, L5.
receipts/roundD3-codex.md:490: 122: - ACC-11 admin completes intake, customer communication and document control.
receipts/roundD3-codex.md:491: 123: - RUL-11 poor documentation lowers claim quality.
receipts/roundD3-codex.md:492: 124: 
receipts/roundD3-codex.md:493: 125: ### L12 - Estimator
receipts/roundD3-codex.md:494: 126: - Prerequisites: L3, L5.
receipts/roundD3-codex.md:495: 127: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
receipts/roundD3-codex.md:496: 128: 
receipts/roundD3-codex.md:497: 129: ### L13 - Temporary and surge worker
receipts/roundD3-codex.md:498: 130: - Prerequisites: L2, L3.
receipts/roundD3-codex.md:499: 131: - ACC-13 completes short onboarding and one simple authorised task.
receipts/roundD3-codex.md:500: 132: - NEG-13 attempts a task outside authority; refused.
receipts/roundD3-codex.md:501: 133: 
receipts/roundD3-codex.md:502: 134: ### L14 - Business growth, finances, succession and branches
receipts/roundD3-codex.md:503: 135: - Prerequisites: L5, L9.
receipts/roundD3-codex.md:504: 136: - ACC-14a capacity and branch expansion change only from earned capability and quality.
receipts/roundD3-codex.md:505: 137: - ACC-14b owner names a successor for a senior role; succession shown.
receipts/roundD3-codex.md:506: 138: - ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
receipts/roundD3-codex.md:507: 139: - RUL-14a spending alone changes no growth value.
receipts/roundD3-codex.md:508: 140: - RUL-14b business finances change only from decisions and claim outcomes.
receipts/roundD3-codex.md:509: 141: - NEG-14 a cosmetic upgrade with no capability milestone is refused.
receipts/roundD3-codex.md:510: 142: 
receipts/roundD3-codex.md:511: 143: ### L15 - Equipment and supplier bay
receipts/roundD3-codex.md:512: 144: - Prerequisites: L1.
receipts/roundD3-codex.md:513: 145: - ACC-15 supplier demo available.
receipts/roundD3-codex.md:514: 146: - RUL-15 buying a supplier item changes no earned value.
receipts/roundD3-codex.md:515: 147: 
receipts/roundD3-codex.md:516: 148: ### L16 - Events and Demo Day hall
receipts/roundD3-codex.md:517: 149: - Prerequisites: L8.
receipts/roundD3-codex.md:518: 150: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
receipts/roundD3-codex.md:519: 151: - RUL-16 each stage yields its stated value.
receipts/roundD3-codex.md:520: 152: 
receipts/roundD3-codex.md:521: 153: ### L17 - Claim loss set (12 scenarios � 3 tiers)
receipts/roundD3-codex.md:522: 154: - Prerequisites: L2, L5.
receipts/roundD3-codex.md:523: 155: - ACC-17a 36 scenarios load from data validated against the authoring schema.
receipts/roundD3-codex.md:524: 156: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
receipts/roundD3-codex.md:525: 157: - RUL-17 a mastered scenario yields no repeat major points (farming test).
receipts/roundD3-codex.md:526: 158: 
receipts/roundD3-codex.md:527: 159: ### L18 - NRPG onboarding modules 1-12
receipts/roundD3-codex.md:528: 160: - Prerequisites: L1, L3.
receipts/roundD3-codex.md:529: 161: - ACC-18a modules 1-12 completed in order.
receipts/roundD3-codex.md:530: 162: - ACC-18b each module records a learned state, never demonstrated.
receipts/roundD3-codex.md:531: 163: - ACC-18c art compliance check on this level's screens (quality-bar points 1-7).
receipts/roundD3-codex.md:532: 164: 
receipts/roundD3-codex.md:533: 165: ### L19 - NRPG onboarding modules 13-21, eligibility display
receipts/roundD3-codex.md:534: 166: - Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
receipts/roundD3-codex.md:535: 167: - ACC-19a modules 13-21 completed.
receipts/roundD3-codex.md:536: 168: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
receipts/roundD3-codex.md:537: 169: - NEG-19 eligibility shown with fewer than all modules fails.
receipts/roundD3-codex.md:538: 170: - ACC-19c art compliance check on this level's screens.
receipts/roundD3-codex.md:539: 171: 
receipts/roundD3-codex.md:540: 172: ### L20 - Interlocking claim across roles
receipts/roundD3-codex.md:541: 173: - Prerequisites: L10, L11, L12, L13.
receipts/roundD3-codex.md:542: 174: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
receipts/roundD3-codex.md:543: 175: - RUL-20 a technician error creates a documentation consequence for the administrator.
receipts/roundD3-codex.md:544: 176: - ACC-20c asynchronous: progresses with no two roles online together.
receipts/roundD3-codex.md:545: 177: 
receipts/roundD3-codex.md:546: 178: ---
receipts/roundD3-codex.md:547: 179: 
receipts/roundD3-codex.md:548: 180: ## TIER C - Polish (L21-L22)
receipts/roundD3-codex.md:549: 181: 
receipts/roundD3-codex.md:550: 182: ### L21 - Art direction pass
receipts/roundD3-codex.md:551: 183: - Prerequisites (explicit list): L1-L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
receipts/roundD3-codex.md:552: 184: - ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1-L17 and L20.
receipts/roundD3-codex.md:553: 185: - MAT semantic audit on every mesh used in those levels.
receipts/roundD3-codex.md:554: 186: 
receipts/roundD3-codex.md:555: 187: ### L22 - Performance and presets
receipts/roundD3-codex.md:556: 188: - Prerequisites: L21.
receipts/roundD3-codex.md:557: 189: - PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
receipts/roundD3-codex.md:558: 190: 
receipts/roundD3-codex.md:559: 191: ---
receipts/roundD3-codex.md:560: 192: 
receipts/roundD3-codex.md:561: 193: ## TIER D - Blocked (L23-L24)
receipts/roundD3-codex.md:562: 194: 
receipts/roundD3-codex.md:563: 195: ### L23 - Identity and resume
receipts/roundD3-codex.md:564: 196: - Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
receipts/roundD3-codex.md:565: 197: - ACC-23a player signs in on one device; progress saved.
receipts/roundD3-codex.md:566: 198: - ACC-23b same player resumes on a second device; progress identical.
receipts/roundD3-codex.md:567: 199: - NEG-23a a second person cannot read the first person's progress.
receipts/roundD3-codex.md:568: 200: - NEG-23b a role change does not duplicate the person record.
receipts/roundD3-codex.md:569: 201: 
receipts/roundD3-codex.md:570: 202: ### L24 - Learning and community records
receipts/roundD3-codex.md:571: 203: - Prerequisites: L23; D-assessors (BLOCKED).
receipts/roundD3-codex.md:572: 204: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
receipts/roundD3-codex.md:573: 205: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
receipts/roundD3-codex.md:574: 206: - NEG-24a simulated activity alone cannot reach DEMONSTRATED.
receipts/roundD3-codex.md:575: 207: - NEG-24b an expired record shows as expired, never as current.
receipts/roundD3-codex.md:576: 208: - NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
receipts/roundD3-codex.md:577: 209: - ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
receipts/roundD3-codex.md:578: 210: 
receipts/roundD3-codex.md:579: 211: ---
receipts/roundD3-codex.md:580: 212: 
receipts/roundD3-codex.md:581: 213: ## Requirement crosswalk (Spec 03)
receipts/roundD3-codex.md:582: 214: 
receipts/roundD3-codex.md:583: 215: Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
receipts/roundD3-codex.md:584: 216: 
receipts/roundD3-codex.md:585: 217: | Spec 03 | Requirement | Level / test IDs | Status |
receipts/roundD3-codex.md:586: 218: |---|---|---|---|
receipts/roundD3-codex.md:587: 219: | 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
receipts/roundD3-codex.md:588: 220: | 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
receipts/roundD3-codex.md:589: 221: | 9.1B | Recruitment | L3 ACC-3d | covered |
receipts/roundD3-codex.md:590: 222: | 9.1B | Temporary labour | L13 ACC-13 | covered |
receipts/roundD3-codex.md:591: 223: | 9.1B | Succession | L14 ACC-14b | covered |
receipts/roundD3-codex.md:592: 224: | 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
receipts/roundD3-codex.md:593: 225: | 9.1B | Finances | L14 RUL-14b | covered |
receipts/roundD3-codex.md:594: 226: | 9.1B | Branches, performance | L14 ACC-14a | covered |
receipts/roundD3-codex.md:595: 227: | 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
receipts/roundD3-codex.md:596: 228: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
receipts/roundD3-codex.md:597: 229: | 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
receipts/roundD3-codex.md:598: 230: | 9.2 | Visual language | L21 ACC-21 | covered |
receipts/roundD3-codex.md:599: 231: | 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
receipts/roundD3-codex.md:600: 232: | 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
receipts/roundD3-codex.md:601: 233: | 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
receipts/roundD3-codex.md:602: 234: | 9.3D | Disaster Recovery centre | none | GAP |
receipts/roundD3-codex.md:603: 235: | 9.3E | Synthex Media district | none | GAP |
receipts/roundD3-codex.md:604: 236: | 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
receipts/roundD3-codex.md:605: 237: | 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
receipts/roundD3-codex.md:606: 238: | 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
receipts/roundD3-codex.md:607: 239: | 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
receipts/roundD3-codex.md:608: 240: | 9.3 | Navigation grammar | L6 ACC-6c | covered |
receipts/roundD3-codex.md:609: 241: | 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
receipts/roundD3-codex.md:610: 242: | 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
receipts/roundD3-codex.md:611: 243: | 9.4 | Trainer and mentor | L9 ACC-9b | covered |
receipts/roundD3-codex.md:612: 244: | 9.4 | Work placement, career entry | none | GAP (not approved) |
receipts/roundD3-codex.md:613: 245: | 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
receipts/roundD3-codex.md:614: 246: | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
receipts/roundD3-codex.md:615: 247: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
receipts/roundD3-codex.md:616: 248: | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
receipts/roundD3-codex.md:617: 249: | 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
receipts/roundD3-codex.md:618: 250: | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
receipts/roundD3-codex.md:619: 251: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
receipts/roundD3-codex.md:620: 252: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
receipts/roundD3-codex.md:621: 253: | 9.6A | First session, owner | L8 ACC-8 | covered |
receipts/roundD3-codex.md:622: 254: | 9.6A | First session, technician | L2 ACC-2a-2d | covered for the single claim |
receipts/roundD3-codex.md:623: 255: | 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
receipts/roundD3-codex.md:624: 256: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a-b | covered |
receipts/roundD3-codex.md:625: 257: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
receipts/roundD3-codex.md:626: 258: | 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
receipts/roundD3-codex.md:627: 259: | 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
receipts/roundD3-codex.md:628: 260: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
receipts/roundD3-codex.md:629: 261: | 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
receipts/roundD3-codex.md:630: 262: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
receipts/roundD3-codex.md:631: 263: | 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
receipts/roundD3-codex.md:632: 264: | 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
receipts/roundD3-codex.md:633: 265: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
receipts/roundD3-codex.md:634: 266: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
receipts/roundD3-codex.md:635: 267: | 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
receipts/roundD3-codex.md:636: 268: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
receipts/roundD3-codex.md:637: 269: | 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
receipts/roundD3-codex.md:638: 270: | 11 | Events, Demo Days | L16 ACC-16 | covered |
receipts/roundD3-codex.md:639: 271: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
receipts/roundD3-codex.md:640: 272: | 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
receipts/roundD3-codex.md:641: 273: 
receipts/roundD3-codex.md:642: 274: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
receipts/roundD3-codex.md:643: 275: 
receipts/roundD3-codex.md:644: 276: ## Founder ratification
receipts/roundD3-codex.md:645: 277: - Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
receipts/roundD3-codex.md:646: 278: - Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1-12, L19 = 13-21).
receipts/roundD3-codex.md:647: 279: - Approve or reject each GAP row listed above (not approved as deferrals).
receipts/roundD3-codex.md:648: 280: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
receipts/roundD3-codex.md:649: 281: 
receipts/roundD3-codex.md:650: 282: ## Scoped decisions (not part of ratification)
receipts/roundD3-codex.md:651: 283: - D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
receipts/roundD3-codex.md:652:FILE: docs/GOVERNANCE.md
receipts/roundD3-codex.md:653:   1: # GOVERNANCE v1.1 - status and design (9 October)
receipts/roundD3-codex.md:654:   2: 
receipts/roundD3-codex.md:655:   3: Design (decided):
receipts/roundD3-codex.md:656:   4: - Canonical copies live in this repo under docs/governance/, each with a SHA-256 fingerprint recorded here.
receipts/roundD3-codex.md:657:   5: - Desktop copies are mirrors. Every run compares fingerprints. A mismatch stops the run.
receipts/roundD3-codex.md:658:   6: - Only the founder approves a rule change. The agent may propose a change; it may not apply one.
receipts/roundD3-codex.md:659:   7: - Every protected action needs a receipt naming the exact rule fingerprints it passed under.
receipts/roundD3-codex.md:660:   8: 
receipts/roundD3-codex.md:661:   9: Status of each gate:
receipts/roundD3-codex.md:662:  10: - Self-improvement charter: ADOPTED with the sandbox swapped for a local folder on the desktop. Canonical copy to be written to docs/governance/charter.md.
receipts/roundD3-codex.md:663:  11: - Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
receipts/roundD3-codex.md:664:  12: - Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
receipts/roundD3-codex.md:665:  13: - Desktop status (checked): autonomy-ladder and proof-discipline found under .claude\skills. Named skills enforcer, self-improvement-charter and standing-loop not found at expected paths; enforcement-loop not at its expected path.
receipts/roundD3-codex.md:666:  14: 
receipts/roundD3-codex.md:667:  15: Gate for this repo right now: no protected action runs until the enforcer is adopted and fingerprinted. Local, reversible steps only until then.
receipts/roundD3-codex.md:668:  16: 
receipts/roundD3-codex.md:669:  17: Fingerprints (SHA-256, recorded 9 October):
receipts/roundD3-codex.md:670:  18: - docs/governance/charter.md: F131F59B954A9617DB80FD84B5F589C41F24C9B47AA08B60474D1EA0C34DF5A6
receipts/roundD3-codex.md:671:  19: 
receipts/roundD3-codex.md:672:  20: 
receipts/roundD3-codex.md:673:  21: ## Grill decisions and enforcer status
receipts/roundD3-codex.md:674:  22: - Hard boundary for pushing to staging: GitHub branch protection on Restoration-World, no push credentials for the agent, merges founder-only. The local enforcer is a speed bump, not the lock.
receipts/roundD3-codex.md:675:  23: - Enforcer review: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (reviewer provider cyber-content block). Recorded as unavailable, NOT cleared.
receipts/roundD3-codex.md:676:  24: - After round 9 fixed: redirect-before-subcommand, dd/cp into protected files, review-runner reviewer swap, receipts/ protected. Proof: 34 tests, RED 20 failures, GREEN pass (receipts/proof-r10.txt).
receipts/roundD3-codex.md:677:  25: - Phase 2 proceeds local only. Nothing is pushed until the founder confirms branch protection is on.
receipts/roundD3-codex.md:678:  26: - Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:679:  27: - Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
receipts/roundD3-codex.md:680:  28: - Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
receipts/roundD3-codex.md:681:FILE: docs/DECISION_REGISTER.md
receipts/roundD3-codex.md:682:   1: # DECISION REGISTER - Restoration World
receipts/roundD3-codex.md:683:   2: 
receipts/roundD3-codex.md:684:   3: Founder-intent conflicts and how each was handled (BRIEF stop condition 5). A conflict stops only the affected unit.
receipts/roundD3-codex.md:685:   4: 
receipts/roundD3-codex.md:686:   5: ## DR-001 - Onboarding module count: 21 vs 24
receipts/roundD3-codex.md:687:   6: - Source A: Linear "Project $3B Spec 03", section 9.5, Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING".
receipts/roundD3-codex.md:688:   7: - Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
receipts/roundD3-codex.md:689:   8: - Source order: Spec 03 says the Founder Master wins on conflict. Because the Founder Master figure is unverified, there is no verified conflict to apply.
receipts/roundD3-codex.md:690:   9: - Founder answer (grill, recorded in GOVERNANCE.md): build to 21 per Spec 03.
receipts/roundD3-codex.md:691:  10: - Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1-12, L19 = modules 13-21).
receipts/roundD3-codex.md:692:  11: - Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
receipts/roundD3-codex.md:693:
receipts/roundD3-codex.md:694:exec
receipts/roundD3-codex.md:695:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command '$line = 0; Get-Content -LiteralPath '"'docs/LEVEL_MANIFEST.md' -Encoding UTF8 | ForEach-Object { "'$line++; '"'{0,4}: {1}' -f "'$line, $_ }' in C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:696: succeeded in 178ms:
receipts/roundD3-codex.md:697:   1: # LEVEL MANIFEST v0.5 - Restoration World (DRAFT change, pending founder ratification)
receipts/roundD3-codex.md:698:   2: 
receipts/roundD3-codex.md:699:   3: Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1-12, L19 = modules 13-21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
receipts/roundD3-codex.md:700:   4: 
receipts/roundD3-codex.md:701:   5: Change log v0.4  v0.5:
receipts/roundD3-codex.md:702:   6: - Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
receipts/roundD3-codex.md:703:   7: - The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
receipts/roundD3-codex.md:704:   8: - L18: D-onboarding blocker removed.
receipts/roundD3-codex.md:705:   9: - L19: modules 13-24  13-21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
receipts/roundD3-codex.md:706:  10: 
receipts/roundD3-codex.md:707:  11: Founder decisions recorded 9 October that shape this manifest:
receipts/roundD3-codex.md:708:  12: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
receipts/roundD3-codex.md:709:  13: - This game covers Business Coaching, the Staff pathways and NRPG onboarding.
receipts/roundD3-codex.md:710:  14: - Build ahead of the Founder Master's order, playable slice only (L1-L8), fictional data.
receipts/roundD3-codex.md:711:  15: - Local test identity only.
receipts/roundD3-codex.md:712:  16: - Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
receipts/roundD3-codex.md:713:  17: 
receipts/roundD3-codex.md:714:  18: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
receipts/roundD3-codex.md:715:  19: 
receipts/roundD3-codex.md:716:  20: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
receipts/roundD3-codex.md:717:  21: - D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
receipts/roundD3-codex.md:718:  22: - D-assessors: named professional assessors. Blocks L24.
receipts/roundD3-codex.md:719:  23: - D-identity: real identity model. Blocks L23, L24.
receipts/roundD3-codex.md:720:  24: 
receipts/roundD3-codex.md:721:  25: Rules:
receipts/roundD3-codex.md:722:  26: - DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
receipts/roundD3-codex.md:723:  27: - A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
receipts/roundD3-codex.md:724:  28: - Prerequisites are transitive: a level inherits the blockers of everything it depends on.
receipts/roundD3-codex.md:725:  29: 
receipts/roundD3-codex.md:726:  30: Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
receipts/roundD3-codex.md:727:  31: 
receipts/roundD3-codex.md:728:  32: ---
receipts/roundD3-codex.md:729:  33: 
receipts/roundD3-codex.md:730:  34: ## TIER A - Owner-first vertical slice (L1-L8)
receipts/roundD3-codex.md:731:  35: 
receipts/roundD3-codex.md:732:  36: ### L1 - Business profile and home base
receipts/roundD3-codex.md:733:  37: - Prerequisites: none.
receipts/roundD3-codex.md:734:  38: - ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
receipts/roundD3-codex.md:735:  39: - ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
receipts/roundD3-codex.md:736:  40: - ACC-1c owner camera: wide shot tilting to the building.
receipts/roundD3-codex.md:737:  41: - ACC-1d HUD: six-item top nav and four-stat header.
receipts/roundD3-codex.md:738:  42: - RUL-1 home base state comes from the service.
receipts/roundD3-codex.md:739:  43: - NEG-1 a profile with an address outside both Australia and New Zealand is refused.
receipts/roundD3-codex.md:740:  44: 
receipts/roundD3-codex.md:741:  45: ### L2 - Technician claim: loop proof and instance
receipts/roundD3-codex.md:742:  46: - Prerequisites: L1.
receipts/roundD3-codex.md:743:  47: - ACC-2a technician assigned to the business enters the water-loss claim site from home base.
receipts/roundD3-codex.md:744:  48: - ACC-2b moisture zones and drying progress visible on film.
receipts/roundD3-codex.md:745:  49: - ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
receipts/roundD3-codex.md:746:  50: - ACC-2d chosen option changes state; consequence visible.
receipts/roundD3-codex.md:747:  51: - ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
receipts/roundD3-codex.md:748:  52: - RUL-2a effects computed by the service only.
receipts/roundD3-codex.md:749:  53: - RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
receipts/roundD3-codex.md:750:  54: - NEG-2a a client attempts to change an effect value; the service rejects it.
receipts/roundD3-codex.md:751:  55: - NEG-2b an unsafe shortcut presented with no consequence fails the check.
receipts/roundD3-codex.md:752:  56: 
receipts/roundD3-codex.md:753:  57: ### L3 - Workforce, roles and recruitment
receipts/roundD3-codex.md:754:  58: - Prerequisites: L1.
receipts/roundD3-codex.md:755:  59: - ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
receipts/roundD3-codex.md:756:  60: - ACC-3b one person holds two roles; one shared record; no duplicate identity.
receipts/roundD3-codex.md:757:  61: - ACC-3c each role sees and performs only its permitted actions.
receipts/roundD3-codex.md:758:  62: - ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
receipts/roundD3-codex.md:759:  63: - RUL-3a a role change keeps earned progression.
receipts/roundD3-codex.md:760:  64: - NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
receipts/roundD3-codex.md:761:  65: - NEG-3b a role attempts to read restricted information of another role; access denied.
receipts/roundD3-codex.md:762:  66: 
receipts/roundD3-codex.md:763:  67: ### L4 - Baseline capability and first resource decision
receipts/roundD3-codex.md:764:  68: - Prerequisites: L3.
receipts/roundD3-codex.md:765:  69: - ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
receipts/roundD3-codex.md:766:  70: - ACC-4b owner makes one resource or training decision; consequence visible.
receipts/roundD3-codex.md:767:  71: - ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
receipts/roundD3-codex.md:768:  72: - ACC-4d every decision card has a text alternative and keyboard-only operation.
receipts/roundD3-codex.md:769:  73: - NEG-4a a simulated value shown without its simulation label fails.
receipts/roundD3-codex.md:770:  74: - NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
receipts/roundD3-codex.md:771:  75: 
receipts/roundD3-codex.md:772:  76: ### L5 - Claim management and fairness
receipts/roundD3-codex.md:773:  77: - Prerequisites: L2, L3.
receipts/roundD3-codex.md:774:  78: - ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
receipts/roundD3-codex.md:775:  79: - ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
receipts/roundD3-codex.md:776:  80: - ACC-5c claim progresses with no two roles online at once.
receipts/roundD3-codex.md:777:  81: - ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
receipts/roundD3-codex.md:778:  82: - RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
receipts/roundD3-codex.md:779:  83: 
receipts/roundD3-codex.md:780:  84: ### L6 - Regional map, Queensland
receipts/roundD3-codex.md:781:  85: - Prerequisites: L1.
receipts/roundD3-codex.md:782:  86: - ACC-6a map zooms Australia  Queensland.
receipts/roundD3-codex.md:783:  87: - ACC-6b claim cluster shows as an operational marker from service state.
receipts/roundD3-codex.md:784:  88: - ACC-6c breadcrumb shows WORLD  REGION  NETWORK  BUSINESS.
receipts/roundD3-codex.md:785:  89: - NEG-6 a decorative region with no operational data is flagged.
receipts/roundD3-codex.md:786:  90: 
receipts/roundD3-codex.md:787:  91: ### L7 - Mission Control twin
receipts/roundD3-codex.md:788:  92: - Prerequisites: L3, L4.
receipts/roundD3-codex.md:789:  93: - ACC-7a owner view shows staff, equipment and capability with provenance on every value.
receipts/roundD3-codex.md:790:  94: - ACC-7b simulated values labelled "simulation".
receipts/roundD3-codex.md:791:  95: - ACC-7c Mission Control World tab reads the same state (parity).
receipts/roundD3-codex.md:792:  96: - NEG-7 a value without provenance fails.
receipts/roundD3-codex.md:793:  97: 
receipts/roundD3-codex.md:794:  98: ### L8 - Business coaching: first session
receipts/roundD3-codex.md:795:  99: - Prerequisites: L1-L5.
receipts/roundD3-codex.md:796: 100: - ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
receipts/roundD3-codex.md:797: 101: - RUL-8a no registration wall before the world is visible.
receipts/roundD3-codex.md:798: 102: - NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
receipts/roundD3-codex.md:799: 103: 
receipts/roundD3-codex.md:800: 104: ---
receipts/roundD3-codex.md:801: 105: 
receipts/roundD3-codex.md:802: 106: ## TIER B - Staff pathways, coaching depth, onboarding, content (L9-L20)
receipts/roundD3-codex.md:803: 107: 
receipts/roundD3-codex.md:804: 108: ### L9 - Team development, trainer role and culture
receipts/roundD3-codex.md:805: 109: - Prerequisites: L3, L4.
receipts/roundD3-codex.md:806: 110: - ACC-9a owner assigns training and mentoring; workload and fatigue shown.
receipts/roundD3-codex.md:807: 111: - ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
receipts/roundD3-codex.md:808: 112: - ACC-9c team culture score shown and labelled simulation.
receipts/roundD3-codex.md:809: 113: - RUL-9 mentoring raises a mentee's capability more than attendance alone.
receipts/roundD3-codex.md:810: 114: 
receipts/roundD3-codex.md:811: 115: ### L10 - Management and operations
receipts/roundD3-codex.md:812: 116: - Prerequisites: L3, L5.
receipts/roundD3-codex.md:813: 117: - ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
receipts/roundD3-codex.md:814: 118: - NEG-10 a supervisor attempts an owner-only action; denied.
receipts/roundD3-codex.md:815: 119: 
receipts/roundD3-codex.md:816: 120: ### L11 - Administration
receipts/roundD3-codex.md:817: 121: - Prerequisites: L3, L5.
receipts/roundD3-codex.md:818: 122: - ACC-11 admin completes intake, customer communication and document control.
receipts/roundD3-codex.md:819: 123: - RUL-11 poor documentation lowers claim quality.
receipts/roundD3-codex.md:820: 124: 
receipts/roundD3-codex.md:821: 125: ### L12 - Estimator
receipts/roundD3-codex.md:822: 126: - Prerequisites: L3, L5.
receipts/roundD3-codex.md:823: 127: - ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
receipts/roundD3-codex.md:824: 128: 
receipts/roundD3-codex.md:825: 129: ### L13 - Temporary and surge worker
receipts/roundD3-codex.md:826: 130: - Prerequisites: L2, L3.
receipts/roundD3-codex.md:827: 131: - ACC-13 completes short onboarding and one simple authorised task.
receipts/roundD3-codex.md:828: 132: - NEG-13 attempts a task outside authority; refused.
receipts/roundD3-codex.md:829: 133: 
receipts/roundD3-codex.md:830: 134: ### L14 - Business growth, finances, succession and branches
receipts/roundD3-codex.md:831: 135: - Prerequisites: L5, L9.
receipts/roundD3-codex.md:832: 136: - ACC-14a capacity and branch expansion change only from earned capability and quality.
receipts/roundD3-codex.md:833: 137: - ACC-14b owner names a successor for a senior role; succession shown.
receipts/roundD3-codex.md:834: 138: - ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
receipts/roundD3-codex.md:835: 139: - RUL-14a spending alone changes no growth value.
receipts/roundD3-codex.md:836: 140: - RUL-14b business finances change only from decisions and claim outcomes.
receipts/roundD3-codex.md:837: 141: - NEG-14 a cosmetic upgrade with no capability milestone is refused.
receipts/roundD3-codex.md:838: 142: 
receipts/roundD3-codex.md:839: 143: ### L15 - Equipment and supplier bay
receipts/roundD3-codex.md:840: 144: - Prerequisites: L1.
receipts/roundD3-codex.md:841: 145: - ACC-15 supplier demo available.
receipts/roundD3-codex.md:842: 146: - RUL-15 buying a supplier item changes no earned value.
receipts/roundD3-codex.md:843: 147: 
receipts/roundD3-codex.md:844: 148: ### L16 - Events and Demo Day hall
receipts/roundD3-codex.md:845: 149: - Prerequisites: L8.
receipts/roundD3-codex.md:846: 150: - ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
receipts/roundD3-codex.md:847: 151: - RUL-16 each stage yields its stated value.
receipts/roundD3-codex.md:848: 152: 
receipts/roundD3-codex.md:849: 153: ### L17 - Claim loss set (12 scenarios � 3 tiers)
receipts/roundD3-codex.md:850: 154: - Prerequisites: L2, L5.
receipts/roundD3-codex.md:851: 155: - ACC-17a 36 scenarios load from data validated against the authoring schema.
receipts/roundD3-codex.md:852: 156: - ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
receipts/roundD3-codex.md:853: 157: - RUL-17 a mastered scenario yields no repeat major points (farming test).
receipts/roundD3-codex.md:854: 158: 
receipts/roundD3-codex.md:855: 159: ### L18 - NRPG onboarding modules 1-12
receipts/roundD3-codex.md:856: 160: - Prerequisites: L1, L3.
receipts/roundD3-codex.md:857: 161: - ACC-18a modules 1-12 completed in order.
receipts/roundD3-codex.md:858: 162: - ACC-18b each module records a learned state, never demonstrated.
receipts/roundD3-codex.md:859: 163: - ACC-18c art compliance check on this level's screens (quality-bar points 1-7).
receipts/roundD3-codex.md:860: 164: 
receipts/roundD3-codex.md:861: 165: ### L19 - NRPG onboarding modules 13-21, eligibility display
receipts/roundD3-codex.md:862: 166: - Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
receipts/roundD3-codex.md:863: 167: - ACC-19a modules 13-21 completed.
receipts/roundD3-codex.md:864: 168: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
receipts/roundD3-codex.md:865: 169: - NEG-19 eligibility shown with fewer than all modules fails.
receipts/roundD3-codex.md:866: 170: - ACC-19c art compliance check on this level's screens.
receipts/roundD3-codex.md:867: 171: 
receipts/roundD3-codex.md:868: 172: ### L20 - Interlocking claim across roles
receipts/roundD3-codex.md:869: 173: - Prerequisites: L10, L11, L12, L13.
receipts/roundD3-codex.md:870: 174: - ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
receipts/roundD3-codex.md:871: 175: - RUL-20 a technician error creates a documentation consequence for the administrator.
receipts/roundD3-codex.md:872: 176: - ACC-20c asynchronous: progresses with no two roles online together.
receipts/roundD3-codex.md:873: 177: 
receipts/roundD3-codex.md:874: 178: ---
receipts/roundD3-codex.md:875: 179: 
receipts/roundD3-codex.md:876: 180: ## TIER C - Polish (L21-L22)
receipts/roundD3-codex.md:877: 181: 
receipts/roundD3-codex.md:878: 182: ### L21 - Art direction pass
receipts/roundD3-codex.md:879: 183: - Prerequisites (explicit list): L1-L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
receipts/roundD3-codex.md:880: 184: - ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1-L17 and L20.
receipts/roundD3-codex.md:881: 185: - MAT semantic audit on every mesh used in those levels.
receipts/roundD3-codex.md:882: 186: 
receipts/roundD3-codex.md:883: 187: ### L22 - Performance and presets
receipts/roundD3-codex.md:884: 188: - Prerequisites: L21.
receipts/roundD3-codex.md:885: 189: - PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
receipts/roundD3-codex.md:886: 190: 
receipts/roundD3-codex.md:887: 191: ---
receipts/roundD3-codex.md:888: 192: 
receipts/roundD3-codex.md:889: 193: ## TIER D - Blocked (L23-L24)
receipts/roundD3-codex.md:890: 194: 
receipts/roundD3-codex.md:891: 195: ### L23 - Identity and resume
receipts/roundD3-codex.md:892: 196: - Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
receipts/roundD3-codex.md:893: 197: - ACC-23a player signs in on one device; progress saved.
receipts/roundD3-codex.md:894: 198: - ACC-23b same player resumes on a second device; progress identical.
receipts/roundD3-codex.md:895: 199: - NEG-23a a second person cannot read the first person's progress.
receipts/roundD3-codex.md:896: 200: - NEG-23b a role change does not duplicate the person record.
receipts/roundD3-codex.md:897: 201: 
receipts/roundD3-codex.md:898: 202: ### L24 - Learning and community records
receipts/roundD3-codex.md:899: 203: - Prerequisites: L23; D-assessors (BLOCKED).
receipts/roundD3-codex.md:900: 204: - ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
receipts/roundD3-codex.md:901: 205: - ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
receipts/roundD3-codex.md:902: 206: - NEG-24a simulated activity alone cannot reach DEMONSTRATED.
receipts/roundD3-codex.md:903: 207: - NEG-24b an expired record shows as expired, never as current.
receipts/roundD3-codex.md:904: 208: - NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
receipts/roundD3-codex.md:905: 209: - ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
receipts/roundD3-codex.md:906: 210: 
receipts/roundD3-codex.md:907: 211: ---
receipts/roundD3-codex.md:908: 212: 
receipts/roundD3-codex.md:909: 213: ## Requirement crosswalk (Spec 03)
receipts/roundD3-codex.md:910: 214: 
receipts/roundD3-codex.md:911: 215: Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
receipts/roundD3-codex.md:912: 216: 
receipts/roundD3-codex.md:913: 217: | Spec 03 | Requirement | Level / test IDs | Status |
receipts/roundD3-codex.md:914: 218: |---|---|---|---|
receipts/roundD3-codex.md:915: 219: | 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
receipts/roundD3-codex.md:916: 220: | 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
receipts/roundD3-codex.md:917: 221: | 9.1B | Recruitment | L3 ACC-3d | covered |
receipts/roundD3-codex.md:918: 222: | 9.1B | Temporary labour | L13 ACC-13 | covered |
receipts/roundD3-codex.md:919: 223: | 9.1B | Succession | L14 ACC-14b | covered |
receipts/roundD3-codex.md:920: 224: | 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
receipts/roundD3-codex.md:921: 225: | 9.1B | Finances | L14 RUL-14b | covered |
receipts/roundD3-codex.md:922: 226: | 9.1B | Branches, performance | L14 ACC-14a | covered |
receipts/roundD3-codex.md:923: 227: | 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
receipts/roundD3-codex.md:924: 228: | 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
receipts/roundD3-codex.md:925: 229: | 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
receipts/roundD3-codex.md:926: 230: | 9.2 | Visual language | L21 ACC-21 | covered |
receipts/roundD3-codex.md:927: 231: | 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
receipts/roundD3-codex.md:928: 232: | 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
receipts/roundD3-codex.md:929: 233: | 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
receipts/roundD3-codex.md:930: 234: | 9.3D | Disaster Recovery centre | none | GAP |
receipts/roundD3-codex.md:931: 235: | 9.3E | Synthex Media district | none | GAP |
receipts/roundD3-codex.md:932: 236: | 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
receipts/roundD3-codex.md:933: 237: | 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
receipts/roundD3-codex.md:934: 238: | 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
receipts/roundD3-codex.md:935: 239: | 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
receipts/roundD3-codex.md:936: 240: | 9.3 | Navigation grammar | L6 ACC-6c | covered |
receipts/roundD3-codex.md:937: 241: | 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
receipts/roundD3-codex.md:938: 242: | 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
receipts/roundD3-codex.md:939: 243: | 9.4 | Trainer and mentor | L9 ACC-9b | covered |
receipts/roundD3-codex.md:940: 244: | 9.4 | Work placement, career entry | none | GAP (not approved) |
receipts/roundD3-codex.md:941: 245: | 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
receipts/roundD3-codex.md:942: 246: | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
receipts/roundD3-codex.md:943: 247: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
receipts/roundD3-codex.md:944: 248: | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
receipts/roundD3-codex.md:945: 249: | 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
receipts/roundD3-codex.md:946: 250: | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
receipts/roundD3-codex.md:947: 251: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
receipts/roundD3-codex.md:948: 252: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
receipts/roundD3-codex.md:949: 253: | 9.6A | First session, owner | L8 ACC-8 | covered |
receipts/roundD3-codex.md:950: 254: | 9.6A | First session, technician | L2 ACC-2a-2d | covered for the single claim |
receipts/roundD3-codex.md:951: 255: | 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
receipts/roundD3-codex.md:952: 256: | 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a-b | covered |
receipts/roundD3-codex.md:953: 257: | 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
receipts/roundD3-codex.md:954: 258: | 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
receipts/roundD3-codex.md:955: 259: | 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
receipts/roundD3-codex.md:956: 260: | 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
receipts/roundD3-codex.md:957: 261: | 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
receipts/roundD3-codex.md:958: 262: | 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
receipts/roundD3-codex.md:959: 263: | 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
receipts/roundD3-codex.md:960: 264: | 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
receipts/roundD3-codex.md:961: 265: | 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
receipts/roundD3-codex.md:962: 266: | 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
receipts/roundD3-codex.md:963: 267: | 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
receipts/roundD3-codex.md:964: 268: | 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
receipts/roundD3-codex.md:965: 269: | 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
receipts/roundD3-codex.md:966: 270: | 11 | Events, Demo Days | L16 ACC-16 | covered |
receipts/roundD3-codex.md:967: 271: | 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
receipts/roundD3-codex.md:968: 272: | 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
receipts/roundD3-codex.md:969: 273: 
receipts/roundD3-codex.md:970: 274: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
receipts/roundD3-codex.md:971: 275: 
receipts/roundD3-codex.md:972: 276: ## Founder ratification
receipts/roundD3-codex.md:973: 277: - Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
receipts/roundD3-codex.md:974: 278: - Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1-12, L19 = 13-21).
receipts/roundD3-codex.md:975: 279: - Approve or reject each GAP row listed above (not approved as deferrals).
receipts/roundD3-codex.md:976: 280: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
receipts/roundD3-codex.md:977: 281: 
receipts/roundD3-codex.md:978: 282: ## Scoped decisions (not part of ratification)
receipts/roundD3-codex.md:979: 283: - D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
receipts/roundD3-codex.md:980:
receipts/roundD3-codex.md:981:exec
receipts/roundD3-codex.md:982:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git log -8 --format="%h %s" -- docs/LEVEL_MANIFEST.md; git diff -- docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:983: succeeded in 226ms:
receipts/roundD3-codex.md:984:0d52da1 Manifest v0.5: apply 21-module onboarding (UNI-2949); BRIEF v1.4, PLAN v1.5; DECISION_REGISTER DR-001; review brief D3
receipts/roundD3-codex.md:985:da5f15a Restoration World r0: governance, enforcer, plan
receipts/roundD3-codex.md:986:
receipts/roundD3-codex.md:987:codex
receipts/roundD3-codex.md:988:The active onboarding definitions use 21 modules, and the earlier figure of 24 is retained as an unverified, logged conflict. I’m checking the v0.4-to-v0.5 diff and whether gate and test references agree across the documents.
receipts/roundD3-codex.md:989:exec
receipts/roundD3-codex.md:990:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'git diff da5f15a HEAD -- docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:991: succeeded in 156ms:
receipts/roundD3-codex.md:992:diff --git a/docs/BRIEF.md b/docs/BRIEF.md
receipts/roundD3-codex.md:993:index 65a4e5b..93aa840 100644
receipts/roundD3-codex.md:994:--- a/docs/BRIEF.md
receipts/roundD3-codex.md:995:+++ b/docs/BRIEF.md
receipts/roundD3-codex.md:996:@@ -1,4 +1,6 @@
receipts/roundD3-codex.md:997:-# RESTORATION WORLD — BRIEF v1.3 (Godot 4.7 client, staged build)
receipts/roundD3-codex.md:998:+# RESTORATION WORLD — BRIEF v1.4 (Godot 4.7 client, staged build)
receipts/roundD3-codex.md:999:+
receipts/roundD3-codex.md:1000:+Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
receipts/roundD3-codex.md:1001: 
receipts/roundD3-codex.md:1002: ## AUTHORITY
receipts/roundD3-codex.md:1003: - Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
receipts/roundD3-codex.md:1004:@@ -24,14 +26,13 @@
receipts/roundD3-codex.md:1005: 9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
receipts/roundD3-codex.md:1006: 10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
receipts/roundD3-codex.md:1007: 11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
receipts/roundD3-codex.md:1008:-12. Onboarding count: 24, as stated by the founder. Spec 03 says 21. Needs correcting or checking against the Founder Master; not verified here.
receipts/roundD3-codex.md:1009:+12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:1010: 13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
receipts/roundD3-codex.md:1011: 
receipts/roundD3-codex.md:1012: ## OPEN (blocking)
receipts/roundD3-codex.md:1013: - Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
receipts/roundD3-codex.md:1014: - Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
receipts/roundD3-codex.md:1015:-- Founder ratification of LEVEL_MANIFEST.md v0.4 structure (gate G2) and approval of listed GAP rows.
receipts/roundD3-codex.md:1016:-- Onboarding count (decision 12).
receipts/roundD3-codex.md:1017:+- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
receipts/roundD3-codex.md:1018: 
receipts/roundD3-codex.md:1019: ## ROUND 0 / ROUND 1 / ROUND 2 — CROSS-VENDOR REVIEW GATE
receipts/roundD3-codex.md:1020: - Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
receipts/roundD3-codex.md:1021:diff --git a/docs/DECISION_REGISTER.md b/docs/DECISION_REGISTER.md
receipts/roundD3-codex.md:1022:new file mode 100644
receipts/roundD3-codex.md:1023:index 0000000..5346c92
receipts/roundD3-codex.md:1024:--- /dev/null
receipts/roundD3-codex.md:1025:+++ b/docs/DECISION_REGISTER.md
receipts/roundD3-codex.md:1026:@@ -0,0 +1,11 @@
receipts/roundD3-codex.md:1027:+# DECISION REGISTER — Restoration World
receipts/roundD3-codex.md:1028:+
receipts/roundD3-codex.md:1029:+Founder-intent conflicts and how each was handled (BRIEF stop condition 5). A conflict stops only the affected unit.
receipts/roundD3-codex.md:1030:+
receipts/roundD3-codex.md:1031:+## DR-001 — Onboarding module count: 21 vs 24
receipts/roundD3-codex.md:1032:+- Source A: Linear "Project $3B Spec 03", section 9.5, Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING".
receipts/roundD3-codex.md:1033:+- Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
receipts/roundD3-codex.md:1034:+- Source order: Spec 03 says the Founder Master wins on conflict. Because the Founder Master figure is unverified, there is no verified conflict to apply.
receipts/roundD3-codex.md:1035:+- Founder answer (grill, recorded in GOVERNANCE.md): build to 21 per Spec 03.
receipts/roundD3-codex.md:1036:+- Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21).
receipts/roundD3-codex.md:1037:+- Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
receipts/roundD3-codex.md:1038:diff --git a/docs/GAME_SYSTEMS_CONTRACT.md b/docs/GAME_SYSTEMS_CONTRACT.md
receipts/roundD3-codex.md:1039:new file mode 100644
receipts/roundD3-codex.md:1040:index 0000000..95bd6ae
receipts/roundD3-codex.md:1041:--- /dev/null
receipts/roundD3-codex.md:1042:+++ b/docs/GAME_SYSTEMS_CONTRACT.md
receipts/roundD3-codex.md:1043:@@ -0,0 +1,32 @@
receipts/roundD3-codex.md:1044:+# GAME SYSTEMS CONTRACT (design v0.1, draft for review)
receipts/roundD3-codex.md:1045:+
receipts/roundD3-codex.md:1046:+Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
receipts/roundD3-codex.md:1047:+
receipts/roundD3-codex.md:1048:+## Command and event model
receipts/roundD3-codex.md:1049:+- Client sends a command: { id, type, actor, payload, expectedRevision }.
receipts/roundD3-codex.md:1050:+- Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
receipts/roundD3-codex.md:1051:+- Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
receipts/roundD3-codex.md:1052:+- The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
receipts/roundD3-codex.md:1053:+
receipts/roundD3-codex.md:1054:+## Rule families (service-owned)
receipts/roundD3-codex.md:1055:+- Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
receipts/roundD3-codex.md:1056:+- Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
receipts/roundD3-codex.md:1057:+- Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
receipts/roundD3-codex.md:1058:+- Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
receipts/roundD3-codex.md:1059:+- Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
receipts/roundD3-codex.md:1060:+- Mastery: a mastered scenario gives no repeat major points (RUL-17).
receipts/roundD3-codex.md:1061:+- Documentation: poor documentation lowers claim quality (RUL-11).
receipts/roundD3-codex.md:1062:+
receipts/roundD3-codex.md:1063:+## Read models
receipts/roundD3-codex.md:1064:+- Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
receipts/roundD3-codex.md:1065:+- Every value carries provenance; simulated values carry the label "simulation".
receipts/roundD3-codex.md:1066:+
receipts/roundD3-codex.md:1067:+## Schema
receipts/roundD3-codex.md:1068:+- One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
receipts/roundD3-codex.md:1069:+
receipts/roundD3-codex.md:1070:+## Debug and privilege (BRIEF playtest harness)
receipts/roundD3-codex.md:1071:+- DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
receipts/roundD3-codex.md:1072:+- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
receipts/roundD3-codex.md:1073:+
receipts/roundD3-codex.md:1074:+## Determinism
receipts/roundD3-codex.md:1075:+- Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
receipts/roundD3-codex.md:1076:diff --git a/docs/GOVERNANCE.md b/docs/GOVERNANCE.md
receipts/roundD3-codex.md:1077:index 32aa583..6d59fca 100644
receipts/roundD3-codex.md:1078:--- a/docs/GOVERNANCE.md
receipts/roundD3-codex.md:1079:+++ b/docs/GOVERNANCE.md
receipts/roundD3-codex.md:1080:@@ -23,5 +23,6 @@ Fingerprints (SHA-256, recorded 9 October):
receipts/roundD3-codex.md:1081: - Enforcer review: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (reviewer provider cyber-content block). Recorded as unavailable, NOT cleared.
receipts/roundD3-codex.md:1082: - After round 9 fixed: redirect-before-subcommand, dd/cp into protected files, review-runner reviewer swap, receipts/ protected. Proof: 34 tests, RED 20 failures, GREEN pass (receipts/proof-r10.txt).
receipts/roundD3-codex.md:1083: - Phase 2 proceeds local only. Nothing is pushed until the founder confirms branch protection is on.
receipts/roundD3-codex.md:1084:-- Onboarding count: build to 21 per Spec 03 (Founder Master says 24; conflict logged).
receipts/roundD3-codex.md:1085:+- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:1086:+- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
receipts/roundD3-codex.md:1087: - Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
receipts/roundD3-codex.md:1088:diff --git a/docs/LEVEL_MANIFEST.md b/docs/LEVEL_MANIFEST.md
receipts/roundD3-codex.md:1089:index a570b2e..6f7739d 100644
receipts/roundD3-codex.md:1090:--- a/docs/LEVEL_MANIFEST.md
receipts/roundD3-codex.md:1091:+++ b/docs/LEVEL_MANIFEST.md
receipts/roundD3-codex.md:1092:@@ -1,6 +1,12 @@
receipts/roundD3-codex.md:1093:-# LEVEL MANIFEST v0.4 — Restoration World (DRAFT, pending founder ratification)
receipts/roundD3-codex.md:1094:+# LEVEL MANIFEST v0.5 — Restoration World (DRAFT change, pending founder ratification)
receipts/roundD3-codex.md:1095: 
receipts/roundD3-codex.md:1096:-Status: DRAFT. Supersedes v0.3. Not ratified. No level is DONE until the founder ratifies this version (gate G2).
receipts/roundD3-codex.md:1097:+Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
receipts/roundD3-codex.md:1098:+
receipts/roundD3-codex.md:1099:+Change log v0.4 → v0.5:
receipts/roundD3-codex.md:1100:+- Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
receipts/roundD3-codex.md:1101:+- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
receipts/roundD3-codex.md:1102:+- L18: D-onboarding blocker removed.
receipts/roundD3-codex.md:1103:+- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
receipts/roundD3-codex.md:1104: 
receipts/roundD3-codex.md:1105: Founder decisions recorded 9 October that shape this manifest:
receipts/roundD3-codex.md:1106: - Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
receipts/roundD3-codex.md:1107:@@ -12,7 +18,7 @@ Founder decisions recorded 9 October that shape this manifest:
receipts/roundD3-codex.md:1108: Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
receipts/roundD3-codex.md:1109: 
receipts/roundD3-codex.md:1110: Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
receipts/roundD3-codex.md:1111:-- D-onboarding: onboarding count, 24 (founder's stated) vs 21 (Spec 03). Blocks L18, L19.
receipts/roundD3-codex.md:1112:+- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
receipts/roundD3-codex.md:1113: - D-assessors: named professional assessors. Blocks L24.
receipts/roundD3-codex.md:1114: - D-identity: real identity model. Blocks L23, L24.
receipts/roundD3-codex.md:1115: 
receipts/roundD3-codex.md:1116:@@ -151,14 +157,14 @@ Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it shoul
receipts/roundD3-codex.md:1117: - RUL-17 a mastered scenario yields no repeat major points (farming test).
receipts/roundD3-codex.md:1118: 
receipts/roundD3-codex.md:1119: ### L18 — NRPG onboarding modules 1–12
receipts/roundD3-codex.md:1120:-- Prerequisites: L1, L3. BLOCKED by D-onboarding for module numbering.
receipts/roundD3-codex.md:1121:+- Prerequisites: L1, L3.
receipts/roundD3-codex.md:1122: - ACC-18a modules 1–12 completed in order.
receipts/roundD3-codex.md:1123: - ACC-18b each module records a learned state, never demonstrated.
receipts/roundD3-codex.md:1124: - ACC-18c art compliance check on this level's screens (quality-bar points 1–7).
receipts/roundD3-codex.md:1125: 
receipts/roundD3-codex.md:1126:-### L19 — NRPG onboarding modules 13–24, eligibility display
receipts/roundD3-codex.md:1127:-- Prerequisites: L18; L24 (evidence verification). BLOCKED by D-onboarding and transitively by D-assessors and D-identity.
receipts/roundD3-codex.md:1128:-- ACC-19a modules 13–24 completed.
receipts/roundD3-codex.md:1129:+### L19 — NRPG onboarding modules 13–21, eligibility display
receipts/roundD3-codex.md:1130:+- Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
receipts/roundD3-codex.md:1131:+- ACC-19a modules 13–21 completed.
receipts/roundD3-codex.md:1132: - ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
receipts/roundD3-codex.md:1133: - NEG-19 eligibility shown with fewer than all modules fails.
receipts/roundD3-codex.md:1134: - ACC-19c art compliance check on this level's screens.
receipts/roundD3-codex.md:1135:@@ -240,6 +246,7 @@ Every row names a level and a test ID, or is GAP. Partial and GAP rows must be r
receipts/roundD3-codex.md:1136: | 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
receipts/roundD3-codex.md:1137: | 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
receipts/roundD3-codex.md:1138: | 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
receipts/roundD3-codex.md:1139:+| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
receipts/roundD3-codex.md:1140: | 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
receipts/roundD3-codex.md:1141: | 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
receipts/roundD3-codex.md:1142: | 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
receipts/roundD3-codex.md:1143:@@ -266,10 +273,11 @@ Every row names a level and a test ID, or is GAP. Partial and GAP rows must be r
receipts/roundD3-codex.md:1144: 
receipts/roundD3-codex.md:1145: Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
receipts/roundD3-codex.md:1146: 
receipts/roundD3-codex.md:1147:-## Founder ratification (gate G2 — structure only)
receipts/roundD3-codex.md:1148:-- Ratify manifest v0.4 structure, including the transitive prerequisite rule and the explicit L21 list.
receipts/roundD3-codex.md:1149:+## Founder ratification
receipts/roundD3-codex.md:1150:+- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
receipts/roundD3-codex.md:1151:+- Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1–12, L19 = 13–21).
receipts/roundD3-codex.md:1152: - Approve or reject each GAP row listed above (not approved as deferrals).
receipts/roundD3-codex.md:1153: - Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
receipts/roundD3-codex.md:1154: 
receipts/roundD3-codex.md:1155: ## Scoped decisions (not part of ratification)
receipts/roundD3-codex.md:1156:-- D-onboarding, D-assessors, D-identity: see top of this file.
receipts/roundD3-codex.md:1157:+- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
receipts/roundD3-codex.md:1158:diff --git a/docs/PLAN.md b/docs/PLAN.md
receipts/roundD3-codex.md:1159:index f001af2..2b33f4e 100644
receipts/roundD3-codex.md:1160:--- a/docs/PLAN.md
receipts/roundD3-codex.md:1161:+++ b/docs/PLAN.md
receipts/roundD3-codex.md:1162:@@ -1,14 +1,16 @@
receipts/roundD3-codex.md:1163:-# PLAN v1.4 — Restoration World (for round 3 review)
receipts/roundD3-codex.md:1164:+# PLAN v1.5 — Restoration World
receipts/roundD3-codex.md:1165:+
receipts/roundD3-codex.md:1166:+Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
receipts/roundD3-codex.md:1167: 
receipts/roundD3-codex.md:1168: ## Two kinds of gate (consistent with BRIEF)
receipts/roundD3-codex.md:1169: 
receipts/roundD3-codex.md:1170: GLOBAL GATES (block all protected actions and all levels):
receipts/roundD3-codex.md:1171: - G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
receipts/roundD3-codex.md:1172:-- G2 Manifest ratified: founder ratifies the manifest version in use (currently v0.4, pending).
receipts/roundD3-codex.md:1173:+- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
receipts/roundD3-codex.md:1174: - G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
receipts/roundD3-codex.md:1175: 
receipts/roundD3-codex.md:1176: SCOPED DECISIONS (block only the levels that declare them):
receipts/roundD3-codex.md:1177:-- D-onboarding: onboarding count 24 vs 21. Blocks L18 and L19 only.
receipts/roundD3-codex.md:1178:+- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
receipts/roundD3-codex.md:1179: - D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
receipts/roundD3-codex.md:1180: - D-identity: real identity model. Blocks L23 and L24 only.
receipts/roundD3-codex.md:1181: 
receipts/roundD3-codex.md:1182:@@ -52,10 +54,10 @@ Phase 6 — Levels (per manifest order, prerequisites enforced)
receipts/roundD3-codex.md:1183: - Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
receipts/roundD3-codex.md:1184: - Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
receipts/roundD3-codex.md:1185: - Before each level is built: exact checks written and shown to the founder.
receipts/roundD3-codex.md:1186:-- Scoped decisions block only: D-onboarding (L18, L19), D-assessors (L24), D-identity (L23, L24).
receipts/roundD3-codex.md:1187:+- Scoped decisions block only: D-assessors (L24, and L19 through L24), D-identity (L23, L24, and L19 through L24).
receipts/roundD3-codex.md:1188: 
receipts/roundD3-codex.md:1189: Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
receipts/roundD3-codex.md:1190: 
receipts/roundD3-codex.md:1191: Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
receipts/roundD3-codex.md:1192: 
receipts/roundD3-codex.md:1193:-Known open items: onboarding count; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
receipts/roundD3-codex.md:1194:+Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
receipts/roundD3-codex.md:1195:diff --git a/docs/PLAYER_PATHWAY_MAP.md b/docs/PLAYER_PATHWAY_MAP.md
receipts/roundD3-codex.md:1196:new file mode 100644
receipts/roundD3-codex.md:1197:index 0000000..7226b83
receipts/roundD3-codex.md:1198:--- /dev/null
receipts/roundD3-codex.md:1199:+++ b/docs/PLAYER_PATHWAY_MAP.md
receipts/roundD3-codex.md:1200:@@ -0,0 +1,30 @@
receipts/roundD3-codex.md:1201:+# PLAYER PATHWAY MAP (design v0.1, draft for review)
receipts/roundD3-codex.md:1202:+
receipts/roundD3-codex.md:1203:+Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:1204:+
receipts/roundD3-codex.md:1205:+## First session, owner (9.6A, L8 ACC-8)
receipts/roundD3-codex.md:1206:+All seven must complete in one session:
receipts/roundD3-codex.md:1207:+- Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
receipts/roundD3-codex.md:1208:+- No registration wall before the world is visible (RUL-8a). No streak loss, timer or purchase-to-progress in the flow (NEG-8).
receipts/roundD3-codex.md:1209:+
receipts/roundD3-codex.md:1210:+## Owner path
receipts/roundD3-codex.md:1211:+- L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
receipts/roundD3-codex.md:1212:+
receipts/roundD3-codex.md:1213:+## Staff pathways (9.4, 9.5)
receipts/roundD3-codex.md:1214:+- Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
receipts/roundD3-codex.md:1215:+- Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
receipts/roundD3-codex.md:1216:+- Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
receipts/roundD3-codex.md:1217:+- Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
receipts/roundD3-codex.md:1218:+
receipts/roundD3-codex.md:1219:+## Interlocking claim (9.6, L20)
receipts/roundD3-codex.md:1220:+- intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
receipts/roundD3-codex.md:1221:+- A technician error creates a documentation consequence for the administrator (RUL-20).
receipts/roundD3-codex.md:1222:+
receipts/roundD3-codex.md:1223:+## Frictions removed (9.8)
receipts/roundD3-codex.md:1224:+- One identity, cross-device resume (L23, blocked by D-identity).
receipts/roundD3-codex.md:1225:+- Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
receipts/roundD3-codex.md:1226:+
receipts/roundD3-codex.md:1227:+## Not mapped here (GAP or deferred)
receipts/roundD3-codex.md:1228:+- Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
receipts/roundD3-codex.md:1229:+## Open
receipts/roundD3-codex.md:1230:+- Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
receipts/roundD3-codex.md:1231:diff --git a/docs/PROGRESSION_EVIDENCE_MODEL.md b/docs/PROGRESSION_EVIDENCE_MODEL.md
receipts/roundD3-codex.md:1232:new file mode 100644
receipts/roundD3-codex.md:1233:index 0000000..58bcfd3
receipts/roundD3-codex.md:1234:--- /dev/null
receipts/roundD3-codex.md:1235:+++ b/docs/PROGRESSION_EVIDENCE_MODEL.md
receipts/roundD3-codex.md:1236:@@ -0,0 +1,31 @@
receipts/roundD3-codex.md:1237:+# PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)
receipts/roundD3-codex.md:1238:+
receipts/roundD3-codex.md:1239:+Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.
receipts/roundD3-codex.md:1240:+
receipts/roundD3-codex.md:1241:+## Ladder
receipts/roundD3-codex.md:1242:+- LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
receipts/roundD3-codex.md:1243:+- NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
receipts/roundD3-codex.md:1244:+- Simulation can reach SIMULATED and no higher (NEG-24a).
receipts/roundD3-codex.md:1245:+- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
receipts/roundD3-codex.md:1246:+- VERIFIED needs a qualification record or employer sign-off (ACC-24b).
receipts/roundD3-codex.md:1247:+
receipts/roundD3-codex.md:1248:+## Record rules
receipts/roundD3-codex.md:1249:+- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
receipts/roundD3-codex.md:1250:+- Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
receipts/roundD3-codex.md:1251:+- Never use "certified" or "ready for certification" against a person.
receipts/roundD3-codex.md:1252:+
receipts/roundD3-codex.md:1253:+## Four separate progression values (10.2)
receipts/roundD3-codex.md:1254:+- Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
receipts/roundD3-codex.md:1255:+
receipts/roundD3-codex.md:1256:+## Learning weighting (10.3)
receipts/roundD3-codex.md:1257:+- attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
receipts/roundD3-codex.md:1258:+- Mentoring raises a mentee's capability more than attendance alone (RUL-9).
receipts/roundD3-codex.md:1259:+
receipts/roundD3-codex.md:1260:+## NRPG eligibility (L19)
receipts/roundD3-codex.md:1261:+- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (through L24).
receipts/roundD3-codex.md:1262:+
receipts/roundD3-codex.md:1263:+## Anti-engagement-trap rules
receipts/roundD3-codex.md:1264:+- No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
receipts/roundD3-codex.md:1265:+
receipts/roundD3-codex.md:1266:+## Open
receipts/roundD3-codex.md:1267:+- Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
receipts/roundD3-codex.md:1268:diff --git a/docs/RESTORATION_WORLD_BLUEPRINT.md b/docs/RESTORATION_WORLD_BLUEPRINT.md
receipts/roundD3-codex.md:1269:new file mode 100644
receipts/roundD3-codex.md:1270:index 0000000..a9bec41
receipts/roundD3-codex.md:1271:--- /dev/null
receipts/roundD3-codex.md:1272:+++ b/docs/RESTORATION_WORLD_BLUEPRINT.md
receipts/roundD3-codex.md:1273:@@ -0,0 +1,36 @@
receipts/roundD3-codex.md:1274:+# RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)
receipts/roundD3-codex.md:1275:+
receipts/roundD3-codex.md:1276:+Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.4 and LEVEL_MANIFEST v0.5. Nothing here changes either.
receipts/roundD3-codex.md:1277:+
receipts/roundD3-codex.md:1278:+## What it is
receipts/roundD3-codex.md:1279:+- A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
receipts/roundD3-codex.md:1280:+- Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.
receipts/roundD3-codex.md:1281:+
receipts/roundD3-codex.md:1282:+## One world state, many renderers (BRIEF architecture rule)
receipts/roundD3-codex.md:1283:+- Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
receipts/roundD3-codex.md:1284:+- Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
receipts/roundD3-codex.md:1285:+- Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
receipts/roundD3-codex.md:1286:+- Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.
receipts/roundD3-codex.md:1287:+
receipts/roundD3-codex.md:1288:+## Hub and instance (9.14)
receipts/roundD3-codex.md:1289:+- Hub: home base (L1). Always present, shows earned state.
receipts/roundD3-codex.md:1290:+- Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
receipts/roundD3-codex.md:1291:+- District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
receipts/roundD3-codex.md:1292:+
receipts/roundD3-codex.md:1293:+## Four separate values
receipts/roundD3-codex.md:1294:+- Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
receipts/roundD3-codex.md:1295:+- Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
receipts/roundD3-codex.md:1296:+
receipts/roundD3-codex.md:1297:+## Evidence ladder
receipts/roundD3-codex.md:1298:+- LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
receipts/roundD3-codex.md:1299:+- The word "certified" is never used against a person.
receipts/roundD3-codex.md:1300:+
receipts/roundD3-codex.md:1301:+## Region and presentation
receipts/roundD3-codex.md:1302:+- Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
receipts/roundD3-codex.md:1303:+- Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
receipts/roundD3-codex.md:1304:+- Budget: under 150,000 triangles on screen, under 2 GB textures resident.
receipts/roundD3-codex.md:1305:+
receipts/roundD3-codex.md:1306:+## Out of scope (approved deferrals, decision 5)
receipts/roundD3-codex.md:1307:+- External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
receipts/roundD3-codex.md:1308:+## Not yet approved (GAP rows, shown in the manifest crosswalk)
receipts/roundD3-codex.md:1309:+- Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
receipts/roundD3-codex.md:1310:diff --git a/docs/SCENARIO_AUTHORING_SPEC.md b/docs/SCENARIO_AUTHORING_SPEC.md
receipts/roundD3-codex.md:1311:new file mode 100644
receipts/roundD3-codex.md:1312:index 0000000..aca1661
receipts/roundD3-codex.md:1313:--- /dev/null
receipts/roundD3-codex.md:1314:+++ b/docs/SCENARIO_AUTHORING_SPEC.md
receipts/roundD3-codex.md:1315:@@ -0,0 +1,26 @@
receipts/roundD3-codex.md:1316:+# SCENARIO AUTHORING SPEC (design v0.1, draft for review)
receipts/roundD3-codex.md:1317:+
receipts/roundD3-codex.md:1318:+Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).
receipts/roundD3-codex.md:1319:+
receipts/roundD3-codex.md:1320:+## Purpose
receipts/roundD3-codex.md:1321:+- Scenarios are data, not code. The service loads them; the client only renders them.
receipts/roundD3-codex.md:1322:+- L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
receipts/roundD3-codex.md:1323:+
receipts/roundD3-codex.md:1324:+## Scenario shape (fields to be finalised in the shared JSON schema)
receipts/roundD3-codex.md:1325:+- id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
receipts/roundD3-codex.md:1326:+- Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
receipts/roundD3-codex.md:1327:+- Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
receipts/roundD3-codex.md:1328:+
receipts/roundD3-codex.md:1329:+## Tiers (9.10)
receipts/roundD3-codex.md:1330:+- Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
receipts/roundD3-codex.md:1331:+
receipts/roundD3-codex.md:1332:+## Validation
receipts/roundD3-codex.md:1333:+- Schema validation on load; failing scenarios are refused with a reason.
receipts/roundD3-codex.md:1334:+- Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
receipts/roundD3-codex.md:1335:+- Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
receipts/roundD3-codex.md:1336:+
receipts/roundD3-codex.md:1337:+## Parity
receipts/roundD3-codex.md:1338:+- Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state and replay. A separate command-sequence parity test sends the same commands, including stale-revision ones, to both and compares the accept/reject responses, because replaying accepted events alone cannot show conflict rejection.
receipts/roundD3-codex.md:1339:+
receipts/roundD3-codex.md:1340:+## Open
receipts/roundD3-codex.md:1341:+- Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.
receipts/roundD3-codex.md:1342:
receipts/roundD3-codex.md:1343:exec
receipts/roundD3-codex.md:1344:"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command "rg -n -- '24|13[-–]24|D-onboarding|ratif|PRF-22|D-assessors|D-identity' docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md" in C:\Users\Disaster Recovery 4\restoration-world-r0
receipts/roundD3-codex.md:1345: succeeded in 178ms:
receipts/roundD3-codex.md:1346:docs/PROGRESSION_EVIDENCE_MODEL.md:8:- Simulation can reach SIMULATED and no higher (NEG-24a).
receipts/roundD3-codex.md:1347:docs/PROGRESSION_EVIDENCE_MODEL.md:9:- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
receipts/roundD3-codex.md:1348:docs/PROGRESSION_EVIDENCE_MODEL.md:10:- VERIFIED needs a qualification record or employer sign-off (ACC-24b).
receipts/roundD3-codex.md:1349:docs/PROGRESSION_EVIDENCE_MODEL.md:13:- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
receipts/roundD3-codex.md:1350:docs/PROGRESSION_EVIDENCE_MODEL.md:25:- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (through L24).
receipts/roundD3-codex.md:1351:docs/PROGRESSION_EVIDENCE_MODEL.md:31:- Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
receipts/roundD3-codex.md:1352:docs/PLAYER_PATHWAY_MAP.md:24:- One identity, cross-device resume (L23, blocked by D-identity).
receipts/roundD3-codex.md:1353:docs/PLAYER_PATHWAY_MAP.md:30:- Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
receipts/roundD3-codex.md:1354:docs/GOVERNANCE.md:18:- docs/governance/charter.md: F131F59B954A9617DB80FD84B5F589C41F24C9B47AA08B60474D1EA0C34DF5A6
receipts/roundD3-codex.md:1355:docs/GOVERNANCE.md:26:- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:1356:docs/GOVERNANCE.md:27:- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
receipts/roundD3-codex.md:1357:docs/GOVERNANCE.md:28:- Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
receipts/roundD3-codex.md:1358:docs/PLAN.md:9:- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
receipts/roundD3-codex.md:1359:docs/PLAN.md:13:- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
receipts/roundD3-codex.md:1360:docs/PLAN.md:14:- D-assessors: named professional assessors. Blocks L24 and any evidence step that needs a sign-off.
receipts/roundD3-codex.md:1361:docs/PLAN.md:15:- D-identity: real identity model. Blocks L23 and L24 only.
receipts/roundD3-codex.md:1362:docs/PLAN.md:28:- Founder ratifies manifest (G2).
receipts/roundD3-codex.md:1363:docs/PLAN.md:54:- Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
receipts/roundD3-codex.md:1364:docs/PLAN.md:57:- Scoped decisions block only: D-assessors (L24, and L19 through L24), D-identity (L23, L24, and L19 through L24).
receipts/roundD3-codex.md:1365:docs/PLAN.md:63:Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
receipts/roundD3-codex.md:1366:docs/BRIEF.md:15:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
receipts/roundD3-codex.md:1367:docs/BRIEF.md:26:9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
receipts/roundD3-codex.md:1368:docs/BRIEF.md:29:12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
receipts/roundD3-codex.md:1369:docs/BRIEF.md:35:- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
receipts/roundD3-codex.md:1370:docs/BRIEF.md:82:3. Identity: levels 23–24 wait for the identity ruling.
receipts/roundD3-codex.md:1371:docs/DECISION_REGISTER.md:5:## DR-001 — Onboarding module count: 21 vs 24
receipts/roundD3-codex.md:1372:docs/DECISION_REGISTER.md:7:- Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
receipts/roundD3-codex.md:1373:docs/DECISION_REGISTER.md:11:- Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
receipts/roundD3-codex.md:1374:docs/LEVEL_MANIFEST.md:1:# LEVEL MANIFEST v0.5 — Restoration World (DRAFT change, pending founder ratification)
receipts/roundD3-codex.md:1375:docs/LEVEL_MANIFEST.md:3:Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification before L18 or L19 can be DONE.
receipts/roundD3-codex.md:1376:docs/LEVEL_MANIFEST.md:7:- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
receipts/roundD3-codex.md:1377:docs/LEVEL_MANIFEST.md:8:- L18: D-onboarding blocker removed.
receipts/roundD3-codex.md:1378:docs/LEVEL_MANIFEST.md:9:- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
receipts/roundD3-codex.md:1379:docs/LEVEL_MANIFEST.md:20:Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
receipts/roundD3-codex.md:1380:docs/LEVEL_MANIFEST.md:21:- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
receipts/roundD3-codex.md:1381:docs/LEVEL_MANIFEST.md:22:- D-assessors: named professional assessors. Blocks L24.
receipts/roundD3-codex.md:1382:docs/LEVEL_MANIFEST.md:23:- D-identity: real identity model. Blocks L23, L24.
receipts/roundD3-codex.md:1383:docs/LEVEL_MANIFEST.md:166:- Prerequisites: L18; L24 (evidence verification). BLOCKED transitively by D-assessors and D-identity (through L24).
receipts/roundD3-codex.md:1384:docs/LEVEL_MANIFEST.md:183:- Prerequisites (explicit list): L1–L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
receipts/roundD3-codex.md:1385:docs/LEVEL_MANIFEST.md:189:- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
receipts/roundD3-codex.md:1386:docs/LEVEL_MANIFEST.md:193:## TIER D — Blocked (L23–L24)
receipts/roundD3-codex.md:1387:docs/LEVEL_MANIFEST.md:196:- Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
receipts/roundD3-codex.md:1388:docs/LEVEL_MANIFEST.md:202:### L24 — Learning and community records
receipts/roundD3-codex.md:1389:docs/LEVEL_MANIFEST.md:203:- Prerequisites: L23; D-assessors (BLOCKED).
receipts/roundD3-codex.md:1390:docs/LEVEL_MANIFEST.md:204:- ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
receipts/roundD3-codex.md:1391:docs/LEVEL_MANIFEST.md:205:- ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
receipts/roundD3-codex.md:1392:docs/LEVEL_MANIFEST.md:206:- NEG-24a simulated activity alone cannot reach DEMONSTRATED.
receipts/roundD3-codex.md:1393:docs/LEVEL_MANIFEST.md:207:- NEG-24b an expired record shows as expired, never as current.
receipts/roundD3-codex.md:1394:docs/LEVEL_MANIFEST.md:208:- NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
receipts/roundD3-codex.md:1395:docs/LEVEL_MANIFEST.md:209:- ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
receipts/roundD3-codex.md:1396:docs/LEVEL_MANIFEST.md:215:Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
receipts/roundD3-codex.md:1397:docs/LEVEL_MANIFEST.md:249:| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
receipts/roundD3-codex.md:1398:docs/LEVEL_MANIFEST.md:262:| 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
receipts/roundD3-codex.md:1399:docs/LEVEL_MANIFEST.md:271:| 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
receipts/roundD3-codex.md:1400:docs/LEVEL_MANIFEST.md:274:Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
receipts/roundD3-codex.md:1401:docs/LEVEL_MANIFEST.md:276:## Founder ratification
receipts/roundD3-codex.md:1402:docs/LEVEL_MANIFEST.md:277:- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
receipts/roundD3-codex.md:1403:docs/LEVEL_MANIFEST.md:278:- Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1–12, L19 = 13–21).
receipts/roundD3-codex.md:1404:docs/LEVEL_MANIFEST.md:280:- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
receipts/roundD3-codex.md:1405:docs/LEVEL_MANIFEST.md:282:## Scoped decisions (not part of ratification)
receipts/roundD3-codex.md:1406:docs/LEVEL_MANIFEST.md:283:- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.
receipts/roundD3-codex.md:1407:
receipts/roundD3-codex.md:1408:codex
receipts/roundD3-codex.md:1409:The manifest diff preserves the other level definitions, test IDs, prerequisite edges and existing crosswalk rows. I found conflicting gate language, plus ambiguities in the blocker summary and evidence crosswalk; I’m checking their severity for the final findings.
receipts/roundD3-codex.md:1410:codex
receipts/roundD3-codex.md:1411:1. **BLOCKING — docs/GOVERNANCE.md:25,27; docs/PLAN.md:7–9,32.** Governance says Phase 2 proceeds locally while G1 remains uncleared and the v0.5 G2 ratification is pending. PLAN explicitly requires G1 and G2 before Phase 2. Reconcile this authorization with the gate requirements.
receipts/roundD3-codex.md:1412:
receipts/roundD3-codex.md:1413:2. **NOTE — docs/LEVEL_MANIFEST.md:3; docs/BRIEF.md:15; docs/PLAN.md:7–9.** The v0.4-to-v0.5 diff replaces the explicit all-level ratification requirement with wording mentioning L18/L19. The brief and plan retain global G2. Restate the global requirement so the onboarding amendment cannot be interpreted as narrowing it.
receipts/roundD3-codex.md:1414:
receipts/roundD3-codex.md:1415:3. **NOTE — docs/PLAN.md:15,57; docs/LEVEL_MANIFEST.md:166,183,203.** “L23 and L24 only” omits L19’s inherited identity blocker, while “L19 through L24” can be mistaken for an inclusive range. State the affected sets explicitly: assessors block L19/L24; identity blocks L19/L23/L24. L20–L22 inherit neither decision.
receipts/roundD3-codex.md:1416:
receipts/roundD3-codex.md:1417:4. **NOTE — docs/LEVEL_MANIFEST.md:262.** The professional-evidence crosswalk says “covered once D-assessors resolved,” but L24 also requires identity resolution through L23. Its test list also omits ACC-24b, which checks VERIFIED evidence. Include both blockers and ACC-24b.
receipts/roundD3-codex.md:1418:
receipts/roundD3-codex.md:1419:5. **NOTE — docs/LEVEL_MANIFEST.md:189,280.** PRF-22 remains correctly marked as awaiting founder confirmation. However, it defines a stall without specifying an allowable stall count or duration in the pass condition. Clarify that acceptance criterion during confirmation.
receipts/roundD3-codex.md:1420:
receipts/roundD3-codex.md:1421:6. **NOTE — docs/LEVEL_MANIFEST.md:7–9,159–169,249,278; docs/DECISION_REGISTER.md:5–11.** The active onboarding definitions consistently use 21 modules; D-onboarding no longer blocks. Remaining 24/13–24 references describe the unverified conflict or historical change. Ratification remains explicitly pending. Comparison with v0.4 confirms no unrelated level definitions, test IDs, prerequisite edges or existing crosswalk rows changed. The design documents retain service authority and prohibit simulation alone from granting DEMONSTRATED or VERIFIED status.
receipts/roundD3-codex.md:1422:
receipts/roundD3-codex.md:1423:VERDICT: BLOCKED
receipts/roundD3-codex.md:1424:tokens used
receipts/roundD3-codex.md:1425:55,357
receipts/roundD3-codex.md:1426:1. **BLOCKING — docs/GOVERNANCE.md:25,27; docs/PLAN.md:7–9,32.** Governance says Phase 2 proceeds locally while G1 remains uncleared and the v0.5 G2 ratification is pending. PLAN explicitly requires G1 and G2 before Phase 2. Reconcile this authorization with the gate requirements.
receipts/roundD3-codex.md:1427:
receipts/roundD3-codex.md:1428:2. **NOTE — docs/LEVEL_MANIFEST.md:3; docs/BRIEF.md:15; docs/PLAN.md:7–9.** The v0.4-to-v0.5 diff replaces the explicit all-level ratification requirement with wording mentioning L18/L19. The brief and plan retain global G2. Restate the global requirement so the onboarding amendment cannot be interpreted as narrowing it.
receipts/roundD3-codex.md:1429:
receipts/roundD3-codex.md:1430:3. **NOTE — docs/PLAN.md:15,57; docs/LEVEL_MANIFEST.md:166,183,203.** “L23 and L24 only” omits L19’s inherited identity blocker, while “L19 through L24” can be mistaken for an inclusive range. State the affected sets explicitly: assessors block L19/L24; identity blocks L19/L23/L24. L20–L22 inherit neither decision.
receipts/roundD3-codex.md:1431:
receipts/roundD3-codex.md:1432:4. **NOTE — docs/LEVEL_MANIFEST.md:262.** The professional-evidence crosswalk says “covered once D-assessors resolved,” but L24 also requires identity resolution through L23. Its test list also omits ACC-24b, which checks VERIFIED evidence. Include both blockers and ACC-24b.
receipts/roundD3-codex.md:1433:
receipts/roundD3-codex.md:1434:5. **NOTE — docs/LEVEL_MANIFEST.md:189,280.** PRF-22 remains correctly marked as awaiting founder confirmation. However, it defines a stall without specifying an allowable stall count or duration in the pass condition. Clarify that acceptance criterion during confirmation.
receipts/roundD3-codex.md:1435:
receipts/roundD3-codex.md:1436:6. **NOTE — docs/LEVEL_MANIFEST.md:7–9,159–169,249,278; docs/DECISION_REGISTER.md:5–11.** The active onboarding definitions consistently use 21 modules; D-onboarding no longer blocks. Remaining 24/13–24 references describe the unverified conflict or historical change. Ratification remains explicitly pending. Comparison with v0.4 confirms no unrelated level definitions, test IDs, prerequisite edges or existing crosswalk rows changed. The design documents retain service authority and prohibit simulation alone from granting DEMONSTRATED or VERIFIED status.
receipts/roundD3-codex.md:1437:
receipts/roundD3-codex.md:1438:VERDICT: BLOCKED
receipts/roundD3-codex.md:1439:
receipts/roundD3-codex.md:1440:REVIEWED-HEAD: 0d52da1c38e0efb9f792a4399f63d747734c6a65

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg -n "''^" docs/BRIEF.md docs/PLAN.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 274ms:
docs/DECISION_REGISTER.md:1:# DECISION REGISTER — Restoration World
docs/DECISION_REGISTER.md:2:
docs/DECISION_REGISTER.md:3:Founder-intent conflicts and how each was handled (BRIEF stop condition 5). A conflict stops only the affected unit.
docs/DECISION_REGISTER.md:4:
docs/DECISION_REGISTER.md:5:## DR-001 — Onboarding module count: 21 vs 24
docs/DECISION_REGISTER.md:6:- Source A: Linear "Project $3B Spec 03", section 9.5, Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING".
docs/DECISION_REGISTER.md:7:- Source B: founder stated 24, attributed to the Founder Master Intent v1.2. Not verified against the Founder Master document in this repo.
docs/DECISION_REGISTER.md:8:- Source order: Spec 03 says the Founder Master wins on conflict. Because the Founder Master figure is unverified, there is no verified conflict to apply.
docs/DECISION_REGISTER.md:9:- Founder answer (grill, recorded in GOVERNANCE.md): build to 21 per Spec 03.
docs/DECISION_REGISTER.md:10:- Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21).
docs/DECISION_REGISTER.md:11:- Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
docs/GOVERNANCE.md:1:# GOVERNANCE v1.1 — status and design (9 October)
docs/GOVERNANCE.md:2:
docs/GOVERNANCE.md:3:Design (decided):
docs/GOVERNANCE.md:4:- Canonical copies live in this repo under docs/governance/, each with a SHA-256 fingerprint recorded here.
docs/GOVERNANCE.md:5:- Desktop copies are mirrors. Every run compares fingerprints. A mismatch stops the run.
docs/GOVERNANCE.md:6:- Only the founder approves a rule change. The agent may propose a change; it may not apply one.
docs/GOVERNANCE.md:7:- Every protected action needs a receipt naming the exact rule fingerprints it passed under.
docs/GOVERNANCE.md:8:
docs/GOVERNANCE.md:9:Status of each gate:
docs/GOVERNANCE.md:10:- Self-improvement charter: ADOPTED with the sandbox swapped for a local folder on the desktop. Canonical copy to be written to docs/governance/charter.md.
docs/GOVERNANCE.md:11:- Enforcer: PROVISIONAL. Enforcer-v1 brief sits in the Pi-Dev-Ops repo (docs/rules/PRODUCTION-RULES.md and docs/briefs/enforcer-v1.md per memory). Must be read, then adapted to this repo before it counts. Until adopted, no push, deploy, merge or publish runs.
docs/GOVERNANCE.md:12:- Standing loop: PROVISIONAL. Existing doctrine plus the blocked-level rule. Canonical copy to be written to docs/governance/standing-loop.md after founder confirms.
docs/GOVERNANCE.md:13:- Desktop status (checked): autonomy-ladder and proof-discipline found under .claude\skills. Named skills enforcer, self-improvement-charter and standing-loop not found at expected paths; enforcement-loop not at its expected path.
docs/GOVERNANCE.md:14:
docs/GOVERNANCE.md:15:Gate for this repo right now: no protected action runs until the enforcer is adopted and fingerprinted. Local, reversible steps only until then.
docs/GOVERNANCE.md:16:
docs/GOVERNANCE.md:17:Fingerprints (SHA-256, recorded 9 October):
docs/GOVERNANCE.md:18:- docs/governance/charter.md: F131F59B954A9617DB80FD84B5F589C41F24C9B47AA08B60474D1EA0C34DF5A6
docs/GOVERNANCE.md:19:
docs/GOVERNANCE.md:20:
docs/GOVERNANCE.md:21:## Grill decisions and enforcer status
docs/GOVERNANCE.md:22:- Hard boundary for pushing to staging: GitHub branch protection on Restoration-World, no push credentials for the agent, merges founder-only. The local enforcer is a speed bump, not the lock.
docs/GOVERNANCE.md:23:- Enforcer review: rounds 0-8 BLOCKED and fixed. Round 9 returned NO VERDICT (reviewer provider cyber-content block). Recorded as unavailable, NOT cleared.
docs/GOVERNANCE.md:24:- After round 9 fixed: redirect-before-subcommand, dd/cp into protected files, review-runner reviewer swap, receipts/ protected. Proof: 34 tests, RED 20 failures, GREEN pass (receipts/proof-r10.txt).
docs/GOVERNANCE.md:25:- Phase 2 proceeds local only. Nothing is pushed until the founder confirms branch protection is on. This is the recorded exception to PLAN Phase 2's G1/G2 requirement; it covers local Phase 2 steps only (see PLAN.md Phase 2).
docs/GOVERNANCE.md:26:- Onboarding count: build to 21 per Spec 03 (Founder Master says 24, unverified; conflict logged as DR-001 in DECISION_REGISTER.md). Applied in LEVEL_MANIFEST v0.5.
docs/GOVERNANCE.md:27:- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
docs/GOVERNANCE.md:28:- Identity: test identity only for the build. L23-L24 stay blocked. Assessors: two independent CARSI instructors, not yet named; blocks L24.
docs/PLAN.md:1:# PLAN v1.5 — Restoration World
docs/PLAN.md:2:
docs/PLAN.md:3:Change from v1.4: G2 status and scoped decisions updated for LEVEL_MANIFEST v0.5 (onboarding = 21). Nothing else changed.
docs/PLAN.md:4:
docs/PLAN.md:5:## Two kinds of gate (consistent with BRIEF)
docs/PLAN.md:6:
docs/PLAN.md:7:GLOBAL GATES (block all protected actions and all levels):
docs/PLAN.md:8:- G1 Governance: enforcer adapted, fingerprinted and in docs/governance/. Standing loop confirmed. Charter adopted.
docs/PLAN.md:9:- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
docs/PLAN.md:10:- G3 Approved deferrals: every GAP row in the manifest crosswalk is either tested or founder-approved as deferred.
docs/PLAN.md:11:
docs/PLAN.md:12:SCOPED DECISIONS (block only the levels that declare them):
docs/PLAN.md:13:- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
docs/PLAN.md:14:- D-assessors: named professional assessors. Blocks L24 directly, L19 through its L24 prerequisite, and any evidence step that needs a sign-off.
docs/PLAN.md:15:- D-identity: real identity model. Blocks L23 and L24 directly, and L19 through its L24 prerequisite.
docs/PLAN.md:16:- No other level (including L20, L21, L22) inherits either decision.
docs/PLAN.md:17:
docs/PLAN.md:18:Local, reversible work (allowed now, before any gate): writing docs, reading files, local analysis.
docs/PLAN.md:19:
docs/PLAN.md:20:## Phases
docs/PLAN.md:21:
docs/PLAN.md:22:Phase 0 — Local preparation (allowed now)
docs/PLAN.md:23:- Maintain docs/: BRIEF, PLAN, LEVEL_MANIFEST, GOVERNANCE.
docs/PLAN.md:24:- Read the enforcer-v1 brief from Pi-Dev-Ops and write a proposed adaptation for founder review. Read only; no changes to the Pi-Dev-Ops repo.
docs/PLAN.md:25:- Write canonical governance copies to docs/governance/ with fingerprints. No protected action.
docs/PLAN.md:26:
docs/PLAN.md:27:Phase 1 — Global gates (G1, G2, G3)
docs/PLAN.md:28:- Founder approves enforcer and standing-loop versions (G1).
docs/PLAN.md:29:- Founder ratifies manifest (G2).
docs/PLAN.md:30:- Founder approves or rejects each deferral (G3).
docs/PLAN.md:31:- Protected actions remain blocked until all three are closed.
docs/PLAN.md:32:
docs/PLAN.md:33:Phase 2 — Repository and toolchain (requires G1 and G2)
docs/PLAN.md:34:- Recorded founder exception (grill decision, GOVERNANCE.md): the LOCAL part of Phase 2 proceeds before G1 and G2 close — toolchain installs on this machine and the local repo restoration-world-r0. The REMOTE part (protecting main on GitHub, cloning from or pushing to CleanExpo/Restoration-World) still requires G1, G2 and founder-confirmed branch protection with no agent push credentials (UNI-2945). This exception covers Phase 2 only.
docs/PLAN.md:35:- Repo CleanExpo/Restoration-World exists (private, created 9 October). Protect main: PR required, review workflow required, no force push, no auto-merge.
docs/PLAN.md:36:- Clone to D:\RestorationWorld. Install Godot 4.7, Blender, FFmpeg via winget, with exact package IDs found by search. Install @gltf-transform/cli via npm. Add gdUnit4.
docs/PLAN.md:37:- Pin versions in receipts/toolchain.md.
docs/PLAN.md:38:- Hardware check in receipts/hardware.md. Forward+ first; Direct3D 12 fallback if Vulkan fails.
docs/PLAN.md:39:
docs/PLAN.md:40:Phase 3 — Design and contracts (requires G2)
docs/PLAN.md:41:- Five design documents under docs/, named in the plan: RESTORATION_WORLD_BLUEPRINT.md, PLAYER_PATHWAY_MAP.md, GAME_SYSTEMS_CONTRACT.md, PROGRESSION_EVIDENCE_MODEL.md, SCENARIO_AUTHORING_SPEC.md. Each cites the Spec 03 section it implements.
docs/PLAN.md:42:- Reconcile with scenario.ts (codex/uni-2774-world-playtest). Parity test across reducer and service.
docs/PLAN.md:43:- Shared JSON schema; generated GDScript types.
docs/PLAN.md:44:
docs/PLAN.md:45:Phase 4 — Harness before any level (requires G2)
docs/PLAN.md:46:- DebugConsole with export scan and exported-client smoke test; negative tests for privileged controls.
docs/PLAN.md:47:- Isolated test service for fixtures; server-side checks for normal commands.
docs/PLAN.md:48:- Run files end with a completion record; runner rejects mismatched counts or missing checkpoints.
docs/PLAN.md:49:- Separate live performance benchmark with stall threshold stated in advance.
docs/PLAN.md:50:
docs/PLAN.md:51:Phase 5 — Foundation assets (requires G2)
docs/PLAN.md:52:- Modular room kit, shared environment, HUD theme, core equipment. Built before L1.
docs/PLAN.md:53:- Poly Haven (CC0) textures; included free inference only; Blender cleanup; gltf-transform.
docs/PLAN.md:54:
docs/PLAN.md:55:Phase 6 — Levels (per manifest order, prerequisites enforced)
docs/PLAN.md:56:- Tier A L1–L8, Tier B L9–L20, Tier C L21–L22, Tier D L23–L24.
docs/PLAN.md:57:- Each level declares prerequisites. A BLOCKED prerequisite marks dependents BLOCKED with the reason.
docs/PLAN.md:58:- Before each level is built: exact checks written and shown to the founder.
docs/PLAN.md:59:- Scoped decisions block only these levels: D-assessors → L19 and L24; D-identity → L19, L23 and L24.
docs/PLAN.md:60:
docs/PLAN.md:61:Stop conditions: money, credentials, identity, production release, founder-intent conflicts, blocking review finding not cleared in three rounds, governance not in place.
docs/PLAN.md:62:
docs/PLAN.md:63:Release to Paying Clients is excluded. It needs a separate founder action after staging playtest.
docs/PLAN.md:64:
docs/PLAN.md:65:Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
docs/BRIEF.md:1:# RESTORATION WORLD — BRIEF v1.4 (Godot 4.7 client, staged build)
docs/BRIEF.md:2:
docs/BRIEF.md:3:Change from v1.3: decision 12 (onboarding count) updated to 21 and applied in LEVEL_MANIFEST v0.5; open list updated. Nothing else changed.
docs/BRIEF.md:4:
docs/BRIEF.md:5:## AUTHORITY
docs/BRIEF.md:6:- Authorised: every step PLAN allows, done by the agent on this machine (installs, branches, draft PRs, running, filming, reading frames). The founder does not run commands or edit files.
docs/BRIEF.md:7:- Source order, highest first:
docs/BRIEF.md:8:  1. Legal, safety and security rules (any source).
docs/BRIEF.md:9:  2. Founder Master Intent v1.2 (Google Drive).
docs/BRIEF.md:10:  3. Linear "Project $3B Spec 03".
docs/BRIEF.md:11:  4. Spec 06.
docs/BRIEF.md:12:  5. Linear UNI-2774.
docs/BRIEF.md:13:  6. This brief and LEVEL_MANIFEST.md.
docs/BRIEF.md:14:- A conflict stops only the affected unit and is written to DECISION_REGISTER.md. Independent units continue.
docs/BRIEF.md:15:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md:16:
docs/BRIEF.md:17:## FOUNDER DECISIONS RECORDED (9 October)
docs/BRIEF.md:18:1. Blocking model: split. Global gates stop everything; scoped deferrals stop only dependent levels. Legal, safety and security rules rank highest.
docs/BRIEF.md:19:2. Governance: canonical copies in this repo under docs/governance/, fingerprinted. Desktop copies are mirrors and must match or the run stops. Only the founder approves rule changes.
docs/BRIEF.md:20:3. Governance replacements: self-improvement charter adopted with the sandbox swapped for a local folder; enforcer-v1 brief to be read and adapted from Pi-Dev-Ops (provisional); standing-loop doctrine with the blocked-level rule added (provisional).
docs/BRIEF.md:21:4. Level manifest: levels 1–22 structure approved; exact checks written before each level is built.
docs/BRIEF.md:22:5. Spec 03 gaps: temporary worker, non-game dashboard, engagement-trap rules and unsafe-shortcut limits go into tier B. External provider, creator, scenario publishing and XR are deferred with founder approval (decision 5).
docs/BRIEF.md:23:6. Professional evidence: simulation never reaches DEMONSTRATED or VERIFIED on its own. DEMONSTRATED needs a named practical assessor's sign-off. VERIFIED needs a qualification record or employer sign-off. All evidence expires and can be revoked. Assessors are not yet named.
docs/BRIEF.md:24:7. Engine: Godot 4.7.
docs/BRIEF.md:25:8. Build order: ahead of the Founder Master's order, playable slice only, fictional data.
docs/BRIEF.md:26:9. Identity: one local test identity. Real identity model not decided; levels 23–24 blocked.
docs/BRIEF.md:27:10. First player: owner first. Technician claim kept only as level 2 as the loop proof; the rest of the technician pathway belongs to CARSI.
docs/BRIEF.md:28:11. Scope: this game covers Business Coaching, the Staff pathways and NRPG onboarding.
docs/BRIEF.md:29:12. Onboarding count: build to 21, per Spec 03 section 9.5 (founder answer recorded in GOVERNANCE.md). The founder's earlier figure of 24 (Founder Master) is unverified; logged as DR-001 in DECISION_REGISTER.md. Applied in LEVEL_MANIFEST v0.5.
docs/BRIEF.md:30:13. Asset generation: included free inference only, with no overage. Metered or rented compute banned. Each asset logged with source and licence.
docs/BRIEF.md:31:
docs/BRIEF.md:32:## OPEN (blocking)
docs/BRIEF.md:33:- Assessor names for DEMONSTRATED and VERIFIED sign-off (decision 6).
docs/BRIEF.md:34:- Governance files: enforcer-v1 brief to be read and adapted; standing-loop doctrine to be confirmed.
docs/BRIEF.md:35:- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
docs/BRIEF.md:36:
docs/BRIEF.md:37:## ROUND 0 / ROUND 1 / ROUND 2 — CROSS-VENDOR REVIEW GATE
docs/BRIEF.md:38:- Review files: docs/BRIEF.md, docs/PLAN.md, docs/LEVEL_MANIFEST.md, docs/GOVERNANCE.md.
docs/BRIEF.md:39:- Run: `codex exec` with stdin closed. Output to receipts/roundN-codex.md.
docs/BRIEF.md:40:- Blocking findings halt the next phase. Up to three rounds. Still blocking after three: stop and report.
docs/BRIEF.md:41:- The review gates the next phase only. It does not certify the build.
docs/BRIEF.md:42:
docs/BRIEF.md:43:## ARCHITECTURE RULE
docs/BRIEF.md:44:- ONE WORLD STATE, MANY RENDERERS. Rules live in a headless, deterministic, event-sourced service (TypeScript, Unite-Group apps/web, fictional data, test identity). Godot renders, captures input and sends commands. It never owns a rule.
docs/BRIEF.md:45:- The service reproduces scenario.ts semantics (command, expectedRevision, replay). Parity tested end to end, including revision conflicts and replay.
docs/BRIEF.md:46:- Mission Control's World tab reads the same state.
docs/BRIEF.md:47:- JSON schema defined once; GDScript types generated from it.
docs/BRIEF.md:48:
docs/BRIEF.md:49:## PLAYTEST HARNESS
docs/BRIEF.md:50:- DebugConsole autoload, compiled out of player builds. Verified by an export scan AND a smoke test on the exported client that attempts debug controls; the build fails if any succeed.
docs/BRIEF.md:51:- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
docs/BRIEF.md:52:- Scripted runs end with a completion record listing actions run and assertions run. The runner rejects any run whose counts don't match the file or that lacks required checkpoints.
docs/BRIEF.md:53:- Filming with Movie Maker is record-keeping only. Performance is a separate live wall-clock benchmark: warm-up, fixed duration, identical settings, average plus 1% low frame time, and a stall threshold stated in advance.
docs/BRIEF.md:54:- Material audit is semantic: correct roughness channel, normal orientation, scale and tiling, not just presence of a map.
docs/BRIEF.md:55:
docs/BRIEF.md:56:## LEVELS
docs/BRIEF.md:57:- Defined only in LEVEL_MANIFEST.md. Do not reorder or invent levels outside it.
docs/BRIEF.md:58:- Each level declares prerequisites. A blocked prerequisite marks the level BLOCKED with the reason; dependent levels are BLOCKED too.
docs/BRIEF.md:59:- A level is DONE only when every manifest rule passes. Receipts name both repositories (client and service) and the exact commit of each, the schema, scenario data, asset and settings digests, the acceptance script identity and the exported build identity. Any change to those makes DONE stale until revalidated.
docs/BRIEF.md:60:- Continuation: after each DONE, select the next unblocked level. Never cross a blocked prerequisite.
docs/BRIEF.md:61:
docs/BRIEF.md:62:## EVIDENCE AND LANGUAGE
docs/BRIEF.md:63:- Ladder: LEARNED → REMEMBERED → SIMULATED → DEMONSTRATED → VERIFIED. Simulation cannot reach DEMONSTRATED or VERIFIED alone (decision 6).
docs/BRIEF.md:64:- Never "certified" or "ready for certification" against a person.
docs/BRIEF.md:65:- Simulation values are labelled simulation. Reputation, Business Credits, Capability and Industry Contribution are four separate values. Simulated scores never create professional status.
docs/BRIEF.md:66:- Australian and New Zealand addresses, AUD and local time.
docs/BRIEF.md:67:
docs/BRIEF.md:68:## ASSETS
docs/BRIEF.md:69:- Textures and skies: Poly Haven (CC0), licence recorded per file.
docs/BRIEF.md:70:- Buildings and rooms: modular kit modelled in Blender.
docs/BRIEF.md:71:- Equipment and props: included free inference only, no overage (decision 13). Metered or rented compute banned. Each asset logged with provider terms, output licence and source.
docs/BRIEF.md:72:- Blender headless cleanup; gltf-transform optimisation. Budget: under 150,000 triangles on screen, under 2 GB textures resident.
docs/BRIEF.md:73:
docs/BRIEF.md:74:## RECEIPTS AND REPORTING
docs/BRIEF.md:75:- receipts/<level>/ holds the run recording, checkpoints, completion record, test results, material and performance reports, and the cross-vendor review.
docs/BRIEF.md:76:- One draft PR per tier with receipts linked. Never marked ready. Never auto-merged.
docs/BRIEF.md:77:- After each level: update docs/RECEIPTS.md and docs/HANDOFF.md.
docs/BRIEF.md:78:
docs/BRIEF.md:79:## STOP CONDITIONS
docs/BRIEF.md:80:1. Money: any purchase, rented compute, credits beyond plan balance, paid asset or plugin.
docs/BRIEF.md:81:2. Credentials: any sign-in the agent doesn't already hold.
docs/BRIEF.md:82:3. Identity: levels 23–24 wait for the identity ruling.
docs/BRIEF.md:83:4. Production: nothing published, promoted, merged or sent to players. Staging sign-off does not authorise the Paying Clients release; that is a separate founder action.
docs/BRIEF.md:84:5. Founder intent: a conflict goes to DECISION_REGISTER.md; the affected unit stops.
docs/BRIEF.md:85:6. A blocking review finding not cleared in three rounds.
docs/BRIEF.md:86:7. Governance not in place (see GOVERNANCE.md): no protected action runs.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg -n "''^" docs/LEVEL_MANIFEST.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 124ms:
1:# LEVEL MANIFEST v0.5 — Restoration World (DRAFT change, pending founder ratification)
2:
3:Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification. Gate G2 stays a global gate: no level (L1–L24) is DONE until the founder has ratified the manifest version in use, which is now v0.5.
4:
5:Change log v0.4 → v0.5:
6:- Onboarding count set to 21, per Spec 03 section 9.5 (Business Owner Path: "21-MODULE NRPG / BUSINESS ONBOARDING") and the founder's answer "build to 21" (GOVERNANCE.md, grill decisions).
7:- The Founder Master figure of 24 is not verified. The conflict is logged in DECISION_REGISTER.md (DR-001). If the Founder Master is later shown to say 24, a new manifest version re-scopes L19; nothing else changes.
8:- L18: D-onboarding blocker removed.
9:- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
10:- Wording only (review D3 note 3): the D-assessors and D-identity lines now name L19 explicitly. L19 was already blocked through its L24 prerequisite; no prerequisite edge changed.
11:- Not applied, queued for the next manifest version (review D3 notes 4 and 5): crosswalk row 9.12 should name D-identity as well as D-assessors and add ACC-24b; PRF-22 needs an allowed stall count stated when the founder confirms it.
12:
13:Founder decisions recorded 9 October that shape this manifest:
14:- Owner first. Technician content is level 2 only; the rest of the technician pathway is CARSI's.
15:- This game covers Business Coaching, the Staff pathways and NRPG onboarding.
16:- Build ahead of the Founder Master's order, playable slice only (L1–L8), fictional data.
17:- Local test identity only.
18:- Deferred with founder approval (decision 5): external training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
19:
20:Not yet approved, so listed as GAP (not deferred): referral and plumbing partner; experienced or returning professional; work placement and career entry; restoration disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.
21:
22:Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
23:- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
24:- D-assessors: named professional assessors. Blocks L24 directly and L19 through its L24 prerequisite.
25:- D-identity: real identity model. Blocks L23, L24 directly and L19 through its L24 prerequisite.
26:
27:Rules:
28:- DONE needs every test for the level to pass on film, with a completion record, material, performance and rules tests passing, a cross-vendor review with no blocking finding, and receipts per BRIEF.
29:- A level declares its prerequisites. A BLOCKED or not-DONE prerequisite makes the level BLOCKED.
30:- Prerequisites are transitive: a level inherits the blockers of everything it depends on.
31:
32:Test IDs: ACC-n acceptance; RUL-n rules; NEG-n negative (must fail when it should); MAT semantic material audit; PRF live benchmark; FIL film checkpoints.
33:
34:---
35:
36:## TIER A — Owner-first vertical slice (L1–L8)
37:
38:### L1 — Business profile and home base
39:- Prerequisites: none.
40:- ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
41:- ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
42:- ACC-1c owner camera: wide shot tilting to the building.
43:- ACC-1d HUD: six-item top nav and four-stat header.
44:- RUL-1 home base state comes from the service.
45:- NEG-1 a profile with an address outside both Australia and New Zealand is refused.
46:
47:### L2 — Technician claim: loop proof and instance
48:- Prerequisites: L1.
49:- ACC-2a technician assigned to the business enters the water-loss claim site from home base.
50:- ACC-2b moisture zones and drying progress visible on film.
51:- ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
52:- ACC-2d chosen option changes state; consequence visible.
53:- ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
54:- RUL-2a effects computed by the service only.
55:- RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
56:- NEG-2a a client attempts to change an effect value; the service rejects it.
57:- NEG-2b an unsafe shortcut presented with no consequence fails the check.
58:
59:### L3 — Workforce, roles and recruitment
60:- Prerequisites: L1.
61:- ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
62:- ACC-3b one person holds two roles; one shared record; no duplicate identity.
63:- ACC-3c each role sees and performs only its permitted actions.
64:- ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
65:- RUL-3a a role change keeps earned progression.
66:- NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
67:- NEG-3b a role attempts to read restricted information of another role; access denied.
68:
69:### L4 — Baseline capability and first resource decision
70:- Prerequisites: L3.
71:- ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
72:- ACC-4b owner makes one resource or training decision; consequence visible.
73:- ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
74:- ACC-4d every decision card has a text alternative and keyboard-only operation.
75:- NEG-4a a simulated value shown without its simulation label fails.
76:- NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
77:
78:### L5 — Claim management and fairness
79:- Prerequisites: L2, L3.
80:- ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
81:- ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
82:- ACC-5c claim progresses with no two roles online at once.
83:- ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
84:- RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
85:
86:### L6 — Regional map, Queensland
87:- Prerequisites: L1.
88:- ACC-6a map zooms Australia → Queensland.
89:- ACC-6b claim cluster shows as an operational marker from service state.
90:- ACC-6c breadcrumb shows WORLD → REGION → NETWORK → BUSINESS.
91:- NEG-6 a decorative region with no operational data is flagged.
92:
93:### L7 — Mission Control twin
94:- Prerequisites: L3, L4.
95:- ACC-7a owner view shows staff, equipment and capability with provenance on every value.
96:- ACC-7b simulated values labelled "simulation".
97:- ACC-7c Mission Control World tab reads the same state (parity).
98:- NEG-7 a value without provenance fails.
99:
100:### L8 — Business coaching: first session
101:- Prerequisites: L1–L5.
102:- ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
103:- RUL-8a no registration wall before the world is visible.
104:- NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
105:
106:---
107:
108:## TIER B — Staff pathways, coaching depth, onboarding, content (L9–L20)
109:
110:### L9 — Team development, trainer role and culture
111:- Prerequisites: L3, L4.
112:- ACC-9a owner assigns training and mentoring; workload and fatigue shown.
113:- ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
114:- ACC-9c team culture score shown and labelled simulation.
115:- RUL-9 mentoring raises a mentee's capability more than attendance alone.
116:
117:### L10 — Management and operations
118:- Prerequisites: L3, L5.
119:- ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
120:- NEG-10 a supervisor attempts an owner-only action; denied.
121:
122:### L11 — Administration
123:- Prerequisites: L3, L5.
124:- ACC-11 admin completes intake, customer communication and document control.
125:- RUL-11 poor documentation lowers claim quality.
126:
127:### L12 — Estimator
128:- Prerequisites: L3, L5.
129:- ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
130:
131:### L13 — Temporary and surge worker
132:- Prerequisites: L2, L3.
133:- ACC-13 completes short onboarding and one simple authorised task.
134:- NEG-13 attempts a task outside authority; refused.
135:
136:### L14 — Business growth, finances, succession and branches
137:- Prerequisites: L5, L9.
138:- ACC-14a capacity and branch expansion change only from earned capability and quality.
139:- ACC-14b owner names a successor for a senior role; succession shown.
140:- ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
141:- RUL-14a spending alone changes no growth value.
142:- RUL-14b business finances change only from decisions and claim outcomes.
143:- NEG-14 a cosmetic upgrade with no capability milestone is refused.
144:
145:### L15 — Equipment and supplier bay
146:- Prerequisites: L1.
147:- ACC-15 supplier demo available.
148:- RUL-15 buying a supplier item changes no earned value.
149:
150:### L16 — Events and Demo Day hall
151:- Prerequisites: L8.
152:- ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
153:- RUL-16 each stage yields its stated value.
154:
155:### L17 — Claim loss set (12 scenarios × 3 tiers)
156:- Prerequisites: L2, L5.
157:- ACC-17a 36 scenarios load from data validated against the authoring schema.
158:- ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
159:- RUL-17 a mastered scenario yields no repeat major points (farming test).
160:
161:### L18 — NRPG onboarding modules 1–12
162:- Prerequisites: L1, L3.
163:- ACC-18a modules 1–12 completed in order.
164:- ACC-18b each module records a learned state, never demonstrated.
165:- ACC-18c art compliance check on this level's screens (quality-bar points 1–7).
166:
167:### L19 — NRPG onboarding modules 13–21, eligibility display
168:- Prerequisites: L18; L24 (evidence verification). BLOCKED by D-assessors and D-identity via its L24 prerequisite.
169:- ACC-19a modules 13–21 completed.
170:- ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
171:- NEG-19 eligibility shown with fewer than all modules fails.
172:- ACC-19c art compliance check on this level's screens.
173:
174:### L20 — Interlocking claim across roles
175:- Prerequisites: L10, L11, L12, L13.
176:- ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
177:- RUL-20 a technician error creates a documentation consequence for the administrator.
178:- ACC-20c asynchronous: progresses with no two roles online together.
179:
180:---
181:
182:## TIER C — Polish (L21–L22)
183:
184:### L21 — Art direction pass
185:- Prerequisites (explicit list): L1–L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
186:- ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1–L17 and L20.
187:- MAT semantic audit on every mesh used in those levels.
188:
189:### L22 — Performance and presets
190:- Prerequisites: L21.
191:- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
192:
193:---
194:
195:## TIER D — Blocked (L23–L24)
196:
197:### L23 — Identity and resume
198:- Prerequisites: D-identity (BLOCKED). Local test identity only until ruled.
199:- ACC-23a player signs in on one device; progress saved.
200:- ACC-23b same player resumes on a second device; progress identical.
201:- NEG-23a a second person cannot read the first person's progress.
202:- NEG-23b a role change does not duplicate the person record.
203:
204:### L24 — Learning and community records
205:- Prerequisites: L23; D-assessors (BLOCKED).
206:- ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
207:- ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
208:- NEG-24a simulated activity alone cannot reach DEMONSTRATED.
209:- NEG-24b an expired record shows as expired, never as current.
210:- NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
211:- ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
212:
213:---
214:
215:## Requirement crosswalk (Spec 03)
216:
217:Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
218:
219:| Spec 03 | Requirement | Level / test IDs | Status |
220:|---|---|---|---|
221:| 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
222:| 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
223:| 9.1B | Recruitment | L3 ACC-3d | covered |
224:| 9.1B | Temporary labour | L13 ACC-13 | covered |
225:| 9.1B | Succession | L14 ACC-14b | covered |
226:| 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
227:| 9.1B | Finances | L14 RUL-14b | covered |
228:| 9.1B | Branches, performance | L14 ACC-14a | covered |
229:| 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
230:| 9.1C | Fire, mould, bio, asbestos, electrical, WHS, chemicals | none | GAP |
231:| 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
232:| 9.2 | Visual language | L21 ACC-21 | covered |
233:| 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
234:| 9.3B | CARSI Campus district | none | GAP (CARSI-owned; not approved) |
235:| 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
236:| 9.3D | Disaster Recovery centre | none | GAP |
237:| 9.3E | Synthex Media district | none | GAP |
238:| 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
239:| 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
240:| 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
241:| 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
242:| 9.3 | Navigation grammar | L6 ACC-6c | covered |
243:| 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
244:| 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
245:| 9.4 | Trainer and mentor | L9 ACC-9b | covered |
246:| 9.4 | Work placement, career entry | none | GAP (not approved) |
247:| 9.4 | External training provider | none | GAP (approved deferral, decision 5) |
248:| 9.4 | Creator and event participant | none | GAP (approved deferral, decision 5) |
249:| 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
250:| 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
251:| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
252:| 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
253:| 9.5 | Work placement, external provider, returning professional, referral partner | none | GAP (referral, returning, placement not approved); external provider deferred |
254:| 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
255:| 9.6A | First session, owner | L8 ACC-8 | covered |
256:| 9.6A | First session, technician | L2 ACC-2a–2d | covered for the single claim |
257:| 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
258:| 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a–b | covered |
259:| 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
260:| 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
261:| 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
262:| 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
263:| 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
264:| 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
265:| 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
266:| 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
267:| 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
268:| 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
269:| 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
270:| 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
271:| 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
272:| 11 | Events, Demo Days | L16 ACC-16 | covered |
273:| 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
274:| 9A | Spatial and XR | none | GAP (approved deferral, decision 5) |
275:
276:Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
277:
278:## Founder ratification
279:- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
280:- Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1–12, L19 = 13–21).
281:- Approve or reject each GAP row listed above (not approved as deferrals).
282:- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
283:
284:## Scoped decisions (not part of ratification)
285:- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg -n "''^" docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 163ms:
docs/SCENARIO_AUTHORING_SPEC.md:1:# SCENARIO AUTHORING SPEC (design v0.1, draft for review)
docs/SCENARIO_AUTHORING_SPEC.md:2:
docs/SCENARIO_AUTHORING_SPEC.md:3:Implements: Spec 03 sections 9.10, 9.15. Scope: validation only. Publishing governance, creator and event-participant roles are deferred with founder approval (decision 5).
docs/SCENARIO_AUTHORING_SPEC.md:4:
docs/SCENARIO_AUTHORING_SPEC.md:5:## Purpose
docs/SCENARIO_AUTHORING_SPEC.md:6:- Scenarios are data, not code. The service loads them; the client only renders them.
docs/SCENARIO_AUTHORING_SPEC.md:7:- L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
docs/SCENARIO_AUTHORING_SPEC.md:8:
docs/SCENARIO_AUTHORING_SPEC.md:9:## Scenario shape (fields to be finalised in the shared JSON schema)
docs/SCENARIO_AUTHORING_SPEC.md:10:- id, title, loss type, tier (beginner, reduced-guidance, independent), starting site state, decision cards, rule references, consequence tables, safety boundary markers, learning outcome, evidence level reachable (never above SIMULATED).
docs/SCENARIO_AUTHORING_SPEC.md:11:- Every decision card lists its effects (drying time, cost, client satisfaction, reputation) as service-computed values.
docs/SCENARIO_AUTHORING_SPEC.md:12:- Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
docs/SCENARIO_AUTHORING_SPEC.md:13:
docs/SCENARIO_AUTHORING_SPEC.md:14:## Tiers (9.10)
docs/SCENARIO_AUTHORING_SPEC.md:15:- Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
docs/SCENARIO_AUTHORING_SPEC.md:16:
docs/SCENARIO_AUTHORING_SPEC.md:17:## Validation
docs/SCENARIO_AUTHORING_SPEC.md:18:- Schema validation on load; failing scenarios are refused with a reason.
docs/SCENARIO_AUTHORING_SPEC.md:19:- Checks: every card has effects; every unsafe shortcut has a consequence; no scenario claims DEMONSTRATED or VERIFIED; all text has a non-game text alternative.
docs/SCENARIO_AUTHORING_SPEC.md:20:- Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
docs/SCENARIO_AUTHORING_SPEC.md:21:
docs/SCENARIO_AUTHORING_SPEC.md:22:## Parity
docs/SCENARIO_AUTHORING_SPEC.md:23:- Service semantics follow scenario.ts (codex/uni-2774-world-playtest): command, expectedRevision, replay. A parity test runs the reducer and the service over the same event log and compares state and replay. A separate command-sequence parity test sends the same commands, including stale-revision ones, to both and compares the accept/reject responses, because replaying accepted events alone cannot show conflict rejection.
docs/SCENARIO_AUTHORING_SPEC.md:24:
docs/SCENARIO_AUTHORING_SPEC.md:25:## Open
docs/SCENARIO_AUTHORING_SPEC.md:26:- Disciplines beyond water and drying (fire, mould, bio, asbestos, electrical, WHS, chemicals) are a GAP until the founder approves or defers them.
docs/PROGRESSION_EVIDENCE_MODEL.md:1:# PROGRESSION AND EVIDENCE MODEL (design v0.1, draft for review)
docs/PROGRESSION_EVIDENCE_MODEL.md:2:
docs/PROGRESSION_EVIDENCE_MODEL.md:3:Implements: Spec 03 sections 9.12, 10.2, 10.3. Language rules from BRIEF decisions 6 and the Evidence and Language section.
docs/PROGRESSION_EVIDENCE_MODEL.md:4:
docs/PROGRESSION_EVIDENCE_MODEL.md:5:## Ladder
docs/PROGRESSION_EVIDENCE_MODEL.md:6:- LEARNED -> REMEMBERED -> SIMULATED -> DEMONSTRATED -> VERIFIED.
docs/PROGRESSION_EVIDENCE_MODEL.md:7:- NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
docs/PROGRESSION_EVIDENCE_MODEL.md:8:- Simulation can reach SIMULATED and no higher (NEG-24a).
docs/PROGRESSION_EVIDENCE_MODEL.md:9:- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
docs/PROGRESSION_EVIDENCE_MODEL.md:10:- VERIFIED needs a qualification record or employer sign-off (ACC-24b).
docs/PROGRESSION_EVIDENCE_MODEL.md:11:
docs/PROGRESSION_EVIDENCE_MODEL.md:12:## Record rules
docs/PROGRESSION_EVIDENCE_MODEL.md:13:- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
docs/PROGRESSION_EVIDENCE_MODEL.md:14:- Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
docs/PROGRESSION_EVIDENCE_MODEL.md:15:- Never use "certified" or "ready for certification" against a person.
docs/PROGRESSION_EVIDENCE_MODEL.md:16:
docs/PROGRESSION_EVIDENCE_MODEL.md:17:## Four separate progression values (10.2)
docs/PROGRESSION_EVIDENCE_MODEL.md:18:- Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
docs/PROGRESSION_EVIDENCE_MODEL.md:19:
docs/PROGRESSION_EVIDENCE_MODEL.md:20:## Learning weighting (10.3)
docs/PROGRESSION_EVIDENCE_MODEL.md:21:- attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
docs/PROGRESSION_EVIDENCE_MODEL.md:22:- Mentoring raises a mentee's capability more than attendance alone (RUL-9).
docs/PROGRESSION_EVIDENCE_MODEL.md:23:
docs/PROGRESSION_EVIDENCE_MODEL.md:24:## NRPG eligibility (L19)
docs/PROGRESSION_EVIDENCE_MODEL.md:25:- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (via the L24 prerequisite).
docs/PROGRESSION_EVIDENCE_MODEL.md:26:
docs/PROGRESSION_EVIDENCE_MODEL.md:27:## Anti-engagement-trap rules
docs/PROGRESSION_EVIDENCE_MODEL.md:28:- No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
docs/PROGRESSION_EVIDENCE_MODEL.md:29:
docs/PROGRESSION_EVIDENCE_MODEL.md:30:## Open
docs/PROGRESSION_EVIDENCE_MODEL.md:31:- Assessor names (D-assessors). Real identity model (D-identity). Both block L24 and L19.
docs/GAME_SYSTEMS_CONTRACT.md:1:# GAME SYSTEMS CONTRACT (design v0.1, draft for review)
docs/GAME_SYSTEMS_CONTRACT.md:2:
docs/GAME_SYSTEMS_CONTRACT.md:3:Implements: Spec 03 sections 9.1A, 9.1B, 9.7, 9.9, 10.1, 10.4. The contract between the Godot client and the service. Rules live only on the service side.
docs/GAME_SYSTEMS_CONTRACT.md:4:
docs/GAME_SYSTEMS_CONTRACT.md:5:## Command and event model
docs/GAME_SYSTEMS_CONTRACT.md:6:- Client sends a command: { id, type, actor, payload, expectedRevision }.
docs/GAME_SYSTEMS_CONTRACT.md:7:- Service validates permission, revision and rule, then appends events and returns the new revision and a read model.
docs/GAME_SYSTEMS_CONTRACT.md:8:- Stale expectedRevision -> rejected with the current revision. Replay of the event log rebuilds identical state (parity tested against scenario.ts).
docs/GAME_SYSTEMS_CONTRACT.md:9:- The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
docs/GAME_SYSTEMS_CONTRACT.md:10:
docs/GAME_SYSTEMS_CONTRACT.md:11:## Rule families (service-owned)
docs/GAME_SYSTEMS_CONTRACT.md:12:- Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
docs/GAME_SYSTEMS_CONTRACT.md:13:- Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
docs/GAME_SYSTEMS_CONTRACT.md:14:- Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
docs/GAME_SYSTEMS_CONTRACT.md:15:- Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
docs/GAME_SYSTEMS_CONTRACT.md:16:- Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
docs/GAME_SYSTEMS_CONTRACT.md:17:- Mastery: a mastered scenario gives no repeat major points (RUL-17).
docs/GAME_SYSTEMS_CONTRACT.md:18:- Documentation: poor documentation lowers claim quality (RUL-11).
docs/GAME_SYSTEMS_CONTRACT.md:19:
docs/GAME_SYSTEMS_CONTRACT.md:20:## Read models
docs/GAME_SYSTEMS_CONTRACT.md:21:- Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
docs/GAME_SYSTEMS_CONTRACT.md:22:- Every value carries provenance; simulated values carry the label "simulation".
docs/GAME_SYSTEMS_CONTRACT.md:23:
docs/GAME_SYSTEMS_CONTRACT.md:24:## Schema
docs/GAME_SYSTEMS_CONTRACT.md:25:- One JSON schema defined once; GDScript types generated from it (PLAN Phase 3). The client build fails if generated types are stale.
docs/GAME_SYSTEMS_CONTRACT.md:26:
docs/GAME_SYSTEMS_CONTRACT.md:27:## Debug and privilege (BRIEF playtest harness)
docs/GAME_SYSTEMS_CONTRACT.md:28:- DebugConsole is an autoload compiled out of player builds, checked by an export scan and an exported-client smoke test.
docs/GAME_SYSTEMS_CONTRACT.md:29:- Privileged controls (state, equipment, goto) target an isolated test service only. Normal commands still pass server-side permission and revision checks; negative tests cover both.
docs/GAME_SYSTEMS_CONTRACT.md:30:
docs/GAME_SYSTEMS_CONTRACT.md:31:## Determinism
docs/GAME_SYSTEMS_CONTRACT.md:32:- Service logic is deterministic given the event log and an explicit seed. No wall-clock or random calls inside rules.
docs/PLAYER_PATHWAY_MAP.md:1:# PLAYER PATHWAY MAP (design v0.1, draft for review)
docs/PLAYER_PATHWAY_MAP.md:2:
docs/PLAYER_PATHWAY_MAP.md:3:Implements: Spec 03 sections 9.4, 9.5, 9.6, 9.6A, 9.8. Levels and tests are cited from LEVEL_MANIFEST v0.5.
docs/PLAYER_PATHWAY_MAP.md:4:
docs/PLAYER_PATHWAY_MAP.md:5:## First session, owner (9.6A, L8 ACC-8)
docs/PLAYER_PATHWAY_MAP.md:6:All seven must complete in one session:
docs/PLAYER_PATHWAY_MAP.md:7:- Business confirmed -> warehouse seen -> person invited -> baseline seen -> one decision made -> growth effect seen -> next step stated.
docs/PLAYER_PATHWAY_MAP.md:8:- No registration wall before the world is visible (RUL-8a). No streak loss, timer or purchase-to-progress in the flow (NEG-8).
docs/PLAYER_PATHWAY_MAP.md:9:
docs/PLAYER_PATHWAY_MAP.md:10:## Owner path
docs/PLAYER_PATHWAY_MAP.md:11:- L1 profile and home base -> L3 workforce and recruitment -> L4 baseline and first resource decision -> L5 claim management and fairness -> L8 coaching session -> L14 growth, finances, succession -> L18/L19 NRPG onboarding.
docs/PLAYER_PATHWAY_MAP.md:12:
docs/PLAYER_PATHWAY_MAP.md:13:## Staff pathways (9.4, 9.5)
docs/PLAYER_PATHWAY_MAP.md:14:- Technician (loop proof only): L2, then claim execution inside L20. The rest of the technician pathway belongs to CARSI.
docs/PLAYER_PATHWAY_MAP.md:15:- Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
docs/PLAYER_PATHWAY_MAP.md:16:- Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
docs/PLAYER_PATHWAY_MAP.md:17:- Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
docs/PLAYER_PATHWAY_MAP.md:18:
docs/PLAYER_PATHWAY_MAP.md:19:## Interlocking claim (9.6, L20)
docs/PLAYER_PATHWAY_MAP.md:20:- intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
docs/PLAYER_PATHWAY_MAP.md:21:- A technician error creates a documentation consequence for the administrator (RUL-20).
docs/PLAYER_PATHWAY_MAP.md:22:
docs/PLAYER_PATHWAY_MAP.md:23:## Frictions removed (9.8)
docs/PLAYER_PATHWAY_MAP.md:24:- One identity, cross-device resume (L23, blocked by D-identity).
docs/PLAYER_PATHWAY_MAP.md:25:- Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
docs/PLAYER_PATHWAY_MAP.md:26:
docs/PLAYER_PATHWAY_MAP.md:27:## Not mapped here (GAP or deferred)
docs/PLAYER_PATHWAY_MAP.md:28:- Work placement, career entry, returning professional, referral partner (GAP, not approved). External provider, creator, event participant (deferred).
docs/PLAYER_PATHWAY_MAP.md:29:## Open
docs/PLAYER_PATHWAY_MAP.md:30:- Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
docs/RESTORATION_WORLD_BLUEPRINT.md:1:# RESTORATION WORLD BLUEPRINT (design v0.1, draft for review)
docs/RESTORATION_WORLD_BLUEPRINT.md:2:
docs/RESTORATION_WORLD_BLUEPRINT.md:3:Implements: Spec 03 sections 9.2, 9.14 (one world state, hub and instance). Source of truth for scope: BRIEF v1.4 and LEVEL_MANIFEST v0.5. Nothing here changes either.
docs/RESTORATION_WORLD_BLUEPRINT.md:4:
docs/RESTORATION_WORLD_BLUEPRINT.md:5:## What it is
docs/RESTORATION_WORLD_BLUEPRINT.md:6:- A persistent restoration-industry game. The player runs a fictional restoration business and grows it through consequence, not spending.
docs/RESTORATION_WORLD_BLUEPRINT.md:7:- Owner first. Technician content is one claim (L2). Business Coaching, Staff pathways and NRPG onboarding are in scope. All data is fictional; one local test identity.
docs/RESTORATION_WORLD_BLUEPRINT.md:8:
docs/RESTORATION_WORLD_BLUEPRINT.md:9:## One world state, many renderers (BRIEF architecture rule)
docs/RESTORATION_WORLD_BLUEPRINT.md:10:- Service: headless, deterministic, event-sourced (TypeScript, Unite-Group apps/web). It owns every rule, every value and every permission.
docs/RESTORATION_WORLD_BLUEPRINT.md:11:- Godot 4.7 client: draws the world, captures input, sends commands. It never computes an effect and never stores truth.
docs/RESTORATION_WORLD_BLUEPRINT.md:12:- Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
docs/RESTORATION_WORLD_BLUEPRINT.md:13:- Command shape follows scenario.ts: command, expectedRevision, replay. A stale revision is rejected, never merged.
docs/RESTORATION_WORLD_BLUEPRINT.md:14:
docs/RESTORATION_WORLD_BLUEPRINT.md:15:## Hub and instance (9.14)
docs/RESTORATION_WORLD_BLUEPRINT.md:16:- Hub: home base (L1). Always present, shows earned state.
docs/RESTORATION_WORLD_BLUEPRINT.md:17:- Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
docs/RESTORATION_WORLD_BLUEPRINT.md:18:- District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
docs/RESTORATION_WORLD_BLUEPRINT.md:19:
docs/RESTORATION_WORLD_BLUEPRINT.md:20:## Four separate values
docs/RESTORATION_WORLD_BLUEPRINT.md:21:- Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
docs/RESTORATION_WORLD_BLUEPRINT.md:22:- Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
docs/RESTORATION_WORLD_BLUEPRINT.md:23:
docs/RESTORATION_WORLD_BLUEPRINT.md:24:## Evidence ladder
docs/RESTORATION_WORLD_BLUEPRINT.md:25:- LEARNED, REMEMBERED, SIMULATED, DEMONSTRATED, VERIFIED. Detail in PROGRESSION_EVIDENCE_MODEL.md.
docs/RESTORATION_WORLD_BLUEPRINT.md:26:- The word "certified" is never used against a person.
docs/RESTORATION_WORLD_BLUEPRINT.md:27:
docs/RESTORATION_WORLD_BLUEPRINT.md:28:## Region and presentation
docs/RESTORATION_WORLD_BLUEPRINT.md:29:- Australian and New Zealand addresses, AUD, local time (Australia/Brisbane for the test business).
docs/RESTORATION_WORLD_BLUEPRINT.md:30:- Visual language and the seven art quality-bar points are checked at L21 and per screen in L18/L19.
docs/RESTORATION_WORLD_BLUEPRINT.md:31:- Budget: under 150,000 triangles on screen, under 2 GB textures resident.
docs/RESTORATION_WORLD_BLUEPRINT.md:32:
docs/RESTORATION_WORLD_BLUEPRINT.md:33:## Out of scope (approved deferrals, decision 5)
docs/RESTORATION_WORLD_BLUEPRINT.md:34:- External training provider; creator and event participant roles; scenario publishing governance beyond validation; XR and spatial.
docs/RESTORATION_WORLD_BLUEPRINT.md:35:## Not yet approved (GAP rows, shown in the manifest crosswalk)
docs/RESTORATION_WORLD_BLUEPRINT.md:36:- Referral and plumbing partner; returning professional; work placement and career entry; disciplines beyond water and drying; CARSI Campus, Disaster Recovery and Synthex districts.

exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg -n "''^(1[.]|2[.]|3[.]|4[.]|5[.]|6[.]|VERDICT:)" receipts/roundD3-codex.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 143ms:
1411:1. **BLOCKING — docs/GOVERNANCE.md:25,27; docs/PLAN.md:7–9,32.** Governance says Phase 2 proceeds locally while G1 remains uncleared and the v0.5 G2 ratification is pending. PLAN explicitly requires G1 and G2 before Phase 2. Reconcile this authorization with the gate requirements.
1413:2. **NOTE — docs/LEVEL_MANIFEST.md:3; docs/BRIEF.md:15; docs/PLAN.md:7–9.** The v0.4-to-v0.5 diff replaces the explicit all-level ratification requirement with wording mentioning L18/L19. The brief and plan retain global G2. Restate the global requirement so the onboarding amendment cannot be interpreted as narrowing it.
1415:3. **NOTE — docs/PLAN.md:15,57; docs/LEVEL_MANIFEST.md:166,183,203.** “L23 and L24 only” omits L19’s inherited identity blocker, while “L19 through L24” can be mistaken for an inclusive range. State the affected sets explicitly: assessors block L19/L24; identity blocks L19/L23/L24. L20–L22 inherit neither decision.
1417:4. **NOTE — docs/LEVEL_MANIFEST.md:262.** The professional-evidence crosswalk says “covered once D-assessors resolved,” but L24 also requires identity resolution through L23. Its test list also omits ACC-24b, which checks VERIFIED evidence. Include both blockers and ACC-24b.
1419:5. **NOTE — docs/LEVEL_MANIFEST.md:189,280.** PRF-22 remains correctly marked as awaiting founder confirmation. However, it defines a stall without specifying an allowable stall count or duration in the pass condition. Clarify that acceptance criterion during confirmation.
1421:6. **NOTE — docs/LEVEL_MANIFEST.md:7–9,159–169,249,278; docs/DECISION_REGISTER.md:5–11.** The active onboarding definitions consistently use 21 modules; D-onboarding no longer blocks. Remaining 24/13–24 references describe the unverified conflict or historical change. Ratification remains explicitly pending. Comparison with v0.4 confirms no unrelated level definitions, test IDs, prerequisite edges or existing crosswalk rows changed. The design documents retain service authority and prohibit simulation alone from granting DEMONSTRATED or VERIFIED status.
1423:VERDICT: BLOCKED
1426:1. **BLOCKING — docs/GOVERNANCE.md:25,27; docs/PLAN.md:7–9,32.** Governance says Phase 2 proceeds locally while G1 remains uncleared and the v0.5 G2 ratification is pending. PLAN explicitly requires G1 and G2 before Phase 2. Reconcile this authorization with the gate requirements.
1428:2. **NOTE — docs/LEVEL_MANIFEST.md:3; docs/BRIEF.md:15; docs/PLAN.md:7–9.** The v0.4-to-v0.5 diff replaces the explicit all-level ratification requirement with wording mentioning L18/L19. The brief and plan retain global G2. Restate the global requirement so the onboarding amendment cannot be interpreted as narrowing it.
1430:3. **NOTE — docs/PLAN.md:15,57; docs/LEVEL_MANIFEST.md:166,183,203.** “L23 and L24 only” omits L19’s inherited identity blocker, while “L19 through L24” can be mistaken for an inclusive range. State the affected sets explicitly: assessors block L19/L24; identity blocks L19/L23/L24. L20–L22 inherit neither decision.
1432:4. **NOTE — docs/LEVEL_MANIFEST.md:262.** The professional-evidence crosswalk says “covered once D-assessors resolved,” but L24 also requires identity resolution through L23. Its test list also omits ACC-24b, which checks VERIFIED evidence. Include both blockers and ACC-24b.
1434:5. **NOTE — docs/LEVEL_MANIFEST.md:189,280.** PRF-22 remains correctly marked as awaiting founder confirmation. However, it defines a stall without specifying an allowable stall count or duration in the pass condition. Clarify that acceptance criterion during confirmation.
1436:6. **NOTE — docs/LEVEL_MANIFEST.md:7–9,159–169,249,278; docs/DECISION_REGISTER.md:5–11.** The active onboarding definitions consistently use 21 modules; D-onboarding no longer blocks. Remaining 24/13–24 references describe the unverified conflict or historical change. Ratification remains explicitly pending. Comparison with v0.4 confirms no unrelated level definitions, test IDs, prerequisite edges or existing crosswalk rows changed. The design documents retain service authority and prohibit simulation alone from granting DEMONSTRATED or VERIFIED status.
1438:VERDICT: BLOCKED

codex
The Phase 2 gate conflict is resolved by a recorded exception for local work. G2 still applies to every level, and the manifest explicitly queues the evidence-crosswalk and PRF-22 notes for the next version. I’m finishing the checks on rule references and consistency across the design documents.
exec
"C:\\Windows\\System32\\WindowsPowerShell\\v1.0\\powershell.exe" -NoProfile -Command 'rg -n -- "24 modules|24-module|13[-–]24|D-onboarding|21 modules|21-module|13[-–]21|ratif|RUL-[0-9]+[a-z]?|ACC-[0-9]+[a-z]?|NEG-[0-9]+[a-z]?|PRF-22" docs/BRIEF.md docs/PLAN.md docs/LEVEL_MANIFEST.md docs/GOVERNANCE.md docs/DECISION_REGISTER.md docs/RESTORATION_WORLD_BLUEPRINT.md docs/PLAYER_PATHWAY_MAP.md docs/GAME_SYSTEMS_CONTRACT.md docs/PROGRESSION_EVIDENCE_MODEL.md docs/SCENARIO_AUTHORING_SPEC.md' in C:\Users\Disaster Recovery 4\restoration-world-r0
 succeeded in 165ms:
docs/SCENARIO_AUTHORING_SPEC.md:7:- L17 needs 12 claim-loss scenarios x 3 tiers = 36 scenarios, all validated against one schema (ACC-17a).
docs/SCENARIO_AUTHORING_SPEC.md:12:- Unsafe shortcut options must carry their consequence and a simulation-boundary marker (RUL-2b).
docs/SCENARIO_AUTHORING_SPEC.md:15:- Beginner: guided. Reduced guidance: fewer prompts. Independent: none. Each tier changes the scenario as specified (ACC-17b).
docs/SCENARIO_AUTHORING_SPEC.md:20:- Farming test: repeating a mastered scenario yields no repeat major points (RUL-17).
docs/GAME_SYSTEMS_CONTRACT.md:9:- The client holds no authority: a value it displays must exist in the service read model (L1 RUL-1).
docs/GAME_SYSTEMS_CONTRACT.md:12:- Consequence: effects of a decision card (drying time, cost, client satisfaction, reputation) computed by the service only (RUL-2a). A client-supplied effect value is rejected (NEG-2a).
docs/GAME_SYSTEMS_CONTRACT.md:13:- Unsafe shortcut: offered only with its consequence shown and marked as a simulation boundary (RUL-2b, NEG-2b).
docs/GAME_SYSTEMS_CONTRACT.md:14:- Permissions: role-based, with reason and audit entry on denial (NEG-3a, NEG-3b).
docs/GAME_SYSTEMS_CONTRACT.md:15:- Claim quality: every deduction traces to a stated rule (RUL-5c). Quality, not headcount, drives growth (RUL-5a). A two-person business with excellent quality beats a larger one with poor quality (RUL-5b).
docs/GAME_SYSTEMS_CONTRACT.md:16:- Earned progression: spending changes no earned value (RUL-14a, RUL-15). Finances move only from decisions and claim outcomes (RUL-14b).
docs/GAME_SYSTEMS_CONTRACT.md:17:- Mastery: a mastered scenario gives no repeat major points (RUL-17).
docs/GAME_SYSTEMS_CONTRACT.md:18:- Documentation: poor documentation lowers claim quality (RUL-11).
docs/GAME_SYSTEMS_CONTRACT.md:21:- Same state feeds the game HUD, the non-game dashboard and Mission Control (RUL-4 parity, ACC-7c).
docs/PROGRESSION_EVIDENCE_MODEL.md:7:- NRPG onboarding modules record LEARNED only, never DEMONSTRATED (ACC-18b).
docs/PROGRESSION_EVIDENCE_MODEL.md:8:- Simulation can reach SIMULATED and no higher (NEG-24a).
docs/PROGRESSION_EVIDENCE_MODEL.md:9:- DEMONSTRATED needs a named practical assessor's sign-off, recorded with the assessor's identity (ACC-24a). Assessors are not yet named (D-assessors), so L24 stays blocked.
docs/PROGRESSION_EVIDENCE_MODEL.md:10:- VERIFIED needs a qualification record or employer sign-off (ACC-24b).
docs/PROGRESSION_EVIDENCE_MODEL.md:13:- Every record has an issued date, source, and expiry. Expired shows as expired, never current (NEG-24b). Revoked shows as revoked and cannot be used toward DEMONSTRATED or VERIFIED (NEG-24c).
docs/PROGRESSION_EVIDENCE_MODEL.md:14:- Provenance tags on every displayed value: verified, self-declared, simulated, inferred. No value without one (NEG-7).
docs/PROGRESSION_EVIDENCE_MODEL.md:18:- Reputation, Business Credits, Capability, Industry Contribution. Kept separate in storage and display (NEG-4b). Simulated scores never create professional status.
docs/PROGRESSION_EVIDENCE_MODEL.md:21:- attendance < completed learning < practical demonstration < later application (ACC-16, RUL-16).
docs/PROGRESSION_EVIDENCE_MODEL.md:22:- Mentoring raises a mentee's capability more than attendance alone (RUL-9).
docs/PROGRESSION_EVIDENCE_MODEL.md:25:- Shown only when all onboarding modules and evidence rules are met (ACC-19b). Fewer than all fails (NEG-19). "All modules" means all 21 (LEVEL_MANIFEST v0.5). Blocked until D-assessors and D-identity are resolved (via the L24 prerequisite).
docs/PROGRESSION_EVIDENCE_MODEL.md:28:- No streak loss, timers or purchase-to-progress in the first-session flow (NEG-8). Spending buys supplies, not earned value (RUL-15).
docs/PLAYER_PATHWAY_MAP.md:5:## First session, owner (9.6A, L8 ACC-8)
docs/PLAYER_PATHWAY_MAP.md:8:- No registration wall before the world is visible (RUL-8a). No streak loss, timer or purchase-to-progress in the flow (NEG-8).
docs/PLAYER_PATHWAY_MAP.md:15:- Administrator: L11. Estimator: L12. Manager/supervisor: L10. Trainer/mentor: L9 (ACC-9b). Temporary/surge worker: L13.
docs/PLAYER_PATHWAY_MAP.md:16:- Role stacking: one person, one record, several roles (ACC-3b). A role change keeps earned progression (RUL-3a).
docs/PLAYER_PATHWAY_MAP.md:17:- Every role sees and does only what its permissions allow; denial gives a reason and an audit entry (NEG-3a, NEG-3b, NEG-10, NEG-13).
docs/PLAYER_PATHWAY_MAP.md:20:- intake -> triage -> inspection -> field execution -> document control -> QA, each by a different role, asynchronous with no two roles online at once (ACC-20a, ACC-20c).
docs/PLAYER_PATHWAY_MAP.md:21:- A technician error creates a documentation consequence for the administrator (RUL-20).
docs/PLAYER_PATHWAY_MAP.md:25:- Non-game dashboard with identical outcomes (L4 ACC-4c); text alternative and keyboard-only decision cards (ACC-4d).
docs/PLAYER_PATHWAY_MAP.md:30:- Onboarding count: 21 modules, per Spec 03 section 9.5 and the founder answer recorded in GOVERNANCE.md, applied in LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21). The founder's earlier figure of 24 is unverified and logged as DR-001 in DECISION_REGISTER.md. The v0.5 change awaits founder ratification. L19 remains BLOCKED through L24 (D-assessors, D-identity). This document follows the manifest and does not choose a count.
docs/GOVERNANCE.md:27:- Gate G1: founder approved the new enforcer being written (enforcer itself NOT cleared; see above). Gate G2: founder ratified the manifest v0.4 structure "as written"; the v0.5 onboarding change awaits ratification. Gate G3: no GAP rows approved yet.
docs/DECISION_REGISTER.md:10:- Applied: LEVEL_MANIFEST v0.5 (L18 = modules 1–12, L19 = modules 13–21).
docs/DECISION_REGISTER.md:11:- Status: APPLIED, pending founder ratification of manifest v0.5. Reopen only if the Founder Master is checked and says 24; then a new manifest version re-scopes L19.
docs/RESTORATION_WORLD_BLUEPRINT.md:12:- Mission Control World tab and the non-game dashboard read the same state (L4 RUL-4, L7 ACC-7c).
docs/RESTORATION_WORLD_BLUEPRINT.md:17:- Instance: a claim site (L2). The player enters, acts, and returns to the hub with the change visible (ACC-2e).
docs/RESTORATION_WORLD_BLUEPRINT.md:18:- District map (L6): WORLD, REGION, NETWORK, BUSINESS breadcrumb. Decorative regions with no operational data are flagged (NEG-6).
docs/RESTORATION_WORLD_BLUEPRINT.md:21:- Reputation, Business Credits, Capability, Industry Contribution. Never combined into one number (NEG-4b).
docs/RESTORATION_WORLD_BLUEPRINT.md:22:- Simulated values always carry the label "simulation" and a provenance tag: verified, self-declared, simulated, inferred (ACC-4a, NEG-7).
docs/BRIEF.md:15:- Scoped blocking: a decision blocks only the levels that declare it as a prerequisite. Global gates (governance, manifest ratification, protected actions) block everything.
docs/BRIEF.md:35:- Founder ratification of the LEVEL_MANIFEST.md v0.5 onboarding change (the v0.4 structure is ratified, gate G2) and approval of listed GAP rows (gate G3).
docs/PLAN.md:9:- G2 Manifest ratified: founder ratifies the manifest version in use (v0.4 structure ratified; v0.5 onboarding change pending).
docs/PLAN.md:13:- D-onboarding: RESOLVED (21 modules, manifest v0.5; DR-001). Blocks nothing.
docs/PLAN.md:29:- Founder ratifies manifest (G2).
docs/PLAN.md:65:Known open items: ratification of manifest v0.5 onboarding change; assessor names; deferral approvals; enforcer and standing-loop versions; CI status of CleanExpo/Unite-Group main unverified (2 October red; 5 October commit may have cleared it).
docs/LEVEL_MANIFEST.md:1:# LEVEL MANIFEST v0.5 — Restoration World (DRAFT change, pending founder ratification)
docs/LEVEL_MANIFEST.md:3:Status: Supersedes v0.4. The v0.4 structure was ratified by the founder "as written" at gate G2 (recorded in HANDOFF.md). v0.5 changes ONE thing only: the onboarding count, applied as 21 modules (L18 = modules 1–12, L19 = modules 13–21) and D-onboarding removed as a blocker. Every other level, test ID, prerequisite and crosswalk row is unchanged from v0.4. The v0.5 change needs founder ratification. Gate G2 stays a global gate: no level (L1–L24) is DONE until the founder has ratified the manifest version in use, which is now v0.5.
docs/LEVEL_MANIFEST.md:8:- L18: D-onboarding blocker removed.
docs/LEVEL_MANIFEST.md:9:- L19: modules 13–24 → 13–21; D-onboarding blocker removed; still BLOCKED through L24 (D-assessors, D-identity).
docs/LEVEL_MANIFEST.md:11:- Not applied, queued for the next manifest version (review D3 notes 4 and 5): crosswalk row 9.12 should name D-identity as well as D-assessors and add ACC-24b; PRF-22 needs an allowed stall count stated when the founder confirms it.
docs/LEVEL_MANIFEST.md:22:Scoped decisions (block only the levels that declare them; they are NOT part of manifest ratification):
docs/LEVEL_MANIFEST.md:23:- D-onboarding: RESOLVED in v0.5 (21 modules; see change log). No longer blocks any level.
docs/LEVEL_MANIFEST.md:40:- ACC-1a owner creates a fictional business profile with an Australian address (AUD, local time).
docs/LEVEL_MANIFEST.md:41:- ACC-1b home base shows office, dispatch, equipment bay, vehicle area and drying storage.
docs/LEVEL_MANIFEST.md:42:- ACC-1c owner camera: wide shot tilting to the building.
docs/LEVEL_MANIFEST.md:43:- ACC-1d HUD: six-item top nav and four-stat header.
docs/LEVEL_MANIFEST.md:44:- RUL-1 home base state comes from the service.
docs/LEVEL_MANIFEST.md:45:- NEG-1 a profile with an address outside both Australia and New Zealand is refused.
docs/LEVEL_MANIFEST.md:49:- ACC-2a technician assigned to the business enters the water-loss claim site from home base.
docs/LEVEL_MANIFEST.md:50:- ACC-2b moisture zones and drying progress visible on film.
docs/LEVEL_MANIFEST.md:51:- ACC-2c decision card: four options with drying time, cost, client satisfaction and reputation effects.
docs/LEVEL_MANIFEST.md:52:- ACC-2d chosen option changes state; consequence visible.
docs/LEVEL_MANIFEST.md:53:- ACC-2e the claim is an instance: on completion the technician returns to home base with the change visible there.
docs/LEVEL_MANIFEST.md:54:- RUL-2a effects computed by the service only.
docs/LEVEL_MANIFEST.md:55:- RUL-2b an unsafe shortcut option appears only with its consequence shown and is marked as a simulation boundary.
docs/LEVEL_MANIFEST.md:56:- NEG-2a a client attempts to change an effect value; the service rejects it.
docs/LEVEL_MANIFEST.md:57:- NEG-2b an unsafe shortcut presented with no consequence fails the check.
docs/LEVEL_MANIFEST.md:61:- ACC-3a owner adds three fictional people with roles: owner, senior technician, administrator.
docs/LEVEL_MANIFEST.md:62:- ACC-3b one person holds two roles; one shared record; no duplicate identity.
docs/LEVEL_MANIFEST.md:63:- ACC-3c each role sees and performs only its permitted actions.
docs/LEVEL_MANIFEST.md:64:- ACC-3d owner posts a role vacancy and selects a fictional candidate; the hire adds a person record.
docs/LEVEL_MANIFEST.md:65:- RUL-3a a role change keeps earned progression.
docs/LEVEL_MANIFEST.md:66:- NEG-3a a role attempts an action outside its permissions; denied with reason and audit entry.
docs/LEVEL_MANIFEST.md:67:- NEG-3b a role attempts to read restricted information of another role; access denied.
docs/LEVEL_MANIFEST.md:71:- ACC-4a business-readiness view shows baseline capability with provenance (verified, self-declared, simulated, inferred).
docs/LEVEL_MANIFEST.md:72:- ACC-4b owner makes one resource or training decision; consequence visible.
docs/LEVEL_MANIFEST.md:73:- ACC-4c the same baseline and decision are available in the non-game dashboard with identical outcomes (RUL-4 parity).
docs/LEVEL_MANIFEST.md:74:- ACC-4d every decision card has a text alternative and keyboard-only operation.
docs/LEVEL_MANIFEST.md:75:- NEG-4a a simulated value shown without its simulation label fails.
docs/LEVEL_MANIFEST.md:76:- NEG-4b the four progression values (Reputation, Business Credits, Capability, Industry Contribution) combined into one number fails.
docs/LEVEL_MANIFEST.md:80:- ACC-5a owner assigns the L2 claim to a staff member and sees its quality score.
docs/LEVEL_MANIFEST.md:81:- ACC-5b quality outcome changes business growth; headcount alone changes nothing (RUL-5a).
docs/LEVEL_MANIFEST.md:82:- ACC-5c claim progresses with no two roles online at once.
docs/LEVEL_MANIFEST.md:83:- ACC-5d fairness: a two-person business with excellent quality outscores a larger business with poor quality on the same claim (RUL-5b).
docs/LEVEL_MANIFEST.md:84:- RUL-5c every claim-quality deduction traces to a stated rule (explainable scoring).
docs/LEVEL_MANIFEST.md:88:- ACC-6a map zooms Australia → Queensland.
docs/LEVEL_MANIFEST.md:89:- ACC-6b claim cluster shows as an operational marker from service state.
docs/LEVEL_MANIFEST.md:90:- ACC-6c breadcrumb shows WORLD → REGION → NETWORK → BUSINESS.
docs/LEVEL_MANIFEST.md:91:- NEG-6 a decorative region with no operational data is flagged.
docs/LEVEL_MANIFEST.md:95:- ACC-7a owner view shows staff, equipment and capability with provenance on every value.
docs/LEVEL_MANIFEST.md:96:- ACC-7b simulated values labelled "simulation".
docs/LEVEL_MANIFEST.md:97:- ACC-7c Mission Control World tab reads the same state (parity).
docs/LEVEL_MANIFEST.md:98:- NEG-7 a value without provenance fails.
docs/LEVEL_MANIFEST.md:102:- ACC-8 one session: business confirmed, warehouse seen, person invited, baseline seen, one decision made, growth effect seen, next step stated. All seven must complete.
docs/LEVEL_MANIFEST.md:103:- RUL-8a no registration wall before the world is visible.
docs/LEVEL_MANIFEST.md:104:- NEG-8 a streak loss, timer or purchase-to-progress in the flow fails.
docs/LEVEL_MANIFEST.md:112:- ACC-9a owner assigns training and mentoring; workload and fatigue shown.
docs/LEVEL_MANIFEST.md:113:- ACC-9b a trainer-role user runs a session; the mentee's record updates and the trainer gains Industry Contribution (trainer action, distinct from owner-assigned training).
docs/LEVEL_MANIFEST.md:114:- ACC-9c team culture score shown and labelled simulation.
docs/LEVEL_MANIFEST.md:115:- RUL-9 mentoring raises a mentee's capability more than attendance alone.
docs/LEVEL_MANIFEST.md:119:- ACC-10 manager allocates resources, supervises a claim and runs a quality check, each permitted by role.
docs/LEVEL_MANIFEST.md:120:- NEG-10 a supervisor attempts an owner-only action; denied.
docs/LEVEL_MANIFEST.md:124:- ACC-11 admin completes intake, customer communication and document control.
docs/LEVEL_MANIFEST.md:125:- RUL-11 poor documentation lowers claim quality.
docs/LEVEL_MANIFEST.md:129:- ACC-12 estimator completes scope and estimate; estimate error produces a consequence.
docs/LEVEL_MANIFEST.md:133:- ACC-13 completes short onboarding and one simple authorised task.
docs/LEVEL_MANIFEST.md:134:- NEG-13 attempts a task outside authority; refused.
docs/LEVEL_MANIFEST.md:138:- ACC-14a capacity and branch expansion change only from earned capability and quality.
docs/LEVEL_MANIFEST.md:139:- ACC-14b owner names a successor for a senior role; succession shown.
docs/LEVEL_MANIFEST.md:140:- ACC-14c home base visual upgrade occurs only when a capability milestone is reached.
docs/LEVEL_MANIFEST.md:141:- RUL-14a spending alone changes no growth value.
docs/LEVEL_MANIFEST.md:142:- RUL-14b business finances change only from decisions and claim outcomes.
docs/LEVEL_MANIFEST.md:143:- NEG-14 a cosmetic upgrade with no capability milestone is refused.
docs/LEVEL_MANIFEST.md:147:- ACC-15 supplier demo available.
docs/LEVEL_MANIFEST.md:148:- RUL-15 buying a supplier item changes no earned value.
docs/LEVEL_MANIFEST.md:152:- ACC-16 four-stage weighting: attendance < completed learning < practical demonstration < later application.
docs/LEVEL_MANIFEST.md:153:- RUL-16 each stage yields its stated value.
docs/LEVEL_MANIFEST.md:157:- ACC-17a 36 scenarios load from data validated against the authoring schema.
docs/LEVEL_MANIFEST.md:158:- ACC-17b beginner, reduced-guidance and independent modes each change the scenario as specified.
docs/LEVEL_MANIFEST.md:159:- RUL-17 a mastered scenario yields no repeat major points (farming test).
docs/LEVEL_MANIFEST.md:163:- ACC-18a modules 1–12 completed in order.
docs/LEVEL_MANIFEST.md:164:- ACC-18b each module records a learned state, never demonstrated.
docs/LEVEL_MANIFEST.md:165:- ACC-18c art compliance check on this level's screens (quality-bar points 1–7).
docs/LEVEL_MANIFEST.md:167:### L19 — NRPG onboarding modules 13–21, eligibility display
docs/LEVEL_MANIFEST.md:169:- ACC-19a modules 13–21 completed.
docs/LEVEL_MANIFEST.md:170:- ACC-19b NRPG eligibility shown only when all modules and evidence rules are met.
docs/LEVEL_MANIFEST.md:171:- NEG-19 eligibility shown with fewer than all modules fails.
docs/LEVEL_MANIFEST.md:172:- ACC-19c art compliance check on this level's screens.
docs/LEVEL_MANIFEST.md:176:- ACC-20a claim passes through intake, triage, inspection, field execution, document control and QA by different roles.
docs/LEVEL_MANIFEST.md:177:- RUL-20 a technician error creates a documentation consequence for the administrator.
docs/LEVEL_MANIFEST.md:178:- ACC-20c asynchronous: progresses with no two roles online together.
docs/LEVEL_MANIFEST.md:185:- Prerequisites (explicit list): L1–L17 and L20, each DONE. L18 and L19 are NOT prerequisites of L21; each carries its own art check (ACC-18c, ACC-19c). L23 and L24 are NOT prerequisites.
docs/LEVEL_MANIFEST.md:186:- ACC-21 all seven quality-bar points pass on the reviewer's frames for every screen in L1–L17 and L20.
docs/LEVEL_MANIFEST.md:191:- PRF-22 pass condition (proposed, pending founder confirmation before L22 is built): on a live benchmark at 1080p medium, average frame rate at or above 60 fps AND 1% low frame rate at or above 45 fps, measured after a 60-second warm-up over a 300-second run, with a stall defined as any frame over 100 ms.
docs/LEVEL_MANIFEST.md:199:- ACC-23a player signs in on one device; progress saved.
docs/LEVEL_MANIFEST.md:200:- ACC-23b same player resumes on a second device; progress identical.
docs/LEVEL_MANIFEST.md:201:- NEG-23a a second person cannot read the first person's progress.
docs/LEVEL_MANIFEST.md:202:- NEG-23b a role change does not duplicate the person record.
docs/LEVEL_MANIFEST.md:206:- ACC-24a a DEMONSTRATED record requires a named assessor's sign-off, recorded with the assessor's identity.
docs/LEVEL_MANIFEST.md:207:- ACC-24b a VERIFIED record requires a qualification record or employer sign-off.
docs/LEVEL_MANIFEST.md:208:- NEG-24a simulated activity alone cannot reach DEMONSTRATED.
docs/LEVEL_MANIFEST.md:209:- NEG-24b an expired record shows as expired, never as current.
docs/LEVEL_MANIFEST.md:210:- NEG-24c a revoked record shows as revoked and cannot be used to reach DEMONSTRATED or VERIFIED.
docs/LEVEL_MANIFEST.md:211:- ACC-24c a community post can be reported and moderated; a removed post is hidden from non-moderators.
docs/LEVEL_MANIFEST.md:217:Every row names a level and a test ID, or is GAP. Partial and GAP rows must be resolved before ratification.
docs/LEVEL_MANIFEST.md:221:| 9.1A | Consequence model | L2 ACC-2d, RUL-2a | covered |
docs/LEVEL_MANIFEST.md:222:| 9.1B | Staff, roster, training | L3 ACC-3a, L9 ACC-9a | covered |
docs/LEVEL_MANIFEST.md:223:| 9.1B | Recruitment | L3 ACC-3d | covered |
docs/LEVEL_MANIFEST.md:224:| 9.1B | Temporary labour | L13 ACC-13 | covered |
docs/LEVEL_MANIFEST.md:225:| 9.1B | Succession | L14 ACC-14b | covered |
docs/LEVEL_MANIFEST.md:226:| 9.1B | Team culture | L9 ACC-9c | covered (simulation-labelled) |
docs/LEVEL_MANIFEST.md:227:| 9.1B | Finances | L14 RUL-14b | covered |
docs/LEVEL_MANIFEST.md:228:| 9.1B | Branches, performance | L14 ACC-14a | covered |
docs/LEVEL_MANIFEST.md:229:| 9.1C | Water and structural drying | L2 ACC-2b, L3 equipment via L2 | covered |
docs/LEVEL_MANIFEST.md:231:| 9.2 | One world state, many renderers | L1 RUL-1, L7 ACC-7c | covered |
docs/LEVEL_MANIFEST.md:232:| 9.2 | Visual language | L21 ACC-21 | covered |
docs/LEVEL_MANIFEST.md:233:| 9.3A | Home base evolution | L1 ACC-1b, L14 ACC-14c, NEG-14 | covered |
docs/LEVEL_MANIFEST.md:235:| 9.3C | NRPG Headquarters district | L19 ACC-19b | partial: eligibility only; GAP for membership, mentoring, forums |
docs/LEVEL_MANIFEST.md:238:| 9.3F | Equipment and supplier district | L15 ACC-15, RUL-15 | covered |
docs/LEVEL_MANIFEST.md:239:| 9.3G | Event and Demo Day district | L16 ACC-16, RUL-16 | covered |
docs/LEVEL_MANIFEST.md:240:| 9.3H | Claim sites | L2 ACC-2a, ACC-2e | covered |
docs/LEVEL_MANIFEST.md:241:| 9.3I | Regional map | L6 ACC-6a, ACC-6b | covered |
docs/LEVEL_MANIFEST.md:242:| 9.3 | Navigation grammar | L6 ACC-6c | covered |
docs/LEVEL_MANIFEST.md:243:| 9.4 | Owner, administrator, estimator, senior technician, technician, temporary | L3 ACC-3a, L11, L12, L13 | covered |
docs/LEVEL_MANIFEST.md:244:| 9.4 | New technician | L2 ACC-2a | partial: one claim only; CARSI owns the rest |
docs/LEVEL_MANIFEST.md:245:| 9.4 | Trainer and mentor | L9 ACC-9b | covered |
docs/LEVEL_MANIFEST.md:249:| 9.4 | Role stacking | L3 ACC-3b, L23 | covered |
docs/LEVEL_MANIFEST.md:250:| 9.5 | Owner path | ACC-1a, ACC-3a, ACC-4a, ACC-5a, ACC-8, ACC-18a, ACC-19a | covered |
docs/LEVEL_MANIFEST.md:251:| 9.5 | 21-module NRPG / business onboarding (added v0.5) | L18 ACC-18a, L19 ACC-19a, ACC-19b, NEG-19 | covered (L19 BLOCKED through L24) |
docs/LEVEL_MANIFEST.md:252:| 9.5 | Management, administration, estimator, temporary paths | ACC-10, ACC-11, ACC-12, ACC-13 | covered |
docs/LEVEL_MANIFEST.md:254:| 9.6 | Interlocking claim | L20 ACC-20a, ACC-20c, RUL-20 | covered |
docs/LEVEL_MANIFEST.md:255:| 9.6A | First session, owner | L8 ACC-8 | covered |
docs/LEVEL_MANIFEST.md:256:| 9.6A | First session, technician | L2 ACC-2a–2d | covered for the single claim |
docs/LEVEL_MANIFEST.md:257:| 9.7 | Business fairness | L5 ACC-5d, RUL-5b | covered |
docs/LEVEL_MANIFEST.md:258:| 9.8 | Low friction, one identity, cross-device resume | L8 RUL-8a, L23 ACC-23a–b | covered |
docs/LEVEL_MANIFEST.md:259:| 9.8 | Engagement dark patterns | L8 NEG-8 | covered |
docs/LEVEL_MANIFEST.md:260:| 9.9 | Consequence and trade-offs | L2 ACC-2c, ACC-2d | covered |
docs/LEVEL_MANIFEST.md:261:| 9.9 | Unsafe shortcut boundary | L2 RUL-2b, NEG-2b | covered |
docs/LEVEL_MANIFEST.md:262:| 9.10 | Difficulty and replay | L17 ACC-17b, RUL-17 | covered |
docs/LEVEL_MANIFEST.md:263:| 9.11 | Accessibility and non-game mode | L4 ACC-4c, ACC-4d | covered for dashboard and text; other accessibility modes GAP |
docs/LEVEL_MANIFEST.md:264:| 9.12 | Simulation vs professional evidence | L24 ACC-24a, NEG-24a, NEG-24b, NEG-24c | covered once D-assessors resolved |
docs/LEVEL_MANIFEST.md:265:| 9.13 | Business digital twin | L7 ACC-7a, ACC-7b, NEG-7 | covered |
docs/LEVEL_MANIFEST.md:266:| 9.14 | Hub and instance | L1 RUL-1, L2 ACC-2e | covered |
docs/LEVEL_MANIFEST.md:267:| 9.15 | Scenario authoring | L17 ACC-17a | validation only; publishing deferred (decision 5) |
docs/LEVEL_MANIFEST.md:268:| 10.1 | Earned progression, no purchase | L15 RUL-15 | covered |
docs/LEVEL_MANIFEST.md:269:| 10.2 | Four separate progression values | L4 NEG-4b, L7 ACC-7b | covered |
docs/LEVEL_MANIFEST.md:270:| 10.3 | Learning weighting | L9 RUL-9, L16 RUL-16 | covered |
docs/LEVEL_MANIFEST.md:271:| 10.4 | Claim quality scoring | L5 RUL-5c, L11 RUL-11 | covered |
docs/LEVEL_MANIFEST.md:272:| 11 | Events, Demo Days | L16 ACC-16 | covered |
docs/LEVEL_MANIFEST.md:273:| 11 | Community and moderation | L24 ACC-24c | covered once L24 unblocked |
docs/LEVEL_MANIFEST.md:276:Counts: covered rows and deferred rows are fixed by this table. GAP and partial rows must each be given a test or a founder-approved deferral before ratification.
docs/LEVEL_MANIFEST.md:278:## Founder ratification
docs/LEVEL_MANIFEST.md:279:- Gate G2 (structure): v0.4 structure ratified "as written", including the transitive prerequisite rule and the explicit L21 list.
docs/LEVEL_MANIFEST.md:280:- Pending: ratify the v0.5 onboarding change (21 modules; L18 = 1–12, L19 = 13–21).
docs/LEVEL_MANIFEST.md:282:- Confirm the PRF-22 threshold (average 60 fps; 1% low 45 fps; stall over 100 ms).
docs/LEVEL_MANIFEST.md:284:## Scoped decisions (not part of ratification)
docs/LEVEL_MANIFEST.md:285:- D-assessors, D-identity: see top of this file. D-onboarding resolved in v0.5.

collab: Wait
collab: Wait
codex
1. **NOTE — docs/PLAN.md:34; docs/GOVERNANCE.md:25.** D3’s BLOCKING finding is resolved: both documents explicitly record the exception permitting local Phase 2 work before G1/G2 close. The exception does not authorize later phases or protected actions.

2. **NOTE — docs/LEVEL_MANIFEST.md:3,24–25; docs/PLAN.md:14–16,59.** D3 notes 2 and 3 are resolved. G2 remains global for L1–L24. Assessor blockers affect L19/L24; identity blockers affect L19/L23/L24. L20–L22 inherit neither decision.

3. **NOTE — docs/LEVEL_MANIFEST.md:11,264.** D3 note 4 is explicitly queued for the next manifest version. The professional-evidence crosswalk still needs D-identity and ACC-24b; the operative L24 requirements remain correctly defined at lines 205–210.

4. **NOTE — docs/LEVEL_MANIFEST.md:11,191,282.** D3 note 5 is explicitly queued. PRF-22 remains proposed and requires founder confirmation, including an allowable stall count, before L22 is built.

5. **NOTE — docs/LEVEL_MANIFEST.md:3,6–10,161–171,251,280; docs/DECISION_REGISTER.md:5–11; docs/PLAYER_PATHWAY_MAP.md:30.** D3 note 6 remains satisfied: active onboarding uses 21 modules, split 1–12 and 13–21. D-onboarding blocks nothing. Remaining 24 references describe the unverified claim or historical change. Founder ratification remains pending. D3 records the unchanged substantive scope; current amendments clarify gate/blocker wording and queue further changes without adding prerequisite edges or altering existing tests.

6. **NOTE — docs/GAME_SYSTEMS_CONTRACT.md:3–22; docs/PROGRESSION_EVIDENCE_MODEL.md:7–15; docs/SCENARIO_AUTHORING_SPEC.md:10,19; docs/LEVEL_MANIFEST.md:20,230–274.** Design rule/test citations exist and preserve their manifest meanings. Service authority and the simulation evidence ceiling remain consistent. Unapproved GAPs remain distinguished from approved deferrals.

7. **NOTE — docs/BRIEF.md:33.** “Assessor names for DEMONSTRATED and VERIFIED sign-off” is broader than the normative definitions at BRIEF:23 and LEVEL_MANIFEST:206–207. Clarify this open-item wording: DEMONSTRATED requires a named practical assessor; VERIFIED requires a qualification record or employer sign-off.

VERDICT: CLEARED FOR USE
2026-10-10T23:56:19.601071Z ERROR rmcp::transport::streamable_http_client: fail to delete session: unexpected server response: DELETE returned HTTP 400 session_id="b331473c-d98e-45a9-a280-5a8690dea470"
tokens used
58,292
1. **NOTE — docs/PLAN.md:34; docs/GOVERNANCE.md:25.** D3’s BLOCKING finding is resolved: both documents explicitly record the exception permitting local Phase 2 work before G1/G2 close. The exception does not authorize later phases or protected actions.

2. **NOTE — docs/LEVEL_MANIFEST.md:3,24–25; docs/PLAN.md:14–16,59.** D3 notes 2 and 3 are resolved. G2 remains global for L1–L24. Assessor blockers affect L19/L24; identity blockers affect L19/L23/L24. L20–L22 inherit neither decision.

3. **NOTE — docs/LEVEL_MANIFEST.md:11,264.** D3 note 4 is explicitly queued for the next manifest version. The professional-evidence crosswalk still needs D-identity and ACC-24b; the operative L24 requirements remain correctly defined at lines 205–210.

4. **NOTE — docs/LEVEL_MANIFEST.md:11,191,282.** D3 note 5 is explicitly queued. PRF-22 remains proposed and requires founder confirmation, including an allowable stall count, before L22 is built.

5. **NOTE — docs/LEVEL_MANIFEST.md:3,6–10,161–171,251,280; docs/DECISION_REGISTER.md:5–11; docs/PLAYER_PATHWAY_MAP.md:30.** D3 note 6 remains satisfied: active onboarding uses 21 modules, split 1–12 and 13–21. D-onboarding blocks nothing. Remaining 24 references describe the unverified claim or historical change. Founder ratification remains pending. D3 records the unchanged substantive scope; current amendments clarify gate/blocker wording and queue further changes without adding prerequisite edges or altering existing tests.

6. **NOTE — docs/GAME_SYSTEMS_CONTRACT.md:3–22; docs/PROGRESSION_EVIDENCE_MODEL.md:7–15; docs/SCENARIO_AUTHORING_SPEC.md:10,19; docs/LEVEL_MANIFEST.md:20,230–274.** Design rule/test citations exist and preserve their manifest meanings. Service authority and the simulation evidence ceiling remain consistent. Unapproved GAPs remain distinguished from approved deferrals.

7. **NOTE — docs/BRIEF.md:33.** “Assessor names for DEMONSTRATED and VERIFIED sign-off” is broader than the normative definitions at BRIEF:23 and LEVEL_MANIFEST:206–207. Clarify this open-item wording: DEMONSTRATED requires a named practical assessor; VERIFIED requires a qualification record or employer sign-off.

VERDICT: CLEARED FOR USE

REVIEWED-HEAD: 8f0c8c685491104837c6013751163786aa4c8f4b
